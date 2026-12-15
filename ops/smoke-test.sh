#!/usr/bin/env bash
# JejakPanen smoke test — READ-ONLY. No key, no secret, no transaction.
# Safe to run repeatedly. Uses only HTTP GET (RPC /status + /abci_query,
# GPAS lookup), so it works from this VM where gnokey's direct TLS is
# intercepted by the egress proxy (curl honours https_proxy, gnokey does not).
#
# Usage:
#   ops/smoke-test.sh <deployer-g1-address>
#   ops/smoke-test.sh gno.land/r/<deployer-g1-address>/jejakpanen
#   REALM_ADDR=g1... ops/smoke-test.sh
# Env overrides:
#   RPC_URL     default https://rpc.onyx.testnets.gno.land:443
#               mainnet: https://rpc.gno.land:443
#   GPAS_URL    default https://gpas.onyx.testnets.gno.land
#               mainnet: https://gpas.gno.land
#   EXPECT_CHAIN default onyx-1   (mainnet: gnoland-1)
#   DEMO_CODE   default DEMO-GAYO-01
#   REALM_PATH  full package path override (default gno.land/r/<addr>/jejakpanen)
# Exit: 0 = all checks PASS, 1 = realm/check FAIL (incl. not live yet),
#       2 = usage error or RPC unreachable after retries.
set -u

RPC_URL="${RPC_URL:-https://rpc.onyx.testnets.gno.land:443}"
GPAS_URL="${GPAS_URL:-https://gpas.onyx.testnets.gno.land}"
EXPECT_CHAIN="${EXPECT_CHAIN:-onyx-1}"
DEMO_CODE="${DEMO_CODE:-DEMO-GAYO-01}"
ARG="${1:-${REALM_ADDR:-}}"

if [ -z "$ARG" ]; then
  echo "usage: $0 <deployer-g1-address | gno.land/r/<addr>/jejakpanen>" >&2
  exit 2
