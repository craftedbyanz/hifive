/**
 * Recorded media the app downloads on demand, shipped with the Worker as
 * static assets beside the catalog (docs/dictation-plan.md).
 *
 * - `GET /v1/media/dictation/<lang>/<lesson>.<sha12>.m4a` gives a recorded
 *   dictation lesson's audio, built by vilex's `dictation` command. Only a
 *   signed-in learner may fetch it. A file's name carries its content hash,
 *   so it never changes once published and is cached for a year. The text
 *   pack that lists the lessons is in the catalog (`src/catalog.ts`).
 */
const dictationAudio = /^\/v1\/media\/dictation\/([a-z]{2,3})\/(\d{1,9}\.[0-9a-f]{12}\.m4a)$/;

/** The media file [url] names, or null when it names none. */
export async function serveMedia(request: Request, url: URL, files: Fetcher): Promise<Response | null> {
  const match = dictationAudio.exec(url.pathname);
  if (!match) return null;
  const headers = new Headers();
  const range = request.headers.get("range");
  if (range) headers.set("range", range);
  const found = await files.fetch(new Request(new URL(`/dictation/${match[1]}/audio/${match[2]}`, url.origin), { headers }));
  if (!found.ok) {
    return Response.json({ error: "not_found" }, { status: 404, headers: { "cache-control": "no-store" } });
  }
  const out = new Headers({ "content-type": "audio/mp4", "cache-control": "private, max-age=31536000, immutable" });
  for (const h of ["content-length", "content-range", "accept-ranges", "etag"]) {
    const v = found.headers.get(h);
    if (v) out.set(h, v);
  }
  return new Response(found.body, { status: found.status, headers: out });
}
