import fs from "fs";
import path from "path";
import vm from "vm";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(__dirname, "..");
const ASSETS_DIR = path.join(ROOT, "docs/assets");
const SAMPLES_DIR = path.join(ROOT, "docs/samples");

function getB64(filename) {
  const p = path.join(ASSETS_DIR, filename);
  if (!fs.existsSync(p)) {
    console.warn(`Warning: image not found at ${p}`);
    return "";
  }
  const buf = fs.readFileSync(p);
  return `data:image/png;base64,${buf.toString("base64")}`;
}

function getSampleContent(compId) {
  const p = path.join(SAMPLES_DIR, `${compId}.mdui`);
  if (fs.existsSync(p)) {
    return fs.readFileSync(p, "utf8").trim();
  }
  return "";
}

const COMPONENTS = [
  {
    id: "buttons",
    name: "🔘 Buttons & Actions",
    title: "Buttons & Action Triggers",
    desc: "Interactive action triggers, button styles, multi-button row layouts, and inline action deep links.",
    stylesTable: `| Style Variant | MDUI Declaration Syntax | Semantic Purpose |
| :--- | :--- | :--- |
| **Primary Action** | \`[Confirm Order](action:confirm){primary}\` | Primary workflow submission; bold brand emphasis. |
| **Secondary Action** | \`[Cancel](action:cancel){secondary}\` | Dismissive or neutral action with subtle background. |
| **Destructive Action** | \`[Delete Account](action:delete){destructive}\` | Irreversible or dangerous operations with red alert color. |
| **Ghost Action** | \`[View Details](action:details){ghost}\` | Transparent outline button for tertiary paths. |
| **Action Row: Space Between** | \`[Back]{ghost} ... [Next]{primary}\` | Three dots (\`...\`) push actions to opposite container edges. |
| **Action Row: Right Align** | \`... [Submit]{primary}\` | Leading dots (\`...\`) push the button to the right container edge. |
| **Action Row: Center Align** | \`... [Confirm]{secondary} ...\` | Dots (\`...\`) before and after center the button in the row. |
| **Action Row: Equal Split** | \`[Decline] = [Accept]{primary}\` | Equal sign (\`=\`) divides actions into 50/50 equal-width columns. |
| **Action Link** | \`[Open Docs](https://example.com){btn}\` | Formats an external anchor link as an action button. |`,
    overrides: {
      web: `#### 🌐 Web (\`@a-mdui/web\`) Style Overrides

Customize button appearance using CSS class selectors or custom properties:

\`\`\`css
/* Custom Button Appearance */
.mdui-action-btn-primary {
  background: linear-gradient(135deg, #4f46e5, #7c3aed) !important;
  color: #ffffff !important;
  border-radius: 12px !important;
  font-weight: 700 !important;
  box-shadow: 0 4px 14px rgba(79, 70, 229, 0.4) !important;
}

.mdui-action-btn-destructive {
  background: #e11d48 !important;
  border-radius: 12px !important;
}
\`\`\``,
      ios: `#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI) Style Overrides

Customize button appearance using \`MarkdownTheme\` or action handlers in SwiftUI:

\`\`\`swift
import SwiftUI
import AMarkdownUI

let customTheme = MarkdownTheme(
    primaryColor: .indigo,
    destructiveColor: .red,
    buttonCornerRadius: 14,
    buttonFont: .system(size: 16, weight: .semibold)
)

AMarkdownView(content: mduiContent)
    .markdownTheme(customTheme)
    .onMarkdownAction { actionId, params in
        print("Triggered button action: \\(actionId)")
    }
\`\`\``,
      android: `#### 🤖 Android (\`a-mdui-android\` / Jetpack Compose) Style Overrides

Customize button shapes and colors using \`MarkdownTheme\` in Jetpack Compose:

\`\`\`kotlin
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import io.github.md2ui.MarkdownView
import io.github.md2ui.theme.MarkdownTheme

val customTheme = MarkdownTheme(
    primaryColor = Color(0xFF6366F1),
    destructiveColor = Color(0xFFE11D48),
    buttonShape = RoundedCornerShape(12.dp)
)

MarkdownView(
    content = mduiContent,
    theme = customTheme,
    onAction = { actionId ->
        println("Button action triggered: $actionId")
    }
)
\`\`\``
    }
  },
  {
    id: "containers",
    name: "📦 Group Styles & Containers",
    title: "Group Styles & Containers",
    desc: "Modular containers that encapsulate related information into elevated cards, hero banners, and dialog panels.",
    stylesTable: `| Style Variant | MDUI Declaration Syntax | Semantic Purpose |
| :--- | :--- | :--- |
| **Standard Card** | \`::: card ... :::\` | Elevated surface with border and background padding. |
| **Success Card** | \`::: card {.positive}\` or \`{.success}\` | Success state with green border accent and surface tint. |
| **Alert / Danger Card** | \`::: card {.negative}\` or \`{.danger}\` | Alert state with warning red border accent and surface tint. |
| **Neutral Card** | \`::: card {.neutral}\` | Subtle muted surface for passive grouping. |
| **Hero Banner** | \`::: hero ... :::\` | Full-width prominent banner for milestones or headers. |
| **Multi-Column Row** | \`::: row ... :::\` | Horizontal flex row for side-by-side card arrangements. |
| **Auto-Fit Grid** | \`::: grid ... :::\` | Responsive auto-wrapping grid layout for card collections. |`,
    overrides: {
      web: `#### 🌐 Web (\`@a-mdui/web\`) Style Overrides

Customize container elevation, borders, and backgrounds via CSS:

\`\`\`css
/* Custom Card Container */
.mdui-card {
  background: #1e1b4b !important;
  border: 1px solid #4338ca !important;
  border-radius: 18px !important;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.25) !important;
}

/* Custom Hero Banner */
.mdui-hero {
  background: linear-gradient(135deg, #1e1b4b, #312e81) !important;
  border-radius: 20px !important;
}
\`\`\``,
      ios: `#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI) Style Overrides

Configure container corner radius and background in SwiftUI:

\`\`\`swift
import SwiftUI
import AMarkdownUI

let customTheme = MarkdownTheme(
    cardBackground: Color(hex: "#1e1b4b"),
    cardBorderColor: Color(hex: "#4338ca"),
    cardCornerRadius: 18,
    heroBackground: LinearGradient(colors: [.indigo, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
)

AMarkdownView(content: mduiContent)
    .markdownTheme(customTheme)
\`\`\``,
      android: `#### 🤖 Android (\`a-mdui-android\` / Jetpack Compose) Style Overrides

Customize Card shapes, border, and elevation in Compose:

\`\`\`kotlin
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import io.github.md2ui.MarkdownView
import io.github.md2ui.theme.MarkdownTheme

val customTheme = MarkdownTheme(
    cardBackgroundColor = Color(0xFF1E1B4B),
    cardBorderColor = Color(0xFF4338CA),
    cardShape = RoundedCornerShape(18.dp)
)

MarkdownView(content = mduiContent, theme = customTheme)
\`\`\``
    }
  },
  {
    id: "callouts",
    name: "📣 Semantic Callouts",
    title: "Semantic Callouts",
    desc: "Contextual alert and information banners with distinct semantic hues, border accents, and icons.",
    stylesTable: `| Style Variant | MDUI Declaration Syntax | Semantic Purpose |
| :--- | :--- | :--- |
| **Note Callout** | \`> [!NOTE]\` or \`::: callout {.info}\` | Informational announcements and system updates (Blue). |
| **Tip Callout** | \`> [!TIP]\` or \`::: callout {.success}\` | Best practices, recommendations, and helpful tips (Green). |
| **Important Callout** | \`> [!IMPORTANT]\` | Essential requirements and critical instructions (Purple). |
| **Warning Callout** | \`> [!WARNING]\` or \`::: callout {.warning}\` | Precautionary alerts requiring user attention (Amber). |
| **Caution / Danger** | \`> [!CAUTION]\` or \`::: callout {.danger}\` | High-risk operations and destructive consequences (Red). |`,
    overrides: {
      web: `#### 🌐 Web (\`@a-mdui/web\`) Style Overrides

Override callout accent colors and border styling via CSS:

\`\`\`css
/* Custom Callout Accents */
.mdui-callout-note {
  border-left-color: #38bdf8 !important;
  background: rgba(56, 189, 248, 0.08) !important;
}

.mdui-callout-warning {
  border-left-color: #f59e0b !important;
  background: rgba(245, 158, 11, 0.08) !important;
}
\`\`\``,
      ios: `#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI) Style Overrides

Customize callout border accents and icons in SwiftUI:

\`\`\`swift
import SwiftUI
import AMarkdownUI

let customTheme = MarkdownTheme(
    calloutNoteColor: Color.cyan,
    calloutWarningColor: Color.orange,
    calloutCautionColor: Color.pink,
    calloutCornerRadius: 8
)

AMarkdownView(content: mduiContent)
    .markdownTheme(customTheme)
\`\`\``,
      android: `#### 🤖 Android (\`a-mdui-android\` / Jetpack Compose) Style Overrides

Customize callout colors and border widths in Jetpack Compose:

\`\`\`kotlin
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import io.github.md2ui.MarkdownView
import io.github.md2ui.theme.MarkdownTheme

val customTheme = MarkdownTheme(
    calloutInfoColor = Color(0xFF38BDF8),
    calloutWarningColor = Color(0xFFF59E0B),
    calloutDangerColor = Color(0xFFEF4444)
)

MarkdownView(content = mduiContent, theme = customTheme)
\`\`\``
    }
  },
  {
    id: "inputs",
    name: "📝 Form Inputs & Select",
    title: "Form Inputs & Selection Controls",
    desc: "Autonomous interactive form inputs, date/search pickers, segmented selection chips, and validation.",
    stylesTable: `| Style Variant | MDUI Declaration Syntax | Semantic Purpose |
| :--- | :--- | :--- |
| **Text Field** | \`??? name: text "Full Name" required ???\` | Single-line text input with label and validation. |
| **Numeric Stepper** | \`??? age: number "Age" min=18 max=99 ???\` | Numeric input with step, min, and max bounds. |
| **Date Picker** | \`??? date: date "Departure Date" ???\` | Native calendar modal date picker. |
| **Toggle Switch** | \`??? auto_renew: toggle "Auto Renew" default=true ???\` | Boolean on/off switch control. |
| **Segmented Chips** | \`??? tier: segmented "Tier" options=["A", "B", "C"] default="A" ???\` | Horizontal segmented chips for single selection. |
| **Dropdown Select** | \`??? country: select "Country" options=["US", "UK", "CA"] ???\` | Native dropdown selection list. |`,
    overrides: {
      web: `#### 🌐 Web (\`@a-mdui/web\`) Style Overrides

Customize inputs, focus rings, and selection chips via CSS:

\`\`\`css
/* Custom Input Controls */
.mdui-input-control {
  background: #0f172a !important;
  border: 1px solid #334155 !important;
  border-radius: 10px !important;
  color: #f8fafc !important;
}

.mdui-input-control:focus {
  border-color: #6366f1 !important;
  box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.25) !important;
}

.mdui-segmented-btn[data-selected="true"] {
  background: #6366f1 !important;
  color: #ffffff !important;
}
\`\`\``,
      ios: `#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI) Style Overrides

Customize text fields and segmented pickers in SwiftUI:

\`\`\`swift
import SwiftUI
import AMarkdownUI

let customTheme = MarkdownTheme(
    inputBackground: Color.white.opacity(0.08),
    inputBorderColor: Color.blue,
    inputCornerRadius: 10,
    segmentedSelectedTint: Color.indigo
)

AMarkdownView(content: mduiContent)
    .markdownTheme(customTheme)
    .onMarkdownValueChange { key, val in
        print("Field \(key) updated: \(val)")
    }
\`\`\``,
      android: `#### 🤖 Android (\`a-mdui-android\` / Jetpack Compose) Style Overrides

Configure OutlinedTextField colors and chip styles in Compose:

\`\`\`kotlin
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import io.github.md2ui.MarkdownView
import io.github.md2ui.theme.MarkdownTheme

val customTheme = MarkdownTheme(
    inputBackgroundColor = Color(0xFF0F172A),
    inputBorderColor = Color(0xFF6366F1),
    inputShape = RoundedCornerShape(10.dp)
)

MarkdownView(
    content = mduiContent,
    theme = customTheme,
    onValueChange = { key, value -> println("$key = $value") }
)
\`\`\``
    }
  },
  {
    id: "tables",
    name: "📊 Data Tables & Badges",
    title: "Data Tables & Status Badges",
    desc: "Dense tabular data presentation with numeric column alignments, sticky headers, and status pill badges.",
    stylesTable: `| Style Variant | MDUI Declaration Syntax | Semantic Purpose |
| :--- | :--- | :--- |
| **Standard Table** | \`| Col 1 | Col 2 | Col 3 |\` | Standard GFM tabular data rows. |
| **Left Alignment** | \`| :--- | ... |\` | Aligns text content flush left (default). |
| **Center Alignment** | \`| :---: | ... |\` | Centers text, icons, and small status badges. |
| **Right Alignment** | \`| ---: | ... |\` | Aligns numbers, currencies, and numeric quantities. |
| **Success Badge** | \`[Active]{.badge .success}\` | Green pill badge representing live/healthy state. |
| **Warning Badge** | \`[Pending]{.badge .warning}\` | Amber pill badge representing review/queued state. |
| **Danger Badge** | \`[Failed]{.badge .danger}\` | Red pill badge representing blocked/error state. |
| **Neutral Badge** | \`[Draft]{.badge .neutral}\` | Slate pill badge representing inactive state. |`,
    overrides: {
      web: `#### 🌐 Web (\`@a-mdui/web\`) Style Overrides

Customize table headers, hover rows, and badges via CSS:

\`\`\`css
/* Table Header & Hover */
.mdui-table th {
  background: #1e293b !important;
  color: #f8fafc !important;
  font-weight: 700 !important;
}

.mdui-table tr:hover td {
  background: rgba(99, 102, 241, 0.08) !important;
}

/* Custom Status Badges */
.mdui-badge-success {
  background: rgba(16, 185, 129, 0.2) !important;
  color: #34d399 !important;
}
\`\`\``,
      ios: `#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI) Style Overrides

Configure table cell padding and badge appearance in SwiftUI:

\`\`\`swift
import SwiftUI
import AMarkdownUI

let customTheme = MarkdownTheme(
    tableHeaderBackground: Color.gray.opacity(0.15),
    tableCellPadding: EdgeInsets(top: 10, leading: 14, bottom: 10, trailing: 14),
    badgeCornerRadius: 6
)

AMarkdownView(content: mduiContent)
    .markdownTheme(customTheme)
\`\`\``,
      android: `#### 🤖 Android (\`a-mdui-android\` / Jetpack Compose) Style Overrides

Configure table header background and status badge shapes in Compose:

\`\`\`kotlin
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import io.github.md2ui.MarkdownView
import io.github.md2ui.theme.MarkdownTheme

val customTheme = MarkdownTheme(
    tableHeaderBackground = Color(0xFF1E293B),
    badgeShape = RoundedCornerShape(6.dp)
)

MarkdownView(content = mduiContent, theme = customTheme)
\`\`\``
    }
  },
  {
    id: "metrics",
    name: "📈 KPI Metric Tiles",
    title: "KPI Metric Tiles & Deltas",
    desc: "High-visibility metric callouts with automated delta calculation, trending arrows, and polarity styling.",
    stylesTable: `| Style Variant | MDUI Declaration Syntax | Semantic Purpose |
| :--- | :--- | :--- |
| **Positive Delta** | \`### $128,450 {+14.2% .positive}\` | Positive metric growth with green badge and upward arrow. |
| **Negative Delta** | \`### 1,204 {-3.8% .negative}\` | Negative metric variance with red badge and downward arrow. |
| **Neutral Delta** | \`### 99.98% {.neutral}\` | Static percentage or target metric with subtle gray badge. |
| **Informational** | \`### 4,821 {+5.0% .info}\` | Informational metric delta with blue pill badge. |`,
    overrides: {
      web: `#### 🌐 Web (\`@a-mdui/web\`) Style Overrides

Customize numeral font weight and delta badge styling via CSS:

\`\`\`css
/* Custom Metric Numerals */
.mdui-metric-numeral {
  font-size: 2.25rem !important;
  font-weight: 800 !important;
  letter-spacing: -0.03em !important;
}

.mdui-metric-delta.positive {
  background: rgba(16, 185, 129, 0.2) !important;
  color: #10b981 !important;
  border-radius: 9999px !important;
}
\`\`\``,
      ios: `#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI) Style Overrides

Customize KPI typography and delta styling in SwiftUI:

\`\`\`swift
import SwiftUI
import AMarkdownUI

let customTheme = MarkdownTheme(
    metricNumeralFont: .system(size: 32, weight: .bold, design: .rounded),
    metricDeltaCornerRadius: 8
)

AMarkdownView(content: mduiContent)
    .markdownTheme(customTheme)
\`\`\``,
      android: `#### 🤖 Android (\`a-mdui-android\` / Jetpack Compose) Style Overrides

Customize KPI numeral sizes and delta badge colors in Compose:

\`\`\`kotlin
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.sp
import io.github.md2ui.MarkdownView
import io.github.md2ui.theme.MarkdownTheme

val customTheme = MarkdownTheme(
    metricNumeralSize = 32.sp,
    metricPositiveColor = Color(0xFF10B981),
    metricNegativeColor = Color(0xFFEF4444)
)

MarkdownView(content = mduiContent, theme = customTheme)
\`\`\``
    }
  },
  {
    id: "accordions",
    name: "🎛️ Accordions & Disclosures",
    title: "Accordions & Collapsible Disclosures",
    desc: "Expandable content disclosure drawers and segmented tab switchers that preserve scroll state.",
    stylesTable: `| Style Variant | MDUI Declaration Syntax | Semantic Purpose |
| :--- | :--- | :--- |
| **Standard Accordion** | \`::: accordion "Section Title" ... :::\` | Collapsible drawer with toggle chevron; collapsed by default. |
| **Pre-Expanded Accordion** | \`::: accordion "Section Title" open ... :::\` | Accordion drawer pre-expanded on initial load. |
| **Horizontal Tabs** | \`::: tabs ... :::\` | Horizontal segmented tab row container. |
| **Individual Tab Pane** | \`::: tab "Title" ... :::\` | Content panel for an individual tab within a tabs group. |`,
    overrides: {
      web: `#### 🌐 Web (\`@a-mdui/web\`) Style Overrides

Customize accordion headers and animated disclosure panels via CSS:

\`\`\`css
/* Custom Accordion Header */
.mdui-accordion-header {
  background: #1e293b !important;
  color: #f8fafc !important;
  border-radius: 12px !important;
  padding: 14px 18px !important;
}

.mdui-accordion[open] .mdui-accordion-header {
  border-bottom-left-radius: 0 !important;
  border-bottom-right-radius: 0 !important;
}
\`\`\``,
      ios: `#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI) Style Overrides

Customize disclosure groups in SwiftUI:

\`\`\`swift
import SwiftUI
import AMarkdownUI

let customTheme = MarkdownTheme(
    accordionHeaderBackground: Color.gray.opacity(0.15),
    accordionCornerRadius: 12,
    accordionChevronTint: Color.blue
)

AMarkdownView(content: mduiContent)
    .markdownTheme(customTheme)
\`\`\``,
      android: `#### 🤖 Android (\`a-mdui-android\` / Jetpack Compose) Style Overrides

Configure accordion drawer surface and header shapes in Compose:

\`\`\`kotlin
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import io.github.md2ui.MarkdownView
import io.github.md2ui.theme.MarkdownTheme

val customTheme = MarkdownTheme(
    accordionHeaderColor = Color(0xFF1E293B),
    accordionShape = RoundedCornerShape(12.dp)
)

MarkdownView(content = mduiContent, theme = customTheme)
\`\`\``
    }
  },
  {
    id: "typography",
    name: "🔤 Typography & Hierarchy",
    title: "Typography & Document Hierarchy",
    desc: "Document headings hierarchy (H1–H6), lead body copy, inline code spans, bold, italic, and blockquotes.",
    stylesTable: `| Style Variant | MDUI Declaration Syntax | Semantic Purpose |
| :--- | :--- | :--- |
| **Heading 1 to 6** | \`# H1\` through \`###### H6\` | Hierarchical section and subsection titles. |
| **Inline Formatting** | \`**Bold**\`, \`*Italic*\`, \`~~Strike~~\` | Inline character emphasis and strikeouts. |
| **Inline Code** | \` \`code\` \` | Monospace code badges for parameters and commands. |
| **Blockquote** | \`> Quote content\` | Indented quotation block with colored left border. |
| **Muted Text Span** | \`[Muted description]{muted}\` | Secondary de-emphasized body text. |
| **Semantic Text Span** | \`[Success]{success}\`, \`[Danger]{danger}\` | Status-colored inline text spans. |`,
    overrides: {
      web: `#### 🌐 Web (\`@a-mdui/web\`) Style Overrides

Customize font families, line heights, and gradient headings via CSS:

\`\`\`css
/* Custom Typography */
.mdui-h1 {
  font-size: 2.25rem !important;
  font-weight: 800 !important;
  background: linear-gradient(135deg, #60a5fa, #c084fc);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}

.mdui-paragraph {
  line-height: 1.75 !important;
  color: #cbd5e1 !important;
}
\`\`\``,
      ios: `#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI) Style Overrides

Customize typography scales and fonts in SwiftUI:

\`\`\`swift
import SwiftUI
import AMarkdownUI

let customTheme = MarkdownTheme(
    fontFamily: "Avenir Next",
    heading1Font: .system(size: 32, weight: .bold),
    bodyFont: .system(size: 16, weight: .regular)
)

AMarkdownView(content: mduiContent)
    .markdownTheme(customTheme)
\`\`\``,
      android: `#### 🤖 Android (\`a-mdui-android\` / Jetpack Compose) Style Overrides

Customize typography in Compose using \`MarkdownTheme\`:

\`\`\`kotlin
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.unit.sp
import io.github.md2ui.MarkdownView
import io.github.md2ui.theme.MarkdownTheme

val customTheme = MarkdownTheme(
    fontFamily = FontFamily.SansSerif,
    h1Size = 32.sp,
    bodySize = 16.sp
)

MarkdownView(content = mduiContent, theme = customTheme)
\`\`\``
    }
  }
];

