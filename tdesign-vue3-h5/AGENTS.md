# Go Cinch Mobile Frontend Guidelines

## Pages and controls

- Match the screenshots and interactions in the corresponding prototype. Preserve the navigation, information hierarchy, font weights, spacing, themes, and narrow-screen layout. Prefer the project's mobile component library for forms, pickers, overlays, switches, and feedback.
- Keep field labels and essential actions. Add guidance only when it helps users make a choice, understand a specific requirement, or recover from an error. Keep the information hierarchy consistent across languages and themes.
- Every H5 frontend, including each new template, must keep the mobile viewport at 100% on all pages and overlays. Set `initial-scale=1`, `minimum-scale=1`, `maximum-scale=1`, and `user-scalable=no` in the viewport meta tag alongside `width=device-width` and `viewport-fit=cover`. Apply `touch-action: pan-x pan-y` to the document root.
- Verify that pinching in or out and double-tapping leave the page at 100%. Single-finger scrolling, tapping controls, and focusing inputs must still work.
- Test theme and language switching, back navigation from overlays, scrolling, and touch interactions in a phone viewport. Verify that inputs can receive focus, focus returns to an appropriate control when an overlay closes, and bottom actions remain visible and usable within the safe area.
- In WeChat builds, reserve the host menu button's bounds in the custom header and respect the bottom safe area. Verify the compiled mini-program in WeChat DevTools. Use the selected locale for visible copy and the selected time zone for sample times, date groups and shift windows.

## Mock data and loading states

- Load each page's local JSON through an asynchronous data layer. Page components use the data and loading state that layer provides. Define mock data paths in one place and verify that they resolve after static deployment.
- Build each page's skeleton from the same containers, grid proportions, heading positions, card heights, and responsive breakpoints as the loaded page. Keep persistent navigation and actions available during loading. When removing content, also remove its placeholder.
- Test slow requests, rapid navigation between pages, empty lists, and loading failures. Prevent stale responses from overwriting the current view. Let users retry a failed request from the same page.

## Template verification

- Make changes in the source directory for the selected UI. Verify that the template runs directly and that Scaffold generates a standalone project. Install dependencies from the committed lockfile, start the generated project's development server, and run a production build.
- Verify that fonts, images, icons, and JSON files resolve within the generated project. Each verification pass must cover at least the initial page load, navigation between pages, search, and preferences.
