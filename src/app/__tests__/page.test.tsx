import { describe, it, expect } from 'vitest'
import { render, screen } from '@testing-library/react'
import Home from '../page'

describe('Home Page', () => {
  it('renders home page', () => {
    render(<Home />)
    const heading = screen.getByRole('heading', {
      name: /To get started, edit the page.tsx file/i,
    })
    expect(heading).toBeInTheDocument()
  })

  it('renders template instructions', () => {
    render(<Home />)
    const text = screen.getByText(/Looking for a starting point/i)
    expect(text).toBeInTheDocument()
  })

  it('has deployment button', () => {
    render(<Home />)
    const deployButton = screen.getByRole('link', { name: /Deploy Now/i })
    expect(deployButton).toBeInTheDocument()
  })

  it('has documentation button', () => {
    render(<Home />)
    const docButton = screen.getByRole('link', { name: /Documentation/i })
    expect(docButton).toBeInTheDocument()
  })
})