function buildComponentPage(comp) {
  const sample = getSampleContent(comp.id);
  const webB64 = getB64(`${comp.id}-preview.png`);
  const iosB64 = getB64(`${comp.id}-ios-preview.png`);
  const androidB64 = getB64(`${comp.id}-android-preview.png`);

  return `# ${comp.name}

${comp.desc}

---

## 1. Available Styles & MDUI Declaration

${comp.stylesTable}

---

## 2. Sample \`.mdui\` Content

\`\`\`markdown
${sample}
\`\`\`

---

## 3. Platform Visual Appearance (Default Theme)

Select a platform below to inspect its native default theme appearance:

??? preview_${comp.id}: segmented "Choose Platform" options:["Web", "iOS", "Android"] default:"Web"

||| switch preview_${comp.id}
case Web:
::: card
#### 🌐 Web (\`@a-mdui/web\`)
* **Platform Engine**: Web Component / Shadow DOM
* **Default Geometry**: 8px buttons, 12px cards, 1px border

![Web Preview](${webB64})
:::

case iOS:
::: card
#### 🍎 iOS (\`AMarkdownUI\` / SwiftUI)
* **Platform Engine**: Apple SwiftUI / TextKit
* **Default Geometry**: 12px buttons, 16px squircle container, hairline border

![iOS Preview](${iosB64})
:::

case Android:
::: card
#### 🤖 Android (\`a-mdui-android\` / Compose)
* **Platform Engine**: Jetpack Compose Canvas & Surface
* **Default Geometry**: 9999px stadium pill buttons, 24px container

![Android Preview](${androidB64})
:::
|||

---

## 4. Platform Style Overrides

Select a platform below to view code examples for customizing and overriding styles:

??? override_${comp.id}: segmented "Choose Platform" options:["Web", "iOS", "Android"] default:"Web"

||| switch override_${comp.id}
case Web:
::: card
${comp.overrides.web}
:::

case iOS:
::: card
${comp.overrides.ios}
:::

case Android:
::: card
${comp.overrides.android}
:::
|||
`;
}

