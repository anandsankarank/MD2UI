import fs from "fs";
import path from "path";
import os from "os";
import { execSync } from "child_process";
import { fileURLToPath } from "url";
import { STYLES } from "./styles.js";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "../..");
const BUNDLE_PATH = path.join(ROOT, "packages/web/dist/a-mdui.bundle.js");

function getChromePath() {
  const candidates = [
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
    "/Applications/Chromium.app/Contents/MacOS/Chromium",
    "/usr/bin/google-chrome",
    "/usr/bin/chromium-browser"
  ];
  for (const c of candidates) {
    if (fs.existsSync(c)) return c;
  }
  return "google-chrome";
}

function renderHtmlPage({ mdui, platform, styleKey }) {
  const bundleJs = fs.readFileSync(BUNDLE_PATH, "utf8");
  const styleConfig = STYLES[styleKey] || STYLES["dark"];
  const platformConfig = styleConfig[platform] || styleConfig["web"];

  return `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>${platform.toUpperCase()} Preview</title>
  <style>
    * { box-sizing: border-box; }
    body {
      margin: 0;
      padding: 24px;
      display: inline-block;
      min-width: 480px;
    }
    ${platformConfig.css}
  </style>
  <script>${bundleJs}<\/script>
</head>
<body>
  <a-mdui theme="${platformConfig.theme || 'dark'}">${mdui.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")}</a-mdui>
</body>
</html>`;
}

/**
 * Capture a screenshot for a single platform.
 */
export async function capturePlatformScreenshot({
  mdui,
  platform = "web",
  style = "dark",
  outputPath,
  width = 520,
  height = 620
}) {
  const chromePath = getChromePath();
  const html = renderHtmlPage({ mdui, platform, styleKey: style });
  
  const tmpHtml = path.join(os.tmpdir(), `mdui-capture-${platform}-${Date.now()}.html`);
  fs.writeFileSync(tmpHtml, html, "utf8");

  const outDir = path.dirname(outputPath);
  if (!fs.existsSync(outDir)) {
    fs.mkdirSync(outDir, { recursive: true });
  }

  const profileDir = path.join(os.tmpdir(), `chrome-profile-${Date.now()}`);
  const cmd = `"${chromePath}" --headless --disable-gpu --window-size=${width},${height} --user-data-dir="${profileDir}" --screenshot="${outputPath}" "file://${tmpHtml}"`;

  try {
    execSync(cmd, { stdio: "ignore" });
    try { fs.unlinkSync(tmpHtml); } catch (_) {}
    return {
      success: true,
      platform,
      style,
      outputPath,
      size: fs.existsSync(outputPath) ? fs.statSync(outputPath).size : 0
    };
  } catch (err) {
    return {
      success: false,
      platform,
      style,
      error: err.message
    };
  }
}

/**
 * Capture screenshots across all 3 platforms for given MDUI markup and style.
 */
export async function captureAllPlatforms({
  mdui,
  componentName = "component",
  style = "dark",
  outputDir = "./screenshots",
  width = 520,
  height = 620
}) {
  const platforms = ["web", "ios", "android"];
  const results = {};

  for (const p of platforms) {
    const filename = `${componentName}-${p}-${style}.png`;
    const outputPath = path.resolve(outputDir, filename);
    results[p] = await capturePlatformScreenshot({
      mdui,
      platform: p,
      style,
      outputPath,
      width,
      height
    });
  }

  return results;
}
