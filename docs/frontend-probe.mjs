#!/usr/bin/env node
/* Frontend probe harness — saved artifact for the claims in
 * docs/frontend-mainnet-switch.md (QC-PA-6: probe claims must be
 * re-auditable from the repo, not just asserted).
 *
 * Usage:
 *   node docs/frontend-probe.mjs           offline checks (default)
 *   node docs/frontend-probe.mjs --live    + read-only live probes:
 *     CORS (Origin: GitHub Pages) on both RPCs, and vm/qeval
 *     VerifyChain(defaultCode) on Onyx and on mainnet. Read-only:
 *     no signing, no broadcast, no state change.
 *
 * The harness extracts the REAL NETWORK_CONFIG and helper functions
 * from ../index.html (root, the file GitHub Pages serves) and runs
 * them — it does not re-implement them. Exit code 0 = all PASS.
 */
import { readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import vm from "node:vm";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const html = readFileSync(join(root, "index.html"), "utf8");
const webHtml = readFileSync(join(root, "web", "index.html"), "utf8");

let pass = 0, fail = 0;
function check(name, cond, detail = "") {
  if (cond) { pass++; console.log(`PASS ${name}`); }
  else { fail++; console.log(`FAIL ${name}${detail ? " — " + detail : ""}`); }
}

/* --- extract real code from index.html --- */
function slice(startMarker, endMarker) {
  const a = html.indexOf(startMarker);
  const b = html.indexOf(endMarker, a);
  if (a < 0 || b < 0) throw new Error(`marker not found: ${startMarker}`);
  return html.slice(a, b);
}
const configSrc = slice("const NETWORK_CONFIG", "\n});") + "\n});";
const helpersSrc = [
  slice("function realmUrl()", "/* Demo data"),
  slice("const CODE_RE", "function syncDeepLink"),
].join("\n");

const sandbox = {
  window: {
    location: {
      origin: "https://xkreyss-arch.github.io",
      pathname: "/jejakpanen/",
      protocol: "https:",
      search: "",
      hash: "",
    },
    history: { replaceState() {} },
  },
  URLSearchParams,
  console,
};
vm.createContext(sandbox);
vm.runInContext(configSrc + "\n" + helpersSrc, sandbox);
const api = vm.runInContext(
  "({ NETWORK_CONFIG, realmUrl, batchUrl, verifyUrl, deepLinkUrl," +
  " deepLinkCode, isValidCode, normalizeCode })", sandbox);
const cfg = api.NETWORK_CONFIG;

/* --- offline checks: config / honest testnet default --- */
check("root and web/index.html byte-identical", html === webHtml);
check("default is Onyx testnet (label)", cfg.label === "Onyx testnet", cfg.label);
check("isTestnet true", cfg.isTestnet === true);
check("chainId onyx-1", cfg.chainId === "onyx-1", cfg.chainId);
check("RPC is Onyx", cfg.rpcBase === "https://rpc.onyx.testnets.gno.land:443", cfg.rpcBase);
check("gnoweb is Onyx", cfg.gnowebBase === "https://onyx.testnets.gno.land", cfg.gnowebBase);
check("statusNote says mainnet pending / not live",
  /mainnet pending/.test(cfg.statusNote) && /not live on mainnet/.test(cfg.statusNote),
  cfg.statusNote);
check("mainnet RPC not active", !cfg.rpcBase.includes("rpc.gno.land"));
check("realmUrl on Onyx", api.realmUrl().startsWith("https://onyx.testnets.gno.land/r/"), api.realmUrl());
check("batchUrl shape", api.batchUrl(cfg.defaultCode).endsWith(":batch/" + cfg.defaultCode));
check("verifyUrl shape", api.verifyUrl(cfg.defaultCode).endsWith(":verify/" + cfg.defaultCode));

/* --- default / team-exercise code lives only in config (QC-PA-2) --- */
check("defaultCode set and valid", !!cfg.defaultCode && api.isValidCode(cfg.defaultCode), cfg.defaultCode);
const codeOccurrences = html.split(cfg.defaultCode).length - 1;
const configOccurrences = configSrc.split(cfg.defaultCode).length - 1;
check("default code appears only inside NETWORK_CONFIG",
  codeOccurrences === configOccurrences,
  `${codeOccurrences} in file vs ${configOccurrences} in config`);
check("teamExerciseCode is empty or a valid code",
  cfg.teamExerciseCode === "" || api.isValidCode(cfg.teamExerciseCode),
  cfg.teamExerciseCode);
check("team-exercise label only via config note",
  !cfg.teamExerciseCode || cfg.teamExerciseNote.length > 0);

/* --- deep-link parsing / injection safety --- */
check("deep-link valid accepted",
  api.deepLinkCode("?code=" + cfg.defaultCode).code === cfg.defaultCode);
check("deep-link lowercase normalized",
  api.deepLinkCode("?code=demo-gayo-01").code === "DEMO-GAYO-01");
check("deep-link XSS rejected", api.deepLinkCode("?code=<script>alert(1)</script>").code === null);
check("deep-link quote-breakout rejected",
  api.deepLinkCode('?code=GAYO");evil();//').code === null);
check("deep-link 500 chars rejected",
  api.deepLinkCode("?code=" + "A".repeat(500)).code === null);
check("deep-link too short rejected", api.deepLinkCode("?code=ab").code === null);
check("deep-link newline rejected", api.deepLinkCode("?code=AB%0ACD").code === null);
check("deep-link duplicate param takes first",
  api.deepLinkCode("?code=DEMO-GAYO-01&code=NOPE-404").code === "DEMO-GAYO-01");
check("no param = not present", api.deepLinkCode("").present === false);
check("no innerHTML in index.html", !html.includes("innerHTML"));

/* --- deepLinkUrl incl. file:// (QC-PA-5) --- */
check("deepLinkUrl https origin",
  api.deepLinkUrl(cfg.defaultCode) ===
    "https://xkreyss-arch.github.io/jejakpanen/?code=" + cfg.defaultCode + "#verify",
  api.deepLinkUrl(cfg.defaultCode));
sandbox.window.location.origin = "null";
sandbox.window.location.protocol = "file:";
sandbox.window.location.pathname = "/home/user/jejakpanen/index.html";
const fileLink = api.deepLinkUrl(cfg.defaultCode);
check("deepLinkUrl file:// falls back to public URL (no 'null/')",
  fileLink === cfg.publicFrontendUrl + "?code=" + cfg.defaultCode + "#verify" &&
    !fileLink.startsWith("null"),
  fileLink);

/* --- optional live read-only probes --- */
if (process.argv.includes("--live")) {
  const origin = "https://xkreyss-arch.github.io";
  for (const [name, base] of [
    ["Onyx RPC", "https://rpc.onyx.testnets.gno.land:443"],
    ["mainnet RPC", "https://rpc.gno.land:443"],
  ]) {
    try {
      const r = await fetch(base + "/status", { headers: { Origin: origin } });
      const acao = r.headers.get("access-control-allow-origin");
      check(`CORS ${name} allows Pages origin`, acao === "*" || acao === origin,
        `HTTP ${r.status}, ACAO=${acao}`);
    } catch (e) {
      check(`CORS ${name} allows Pages origin`, false, String(e));
    }
  }
  async function qeval(rpcBase, expr) {
    /* Same wire format as index.html qevalUrl(): data is the quoted
       base64 of the expression; the reply Data is base64 too. */
    const url = rpcBase + "/abci_query?path=" +
      encodeURIComponent('"vm/qeval"') + "&data=" +
      encodeURIComponent('"' + Buffer.from(expr).toString("base64") + '"');
    const r = await fetch(url, { headers: { Origin: origin } });
    const body = await r.json();
    const rb = body?.result?.response?.ResponseBase;
    if (rb?.Data) return Buffer.from(rb.Data, "base64").toString("utf8");
    if (rb?.Error) return JSON.stringify(rb.Error) + " " + (rb.Log || "");
    return JSON.stringify(body);
  }
  const expr = cfg.realmPath + '.VerifyChain("' + cfg.defaultCode + '")';
  try {
    const onyx = await qeval("https://rpc.onyx.testnets.gno.land:443", expr);
    check("qeval VerifyChain(defaultCode) on Onyx = true",
      onyx.includes("(true bool)"), onyx.slice(0, 200));
  } catch (e) { check("qeval VerifyChain(defaultCode) on Onyx = true", false, String(e)); }
  try {
    const main = await qeval("https://rpc.gno.land:443", expr);
    /* Before mainnet deploy this must be InvalidPkgPathError (realm
       absent); after a verified mainnet deploy it should be a bool.
       Either is reported verbatim — the check is that the response
       is one of those two known states, never silently assumed. */
    const absent = main.includes("InvalidPkgPathError");
    const present = main.includes("bool)");
    console.log(`INFO mainnet qeval state: ${absent ? "realm absent (InvalidPkgPathError) — switch must NOT be flipped yet" : present ? "realm present" : "unexpected response"}`);
    check("qeval mainnet state is a known state (absent or bool)",
      absent || present, main.slice(0, 200));
  } catch (e) { check("qeval mainnet state is a known state (absent or bool)", false, String(e)); }
}

console.log(`\n${pass} PASS, ${fail} FAIL`);
process.exit(fail ? 1 : 0);
