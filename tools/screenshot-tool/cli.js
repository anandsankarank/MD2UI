#!/usr/bin/env node

import fs from "fs";
import path from "path";
import { capturePlatformScreenshot, captureAllPlatforms } from "./index.js";
import { STYLES } from "./styles.js";

function parseArgs(args) {
  const options = {
    input: null,
    content: null,
    name: "component",
    platform: "all",
    style: "dark",
    outputDir: "./screenshots"
  };

  for (let i = 0; i < args.length; i++) {
    const arg = args[i];
    if (arg === "--input" || arg === "-i") {
      options.input = args[++i];
    } else if (arg === "--content" || arg === "-c") {
      options.content = args[++i];
    } else if (arg === "--name" || arg === "-n") {
      options.name = args[++i];
    } else if (arg === "--platform" || arg === "-p") {
      options.platform = args[++i];
    } else if (arg === "--style" || arg === "-s") {
      options.style = args[++i];
    } else if (arg === "--output-dir" || arg === "-o") {
      options.outputDir = args[++i];
    } else if (arg === "--help" || arg === "-h") {
      printHelp();
      process.exit(0);
    }
  }

  return options;
}

function printHelp() {
  console.log(`
A-MDUI Multi-Platform Screenshot Capture CLI

Usage:
  node tools/screenshot-tool/cli.js [options]

Options:
  -i, --input <file>        Path to .mdui file to capture
  -c, --content <string>    Raw .mdui markdown content string
  -n, --name <name>         Component name (default: "component")
  -p, --platform <p>        Platform: "web", "ios", "android", or "all" (default: "all")
  -s, --style <style>       Style/Theme: "dark", "light", "brand-accent" (default: "dark")
  -o, --output-dir <dir>    Output directory (default: "./screenshots")
  -h, --help                Show this help message

Available Styles:
  ${Object.keys(STYLES).join(", ")}

Examples:
  node tools/screenshot-tool/cli.js --input docs/samples/buttons.mdui --platform all --style dark
  node tools/screenshot-tool/cli.js --content "::: card\\n### Demo\\n:::" --name my-card
`);
}

async function main() {
  const options = parseArgs(process.argv.slice(2));

  let mdui = options.content;
  if (!mdui && options.input) {
    if (!fs.existsSync(options.input)) {
      console.error(`❌ Input file not found: ${options.input}`);
      process.exit(1);
    }
    mdui = fs.readFileSync(options.input, "utf8");
    if (!options.name || options.name === "component") {
      options.name = path.basename(options.input, path.extname(options.input));
    }
  }

  if (!mdui) {
    console.error("❌ Error: Must provide either --input <file.mdui> or --content <string>");
    printHelp();
    process.exit(1);
  }

  console.log(`\n📸 Capturing [${options.name}] | Platform: ${options.platform.toUpperCase()} | Style: ${options.style}`);

  if (options.platform === "all") {
    const results = await captureAllPlatforms({
      mdui,
      componentName: options.name,
      style: options.style,
      outputDir: options.outputDir
    });

    for (const [p, res] of Object.entries(results)) {
      if (res.success) {
        console.log(`  ✅ ${p.toUpperCase().padEnd(8)}: ${res.outputPath} (${res.size} bytes)`);
      } else {
        console.error(`  ❌ ${p.toUpperCase().padEnd(8)}: ${res.error}`);
      }
    }
  } else {
    const outputPath = path.resolve(options.outputDir, `${options.name}-${options.platform}-${options.style}.png`);
    const res = await capturePlatformScreenshot({
      mdui,
      platform: options.platform,
      style: options.style,
      outputPath
    });

    if (res.success) {
      console.log(`  ✅ ${options.platform.toUpperCase()}: ${res.outputPath} (${res.size} bytes)`);
    } else {
      console.error(`  ❌ ${options.platform.toUpperCase()}: ${res.error}`);
    }
  }
}

main().catch(err => {
  console.error("Fatal error:", err);
  process.exit(1);
});
