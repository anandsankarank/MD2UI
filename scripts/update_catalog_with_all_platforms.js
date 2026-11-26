import fs from "fs";
import path from "path";
import vm from "vm";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const ASSETS_DIR = path.join(ROOT, "docs/assets");

const components = [
  { id: "buttons", name: "🔘 Buttons & Actions", desc: "Interactive action triggers, button styles, multi-button row layouts, and inline action deep links." },
  { id: "containers", name: "📦 Group Styles & Containers", desc: "Modular containers that encapsulate related information into elevated cards, hero banners, and dialog panels." },
  { id: "callouts", name: "📣 Semantic Callouts", desc: "Contextual alert and information containers with distinct semantic hues, border accents, and icons." },
  { id: "inputs", name: "📝 Form Inputs & Select", desc: "Autonomous interactive form inputs, date/search pickers, segmented selection chips, and validation." },
  { id: "tables", name: "📊 Data Tables & Badges", desc: "Dense tabular data presentation with numeric column alignments, sticky headers, and status pill badges." },
  { id: "metrics", name: "📈 KPI Metric Tiles", desc: "High-visibility metric callouts with automated delta calculation, trending arrows, and polarity styling." },
  { id: "accordions", name: "🎛️ Accordions & Disclosures", desc: "Expandable content disclosure drawers and segmented tab switchers that preserve scroll state." },
  { id: "typography", name: "🔤 Typography & Hierarchy", desc: "Document headings hierarchy (H1–H6), lead body copy, inline code spans, bold, italic, and blockquotes." }
];

function getB64(filename) {
  const p = path.join(ASSETS_DIR, filename);
  if (!fs.existsSync(p)) return "";
  const buf = fs.readFileSync(p);
  return `data:image/png;base64,${buf.toString("base64")}`;
}

function generate3PlatformRow(compId) {
  const webB64 = getB64(`${compId}-preview.png`);
  const iosB64 = getB64(`${compId}-ios-preview.png`);
  const androidB64 = getB64(`${compId}-android-preview.png`);

  return `### Default Theme Multi-Platform Appearance

::: row
::: card
#### 🌐 Web (\`@a-mdui/web\`)
* **Theme**: Modern Slate Dark (\`#0f172a\` / \`#1e293b\`)
* **Geometry**: 8px buttons, 12px cards, 1px border

![Web Preview](${webB64})
:::

::: card
#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI)
* **Theme**: Apple System Grouped Dark (\`#1c1c1e\` / \`#2c2c2e\`)
* **Geometry**: 12px buttons, 16px squircle, hairline border

![iOS Preview](${iosB64})
:::

::: card
#### 🤖 Android (\`a-mdui-android\` / Compose)
* **Theme**: Material Design 3 Dark (\`#141218\` / \`#211f26\`)
* **Geometry**: 9999px full pill buttons, 24px card container

![Android Preview](${androidB64})
:::
:::`;
}

console.log("Updating docs/index.html...");
let indexHtml = fs.readFileSync(path.join(ROOT, "docs/index.html"), "utf8");

const startIdx = indexHtml.indexOf("const PAGES = {");
if (startIdx !== -1) {
  const endIdx = indexHtml.indexOf("};\n", startIdx);
  if (endIdx !== -1) {
    const pagesJs = indexHtml.substring(startIdx + "const PAGES = ".length, endIdx + 1);
    const pagesObj = vm.runInNewContext("(() => (" + pagesJs + "))()");

    for (const comp of components) {
      if (pagesObj[comp.id]) {
        const platformBlock = generate3PlatformRow(comp.id);
        let pageText = pagesObj[comp.id];
        pageText = pageText.replace(/###\s+(?:Platform Preview|Default Theme Multi-Platform Appearance)[\s\S]*?(?=###\s+(?:Design Tokens|2\.\s+Design Tokens)|$)/i, "");
        
        const insertPoint = pageText.search(/###\s+(?:Design Tokens|2\.\s+Design Tokens)/i);
        if (insertPoint !== -1) {
          pagesObj[comp.id] = pageText.slice(0, insertPoint) + platformBlock + "\n\n" + pageText.slice(insertPoint);
        } else {
          pagesObj[comp.id] = pageText + "\n\n" + platformBlock;
        }
        console.log(`✅ Updated page in docs/index.html for: ${comp.id}`);
      }
    }

    if (pagesObj["platforms"]) {
      let platformsMd = `# 📱 Multi-Platform Parity Showcase

All 8 canonical \`.mdui\` component families rendered with native default themes across **Web** (\`@a-mdui/web\`), **iOS** (\`AMarkdownUI\` / SwiftUI), and **Android** (\`a-mdui-android\` / Jetpack Compose).

---
`;
      for (const comp of components) {
        platformsMd += `\n## ${comp.name}\n\n${generate3PlatformRow(comp.id)}\n\n---\n`;
      }
      pagesObj["platforms"] = platformsMd;
      console.log("✅ Updated platforms showcase page with all 8 component comparisons!");
    }

    const updatedPagesJson = JSON.stringify(pagesObj);
    indexHtml = indexHtml.substring(0, startIdx) + `const PAGES = ${updatedPagesJson};\n` + indexHtml.substring(endIdx + 3);
    fs.writeFileSync(path.join(ROOT, "docs/index.html"), indexHtml, "utf8");
    console.log("✅ Successfully updated docs/index.html");
  } else {
    console.error("❌ Could not find end of PAGES object");
  }
} else {
  console.error("❌ Could not find const PAGES in docs/index.html");
}
