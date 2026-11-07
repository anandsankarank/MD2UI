# MD2UI &mdash; A-MarkdownUI (`a-mdui`) Master Workspace

Cross-platform specification, compiler tooling, and client component libraries for **A-MarkdownUI** (short form: **a-mdui**), a reactive server-driven Markdown UI dialect.

[![Live A-MarkdownUI Interactive Poster](https://img.shields.io/badge/A--MarkdownUI-Live_Interactive_Runner-6366f1?style=for-the-badge&logo=markdown)](https://anandsankarank.github.io/MD2UI/poster_amdui.html)

---

## 📖 Specification & Documentation

- [**Formal Specification (RFC.md)**](spec/RFC.md) &mdash; AST schema, parser conformance, expression evaluation, and reactive state model.
- [**Syntax Guide & Cheatsheet (Syntax.md)**](spec/Syntax.md) &mdash; Authoring guide and normative grammar rules for `.amdui` / `.mdui` documents.
- [**Visual Architecture Poster (HTML Runner)**](amarkdownui_visual_poster.html) &mdash; Interactive visual overview of the A-MarkdownUI protocol, syntax architecture, state reactivity, and style overrides.
- [**Pure Protocol Specification Poster (.mdui)**](amarkdownui_visual_poster.mdui) &mdash; The entire visual poster written 100% in pure A-MarkdownUI markup ([Launch Web Renderer](poster_amdui.html) · [Live on GitHub Pages](https://anandsankarank.github.io/MD2UI/poster_amdui.html)).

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
