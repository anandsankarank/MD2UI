import { MarkdownTheme } from '../../packages/web/packages/web/src/index.js';

/**
 * Fintech Social custom theme definition (defined outside the platform library in the sample app).
 * Demonstrates the design token override pattern:
 * - Dual-surface contrast: pure white (#ffffff) canvas with AA-safe slate cards (#566a88) in Light mode
 * - Obsidian slate (#0d1016) canvas with twilight slate-blue cards (#1c273a) in Dark mode
 * - Tabular numbers and dynamic type scaling
 */

export const sampleFintechSocialLightTheme: MarkdownTheme = {
  name: 'fintech-social-light',
  colors: {
    primary: '#0b0d10',
    primaryHover: '#20252e',
    primaryText: '#ffffff',
    secondary: '#566a88',
    secondaryHover: '#40526e',
    secondaryText: '#ffffff',
    destructive: '#c93d5b',
    destructiveHover: '#9c2641',
    destructiveText: '#ffffff',
    background: '#ffffff',
    surface: '#ffffff',
    surfaceSubtle: '#fafbfc',
    border: '#e4e7ec',
    borderSubtle: '#f5f6f8',
    text: '#0f1115',
    textMuted: '#526075',
    textTertiary: '#7e8b9e',
    cardBackground: '#ffffff',
    codeBackground: '#f5f6f8',
    codeText: '#0f1115',
    success: '#10b981',
    warning: '#f59e0b',
    accent: '#0b0d10'
  },
  typography: {
    fontFamily: "'Inter', system-ui, -apple-system, sans-serif",
    fontFamilyMono: "ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace"
  },
  radii: {
    card: '16px',
    button: '10px',
    input: '10px',
    badge: '9999px'
  },
  customCss: `
    :host, a-mdui, markdown-view {
      --mdui-shape-corner-extra-small: 0.375rem;
      --mdui-shape-corner-small: 0.625rem;
      --mdui-shape-corner-medium: 1rem;
      --mdui-shape-corner-large: 1.5rem;
      --mdui-shape-corner-full: 9999px;
      --mdui-font-display: 'Newsreader', Georgia, serif;
      --mdui-font-ui: 'Inter', system-ui, -apple-system, sans-serif;
    }
    .mdui-card {
      background-color: #ffffff;
      border: 1px solid #e4e7ec;
      color: #0f1115;
      box-shadow: 0 1px 3px rgba(15, 23, 42, 0.04);
    }
    .mdui-card .mdui-heading,
    .mdui-card .mdui-paragraph,
    .mdui-card .mdui-list-item,
    .mdui-card td,
    .mdui-card th {
      color: #0f1115;
    }
    .mdui-card .mdui-text-muted {
      color: #526075;
    }
    .mdui-card-slate, .theme-slate-card-surface {
      background-color: #566a88 !important;
      border: 1px solid #869ab8 !important;
      color: #ffffff !important;
    }
    .mdui-card-slate .mdui-heading,
    .mdui-card-slate .mdui-paragraph,
    .mdui-card-slate .mdui-list-item,
    .mdui-card-slate td,
    .mdui-card-slate th {
      color: #ffffff !important;
    }
    .mdui-card-slate .mdui-text-muted {
      color: #e2ebf8 !important;
    }
    .mdui-card-slate .mdui-action-btn-primary {
      background-color: #93ccfd !important;
      color: #182b44 !important;
      border-color: #93ccfd !important;
      font-weight: 600;
    }
    .mdui-card-slate .mdui-action-btn-primary:hover {
      background-color: #bae0fd !important;
    }
    .mdui-card-slate .mdui-action-btn-secondary {
      background-color: #4c5f7c !important;
      color: #f5f9ff !important;
      border-color: #667c9c !important;
    }
    .mdui-metric-numeral, .mdui-metric, .mdui-table td, .tabular-nums {
      font-variant-numeric: tabular-nums !important;
      -webkit-font-feature-settings: "tnum" !important;
      font-feature-settings: "tnum" !important;
    }
  `
};

export const sampleFintechSocialDarkTheme: MarkdownTheme = {
  name: 'fintech-social-dark',
  colors: {
    primary: '#f8fafc',
    primaryHover: '#e2e8f0',
    primaryText: '#0d1016',
    secondary: '#8eaed6',
    secondaryHover: '#a3c2e6',
    secondaryText: '#101a28',
    destructive: '#de4a6a',
    destructiveHover: '#ef4444',
    destructiveText: '#ffffff',
    background: '#0d1016',
    surface: '#0d1016',
    surfaceSubtle: '#13171f',
    border: '#303846',
    borderSubtle: '#212834',
    text: '#f4f6fa',
    textMuted: '#949eae',
    textTertiary: '#5c6778',
    cardBackground: '#1c273a',
    codeBackground: '#13171f',
    codeText: '#f4f6fa',
    success: '#34d399',
    warning: '#fbbf24',
    accent: '#8eaed6'
  },
  typography: {
    fontFamily: "'Inter', system-ui, -apple-system, sans-serif",
    fontFamilyMono: "ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace"
  },
  radii: {
    card: '16px',
    button: '10px',
    input: '10px',
    badge: '9999px'
  },
  customCss: `
    :host, a-mdui, markdown-view {
      --mdui-shape-corner-extra-small: 0.375rem;
      --mdui-shape-corner-small: 0.625rem;
      --mdui-shape-corner-medium: 1rem;
      --mdui-shape-corner-large: 1.5rem;
      --mdui-shape-corner-full: 9999px;
      --mdui-font-display: 'Newsreader', Georgia, serif;
      --mdui-font-ui: 'Inter', system-ui, -apple-system, sans-serif;
    }
    .mdui-card {
      background-color: #1c273a !important;
      border: 1px solid #445674 !important;
      color: #f5f8ff !important;
    }
    .mdui-card .mdui-heading,
    .mdui-card .mdui-paragraph,
    .mdui-card .mdui-list-item,
    .mdui-card td,
    .mdui-card th {
      color: #f5f8ff !important;
    }
    .mdui-card .mdui-text-muted {
      color: #b0c0d8 !important;
    }
    .mdui-card .mdui-action-btn-primary {
      background-color: #7dc3fc !important;
      color: #0e1e32 !important;
      border-color: #7dc3fc !important;
    }
    .mdui-card .mdui-action-btn-primary:hover {
      background-color: #a3d5fd !important;
    }
    .mdui-card .mdui-action-btn-secondary {
      background-color: #222f44 !important;
      color: #e0ecfc !important;
      border-color: #344768 !important;
    }
    .mdui-metric-numeral, .mdui-metric, .mdui-table td, .tabular-nums {
      font-variant-numeric: tabular-nums !important;
      -webkit-font-feature-settings: "tnum" !important;
      font-feature-settings: "tnum" !important;
    }
  `
};