fi
case "$ARG" in
  gno.land/r/*/jejakpanen) PKGPATH="$ARG"; ADDR="$(printf '%s' "$ARG" | cut -d/ -f3)" ;;
  g1*)                     ADDR="$ARG"; PKGPATH="gno.land/r/$ADDR/jejakpanen" ;;
  *) echo "FAIL usage: expected g1... address or gno.land/r/<addr>/jejakpanen, got: $ARG" >&2; exit 2 ;;
esac
[ -n "${REALM_PATH:-}" ] && PKGPATH="$REALM_PATH"
if ! printf '%s' "$ADDR" | grep -Eq '^g1[0-9a-z]{36,40}$'; then
  echo "FAIL usage: address does not look like a g1 bech32 address: $ADDR" >&2; exit 2
fi
command -v curl >/dev/null || { echo "FAIL: curl not found" >&2; exit 2; }
command -v python3 >/dev/null || { echo "FAIL: python3 not found" >&2; exit 2; }

PASS=0; FAIL=0
ok()   { PASS=$((PASS+1)); echo "PASS $1"; }
bad()  { FAIL=$((FAIL+1)); echo "FAIL $1"; }
info() { echo "INFO $1"; }

# GET with retries: the VM egress proxy is flaky (observed 1.4s and >25s
# for the same endpoint), so a single timeout must not fail the smoke test.
# Body goes to stdout; http code to a file because callers use $(...) which
# runs in a subshell and would lose a plain variable assignment.
CODE_FILE="$(mktemp)"; trap 'rm -f "$CODE_FILE"' EXIT
get() { # get <url> [curl args...]
  local url="$1"; shift
  local attempt out=""
  for attempt in 1 2 3; do
    out="$(curl -sS -m 30 -w $'\n%{http_code}' "$@" "$url" 2>/dev/null)" && break
    [ "$attempt" -lt 3 ] && sleep 2
  done
  printf '%s' "$out" | tail -n 1 > "$CODE_FILE"
  printf '%s' "$out" | sed -e '$d'
}
http_code() { cat "$CODE_FILE" 2>/dev/null; }

# ABCI query via GET: path="<query>" data="<base64(data)>" (tm2 JSON-RPC).
# Prints decoded Data, or "ERROR: <log>" / empty on transport failure.
abci() { # abci <query-path> <data-string>
  local b64 body
  b64="$(printf '%s' "$2" | base64 | tr -d '\n')"
  body="$(get "$RPC_URL/abci_query" -G --data-urlencode "path=\"$1\"" --data-urlencode "data=\"$b64\"")"
  [ -n "$body" ] || return 1
  printf '%s' "$body" | python3 -c '
import sys, json, base64
try:
    j = json.load(sys.stdin)
    resp = j["result"]["response"]["ResponseBase"]
except Exception as e:
    print("ERROR: unparseable RPC response: %s" % e); sys.exit(0)
if resp.get("Error"):
    print("ERROR: %s %s" % (resp["Error"], resp.get("Log", "")))
elif resp.get("Data"):
    sys.stdout.write(base64.b64decode(resp["Data"]).decode(errors="replace"))
else:
    print("ERROR: empty Data (log: %s)" % resp.get("Log", ""))
'
}

echo "== JejakPanen smoke test (read-only) =="
echo "realm:  $PKGPATH"
echo "rpc:    $RPC_URL (expect chain $EXPECT_CHAIN)"
echo "gpas:   $GPAS_URL"
echo "demo:   $DEMO_CODE"
echo

# 1. RPC status -------------------------------------------------------------
STATUS="$(get "$RPC_URL/status")"
if [ -z "$STATUS" ] || [ "$(http_code)" != "200" ]; then
  bad "rpc-status: unreachable (http $(http_code)) after retries"
  echo; echo "RESULT: FAIL ($PASS pass, $FAIL fail) — RPC unreachable, cannot judge realm"
  exit 2
fi
read -r NET HEIGHT CATCHING <<EOF
$(printf '%s' "$STATUS" | python3 -c '
import sys, json
r = json.load(sys.stdin)["result"]
print(r["node_info"]["network"], r["sync_info"]["latest_block_height"], str(r["sync_info"]["catching_up"]).lower())')
EOF
if [ "$NET" = "$EXPECT_CHAIN" ]; then ok "rpc-status: network=$NET height=$HEIGHT catching_up=$CATCHING"
else bad "rpc-status: network=$NET, expected $EXPECT_CHAIN (height=$HEIGHT)"; fi
[ "$CATCHING" = "false" ] || bad "rpc-status: node still catching_up=$CATCHING"

# 2. GPAS package-approval status -------------------------------------------
# 200 + a status cell (passed/...) = known to approver; 404 "No package ...
# is known" = never submitted or not yet seen. GPAS is the refusal oracle;
# qpkgmeta_json below is the on-chain truth (live/inert/absent).
GPAS_BODY="$(get "$GPAS_URL/?path=$PKGPATH")"
if [ "$(http_code)" = "200" ]; then
  GPAS_STATE="$(printf '%s' "$GPAS_BODY" | grep -oE '<td>(passed|failed|rejected|pending)[^<]*</td>' | head -n 1 | sed 's/<[^>]*>//g')"
  ok "gpas: known to approver, status=${GPAS_STATE:-see $GPAS_URL/?path=$PKGPATH}"
elif [ "$(http_code)" = "404" ]; then
  bad "gpas: package not known to approver yet (404) — not submitted, or approver has not seen it"
else
  bad "gpas: unexpected http $(http_code) from $GPAS_URL"
fi

# 3. On-chain package status -------------------------------------------------
META="$(abci "vm/qpkgmeta_json" "$PKGPATH")"
case "$META" in
  *'"status":"live"'*)   ok "qpkgmeta: live — $META" ;;
  *'"status":"inert"'*)  bad "qpkgmeta: inert (parked, approver has not enabled it yet) — $META" ;;
  *'"status":"absent"'*) bad "qpkgmeta: absent (nothing deployed at this path) — $META" ;;
  *)                     bad "qpkgmeta: unexpected response — $META" ;;
esac
LIVE=0; case "$META" in *'"status":"live"'*) LIVE=1 ;; esac

if [ "$LIVE" = "1" ]; then
  # 4. Render home + demo batch page ----------------------------------------
  HOME_RENDER="$(abci "vm/qrender" "$PKGPATH:")"
  case "$HOME_RENDER" in
    *JejakPanen*) ok "render-home: contains JejakPanen ($(printf '%s' "$HOME_RENDER" | wc -c) bytes)" ;;
    *)            bad "render-home: unexpected output: $(printf '%s' "$HOME_RENDER" | head -c 200)" ;;
  esac
  BATCH_RENDER="$(abci "vm/qrender" "$PKGPATH:batch/$DEMO_CODE")"
  case "$BATCH_RENDER" in
    *"$DEMO_CODE"*) ok "render-batch: $DEMO_CODE page renders ($(printf '%s' "$BATCH_RENDER" | wc -c) bytes)" ;;
    *)              bad "render-batch: $DEMO_CODE not in render (SeedDemo run yet?): $(printf '%s' "$BATCH_RENDER" | head -c 200)" ;;
  esac

  # 5. VerifyChain + counters via qeval --------------------------------------
  VERIFY="$(abci "vm/qeval" "$PKGPATH.VerifyChain(\"$DEMO_CODE\")")"
  case "$VERIFY" in
    "(true bool)")  ok "verify-chain: VerifyChain($DEMO_CODE) = true" ;;
    "(false bool)") bad "verify-chain: VerifyChain($DEMO_CODE) = FALSE — hash chain broken or batch missing" ;;
    *)              bad "verify-chain: unexpected response: $(printf '%s' "$VERIFY" | head -c 200)" ;;
  esac
  COUNT="$(abci "vm/qeval" "$PKGPATH.BatchCount()")"
  info "batch-count: $(printf '%s' "$COUNT" | head -c 120)"
  SEEDED="$(abci "vm/qeval" "$PKGPATH.DemoSeeded()")"
  info "demo-seeded: $(printf '%s' "$SEEDED" | head -c 120)"
  DEPLOYER="$(abci "vm/qeval" "$PKGPATH.Deployer()")"
  case "$DEPLOYER" in
    *"\"$ADDR\""*) ok "deployer: Deployer() = $ADDR (SeedDemo caller check)" ;;
    *)             bad "deployer: Deployer() = $(printf '%s' "$DEPLOYER" | head -c 200), expected $ADDR — SeedDemo would panic for deployer" ;;
  esac
else
  info "render/verify-chain/deployer checks skipped: realm not live"
fi

echo
if [ "$FAIL" = "0" ]; then echo "RESULT: PASS ($PASS pass, 0 fail)"; exit 0
else echo "RESULT: FAIL ($PASS pass, $FAIL fail)"; exit 1; fi
