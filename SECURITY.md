# Security Policy

## Supported Versions

| Version | Supported |
| :--- | :--- |
| `0.1.0-beta.x` | Yes |

## Security Model

A-MarkdownUI (`a-mdui`) is designed to render untrusted or LLM-generated `.amdui` / `.mdui` documents safely:

- **No arbitrary code execution**: Expressions (`{{ ... }}` and validation rules) are evaluated by a pure AST interpreter without `eval()` or `new Function()`.
- **Strict URL allowlisting**: Links, action triggers, and media sources allow only safe schemes (`https:`, `http:`, `mailto:`, `tel:`, relative paths, and safe raster image data URIs). `javascript:`, `vbscript:`, `file:`, `data:text/html`, and `data:image/svg+xml` are blocked.
- **Opt-in cross-window streaming**: `<a-mdui>` ignores `window.postMessage` stream events by default unless explicitly enabled with `allow-window-stream` and matching origin verification.
- **Sandboxed embeds**: Embedded iframes apply `sandbox="allow-scripts allow-forms allow-popups"` and restrict URLs to `https:`.
- **Consumer custom renderers**: When registering custom HTML string renderers via `MarkdownCustomStyleRegistry`, the host application is responsible for sanitizing any untrusted strings it returns.

## Reporting a Vulnerability

Please **do not** open a public GitHub issue for security vulnerabilities.

Instead, report vulnerabilities privately via GitHub Security Advisories:
- https://github.com/anandsankarank/MD2UI/security/advisories/new

Include reproduction steps, affected platform(s) (Web, Swift, Android, MCP, or Plugin), and potential impact. We aim to acknowledge reports within 48 hours.
