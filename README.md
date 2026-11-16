# MD2UI &mdash; A-MarkdownUI (`a-mdui`) Master Workspace

Cross-platform specification, compiler tooling, and client component libraries for **A-MarkdownUI** (short form: **a-mdui**), the extended specification for Markdown to support interactive and rich UI elements.

[![Live A-MarkdownUI Interactive Poster](https://img.shields.io/badge/A--MarkdownUI-Live_Interactive_Runner-6366f1?style=for-the-badge&logo=markdown)](https://anandsankarank.github.io/MD2UI/poster_amdui.html)
[![Live AI Agent Studio](https://img.shields.io/badge/AI_Agent_Studio-Live_LLM_Chat-10b981?style=for-the-badge&logo=sparkles)](https://anandsankarank.github.io/MD2UI/chat_amdui.html)

---

## 🎬 A-MDUI in Action: The Extended Markdown Specification

https://github.com/anandsankarank/MD2UI/raw/main/amdui_story_video.mp4

<div align="center">
  <a href="https://github.com/anandsankarank/MD2UI/raw/main/amdui_story_video.mp4">
    <img src="amdui_video_poster.png" alt="A-MDUI Story Video - Watch Full HD Presentation" width="100%">
  </a>
  <p><em>▶ <strong>Click image above or link to watch the Full HD video</strong>: A-MDUI transforms static Markdown into living, interactive native user interfaces with real-time reactive state, dynamic type reflow, and cross-platform parity across Web, iOS, and Android.</em></p>
</div>

---

## 📖 Specification & Documentation

- [**Formal Specification (RFC.md)**](spec/RFC.md) &mdash; AST schema, parser conformance, expression evaluation, and reactive state model.
- [**Syntax Guide & Cheatsheet (Syntax.md)**](spec/Syntax.md) &mdash; Authoring guide and normative grammar rules for `.amdui` / `.mdui` documents.
- [**LLM Delta Grammar System Prompt (LLM_SYSTEM_PROMPT.md)**](spec/LLM_SYSTEM_PROMPT.md) &mdash; Ultra-compact `~220-token` system prompt teaching any LLM (Gemini, OpenAI, Claude, Ollama) to stream `.mdui` UIs and handle `[USER_UI_ACTION]` turns, plus [`spec/amdui-tool-schema.json`](spec/amdui-tool-schema.json) for MCP / Function Calling.
- [**AI Agent Chat Studio (chat_amdui.html)**](chat_amdui.html) &mdash; Multi-provider LLM chat app (Simulated, Gemini, OpenAI, Claude, Ollama) that streams `.mdui` responses into native widgets and closes the bidirectional action loop ([Live on GitHub Pages](https://anandsankarank.github.io/MD2UI/chat_amdui.html)).
- [**Interactive Visual Architecture Poster (Live Runner)**](poster_amdui.html) &mdash; Interactive visual overview of the A-MarkdownUI protocol, syntax architecture, state reactivity, and style overrides rendered live from [`amarkdownui_visual_poster.mdui`](amarkdownui_visual_poster.mdui) ([Live on GitHub Pages](https://anandsankarank.github.io/MD2UI/poster_amdui.html)).

---

## 📦 Platform Submodules

| Platform | Submodule Path | Repository | Description |
|---|---|---|---|
| **Web / TypeScript** | [`packages/web`](packages/web) | [`md2ui-web`](https://github.com/anandsankarank/md2ui-web) | Monorepo containing `@a-mdui/core`, `@a-mdui/web`, `@a-mdui/react`, and interactive demo studio. |
| **Apple / Swift** | [`packages/swift`](packages/swift) | [`md2ui-swift`](https://github.com/anandsankarank/md2ui-swift) | Native Swift / SwiftUI cross-platform implementation (iOS & macOS). |
| **Android / Kotlin** | [`packages/android`](packages/android) | [`md2ui-android`](https://github.com/anandsankarank/md2ui-android) | Native Kotlin / Jetpack Compose implementation. |
| **Tools / Editor** | [`tools/editor`](tools/editor) | [`md2ui-editor`](https://github.com/anandsankarank/md2ui-editor) | Interactive schema validation, AST inspector, and live preview editor. |

---

## 🚀 Cloning the Workspace

To clone this repository along with all platform submodules:

```bash
git clone --recurse-submodules git@github.com:anandsankarank/MD2UI.git
```

If already cloned:
```bash
git submodule update --init --recursive
```
