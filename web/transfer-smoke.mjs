// Browser smoke test for the pharmacy stock-transfer draft workspace.
// Requires a running stack (compose) with a Draft catalogue product/unit and at
// least two active Pharmacies locations. Seeds its own reference data.
// Works with authentication enabled (credentials supplied) or disabled.
import { chromium } from "playwright";
import { mkdir } from "node:fs/promises";

const base = process.env.WEB_BASE_URL ?? "http://localhost:3000";
const apiBase = process.env.SGSCTR_API_BASE_URL ?? "http://127.0.0.1:8080";
const email = process.env.BOOTSTRAP_ADMIN_EMAIL;
const password = process.env.BOOTSTRAP_ADMIN_PASSWORD;
const artifacts = "artifacts";
await mkdir(artifacts, { recursive: true });

async function apiToken() {
  if (!email || !password) return null;
  const response = await fetch(`${apiBase}/api/v1/auth/login`, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify({ email, password })
  });
  if (!response.ok) return null;
  const tokens = await response.json();
  return typeof tokens?.accessToken === "string" && tokens.accessToken ? tokens.accessToken : null;
}

async function seedReferences(token) {
  const suffix = Date.now().toString(36).slice(-6).toUpperCase();
  const headers = { "content-type": "application/json", ...(token ? { authorization: `Bearer ${token}` } : {}) };

  const productResponse = await fetch(`${apiBase}/api/v1/pharmacy/catalogue/products`, {
    method: "POST",
    headers,
    body: JSON.stringify({ displayName: `Smoke transfer product ${suffix}` })
  });
  if (!productResponse.ok) throw new Error(`seed product failed ${productResponse.status}: ${await productResponse.text()}`);

  const unitResponse = await fetch(`${apiBase}/api/v1/pharmacy/catalogue/units`, {
    method: "POST",
    headers,
    body: JSON.stringify({ code: `S${suffix}`, name: `Smoke unit ${suffix}` })
  });
  if (!unitResponse.ok) throw new Error(`seed unit failed ${unitResponse.status}: ${await unitResponse.text()}`);
}

async function ensureSignedIn(page) {
  await page.goto(`${base}/pharmacies/inventory`, { waitUntil: "networkidle", timeout: 60000 });
  if (!new URL(page.url()).pathname.startsWith("/login")) return;
  if (!email || !password) throw new Error("The web app requires authentication but no credentials were supplied.");
  // The sign-in page is localized, so accept either locale's labels.
  await page.getByLabel(/Email address|البريد الإلكتروني/).fill(email);
  await page.getByLabel(/Password|كلمة المرور/).fill(password);
  await Promise.all([
    page.waitForURL(url => url.pathname === "/", { timeout: 20000 }),
    page.getByRole("button", { name: /Sign in|تسجيل الدخول/ }).click()
  ]);
  await page.goto(`${base}/pharmacies/inventory`, { waitUntil: "networkidle", timeout: 60000 });
}

async function assertNoOverflow(page, label) {
  const layout = await page.evaluate(() => ({
    width: window.innerWidth,
    documentWidth: document.documentElement.scrollWidth,
    dir: document.documentElement.dir,
    lang: document.documentElement.lang
  }));
  if (layout.documentWidth > layout.width + 1)
    throw new Error(`${label}: horizontal overflow ${JSON.stringify(layout)}`);
  return layout;
}

const failures = [];
const note = message => console.log(`ok - ${message}`);
await seedReferences(await apiToken());

const browser = await chromium.launch({ headless: true });
try {
  {
    const context = await browser.newContext({ viewport: { width: 1440, height: 1000 } });
    const page = await context.newPage();
    const pageErrors = [];
    page.on("pageerror", error => pageErrors.push(String(error)));
    page.on("console", message => { if (message.type() === "error") console.log(`console: ${message.text()}`); });

    await ensureSignedIn(page);
    await page.getByRole("button", { name: "Stock transfers", exact: true }).click();
    await page.getByRole("heading", { name: "Stock transfers", exact: true }).waitFor({ timeout: 20000 });
    await page.getByText("No dispatch, receipt or stock posting is available here.").waitFor({ timeout: 20000 });
    note("transfer workspace renders in EN");

    await page.getByLabel("Source location").selectOption({ index: 1 });
    await page.getByLabel("Destination location").selectOption({ index: 1 });
    await page.getByLabel("Draft catalogue product").first().selectOption({ index: 1 });
    await page.getByLabel("Unit of measure").first().selectOption({ index: 1 });

    await page.getByRole("button", { name: "Save draft transfer request" }).click();
    await page.getByText("Draft transfer request saved").waitFor({ timeout: 20000 });
    note("draft transfer created through the UI");

    await page.getByRole("button", { name: "Edit", exact: true }).first().click();
    await page.getByRole("heading", { name: "Edit draft transfer request" }).waitFor({ timeout: 20000 });
    await page.getByLabel("Requested quantity").first().fill("3");
    await page.getByRole("button", { name: "Update draft transfer request" }).click();
    await page.getByText("Draft transfer request updated. No stock balance or movement was affected.").waitFor({ timeout: 20000 });
    note("draft transfer edited through the UI");

    await page.getByRole("button", { name: "Details", exact: true }).first().click();
    await page.getByText("TRANSFER DETAIL").waitFor({ timeout: 20000 });
    note("detail panel renders");

    const layout = await assertNoOverflow(page, "EN desktop");
    if (layout.lang !== "en" || layout.dir !== "ltr") throw new Error(`EN root metadata wrong: ${JSON.stringify(layout)}`);
    await page.screenshot({ path: `${artifacts}/transfer-en-desktop.png`, fullPage: true });
    if (pageErrors.length) throw new Error(`page errors: ${pageErrors.join(" | ")}`);
    await context.close();
  }

  {
    const context = await browser.newContext({ viewport: { width: 1440, height: 1000 } });
    await context.addCookies([{ name: "sgsctr-locale", value: "ar", url: base, sameSite: "Lax" }]);
    const page = await context.newPage();
    await ensureSignedIn(page);
    await page.getByRole("button", { name: "تحويلات المخزون", exact: true }).click();
    await page.getByRole("heading", { name: "تحويلات المخزون", exact: true }).waitFor({ timeout: 20000 });
    const layout = await assertNoOverflow(page, "AR desktop");
    if (layout.lang !== "ar" || layout.dir !== "rtl") throw new Error(`AR root metadata wrong: ${JSON.stringify(layout)}`);
    await page.screenshot({ path: `${artifacts}/transfer-ar-desktop.png`, fullPage: true });
    note("AR/RTL transfer workspace renders without overflow");
    await context.close();
  }
} catch (error) {
  failures.push(error instanceof Error ? error.stack ?? error.message : String(error));
} finally {
  await browser.close();
}

if (failures.length) {
  console.error("FAILED:\n" + failures.join("\n"));
  process.exit(1);
}
console.log("Transfer workflow smoke test passed.");
