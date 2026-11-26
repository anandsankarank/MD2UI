/**
 * Platform style definitions and design token presets for Web, iOS, and Android.
 */

export const STYLES = {
  // 1. Default Platform Dark Theme
  "dark": {
    name: "Platform Default Dark",
    web: {
      theme: "dark",
      css: `
        body {
          background: #0f172a !important;
          color: #f8fafc !important;
          font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif !important;
        }
        :root {
          --mdui-color-primary: #3b82f6;
          --mdui-color-background: #0f172a;
          --mdui-color-surface: #1e293b;
          --mdui-color-card-bg: #1e293b;
          --mdui-color-card-border: #334155;
          --mdui-color-text: #f8fafc;
          --mdui-color-text-muted: #94a3b8;
          --mdui-radius-card: 12px;
          --mdui-radius-button: 8px;
        }
      `
    },
    ios: {
      theme: "dark",
      css: `
        body {
          background: #1c1c1e !important;
          color: #ffffff !important;
          font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", sans-serif !important;
        }
        :root {
          --mdui-color-primary: #0a84ff;
          --mdui-color-background: #1c1c1e;
          --mdui-color-surface: #2c2c2e;
          --mdui-color-card-bg: #2c2c2e;
          --mdui-color-card-border: #38383a;
          --mdui-color-text: #ffffff;
          --mdui-color-text-muted: #8e8e93;
          --mdui-radius-card: 16px;
          --mdui-radius-button: 12px;
        }
        .mdui-card {
          border-radius: 16px !important;
          background: #2c2c2e !important;
          border: 0.8px solid #38383a !important;
        }
        .mdui-action-btn {
          border-radius: 12px !important;
          letter-spacing: -0.2px !important;
        }
      `
    },
    android: {
      theme: "dark",
      css: `
        body {
          background: #141218 !important;
          color: #e6e0e9 !important;
          font-family: Roboto, "Google Sans", sans-serif !important;
        }
        :root {
          --mdui-color-primary: #d0bcff;
          --mdui-color-primary-text: #381e72;
          --mdui-color-secondary: #4a4458;
          --mdui-color-secondary-text: #e8def8;
          --mdui-color-background: #141218;
          --mdui-color-surface: #211f26;
          --mdui-color-card-bg: #211f26;
          --mdui-color-card-border: #49454f;
          --mdui-color-text: #e6e0e9;
          --mdui-color-text-muted: #938f99;
          --mdui-radius-card: 24px;
          --mdui-radius-button: 9999px;
        }
        .mdui-card {
          border-radius: 24px !important;
          background: #211f26 !important;
          border: 1px solid #49454f !important;
        }
        .mdui-action-btn {
          border-radius: 9999px !important;
        }
        .mdui-action-btn.mdui-action-primary {
          background-color: #d0bcff !important;
          color: #381e72 !important;
        }
      `
    }
  },

  // 2. Default Platform Light Theme
  "light": {
    name: "Platform Default Light",
    web: {
      theme: "light",
      css: `
        body {
          background: #f8fafc !important;
          color: #0f172a !important;
          font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif !important;
        }
        :root {
          --mdui-color-primary: #2563eb;
          --mdui-color-background: #f8fafc;
          --mdui-color-surface: #ffffff;
          --mdui-color-card-bg: #ffffff;
          --mdui-color-card-border: #e2e8f0;
          --mdui-color-text: #0f172a;
          --mdui-color-text-muted: #64748b;
          --mdui-radius-card: 12px;
          --mdui-radius-button: 8px;
        }
      `
    },
    ios: {
      theme: "light",
      css: `
        body {
          background: #f2f2f7 !important;
          color: #000000 !important;
          font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", sans-serif !important;
        }
        :root {
          --mdui-color-primary: #007aff;
          --mdui-color-background: #f2f2f7;
          --mdui-color-surface: #ffffff;
          --mdui-color-card-bg: #ffffff;
          --mdui-color-card-border: #c6c6c8;
          --mdui-color-text: #000000;
          --mdui-color-text-muted: #8e8e93;
          --mdui-radius-card: 16px;
          --mdui-radius-button: 12px;
        }
        .mdui-card {
          border-radius: 16px !important;
          background: #ffffff !important;
          border: 0.8px solid #c6c6c8 !important;
          box-shadow: 0 1px 3px rgba(0,0,0,0.06) !important;
        }
        .mdui-action-btn {
          border-radius: 12px !important;
        }
      `
    },
    android: {
      theme: "light",
      css: `
        body {
          background: #fef7ff !important;
          color: #1d1b20 !important;
          font-family: Roboto, "Google Sans", sans-serif !important;
        }
        :root {
          --mdui-color-primary: #6750a4;
          --mdui-color-primary-text: #ffffff;
          --mdui-color-secondary: #625b71;
          --mdui-color-secondary-text: #ffffff;
          --mdui-color-background: #fef7ff;
          --mdui-color-surface: #f7f2fa;
          --mdui-color-card-bg: #f7f2fa;
          --mdui-color-card-border: #cac4d0;
          --mdui-color-text: #1d1b20;
          --mdui-color-text-muted: #79747e;
          --mdui-radius-card: 24px;
          --mdui-radius-button: 9999px;
        }
        .mdui-card {
          border-radius: 24px !important;
          background: #f7f2fa !important;
          border: 1px solid #cac4d0 !important;
        }
        .mdui-action-btn {
          border-radius: 9999px !important;
        }
        .mdui-action-btn.mdui-action-primary {
          background-color: #6750a4 !important;
          color: #ffffff !important;
        }
      `
    }
  },

  // 3. Custom Brand Accent Theme (Purple & Indigo)
  "brand-accent": {
    name: "Custom Brand Accent (Purple)",
    web: {
      theme: "dark",
      css: `
        body {
          background: #0f172a !important;
          color: #f8fafc !important;
          font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif !important;
        }
        :root {
          --mdui-color-primary: #8b5cf6;
          --mdui-color-primary-hover: #7c3aed;
          --mdui-color-accent: #ec4899;
          --mdui-radius-button: 16px;
        }
      `
    },
    ios: {
      theme: "dark",
      css: `
        :root {
          --mdui-color-primary: #af52de;
          --mdui-radius-button: 18px;
        }
        .mdui-action-btn.mdui-action-primary {
          background-color: #af52de !important;
        }
      `
    },
    android: {
      theme: "dark",
      css: `
        :root {
          --mdui-color-primary: #e8b3ff;
          --mdui-color-primary-text: #53007f;
        }
        .mdui-action-btn.mdui-action-primary {
          background-color: #e8b3ff !important;
          color: #53007f !important;
        }
      `
    }
  }
};
