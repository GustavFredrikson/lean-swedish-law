// Fallback when data/layout.json is missing: compute the layout off the main thread and stream it.
importScripts("vendor/d3-force-3d.min.js", "layout-core.js");
self.onmessage = (ev) => {
  const { n, links, ticks } = ev.data;
  const post = (p, k, done) => { const c = p.slice(); self.postMessage({ pos: c, k, done }, [c.buffer]); };
  const p = runLayout(d3, n, links, ticks, post);
  post(p, ticks, true);
};
