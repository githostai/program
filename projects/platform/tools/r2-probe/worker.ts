// What real R2 does, which local development can't prove: a put cut short leaves nothing under its
// key and leaves an object already there as it was; and the ETag of an object put in parts is made
// from its parts' MD5s. Touches only keys under `probe-<random>/` in the bucket it's given, which it
// deletes at the end. Answers JSON: each check and whether it held.
interface Env {
  readonly BUCKET: R2Bucket;
}

const MIB = 1 << 20;
const hex = (b: ArrayBuffer): string =>
  [...new Uint8Array(b)].map((x) => x.toString(16).padStart(2, "0")).join("");
const md5 = (b: Uint8Array): Promise<ArrayBuffer> =>
  crypto.subtle.digest("MD5", b);
const filled = (n: number, seed: number): Uint8Array =>
  new Uint8Array(n).map((_, i) => (i * 31 + (i >> 12) * 7 + seed) % 251);

/** A body that says `size` bytes and fails `short` before its end. */
function cut(
  body: Uint8Array,
  short: number,
): { stream: ReadableStream; piped: Promise<string> } {
  const fixed = new FixedLengthStream(body.length);
  let at = 0;
  const source = new ReadableStream<Uint8Array>({
    pull(c) {
      const end = Math.min(at + 65536, body.length - short);
      if (at >= end) return c.error(new Error("cut short"));
      c.enqueue(body.slice(at, end));
      at = end;
    },
  });
  const piped = source.pipeTo(fixed.writable).then(
    () => "finished",
    () => "failed",
  );
  return { stream: fixed.readable, piped };
}

const outcome = (p: Promise<unknown>): Promise<string> =>
  p.then(
    () => "resolved",
    () => "rejected",
  );

export default {
  async fetch(_req: Request, env: Env): Promise<Response> {
    const at = `probe-${crypto.randomUUID()}`;
    const r2 = env.BUCKET;
    const keys = [`${at}/new`, `${at}/old`, `${at}/parts`, `${at}/whole`];
    const [fresh, old, parts, whole] = keys as [string, string, string, string];
    const said: Record<string, unknown> = {};
    try {
      const body = filled(8 * MIB, 1);
      // The last 48 bytes never come.
      const a = cut(body, 48);
      said["cut put, new key"] = await outcome(r2.put(fresh, a.stream));
      await a.piped;
      said["nothing under the new key"] = (await r2.head(fresh)) === null;

      const before = filled(1 * MIB, 2);
      await r2.put(old, before);
      const b = cut(body, 48);
      said["cut put, key in use"] = await outcome(r2.put(old, b.stream));
      await b.piped;
      const kept = await r2.get(old);
      said["the object there is as it was"] =
        kept !== null &&
        hex(await md5(new Uint8Array(await kept.arrayBuffer()))) ===
          hex(await md5(before));

      const one = await r2.put(whole, body);
      said["whole put's ETag is its MD5"] = one.etag === hex(await md5(body));

      const up = await r2.createMultipartUpload(parts);
      const pieces = [filled(5 * MIB, 3), filled(5 * MIB, 4), filled(99, 5)];
      const c = cut(pieces[0] ?? body, 48);
      said["cut part"] = await outcome(up.uploadPart(1, c.stream));
      await c.piped;
      const sent = [];
      const sums: Uint8Array[] = [];
      for (const [i, p] of pieces.entries()) {
        sent.push(await up.uploadPart(i + 1, p));
        sums.push(new Uint8Array(await md5(p)));
      }
      const done = await up.complete(sent);
      const all = new Uint8Array(sums.flatMap((s) => [...s]));
      const want = `${hex(await md5(all))}-${String(pieces.length)}`;
      said["parts' ETag is the MD5 of their MD5s"] = done.etag === want;
      said["head says the same ETag"] =
        (await r2.head(parts))?.etag === want;
      said["got"] = done.etag;
      said["expected"] = want;
    } finally {
      await r2.delete(keys);
    }
    return Response.json(said);
  },
};
