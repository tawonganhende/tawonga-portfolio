# TDS Design System Migration Plan

Migration is intentionally separate from creating the shared library. No production application has been automatically modified.

## Principles

- Keep client-owned corporate identities intact.
- Preserve public URLs, stored data, authentication rules and existing workflows.
- Make changes one product and component at a time; ship behind the product's established release/rollback controls.
- Keep each product on a pinned design-system release and record intentional deviations.

## Suggested order

1. **Foundation approval:** review proposed semantic light/dark and status colors, icon guidance, typography roles and the 0.x component API. Resolve decisions in the design-system source before product adoption.
2. **TDS portfolio/docs:** optional pilot of token CSS and a small set of non-functional examples; do not change production styling as part of this phase.
3. **TDS Learning:** pilot input, status, loading, empty, table and navigation patterns on a test deployment; verify student/teacher workflows, keyboard/screen-reader behavior and narrow layouts.
4. **SurveyPro and business tools:** pilot form, validation, asynchronous save, progress, confirmation, table/filter and error-recovery states using test accounts and non-production data.
5. **TDS Business / future products:** adopt the package at project creation. Flutter apps should use `ThemeMode.system` by default and retain native routing, safe areas and keyboard behavior.
6. **Legacy cleanup (separate decision):** inventory the older church/Hesed and storefront styles; never migrate or recolor client-owned content without its owner’s direction.

## Per-product migration checklist

- Confirm product owner, deployment target, supported browsers/devices and rollback plan.
- Record current color, typography, spacing and interaction baselines.
- Select an exact design-system version; do not link production to a moving branch.
- Map only semantic roles; leave product-specific brand identity intact.
- Verify public URLs, authentication, user roles, forms, persistence, asynchronous errors and stored records are unchanged.
- Test light and dark themes, tables/charts, validation/status pairs, keyboard-only use, screen readers, text scaling, reduced motion and responsive layouts.
- Run product tests, accessibility checks and owner acceptance before release.
- Record intentional product deviations and their rationale.

## Not included in this migration

No product HTML/CSS/JavaScript, authentication, URLs, backend, Google Apps Script deployment or production data is changed by the design-system implementation.
