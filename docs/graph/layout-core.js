// Shared force layout: used by layout-worker.js in the browser and by tools/graph_layout.mjs at build time.
// d3-force-3d seeds its own random source, so the same graph always settles into the same layout.
function runLayout(d3, n, links, ticks, onTick) {
  const nodes = Array.from({ length: n }, (_, i) => ({ index: i }));
  const deg = new Uint32Array(n);
  for (const [s, t] of links) { deg[s]++; deg[t]++; }
  const ls = links.map(([s, t, w]) => ({ source: s, target: t, w }));
  const minDeg = (l) => Math.max(1, Math.min(deg[l.source.index], deg[l.target.index]));
  const sim = d3.forceSimulation(nodes, 3)
    .force("link", d3.forceLink(ls)
      .distance((l) => 34 + 7 * Math.sqrt(minDeg(l)))
      .strength((l) => Math.min(1, 0.7 / minDeg(l)) * (1 + Math.log1p(l.w) * 0.12)))
    .force("charge", d3.forceManyBody().strength((d) => -40 - 9 * Math.sqrt(deg[d.index])).theta(0.9).distanceMax(1400))
    .force("x", d3.forceX(0).strength((d) => (deg[d.index] ? 0.02 : 0.05)))
    .force("y", d3.forceY(0).strength((d) => (deg[d.index] ? 0.02 : 0.05)))
    .force("z", d3.forceZ(0).strength((d) => (deg[d.index] ? 0.02 : 0.05)))
    .alphaDecay(1 - Math.pow(0.001, 1 / ticks))
    .stop();
  const pos = new Float32Array(n * 3);
  const fill = () => {
    for (let i = 0; i < n; i++) { const d = nodes[i]; pos[i * 3] = d.x; pos[i * 3 + 1] = d.y; pos[i * 3 + 2] = d.z; }
    return pos;
  };
  for (let k = 0; k < ticks; k++) {
    sim.tick();
    if (onTick && k % 4 === 3) onTick(fill(), k + 1, false);
  }
  return fill();
}
