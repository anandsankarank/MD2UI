# Changelog

All notable changes to **MD2UI / A-MarkdownUI (`a-mdui`)** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0-beta.1] - 2026-12-19

First coordinated public beta across all platforms and tooling.

### Added
- **Specification (`spec/`)**: Formal `RFC.md`, `Syntax.md`, `LLM_SYSTEM_PROMPT.md`, `amdui-tool-schema.json`, and shared conformance fixtures.
- **Web (`@a-mdui/core`, `@a-mdui/web`, `@a-mdui/react`)**: Streaming SAX parser, `<a-mdui>` Web Component, React wrapper & `useMarkdownState` hook, adaptive layouts, interactive forms, reactive expressions, charts, and theme presets.
- **Apple (`AMarkdownUI` / `md2ui-swift`)**: Native SwiftUI runtime for iOS 16+ and macOS 13+ with two-way `@State` binding, adaptive grids/carousels, validation, charts, and accessibility support.
- **Android (`com.amdui:amarkdownui` / `md2ui-android`)**: Native Jetpack Compose / Material 3 runtime (SDK 24+) with Maven publishing (`maven-publish`) and JitPack configuration (`jitpack.yml`).
- **MCP Server (`@a-mdui/mcp-server`) & Antigravity Plugin (`@a-mdui/antigravity-plugin`)**: Generative UI rendering, static `.mdui` validation, live streaming bridge, and studio sidecar.
- **Interactive Documentation (`docs/index.html`)**: Live top/bottom web playground with real-time editing and platform override guides.

### Security
- Gated `<a-mdui>` `window.postMessage` streaming behind explicit opt-in (`allow-window-stream`) with origin verification.
- Upgraded link, action URL, media, and embed URL filtering to strict protocol allowlists.
- Restricted Antigravity Studio sidecar SSE endpoints (`/api/stream`) to localhost-only CORS headers.
- Scoped GitHub Pages deployment workflow to publish only public documentation and demo assets.
