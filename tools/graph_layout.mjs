#!/usr/bin/env node
// Precompute the 3D layout for docs/graph so the page opens instantly (optional: without data/layout.json the page
// computes the same layout in a web worker). Uses the vendored d3-force-3d bundle; no npm install needed.
//   node tools/graph_layout.mjs
import fs from "node:fs";
import path from "node:path";
import vm from "node:vm";
import { fileURLToPath } from "node:url";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const dir = path.join(root, "docs", "graph");
const ctx = { self: {}, console, setTimeout, clearTimeout, setInterval, clearInterval, performance, Date };
ctx.globalThis = ctx;
vm.createContext(ctx);
for (const f of ["vendor/d3-force-3d.min.js", "layout-core.js"]) vm.runInContext(fs.readFileSync(path.join(dir, f), "utf8"), ctx);
const G = JSON.parse(fs.readFileSync(path.join(dir, "data", "graph.json"), "utf8"));
const links = G.links.concat(G.faultLinks.map(([s, t, l, p]) => [s, t, l + p]));
const TICKS = 260;
const t0 = Date.now();
const pos = ctx.runLayout(ctx.d3 || ctx.self.d3, G.nodes.length, links, TICKS);
const out = Array.from(pos, (v) => Math.round(v * 10) / 10);
fs.writeFileSync(path.join(dir, "data", "layout.json"), JSON.stringify({ ticks: TICKS, n: G.nodes.length, pos: out }) + "\n");
console.log(`  wrote docs/graph/data/layout.json: ${G.nodes.length} acts in ${((Date.now() - t0) / 1000).toFixed(1)} s`);
