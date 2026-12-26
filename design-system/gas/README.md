# Google Apps Script HTML Service

The `gas/` folder is a reference integration. It does not create or deploy an Apps Script project and is not connected to production data.

## Install in a bound or standalone Apps Script project

1. Copy `Code.gs` and `index.html` into the Apps Script project.
2. Create three HTML files named `TdsTokensCss`, `TdsComponentsCss` and `TdsComponentsJs`.
3. Copy the contents of `../web/tds-tokens.css` into a `<style>` element in `TdsTokensCss`.
4. Copy the contents of `../web/tds-components.css` into a `<style>` element in `TdsComponentsCss`.
5. Copy the contents of `../web/tds-components.js` into a `<script>` element in `TdsComponentsJs`.
6. Deploy only through the owning application’s normal review and release process. Review authorization scopes and data access separately.

Apps Script HTML templates do not serve local repository paths as web assets. Inline the version-pinned generated assets in the named include files, or establish a reviewed static asset hosting policy. Avoid remote CDNs and third-party runtime dependencies for these small components.

## Asynchronous server operations

`TDSDesignSystem.runAppsScript(name, ...args)` returns a Promise backed by `google.script.run.withSuccessHandler` and `withFailureHandler`. Use `try/catch/finally` at the call site to update the visible status, surface failures, and restore the button state. Never treat a server failure as a success-shaped empty result. Apply authorization checks, input validation, concurrency control and data isolation on the server; a hidden button is not a security control.

`gas/Code.gs` contains a harmless reference method. Replace it with a real server method only in an explicitly authorized application and test it with non-production data first.
