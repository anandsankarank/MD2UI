# A-MDUI Multi-Platform Screenshot Capture Tool & Test Automation

A standalone automated tool and CLI harness for rendering any A-MarkdownUI (`.mdui`) snippet or component across **Web**, **iOS**, and **Android** and capturing high-fidelity PNG screenshots in any style or theme.

> **Design Principle**: This tool runs completely outside the platform libraries (`packages/web`, `packages/swift`, `packages/android`). No library code is ever modified to take screenshots.

---

## 1. Quick Start via CLI

### Capture a Single Component across All Platforms
```bash
npm run capture -- --input docs/samples/buttons.mdui --platform all --style dark
```

### Capture Inline Markdown Content
```bash
npm run capture -- --content "::: card\n### Flight Booking\n[Confirm](action:book){primary}\n:::" --name flight-card
```

### Capture for a Specific Platform & Style
```bash
npm run capture -- --input docs/samples/callouts.mdui --platform ios --style light
npm run capture -- --input docs/samples/inputs.mdui --platform android --style brand-accent
```

---

## 2. CLI Options Reference

| Flag | Short | Default | Description |
| :--- | :---: | :--- | :--- |
| `--input <file>` | `-i` | `null` | Path to `.mdui` file |
| `--content <string>` | `-c` | `null` | Raw `.mdui` markdown text |
| `--name <string>` | `-n` | `"component"` | Output filename base prefix |
| `--platform <p>` | `-p` | `"all"` | Target platform: `web`, `ios`, `android`, or `all` |
| `--style <s>` | `-s` | `"dark"` | Theme preset: `dark`, `light`, `brand-accent` |
| `--output-dir <dir>`| `-o` | `"./screenshots"`| Directory where PNGs are written |

---

## 3. Automated Matrix Runner

To execute the entire multi-component × multi-style test matrix across all 3 platforms at once:

```bash
npm run capture:matrix
```

This automates:
* **8 Component Families**: Buttons, Containers, Callouts, Inputs, Tables, Metrics, Accordions, Typography.
* **3 Style Presets**: Default Dark, Default Light, Brand Accent (Purple).
* **3 Platforms**: Web, iOS, Android.
* **Total Output**: 72 visual snapshots generated into `docs/assets/matrix/`.
* **HTML Test Report**: Creates `docs/assets/matrix/index.html` displaying an interactive visual grid comparison of every component and style.

---

## 4. Programmatic Node.js API

You can also import and automate screenshots programmatically in your tests or sample apps:

```javascript
import { captureAllPlatforms, capturePlatformScreenshot } from "./tools/screenshot-tool/index.js";

// Capture across Web, iOS, and Android
const results = await captureAllPlatforms({
  mdui: `
  ::: card
  ### Interactive Component
  [Submit Action](action:submit){primary}
  :::
  `,
  componentName: "submit-card",
  style: "dark",
  outputDir: "./dist/screenshots"
});

console.log(results.web.outputPath);     // ./dist/screenshots/submit-card-web-dark.png
console.log(results.ios.outputPath);     // ./dist/screenshots/submit-card-ios-dark.png
console.log(results.android.outputPath); // ./dist/screenshots/submit-card-android-dark.png
```

---

## 5. Adding New Styles & Themes

To define new design tokens or custom platform styles, edit [`tools/screenshot-tool/styles.js`](./styles.js):

```javascript
export const STYLES = {
  "my-custom-theme": {
    name: "Fintech Green",
    web: {
      theme: "dark",
      css: `:root { --mdui-color-primary: #10b981; }`
    },
    ios: {
      theme: "dark",
      css: `:root { --mdui-color-primary: #34c759; }`
    },
    android: {
      theme: "dark",
      css: `:root { --mdui-color-primary: #81c784; }`
    }
  }
};
```
