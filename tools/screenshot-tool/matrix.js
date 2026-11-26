#!/usr/bin/env node

import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";
import { capturePlatformScreenshot } from "./index.js";
import { STYLES } from "./styles.js";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "../..");
const SAMPLES_DIR = path.join(ROOT, "docs/samples");
const OUTPUT_DIR = path.join(ROOT, "docs/assets/matrix");

const COMPONENTS = [
  "buttons",
  "containers",
  "callouts",
  "inputs",
  "tables",
  "metrics",
  "accordions",
  "typography"
];

const PLATFORMS = ["web", "ios", "android"];
const STYLE_KEYS = ["dark", "light", "brand-accent"];

async function runMatrix() {
  console.log("==========================================================");
  console.log("🚀 A-MDUI Automated Multi-Component Multi-Style Test Matrix");
  console.log("==========================================================");
  console.log(`Components: ${COMPONENTS.length}`);
  console.log(`Styles    : ${STYLE_KEYS.join(", ")}`);
  console.log(`Platforms : ${PLATFORMS.join(", ")}`);
  console.log(`Total Runs: ${COMPONENTS.length * STYLE_KEYS.length * PLATFORMS.length} screenshots\n`);

  if (!fs.existsSync(OUTPUT_DIR)) {
    fs.mkdirSync(OUTPUT_DIR, { recursive: true });
  }

  const matrixResults = [];

  for (const comp of COMPONENTS) {
    const samplePath = path.join(SAMPLES_DIR, `${comp}.mdui`);
    if (!fs.existsSync(samplePath)) {
      console.warn(`⚠️ Warning: sample not found: ${samplePath}`);
      continue;
    }
    const mdui = fs.readFileSync(samplePath, "utf8");

    for (const style of STYLE_KEYS) {
      const rowItem = { component: comp, style, captures: {} };

      for (const platform of PLATFORMS) {
        const filename = `${comp}-${platform}-${style}.png`;
        const outputPath = path.join(OUTPUT_DIR, filename);

        process.stdout.write(`Capturing ${comp} [${style}] on ${platform.toUpperCase()}... `);
        const res = await capturePlatformScreenshot({
          mdui,
          platform,
          style,
          outputPath
        });

        if (res.success) {
          process.stdout.write(`✅ (${res.size} B)\n`);
          rowItem.captures[platform] = filename;
        } else {
          process.stdout.write(`❌ (${res.error})\n`);
          rowItem.captures[platform] = null;
        }
      }

      matrixResults.push(rowItem);
    }
  }

  // Generate interactive HTML matrix report
  generateReport(matrixResults);

  // Sync default platform previews into docs/assets/ and update docs/index.html
  const assetsDir = path.join(ROOT, "docs/assets");
  for (const comp of COMPONENTS) {
    const webSrc = path.join(OUTPUT_DIR, `${comp}-web-dark.png`);
    const iosSrc = path.join(OUTPUT_DIR, `${comp}-ios-dark.png`);
    const androidSrc = path.join(OUTPUT_DIR, `${comp}-android-dark.png`);
    if (fs.existsSync(webSrc)) fs.copyFileSync(webSrc, path.join(assetsDir, `${comp}-preview.png`));
    if (fs.existsSync(iosSrc)) fs.copyFileSync(iosSrc, path.join(assetsDir, `${comp}-ios-preview.png`));
    if (fs.existsSync(androidSrc)) fs.copyFileSync(androidSrc, path.join(assetsDir, `${comp}-android-preview.png`));
  }

  // Auto-update docs/index.html catalog showcase
  try {
    const { execSync } = await import("child_process");
    execSync("node scripts/update_catalog_with_all_platforms.js", { cwd: ROOT, stdio: "ignore" });
    console.log("✅ Auto-synced updated screenshots into docs/index.html");
  } catch (err) {
    console.warn("⚠️ Could not auto-sync docs/index.html:", err.message);
  }

  console.log("\n==========================================================");
  console.log("🎉 Multi-Platform Screenshot Matrix Automation Complete!");
  console.log(`📁 Output Directory: ${OUTPUT_DIR}`);
  console.log(`🌐 Visual Report   : ${path.join(OUTPUT_DIR, "index.html")}`);
  console.log("==========================================================");
}

function generateReport(results) {
  const html = `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>A-MDUI Multi-Platform Screenshot Matrix</title>
  <style>
    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
      background: #0f172a;
      color: #f8fafc;
      margin: 0;
      padding: 32px;
    }
    h1 { margin-bottom: 8px; font-size: 2rem; }
    p.lead { color: #94a3b8; margin-top: 0; margin-bottom: 32px; }
    .matrix-card {
      background: #1e293b;
      border: 1px solid #334155;
      border-radius: 12px;
      padding: 24px;
      margin-bottom: 32px;
    }
    .matrix-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 16px;
      border-bottom: 1px solid #334155;
      padding-bottom: 12px;
    }
    .badge {
      display: inline-block;
      padding: 4px 10px;
      border-radius: 9999px;
      font-size: 0.8rem;
      font-weight: 600;
      background: #3b82f6;
      color: #fff;
    }
    .badge.style { background: #8b5cf6; }
    .grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 20px;
    }
    .grid-col {
      background: #0f172a;
      border: 1px solid #334155;
      border-radius: 8px;
      padding: 12px;
      text-align: center;
    }
    .grid-col h4 { margin: 8px 0 12px 0; font-size: 1rem; color: #cbd5e1; }
    img {
      max-width: 100%;
      height: auto;
      border-radius: 6px;
      border: 1px solid #1e293b;
      box-shadow: 0 4px 12px rgba(0,0,0,0.4);
    }
  </style>
</head>
<body>
  <h1>A-MDUI Multi-Platform Screenshot Matrix</h1>
  <p class="lead">Automated visual snapshot across Web, iOS, and Android runtimes across multiple style variants.</p>

  ${results.map(r => `
    <div class="matrix-card">
      <div class="matrix-header">
        <h3 style="margin:0; text-transform: capitalize;">${r.component}</h3>
        <span class="badge style">Style: ${r.style}</span>
      </div>
      <div class="grid">
        <div class="grid-col">
          <h4>🌐 Web (@a-mdui/web)</h4>
          ${r.captures.web ? `<img src="${r.captures.web}" alt="Web">` : `<p>Failed</p>`}
        </div>
        <div class="grid-col">
          <h4>🍎 iOS (AMarkdownUI / SwiftUI)</h4>
          ${r.captures.ios ? `<img src="${r.captures.ios}" alt="iOS">` : `<p>Failed</p>`}
        </div>
        <div class="grid-col">
          <h4>🤖 Android (a-mdui-android / Compose)</h4>
          ${r.captures.android ? `<img src="${r.captures.android}" alt="Android">` : `<p>Failed</p>`}
        </div>
      </div>
    </div>
  `).join("")}
</body>
</html>`;

  fs.writeFileSync(path.join(OUTPUT_DIR, "index.html"), html, "utf8");
}

runMatrix().catch(console.error);
