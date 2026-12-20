# MD2UI &mdash; A-MarkdownUI (`a-mdui`) Master Workspace

Cross-platform specification, compiler tooling, and client component libraries for **A-MarkdownUI** (short form: **a-mdui**), the extended specification for Markdown to support interactive and rich UI elements.

[![Release](https://img.shields.io/badge/release-v0.1.0--beta.1-f59e0b?style=for-the-badge)](CHANGELOG.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-3b82f6?style=for-the-badge)](LICENSE)
[![Live A-MarkdownUI Interactive Poster](https://img.shields.io/badge/A--MarkdownUI-Live_Interactive_Runner-6366f1?style=for-the-badge&logo=markdown)](https://anandsankarank.github.io/MD2UI/poster_amdui.html)
[![Live AI Agent Studio](https://img.shields.io/badge/AI_Agent_Studio-Live_LLM_Chat-10b981?style=for-the-badge&logo=sparkles)](https://anandsankarank.github.io/MD2UI/chat_amdui.html)

> **Public Beta (`0.1.0-beta.1`)**: APIs and spec details are stabilizing toward `1.0.0`. Please report issues or security concerns via GitHub Issues / [SECURITY.md](SECURITY.md).

---

## 🎬 A-MDUI in Action: The Extended Markdown Specification

<div align="center">
  <a href="https://github.com/anandsankarank/MD2UI/raw/main/amdui_story_video.mp4">
    <img src="amdui_video_poster.png" alt="A-MDUI Story Video - Watch Full HD Presentation" width="100%">
  </a>
  <p><em>▶ <strong>Click image above to watch the Full HD video</strong>: A-MDUI transforms static Markdown into living, interactive native user interfaces with real-time reactive state, dynamic type reflow, and cross-platform parity across Web, iOS, and Android.</em></p>
</div>

---

## 📦 Public Beta (`0.1.0-beta.1`) Packages & Submodules

| Platform | Package / Artifact | Version | Submodule Path | Repository |
| :--- | :--- | :--- | :--- | :--- |
| **Web / TypeScript** | `@a-mdui/core`, `@a-mdui/web`, `@a-mdui/react` | `0.1.0-beta.1` | [`packages/web`](packages/web) | [`md2ui-web`](https://github.com/anandsankarank/md2ui-web) |
| **Apple / Swift** | `AMarkdownUI` (SwiftPM, iOS 16+ / macOS 13+) | `0.1.0-beta.1` | [`packages/swift`](packages/swift) | [`md2ui-swift`](https://github.com/anandsankarank/md2ui-swift) |
| **Android / Kotlin** | `com.amdui:amarkdownui` (Jetpack Compose, SDK 24+) | `0.1.0-beta.1` | [`packages/android`](packages/android) | [`md2ui-android`](https://github.com/anandsankarank/md2ui-android) |
| **MCP Server** | `@a-mdui/mcp-server` | `0.1.0-beta.1` | [`packages/mcp`](packages/mcp) | [`md2ui-mcp`](https://github.com/anandsankarank/md2ui-mcp) |
| **Antigravity Plugin** | `@a-mdui/antigravity-plugin` | `0.1.0-beta.1` | [`packages/antigravity-plugin`](packages/antigravity-plugin) | [`antigravity-plugin`](https://github.com/anandsankarank/antigravity-plugin) |
| **Tools / Editor** | `md2ui-editor` | `1.2.0` | [`tools/editor`](tools/editor) | [`md2ui-editor`](https://github.com/anandsankarank/md2ui-editor) |

### Quick Install (Beta)

- **Web / React**: `npm install @a-mdui/web@beta` (or `npm install @a-mdui/react@beta @a-mdui/web@beta`)
- **Swift (SwiftPM)**: `.package(url: "https://github.com/anandsankarank/md2ui-swift.git", exact: "0.1.0-beta.1")`
- **Android (JitPack)**: `implementation("com.github.anandsankarank:md2ui-android:0.1.0-beta.1")`
- **MCP Server**: `npx @a-mdui/mcp-server@beta`

---

## 📖 Specification & Documentation

- [**Interactive Component Gallery & Live Playground**](https://anandsankarank.github.io/MD2UI/docs/) ([`docs/index.html`](docs/index.html)) &mdash; Live editable `.mdui` playground and platform override guides.
- [**Formal Specification (RFC.md)**](spec/RFC.md) &mdash; AST schema, parser conformance, expression evaluation, and reactive state model.
- [**Syntax Guide & Cheatsheet (Syntax.md)**](spec/Syntax.md) &mdash; Authoring guide and normative grammar rules for `.amdui` / `.mdui` documents.
- [**LLM Delta Grammar System Prompt (LLM_SYSTEM_PROMPT.md)**](spec/LLM_SYSTEM_PROMPT.md) &mdash; Ultra-compact `~220-token` system prompt teaching any LLM (Gemini, OpenAI, Claude, Ollama) to stream `.mdui` UIs and handle `[USER_UI_ACTION]` turns, plus [`spec/amdui-tool-schema.json`](spec/amdui-tool-schema.json) for MCP / Function Calling.
- [**AI Agent Chat Studio (chat_amdui.html)**](chat_amdui.html) &mdash; Multi-provider LLM chat app (Simulated, Gemini, OpenAI, Claude, Ollama) that streams `.mdui` responses into native widgets ([Live on GitHub Pages](https://anandsankarank.github.io/MD2UI/chat_amdui.html)).
- [**Interactive Visual Architecture Poster (Live Runner)**](poster_amdui.html) &mdash; Interactive visual overview rendered live from [`amarkdownui_visual_poster.mdui`](amarkdownui_visual_poster.mdui) ([Live on GitHub Pages](https://anandsankarank.github.io/MD2UI/poster_amdui.html)).

---

## 🚀 Cloning the Workspace

To clone this repository along with all platform submodules:

```bash
git clone --recurse-submodules https://github.com/anandsankarank/MD2UI.git
```

If already cloned:

```bash
git submodule update --init --recursive
```

---

## 🤝 Contributing, Security & License

- [Contributing Guide](CONTRIBUTING.md)
- [Security Policy](SECURITY.md)
- [Changelog](CHANGELOG.md)
- [MIT License](LICENSE)
