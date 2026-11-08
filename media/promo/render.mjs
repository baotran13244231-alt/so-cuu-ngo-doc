import { createRequire } from "node:module";
import fs from "node:fs";
import path from "node:path";
const require = createRequire(import.meta.url);
const { chromium } = require("playwright-core");

const FPS = 30;
const DURATION = parseFloat(process.env.DURATION || "75.0");
const OUT_DIR = process.env.OUT_DIR || "frames";
const PAGE = process.env.PAGE || "standalone.html";

const browser = await chromium.launch({
  executablePath: process.env.SCROLLCRAFT_CHROME,
  args: ["--no-sandbox", "--force-device-scale-factor=1"],
});
const page = await browser.newPage({ viewport: { width: 1920, height: 1080 }, deviceScaleFactor: 1 });
page.on("pageerror", (e) => console.error("PAGEERROR", e.message));
await page.goto(`http://127.0.0.1:4530/${PAGE}?v=${Date.now()}`, { waitUntil: "load" });
await page.waitForFunction(() => window.__ready === true, { timeout: 30000 });
await page.evaluate(() => document.fonts.ready);
await page.waitForTimeout(600);

fs.rmSync(OUT_DIR, { recursive: true, force: true });
fs.mkdirSync(OUT_DIR, { recursive: true });

const total = FPS * DURATION;
for (let i = 0; i < total; i++) {
  const t = i / FPS;
  await page.evaluate((t) => {
    window.__master.pause();
    window.__master.seek(t, false);
  }, t);
  await page.evaluate(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))));
  await page.screenshot({ path: path.join(OUT_DIR, `f${String(i).padStart(4, "0")}.png`) });
  if (i % 90 === 0) console.log(`frame ${i}/${total}`);
}

await browser.close();
console.log("frames done:", total);