console.log("Generating documentation pages for all 8 components...");
const pagesObj = {};

// Home Page
pagesObj["home"] = `# A-MDUI Component Gallery & Style System

The authoritative visual specification and design system for \`@a-mdui/core\`, \`@a-mdui/web\`, \`@a-mdui/swift\`, and \`a-mdui-android\`. Select any component card below or from the sidebar to inspect its interactive specification, available styles, sample \`.mdui\` code, platform screenshots, and style override instructions.

::: row
::: card
### 8 {.neutral}
{muted}**Component Families**{}
*All core elements*
:::
::: card
### 100% {.info}
{info}**Native Fidelity**{}
*Web · iOS · Android*
:::
::: card
### Segmented {.success}
{success}**Live Controls**{}
*Interactive switches*
:::
:::

---

## Component Catalog

::: row
::: card
### 🔘 Buttons & Actions
Interactive action triggers, button styles, multi-button row layouts, and inline action deep links.
* **7 styles documented** [Interactive]{.badge .info}
* <button type="button" data-page="buttons" class="card-action-btn">Open Component Details ➔</button>
:::
::: card
### 📦 Group Styles & Containers
Modular containers that encapsulate related information into elevated cards, hero banners, and panels.
* **7 styles documented** [Elevated]{.badge .primary}
* <button type="button" data-page="containers" class="card-action-btn">Open Component Details ➔</button>
:::
::: card
### 📣 Semantic Callouts
Full-width contextual alert banners with distinct semantic hues, left accent borders, and icons.
* **5 styles documented** [Current]{.badge .success}
* <button type="button" data-page="callouts" class="card-action-btn">Open Component Details ➔</button>
:::
:::

::: row
::: card
### 📝 Form Inputs & Select
Autonomous reactive input controls, type inference, date pickers, segmented chips, and validation.
* **6 styles documented** [Reactive]{.badge .info}
* <button type="button" data-page="inputs" class="card-action-btn">Open Component Details ➔</button>
:::
::: card
### 📊 Data Tables & Badges
Dense tabular data presentation with numeric column alignments, sticky headers, and status pill badges.
* **8 styles documented** [Tabular]{.badge .primary}
* <button type="button" data-page="tables" class="card-action-btn">Open Component Details ➔</button>
:::
::: card
### 📈 KPI Metric Tiles
Large numeric KPI callouts with automatic delta calculation, trending arrows, and sentiment-aware badges.
* **4 styles documented** [KPI Tiles]{.badge .success}
* <button type="button" data-page="metrics" class="card-action-btn">Open Component Details ➔</button>
:::
:::

::: row
::: card
### 🎛️ Accordions & Tabs
Collapsible accordion drawers and horizontal tab switchers that preserve scroll state.
* **4 styles documented** [Collapsible]{.badge .muted}
* <button type="button" data-page="accordions" class="card-action-btn">Open Component Details ➔</button>
:::
::: card
### 🔤 Typography & Hierarchy
Headings hierarchy (H1–H6), body copy, inline code spans, bold, italic, and blockquotes.
* **6 styles documented** [Hierarchy]{.badge .info}
* <button type="button" data-page="typography" class="card-action-btn">Open Component Details ➔</button>
:::
:::
`;

