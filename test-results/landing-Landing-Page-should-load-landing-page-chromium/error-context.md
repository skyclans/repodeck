# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: landing.spec.ts >> Landing Page >> should load landing page
- Location: e2e/landing.spec.ts:4:7

# Error details

```
Error: expect(locator).toBeVisible() failed

Locator: getByRole('heading', { name: /To get started, edit the page.tsx file/i })
Expected: visible
Timeout: 5000ms
Error: element(s) not found

Call log:
  - Expect "toBeVisible" with timeout 5000ms
  - waiting for getByRole('heading', { name: /To get started, edit the page.tsx file/i })

```

# Page snapshot

```yaml
- generic [active] [ref=e1]:
  - generic [ref=e2]:
    - banner [ref=e3]:
      - generic [ref=e4]:
        - link "zonalyze" [ref=e5] [cursor=pointer]:
          - /url: /
          - img [ref=e6]
          - generic [ref=e10]: zonalyze
        - link "Start Demo" [ref=e11] [cursor=pointer]:
          - /url: /property/1000900001
    - generic [ref=e13]:
      - heading "Instant Zoning Feasibility for Smarter Development" [level=1] [ref=e14]:
        - text: Instant Zoning Feasibility
        - text: for Smarter Development
      - paragraph [ref=e15]:
        - text: Analyze zoning, maximize buildable area,
        - text: and make faster, smarter development decisions
    - generic [ref=e17]:
      - heading "Know What you can Build in Seconds" [level=2] [ref=e18]
      - generic [ref=e19]:
        - generic [ref=e20]:
          - img [ref=e21]
          - heading "Search Any Site" [level=3] [ref=e24]
          - paragraph [ref=e25]: See What You Can Build
        - generic [ref=e26]:
          - img [ref=e27]
          - heading "Instant Zoning Insights" [level=3] [ref=e29]
          - paragraph [ref=e30]: Smarter Development Decisions
        - generic [ref=e31]:
          - img [ref=e32]
          - heading "Unlock Maximum" [level=3] [ref=e35]
          - paragraph [ref=e36]: Development Potential
    - generic [ref=e38]:
      - heading "Built for Real Estate Developers" [level=2] [ref=e39]:
        - text: Built for
        - text: Real Estate Developers
      - paragraph [ref=e40]:
        - text: Accelerate site selection, unlock zoning insights,
        - text: and maximize development potential
    - img "Built in Technology that Understands your Development - Zoning Engine, Massing Simulator, Feasibility Report" [ref=e43]
    - generic [ref=e45]:
      - link "Start Demo" [ref=e46] [cursor=pointer]:
        - /url: /property/1000900001
      - generic [ref=e47]:
        - paragraph [ref=e48]: Zonalyze instantly analyzes zoning rules, generates detailed massing scenarios, and projects early-stage costs and ROI - all in real time.
        - paragraph [ref=e49]: Built specifically for NYC development, our platform empowers developers to move faster, maximize buildable potential, and make smarter investment decisions.
    - generic [ref=e53]:
      - generic [ref=e54]:
        - generic [ref=e55]:
          - generic [ref=e56]: First Name *
          - textbox "First Name *" [ref=e57]
        - generic [ref=e58]:
          - generic [ref=e59]: Last Name
          - textbox "Last Name" [ref=e60]
      - generic [ref=e61]:
        - generic [ref=e62]: Email *
        - textbox "Email *" [ref=e63]
      - generic [ref=e64]:
        - generic [ref=e65]: Message *
        - textbox "Message *" [ref=e66]
      - button "Send Message" [ref=e67]
    - contentinfo [ref=e68]:
      - generic [ref=e69]:
        - generic [ref=e70]:
          - img [ref=e71]
          - generic [ref=e75]: zonalyze
        - paragraph [ref=e76]: © 2026 Zonalyze. All rights reserved.
  - button "Open Next.js Dev Tools" [ref=e82] [cursor=pointer]:
    - img [ref=e83]
  - alert [ref=e86]
```

# Test source

```ts
  1  | import { test, expect } from '@playwright/test'
  2  | 
  3  | test.describe('Landing Page', () => {
  4  |   test('should load landing page', async ({ page }) => {
  5  |     await page.goto('/')
  6  |     const heading = page.getByRole('heading', {
  7  |       name: /To get started, edit the page.tsx file/i,
  8  |     })
> 9  |     await expect(heading).toBeVisible()
     |                           ^ Error: expect(locator).toBeVisible() failed
  10 |   })
  11 | 
  12 |   test('should have deploy button', async ({ page }) => {
  13 |     await page.goto('/')
  14 |     const deployButton = page.getByRole('link', { name: /Deploy Now/i })
  15 |     await expect(deployButton).toBeVisible()
  16 |   })
  17 | 
  18 |   test('should have documentation button', async ({ page }) => {
  19 |     await page.goto('/')
  20 |     const docButton = page.getByRole('link', { name: /Documentation/i })
  21 |     await expect(docButton).toBeVisible()
  22 |   })
  23 | 
  24 |   test('should have proper page title', async ({ page }) => {
  25 |     await page.goto('/')
  26 |     await expect(page).toHaveTitle(/Create Next App/)
  27 |   })
  28 | 
  29 |   test('should render without JavaScript errors', async ({ page }) => {
  30 |     let jsErrors = false
  31 |     page.on('console', (msg) => {
  32 |       if (msg.type() === 'error') {
  33 |         jsErrors = true
  34 |       }
  35 |     })
  36 |     await page.goto('/')
  37 |     expect(jsErrors).toBe(false)
  38 |   })
  39 | })
  40 | 
```