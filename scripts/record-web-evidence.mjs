#!/usr/bin/env node
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const rootDir = path.resolve(__dirname, '..');
const webDir = path.join(rootDir, 'packages', 'web');
const outDir = path.join(rootDir, 'evidence', 'web');

fs.mkdirSync(outDir, { recursive: true });

async function waitForServer(url, timeoutMs = 20000) {
  const start = Date.now();
  while (Date.now() - start < timeoutMs) {
    try {
      const res = await fetch(url);
      if (res.ok) return;
    } catch {
      // Server not ready yet
    }
    await new Promise(r => setTimeout(r, 500));
  }
  throw new Error(`Timed out waiting for server at ${url}`);
}

async function main() {
  console.log('Starting Web Demo server on port 4173...');
  const server = spawn('npm', ['run', 'dev', '--', '--port', '4173', '--host', '127.0.0.1'], {
    cwd: webDir,
    stdio: 'inherit'
  });

  try {
    await waitForServer('http://127.0.0.1:4173');
    console.log('Web Demo server ready. Launching Playwright video recorder...');

    const { chromium } = await import('playwright');
    const browser = await chromium.launch({ headless: true });
    const context = await browser.newContext({
      viewport: { width: 1280, height: 800 },
      recordVideo: {
        dir: outDir,
        size: { width: 1280, height: 800 }
      }
    });

    const page = await context.newPage();
    await page.goto('http://127.0.0.1:4173', { waitUntil: 'networkidle' });
    await page.waitForTimeout(1500);

    const showcases = [
      'checkout',
      'dashboard',
      'charts',
      'todo',
      'albums',
      'sample',
      'showcase'
    ];

    for (const doc of showcases) {
      console.log(`Recording showcase: ${doc}`);
      await page.selectOption('#doc-select', doc);
      await page.waitForTimeout(1200);

      // Smoothly scroll preview canvas down and back up
      await page.evaluate(async () => {
        const scroller = document.querySelector('#preview-scroll-container') || document.scrollingElement;
        if (scroller) {
          scroller.scrollTo({ top: 350, behavior: 'smooth' });
          await new Promise(r => setTimeout(r, 800));
          scroller.scrollTo({ top: 0, behavior: 'smooth' });
        }
      });
      await page.waitForTimeout(800);
    }

    // Cycle themes on the master showcase
    for (const theme of ['fintech', 'sunset', 'default', 'dark']) {
      await page.selectOption('#theme-preset-select', theme);
      await page.waitForTimeout(800);
    }

    const video = page.video();
    await context.close();
    await browser.close();

    if (video) {
      const originalPath = await video.path();
      const dateStr = new Date().toISOString().slice(0, 10);
      const finalPath = path.join(outDir, `web-sample-evidence-${dateStr}.webm`);
      fs.renameSync(originalPath, finalPath);
      console.log(`Saved Web video evidence to: ${finalPath}`);
    }
  } finally {
    server.kill('SIGTERM');
  }
}

main().catch(err => {
  console.error(err);
  process.exit(1);
});