// Build all 8 component pages
for (const comp of COMPONENTS) {
  pagesObj[comp.id] = buildComponentPage(comp);
  console.log(`✅ Built documentation page for: ${comp.id}`);
}

// Platforms Parity Showcase Page
let platformsMd = `# 📱 Multi-Platform Parity Showcase

All 8 canonical \`.mdui\` component families rendered with native default themes across **Web** (\`@a-mdui/web\`), **iOS** (\`AMarkdownUI\` / SwiftUI), and **Android** (\`a-mdui-android\` / Jetpack Compose). Select any platform below to inspect its rendering:

---
`;

for (const comp of COMPONENTS) {
  const webB64 = getB64(`${comp.id}-preview.png`);
  const iosB64 = getB64(`${comp.id}-ios-preview.png`);
  const androidB64 = getB64(`${comp.id}-android-preview.png`);

  platformsMd += `\n## ${comp.name}\n\n${comp.desc}\n\n`;
  platformsMd += `??? showcase_${comp.id}: segmented "Choose Platform" options:["Web", "iOS", "Android"] default:"Web"\n\n`;
  platformsMd += `||| switch showcase_${comp.id}\n`;
  platformsMd += `case Web:\n::: card\n#### 🌐 Web Preview\n![Web Preview](${webB64})\n:::\n\n`;
  platformsMd += `case iOS:\n::: card\n#### 🍎 iOS Preview\n![iOS Preview](${iosB64})\n:::\n\n`;
  platformsMd += `case Android:\n::: card\n#### 🤖 Android Preview\n![Android Preview](${androidB64})\n:::\n`;
  platformsMd += `|||\n\n---\n`;
}

