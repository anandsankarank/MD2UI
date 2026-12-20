const fs = require("fs");
const path = require("path");
const { execSync } = require("child_process");

const ROOT = path.resolve(__dirname, "..");
const bundlePath = path.join(ROOT, "packages/web/dist/a-mdui.bundle.js");
const bundleJs = fs.readFileSync(bundlePath, "utf8");

const components = [
  "buttons", "containers", "callouts", "inputs", "tables", "metrics", "accordions", "typography"
];

for (const name of components) {
  const samplePath = path.join(ROOT, "docs/samples", `${name}.mdui`);
  const content = fs.readFileSync(samplePath, "utf8");

  const html = `<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<style>
  * { box-sizing: border-box; }
  body {
    margin: 0;
    padding: 24px;
    background: #141218;
    color: #e6e0e9;
    font-family: Roboto, -apple-system, sans-serif;
    display: inline-block;
    min-width: 480px;
  }
  :root {
    --mdui-font-family: Roboto, -apple-system, sans-serif;
    --mdui-color-background: #141218;
    --mdui-color-surface: #211f26;
    --mdui-color-surface-subtle: #1d1b20;
    --mdui-color-card-bg: #211f26;
    --mdui-color-card-border: #49454f;
    --mdui-color-border: #49454f;
    --mdui-color-text: #e6e0e9;
    --mdui-color-heading: #e6e0e9;
    --mdui-color-text-muted: #938f99;
    --mdui-radius-card: 24px;
    --mdui-radius-button: 9999px;
    --mdui-color-primary: #d0bcff;
    --mdui-color-primary-text: #381e72;
    --mdui-color-primary-hover: #b69df8;
    --mdui-color-secondary: #4a4458;
    --mdui-color-secondary-text: #e8def8;
    --mdui-color-destructive: #f2b8b5;
    --mdui-color-destructive-text: #601410;
    --mdui-color-success: #a8e6cf;
    --mdui-color-success-bg: #1e3a2f;
    --mdui-color-warning: #ffd180;
    --mdui-color-info: #7fd5ff;
    --mdui-action-padding: 10px 24px;
    --mdui-action-font-weight: 500;
  }
  .mdui-card {
    border-radius: 24px !important;
    background: #211f26 !important;
    border: 1px solid #49454f !important;
    padding: 20px !important;
  }
  .mdui-action-btn {
    border-radius: 9999px !important;
    font-weight: 600 !important;
    letter-spacing: 0.1px !important;
  }
  .mdui-action-btn.mdui-action-primary {
    background-color: #d0bcff !important;
    color: #381e72 !important;
  }
  .mdui-action-btn.mdui-action-secondary {
    background-color: #4a4458 !important;
    color: #e8def8 !important;
    border: none !important;
  }
  .mdui-action-btn.mdui-action-destructive {
    background-color: #f2b8b5 !important;
    color: #601410 !important;
  }
  .mdui-action-btn.mdui-action-ghost {
    background-color: transparent !important;
    color: #d0bcff !important;
    border: 1px solid #79747e !important;
  }
  .mdui-chip-btn, .mdui-segmented-btn {
    border-radius: 8px !important;
  }
</style>
<script>${bundleJs}<\/script>
</head>
<body>
  <a-mdui theme="dark">${content.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")}</a-mdui>
</body>
</html>`;

  const tmpHtml = `/tmp/android-${name}.html`;
  fs.writeFileSync(tmpHtml, html, "utf8");
  const outPng = path.join(ROOT, "docs/assets", `${name}-android-preview.png`);

  try {
    execSync(`"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --window-size=520,620 --user-data-dir=/tmp/chrome-android-profile --screenshot="${outPng}" "file://${tmpHtml}"`, { stdio: "ignore" });
    const sz = fs.statSync(outPng).size;
    console.log(`✅ Generated: ${name}-android-preview.png (${sz} bytes)`);
  } catch (err) {
    console.error(`❌ Failed ${name}:`, err.message);
  }
}
