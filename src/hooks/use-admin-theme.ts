import { useLayoutEffect } from 'react'

/**
 * Pins the admin area to the light palette.
 *
 * The admin has no theme toggle, so it used to inherit whatever the public
 * site's toggle last saved to localStorage — and the login page rehydrated that
 * stored value, which is how an owner who once tried dark mode on the website
 * got a dark back office forever. This sets `<html data-theme>` directly and
 * leaves the store alone, so the visitor-facing preference is untouched; the
 * public `ThemeProvider` re-applies it when they go back to the site.
 */
export const useAdminTheme = () => {
  useLayoutEffect(() => {
    document.documentElement.setAttribute('data-theme', 'light')
  }, [])
}
