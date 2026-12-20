# A-MDUI Syntax Reference

A complete reference for the **A-MDUI** markup dialect (`.amdui`, with legacy `.mdui` alias) supported by `AMarkdownUI` (Swift) and `@a-mdui/*` (Web & React), with downstream interactive preview and compilation via the `md2ui` CLI.

---

## Table of Contents

- [Author Quick Reference (Cheatsheet)](#author-quick-reference-cheatsheet)
- [CommonMark & GFM Divergences](#commonmark-gfm-divergences)
- [Block Elements](#block-elements)
  - [Headings](#headings) · [Metric KPI Headings with Delta Indicators](#metric-kpi-headings-with-delta-indicators) · [Paragraphs](#paragraphs) · [Comments](#comments) · [Character Escaping](#character-escaping) · [Unordered Lists](#unordered-lists) · [Ordered Lists](#ordered-lists) · [Fenced Code Blocks](#fenced-code-blocks) · [Tables](#tables) · [Images](#images) · [Rich Media & Embeds](#rich-media-embeds-video-audio-web-embeds) · [Dividers](#dividers) · [Blockquotes](#blockquotes)
- [Inline Elements](#inline-elements)
  - [Inline Code](#inline-code) · [Bold](#bold) · [Italic](#italic) · [Bold + Italic](#bold-italic) · [Strikethrough](#strikethrough) · [Links](#links) · [Autolinks](#autolinks) · [Underline](#underline) · [Superscript](#superscript) · [Subscript](#subscript) · [Custom Style Spans](#custom-style-spans) · [Inline Variable Interpolation](#inline-variable-interpolation-key) · [Live Timers & Formatting Filters](#live-timers-formatting-filters) · [Arithmetic Expressions](#arithmetic-expressions-in-interpolation) · [Footnotes](#footnotes-citations)
- [A-MDUI Extensions](#markdownui-extensions)
  - **Layout & Containers:** [Groups (`:::`)](#groups) · [Single-Line Groups](#single-line-group-identifier-syntax-pipe-delimiter-shortcut) · [Compound Groups (`::: card+row`)](#compound-group-containers-style-layout-cardrow) · [Loading Shimmer (`::: skeleton`, `::: card+skeleton`)](#loading-shimmer-containers-skeleton-cardskeleton) · [Inherent Layouts & Natural Block Composition](#inherent-layouts-natural-block-composition) · [Background Images & Contrast Scrims](#background-images-contrast-scrims) · [Live Content Replacement (`style: liveContent`)](#live-content-replacement-style-livecontent) · [Panel Definitions (`>>>`)](#panel-definitions) · [Alert & ActionSheet Presentations](#alert-action-sheet-presentation-displaymode-alert-actionsheet) · [Accordion (`^^^`)](#accordion) · [Conditional Views (`|||`)](#conditional-views) · [Multi-State Switch (`||| switch`)](#multi-state-switch-switch-variable) · [Accessibility Announcements (`announce:`)](#accessibility--screen-reader-announcements-announce)
  - **Charts & Data Viz:** [Native Charts & Visualizations](#native-charts-visualizations) · [Progress Bar Charts](#progress-bar-charts-progresschart-progress) · [Interactive Charts & Accessibility](#interactive-charts-accessibility)
  - **Actions:** [Actions (`!!!`)](#actions) · [Standalone Action Links & Inline Buttons](#standalone-action-links-inline-buttons-author-shorthand) · [Inset Grouped List Cells](#inset-grouped-list-cell-pattern-tableview-cell)
  - **Forms & Inputs (`???`):** [Input Elements overview](#input-elements) · [Single-Line Form Controls](#single-line-input-declarations-author-shorthand) · [Input Style & Dynamic Attributes](#input-style-style-dynamic-attributes) · [Adaptive Input Sizing](#adaptive-input-sizing-guidelines) · [Text Field](#text-field-typeof-text) · [Textarea](#textarea-typeof-textarea) · [Slider](#slider-typeof-slider) · [Toggle](#toggle-typeof-toggle) · [Date Picker](#date-picker-typeof-datepicker) · [Checkbox](#checkbox-typeof-selections) · [Radio Button](#radio-button-typeof-singleselection) · [Segmented Picker](#segmented-picker-typeof-segmented) · [Standalone Progress Bar](#standalone-progress-bar-typeof-progress) · [Searchable Picker](#searchable-picker-typeof-searchablepicker) · [Type Inference](#type-inference) · [Notes Content Block](#notes-content-block)
  - **Reactivity & State:** [Data Variables (`@key`)](#data-variables-keyvalue) · [Loop Fences (`~~~`)](#loop-fences-datakey-as-alias) · [Host Data Binding & Reactive State](#host-data-binding-reactive-state) · [Form Validation](#form-validation)

---

## Author Quick Reference (Cheatsheet)

A quick-lookup reference for essential syntax patterns. Click any link in the [Table of Contents](#table-of-contents) for complete specifications.

#### 1. Containers & Layout (`:::`)
```markdown
::: card                              // Padded adaptive card
::: card+row                          // Compound: outer card + horizontal row layout
::: neutralCard ### $120k | **MRR**   // Single-line compact card (self-closing, no ::: needed)
::: card if:"isPro and tier in [a,b]" // Container with inline conditional visibility
::: grid                              // Auto-responsive multi-column grid
::: row                               // Horizontal flex row (vertically centered)
::: flow                              // Wrapping chip/tag layout
::: tableview                         // Inset grouped list container
::: carousel                          // Horizontal swipeable carousel
::: skeleton                          // Standalone shimmering placeholder card
::: card+skeleton if:!isLoading       // Card with automatic skeleton fallback while loading
```

#### 2. Actions & Buttons (`[...]` & `!!!`)
```markdown
[Save Changes](action:save){primary}         // Primary prominent CTA button
[Cancel](action:cancel){secondary}           // Secondary outlined button (default)
[Skip for now](action:skip){ghost}           // Borderless ghost button
[Delete Account](action:delete){destructive} // Red destructive action
[Settings — Sync options](action:cfg){cell, icon: gear} // Grouped Inset list cell with chevron

// Split button bar (pinned left & right with flex spacer):
[Cancel](action:cancel){ghost} ... [Confirm](action:confirm){primary}

// Multi-trigger action block:
!!! checkoutBtn
trigger: set: step = 2; event: checkoutStarted
style: primary
---
Proceed to Payment →
!!!
```

#### 3. Forms & Inputs (`???`)
```markdown
// Single-line rapid field declarations:
??? text "Full Name" placeholder:"Jane Doe" required
??? email "Work Email" placeholder:"you@company.com"
??? password "Create Password" secure required   // rule: needs the multi-line ??? form — see Form Validation
??? number "Quantity" min:1 max:99 default:1
??? toggle "Push Notifications" default:true
??? slider "Volume" min:0 max:100 step:5 default:50
??? segmented "Billing" options:["Monthly", "Annually"] default:"Monthly"
??? datepicker "Appointment" style:graphical min:today
??? textarea "Feedback" lines:4 placeholder:"Your comments..."

// Form submission trigger with scoped validation:
[Submit Application](submit: applicationForm(fullName, email)){primary}
```

#### 4. Reactivity, State & Logic
```markdown
// State declaration (invisible document variables):
@user({ "name": "Jane", "isPro": true })
@price(49.99)
@qty(2)

// Reactive inline interpolation & live timers:
Hello, {{user.name|Guest}}!
Last synced: {{lastSync | relativeTime}}      // Client-side live relative ticker ("2m ago")
Offer ends: {{saleEndsAt | countdown}}        // Client-side live countdown ("04:59")
Total: {{price * qty | currency}}             // Arithmetic evaluation: "$99.98"

// Conditional visibility block:
||| isPro
### ⭐ Pro Member Perks
else:
### Standard Account
|||

// Reactive multi-state switch:
||| switch orderState
case processing [announce: "Processing your order..."]:
  ⏳ Connecting to payment gateway...
case completed:
  ✅ Order confirmed! ID #{{receipt.id}}
default:
  Unknown status.
|||

// Data loops over arrays:
~~~ products as product
- **{{product.title}}** — {{product.price | currency}}
~~~

```

---

## CommonMark & GFM Divergences

> [!IMPORTANT]
> **Key Differences from Standard Markdown:**
> If you are migrating content from standard CommonMark or GitHub Flavored Markdown (GFM), note these 5 specific syntactic rules in AMDUI:
> 
> 1. **Unordered Lists (`+` not supported)**: Use `-` or `*` for list items. The `+` symbol is reserved for underline (`++text++`) and compound containers (`::: card+row`).
> 2. **Ordered Lists (`1)` not supported)**: Only `1.` syntax is recognized (no parenthesis).
> 3. **Standalone Images**: An image `![alt](url)` must occupy its **own standalone line** to render as an image block. Inline images inside a paragraph line fall through to plain text.
> 4. **Strict Table Enclosure**: Tables strictly require both **leading and trailing pipes** (`| col | col |`) on every row. Loose tables without outer pipes are not parsed.
> 5. **Divider Syntax (`- - -` is a list item)**: Use `---`, `***`, or `___` for horizontal rules. Dashes separated by spaces (`- - -`) are claimed by the list handler.

---

## Block Elements

### Headings

ATX-style headings using `#` characters. The level equals the number of consecutive `#` characters in the first word. A space after the `#` characters is required.

```
# Heading 1
## Heading 2
### Heading 3
#### Heading 4
##### Heading 5
###### Heading 6
```

| Level | Font |
| ----- | ---- |
| 1 | `.largeTitle` |
| 2 | `.title` |
| 3 | `.title2` |
| 4 | `.title3` |
| 5 | `.headline` |
| 6 | `.subheadline` |

### Metric KPI Headings with Delta Indicators

ATX headings can be paired with trailing `{...}` delta capsules to render production-grade Key Performance Indicator (KPI) metrics with automatic trend indicators and rounded colored pills.

```markdown
### $128,450 {+14.2%}
### 1.18% {-0.4% good}
### 4.8% {+1.2% bad}
### 99.98% {neutral}
### 42ms {-18ms good period:"vs previous 30 days"}
```

#### Syntax Specification & Semantic Deltas

| Syntax | Rendered Badge | Capsule Color | Semantics |
|---|---|---|---|
| `### $128k {+14.2%}` | `↑ +14.2%` | Green capsule | Positive growth / increase |
| `### 1,420 {+85}` | `↑ +85` | Green capsule | Absolute unit increase |
| `### 3.2% {-1.4%}` | `↓ -1.4%` | Red capsule | Negative decline |
| `### 1.18% {-0.4% good}` | `↓ -0.4%` | Green capsule | Inverted metric (lower is better, e.g. churn/cost) |
| `### 4.8% {+1.2% bad}` | `↑ +1.2%` | Red capsule | Inverted metric (higher is worse, e.g. error rate/latency) |
| `### 99.9% {neutral}` | `→ 0.0%` | Muted Gray capsule | Stable / flat metric |

#### Attribute Modifiers inside `{}`:
- **`good` / `invert` / `positive`**: Marks a decrease as positive (green `↓` capsule).
- **`bad` / `destructive` / `negative`**: Marks an increase as negative (red `↑` capsule).
- **`period:"<text>"`**: Renders an automated muted period subtitle below the KPI row (e.g. `period:"vs last month"`).
- **`badge:success|destructive|warning|neutral|info`**: Overrides palette mapping.

#### Executive KPI Dashboard Example (`::: grid` + `::: card`):

```markdown
::: grid
::: card
### $128,450 {+14.2%}
**Monthly Recurring Revenue**
vs. previous month
:::

::: card
### 14,280 {+8.5%}
**Active Subscriptions**
+1,120 net new this month
:::

::: card
### 1.18% {-0.4% good}
**Customer Churn**
Lowest in 12 months
:::
:::
```

*Compact Single-Line Alternative:*
```markdown
::: grid
::: card ### $128,450 {+14.2%} | **Monthly Recurring Revenue** | vs. previous month
::: card ### 14,280 {+8.5%} | **Active Subscriptions** | +1,120 net new this month
::: card ### 1.18% {-0.4% good} | **Customer Churn** | Lowest in 12 months
:::
```

### Paragraphs

Any line that does not match another block element is treated as a paragraph. **Consecutive non-blank lines are joined into a single paragraph** — a blank line is required to start a new paragraph.

```
This is one paragraph
that spans two source lines.

This is a second paragraph after a blank line.
```

#### Soft Line Breaks

By default consecutive lines are joined with a space so they flow as one. To insert a **hard line break** (a rendered newline within the same paragraph), end the line with a trailing backslash (`\`) or two trailing spaces (`  `).

```
First line of the paragraph.\
Second line — hard break above, same paragraph block.

Still a separate paragraph after the blank line.
```

```
First line with two trailing spaces.  
Second line in the same block.
```

| Marker | Effect |
| ------ | ------ |
| Trailing `\` | Hard line break within the paragraph |
| Trailing `  ` (two spaces) | Hard line break within the paragraph |
| *(none)* | Lines are joined with a space into the same paragraph |
| Blank line | Ends the paragraph — next line starts a new one |

> A double backslash `\\` at the end of a line is an **escaped backslash** (renders as `\`), not a soft break.

> **Reading Measure:** On wide displays (tablets, desktop windows), paragraphs are automatically clamped to an optimal reading measure of 65–75 characters per line (default max 720pt) to prevent visual eye-tracking fatigue.

### Comments

A-MDUI supports standard HTML comments (`<!-- ... -->`) for single-line, multi-line blocks, and inline content, as well as developer-friendly single-line comments (`//`). Commented-out content is completely ignored by the parser, produces zero UI elements, and will not trigger linter warnings for unclosed blocks or fences.

#### 1. Block & Multi-Line Comments (`<!-- ... -->`)

Use standard HTML comment tags to comment out paragraphs, sections, or entire container structures across multiple lines:

```markdown
<!--
::: card
### Hidden Card
This entire block and all nested components are ignored.
:::
-->
```

#### 2. Single-Line Comments (`<!-- ... -->` and `//`)

Whole lines can be commented out with `<!-- ... -->` or `//`:

```markdown
<!-- This is a single-line HTML comment -->
// This is a developer-friendly line comment

Visible paragraph content.
```

#### 3. Inline Comments

Inline comments strip text within a paragraph or heading without breaking up the flow of the surrounding text:

```markdown
Welcome to <!-- draft note: replace with brand name --> MarkdownUI!
```

*Renders as:* "Welcome to MarkdownUI!"

#### 4. Safe Authoring & Linting

Fences (such as `:::`, `???`, `|||`, `^^^`) inside commented sections are skipped by the linter (`MarkdownSAXParser.lint()`), preventing false unmatched fence warnings.

### Character Escaping

A backslash (`\`) before a special character treats it as a literal text character, stripping its structural meaning.

```
\*This is not italic\*
\# Not a heading
\[Not a link](url)
\\  ← literal backslash
```

**Escapable characters:**

| Character | Normal role |
| --------- | ----------- |
| `\` | Escape prefix itself |
| `#` | Heading marker |
| `*` | Bold / italic marker |
| `-` | Unordered list marker |
| `\|` | Table column separator |
| `:` | Group / custom-style delimiter |
| `[` `]` | Link / footnote delimiters |
| `!` | Image prefix |
| `{` `}` | Custom-style / image-attribute delimiters |
| `^` | Footnote reference / superscript marker |
| `>` | Blockquote marker |
| `~` | Strikethrough / subscript marker |
| `+` | Underline marker |

A backslash before any other character (not in the table) is passed through as a literal `\` followed by that character.

### Unordered Lists

Lines starting with `-` or `*` followed by a space. Nesting is controlled by leading indentation (each tab counts as 4 spaces).

```
- Item one
- Item two
  - Nested item
* Also a valid marker
```

> **Note:** `+` is not a supported list marker.

### Ordered Lists

Lines starting with one or more digits followed by `.` and a space. The actual number in the source is passed through to the renderer.

```
1. First item
2. Second item
3. Third item
```

Nesting works the same way as unordered lists via leading indentation. Mixed ordered/unordered nesting is supported.

> **Note:** `)` after the number (e.g. `1)`) is not supported — only `.` is recognised.

### Fenced Code Blocks

Wrap code with triple backticks. An optional language identifier after the opening fence is passed to the renderer as a label.

```json
{
  "message": "Hello, world!"
}
```

```         ← no language label
plain text
```

Content inside a code block is passed through raw — no inline parsing is applied.

### Tables

GitHub-style pipe tables. **Both leading and trailing pipes are required** on every row. A separator row made up of `-`, `:`, and `|` characters is required after the header row and is skipped during rendering. The first content row is treated as the header; all subsequent rows are body rows.

```
| Product | Price | In Stock |
| ------- | ----- | -------- |
| Laptop   | $999  | Yes      |
| Tablet   | $599  | No       |
```

Column alignment is controlled by the separator row:

| Separator cell | Alignment |
| -------------- | --------- |
| `:---` | Leading (default when omitted) |
| `---:` | Trailing |
| `:---:` | Center |

The alignment is applied to both the cell text and the cell frame. Cells with no explicit marker default to leading alignment.

> **Adaptive Table Sizing**: Data tables are container-following elements. They automatically fit the parent container's resolved content width, matching reading prose in document flows or hugging card boundaries, preventing table blowout on wide displays.

### Images

A standalone line containing only an image reference is rendered as a block image. Append a curly-brace attribute block after the closing `)` to control shape and size.

```
![Alt text](https://example.com/image.png)
![Avatar](https://example.com/avatar.jpg){style:circle size:80}
![Banner](https://example.com/banner.jpg){style:rounded size:600x200}
![Wide](https://example.com/banner.jpg){style:rounded width:50%}
![Photo](https://example.com/photo.jpg){style:original height:200}
```

**Syntax:** `![alt](url)` or `![alt](url){key:value …}` — must occupy the **entire line** on its own. An image embedded in the middle of a paragraph line is not parsed as an image block; it falls through to the paragraph handler and is treated as plain text.

| Part | Description |
| ---- | ----------- |
| `alt` | Accessibility label. May be empty — `![](...)`  — in which case the label defaults to `"Image"`. |
| `url` | Any URL string. Relative and invalid URLs show a placeholder. |
| `{…}` | Optional attribute block. Omit entirely to get the full-width rounded default. |

**Attribute keys inside `{…}`:**

| Key | Values | Default |
| --- | ------ | ------- |
| `style` | `rounded` · `circle` · `square` · `original` | `rounded` |
| `size` | `80` (square, in points) · `200x150` (W×H in points) | — |
| `width` | `200` (points) · `50%` (percent of container width) | full width |
| `height` | `150` (points) | auto from aspect ratio |
| `bleed` | `true` | `false` |

- Multiple attributes are space-separated inside the braces: `{style:circle width:25%}`.
- `style:circle` and `style:square` enforce a 1:1 crop; the effective height equals the width.
- `style:original` renders at the image's natural aspect ratio with no clip applied.
- Percentage height is not supported; only absolute point values are accepted for `height`.
- `bleed:true` makes the image escape its container's padding so it fills edge-to-edge, including the top edge. A space before `{` is allowed: `![alt](url) {bleed:true}`.

**Bleed example — full-width header image inside a group card:**

```
::: promo
style: card
---
![](https://example.com/banner.jpg){style:original bleed:true}
### Starter Plan
Everything you need to get started.
:::
```

The image above escapes the card's 16 pt internal padding, reaching all four card edges. The card container clips and rounds the corners on the image automatically.

**Rendering:**
- Valid HTTP/HTTPS URLs are loaded asynchronously by the consuming application.
- No `{…}` block: image fits full-width while preserving its natural aspect ratio.
- An invalid or unparseable URL shows a placeholder icon with the alt text.
- While loading, a placeholder is shown.

### Rich Media & Embeds (Video, Audio & Web Embeds)

MarkdownUI provides first-class support for native video playback (MP4, MOV, HLS `.m3u8`), interactive audio playback (MP3, M4A, AAC), and responsive web/video embeds (YouTube, Vimeo).

Rich media can be authored either with the **extended Markdown tag** or the **`:::` container syntax**.

#### 1. Video Player (`![video]` or `::: video`)

Streams and plays native video via the consuming application's native video player with rounded borders, responsive aspect ratio, and optional subtitle/caption.

```markdown
<!-- Extended Media Tag -->
![video: "Product Keynote"](https://example.com/keynote.mp4){poster:"https://example.com/thumb.jpg" ratio:16/9 loop autoplay}

<!-- Auto-detection by extension (.mp4, .mov, .m3u8) -->
![App Demo](https://example.com/demo.mp4)

<!-- Container Syntax (Single-line or Multi-line) -->
::: video https://example.com/stream.m3u8
poster: https://example.com/poster.jpg
ratio: 16:9
loop: true
autoplay: false
Product Keynote Stream
:::
```

#### 2. Audio Player (`![audio]` or `::: audio`)

Renders a sleek, native interactive audio player card with play/pause controls, dynamic progress scrubber, time elapsed/duration readouts, and track/artist labels:

```markdown
<!-- Extended Media Tag -->
![audio: "Podcast Episode 42"](https://example.com/podcast.mp3){artist:"Jane Doe" poster:"https://example.com/artwork.jpg"}

<!-- Auto-detection by extension (.mp3, .m4a, .wav, .aac) -->
![Soundtrack](https://example.com/theme.m4a)

<!-- Container Syntax -->
::: audio https://example.com/soundtrack.mp3
title: Midnight City
artist: M83
poster: https://example.com/cover.jpg
loop: true
:::
```

#### 3. Web & Video Embeds (`![embed]` or `::: embed`)

Embeds responsive YouTube, Vimeo, or interactive web widgets using the consuming application's embedded web view:

```markdown
<!-- Extended Media Tag -->
![embed: "MarkdownUI Tutorial"](https://www.youtube.com/watch?v=dQw4w9WgXcQ){ratio:16/9}

<!-- Auto-detection for YouTube and Vimeo URLs -->
![Quick Overview](https://youtu.be/dQw4w9WgXcQ)

<!-- Container Syntax -->
::: embed https://player.vimeo.com/video/76979871
ratio: 16:9
title: Behind the Scenes
:::
```

#### Supported Media Attributes:
| Attribute | Scope | Description |
|---|---|---|
| `poster="..."` / `poster:...` | Video & Audio | Thumbnail preview image loaded before playback begins |
| `ratio=16:9` / `ratio:16/9` | Video & Embed | Aspect ratio clamping (`16:9`, `4:3`, `1:1`, `9:16`, or decimal) |
| `autoplay` / `autoplay:true` | Video & Audio | Starts playback when view appears (mobile platforms default to muted) |
| `loop` / `loop:true` | Video & Audio | Automatically loops playback when reaching the end |
| `muted` / `muted:true` | Video | Mutes audio track during video playback |
| `controls=false` | Video | Hides default transport controls |
| `artist="..."` / `artist:...` | Audio | Displays track artist or podcast host name |
| `title="..."` / `title:...` | All | Displays media title or caption below or on the player |

### Dividers

Two divider sigils are available:

| Sigil | Variant | Element type |
| ----- | ------- | ------------ |
| `---` | Standard — respects the container's horizontal padding | `.divider` |
| `===` | Full-bleed — extends edge-to-edge, ignoring the container's horizontal inset | `.dividerFull` |

#### Standard divider (`---`, `***`, `___`)

A standalone thematic-break line draws a thin horizontal rule between block elements. Any of the following are recognised:

| Pattern | Examples |
| ------- | -------- |
| Three or more `-` | `---`, `----`, `----------` |
| Three or more `*`, with optional spaces | `***`, `* * *`, `* * * *` |
| Three or more `_`, with optional spaces | `___`, `_ _ _`, `_ _ _ _` |

> `- - -` (dashes with spaces) is **not** supported as a thematic break — the list handler claims it first. Use `---`, `***`, or `___` instead.

Example:

```
### Revenue Summary
Total revenue for Q3 reached **$48k**.

---

### Expense Summary
Operating costs were **$32k**.
```

`---` also works inside a group body to divide sections within a card:

```
::: summary
style: neutralCard
---
**Income**
$48k

---

**Expenses**
$32k
:::
```

> **Adaptive Divider Sizing**: Standard dividers (`---`) are container-following elements. They automatically conform to the parent container's resolved content width in reading flows and cards. Use `===` when an explicit edge-to-edge full-bleed line across the entire screen is desired.

#### Full-bleed divider (`===`)

`===` on its own line draws a thicker rule that bleeds past the document padding to span the full screen width. Use it at the top and bottom of a list of rows to create a natural section boundary.

```
===

!!! row1
trigger: open-panel:detailPanel
style: plain
full: true
---
**Row Title**
!!!

---

!!! row2
...
!!!

===
```

| Placement | Behaviour |
| --------- | --------- |
| Top-level document (`---`) | Horizontal rule between adjacent blocks, respecting container padding |
| Top-level document (`===`) | Full-bleed horizontal rule, extending edge-to-edge past container padding |
| Inside a group body (`---`) | Horizontal rule between sections of the card; vertical offset adapts automatically to the container's inter-element spacing |
| Inside a group **header** (before `---` separator) | Not a divider — acts as the attribute/body separator for that group |

> Both divider variants counteract the container's inter-element spacing — exactly half on each side — so they add no extra vertical gap within the container layout.

### Blockquotes

Lines beginning with `>` form a blockquote. Consecutive `>` lines are collected into a single block; a blank line or any new block element ends it. Full inline Markdown applies inside.

```
> This is a blockquote.
> It can span multiple lines.

> **Bold**, *italic*, `code`, and [links](https://example.com) all work inside.
```

#### Nested blockquotes

Each additional `>` adds one level of nesting. The parser strips one `>` prefix per level and recursively parses the remainder, so any depth is supported.

```
> First level — direct quotation.
> > Second level — quote within a quote.
> > > Third level — and so on.
```

---

## Inline Elements

Inline elements apply within paragraphs, headings, list items, and table cells. They can be combined freely.

### Inline Code

Wrap text with one or more backticks. Content is treated as raw text — no further inline parsing is applied inside. Use multiple backticks when the content itself contains backticks.

```
Use `let` instead of `var` when the value never changes.
``use a `backtick` inside a code span``
```

The opening and closing delimiter runs must be the same length. A run of `N` backticks searches forward for the next run of exactly `N` backticks to close the span — runs of different lengths are skipped.

### Bold

Wrap text with `**` or `__`.

```
**bold text**
__also bold__
```

`__` enforces flanking rules: it only triggers when at a word boundary, so `snake_case_names` and `__init__`-style identifiers are never affected.

### Italic

Wrap text with `*` or `_`.

```
*italic text*
_also italic_
```

`_` enforces the same flanking rules as `__`.

### Bold + Italic

Wrap text with `***` or `___` to apply both simultaneously.

```
***bold and italic***
___also bold and italic___
```

### Strikethrough

Wrap text with `~~` to render a strikethrough line through it.

```
~~deleted text~~
~~**bold strikethrough**~~
```

### Links

Standard inline link syntax.

```
[link label](https://example.com)
```

Link text is parsed for inline elements (bold, italic, custom styles, etc.).

### Autolinks

A URL or email address wrapped in angle brackets becomes a clickable link without a separate label.

```
<https://example.com>
<hello@example.com>
```

`http://`, `https://`, and `ftp://` URLs are recognised. Email addresses (containing `@`) are wrapped in a `mailto:` link.

### Underline

Wrap text with `++` to underline it.

```
++underlined text++
++**bold underline**++
```

### Superscript

Wrap text with `^` to raise it above the baseline at a smaller size.

```
E = mc^2^
1^st^ place · 2^nd^ · 3^rd^
x^n+1^
```

### Subscript

Wrap text with `~` to lower it below the baseline at a smaller size. A lone `~` is required — `~~` is consumed by strikethrough first.

```
H~2~O
CO~2~
C~6~H~12~O~6~
```

### Custom Style Spans

A custom extension that applies a font style, a color, or both to a run of text. Open with `{…}` and close with `{}`.

| Form | Effect |
| ---- | ------ |
| `{.fontStyle}text{}` | Font style only |
| `{colorName}text{}` | Color only |
| `{.fontStyle,colorName}text{}` | Font style and color |
| `{,colorName}text{}` | Color only (explicit comma form) |

The leading `.` on font style names is stripped before palette lookup.

> **Semantic References Only (No Raw Literals):** Direct literal color or font values — such as `#hex` codes (`#38bdf8`), `rgb()`, `hsl()`, or raw font sizes/families (`18px`) — are **disallowed** in `.mdui` inline style spans. Documents MUST use only built-in or host-registered named palette tokens so styling adapts cleanly to light/dark themes and each host application's design system.

```
{red}red text{}
{.title2}section heading{}
{.headline,blue}blue headline{}
```

**Supported built-in font styles** (case-insensitive, prefixed with `.`):

| Name | Typical Role |
| ---- | ------------ |
| `.largeTitle` | Hero / top-level display text |
| `.title` | Primary title |
| `.title2` | Secondary title |
| `.title3` | Tertiary title |
| `.headline` | Emphasized section header |
| `.subheadline` | Secondary header / subtitle |
| `.body` | Default body text |
| `.callout` | Highlighted body copy |
| `.footnote` | Supporting note |
| `.caption` | Small caption |
| `.caption2` | Extra-small caption |

Host applications may also register custom named font styles and custom named colors (e.g. `{.price, brand}$49{}`) through their platform theme/palette APIs (`MarkdownFontPalette` / `MarkdownColorPalette` on Swift, CSS `--mdui-color-*` / `.mdui-font-*` on Web, and `MarkdownTheme.customInlineFonts` / `customInlineColors` on Android).

**Supported color names** (case-insensitive):

| Name | Resolved as |
| ---- | ----------- |
| `red` | `.red` |
| `blue` | `.blue` |
| `green` | `.green` |
| `purple` | `.purple` |
| `orange` | `.orange` |
| `yellow` | `.yellow` |
| `pink` | `.pink` |
| `teal` | `.teal` |
| `indigo` | `.indigo` |
| `black` | `.black` |
| `white` | `.white` |
| `gray` | `.gray` |
| `clear` | `.clear` |
| `primary` | `.primary` (adaptive foreground) |
| `secondary` | `.secondary` (adaptive secondary foreground) |
| `accent` | `.accentColor` |
| `tertiary` | System tertiary label color |
| `block` | `.black` |
| `cardBackground` | Adaptive system background (white in light mode) |
| `border` | Card/container border color |
| `shadow` | Card drop-shadow color |
| `positiveBackground` / `positiveBorder` | Success-state background/border tint |
| `neutralBackground` / `neutralBorder` | Neutral-state background/border tint |
| `negativeBackground` / `negativeBorder` | Error/destructive-state background/border tint |
| `defaultBackground` / `selectedBackground` | Unselected/selected control background (e.g. checkbox, radio, segmented) |
| `defaultTextColor` / `selectedTextColor` | Unselected/selected control text color |
| `codeBackground` / `codeText` | Inline/fenced code background and text color |

These semantic names track the app's own design system (the same palette chart cards, cards, and form controls already draw from) rather than a fixed hue — prefer them over a literal color name (`red`, `blue`, …) when you want text to visually match the host app's existing success/error/selection styling rather than an arbitrary color.

Custom style spans can be combined with bold and italic:

```
**{red}bold red{}**
*{purple}italic purple{}*
```

### Inline Variable Interpolation (`{{key}}`)

Insert a live variable value inline using double-brace syntax. The value is resolved reactively — when the variable changes (e.g. a text field updates), every text element containing that token re-renders automatically.

```
Hello, {{name}}!
Your roles are: {{roles}}.
```

#### Syntax

```
{{key}}                     — substitute the current value of `key`
{{key|fallback}}            — substitute `key`, or `fallback` if `key` is absent
{{key||format}}             — substitute `key` and apply a format (no fallback)
{{key|fallback|format}}     — substitute `key` with fallback and format
```

The first three pipe segments are: **key** | **fallback** | **format**. Any segment can be empty (`||`) to mean "omit". An inline style (font/color) can additionally be applied — see **Inline Style** below for the three supported forms.

To include a literal `|` character inside a fallback or format segment, escape it as `\|`:

```
{{msg|contact: Bob\|Alice}}
→ fallback renders as "contact: Bob|Alice"
```

#### Resolution rules

| Scenario | Rendered output |
| -------- | --------------- |
| `key` has a string value | The string value |
| `key` has a number value | Integer numbers render without a decimal point (`42`, not `42.0`) |
| `key` has an array value | Items joined with `", "` — e.g. `"admin, editor"` |
| `key` has a bool value | `"true"` or `"false"` |
| `key` is absent and `fallback` is provided | The fallback string |
| `key` is absent and no fallback | The key name itself (useful for debugging) |

#### Live Timers & Formatting Filters

A format string transforms the resolved value before rendering. It may be a **named format**, a **live timer filter**, or a **mask pattern**.

**Named formats & live filters:**

| Format name | Effect |
| ----------- | ------ |
| `relativeTime` / `relative` | Human-readable relative duration (e.g. `just now`, `2m ago`, `1h ago`, `in 3d`) updated live |
| `countdown` | Live decrementing countdown timer formatted as `MM:SS` (or `HH:MM:SS`), clamping to `00:00` when expired |
| `phone` | Phone mask: `(###) ###-####` |
| `currency` | Locale-aware currency string (e.g. `$9.99`) |
| `number` | Decimal with locale thousands separator (e.g. `1,234`) |
| `percent` | Percentage string via `NumberFormatter` (e.g. `42%`) |
| `date` | Medium date: `Sep 6, 2026` |
| `date-short` | Short date: `9/6/26` |
| `date-long` | Long date: `September 6, 2026` |
| `date-time` | Medium date + short time: `Sep 6, 2026 at 12:00 PM` |
| `uppercase` | All caps |
| `lowercase` | All lowercase |
| `capitalize` | Title case |
| `list` | Comma-separated list for array values (e.g. `val1, val2`) |

##### Live Timers (`relativeTime` & `countdown`)

Live timer filters attach client-side updates to timestamps without requiring document re-parses:

```markdown
<!-- Relative past or future time -->
Last synced: {{ lastSyncTime || relativeTime }}
<!-- Output: "just now", "2m ago", "1h ago", "in 3d" -->

<!-- Countdown to target time or seconds -->
Offer expires in: {{ saleEndsAt || countdown }}
<!-- Output: "04:59", ticking down live to "00:00" -->
```

**Mask patterns** — any string containing `#` characters; each `#` is replaced by the next digit from the resolved value:

```
{{phone||(###) ###-####}}     → (555) 123-4567
{{ssn||###-##-####}}          → 123-45-6789
```

#### Inline Style

A font and/or color can be applied to the rendered token. The style token itself is the same mini-syntax as `{.font,color}` custom style spans — `.fontName` for a font only, a bare color name for a color only, or `.fontName,colorName` for both. Three forms are recognised, checked in this order (first match wins):

**1. Brace-block style (recommended for new content)** — append `{style}` immediately after the closing segment:

```
{{status}{red}}                  — key only, red color
{{status|Unknown}{red}}          — key + fallback, red color
{{price||currency}{.headline}}   — key + format, headline font
{{price|0|currency}{.bold,blue}} — key + fallback + format, bold blue
```

**2. Fourth pipe segment** — append the style as an explicit 4th `|`-separated segment:

```
{{status|||red}}                 — key only (empty fallback, empty format), red color
{{status|Unknown||red}}          — key + fallback, red color
{{price||currency|.headline}}    — key + format, headline font
{{price|0|currency|.bold,blue}}  — key + fallback + format, bold blue
```

**3. Legacy colon suffix (backward compatible)** — a trailing `:.font,color` on the last segment present. Only recognised when neither form above is used, and only when the character immediately after `:` is `.` (a font-name prefix) — so fallback/format strings that happen to contain `:` (e.g. `"error: bad input"`) are left untouched:

```
{{status:.bold,red}}          — bold + red
{{label:.headline}}           — headline font only
{{count:blue}}                — blue color only
{{price||currency:.bold}}     — format as currency, render bold
```

> Prefer the brace-block form (`{{key}{style}}`) for new content — it reads unambiguously no matter what the fallback or format segment contains. The colon-suffix form is kept for backward compatibility with existing documents.

Font names and color names are resolved through the active `MarkdownFontPalette` / `MarkdownColorPalette`.

#### Arithmetic Expressions in Interpolation

Inline double-brace tags support dynamic arithmetic expressions evaluated directly against the document's reactive state variables:

```
Total: {{ price * qty }}
Line Item: {{ headphonePrice * headphoneQty | currency }}
Tax (8.25%): {{ subtotal * 8.25% | currency }}
Grand Total: {{ subtotal + tax + shipping | currency }}
Remainder: {{ step % 3 }}
```

- **Supported operators:**
  - `+` (addition, unary plus)
  - `-` (subtraction, unary negation)
  - `*` (multiplication)
  - `/` (division, safe against division-by-zero, evaluates to `0.0` when divisor is 0)
  - `%` or `mod` (modulo remainder, e.g. `count % 5`, `index mod 2`)
  - Postfix `%` (percentage multiplier: `15%` is evaluated as `0.15`, `subtotal * 8.25%`)
  - `(` `)` (parentheses grouping for custom precedence: `(price - discount) * (1 + tax%)`)
- **Formatting:** Standard piped filters (`| currency`, `| number`, `| percent`) apply seamlessly to calculated numeric expressions.
- **Safety:** Non-arithmetic identifiers or strings without matching state variables pass through safely without evaluation.

#### Supported contexts

`{{key}}` tokens are resolved everywhere `MarkdownTextView` renders text:

- Paragraphs and headings
- Table cells
- List items (ordered and unordered)
- Action button labels (inside `---` content blocks)
- `trigger: open-url:` values — the entire URL string is interpolated before the URL is opened

#### Escaping

Prefix the opening `{{` with a backslash to emit it as literal text:

```
\{{name}} → renders as "{{name}}" (no substitution)
```

The escape handler recognises `\{{` as a 3-character sequence and emits `{{` verbatim, so the rest of the token (`name}}`) passes through as normal text.

#### Examples

**Basic substitution** — variable `name = "Alex"`:
```
Hello, {{name}}!
→ "Hello, Alex!"
```

**Fallback** — `name` is absent from state:
```
Hello, {{name|Guest}}!
→ "Hello, Guest!"
```

**Array formatting** — `roles = ["admin", "editor"]`:
```
Your roles: {{roles}}
→ "Your roles: admin, editor"
```

**Phone mask** — `phone = "8005551234"`:
```
Call us at {{phone||(###) ###-####}}.
→ "Call us at (800) 555-1234."
```

**Named format** — `price = 9.99`:
```
Price: {{price||currency}}
→ "Price: $9.99"
```

**Inline style** — `status = "Error"`:
```
Status: {{status:.bold,red}}
→ "Status: Error" (rendered bold and red)
```

**Format + style** — `total = 1234567`:
```
{{total||number:.headline}}
→ "1,234,567" in headline font
```

**URL template** — `userId = "42"`:
```
!!! profileBtn
trigger: open-url: https://example.com/users/{{userId}}
---
View Profile
!!!
```
Opens `https://example.com/users/42` when tapped.

### Footnotes (Citations)

A two-part syntax for numbered citations. References appear inline; definitions are collected and rendered as a footnote section at the bottom of the document.

#### Inline Reference

Place `[^id]` anywhere inline text is allowed (paragraphs, headings, list items, table cells). The `id` is any non-empty string with no `]` characters.

```
The quick brown fox[^fox] jumps over the lazy dog[^dog].
This claim needs a citation[^1].
```

Each unique `id` is assigned a sequential number in order of first appearance. The reference renders in the accent color as a tappable `[1]`, `[2]`, … label.

#### Definition

A block-level line that starts with `[^id]:` followed by the definition text.

```
[^fox]: A fox (*Vulpes vulpes*) is a small-to-medium-sized omnivorous mammal.
[^dog]: Dogs (*Canis lupus familiaris*) are domesticated descendants of wolves.
[^1]: Smith et al. (2024). *On Foxes and Dogs*. Journal of Animal Studies.
```

- Definitions may appear anywhere in the document; by convention they are placed at the end.
- Definition text is parsed for inline elements (bold, italic, links, custom styles, etc.).
- Numbers shown in the rendered section match those assigned to the corresponding inline references.

#### Rendered output

All definitions are separated from the main content by a horizontal rule and rendered in a smaller secondary style:

```
[1] A fox (Vulpes vulpes) is a small-to-medium-sized omnivorous mammal.
[2] Dogs (Canis lupus familiaris) are domesticated descendants of wolves.
```

---

## A-MDUI Extensions

### Groups

A fenced container that recursively renders Markdown inside a styled block. Groups can be nested.

```markdown
::: promo
style: card
---
### Starter Plan
Everything you need to get started.
:::
```

#### Direct Archetypes & Anonymous Containers (Author Shorthand)

Authors do not need to invent dummy identifiers or write `style: ...` lines for common layouts:

```markdown
<!-- Anonymous plain structural container (defaults to plain transparent stack) -->
:::
### Section Header
Paragraph content
:::

<!-- Direct Card Archetype -->
::: card
### Starter Plan
Everything you need to get started.
:::

<!-- Direct Row Archetype (Horizontal Button Bar) -->
::: row
[Cancel](action:cancel){ghost}
[Confirm](action:confirm){primary}
:::

<!-- Autonomous Responsive Grid -->
::: grid
::: card
### Analytics
Live telemetry stream
:::
::: card
### Security
Hardware enclave
:::
::: card
### Storage
Distributed bucket
:::
:::

<!-- Nested Direct Containers -->
::: card
### User Settings
::: row
[Edit Profile](action:editProfile){primary}
[Log Out](action:logout){ghost}
:::
:::
```

**Supported Direct Archetype Keywords:**
Any of the 15 built-in archetype names can be specified directly after `:::`:
- `::: card`, `::: positiveCard`, `::: negativeCard`, `::: neutralCard`
- `::: tableview`, `::: list`
- `::: row`, `::: column`, `::: plain`
- `::: grid`, `::: auto`, `::: flow`, `::: carousel`
- `::: hero`, `::: spacer`
- `::: liveContent` (or `::: live`) — see [Live Content Replacement](#live-content-replacement-style-livecontent) below

> **No Manual Layout Knobs (`spacing`, `columns`)**:
> MarkdownUI syntax intentionally does **not** include `columns` or `spacing` attributes on group elements. Instead, the layout engine automatically allocates optimal column counts and spacing based on available container size and child content measures:
> - `grid`: Dynamically calculates the optimal number of columns based on container width ($minCellWidth = 160pt$) and synchronizes row heights.
> - `auto`: Dynamically partitions rows based on the 70% content threshold and distributes space via Option B (Flex-Grow).
> - `row`, `column`, `card`: Spacing is allocated automatically from the design system theme (`theme.spacing`).

When using a direct archetype keyword, the parser automatically assigns the corresponding style and generates an anonymous ID. Optional metadata attributes (such as `bg-image:` or custom domain metadata) can follow on subsequent lines; a `---` separator is optional. If omitted, the first non-attribute line implicitly begins the container body.

#### Combined Conditional Containers (Author Shorthand: `::: card if:"..."`)

Authors can combine container styling and conditional visibility in a single tag without nesting `||| if` blocks:

```markdown
<!-- Compound quoted condition with natural language keywords and set membership -->
::: card if:"isPro and group in [a, b]"
### Pro Feature
Visible only when isPro is true and group is 'a' or 'b'.
:::

<!-- Single-flag shorthand (boolean truthy check) -->
::: card if:isPro
### Welcome Pro User
:::

<!-- Inverse condition using unless -->
::: card unless:"isGuest"
### Members Only
:::

<!-- Combining direct archetype, style modifier, and condition -->
::: card {plain} if:isPro
### Borderless Pro Card
:::

<!-- Header line attribute variant -->
::: card
if: isPro and group in [a, b]
### Pro Exclusive
Card content...
:::
```

**Key Capabilities:**
- **Natural Language Keywords**: Supports `and`, `or`, `not` alongside standard symbols (`&&`, `||`, `!`).
- **Set Membership**: Supports `field in [a, b]` and `field not in [a, b]` with optional single or double quotes (`['a', 'b']`, `["a", "b"]`).
- **Archetype & Modifier Compatibility**: Works seamlessly with all direct archetypes (`::: card`, `::: neutralCard`, `::: row`, `::: grid`, etc.) and optional style modifier capsules (`{plain}`, `{elevated}`).
- **AST Architecture**: The parser wraps the container inside a `MarkdownConditional` (`.conditional` $\rightarrow$ `.conditionalTrue` $\rightarrow$ `.group`). The `ConditionView` holds the Card, ensuring the card and its borders completely collapse when the condition evaluates to `false`.

#### Single-Line Group Identifier Syntax (Pipe Delimiter Shortcut)

Authors can declare self-closing group containers on a single line by separating the archetype and child content with a space, using the pipe symbol `|` to separate consecutive child elements within the container:

```markdown
::: archetype [attributes] element1 | element2 | ...
```

No colon `:` delimiter is required between the archetype and child content (though an optional colon is still supported for backwards compatibility). Single-line groups are self-closing and do **not** require a matching `:::` closing fence.

##### Syntax Specification & Examples:

```markdown
<!-- Single-line KPI Card with Heading and Label -->
::: neutralCard ### {{ totalTasks }} | **Total Tasks**

<!-- Positive Card with KPI Numeral and Trend Badge -->
::: positiveCard ### $128,450 {+14.2%} | **Monthly Recurring Revenue**

<!-- Single-line Card with 3 Elements (Heading, Subtitle, Action Link) -->
::: card ### Sprint 42 | **Active** | [View Details](action:openSprint)

<!-- Combined Single-Line Card with Inline Conditional Visibility -->
::: positiveCard if:"isDone" 🎉 All Tasks Done! | **100% Completed**
```

##### Grid Compact Layout Comparison:

Single-line groups allow dense multi-card layouts (such as dashboard KPI summaries) to be expressed in a fraction of the lines:

```markdown
<!-- Standard Multi-Line Syntax (22 lines) -->
::: grid
::: neutralCard
### {{ totalTasks }}
**Total Tasks**
:::
::: neutralCard
### {{ completedTasks }}
**Completed**
:::
::: neutralCard
### {{ pendingTasks }}
**Pending**
:::
::: neutralCard
### {{ completionPercent }}%
**Progress**
:::
:::

<!-- Equivalent Single-Line Shortcut (6 lines) -->
::: grid
::: neutralCard ### {{ totalTasks }} | **Total Tasks**
::: neutralCard ### {{ completedTasks }} | **Completed**
::: neutralCard ### {{ pendingTasks }} | **Pending**
::: neutralCard ### {{ completionPercent }}% | **Progress**
:::
```

##### When to Use Single-Line vs. Regular Syntax:

| Scenario | Recommended Syntax | Example |
|---|---|---|
| **Simple KPI / Metric Tiles** (1–3 inline elements) | **Single-Line** | `::: neutralCard ### {{ count }} \| **Active**` |
| **Simple Alert / Status Banner** | **Single-Line** | `::: positiveCard ✅ Payment Confirmed \| Receipt emailed.` |
| **Grid Cell Summary Cards** | **Single-Line** | `::: card ### {{ title }} \| {{ subtitle }}` |
| **Rich Card with Inputs / Forms** | **Regular (Multi-Line)** | Forms with text fields, toggles, custom buttons |
| **Nested Groups / Rows / Columns** | **Regular (Multi-Line)** | Groups containing inner `::: row` or `::: column` |
| **Cards with Lists or Data Loops** | **Regular (Multi-Line)** | Cards with bullet lists (`- `) or `~~~ tasks as task` loops |
| **Cards with Custom Metadata** | **Regular (Multi-Line)** | Cards requiring `bg-image:`, `title:`, or multi-line headers |

**Key Capabilities:**
- **Self-Closing**: Does not push to the container stack; does not require a closing `:::` fence.
- **Zero Linter Diagnostics**: `MarkdownSAXParser.lint()` recognizes single-line groups and excludes them from fence stack pairing, reporting 0 diagnostic warnings.
- **Pipe Escaping & Code Blocks**: Safely parses pipes inside markdown links (`[text](url)`), parentheses, or inline code (`` `code | sample` ``) without erroneously splitting elements.
- **Full Pipeline Rendering**: Each pipe-separated segment is processed through standard line handlers (headings, bold, italics, delta badges, actions, badges, inline interpolation).
- **Conditional Visibility**: Supports `if:"..."` and `unless:"..."` inline attributes, wrapping the single-line card in a dynamic `ConditionView`.

#### Compound Group Containers (Style + Layout: `::: card+row`)

Authors can combine container styling and child layout into a single declaration using the plus symbol `+`:

```markdown
::: <style>+<layout> [attributes]
...
:::
```

Instead of nesting two groups (an outer card container and an inner layout container) and closing each with separate `:::` fences, authors declare a single compound container closed by a single `:::` fence.

##### Syntax Specification & Examples:

```markdown
<!-- Card container with horizontal row layout -->
::: card+row
??? newTaskTitle placeholder: "Enter task title..." required

[Add Task](action:addTask){primary}
:::

<!-- Neutral Card with Grid layout -->
::: neutralCard+grid
::: card ### Metric A | **Value**
::: card ### Metric B | **Value**
:::

<!-- Positive Card with wrapping Flow chip layout -->
::: positiveCard+flow
[Tag 1](action:filter1){outline}
[Tag 2](action:filter2){outline}
[Tag 3](action:filter3){outline}
:::

<!-- Single-line compound card with pipe-separated elements -->
::: card+row ### Quick Task | [Run](action:run)
```

##### Supported Style & Layout Combinations:

- **Styles (Left)**: Any container archetype (`card`, `neutralCard`, `positiveCard`, `negativeCard`, `hero`, `plain`, `tableview`).
- **Layouts (Right)**: Any child layout archetype (`row`, `column`, `grid`, `flow`, `auto`, `carousel`, `skeleton`).
- **Whitespace Tolerance**: Supports both `::: card+row` and `::: card + row`.
- **Attributes & Conditionals**: Supports inline conditions (`if:"..."`, `unless:"..."`).

##### Why Use Compound Groups?

1. **Halves Fence Clutter**: Eliminates redundant nested `::: row` inside `::: card`, turning 4 fence lines (`::: card`, `::: row`, `:::`, `:::`) into 2 (`::: card+row`, `:::`).
2. **True Sibling Layout**: Directly places form controls, buttons, or KPI elements into horizontal row flex with outer card borders, background, shadow, and corner rounding.
3. **Full Linter Integration**: `MarkdownSAXParser.lint()` tracks a single container depth, producing 0 diagnostics for single-closer blocks.

**Structure:**

1. Opening line: `:::` followed by a space and an identifier label
2. Optional header attributes (declared before `---`):
   - `style:` (defaults to `plain` when omitted). Supports built-in archetypes or namespaced custom styles (`app:customStyle`)
   - `bg-image:` (optional URL string for background photo)
   - Arbitrary dynamic key-value properties (e.g. `title:`, `footer:`, `currency:`, `timeframe:`) passed directly to custom style renderers
3. A `---` separator to end the header (a non-attribute content line also implicitly ends the header)
4. Body — any valid Markdown, nested groups, or domain data points (CSV, key-values, JSON)
5. Closing line: exactly `:::`

> **Design Principle (Pattern A)**: Markdown separates metadata and content cleanly:
> - **Metadata & Configuration**: Belong in the header attributes before `---` (e.g. `title:`, `footer:`, `threshold:`, `variant:`).
> - **Data & Content**: Belong in the body after `---` (e.g. child markdown blocks, chart key-values, tabular rows).

**Namespaced Custom Styles & Identifiers (`style:`):**
- **Built-in Core Archetypes**: Unprefixed keywords (`card`, `positiveCard`, `negativeCard`, `neutralCard`, `hero`, `carousel`, `grid`, `auto`, `flow`, `row`, `column`, `plain`, `spacer`, `skeleton`).
- **Namespaced Custom Styles**: Prefixed identifiers following the `[namespace:]name` convention (e.g. `style: app:statCard`, `style: custom:salesChart`). Guaranteed zero collisions with future built-in styles.

**Semantic Style Archetypes (`style:`):**

| Style | Layout Mode | Default Semantic Presentation |
| ----- | ----------- | ---------------------------- |
| `card` | Adaptive Stack | Padded card container; hugs child content measure on wide displays, fluid on compact |
| `positiveCard` | Adaptive Stack | Positive / success tint card background and border; hugs child content measure |
| `negativeCard` | Adaptive Stack | Negative / alert tint card background and border; hugs child content measure |
| `neutralCard` | Adaptive Stack | Muted neutral tint card background and border; hugs child content measure |
| `tableview` / `list` | Inset Grouped List | Flush inset grouped list container with zero outer padding (`padding: 0`), zero item spacing (`spacing: 0`), rounded corners, and hairline dividers with standard leading separator inset |
| `hero` | Vertical Stack | Full-bleed hero banner (`bleed: true`, `full: true`), centered text alignment |
| `carousel` | Horizontal Carousel | Horizontal swipeable peeking carousel with pagination indicators |
| `grid` | Responsive Grid | Responsive multi-column grid (auto-fit columns, equal-height rows) |
| `auto` | Adaptive Flex | Container-aware auto-flex layout (70% threshold + Option B flex-grow) |
| `flow` | Wrapping Flow | Flexible wrapping chip flow layout |
| `row` | Horizontal Row | Horizontal row layout with vertically centered alignment |
| `column` | Vertical Stack | Vertical stack layout (16pt spacing, 0 padding) |
| `plain` | Vertical Stack | Transparent unadorned container (16pt spacing, 0 padding) — **default** |
| `spacer` | Flexible Space | Expands to fill available horizontal space inside a `row` |
| `skeleton` | Shimmer Stack | Shimmering placeholder container; renders pulsing gray placeholder shapes with a sweep highlight wave |
| `chart` / `barChart` | Chart Card | Vertical multi-series bar chart rendered via the consuming application's chart engine |
| `horizontalBarChart` | Chart Card | Horizontal bar chart with category labels on Y-axis |
| `lineChart` | Chart Card | Line chart with monotone cubic spline interpolation and data point markers |
| `areaChart` | Chart Card | Area chart with gradient opacity fill and line strokes |
| `pointChart` / `scatterChart` | Chart Card | Scatter / point plot chart with discrete markers |
| `pieChart` / `donutChart` | Chart Card | Circular donut / pie chart with proportional category angles |
| `progressChart` / `progress` | Chart Card | Progress bar chart with 100% full-width background track and overlapping progress bars |
| `[namespace:]name` | Custom Archetype | Consuming-application-defined custom style (e.g. `app:statCard`, `custom:chart`) with access to dynamic `attributes` and `body` |

> **Adaptive Card Containers**: Card containers (`card`, `positiveCard`, `negativeCard`, `neutralCard`) autonomously inspect their children's content measure. On wide displays (tablets/desktops), cards hug the content width eliminating empty dead space on the right, while remaining 100% fluid on compact mobile displays. Container-following children (such as action buttons or nested cards) stretch cleanly across the resolved card inner width.

#### Custom Group with Dynamic Attributes & Data Body:

```markdown
::: salesSummary
style: app:salesChart
title: Monthly Sales Performance
currency: USD
footer: Figures subject to Q1 audit
---
Jan: 12000
Feb: 14500
Mar: 19000
:::
```

> **Data Extraction via Custom Body Resolvers**:
> In consuming applications, the body text declared after `---` is exposed for domain data parsing:
> - **Key-Values**: Parsed dictionary `["Jan": "12000", "Feb": "14500", "Mar": "19000"]`
> - **Trimmed lines**: Cleaned lines `["Jan: 12000", "Feb: 14500", "Mar: 19000"]` (skips comments and whitespace)
> - **Delimited tables**: Parses CSV or delimited tabular data into 2D row/column arrays
> - **JSON payloads**: Deserializes JSON payloads directly into native data models

#### Loading Shimmer Containers (`::: skeleton` / `::: card+skeleton`)

MarkdownUI provides first-class support for animated shimmering placeholders to eliminate layout shift (CLS) during asynchronous data loading.

##### 1. Standalone Shimmer Card (`::: skeleton`)
Renders a self-contained shimmering placeholder card with standard padding and rounded corners:

```markdown
::: skeleton
:::
```

##### 2. Compound Card with Automatic Condition Fallback (`::: card+skeleton if:...`)
Authors can declare the real card layout once, pairing the compound archetype `card+skeleton` with an inline condition (`if:...` or `unless:...`). The engine automatically uses the real content to shape the skeleton:

```markdown
::: card+skeleton if:!isLoading
### {{ order.id }}
Shipped via {{ order.carrier }}
[Track Package](action:trackOrder){primary}
:::
```

**Evaluation Logic:**
- **Condition is truthy (`!isLoading` is true)**: Renders the active card with live text, data interpolations, and responsive buttons.
- **Condition is falsey (`!isLoading` is false / loading in progress)**: Instead of collapsing into nothingness, the container renders the card frame and automatically redacts each child element (headings, paragraphs, buttons) into shimmering gray shapes matching the exact font scale and layout dimensions.

### Inherent Layouts & Natural Block Composition

Instead of mixing layout attributes into cards, complex components are composed by naturally nesting blocks:

#### 1. Horizontal Rows & Flexible Spacers

```markdown
::: heroCta
style: row
---
!!! getStarted
style: primary
---
Get Started →
!!!
::: spacer
style: spacer
:::
{green}● v1.0 Live{}
:::
```

#### 2. Card with Flow Chips (Natural Nesting)

```markdown
::: tagCard
style: neutralCard
---
::: tagCloud
style: flow
---
::: t1
style: card
---
Design System
:::
::: t2
style: card
---
MarkdownUI
:::
::: t3
style: card
---
Declarative
:::
:::
:::
```

#### 3. Swipeable Carousel (`style: carousel`)

Child cards adapt automatically to uniform container height with native peeking:

```markdown
::: planCarousel
style: carousel
---
::: plan1
style: card
---
### 🚀 Starter
Free forever
:::
::: plan2
style: card
---
### ⚡ Pro
$49 / month
:::
:::
```

#### 4. Responsive Grid (`style: grid`)

```markdown
::: featureGrid
style: grid
---
::: feature1
style: card
---
### Constellation
Global coverage
:::
::: feature2
style: card
---
### Low Latency
Under 25 ms
:::
:::
```

#### 5. Adaptive Auto-Flex (`style: auto`)

Container-aware flex layout dynamically partitions sibling elements using the **70% threshold rule** and **Option B (Flex-Grow)** space distribution:
- Sibling items with content width $\le 70\%$ of available width share rows and flex-grow evenly to fill the row.
- Items exceeding $70\%$ of available container width occupy a 100% full-width row.
- Solitary items $\le 70\%$ hug their intrinsic content width without awkward stretching.

```markdown
::: metricsCluster
style: auto
---
::: c1
style: card
---
**🚀 Quick Launch**  
Deploy edge compute instances globally in under 3 seconds with zero cold-start.
:::
::: c2
style: card
---
**🛡️ Zero-Trust Security**  
Automatic hardware-backed enclave attestation with mutual TLS.
:::
:::
```

### Native Charts & Visualizations

MarkdownUI provides first-class, declarative charting powered by the consuming application's native charting engine. Standard Markdown pipe tables enclosed inside a chart container group (`::: barChart`, `::: progressChart`, etc.) automatically render as high-performance, accessible native charts.

```markdown
::: barChart
#### Quarterly Revenue Performance
Comparing fiscal years 2025 and 2026 across global territories.

| Quarter | 2025 | 2026 |
| :--- | ---: | ---: |
| Q1 | $120k | $165k |
| Q2 | $145k | $190k |
| Q3 | $160k | $220k |
| Q4 | $210k | $285k |
:::
```

#### Supported Chart Archetypes

| Archetype Keyword | Style Identifier | Presentation & Visual Treatment |
| :--- | :--- | :--- |
| `::: barChart` (or `::: chart`) | `barChart` | **Vertical Bar Chart**: Categorical X-axis with multi-series grouped bars |
| `::: horizontalBarChart` | `horizontalBarChart` | **Horizontal Bar Chart**: Categorical Y-axis with horizontal bar spans |
| `::: lineChart` | `lineChart` | **Line Chart**: Multi-series line chart with smooth monotone cubic spline interpolation and circular point markers |
| `::: areaChart` | `areaChart` | **Area Chart**: Multi-series area chart with gradient opacity fills and crisp stroke outlines |
| `::: pointChart` (or `::: scatterChart`) | `pointChart` | **Point / Scatter Chart**: Discrete dot markers plotting category against numeric metrics |
| `::: pieChart` (or `::: donutChart`) | `pieChart` | **Donut / Pie Chart**: Circular chart with sector angles proportional to category share |
| `::: progressChart` (or `::: progress`) | `progressChart` | **Progress Bar Chart**: Overlapping progress bars featuring a full-width **100% background track** with completed foreground bar, leading label, and trailing percentage |

#### Table-to-Chart Data Extraction Rules

1. **Column 0 (Dimension)**: Treated as the categorical label (X-axis category, slice name, or progress task name).
2. **Columns 1 to N (Series)**: Each column containing numeric data is automatically extracted as an independent chart series. The column's header text becomes the series legend name.
3. **Smart Number Cleaning**: MarkdownUI automatically extracts clean numeric values from formatted table text:
   - **Currencies**: `$120,000`, `€45.50`, `£99`, `¥1.5M`
   - **Multipliers**: `1.2k` (1,200), `3.5M` (3,500,000), `2B` (2,000,000,000)
   - **Percentages**: `85%`, `12.5%`
   - **Negative Values**: `-18.4`, `(50)`
   - **Separators**: Commas and thousands separators (`1,250,000`) are automatically stripped

#### Chart Color Modes & Modifiers

Control series palette behavior using group header modifiers:

| Modifier | Syntax | Visual Effect |
| :--- | :--- | :--- |
| **Standard (Default)** | `::: barChart` | Curated multi-color palette (`accent`, `purple`, `teal`, `orange`, `green`, `pink`, `indigo`, `cyan`) |
| **Same Color** | `::: barChart {same-color}` or `color: same` | Unifies all series or bars to share the exact same `accent` color |
| **Monochrome** | `::: barChart {monochrome}` or `color: mono` | Renders series with stepped monochromatic tints/opacities of `accent` |

> **If what you actually want is a distinct, easy-to-tell-apart color per bar/slice** (not a brand-tinted look), `{monochrome}` is the wrong tool for it — opacity steps of one hue read as "one color, some bars lighter," especially for readers with color-vision deficiencies. Per-category color schemes are configured at the consuming application theme level rather than via author-facing markdown attributes.

### Progress Bar Charts (`::: progressChart` / `::: progress`)

The `::: progressChart` archetype renders tabular data as an elegant, modern progress dashboard. Each row is displayed as an individual progress bar featuring an **overlapping 100% background track**:

```markdown
::: progressChart
#### Sprint Milestone Progress (0–100%)
Live completion tracking across active engineering deliverables with 100% background track and overlapping progress.

| Milestone | Completion |
| :--- | ---: |
| UI/UX Design System | 100% |
| Core Parser Engine | 85% |
| Chart Engine Integration | 68% |
| E2E Testing Suite | 42% |
| Documentation | 20% |
:::
```

#### Progress Bar Visual Architecture

Each progress item is structured as:
1. **Milestone / Item Label**: Medium-weight text (`body` font) positioned on the leading side.
2. **Progress Percentage**: Semibold text with monospaced digits (`callout` font) positioned on the trailing side (e.g. `85%`).
3. **100% Full-Width Background Track**: Subtle background capsule (`neutralBackground`, 8pt height with subtle border outline) indicating the full 100% capacity/goal.
4. **Completed Foreground Bar**: Overlapping capsule (`accent` or palette color, 8pt height) anchored to the leading edge and scaled precisely to `fraction * containerWidth`.

#### Supported Table Formats for Progress Charts

##### 1. Two-Column Table (Percentage / Ratio Mode)
- Column 0: Task / Milestone Name
- Column 1: Progress value (supports `85%`, `0.85`, or `85`)
- Implicit total is `100.0`. Decimal ratios like `0.85` are automatically scaled to percentage (`85%`).

```markdown
::: progressChart
| Deliverable | Status |
| :--- | ---: |
| Frontend Architecture | 100% |
| API Integration | 85% |
| Unit Test Coverage | 0.72 |
| Security Review | 40 |
:::
```

##### 2. Three-Column Table (Capacity / Goal Mode)
- Column 0: Resource / Milestone Name
- Column 1: Current / Used value
- Column 2: Total / Capacity value
- Progress fraction is calculated as `used / total`.

```markdown
::: progressChart
| Cloud Storage | Used | Quota |
| :--- | ---: | ---: |
| Production DB | 75 GB | 100 GB |
| Asset S3 Bucket | 1.5 TB | 2.0 TB |
| Backup Archive | 420 GB | 500 GB |
:::
```

##### 3. Unified Color Progress Chart (`{same-color}`)

Use `{same-color}` to give all progress bars a unified theme matching your brand's `accent` color:

```markdown
::: progressChart {same-color}
#### Team Capacity
| Member | Workload |
| :--- | ---: |
| Sarah (Lead) | 90% |
| Alex (Backend) | 75% |
| Elena (Design) | 60% |
:::
```

#### Interactive Charts & Accessibility

MarkdownUI charts support interactive item selection, reactive variable state binding, declarative action dispatching, and full screen reader accessibility while strictly preserving the architectural separation between functional views and the style layer.

##### 1. Reactive Selection Binding (`selection: @variable`)
Bind the user's tapped chart item directly to a reactive state variable. Selection is tap-only — tapping a selected item again deselects it:

```markdown
::: barChart selection: @selectedQuarter
### Quarterly Revenue
| Quarter | 2025 | 2026 |
| :--- | ---: | ---: |
| Q1 | $120k | $165k |
| Q2 | $145k | $190k |
| Q3 | $160k | $210k |
| Q4 | $195k | $240k |
:::

::: card if: @selectedQuarter
Selected quarter: **{{@selectedQuarter}}** — Revenue: **{{@selectedValue}}**
:::
```

When an item is selected, MarkdownUI automatically populates contextual selection variables:
- `@selectedKey`: The category label of the selected item (e.g., `"Q3"`).
- `@selectedValue`: The numeric value of the selected point.
- `@selectedTotal`: The maximum/total capacity value (e.g., `100.0` or target sum).
- `@selectedPercent`: The formatted percentage string (e.g., `"75%"`).

##### 2. Action Triggers (`onSelect:` / `trigger:`)
Trigger modal presentation, URL navigation, or custom telemetry when a chart item is clicked:

```markdown
::: progressChart selection: @activeMember onSelect: open-panel:memberDetail trigger: event:memberSelected
### Sprint Progress
| Member | Completed |
| :--- | ---: |
| Sarah | 92% |
| Alex | 74% |
| Elena | 88% |
:::
```

##### 3. Standalone Interactivity (`interactive`)
Enable interactive selection feedback and visual focus states without declaring a target variable:

```markdown
::: pieChart interactive
### Market Share
| Platform | Share |
| :--- | ---: |
| Mobile | 58% |
| Desktop | 38% |
| Other | 4% |
:::
```

##### 4. Accessibility & Screen Reader Integration
Every interactive chart item adheres to WCAG 2.1 AA accessibility guidelines:
- **Traits & Roles**: Interactive items dynamically expose button and selected state traits when active.
- **Custom Accessible Actions**: Screen reader users can discover and select items via accessible actions / rotor menus (e.g. `"Select Q1"`, `"Select Mobile"`).
- **Default Activation**: Activating an item via assistive touch or screen reader triggers selection and attached actions.
- **Contextual Hints & Values**: Clear percentage values and selection status hints inform assistive technologies of state transitions.

##### 5. Visual Styling & Focus Feedback
The Style Layer (`MarkdownChartStyle` / `MarkdownProgressItemStyleView`) provides polished visual responses:
- **Active Focus Ring**: Accented stroke outline and highlight background on selected chart items.
- **Unselected Dimming**: Automatically dims unselected chart segments/bars to 35–40% opacity when a selection is active.
- **Floating Tooltip Callout**: Displays category name, formatted numeric value, and percentage badge.

### Background Images & Contrast Scrims

**`bg-image:` attribute:**

Renders an asynchronous URL-loaded image as the group's background.

```markdown
::: heroBanner
style: hero
bg-image: https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=1200&q=80
---
# Welcome to MarkdownUI
Next-generation native Markdown engine.
:::
```

Contrast scrims (`dark`, `light`, or `none`) ensure accessibility contrast over background images:
- By default, `hero` and card styles (`card`, `positiveCard`, `negativeCard`, `neutralCard`) apply a dark contrast scrim with white text for WCAG 2.1 AA readability.
- Transparent containers and layouts (`carousel`, `grid`, `flow`, `row`, `column`, `plain`, `spacer`) have no overlay scrim.
- The host application's design system controls the exact scrim opacity and text treatment.

### Live Content Replacement (`style: liveContent`)

A group styled `liveContent` (or `live`) marks its content as swappable by the consuming application at runtime — the markdown you author is the *default* content; the consuming application can replace it with a native view or component keyed by the group's `id`, without a document reload.

```markdown
::: orderStatus
style: liveContent
---
Waiting for your order details…
:::
```

Unlike swapping between different `>>>` panels authored in the same document (e.g. via `open-panel:` triggers), `liveContent` lets the **consuming application** inject an arbitrary native component that isn't markdown at all — e.g. a live interactive map, a native chart the host already has a component for, or dynamic content fetched after the document loaded.

**Consuming Application Integration Contract:**

- **Registration**: The consuming application registers a live content provider handler keyed to the group `id` (e.g., `"orderStatus"`).
- **Active Replacement**: When the provider supplies an active native component or view, it **replaces** the group's markdown content entirely.
- **Fallback Restoration**: When the provider supplies empty/null (or no replacement), the original markdown content renders unchanged.
- **Strict Scoping**: A group not styled `liveContent` is never replaced, even if a provider is registered for a matching id — this safety boundary is enforced strictly by the specification.

#### When to Use `::: liveContent` vs. `||| switch`

| Use Case | Recommended Feature | Why |
| :--- | :--- | :--- |
| **Markdown-Authored Dynamic Views** (e.g. multi-step wizard, confirmation card) | `||| switch <variable>` | Fully self-contained inside the Markdown document; zero consuming application UI code required. |
| **Native Host Views** (e.g. live MapView, camera preview, native payment sheet) | `::: liveContent` | Injects an arbitrary native view or component provided by the consuming application at runtime. |

### Panel Definitions (`>>>`)

Panel definitions declare named content that is either presented as a modal sheet when triggered by a `!!!` action element, or inlined as static display content when referenced by `label: >>>id`. They are **not rendered inline** as document blocks — they are pure named definitions.

#### Syntax

```
>>> sheetId
title: Sheet Navigation Title
---
Panel body content (full markdown supported).

Headers, lists, tables, code blocks, and inline elements all work here.
>>>
```

| Attribute | Required | Description |
| --------- | -------- | ----------- |
| `id` | Yes | Unique name used to reference this panel (on the `>>>` opening line) |
| `title:` | No | Navigation bar title shown when the panel is open |
| `displayMode:` | No | How the panel content is presented when triggered — `sheet` (default), `page`, `alert`, or `actionSheet` |

**`displayMode:` values:**

| Value | Presentation |
| ----- | ------------ |
| `sheet` | Modal sheet sliding up from the bottom — **default** when omitted |
| `page` | Navigation page pushed onto the surrounding navigation stack or router, with a large navigation title |
| `alert` | Confirmation/alert dialog. If the body is plain paragraphs plus `!!!` buttons only, renders as a native system alert dialog. If it contains tables, lists, inputs, or other structured blocks, automatically falls back to a rich, strictly-modal alert card that renders the full body. See **Alert & Action Sheet Presentation** below. |
| `actionSheet` | Option-selection dialog. Same plain/rich fallback as `alert`, rendered via the native confirmation or action sheet dialog for the plain case. |

```
>>> helpContent
title: Help & Support
displayMode: page
---
## Help

Everything you need to know about using this feature.
>>>
```

#### Triggering from an action element

Use `trigger: open-panel:id` on a `!!!` button action to present the named panel as a modal sheet:

```
>>> helpContent
title: Help & Support
---
## Help

Everything you need to know about using this feature.
>>>

!!! openHelp
trigger: open-panel:helpContent
style: ghost
---
Need Help?
!!!
```

When the button is tapped, the library looks up `helpContent` in the sheet registry and presents the panel.

#### Reuse

The same panel definition can be referenced from multiple action elements:

```
>>> privacyPolicy
title: Privacy Policy
---
...
>>>

!!! signupTerms
typeOf: button
trigger: open-panel:privacyPolicy
style: neutralCard
---
Review Privacy Policy
!!!

!!! settingsTerms
typeOf: button
trigger: open-panel:privacyPolicy
---
View Privacy Policy
!!!
```

#### Alert & Action Sheet Presentation (`displayMode: alert` / `actionSheet`)

A panel with `displayMode: alert` or `displayMode: actionSheet` still uses the same `>>>`/`!!!` syntax as a `sheet` panel — no new markdown syntax is introduced. The engine inspects the panel body once when it's triggered and picks one of two presentations automatically:

- **Native**: the body contains only plain paragraphs (the alert's message) and `!!!` buttons. Renders via the system alert dialog (for `displayMode: alert`) or native confirmation dialog / action sheet (for `displayMode: actionSheet`). Button labels are reduced to plain text — native alert chrome does not reliably render rich content, so bold/custom-style spans in a button's label are not preserved.
- **Rich fallback**: the body contains anything else — a table, a list, a `???` input, a nested `:::` group, a code block, etc. Renders as a strictly-modal card that presents the **full** markdown body (buttons included, rendered inline exactly as authored) inside a scrollable, dimmed-backdrop overlay instead.

**Simple confirmation example (native):**

```
>>> confirmDelete
title: Delete Album?
displayMode: alert
---
This action cannot be undone.

!!! cancelBtn
style: secondary
---
Cancel
!!!

!!! deleteBtn
style: primary
trigger: event:deleteConfirmed
---
Delete
!!!
>>>

!!! deleteAlbumBtn
style: destructive
trigger: open-panel:confirmDelete
---
Delete Album
!!!
```

**Rich fallback example** — a pipe table pushes this into the modal-card presentation automatically:

```
>>> pricingConfirm
title: Confirm Plan
displayMode: alert
---
| Plan | Price |
| ---- | ----- |
| Pro  | $12/mo |

!!! cancelBtn
style: secondary
---
Cancel
!!!

!!! confirmBtn
style: primary
trigger: event:planConfirmed
---
Subscribe
!!!
>>>
```

**Button role mapping** — a button's `style:` drives its native dialog role (native path) or which action the strictly-modal card treats as "cancel" for its Escape-key fallback (rich path):

| Button `style:` | Role |
| ---------------- | ---- |
| `destructive` | Destructive (danger/red emphasis) |
| `ghost` or `secondary` | Cancel (dismissive emphasis) |
| `primary`, `plain`, omitted, or `[namespace:]name` | Default |

> **Omitting `style:` defaults to `secondary`** (existing `!!!` behavior), which maps to the Cancel role here. Always set `style: primary` explicitly on the button that should read as the main confirming action inside an `alert`/`actionSheet` panel.
>
> **`actionSheet` panels with 3+ options are especially easy to get wrong here.** Every button without an explicit non-cancel `style:` maps to the Cancel role — with more than one option, that means more than one button claims the Cancel role, which native dialog implementations may reject or hide options for. Give every non-cancel option an explicit `style:` other than `secondary`/`ghost` (`style: plain` reads naturally for ordinary choice rows) and reserve the omitted/`secondary` default for the single actual "Cancel" button.

**Strict modal behavior:**

- Neither presentation can be dismissed by tapping outside — the native alert dialog never supports backdrop dismissal, and the rich fallback card explicitly swallows backdrop taps.
- The rich fallback card marks itself as modal for accessibility and disables the rest of the document while presented — the user cannot interact with anything behind it.
- Pressing Escape (hardware keyboard) on the rich fallback card fires the `ghost`/`secondary`-styled button's triggers (if one exists) and dismisses; otherwise Escape is consumed and does nothing — the dialog can only be dismissed via an explicit button tap.
- `???` inputs work inside an `alert`/`actionSheet` panel exactly as they do inside a `sheet` panel (see Form Validation below) — the rich fallback renders the body as a fully self-contained nested document with its own validation scope, so a `!!!` submit button inside it blocks and shows inline errors exactly as it would anywhere else.

### Actions (`!!!`)

A button element that fires a one-time trigger on tap. The visible label is arbitrary inline block content defined between a `---` separator and the closing `!!!`.

**Structure:**

1. Opening line: `!!!` followed by a space and a unique element id
2. Attribute lines: `trigger:`, optional `style:`
3. `---` separator — switches to content mode
4. Any block elements (paragraphs, groups, images, lists…) as the button label
5. Closing line: exactly `!!!`

```
!!! signUpBtn
trigger: event:signUpTapped
style: primary
---
Create your free account →
!!!
```

```
!!! viewReceiptBtn
trigger: open-panel:receiptPanel
style: plain
---
::: receiptCard
style: card
---
### Payment Confirmed ✓
**$112.57** charged to Visa •••• 4242.
:::
!!!
```

#### Standalone Action Links & Inline Buttons (Author Shorthand)

For simple buttons or inline actions, authors can use link syntax with action schemes (`action:`, `event:`, `open-panel:`, `panel:`, `set:`, `toggle:`, `clear:`, `submit:`, `submit`):

```markdown
<!-- Standalone Action Button with Attributes -->
[Complete Purchase →](action:submitOrder){primary}

<!-- Destructive Action: there's no confirm: attribute — use an alert panel
     (see Alert & Action Sheet Presentation) so the user has to tap through
     a confirmation step before the destructive action actually fires -->
[Delete Account](open-panel:confirmDeleteAccount){destructive}

<!-- Action with Panel View Reference -->
[>>>proTierCard](action:selectPlan)

<!-- Sequential Standalone Buttons (Vertical Stack) -->
[Cancel](action:cancel){ghost}
[Save Changes](action:saveChanges){primary}

<!-- Single-Line Multi-Action Rows (The 3 Golden Rules) -->
<!-- Split / Space-Between: Left & Right pinned buttons -->
[Cancel](action:cancel){ghost} ... [Confirm](action:confirm){primary}

<!-- Centered Buttons: Spacers on both ends -->
... [Decline](action:decline) [Accept](action:accept){primary} ...

<!-- Trailing / Right-Aligned Single Button -->
... [Submit Application](action:submit){primary}

<!-- Leading Cluster of Buttons -->
[Save Draft](action:draft){secondary} [Publish](action:publish){primary}

<!-- Equal 50/50 Flex-Grow Row -->
[Decline](action:decline) = [Accept](action:accept){primary}

<!-- Buttons inside Explicit Container (Horizontal Row) -->
::: row
[Back](action:back){ghost}
[Next](action:next){primary}
:::

<!-- Inline Action Links inside sentences, blockquotes, lists, and tables -->
Click [Save Draft](action:saveDraft){ghost} or [Submit](action:submitOrder){primary} to finish.

> Note: Please review our [Terms of Service](open-panel:termsModal){primary} before proceeding.

- [Download Specification](action:downloadSpec)
- [View Changelog](open-panel:changelogSheet)

| Plan | Action |
| :--- | :--- |
| Standard | [Select](action:chooseStandard) |
| Pro | [Upgrade](action:upgradePro){primary} |
```

**Supported Action URL Schemes:**

| Scheme | Example | Behavior |
| --- | --- | --- |
| `action:<name>` | `action:submitOrder`, `action://checkout` | Strips `action:` and emits `.event(name: "submitOrder")` (or executes nested command) |
| `event:<name>` | `event:userCompleted`, `event://analytics` | Emits `.event(name: "userCompleted")` telemetric event |
| `open-panel:<id>` | `open-panel:helpSheet`, `open-panel://menu` | Presents the named `>>>` panel |
| `panel:<id>` | `panel:helpSheet`, `panel: >>>helpSheet` | Shorthand alias for `open-panel:<id>` |
| `>>> <id>` | `>>>settingsModal` | Shorthand panel presentation trigger |
| `open-url:<url>` / `url:<url>` | `open-url:https://example.com`, `url:https://example.org` | Opens URL in system browser (supports `{{stateKey}}` template interpolation) |
| `https://…` / `http://…` | `[Docs](https://example.com){primary}` | Direct web URL; when paired with action styling, opens external link |
| `set:<key>=<val>` | `set:theme=dark`, `set:qty=qty + 1` | Sets reactive state key-value (evaluates arithmetic expressions automatically) |
| `set:<k1>=<v1>, <k2>=<v2>` | `set: a=1, b=2, c=3` | Multi-variable assignment — updates each key in sequence |
| `set:<arr>[<id>].<prop>=<val>` | `set:tasks[t1].title="Done"` | Subscript path assignment — updates item property by ID or index in array |
| `toggle:<key>` | `toggle:isExpanded` | Toggles state boolean (`"true"` / `"false"`) or flips numeric `0`/`1` |
| `toggle:<arr>[<id>].<prop>` | `toggle:tasks[t1].isCompleted` | Subscript path toggle — flips boolean property of item by ID or index in array |
| `clear:<key>` | `clear:sessionToken` | Removes key from reactive state |
| `insert:<arr> = <payload>` / `push:` | `insert:tasks = { id: UUID(), title: newTaskTitle, isCompleted: false }` | Appends item into array, dynamically resolving `UUID()`, `now()`, and state variables |
| `remove:<arr>[<match>]` / `delete:` | `remove:tasks[task.id]`, `delete:tasks[0]` | Deletes item from array matching by property (`id`, `taskId`, `key`), string equality, or index |
| Chained triggers (`;`) | `insert: tasks={id:UUID(),title:newTask}; set: newTask=""` | Executes multiple actions in sequential order |
| `submit:<formId>` | `submit:orderForm`, `submit:form(fieldA, fieldB)` | Triggers form validation and submits `orderForm` |
| `submit` | `submit`, `submit(fieldA, fieldB)` | Triggers default form submission |

> **Dynamic Array Actions & Interactive Todo Lists:**
> State arrays automatically expand in loops. When an `insert:`, `push:`, `remove:`, or `delete:` action is triggered, the consuming application's rendering engine re-renders and re-expands the loop in real time.
> ```markdown
> @tasks([{"id": "task-1", "title": "Buy groceries", "isCompleted": false}])
> @newTaskTitle("")
> 
> ??? newTaskTitle
> typeOf: text
> placeholder: What needs to be done?
> ???
> 
> [Add Task](insert: tasks = { id: UUID(), title: newTaskTitle, isCompleted: false }; set: newTaskTitle = ""){primary}
> 
> ~~~ tasks as task
> - [x] {{task.title}} [Toggle](toggle: tasks[{{task.id}}].isCompleted) [Delete](remove: tasks[{{task.id}}]){destructive}
> ~~~
> ```

> **Parse-Time Buttons vs. Runtime Inline Links:**
> - **Standalone Buttons & Action Rows** (`!!!` or `[Btn](action:...){primary}`) are pre-parsed into `MarkdownAction` blocks at document parse time.
> - **Inline Links in Paragraphs / Tables** (`Click [here](panel:settingsModal) to proceed`) render inside formatted text runs. When tapped, the consuming application intercepts the tap and delegates to `MarkdownURLRouter`, which dynamically routes to the action trigger, footnote popup, or system browser with zero runtime overhead.

**Button Style Variants & Shorthands:**

| Style | Long Form | Shorthand | Description |
| --- | --- | --- | --- |
| Primary | `{style:primary}` | `{primary}` | Prominent accented filled button |
| Secondary | `{style:secondary}` | `{secondary}` | Standard bordered button (default) |
| Ghost | `{style:ghost}` | `{ghost}` | Borderless minimal button |
| Destructive | `{style:destructive}` | `{destructive}` | Alert red tinted button |
| Plain | `{style:plain}` | `{plain}` | Transparent unstyled tap target |
| Processing | `{style:processing}` | `{processing}` | Loading / in-flight state indicator |
| Chevron / Cell | `{style:chevron}` | `{chevron}`, `{cell}`, `{tableview}`, `{tableviewcell}` | Inset Grouped List cell element with leading icon slot, bold headline title, secondary subtitle, and trailing disclosure chevron (`>`) |

**Modifiers & Attributes:**
- `id:<name>` — Sets an explicit identifier for telemetry or programmatic lookup.
- `chevron` / `cell` — Renders an inset grouped list cell row with trailing disclosure chevron (`>`), full container width, and edge-to-edge touch highlight.
- `icon:<name>` — Explicit icon name or symbol displayed in the leading 28x28 slot.
- `subtitle:<text>` / `detail:<text>` — Explicit subtitle rendered in secondary 13pt caption font.

> **No per-button `confirm:` or `align:`:** text alignment is automatic — derived from `style:` (`ghost`/`plain` hug leading; every other style centers) — with no author-facing override. There's also no `confirm:` attribute for a "are you sure?" prompt before a destructive action fires; use an alert panel (`>>> id` with `displayMode: alert`, see [Alert & Action Sheet Presentation](#alert-action-sheet-presentation-displaymode-alert-actionsheet)) to require a confirmation tap first.

#### Inset Grouped List Cell Pattern (`::: tableview` / `{cell}`)

To create an inset grouped list view with distinct icon columns, bold titles, secondary subtitles, and trailing chevrons:

```markdown
::: tableview
[🛒 **Store Demo** — Broadband ordering & plan toggles](action:openExample:store){chevron}
***
[🛍️ **Cart & Checkout** — Retail bag, shipping & multi-step payment](action:openExample:checkout){chevron}
***
[🎵 **Albums & Loops** — Dynamic looped records & member filtering](action:openExample:albums){chevron}
***
[📊 **Executive Dashboard** — KPI delta capsules & responsive grids](action:openExample:dashboard){chevron}
***
[✅ **Todo Task List** — Dynamic task cards, toggles & live summary](action:openExample:todo){chevron}
:::
```

##### Explicit Attributes Syntax Variant:
```markdown
::: tableview
[Settings](action:openSettings){cell, icon: gear, subtitle: Application preferences and sync}
***
[Notifications](action:openNotifications){cell, icon: bell.fill, subtitle: Push alerts and sounds}
***
[Privacy & Security](action:openPrivacy){cell, icon: lock.fill, subtitle: Biometrics and permissions}
:::
```

##### List Cell Specifications:
1. **Dedicated Leading Icon Column**:
   - Automatically detects leading emojis (e.g. 🛒, 🛍️, 🎵) or explicit `icon:` attributes (e.g. `icon: gear`).
   - Sized in a fixed `28x28` slot (`alignment: .center`), guaranteeing all row titles align along a single vertical axis.
   - Multi-line text never wraps underneath the icon.
2. **Typography & Content Hierarchy**:
   - **Title**: `16pt .semibold` font in primary color.
   - **Subtitle**: `13pt` caption font in secondary text color placed directly underneath the title.
   - Automatic extraction via separators (`\n`, ` — `, ` – `, ` -- `, ` - `, ` | `) or explicit `subtitle:` / `detail:` attributes.
3. **Disclosure Chevron**:
   - Vertically centered on the trailing edge (disclosure chevron glyph, `14pt .semibold`).
4. **Flush List Container & Hairline Inset Dividers**:
   - Supported via `::: tableview` or `::: list` archetypes (and automatically activated when a `::: card` contains `{chevron}` items).
   - Container uses `padding: 0` and `spacing: 0` with `12pt` corner clipping so cell touch highlights run edge-to-edge.
   - Inset dividers (`***`) automatically apply a `56pt` leading inset past icons (or `16pt` for text-only rows), matching standard inset list separator guidelines.

> **Autonomous Action Sizing (Zero Manual Width Knobs)**:
> In MarkdownUI, action button widths are determined automatically by the layout engine based on container archetype, content measure, and device context:
> - **In horizontal rows (`::: row`) & flows (`::: flow`)**: Buttons **hug their content** (`maxWidth: nil`), aligning side-by-side cleanly without crowding or pushing siblings off-screen.
> - **In responsive grids (`::: grid`)**: Buttons **expand to fill the allocated grid cell column** (`maxWidth: .infinity`).
> - **In auto layouts (`::: auto`)**: `AdaptiveFlexLayout` measures child widths; actions exceeding $70\%$ container width take a dedicated full-width row, while compact actions share rows via flex-grow.
> - **In cards (`::: card`, `::: hero`)**: Primary, secondary, and destructive call-to-actions automatically **expand to fill container width** (`maxWidth: .infinity`), while `ghost` and `plain` links hug content.
> - **At root document level**: Primary actions expand to fill width on compact displays (mobile screens) for easy reachability, and hug content on wide displays (desktop and tablets).

#### Referencing Panel IDs for Rich View Objects (`content: >>>panelId`)

When an action's button surface requires a complex view (such as an interactive card or multi-element tile), authors can define the rich content once as a named panel (`>>>panelId`) and reference it cleanly:

```markdown
>>> proTierCard
::: card
### ⚡ Pro Tier — $29/mo
Unlimited cloud sync, 24/7 priority support, and custom themes.
:::
>>>

!!! selectProBtn
content: >>>proTierCard
trigger: event:selectPlan
style: plain
!!!
```

**`trigger:` values:**

| Value | Behaviour |
| ----- | --------- |
| `submit: formId` / `submit` | Identifies this as a form submit button. Validates groups in `variables:` or inline `submit: formId(var1, var2)` before submission. |
| `https://…` / `http://…` | Opens direct web URL in the system browser |
| `open-url: URL` / `url: URL` | Opens URL in system browser (supports `{{stateKey}}` template interpolation) |
| `open-panel: panelId` / `panel: panelId` | Presents the named `>>>` panel as a modal sheet, page, or alert (supports `panel://id` and `>>>panelId`) |
| `event: eventName` | Fires a named event via `.onMarkdownTelemetricEvent` (supports `event://name`) |
| `action: customAction` | Strips `action:` prefix and invokes nested trigger or emits named event |
| `set: key=value` | Sets `state[key]` to `value` (evaluates arithmetic expressions automatically) |
| `set: k1=v1, k2=v2` | Multi-variable assignment — assigns each variable in sequence |
| `toggle: key` | Flips `state[key]` between `"true"` and `"false"` (or toggles `1`/`0`) |
| `clear: key` | Removes `key` from reactive state |

**Multiple triggers & Semicolon Sequences:**

A button can fire more than one trigger in several flexible ways:
1. **Repeating `trigger:` lines**:
   ```
   !!! saveAndNavigate
   trigger: set: onboarded=true
   trigger: event: onboardingComplete
   trigger: open-panel: welcomePanel
   style: primary
   ---
   Get Started
   !!!
   ```
2. **Semicolon-separated compound sequence**:
   ```
   trigger: set: count = 0; open-panel: welcomePanel; event: started
   ```
3. **Multi-variable set assignment**:
   ```
   trigger: set: step = 1, status = "active", score = 100
   ```

**Attributes:**

| Attribute | Required | Description |
| --------- | -------- | ----------- |
| `trigger:` | No* | The action to perform — may be repeated for multiple triggers. See trigger table above. Defaults to `event:\(id)Tapped` when omitted |
| `variables:` | No | Comma-separated list of field IDs to validate when `trigger: submit:` is used (e.g. `variables: fullName, email`). When omitted, all inputs are validated. |
| `style:` | No | Visual style — built-in (`primary`, `secondary`, `ghost`, `destructive`, `plain`, `processing`) or namespaced (`app:pillWithIcon`). Default `secondary` |
| `*(custom key)*` | No | Arbitrary dynamic key-value properties (e.g. `icon:`, `badge:`, `variant:`) passed directly to host custom action styles |

*At least one `trigger:` line is recommended. When omitted, the button fires a default `event:` trigger named `\(id)Tapped`.

**`style:` values:**

| Value | Appearance |
| ----- | ---------- |
| `primary` | Filled black/white capsule with contrasting label — prominent high-emphasis CTA |
| `secondary` | Outlined capsule with a subtle stroke border — **default when `style:` is omitted** |
| `ghost` | No background or border — text and padding only — for low-emphasis actions |
| `destructive` | Red filled capsule with white semibold text — for irreversible actions |
| `processing` | Subtle accent-tinted capsule with a native spinning indicator (`ProgressView`) — for in-flight / asynchronous processing actions |
| `plain` | No capsule decoration; the content block is the full tap target |
| `[namespace:]name` | Custom action style identifier defined by the host application (e.g. `app:pillWithIcon`) |

#### Custom Action with Dynamic Attributes:

```markdown
!!! upgradeBtn
style: app:pillWithIcon
icon: star.fill
badge: PRO
trigger: event:upgradeTapped
---
Upgrade to Pro →
!!!
```

**Examples:**

```
!!! accountSettings
trigger: open-panel:settingsPanel
style: ghost
---
Account & Security Settings →
!!!
```

```
!!! learnMore
trigger: open-url:https://example.com/docs
---
Read the Docs
!!!

!!! viewHelp
trigger: open-panel:helpContent
style: neutralCard
---
Need Help?
!!!

!!! confirmOrder
trigger: submit: checkoutForm
variables: billingContact, cardDetails
style: primary
---
Place Order
!!!

!!! activateDarkMode
trigger: set:theme=dark
trigger: event:themeChanged
style: secondary
---
Switch to Dark Mode
!!!
```

### Accordion (`^^^`)

A fence that creates an expandable element with two content zones: a **default view** (always visible) and an **expanded view** (revealed when the user taps). An optional property block sets per-item options such as the toggle style.

**Structure:**

1. Opening line: `^^^` followed by a space and a unique element id. Append ` open` to pre-expand the item.
2. Optional property block: `key: value` lines
3. `---` separator — ends the property block and opens the default view zone
4. Default view content — always visible (the tap target)
5. `vvv` separator — closes the default view zone and opens the expanded view zone
6. Expanded view content — revealed on tap
7. Closing line: exactly `^^^`

The property block and `---` are optional — if the first line after the opening is not a recognised property, it is treated as the start of the default view content. This keeps the syntax backwards compatible: a bare `^^^` item with no properties works exactly as before.

**Minimal example (no property block):**

```
^^^ faq-what
**What is MarkdownUI?**

{secondary}Declarative UI engine for rich Markdown{}
vvv
MarkdownUI converts plain markdown into native interactive components — cards, panels,
inputs, and forms — without writing boilerplate UI code.
^^^
```

**With property block:**

```
^^^ release-notes
style: showmore
---
**Version 3.2 — What's New**

Flow layout and superscript/subscript inline styles are now available.
vvv
- **Flow layout** (`style: flow`) — group children wrap across multiple rows
- **Superscript** (`^text^`) and **subscript** (`~text~`) — inline text raised or lowered
^^^
```

**Properties:**

| Property | Values | Default |
| -------- | ------ | ------- |
| `style` | `chevron` · `showmore` · `custom` | `chevron` |

**`style` values:**

| Value | Toggle control |
| ----- | -------------- |
| `chevron` | Rotating `›` chevron in the header row; the entire default view row is the tap target |
| `showmore` | \"Show more / Show less\" text button that appears below the default view content |
| `custom` | Custom accordion chrome defined by the host application |

**Pre-expanding an item:**

Append ` open` (case-insensitive) to the opening line:

```
^^^ lisinopril open
style: showmore
---
**Lisinopril 10 mg**
{secondary}Once daily · ACE inhibitor{}
vvv
Take once daily, with or without food. Avoid potassium supplements unless directed.
^^^
```

**Sequences — implicit close:**

Opening a new `^^^` item while one is already open implicitly closes the previous one. A bare `^^^` closes the last open item. An explicit closing `^^^` on each individual item is not required:

```
^^^ faq-1
**Question one?**
vvv
Answer one.
^^^ faq-2
**Question two?**
vvv
Answer two.
^^^
```

**Inside a group card:**

Wrap the accordion in a `:::` group to apply card styling:

```
::: medsCard
style: card
---
^^^ lisinopril open
**Lisinopril 10 mg**
{secondary}Once daily · ACE inhibitor{}
vvv
Take once daily, with or without food.
^^^ atorvastatin
**Atorvastatin 40 mg**
{secondary}Once nightly · Statin{}
vvv
Take at bedtime. Avoid grapefruit juice.
^^^
:::
```

> **Author Shorthand for Containers (`::: card if:"..."`)**:
> If a conditional is used solely to guard an entire container (such as a card, row, or grid), authors do not need to wrap it inside `||| ... |||`. Use the combined syntax directly: `::: card if:"isPro and group in [a, b]"` or `::: card unless:"isGuest"`. See [Combined Conditional Containers](#combined-conditional-containers-author-shorthand-card-if).

**Sigil table:**

| Sigil | Role | Notes |
| ----- | ---- | ----- |
| `^^^ id` | Opens a new accordion item | Append ` open` to pre-expand |
| `^^^` (bare) | Closes the current item and the accordion | |
| `---` | Ends the property block; opens the default view zone | Only acts as a property separator before any content line; `---` inside the default or expanded zones renders as a standard divider |
| `vvv` | Closes the default view zone; opens the expanded view zone | Dedicated to accordion — does not collide with `---` or `===` |

### Conditional Views (`|||`)

A fence that shows or hides blocks based on a condition expression evaluated against internal state. State is maintained automatically inside `MarkdownView` — no host-app code is required.

**Structure:**

1. Opening line: `|||` followed by a space and a condition expression
2. Content shown when the condition evaluates to `true`
3. Optional `else:` line — separates the true zone from the false zone
4. Content shown when the condition is `false` (only when `else:` is present)
5. Closing line: exactly `|||`

**Minimal example — show/hide a block:**

```
||| showDetails
These details are only visible when `showDetails` is truthy.
|||
```

**With an `else:` zone:**

```
||| plan=planPro
You are on the Pro plan.
else:
Upgrade to Pro for more features.
|||
```

#### Multi-State Switch (`||| switch <variable>`)

For state machines, multi-step checkout flows, and reactive interfaces, `||| switch` evaluates a state variable reactively and renders the matching `case <value>:` branch. It eliminates nested `else:` staircases, supports automated timed transitions (`after: <delay> -> <nextState>`), and provides built-in accessibility support for screen readers.

**Interactive Order Flow Example with Accessibility:**

```markdown
||| switch orderState
case prompt:
::: hardwareDetails
style: card
---
#### Quick Hardware Replenishment
Workstation dock with 140W power delivery.

!!! submitOrderBtn
trigger: event:placeQuickOrder
style: primary
---
Place Quick Order ($49.00) →
!!!
:::

case processing:
announce: "Authorizing order. Please wait."
::: processingCard
style: neutralCard
---
⏳ **Authorizing & Dispatching Order…**

Connecting to logistics gateway · Verifying local warehouse inventory · Securing courier dispatch slot.
:::

case completed:
announce: "Order confirmed and dispatched. Order ID #{{receipt.id}}."
::: receiptCard
style: card
---
#### ✅ Order Confirmed & Dispatched!
{green}● Dispatched · Order ID: #{{receipt.id}}{}

- **Total Charged:** {{receipt.total|$49.00}}
- **Estimated Arrival:** {{receipt.eta|Tomorrow by 10:00 AM}}
:::

default:
::: fallback
style: neutralCard
---
Unknown order status.
:::
|||
```

**Features & Syntax:**
- **Matching**: Matches against `variable` case-insensitively. Defaults to first branch if variable is unset.
- **Declarative Announcements (`announce:`)**: A case header attribute specifying text to announce to screen readers when the branch becomes active. The `announce:` attribute is the strict, single standard across all platforms (no aliases). Supports interpolated variables (e.g. `announce: "Order confirmed. ID #{{receipt.id}}."`).
- **Inline Bracket Attributes**: Combine transitions and announcements on the case line:
  ```markdown
  case processing [announce: "Processing order...", after: 2s -> completed]:
  ```
- **Automatic Screen Reader Focus Redirection**: When a branch transitions, screen reader focus automatically shifts to the newly revealed branch content using native accessibility focus management, preventing users from losing context when the tapped button disappears.
- **Timed Transitions**: Optional `after: 2s -> <nextState>` automatically transitions the state using background asynchronous timers.
- **Dynamic Data**: Resolves `{{key}}` interpolations (e.g. `{{receipt.id}}`, `{{receipt.total}}`) inside any branch as soon as backend data is updated via `setData` or two-way binding (`markdownValueById`).
- **Fallback**: Optional `default:` branch renders if the state matches no declared case.
- **Screen Reader Announcements**: Dynamic screen reader announcements can be authored directly on case headers (`announce: "..."`), and consuming applications can also attach programmatically tailored speech prompts.

**Condition expression syntax:**

Conditional views use the same expression language as rule `fails-if:` expressions. All operators from `MarkdownRuleExprParser` are available.

**Logical operators:**

| Operator | Example | Evaluates as |
| -------- | ------- | ------------ |
| Bare field | `showDetails` | `true` when the field is present and non-empty (non-empty string, `true` bool, non-empty array) |
| `!` / `not` | `!isPro` / `not isPro` | Negates the sub-expression |
| `&&` / `and` | `isPro && darkMode` / `isPro and darkMode` | `true` when both sub-expressions are true |
| `\|\|` / `or` | `plan=planPro \|\| plan=planTeam` / `plan=planPro or plan=planTeam` | `true` when either sub-expression is true |
| `()` | `(plan=planPro or plan=planTeam) and darkMode` | Standard grouping for compound expressions |

**Predicate operators:**

| Operator | Example | Evaluates as |
| -------- | ------- | ------------ |
| `field=value` / `field == 'val'` | `plan=planPro` / `role == 'admin'` | `true` when `state["plan"] == "planPro"`; for checkbox groups, `true` when `"planPro"` is among the selected values |
| `field!=value` | `plan!=planFree` | `true` when the field value does not equal `"planFree"` |
| `field in [a,b]` / `field=[a,b]` | `role in [admin, owner]` / `tier in ['pro', 'team']` | `true` when the field value is one of the listed strings (quotes optional) |
| `field not in [a,b]` / `field!=[a,b]` | `role not in [guest, viewer]` | `true` when the field value is not in the list |
| `field=@other` | `confirmPassword=@password` | `true` when `field`'s current value equals `other` field's current value (cross-field comparison) |
| `field!=@other` | `confirmPassword!=@password` | `true` when `field`'s current value differs from `other` field's current value (cross-field comparison) |
| `field~=regex` | `email~=@example\.com$` | `true` when the field value matches the regex |
| `field~!=regex` | `email~!=@test\.` | `true` when the field value does not match the regex |
| `field<n` | `age<18` | `true` when the numeric field value is less than `n` |
| `field>n` | `score>100` | `true` when the numeric field value is greater than `n` |
| `field<=n` | `age<=17` | `true` when the numeric field value is ≤ `n` |
| `field>=n` | `score>=50` | `true` when the numeric field value is ≥ `n` |
| `field#=n` | `selections#=3` | `true` when the selection count equals `n` |
| `field#!=n` | `selections#!=0` | `true` when the selection count does not equal `n` |
| `field#<n` | `tags#<5` | `true` when the selection count is less than `n` |
| `field#>n` | `tags#>0` | `true` when the selection count is greater than `n` |
| `field#<=n` | `tags#<=10` | `true` when the selection count is ≤ `n` |
| `field#>=n` | `tags#>=2` | `true` when the selection count is ≥ `n` |
| `field%n=r` | `$loop.index%2=0` | `true` when `Int(field) % n == r` — integer remainder equals `r` |
| `field%n!=r` | `$loop.index%2!=0` | `true` when `Int(field) % n != r` — integer remainder is not `r` |

Precedence (lowest to highest): `||` → `&&` → unary `!`. Use parentheses to override.

**State sources:**

`MarkdownView` maintains a unified `[String: MarkdownVariable]` condition dictionary that is fed by all state-producing constructs:

| Source | How it enters condition state |
| ------ | ----------------------------- |
| Radio button (`singleSelection`) | Group name maps to the currently selected option id. E.g., group `plan` with selected id `planPro` sets `conditionState["plan"] = "planPro"` |
| Checkbox group (`selections`) | Group name maps to an array of selected option ids. E.g., group `consent` with two checked items stores `["terms", "marketing"]`; use `consent=terms` to test membership |
| Data variable (`@key(value)`) | Seeded at parse time — all `@key(value)` lines are converted to strings and loaded before any view appears |
| `toggle:` action trigger | Flips the key between `"true"` and `"false"` |
| `set:` action trigger | Sets the key to an explicit string value |
| `clear:` action trigger | Removes the key from state |

**Action triggers for state mutation:**

Three new `trigger:` values on a `!!!` button mutate condition state directly:

| Trigger | Example | Effect |
| ------- | ------- | ------ |
| `toggle:key` | `trigger: toggle:showDetails` | Flips the key between `"true"` and `"false"` |
| `set:key=value` | `trigger: set:mode=dark` | Sets the key to the given string value |
| `clear:key` | `trigger: clear:mode` | Removes the key from the condition dictionary |

These triggers are **internal only** — they do not fire a telemetric event and are never sent to the consuming app.

```
!!! toggleDetailsBtn
trigger: toggle:showDetails
style: secondary
---
Toggle Details
!!!
```

**Full compound example:**

```
!!! toggleDarkMode
trigger: toggle:darkMode
style: secondary
---
Toggle Dark Mode
!!!

??? condPlanFree
typeOf: singleSelection
group: plan
---
Free — $0
???

??? condPlanPro
typeOf: singleSelection
group: plan
---
Pro — $99 /yr
???

||| plan=condPlanPro || plan=condPlanTeam
::: paidCard
style: positiveCard
---
### Paid Plan Active
All premium features are unlocked.
:::
else:
::: freeCard
style: neutralCard
---
### Free Plan
Upgrade to unlock premium features.
:::
|||

||| (plan=condPlanPro || plan=condPlanTeam) && darkMode
::: combinedCard
style: card
---
### Pro + Dark Mode
Both conditions are satisfied.
:::
|||

@plan(condPlanFree)
```

**Sigil table:**

| Sigil | Role | Notes |
| ----- | ---- | ----- |
| `\|\|\| expression` | Opens a conditional block | The full text after `\|\|\| ` is the condition expression |
| `else:` | Separates the true zone from the false zone | Only recognised inside the true zone; renders as plain text outside a conditional |
| `\|\|\|` (bare) | Closes the innermost open conditional block | |

**Notes:**

- Conditionals are **transparent containers** — no element style point is exposed and they fire no telemetric events.
- `else:` must occupy the entire line (after trimming). It is only claimed inside the true zone.
- Opening a new `|||` while one is already open implicitly closes the previous one.
- An expression with an unknown key evaluates to `false` (`"" == false` and absent key == false).
- Selections are stored as an array of ids. Use `field=value` to test whether a specific option is selected — it checks array membership, not string equality.

### Accessibility & Screen Reader Announcements (`announce:`)

A-MDUI provides built-in, declarative screen reader announcement capabilities via the `announce:` attribute. It enables dynamic interfaces, reactive state machines, and multi-step workflows to vocally inform assistive technology users (Apple VoiceOver, Google TalkBack, NVDA, and JAWS) of state changes, background task completions, and critical milestones without requiring manual DOM manipulation or imperative platform-specific code.

#### Canonical Keyword Standard

The attribute name is strictly `announce:` across all platforms and syntax constructs. Deprecated aliases (such as `accessibility:`) are not permitted in conforming documents and are rejected by the parser to ensure clean, predictable AST generation.

#### Supported Syntactic Targets

The `announce:` attribute is supported across four core A-MDUI syntactic structures:

| Target | Syntax Pattern | Execution Behavior |
| :--- | :--- | :--- |
| **Multi-State Switch** | `case <value> [announce: "..."]:` or line `announce: "..."` | Vocalized when the branch becomes the active state |
| **Binary Conditional** | `\|\|\| <condition> [announce: "..."]` or line `announce: "..."` | Vocalized when the condition evaluates to `true` |
| **Container Groups** | `::: <archetype> [announce: "..."]` or block `announce: "..."` | Vocalized when the container enters the hierarchy |
| **Action Triggers** | `[Label](action:...){announce: "..."}` or `!!!` attribute `announce: "..."` | Vocalized immediately upon user activation |

#### Syntax Examples

##### 1. Multi-State Switch (`||| switch`)
```markdown
||| switch checkoutState
case processing [announce: "Processing your payment. Please wait...", after: 2s -> confirmed]:
  ⏳ Connecting to payment gateway...

case confirmed [announce: "Payment authorized. Order confirmed, ID #{{order.id}}."]:
  ✅ **Order Confirmed!**
  Your tracking number is {{order.id}}.

default:
  Order pending.
|||
```

##### 2. Binary Conditional (`|||`)
```markdown
||| isError [announce: "Booking failed. Seat is no longer available. Please choose another flight."]
::: callout [type: error]
#### ⚠️ Selection Unavailable
This seat was just reserved by another traveler.
:::
|||
```

##### 3. Container Groups (`:::`)
```markdown
::: callout [type: success, announce: "Boarding pass issued for flight NH-107. Seat Window, Priority Group 1."]
### ✅ Boarding Pass Issued · NH-107
**Seat:** Window · **Priority Group:** 1 · **Gate Closes In:** 29:52
:::
```

##### 4. Action Buttons (`[...]` & `!!!`)
```markdown
<!-- Inline Action Button -->
[Issue Instant Boarding Pass](action:issuePass){primary, announce: "Boarding pass issued for flight NH-107."}

<!-- Block Action Button -->
!!! issueTicket
trigger: action:issueTicket
style: primary
announce: "Ticket issued. Confirmation sent to your email."
---
Confirm & Issue Ticket
!!!
```

#### Template Interpolation

Announcements fully support reactive variable interpolation using `{{variable}}` syntax. Dynamic values from form controls, dataset records, or host state bindings are resolved before the announcement is vocalized:

```markdown
announce: "Flight {{selectedFlight}} selected for {{passengerCount}} traveler(s). Total: {{totalPrice | currency}}."
```

#### Live Ticking Timers vs. Milestone Announcements

A-MDUI distinguishes between **high-frequency UI updates** and **declarative milestone announcements** to balance visual richness with screen reader usability:

1. **High-Frequency Visual Countdowns (`{{ timer \| countdown }}` / `TimelineView`)**:
   - Visual timers that tick every second ("Gate Closes In: 29:52") must **not** dispatch speech announcements every second, as this produces unbearable audio chatter and completely blocks the user from navigating the screen.
   - For continuous countdowns, assistive technologies rely on the **On-Focus Snapshot Model**: VoiceOver and TalkBack read the exact remaining time when the user focuses on the card or timer element (e.g. *"Gate Closes In: 29 minutes and 52 seconds"*).
2. **Milestone Announcements (`announce:`)**:
   - Critical threshold events (such as transitioning from selection to "Boarding Pass Issued", or reaching "Final Call - 5 minutes remaining") dispatch explicit announcements via `announce:`.
   - Assistive technologies interrupt or queue these milestone events politely, keeping the user informed of critical state changes even if their focus is elsewhere.

#### Platform Implementation Architecture

| Platform | Assistive Technology API | Implementation Mechanism |
| :--- | :--- | :--- |
| **SwiftUI (AMarkdownUI)** | Apple VoiceOver | `AccessibilityNotification.Announcement(resolvedText).post()` |
| **Web (@a-mdui/web / React)** | NVDA, JAWS, VoiceOver, TalkBack | Offscreen dynamic live region container (`aria-live="polite"`, `aria-atomic="true"`) |
| **Android (Compose)** | Google TalkBack | `AccessibilityEvent(AccessibilityEvent.TYPE_ANNOUNCEMENT)` dispatched via the accessibility manager |

---

### Input Elements (`???`)

Form controls that collect user input. They report every change through the telemetric event handler and participate in form validation via inline rules (`required:` and `rule:`).

**Structure:**

1. Opening line: `???` followed by a space and a unique element id
2. Attribute lines — `typeOf:`, `label:`, validation rules, and type-specific attributes
3. Optional `---` separator — switches to **notes content mode**; any block content after `---` renders as helper text below the field
4. Closing line: exactly `???`

#### Single-Line Input Declarations (Author Shorthand)

For standard form controls, authors can declare fields concisely on a single line:

```markdown
<!-- Standard Single-Line Form Controls -->
??? text "Full Name" placeholder:"Jane Doe"
??? email "Work Email" placeholder:"you@company.com"
??? password "Create Password" secure
??? number "Quantity" min:1 max:99 step:1 default:1
??? phone "Mobile Phone" placeholder:"(555) 123-4567"
??? date "Date of Birth" format:"yyyy-MM-dd"
??? toggle "Enable Notifications" default:true
??? slider "Volume" min:0 max:100 step:5 default:50
??? textarea "Comments" lines:4 placeholder:"Enter feedback"
??? datepicker "Event Date" style:graphical
??? selections "Interests" group:interests style:checkbox
??? singleSelection "Shipping Method" group:shipping style:radio

<!-- Explicit Identifier via Leading Colon -->
??? userEmail: email "Work Email"

<!-- Explicit Identifier via Key-Value -->
??? id:custom_pass password "Security PIN" secure

<!-- Form Controls Inside Container Groups -->
::: card
### Contact Us
??? name: text "Name"
??? email: email "Email Address"
??? message: textarea "Message" lines:4
[Send Message](action:sendMessage){primary}
:::
```

**Supported Input Types on Single Lines:**
- `text` — Standard single-line text field.
- `email` — Email field with email-specific keyboard.
- `password` — Masked secure text entry.
- `number` — Numeric field with optional `min:`, `max:`, `step:`.
- `phone` — Telephone number input.
- `date` — Formatted date text field (`format:"yyyy-MM-dd"`).
- `toggle` — Switch/toggle control with `default:true|false`.
- `slider` — Range slider with `min:`, `max:`, `step:`, and optional `default:`.
- `textarea` — Multi-line text area with `lines:N` (default 3) and `placeholder:`.
- `datepicker` — Calendar datepicker with `style:graphical|compact|wheel`.
- `selections` — Multi-select checkboxes (`group:"..."`).
- `singleSelection` — Radio selection buttons (`group:"..."`). If `options:"..."` is given instead of a `group:`, renders as a segmented control bound to its own id — see **Segmented Picker** below.
- `segmented` — Single-choice segmented control / chip row / dropdown menu with `options:["A","B"]` and optional `default:`.
- `progress` — Standalone progress meter with `value:`, `total:`, and optional `unit:`.
- `searchablePicker` — Modal searchable picker with `options:<datasetKey>` naming a local array or a host-registered remote provider.

**Identifier Resolution Priority:**
1. Explicit `id:customId` key-value.
2. Leading token with trailing colon (e.g. `??? userEmail: email "Work Email"` &rarr; `userEmail`).
3. First positional token if not a known widget or type keyword.
4. Auto-generated snake_case from label string (e.g. `"Work Email"` &rarr; `work_email`).
5. Unique fallback hash.

**Modifiers & Flags:**
- `secure` — Masks text entry characters.
- `required` — Marks field as mandatory with default error message (`"<label or id> is required"`).
- `required:"<msg>"` — Sets a custom required validation error message.
- `rule:"<expr> -> '<msg>'"` — Attaches an inline validation rule. For multiple cascading rules, use the multi-line `???` format (see [Form Validation](#form-validation)).
- `disabled` — Statically disables user interaction.
- `disabled:<expr>` — Dynamically disables the field when `<expr>` evaluates to true.

#### Dynamic Conditional State (`disabled:<expr>`)

MarkdownUI provides an author-first syntax to dynamically control input interactive states based on runtime values. `MarkdownView` maintains internal state binding and evaluates dependent expressions automatically with smooth animations:

```markdown
<!-- Driving License Conditional Example -->
??? hasLicense "Do you have a driving license?" toggle
??? licenseNumber "Enter License Number" disabled:!hasLicense

<!-- Numeric / Predicate Conditional Example -->
??? age "Age" number
??? parentConsent "Parental Consent" disabled:age>=18

<!-- Multi-line input declaration -->
??? studentId
label: Student Identification
disabled: !isStudent
???
```

> **Note on Requirement & Validation:** Validation rules are authored directly inside the input element (`???`) via `required: "Error message"` (or bare `required`), and multiple cascading `rule: <expr> -> "Error message"` lines (e.g. `rule: length < 3 -> "Must be at least 3 characters"`).
>
> **Note on Layout & Sizing:** Input elements (`???`) carry no `full` property or layout specifications. Layout width, alignment, and distribution are governed exclusively by the parent container (`::: row`, `::: column`, `::: grid`, `::: auto`) or environment modifiers (`.markdownMaxInputWidth`).

#### Reusable Helper Notes via Panel References (`notes: >>>panelId`)

Helper instructions, validation checklists, and legal disclaimers can be authored once as a panel and referenced:

```markdown
??? password "Create Password" secure notes:>>>passwordRules

>>> passwordRules
Your password must contain:
- At least 8 characters
- One uppercase letter and one number
- No spaces
>>>
```

Without `---`, the element is self-contained (no notes block):

```
??? username
typeOf: text
type: string
label: Username
placeholder: Enter your username
???
```

With `---` and a notes block:

```
??? email
typeOf: text
type: email
label: Email Address
placeholder: you@example.com
---
We'll never share your email with anyone.
???
```

**Common attributes:**

| Attribute | Required | Description |
| --------- | -------- | ----------- |
| `typeOf:` | Yes* | Widget type — see table below. Case-insensitive. May be omitted when `type:` can infer it. |
| `label:` | No | Text label rendered above the field |
| `style:` | No | Visual style name. Default `default` (built-in standard chrome). Supports namespaced custom styles (`app:splitOtp`) |
| `disabled:` | No | `true` — prevents user interaction. Default `false` |
| `*(custom key)*` | No | Arbitrary dynamic key-value properties (e.g. `mask:`, `digits:`, `format:`) passed directly to host custom input styles |

*`typeOf:` may be omitted for text-like fields when `type:` is set — see **Type Inference** below.

### Input Style (`style:`) & Dynamic Attributes

Every input element supports an optional `style:` attribute:

- `default` (or omitted): Standard input chrome (label on top, input border, error message, notes).
- `[namespace:]name`: Namespaced custom style identifier (e.g. `app:splitOtp`, `custom:pinField`) for host-application customization. Falls back to default styling when unhandled.
- **Dynamic Attributes**: Any additional `key: value` lines defined in the header before `---` are provided directly to the host style resolver.

```markdown
??? verificationPin
style: app:splitOtp
digits: 6
mask: •
label: Verification Code
---
Enter the 6-digit verification code sent via SMS.
???
```

### Adaptive Input Sizing Guidelines

By default, all form input elements in MarkdownUI follow **adaptive sizing ergonomics**:
- In **vertical** and **auto** layouts, inputs default to an optimal form measure of **540pt** (matching standard modal form sheet width). On compact mobile screens, inputs naturally fill the screen width within margins, while on wide tablet and desktop screens they avoid stretching awkwardly across the entire window.
- In **horizontal / row** layouts (`::: row`), inputs adapt to available container width alongside siblings.
- **Decoupled Architecture**: Input elements (`???`) do not define container layout properties such as `full`. Sizing behavior is determined by the parent container (`::: column`, `::: row`, `::: grid`, `::: auto`) or consuming application configuration constraints (such as maximum input width modifiers).

#### Behavior Across Layout Contexts

| Layout Context | Sizing Behavior |
| -------------- | --------------- |
| **Vertical / Column** (`::: column` or root) | Clamped to 540pt max width (standard modal form width) |
| **Adaptive Auto** (`::: auto`) | Clamped to 540pt max width or adapts to row threshold |
| **Horizontal / Row** (`::: row`) | Sizes naturally within the horizontal layout |
| **Grid** (`::: grid`) | Sized to grid column cell |
| **Flow / Flex** (`::: flow`) | Wraps naturally with content width |
| **Carousel** (`::: carousel`) | Sized to carousel card frame |

#### Example: Search Field with Trailing Button

In a `::: row` layout, controls sit naturally side by side without explicit width flags:

```markdown
::: searchBar
style: row
---
??? query
typeOf: text
placeholder: Search documentation...
???

!!! searchBtn
style: primary
---
Search
!!!
:::
```

#### Example: Standard Adaptive Form

In a standard vertical form, inputs provide clean, adaptive sizing across mobile and wide screens automatically:

```markdown
??? fullName
typeOf: text
label: Full Name
placeholder: Jane Doe
???

??? notifications
typeOf: toggle
label: Enable Notifications
???

!!! submitBtn
style: primary
full: true
---
Save Changes
!!!
```

**`typeOf:` values** (case-insensitive):

| Value | Widget | Primary attributes |
| ----- | ------ | ------------------ |
| `text` | Single-line text field | `type:`, `style:`, `placeholder:`, `secure:`, `format:` |
| `textarea` | Multi-line text editor | `type:`, `style:`, `placeholder:`, `lines:` |
| `slider` | Range slider | `style:`, `min:`, `max:`, `step:`, `labels:`, `default:` |
| `toggle` | Boolean toggle switch | `style:`, `default:` |
| `datepicker` | Date and/or time picker | `datestyle:` (`date`/`time`/`datetime`), `style:`, `min:`, `max:`, `format:` |
| `segmented` | Native segmented picker control | `options:`, `default:`, `disabled:` |
| `progress` | Standalone progress meter | `value:`, `total:`, `unit:`, `style:` |
| `selections` | Checkbox | `group:`, `style:` |
| `singleSelection` | Radio button | `group:`, `style:` |
| `searchablePicker` | Modal searchable picker | `options:`, `placeholder:`, `disabled:` |

### Text Field (`typeOf: text`)

A single-line text input. The `type:` attribute controls the value kind, virtual keyboard layout, and whether live input formatting is applied.

```
??? fullName
typeOf: text
type: string
label: Full Name
placeholder: Jane Doe
???

??? workEmail
typeOf: text
type: email
label: Work Email
placeholder: you@company.com
???

??? newPassword
typeOf: text
type: string
label: Password
secure: true
placeholder: At least 8 characters
---
Must contain at least one uppercase letter and one number.
???

??? mobile
typeOf: text
type: phone
label: Mobile Number
format: (###) ###-####
placeholder: (415) 555-1234
???

??? birthday
typeOf: text
type: date
label: Date of Birth
format: ##/##/####
placeholder: MM/DD/YYYY
???
```

**Text field attributes:**

| Attribute | Applies to | Description | Default |
| --------- | ---------- | ----------- | ------- |
| `type:` | All | Value type — controls keyboard and input behaviour | `string` |
| `placeholder:` | All | Placeholder text shown when the field is empty | *(none)* |
| `secure:` | `string`, `email`, `number`, `decimal` | `true` — renders as a secure password input field (masking characters). Not applicable to `phone` or `date` types. | `false` |
| `format:` | `phone`, `date` | Digit mask applied live as the user types. `#` is a digit placeholder; other characters are auto-inserted. See sections below. | *(none)* |

**`type:` values:**

| Value | Virtual keyboard | `secure:` | `format:` | Stored value |
| ----- | ---------------- | --------- | --------- | ------------ |
| `string` | Default | ✓ | — | Typed string |
| `email` | Email address | ✓ | — | Typed string |
| `phone` | Phone pad | — | ✓ | Raw digits only |
| `number` | Number pad | ✓ | — | Typed string |
| `decimal` | Decimal pad | ✓ | — | Typed string |
| `date` | Number pad | — | ✓ | Raw digits only |

#### Phone number formatting (`type: phone`)

Add `format:` to apply a live digit mask as the user types. `#` marks where each digit goes; all other characters (spaces, dashes, parentheses, `+`) are auto-inserted from the mask. Only digits, `+`, and `-` are accepted from the keyboard — any other character typed is silently ignored.

The **submitted value** stores the **raw digits only** — `"4155551212"`, not `"(415) 555-1212"`. This keeps the submitted payload clean regardless of the display format.

```
??? mobile
typeOf: text
type: phone
label: Mobile Number
format: (###) ###-####
placeholder: (415) 555-1234
???

??? international
typeOf: text
type: phone
label: International Number
format: +## (###) ###-####
placeholder: +44 (20) 1234-5678
---
Include your country code.
???
```

**Format mask examples:**

| `format:` value | Displayed while typing | Stored value |
| --------------- | ---------------------- | ------------ |
| `(###) ###-####` | `(415) 555-1212` | `4155551212` |
| `+1 (###) ###-####` | `+1 (415) 555-1212` | `4155551212` |
| `+## ## #### ####` | `+44 20 1234 5678` | `442012345678` |
| `###-###-####` | `415-555-1212` | `4155551212` |

> Without `format:`, phone fields still filter input to digits/+/ - but apply no decoration.

#### Date text field (`type: date`)

A text field for manually typing a date. `format:` defines the digit mask using the same `#` placeholder system as phone. Only digit input is accepted from the keyboard; separator characters (slashes, dashes, dots) are auto-inserted from the mask.

The **submitted value** stores the **raw digits only** — `"12252024"` for December 25, 2024.

```
??? birthday
typeOf: text
type: date
label: Date of Birth
format: ##/##/####
placeholder: MM/DD/YYYY
???

??? cardExpiry
typeOf: text
type: date
label: Card Expiry
format: ##/##
placeholder: MM/YY
???

??? isoDate
typeOf: text
type: date
label: Effective Date
format: ####-##-##
placeholder: YYYY-MM-DD
???
```

**Format mask examples:**

| `format:` value | Displayed while typing | Stored value |
| --------------- | ---------------------- | ------------ |
| `##/##/####` | `12/25/2024` | `12252024` |
| `####-##-##` | `2024-12-25` | `20241225` |
| `##/##` | `12/25` | `1225` |
| `##.##.####` | `25.12.2024` | `25122024` |

> Use `typeOf: datepicker` when you want the native system calendar/time picker instead of a typed text field.

### Textarea (`typeOf: textarea`)

A multi-line text editor. The `lines:` attribute sets the minimum visible row count. The `secure:` and `format:` attributes do not apply — they are exclusive to the single-line text field.

```
??? bio
typeOf: textarea
label: Short Bio
placeholder: Tell us about yourself…
lines: 4
---
Maximum 250 characters.
???

??? feedback
typeOf: textarea
type: string
label: Your Feedback
lines: 6
???
```

**Textarea attributes:**

| Attribute | Description | Default |
| --------- | ----------- | ------- |
| `type:` | Value type for storage — `string`, `email`, `number`, or `decimal` | `string` |
| `placeholder:` | Placeholder text shown when the editor is empty | *(none)* |
| `lines:` | Minimum number of visible lines | `3` |

> `phone` and `date` are not valid `type:` values for textarea — use a text field for formatted single-line inputs.

### Slider (`typeOf: slider`)

A range slider between `min:` and `max:`, stepped by `step:`. Optional tick-mark labels appear below the track.

```
??? rating
typeOf: slider
label: Satisfaction Rating
min: 1
max: 10
step: 1
labels: 1:Poor | 5:Average | 10:Excellent
???

??? budget
typeOf: slider
label: Monthly Budget
min: 0
max: 5000
step: 50
type: decimal
???
```

**Slider attributes:**

| Attribute | Description | Default |
| --------- | ----------- | ------- |
| `min:` | Minimum value | `0` |
| `max:` | Maximum value | `100` |
| `step:` | Step increment | `1.0` (`0.1` when `type: decimal`) |
| `labels:` | Pipe-separated tick labels — see format below | *(none)* |
| `type:` | `decimal` enables a `0.1` default step; other values have no effect on the slider | *(none)* |
| `default:` | Initial value. Clamped to `min...max` if outside that range | `min` |

**`labels:` format:**

Labels are pipe-separated (`|`). Each token is either a bare string (evenly distributed) or `position:text` (positioned at that value):

```
labels: Low | Medium | High              ← evenly distributed
labels: 0:Min | 50:Mid | 100:Max         ← positioned at specific values
labels: 0:Cold | 37:Normal | 42:High     ← custom positions along the track
```

### Toggle (`typeOf: toggle`)

A boolean on/off switch. The field value is stored as a `Bool` (`true`/`false`).

```
??? notifications
typeOf: toggle
label: Enable Push Notifications
???

??? darkMode
typeOf: toggle
label: Dark Mode
---
Applies to this session only.
???
```

**Toggle attributes:**

| Attribute | Description | Default |
| --------- | ----------- | ------- |
| `default:` | Initial value — `true` or `false` | `false` |

> **Adaptive Sizing Note:** In vertical flows, toggles default to 540pt clamped width so the switch sits comfortably next to its label rather than stretched across wide screens.

### Date Picker (`typeOf: datepicker`)

A system date and/or time picker. The `style:` attribute selects what the picker shows. Use `min:` and `max:` to constrain the selectable range.

```
??? birthDate
typeOf: datepicker
label: Date of Birth
style: date
max: today
???

??? appointmentTime
typeOf: datepicker
label: Appointment Time
style: datetime
min: today
???

??? reminderTime
typeOf: datepicker
label: Reminder Time
style: time
???
```

**Date picker attributes:**

| Attribute | Description | Default |
| --------- | ----------- | ------- |
| `style:` | Picker mode — `date`, `time`, or `datetime` | `date` |
| `min:` | Earliest selectable date — ISO 8601 string (`2024-01-01`) or `today` | *(none)* |
| `max:` | Latest selectable date — ISO 8601 string or `today` | *(none)* |
| `format:` | Unicode date format pattern string controlling what is stored in the document variable. When omitted, the native date value is stored. | *(none)* |

**`style:` values:**

| Value | Picker shows |
| ----- | ------------ |
| `date` | Calendar date only — **default** |
| `time` | Time of day only |
| `datetime` | Calendar date + time of day |

#### Output format (`format:`)

By default a date picker stores a native date/timestamp value in document state. Adding `format:` converts the selected date to a string using a standard Unicode date pattern — useful when the backend expects a specific string representation.

```
??? appointmentDate
typeOf: datepicker
label: Appointment Date
style: date
format: yyyy-MM-dd
min: today
???

??? checkIn
typeOf: datepicker
label: Check-In
style: datetime
format: dd/MM/yyyy HH:mm
min: today
???
```

**Common `format:` patterns:**

| Pattern | Example output |
| ------- | -------------- |
| `yyyy-MM-dd` | `2024-12-25` — ISO 8601 date |
| `dd/MM/yyyy` | `25/12/2024` — European |
| `MM/dd/yyyy` | `12/25/2024` — US |
| `yyyy-MM-dd HH:mm` | `2024-12-25 14:30` — date + 24-hour time |
| `dd/MM/yyyy HH:mm` | `25/12/2024 14:30` |
| `HH:mm` | `14:30` — time only (pair with `style: time`) |

> The pattern uses standard Unicode date format specifiers (`yyyy` = 4-digit year, `MM` = month, `dd` = day, `HH` = 24-hour, `mm` = minutes). See [Unicode Date Format Patterns](https://www.unicode.org/reports/tr35/tr35-dates.html#Date_Format_Patterns) for the full reference.

> When `format:` is set, the picker initially shows today's date formatted as a string. When no `format:` is set, the raw date/timestamp is used directly.

### Checkbox (`typeOf: selections`)

A checkbox that can be independently checked or unchecked. Multiple checkboxes sharing the same `group:` track their state together as an array.

```
??? acceptTerms
typeOf: selections
group: consent
---
I agree to the Terms of Service
???

??? receiveMarketing
typeOf: selections
group: consent
---
I'd like to receive product updates
???
```

**Checkbox attributes:**

| Attribute | Required | Description |
| --------- | -------- | ----------- |
| `group:` | Yes | Identifier shared by related checkboxes — state stored as `[String]` keyed on the group name |
| `style:` | No | Visual style — `default` or `card` |

The `---` content block is the **visible label** for the checkbox — it accepts any block elements (paragraphs, groups, images):

```
??? selectPro
typeOf: selections
style: card
group: features
---
::: proCard
style: plain
---
### Priority Support
24/7 access to our support team.
:::
???
```

### Radio Button (`typeOf: singleSelection`)

A radio button that selects exactly one option within its `group:`. Choosing a new option implicitly deselects the previous one. `type: select` and `type: radio` are recognized aliases for `typeOf: singleSelection`.

```
??? planFree
typeOf: singleSelection
group: plan
---
Free Plan
???

??? planPro
typeOf: singleSelection
group: plan
---
Pro — $12/month
???
```

**Radio button attributes:**

| Attribute | Required | Description |
| --------- | -------- | ----------- |
| `group:` | Yes* | Identifier shared by all options — state stored as a `String` keyed on the group name |
| `style:` | No | Visual style — `default` or `card` |

Like checkboxes, the `---` content block is the label and can contain any block elements.

> **`group:` vs. `options:`:** if you give this input an `options:` list instead of a `group:` (the same attribute the Segmented Picker below uses), it stops being a grouped radio button and renders as a single **Segmented Picker** control bound to its own `id` instead — one block, no `group:` needed. `group:` always takes priority when both are present. This is the one-block shorthand for "pick one of these choices"; use the grouped form above when you want each option to be its own independently-styled block.

### Segmented Picker (`typeOf: segmented`)

A horizontal segmented control allowing the user to select exactly one option from a discrete set of choices. Bound directly to a Markdown variable matching the input's `id`.

**Single-line shorthand:**
```markdown
??? billingCycle: segmented "Billing Cycle" options:["Monthly", "Annually"] default:"Monthly"
```

**Multi-line container format:**
```markdown
??? billingCycle
typeOf: segmented
label: Billing Cycle
options: Monthly, Annually, Lifetime
default: Monthly
disabled: !isEligible
---
Save 20% on annual billing.
???
```

**Segmented Picker attributes:**

| Attribute | Required | Description |
| --------- | -------- | ----------- |
| `options:` | Yes | Array of option labels (`["A", "B"]`) or comma-separated list (`A, B, C`) |
| `default:` | No | Initial selected option (defaults to the first option if omitted) |
| `label:` | No | Subheadline label above the control |
| `style:` | No | Visual presentation mode: `segmented` (default), `chip` (flowing selectable pills), `menu` / `dropdown` |
| `disabled:` | No | Static boolean or dynamic rule expression (`!isEligible`) |

**Presentation Styles:**
- **`style: segmented` (Default)**: Renders native segmented picker.
- **`style: chip`**: Renders wrapping selectable pills/chips using flow layout with active highlight and checkmark.
- **`style: menu`**: Renders a compact native dropdown menu picker.
- **Consuming App Overrides**: Consuming applications can customize the rendering of all segmented/option pickers via `.markdownSegmentedCustomStyle { config in ... }`.

### Standalone Progress Bar (`typeOf: progress`)

A standalone progress meter displaying a fractional progress track and readout (percentage or unit). Can bind to static numbers, state variables, or dynamic interpolated arithmetic expressions.

**Single-line shorthand:**
```markdown
??? downloadProgress: progress "Downloading Update" value:{{downloadPct}} total:100
```

**Multi-line container format:**
```markdown
??? storageMeter
typeOf: progress
label: Cloud Storage Used
value: 72
total: 100
unit: "%"
style: warning
---
72 GB of 100 GB used
???
```

**Progress Bar attributes:**

| Attribute | Required | Description |
| --------- | -------- | ----------- |
| `value:` | Yes | Numeric literal (e.g. `72`), state variable name, or interpolated expression (`{{pct}}`) |
| `total:` | No | Maximum total value (defaults to `100`) |
| `unit:` | No | Unit suffix displayed in header readout (e.g. `%`, `GB`, `MB`) |
| `style:` | No | Track tint color — `positive`/`success`/`green`, `negative`/`danger`/`error`/`red`, `warning`/`orange`, `info`/`blue`. Any other value (including `default`/omitted) falls back to the app's accent color. |

### Searchable Picker (`typeOf: searchablePicker`)

A high-performance modal searchable picker supporting unified data sources. The author declares a target dataset key via `options: <datasetKey>` without needing to know whether options are stored locally in-memory or queried remotely over a network API.

**Single-line shorthand:**
```markdown
??? reason: searchablePicker "Reason for Visit" options:appointmentReasons placeholder:"Search symptom or specialty..." required
```

**Multi-line container format:**
```markdown
??? appointmentReason
typeOf: searchablePicker
label: Reason for Visit
options: appointmentReasons
placeholder: Search symptom or specialty (e.g. knee, allergy)...
required: "Please select an appointment reason."
disabled: !hasClinicSelected
---
Select the primary clinical reason for today's visit.
???
```

**Searchable Picker attributes:**

| Attribute | Required | Description |
| --------- | -------- | ----------- |
| `options:` | Yes | Identifier key referencing the target dataset (`options:appointmentReasons`) |
| `placeholder:` | No | Placeholder text displayed in empty field and search bar (default: `"Search..."`) |
| `label:` | No | Subheadline label above the field box |
| `required:` | No | Static boolean or custom validation error message (`required: "Selection required"`) |
| `rule:` | No | Custom validation rule expressions |
| `disabled:` | No | Static boolean or dynamic condition expression (`disabled: !hasClinicSelected`) |

> **`options:` means something different here than it does for Segmented Picker.** For `segmented`, `options:` is a literal list of choices (`options:["A","B"]`). For `searchablePicker`, `options:` is a **bare key name** pointing at a dataset defined elsewhere (`@appointmentReasons([...])` or a host-registered provider) — write `options:appointmentReasons`, not `options:[appointmentReasons]`. Wrapping it in brackets or quotes is a natural mistake to carry over from the Segmented Picker syntax, and it produces a key nothing will ever match, so the picker silently shows no results.

**Unified Data Source Resolution:**
1. **In-Memory / Document State:** If `<datasetKey>` is defined in document state (`@dataset` or injected `values:`), the picker filters items locally in memory using instant case-insensitive substring search. Supports arrays of strings (`["Cardiology", "Neurology"]`) or objects (`[{"id": "cardio", "label": "Cardiology"}]`).
2. **Host-Delegated / Remote Search:** If `<datasetKey>` isn't found in document state, the picker delegates lookup to a data provider registered by the consuming application for that matching key. This allows the consuming application to perform remote server searches or database queries as the user types, returning option arrays `[{"id": "...", "label": "..."}]`. Consuming applications can also configure search debounce durations and minimum query character thresholds.

**Reactive State Binding:**
When an option `{ id: "cardio", label: "Cardiology" }` is selected:
- `state[key]` is updated with the identifier `"cardio"`.
- `state["\(key)_label"]` is updated with `"Cardiology"` for immediate inline text interpolation (`{{reason_label}}`).
- Any active input validation error for `key` is automatically cleared.

### Type Inference

When `typeOf:` is omitted, the widget is inferred from the `type:` attribute:

| `type:` value | Inferred widget |
| ------------- | --------------- |
| `string` `email` `phone` `number` `decimal` | `text` |
| `multiline` | `textarea` |
| `date` | `datepicker` |
| `boolean` `bool` `toggle` `switch` | `toggle` |
| `slider` `range` | `slider` |
| `segmented` | `segmented` |
| `progress` `meter` `progressbar` | `progress` |
| `selections` `multiselect` | `selections` |
| `singleselection` `select` `radio` | `singleSelection` |

```
??? workEmail
type: email
label: Work Email
placeholder: you@company.com
???
```

is equivalent to:

```
??? workEmail
typeOf: text
type: email
label: Work Email
placeholder: you@company.com
???
```

### Notes Content Block

Any input type can include a notes block by adding `---` followed by block content before the closing `???`. The notes render below the field in a secondary caption style.

```
??? password
typeOf: text
type: string
secure: true
label: Password
---
- At least 8 characters
- One uppercase letter and one number
???

??? appointmentDate
typeOf: datepicker
style: datetime
label: Appointment
min: today
---
Appointments are available Monday–Friday, 9 am–5 pm.
???
```

For `selections` and `singleSelection`, the `---` block is the **option label** (rendered as the tap target), not notes. These two types always require `---` with content.

### Data Variables (`@key(value)`)

Declare variables, default selection states, dates, and structured JSON data directly in the markdown string using `@key(value)` syntax. The parser consumes these lines silently — they are never rendered as visible text.

Variables are stored in a unified document state dictionary supporting strings, numbers, booleans, dates, structured objects, and arrays.

#### 1. Supported Data Types & Syntax

| Data Type | Example Syntax | Stored Representation | Notes |
| :--- | :--- | :--- | :--- |
| **String** | `@plan(planPro)`<br>`@code("06211979")` | `.string("planPro")`<br>`.string("06211979")` | Fallback for non-numeric/non-boolean text, or explicitly quoted strings preserving leading zeros. |
| **Number** | `@rating(5)`<br>`@price(199.99)` | `.number(5.0)`<br>`.number(199.99)` | Evaluated numerically as a 64-bit float. Raw unquoted digits like `06211979` are evaluated as numbers (`6211979`). |
| **Boolean** | `@newsletter(true)`<br>`@enabled(false)` | `.bool(true)`<br>`.bool(false)` | Case-insensitive `true` or `false`. |
| **Date (ISO 8601)** | `@dob(1979-06-21)`<br>`@meeting(2026-09-18T09:30:00-05:00)` | `.date(Date)` | Native normalized date/timestamp. Supports date-only, UTC (`Z`), timezone offsets (`±HH:mm`), and milliseconds. |
| **Object** | `@user({ "name": "Alice", "role": "Admin" })` | `.object([String: MarkdownVariable])` | Structured dictionary. Nested keys are also flattened to dot paths (`user.name`). |
| **Array** | `@tags(["audio", "bluetooth"])`<br>`@products([ { ... }, { ... } ])` | `.array([MarkdownVariable])` | Generic array of strings, numbers, booleans, or structured objects. |

#### 2. Passing Dates with Time & Timezone

Dates in MarkdownUI use the standard **ISO 8601** specification. Time and timezone offsets are parsed into a normalized date representation (representing the exact UTC instant):

```markdown
<!-- UTC (Zulu) Time -->
@flightDeparture(2026-09-18T14:30:00Z)

<!-- Eastern Daylight Time (EDT, UTC-5) -->
@meetingTime(2026-09-18T09:30:00-05:00)

<!-- Pacific Time (PDT, UTC-7) -->
@standupTime(2026-09-18T06:30:00-07:00)

<!-- Indian Standard Time (IST, UTC+5:30) -->
@clientCall(2026-09-18T18:45:00+05:30)

<!-- Fractional seconds / Milliseconds -->
@preciseTimestamp(2026-09-18T14:30:00.500Z)

<!-- Date Only (YYYY-MM-DD) -->
@birthDate(1979-06-21)
```

> [!TIP]
> **Why `@currentDate(06211979)` is not parsed as a Date:**
> Without hyphens or quotes, `06211979` matches numeric parsing first, resulting in `.number(6211979)`. Always use ISO 8601 (`1979-06-21`) for a `.date`, or quotes (`"06211979"`) to preserve leading zeros as a `.string`.

#### 3. Structured Objects (`@object({ ... })`)

Single-line or multi-line JSON objects are declared with `@key({ ... })`:

```markdown
@headphones({
  "title": "Studio Pro Wireless Headphones",
  "price": 199.00,
  "qty": 1,
  "inStock": true,
  "specs": {
    "color": "Space Black",
    "weightGrams": 250
  }
})
```

- **Root Object Storage**: Stored directly in `values["headphones"]` as `.object(...)`.
- **Dot-Notation Flattening**: Nested object properties are also registered as reactive dot paths:
  - `{{headphones.title}}` → `"Studio Pro Wireless Headphones"`
  - `{{headphones.price * headphones.qty | currency}}` → `"$199.00"`
  - `{{headphones.specs.color}}` → `"Space Black"`
- **Runtime Actions**: Can be mutated dynamically:
  - `[+](action:set:headphones.qty=headphones.qty + 1)`
  - `[Remove](action:set:headphones.qty=0)`

#### 4. JSON Arrays of Objects (`@dataset([ ... ])`)

Multi-line JSON arrays define structured datasets consumed by Loop Fences (`~~~`):

```markdown
@products([
  {
    "id": "headphones",
    "title": "Studio Pro Wireless Headphones",
    "price": 199.00,
    "qty": 1
  },
  {
    "id": "cable",
    "title": "Braided USB-C Fast Cable (2m)",
    "price": 29.00,
    "qty": 1
  }
])
```

- **Loop Expansion**: Consumed by `~~~ products as item`.
- **Subscript Access**: Array elements can be referenced by index in expressions and actions.

### Loop Fences (`~~~ dataKey as alias`)

Expands a template block once per record in a named array defined via `@dataKey([ ... ])`. On each iteration, the record's fields are substituted into `{{alias.field}}` or `{{field}}` tokens, and the expanded markdown is fed through the full parser chain — groups, conditionals, actions, and all other syntax work inside a loop body.

**Structure:**

1. Opening line: `~~~ dataKey as alias` (recommended) or `~~~ dataKey` (root-scope)
2. Template lines — any valid markdown content
3. Closing line: exactly `~~~`

```

~~~ albums as album
::: album-{{$loop.index}}
style: card
bg-image: https://picsum.photos/seed/{{album.lock}}/400/400
---
### {{album.title}}
{{album.desc}}
:::
~~~

```

**Built-in `$loop` metadata tokens:**

| Token | Value |
| ----- | ----- |
| `{{$loop.index}}` | 0-based position of the current record (`0`, `1`, `2`, ...) |
| `{{$loop.index1}}` | 1-based position of the current record (`1`, `2`, `3`, ...) |
| `{{$loop.count}}` | Total number of records in the dataset |
| `{{$loop.isFirst}}` | `true` for the first record, `false` otherwise |
| `{{$loop.isLast}}` | `true` for the last record, `false` otherwise |
| `{{$loop.isEven}}` | `true` for even 0-based indices (`0`, `2`, `4`, ...) |
| `{{$loop.isOdd}}` | `true` for odd 0-based indices (`1`, `3`, `5`, ...) |

> `{{_index}}`/`{{_count}}` are **not** implemented — only the `$loop.*` namespace above is recognized. If you see either in older content, replace with `{{$loop.index}}`/`{{$loop.count}}`; as written they render as literal text (the key name itself, per the interpolation resolution rules), not a number.

**Field access:**

| Syntax | Resolves to |
| ------ | ----------- |
| `{{album.field}}` | Aliased record field (when opened with `~~~ albums as album`) |
| `{{field}}` | Record field without alias; falls through to outer `@key(value)` variable if not present in record |
| `{{@key}}` | Outer `@key(value)` variable only — bypasses record fields |
| `{{album.field||list}}` | Formats array fields as a human-readable comma-separated list (`"val1, val2"`) |

**Runtime conditionals inside loops (Filtering with arrays):**

Any `|||` conditional whose expression references at least one field outside the `$loop.*` set is passed through as a **runtime conditional** — the expression is first token-substituted with record fields, then evaluated at render time against dynamic runtime state.

When an array field like `lovedBy: ["filterJohn", "filterJane"]` is referenced in a conditional:

```

~~~ albums as album
||| albumFilter={{album.lovedBy}}
::: album-{{$loop.index}}
style: card
...
:::
|||
~~~
```

On expansion `{{album.lovedBy}}` is replaced by the record's array value formatted with bracket notation (e.g. `[filterJohn,filterJane]`), producing a standard `||| albumFilter=[filterJohn,filterJane]` conditional that is evaluated reactively against selection state (`inSet`).

**Loop-scoped conditionals (`||| $loop...`):**

Any `|||` conditional whose fields are *entirely* within the `$loop.*` set (`$loop.index`, `$loop.index1`, `$loop.count`, `$loop.isFirst`, `$loop.isLast`, `$loop.isEven`, `$loop.isOdd`) is evaluated at **expansion time** against item state, not at render time — mixing in any other field (e.g. `$loop.isEven && album.featured`) makes the whole expression a runtime conditional instead. Use this for index-based layout variations (such as alternating card styles):

```

~~~ albums as album
||| $loop.isEven
::: album-{{$loop.index}}
style: card
...
:::
|||
||| $loop.isOdd
::: album-{{$loop.index}}
style: neutralCard
...
:::
|||
~~~
```

**Notes:**

- `@dataKey([ ... ])` must appear before `~~~ dataKey` in document order.
- Loops cannot be nested — a `~~~` inside a loop template is treated as raw template text.
- The `closeImplicitBlocks()` call after each record expansion keeps open paragraphs, lists, and tables from leaking across record boundaries.

**Complete example — dynamic filter menu and album grid:**

```
@members([
  {"id": "filterJohn", "name": "John"},
  {"id": "filterJane", "name": "Jane"},
  {"id": "filterAlex", "name": "Alex"},
  {"id": "filterSam", "name": "Sam"}
])

@albums([
  {
    "title": "Abbey Road",
    "desc": "Classic rock landmark.",
    "lovedBy": ["filterJohn", "filterJane"],
    "lock": 1
  },
  {
    "title": "Kind of Blue",
    "desc": "Timeless jazz instrumental.",
    "lovedBy": ["filterSam"],
    "lock": 2
  }
])

::: filterMenu
style: flow
---
!!! allAction
trigger: set:albumFilter=filterJohn,filterJane,filterAlex,filterSam
style: secondary
---
**All**
!!!

~~~ members as member
??? {{member.id}}
typeOf: selections
group: albumFilter
style: card
---
**{{member.name}}**
???
~~~
:::

||| albumFilter
::: albumGrid
style: grid
---
~~~ albums as album
||| albumFilter={{album.lovedBy}}
::: album-{{$loop.index}}
style: card
bg-image: https://picsum.photos/seed/{{album.lock}}/400/400
---
### {{album.title}}
{{album.desc}}
:::
|||
~~~
:::
else:
::: empty
style: neutralCard
---
### No Albums Selected
Choose a family member above.
:::
|||

@albumFilter([filterJohn, filterJane, filterSam])
```

### Host Data Binding & Reactive State

MarkdownUI provides unified, two-way state synchronization between document elements and the host application:

- **Two-Way Binding**: Form controls (`???`), interactive charts (`selection: @var`), and action triggers (`action:set:...`, `action:toggle:...`) read from and write to the shared document state in real-time.
- **Dynamic Data Merging**: Host-supplied values override default `@key(val)` declarations. If a key is not supplied by the host, document defaults populate the binding automatically.
- **Dot-Notation Flattening**: Nested objects defined in `@key({ ... })` or injected from the host are automatically flattened into dot paths (`user.name`, `receipt.total`) for direct use in `{{interpolation}}` and conditional expressions.
- **Loop Dataset Feeding**: Arrays of objects (`@items([ ... ])`) provide data sources for Loop Fences (`~~~ items as item ~~~`).

### Form Validation

Validation rules are declared directly inside input elements (`???`). Each input can specify `required: "..."` and multiple cascading `rule: <expr> -> "..."` definitions. The **submit action** (`!!!` or action link) triggers validation across all inputs or a scoped subset before invoking the action handler.

#### Input-Level Validation Rules

Validation rules belong directly to the input field they validate:

```markdown
??? jobTitle
typeOf: text
label: Job Title
placeholder: e.g. Senior Product Designer
required: Job title is required.
rule: length < 3 -> "Must be at least 3 characters."
rule: length > 50 -> "Must not exceed 50 characters."
rule: jobTitle~!=^[a-zA-Z ]+$ -> "Letters and spaces only."
???
```

- **`required: "Error message"`**: Shorthand constraint that fails when the field is empty or nil.
- **Bare `required`**: Automatically generates a default message: `"<label or id> is required"`.
- **`rule: <expr> -> "Error message"`**: Evaluates the condition when the form is submitted. If the expression evaluates to `true`, the rule fails and displays the error message below the input.
- **Sequential Evaluation ("First Failing Rule Wins")**: Multiple rules on the same input are evaluated in declaration order. As soon as a rule fails, its error is shown and subsequent rules for that input are skipped.

#### Validation Expression Language

The expression language provides an ergonomic, author-first syntax for validating input fields. Inside an input block, expressions implicitly bind to the current input field:

| Syntax | Meaning | Description |
|---|---|---|
| `empty` | Fails if empty / nil | Resolves to current field in context: `rule: empty -> "Required"` |
| `!empty` | Fails if non-empty | Useful for honeypot or mutual-exclusivity checks |
| `empty(field)` | Fails if target field is empty | Explicit target field check |
| `length < n` / `length > n` | Character length / item count | Universal: checks string character count or array selection count (`<`, `<=`, `>`, `>=`, `==`, `!=`) |
| `length <= length(otherField)` | Cross-field length comparison | Fails if current field length is less than or equal to other field length |
| `matches("pattern")` | Regex pattern match | Fails if string does not match regex pattern |
| `matches(field, "pattern")` | Regex match on explicit field | Fails if target field does not match pattern |
| `field~!=pattern` | Regex mismatch, empty-safe | Fails if non-empty string does not match pattern — empty fields pass, deferring to a separate `required:` rule. **Not the same as `!matches(...)`**: negating `matches(...)` with a bare `!` has no empty-field exemption and will fail on an untouched empty field (every text input starts as an empty string, not absent) — use `field~!=pattern` whenever you want the "let `required` own the empty case" behavior. |
| `field != otherField` | Cross-field inequality | Fails if field does not match other field (e.g. `confirmPassword != password`) |
| `field == otherField` | Cross-field equality | Fails if field equals other field |
| `field=[a,b,c]` | Value in set | Fails if field value is one of the listed values |
| `field!=[a,b,c]` | Value not in set | Fails if field value is not in set |
| `field < n` / `field > n` | Numeric value comparison | Evaluates numeric value of field against number or data variable |

Compound expressions can combine predicates using `&&` (AND), `||` (OR), and `!` (NOT).

#### Cross-Field Validation Recipe

##### 1. Password Confirmation

Compare `confirmPassword` directly against `password`:

```markdown
??? password
type: password
label: Password
secure: true
placeholder: At least 8 characters
required: Password is required.
rule: length < 8 -> "Password must be at least 8 characters."
???

??? confirmPassword
type: password
label: Confirm Password
secure: true
placeholder: Re-enter your password
required: Please confirm your password.
rule: confirmPassword != password -> "Passwords do not match."
???
```

##### 2. Cross-Field Relative Length (e.g. Bio longer than Job Title)

```markdown
??? jobTitle
label: Job Title
required: Job title is required.
???

??? bio
label: Professional Bio
lines: 4
required: Bio is required.
rule: length <= length(jobTitle) -> "Bio must be longer than your job title."
???
```

#### Form Submit Scoping

Submit triggers execute validation before the submit handler is called:

1. **Full Form Submit (`submit` or `submit:formId`)**:
   Validates all inputs present in the document.
   ```markdown
   !!! submitBtn
   trigger: submit: applicationForm
   style: primary
   full: true
   ---
   Submit Application
   !!!
   ```

2. **Scoped Field Submit (`submit:formId(field1, field2)` or `variables: field1, field2`)**:
   Validates only the specified input fields. Any other input fields in the document are skipped, allowing multi-step wizards or partial form submissions:
   ```markdown
   !!! nextStepBtn
   trigger: submit: wizardStep1(fullName, email)
   style: primary
   ---
   Continue to Step 2 →
   !!!
   ```

#### Error Display Behavior

- When a submit trigger fires, validation runs across the target inputs.
- If any input fails validation, a red error border / icon appears on the input control, and the first failing rule's error message is displayed beneath the field.
- The submit handler is **not** called if any errors are present.
- When the user interacts with or modifies a field, errors clear automatically.
