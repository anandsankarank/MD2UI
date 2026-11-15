import { defineConfig } from "vite";
import { resolve } from "path";

export default defineConfig({
  root: __dirname,
  resolve: {
    alias: {
      "@a-mdui/core": resolve(__dirname, "../../packages/web/packages/core/src/index.ts"),
      "@a-mdui/web": resolve(__dirname, "../../packages/web/packages/web/src/index.ts"),
      "@a-mdui/react": resolve(__dirname, "../../packages/web/packages/react/src/index.ts")
    }
  },
  server: {
    port: 5173
  },
  build: {
    outDir: "dist",
    emptyOutDir: true
  }
});
