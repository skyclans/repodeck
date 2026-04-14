import { test, expect } from '@playwright/test'

test.describe('Landing Page', () => {
  test('should load landing page', async ({ page }) => {
    await page.goto('/')
    const heading = page.getByRole('heading', {
      name: /To get started, edit the page.tsx file/i,
    })
    await expect(heading).toBeVisible()
  })

  test('should have deploy button', async ({ page }) => {
    await page.goto('/')
    const deployButton = page.getByRole('link', { name: /Deploy Now/i })
    await expect(deployButton).toBeVisible()
  })

  test('should have documentation button', async ({ page }) => {
    await page.goto('/')
    const docButton = page.getByRole('link', { name: /Documentation/i })
    await expect(docButton).toBeVisible()
  })

  test('should have proper page title', async ({ page }) => {
    await page.goto('/')
    await expect(page).toHaveTitle(/Create Next App/)
  })

  test('should render without JavaScript errors', async ({ page }) => {
    let jsErrors = false
    page.on('console', (msg) => {
      if (msg.type() === 'error') {
        jsErrors = true
      }
    })
    await page.goto('/')
    expect(jsErrors).toBe(false)
  })
})