pagesObj["platforms"] = platformsMd;
console.log("✅ Built multi-platform showcase page!");

// Update docs/index.html
const indexHtmlPath = path.join(ROOT, "docs/index.html");
let indexHtml = fs.readFileSync(indexHtmlPath, "utf8");

// Remove the tokens nav item from sidebar if present
indexHtml = indexHtml.replace(/<li><a class="nav-item" data-page="tokens">[\s\S]*?<\/li>/, "");

// Remove tokens from PAGE_TITLES if present
indexHtml = indexHtml.replace(/tokens:\s*"[^"]*",?\n?/, "");

const startIdx = indexHtml.indexOf("const PAGES = {");
const endMarker = '};\n    let currentPage = "home";';
const endIdx = indexHtml.indexOf(endMarker, startIdx);

if (startIdx !== -1 && endIdx !== -1) {
  const updatedPagesJson = JSON.stringify(pagesObj);
  indexHtml = indexHtml.substring(0, startIdx) + `const PAGES = ${updatedPagesJson};\n    let currentPage = "home";` + indexHtml.substring(endIdx + endMarker.length);
  fs.writeFileSync(indexHtmlPath, indexHtml, "utf8");
  console.log("🎉 Successfully updated docs/index.html with all 4 requirements!");
} else {
  console.error("❌ Could not find const PAGES boundary in docs/index.html");
  process.exit(1);
}
