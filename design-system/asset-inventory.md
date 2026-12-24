# TDS Design-System Asset Inventory

## Reusable brand candidates

| Asset | Observed format/content | Usage and recommendation |
|---|---|---|
| `images/tawonga-favicon.svg` | 64×64 SVG; rounded `#123F8C` tile and white T monogram | **Current TDS mark candidate.** Linked by the current home, Learning, Business Solutions and SurveyPro shell. Reuse for app icon/favicon context; request/define full lockup variants separately if required. |
| Current HTML wordmark | Text `Tawonga` plus `Digital Solutions` set in `css/studio.css` | **Current website wordmark treatment.** It is HTML/CSS, not a standalone logo file. The serif brand name is 22px (18px at the narrow breakpoint); the small sans subtitle is uppercase, 8px, bold and letter-spaced. |
| `images/linkedin-banner-optimized.jpg` | Raster profile/banner image | Used as profile/social imagery, not a scalable logo. Keep for profile/marketing contexts only. |
| `images/portfolio/*.png` | Project screenshot images | Portfolio imagery; not general-purpose product UI assets. |

## Legacy or ambiguous logo files

| Asset | Notes |
|---|---|
| `images/logo.svg` | 1246×325 SVG with an embedded raster image; the source identifies an `AFM-LOGO` layer. Referenced by older Hesed/Church pages, login/dashboard pages and the style-guide page. **Do not assume it is the current TDS logo.** |
| `images/logo.png`, `images/logo-transparent.png`, `images/logo-new.png`, `images/images/logo.jpg`, root `tawonga_logo.png` | Present in the repository, but no current TDS page reference was found in the inspected HTML/CSS/JS. Verify ownership, contents and licensing before reuse. |
| Root PNG favicons and `images/favicon/*` variants | Multiple standard/transparent favicon, Apple touch and Android icon files are present. They are separate exports/sets; verify that artwork and padding match the current SVG mark before adopting them for products. |

The current site links `images/tawonga-favicon.svg`. The root `site.webmanifest` references root Android PNGs but declares white `theme_color` and `background_color`; `images/favicon/site.webmanifest` references a different transparent PNG set. Treat these as multiple existing variants, not a single reconciled export set.

## SVG icon inventory

No general-purpose icon package is referenced by the current TDS pages. These checked-in SVG files are reusable only after confirming style/brand fit:

- Utility icons: `images/icons/icon-arrow-left.svg`, `icon-arrow-right.svg`, `icon-calendar.svg`, `icon-location.svg`, `icon-quote.svg`, `icon-time.svg`.
- Social icons: `images/icons/social/icon-email.svg`, `icon-facebook.svg`, `icon-instagram.svg`, `icon-twitter.svg`, `icon-youtube.svg`.
- Podcast icons: `images/icons/podcast/icon-apple.svg`, `icon-facebook.svg`, `icon-podcast.svg`, `icon-soundcloud.svg`, `icon-spotify.svg`, `icon-youtube.svg`.
- The older `css/main.css` references these sets for Hesed site sections; this does not establish them as the standard icon family for TDS products.
- The current home page also contains an inline SVG WhatsApp mark and uses Unicode arrow glyphs (`↗`, `→`, `↓`) in links.

**Recommendation:** select or create one consistent icon family for product UI, record default size/stroke/fill and accessible naming rules, and avoid mixing legacy social glyphs with app-control icons.

## Fonts

- No `.woff`, `.woff2`, `.ttf`, `.otf` or `.eot` font assets were found in the repository.
- Current TDS pages use system stacks: `Arial, sans-serif` and `Georgia, "Times New Roman", serif`.
- `css/base.css` imports Montserrat, Open Sans and Lora from Google Fonts for the older Hesed template.
- `css/storefront.css` declares Playfair Display and DM Sans, but no local font files are present; confirm whether the external font is loaded in that isolated product before relying on it.
- Font licensing and delivery should be evaluated before adding bundled fonts to future products.

## Inventory boundaries

The repository also includes editorial photos, avatars, event/gallery images, a background texture, favicon exports and portfolio screenshots. These are content/media rather than shared UI tokens; inspect the specific file and confirm rights, crop and intended product context before reuse. This inventory does not copy, rename or modify any source asset.
