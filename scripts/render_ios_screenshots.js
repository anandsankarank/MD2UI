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
    background: #1c1c1e;
    color: #ffffff;
    font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "SF Pro Display", "Helvetica Neue", sans-serif;
    display: inline-block;
    min-width: 480px;
    -webkit-font-smoothing: antialiased;
  }
  :root {
    --mdui-font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "SF Pro Display", "Helvetica Neue", sans-serif;
    --mdui-color-background: #1c1c1e;
    --mdui-color-surface: #2c2c2e;
    --mdui-color-surface-subtle: #1c1c1e;
    --mdui-color-card-bg: #2c2c2e;
    --mdui-color-card-border: #38383a;
    --mdui-color-border: #38383a;
    --mdui-color-text: #ffffff;
    --mdui-color-heading: #ffffff;
    --mdui-color-text-muted: #8e8e93;
    --mdui-radius-card: 16px;
    --mdui-radius-button: 12px;
    --mdui-color-primary: #0a84ff;
    --mdui-color-primary-text: #ffffff;
    --mdui-color-primary-hover: #0071e3;
    --mdui-color-secondary: #3a3a3c;
    --mdui-color-secondary-text: #ffffff;
    --mdui-color-destructive: #ff453a;
    --mdui-color-destructive-text: #ffffff;
    --mdui-color-success: #30d158;
    --mdui-color-success-bg: rgba(48, 209, 88, 0.15);
    --mdui-color-warning: #ffd60a;
    --mdui-color-info: #64d2ff;
    --mdui-action-padding: 11px 22px;
    --mdui-action-font-weight: 600;
  }
  .mdui-card {
    border-radius: 16px !important;
    background: #2c2c2e !important;
    border: 1px solid #38383a !important;
    padding: 18px !important;
  }
  .mdui-action-btn {
    border-radius: 12px !important;
    font-weight: 600 !important;
    letter-spacing: -0.2px !important;
  }
  .mdui-action-btn.mdui-action-primary {
    background-color: #0a84ff !important;
    color: #ffffff !important;
  }
  .mdui-action-btn.mdui-action-secondary {
    background-color: #3a3a3c !important;
    color: #ffffff !important;
    border: none !important;
  }
  .mdui-action-btn.mdui-action-destructive {
    background-color: #ff453a !important;
    color: #ffffff !important;
  }
  .mdui-action-btn.mdui-action-ghost {
    background-color: transparent !important;
    color: #0a84ff !important;
    border: 1px solid #38383a !important;
  }
  .mdui-chip-btn, .mdui-segmented-btn {
    border-radius: 10px !important;
  }
</style>
<script>${bundleJs}<\/script>
</head>
<body>
  <a-mdui theme="dark">${content.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")}</a-mdui>
</body>
</html>`;

  const tmpHtml = `/tmp/ios-${name}.html`;
  fs.writeFileSync(tmpHtml, html, "utf8");
  const outPng = path.join(ROOT, "docs/assets", `${name}-ios-preview.png`);

  try {
    execSync(`"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --window-size=520,620 --user-data-dir=/tmp/chrome-ios-profile --screenshot="${outPng}" "file://${tmpHtml}"`, { stdio: "ignore" });
    const sz = fs.statSync(outPng).size;
    console.log(`✅ Generated: ${name}-ios-preview.png (${sz} bytes)`);
  } catch (err) {
    console.error(`❌ Failed ${name}:`, err.message);
  }
}
