/**
 * Runs a command with `gh` pointed at a local githost as a GitHub Enterprise host.
 *
 * gh treats `github.localhost` as github.com's twin, so it hides faults that show on githost.ai. Any
 * other host is an Enterprise one, which gh reaches only over https. This puts an https port on
 * loopback in front of the local server, with a certificate made for the run and trusted by nothing
 * but the command's own process (Go reads SSL_CERT_FILE on macOS too, as gh 2.107.0 is built).
 *
 *   GH_ENTERPRISE_TOKEN=… node gh-enterprise.ts http://127.0.0.1:8811 gh issue list -R localhost:18443/me/repo
 *   GH_ENTERPRISE_TOKEN=… node gh-enterprise.ts http://127.0.0.1:8811 node gh-live.ts
 */
import { execFileSync, spawn } from "node:child_process";
import { mkdtempSync, readFileSync, rmSync } from "node:fs";
import { request, type IncomingMessage, type ServerResponse } from "node:http";
import { createServer } from "node:https";
import { tmpdir } from "node:os";
import { join } from "node:path";

const PORT = 18443;
const [target, command, ...rest] = process.argv.slice(2);
if (target === undefined || command === undefined) {
  throw new Error("usage: gh-enterprise.ts <http://host:port> <command> [args…]");
}
const upstream = new URL(target);
const folder = mkdtempSync(join(tmpdir(), "gh-enterprise-"));
const key = join(folder, "key.pem");
const cert = join(folder, "cert.pem");
execFileSync("openssl", [
  "req", "-x509", "-newkey", "rsa:2048", "-nodes", "-keyout", key, "-out", cert, "-days", "2",
  "-subj", "/CN=localhost", "-addext", "subjectAltName=DNS:localhost", "-addext", "extendedKeyUsage=serverAuth",
], { stdio: "ignore" });

function pass(incoming: IncomingMessage, outgoing: ServerResponse): void {
  const onward = request(
    new URL(incoming.url ?? "/", upstream),
    { method: incoming.method, headers: { ...incoming.headers, host: upstream.host } },
    (answer) => {
      outgoing.writeHead(answer.statusCode ?? 502, answer.headers);
      answer.pipe(outgoing);
    },
  );
  onward.on("error", (error) => {
    outgoing.writeHead(502, { "content-type": "text/plain" });
    outgoing.end(`gh-enterprise: ${error.message}\n`);
  });
  incoming.pipe(onward);
}

const server = createServer({ key: readFileSync(key), cert: readFileSync(cert) }, pass);
server.listen(PORT, "127.0.0.1", () => {
  const child = spawn(command, rest, {
    stdio: "inherit",
    // A config folder of its own, so no account saved on this machine is read or used, and a cache of
    // its own, since gh keeps a host's /meta for a while.
    env: { ...process.env, GH_HOST: `localhost:${PORT}`, GH_CONFIG_DIR: folder, XDG_CACHE_HOME: folder, SSL_CERT_FILE: cert, NO_PROXY: "localhost" },
  });
  child.on("close", (code) => {
    rmSync(folder, { recursive: true });
    process.exit(code ?? 1);
  });
});
