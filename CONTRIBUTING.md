# Contributing to MD2UI / A-MarkdownUI

Thank you for your interest in contributing to **A-MarkdownUI (`a-mdui`)**!

## Repository Layout

MD2UI is a master workspace linking the formal specification and platform submodules:

- `spec/` — Formal specification (`RFC.md`), syntax reference (`Syntax.md`), and shared conformance fixtures (`spec/conformance/`).
- `packages/web` (`md2ui-web`) — TypeScript core parser (`@a-mdui/core`), Web Component (`@a-mdui/web`), and React wrapper (`@a-mdui/react`).
- `packages/swift` (`md2ui-swift`) — SwiftUI package (`AMarkdownUI`) for iOS 16+ and macOS 13+.
- `packages/android` (`md2ui-android`) — Jetpack Compose library (`com.amdui:amarkdownui`) for Android SDK 24+.
- `packages/mcp` (`md2ui-mcp`) — Model Context Protocol server (`@a-mdui/mcp-server`).
- `packages/antigravity-plugin` — Antigravity IDE plugin & studio sidecar (`@a-mdui/antigravity-plugin`).
- `tools/editor` (`md2ui-editor`) — Schema validator, AST inspector, and live preview editor.

## Local Setup

```bash
git clone --recurse-submodules https://github.com/anandsankarank/MD2UI.git
cd MD2UI
```

## Running Tests

- **Web / Core / React**:
  ```bash
  cd packages/web && npm install && npm run build && npm test
  ```
- **Swift**:
  ```bash
  cd packages/swift && swift test
  ```
- **Android**:
  ```bash
  cd packages/android && ./gradlew :amarkdownui:testDebugUnitTest
  ```
- **MCP Server**:
  ```bash
  cd packages/mcp && npm install && npm run build && npm test
  ```

## Cross-Platform Parity Rules

Any syntax, AST, or reactive-state change should:
1. Update `spec/RFC.md` and `spec/Syntax.md`.
2. Add or update fixtures in `spec/conformance/shared-conformance-fixtures.json`.
3. Maintain parity across Web, Swift, and Android with unit tests on each platform.

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).
