// Packs in an instance's packs bucket with no index stored beside them (notebooks/pack-upkeep.md,
// "Packs without an index"). Every way githost stores a pack today fails, and takes the pack back,
// when its index doesn't save (crates/engine/src/ranged.rs store_index), so one without is older
// than indexes, or was listed by hand. The engine still makes the index of such a pack when it
// fills it; this count says whether that code can go.
//
// It lists the bucket, so it sees every stored pack: listed ones, those kept after a rewrite, and
// those of deleted repositories that can still be restored. A cover (`cover-…`) never has an index,
// on purpose, and is left out. Nothing is written.
//
//   R2_ACCOUNT_ID=… R2_ACCESS_KEY_ID=… R2_SECRET_ACCESS_KEY=… node packs-without-index.ts <bucket>
//
// The bucket is the instance's packs bucket (`<prefix>-packs`). Writes a JSON line per pack without
// an index to stdout, and per repository and in all to stderr.
import { createHash, createHmac } from "node:crypto";

const bucket = process.argv[2];
const account = process.env.R2_ACCOUNT_ID;
const keyId = process.env.R2_ACCESS_KEY_ID;
const secret = process.env.R2_SECRET_ACCESS_KEY;
if (bucket === undefined || !account || !keyId || !secret) {
  console.error("usage: R2_ACCOUNT_ID=… R2_ACCESS_KEY_ID=… R2_SECRET_ACCESS_KEY=… node packs-without-index.ts <bucket>");
  process.exit(2);
}
const host = `${account}.r2.cloudflarestorage.com`;

const sha = (s: string): string => createHash("sha256").update(s).digest("hex");
const hmac = (k: Buffer | string, s: string): Buffer => createHmac("sha256", k).update(s).digest();
const enc = (s: string): string => encodeURIComponent(s).replace(/[!'()*]/g, (c) => "%" + c.charCodeAt(0).toString(16).toUpperCase());

/** One page of ListObjectsV2 under `packs/`, signed with SigV4. → keys and sizes, and the next token. */
async function page(token: string | undefined): Promise<{ keys: { key: string; size: number }[]; next: string | undefined }> {
  const params: [string, string][] = [["list-type", "2"], ["prefix", "packs/"], ["max-keys", "1000"]];
  if (token !== undefined) params.push(["continuation-token", token]);
  const query = params
    .map(([k, v]) => [enc(k), enc(v)])
    .sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0))
    .map(([k, v]) => `${k}=${v}`)
    .join("&");
  const now = new Date().toISOString().replace(/[-:]/g, "").replace(/\.\d+/, "");
  const day = now.slice(0, 8);
  const empty = sha("");
  const canonical = ["GET", `/${bucket}`, query, `host:${host}`, `x-amz-content-sha256:${empty}`, `x-amz-date:${now}`, "", "host;x-amz-content-sha256;x-amz-date", empty].join("\n");
  const scope = `${day}/auto/s3/aws4_request`;
  const toSign = ["AWS4-HMAC-SHA256", now, scope, sha(canonical)].join("\n");
  const signing = hmac(hmac(hmac(hmac("AWS4" + secret, day), "auto"), "s3"), "aws4_request");
  const signature = createHmac("sha256", signing).update(toSign).digest("hex");
  const res = await fetch(`https://${host}/${bucket}?${query}`, {
    headers: {
      "x-amz-date": now,
      "x-amz-content-sha256": empty,
      authorization: `AWS4-HMAC-SHA256 Credential=${keyId}/${scope}, SignedHeaders=host;x-amz-content-sha256;x-amz-date, Signature=${signature}`,
    },
  });
  const xml = await res.text();
  if (!res.ok) throw new Error(`list: ${String(res.status)} ${xml.slice(0, 500)}`);
  const unescape = (s: string): string => s.replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/&quot;/g, '"').replace(/&apos;/g, "'").replace(/&amp;/g, "&");
  const keys = [...xml.matchAll(/<Contents>([\s\S]*?)<\/Contents>/g)].map((m) => ({
    key: unescape(/<Key>([\s\S]*?)<\/Key>/.exec(m[1] ?? "")?.[1] ?? ""),
    size: Number(/<Size>(\d+)<\/Size>/.exec(m[1] ?? "")?.[1] ?? "0"),
  }));
  const truncated = /<IsTruncated>true<\/IsTruncated>/.test(xml);
  const next = /<NextContinuationToken>([\s\S]*?)<\/NextContinuationToken>/.exec(xml)?.[1];
  return { keys, next: truncated && next !== undefined ? unescape(next) : undefined };
}

const packs = new Map<string, number>();
const indexes = new Set<string>();
let listed = 0;
for (let token: string | undefined, first = true; first || token !== undefined; first = false) {
  const p = await page(token);
  for (const { key, size } of p.keys) {
    listed++;
    if (key.includes("/cover-")) continue;
    if (key.endsWith(".pack")) packs.set(key.slice(0, -".pack".length), size);
    else if (key.endsWith(".idx")) indexes.add(key.slice(0, -".idx".length));
  }
  token = p.next;
}

const byRepo = new Map<string, { packs: number; without: number; bytes: number }>();
for (const [stem, size] of packs) {
  const repo = stem.split("/")[1] ?? "?";
  const r = byRepo.get(repo) ?? { packs: 0, without: 0, bytes: 0 };
  r.packs++;
  if (!indexes.has(stem)) {
    r.without++;
    r.bytes += size;
    console.log(JSON.stringify({ repo, key: stem.slice("packs/".length) + ".pack", bytes: size }));
  }
  byRepo.set(repo, r);
}
for (const [repo, r] of [...byRepo].filter(([, r]) => r.without > 0).sort(([a], [b]) => (a < b ? -1 : 1)))
  console.error(`${repo}: ${String(r.without)} of ${String(r.packs)} packs without an index, ${String(r.bytes)} bytes`);
const without = [...byRepo.values()].reduce((n, r) => n + r.without, 0);
console.error(`${String(listed)} keys listed; ${String(packs.size)} packs in ${String(byRepo.size)} repositories; ${String(without)} without an index`);
