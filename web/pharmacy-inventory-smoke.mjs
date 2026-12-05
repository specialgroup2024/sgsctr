// Browser-level Pharmacy Inventory smoke test.
// Run after the foundation workflow installs Playwright and starts the Compose stack.
import { chromium } from "playwright";
import { mkdir } from "node:fs/promises";

const base = process.env.WEB_BASE_URL ?? "http://localhost:3000";
const email = process.env.BOOTSTRAP_ADMIN_EMAIL;
const password = process.env.BOOTSTRAP_ADMIN_PASSWORD;
if (!email || !password) throw new Error("Bootstrap administrator credentials are required.");

await mkdir("artifacts", { recursive: true });
const browser = await chromium.launch({ headless: true });
const failures = [];
try {
  const context = await browser.newContext({ viewport: { width: 1440, height: 1000 } });
  const page = await context.newPage();
  page.setDefaultTimeout(20000);
  page.on("pageerror", error => failures.push(String(error)));

  await page.goto(`${base}/login`, { waitUntil: "networkidle" });
  await page.getByLabel("Email address").fill(email);
  await page.getByLabel("Password").fill(password);
  await Promise.all([
    page.waitForURL(url => url.pathname === "/", { timeout: 20000 }),
    page.getByRole("button", { name: "Sign in", exact: true }).click()
  ]);
  await page.goto(`${base}/pharmacies/inventory`, { waitUntil: "networkidle" });
  await page.getByRole("heading", { name: "Inventory overview", exact: true }).waitFor();
  console.log("ok - authenticated Pharmacy Inventory workspace loads in Overview");

  // These components are intentionally conditional. Verify them after selecting
  // the tab instead of grepping the initial Overview server-rendered HTML.
  await page.getByRole("button", { name: "Approvals", exact: true }).click();
  await page.getByRole("heading", { name: "Approval register", exact: true }).waitFor();
  await page.getByText("Pending means no professional approval has been recorded.", { exact: true }).waitFor();
  await page.getByText("Illustrative pharmacist review examples — demo only", { exact: true }).waitFor();
  await page.getByText("These owner-supplied examples are kept separate from the real approval register", { exact: true }).waitFor();
  await page.getByText("INV-PRO-001", { exact: true }).waitFor();
  await page.screenshot({ path: "artifacts/pharmacy-approvals-en.png", fullPage: true });
  console.log("ok - Approvals tab renders the persisted register and separately labelled demo examples");

  await page.getByRole("button", { name: "Receiving", exact: true }).click();
  await page.getByRole("heading", { name: "Receiving & inspection", exact: true }).waitFor();
  await page.getByText("Quality release remains disabled.", { exact: true }).waitFor();
  await page.getByText("How to save and verify a receiving observation", { exact: true }).waitFor();
  await page.screenshot({ path: "artifacts/pharmacy-receiving-en.png", fullPage: true });
  console.log("ok - Receiving tab renders draft-only workflow guidance and quality-release gate");

  const root = await page.evaluate(() => ({
    width: window.innerWidth,
    documentWidth: document.documentElement.scrollWidth,
    lang: document.documentElement.lang,
    dir: document.documentElement.dir
  }));
  if (root.documentWidth > root.width + 1) throw new Error(`Pharmacy Inventory horizontal overflow: ${JSON.stringify(root)}`);
  if (root.lang !== "en" || root.dir !== "ltr") throw new Error(`Unexpected English root metadata: ${JSON.stringify(root)}`);
  await context.close();
} catch (error) {
  failures.push(error instanceof Error ? error.stack ?? error.message : String(error));
} finally {
  await browser.close();
}
if (failures.length) {
  console.error("Pharmacy Inventory browser smoke test failed:\n" + failures.join("\n"));
  process.exit(1);
}
console.log("Pharmacy Inventory browser smoke tests passed.");
