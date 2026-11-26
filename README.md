# PBS | Practical Business Solutions

The public website for **PBS**, an independent, early-stage B2B digital
solutions team. Persian is the reference locale at the deployment root; English
is a real LTR page at `/en/`. The portfolio is a route pair at `/work/` and
`/en/work/`; the about page and four service pages extend the same bilingual
build. All pages are prerendered in the same static Astro build.

Production is served at **https://pbsmarketing.ir** (apex) from a static nginx
container on the PBS VPS, managed by **Coolify**. The custom domain is pinned in
`public/CNAME`; `astro.config.mjs` derives the absolute site URL and the root
base from it.

The site is deliberately static: no backend, CMS, database, analytics, remote
font service, third-party script or fake inquiry submission. Contact actions
open a verified external channel when one is configured, and show an honest
"details coming soon" state when it is not. The website is light-only: there is
no theme toggle, localStorage theme, dark stylesheet or automatic OS-dark
variant. The closing contact/footer and one small statement panel are deliberate
navy surfaces.

## Stack

- Astro `7.4.12`, static output
- TypeScript `5.9.3` with Astro's strict config
- Lucide icons via `@lucide/astro`, inlined at build time
- Self-hosted Vazirmatn (Persian) and Inter (English) variable WOFF2 fonts
- Native `<dialog>` for the mobile menu, native `<details>` for FAQ items
- Coolify-managed static container; GitHub Actions verification

No UI framework, CSS framework, hydration island, image CDN or runtime remote
asset is used.

## Routes

| Route | Locale | Direction | Source |
| --- | --- | --- | --- |
| `/` | `fa-IR` | RTL | `src/config/pbs/fa.ts` |
| `/en/` | `en` | LTR | `src/config/pbs/en.ts` |
| `/about/` | `fa-IR` | RTL | `src/config/pbs/about.ts` |
| `/en/about/` | `en` | LTR | `src/config/pbs/about.ts` |
| `/services/websites/` | `fa-IR` | RTL | `src/config/pbs/service-pages.ts` |
| `/en/services/websites/` | `en` | LTR | `src/config/pbs/service-pages.ts` |
| `/services/apps/` | `fa-IR` | RTL | `src/config/pbs/service-pages.ts` |
| `/en/services/apps/` | `en` | LTR | `src/config/pbs/service-pages.ts` |
| `/services/automation/` | `fa-IR` | RTL | `src/config/pbs/service-pages.ts` |
| `/en/services/automation/` | `en` | LTR | `src/config/pbs/service-pages.ts` |
| `/services/growth/` | `fa-IR` | RTL | `src/config/pbs/service-pages.ts` |
| `/en/services/growth/` | `en` | LTR | `src/config/pbs/service-pages.ts` |
| `/work/` | `fa-IR` | RTL | `src/config/pbs/work.ts` |
| `/en/work/` | `en` | LTR | `src/config/pbs/work.ts` |
| `/404.html` | `fa-IR` | RTL | `src/pages/404.astro` |
| `/sitemap.xml` | | | `src/pages/sitemap.xml.ts` |
| `/robots.txt` | | | `src/pages/robots.txt.ts` |

> **Release blocker:** the four public contact identifiers are intentionally
> empty because PBS has not supplied verified values. All four channels currently
> show a truthful non-clickable "details coming soon" state. Before a public
> launch, either fill [`src/config/pbs/contact.ts`](src/config/pbs/contact.ts)
> with verified values, rebuild and test the links, or explicitly accept the
> pending state. Do not substitute guessed handles or numbers.

## Requirements and commands

- Node.js `>=22.23.4` (the deploy workflow uses Node 24)
- npm `12.2.1` (declared in `packageManager`; the lockfile is committed)

```sh
npm ci
npm run dev          # local development
npm run check        # Astro + TypeScript diagnostics
npm run build        # production static build in dist/
npm run preview      # serve the production build
npm run verify       # npm run check && npm run build
```

Verify the production build and, optionally, the project-path compatibility
regression:

```sh
npm run verify                     # with public/CNAME: https://pbsmarketing.ir/
npm run preview                    # serve the production build at the root

# Compatibility regression only; rebuild production afterwards.
SITE_URL=https://imdanialrashidi.github.io BASE_PATH=/pbs-website/ npm run build
BASE_PATH=/pbs-website/ npm run preview
```

Open the URL printed by Astro. The preview command must receive the same
`BASE_PATH` as the build. After the project-path regression, run
`npm run verify` again so `dist/` contains the production-domain build.

## Project map

```text
src/
  config/
    pbs/
      fa.ts              Persian homepage copy, metadata and navigation
      en.ts              English homepage copy, metadata and navigation
      service-pages.ts   four service detail pages for both locales
      about.ts           about page copy for both locales
      work.ts            portfolio copy for both locales
      shared.ts          palette, shape, locale links, resolved contacts
      contact.ts         THE editable public contact identifiers
    site.ts              PBS locale, service, about and work-page registries
    types.ts             typed content and configuration contract
  lib/
    contact.ts           validated contact-link resolution
    format.ts            locale-aware number and year formatting
    language.ts          interface copy, direction, Open Graph locale
    navigation.ts        resolves authored navigation for the current page
    routes.ts            public page paths and locale alternates
    schema.ts            JSON-LD generated from visible page content
    sections.ts          page composition, anchors, dead-link checks
    theme.ts             theme tokens and font preload list
    fonts.ts             self-hosted font faces
    url.ts               base-aware href helpers
    client/menu.ts       mobile menu behaviour
    client/section-nav.ts current-section highlight
  components/
    layout/              Header, Footer, LanguageSwitch
    sections/            Hero, Definition, Services, Patterns, Features,
                         Reasons, Faq, Contact, SystemMap
    pages/               ServicePage, AboutPage and their route wrappers
    work/                WorkPage and project-card presentation
    seo/                 JsonLd
    ui/                  Button, Logo, Section, headings, breadcrumb and icons
  pages/
    index.astro          Persian homepage at the deployment root
    en/index.astro       English homepage at /en/
    about/               Persian about page
    en/about/            English about page
    services/            four Persian service detail pages
    en/services/         four English service detail pages
    work/index.astro     Persian portfolio at /work/
    en/work/index.astro  English portfolio at /en/work/
    404.astro            static not-found page
    sitemap.xml.ts       generated sitemap with hreflang alternates
    robots.txt.ts        generated robots file with the sitemap URL
  styles/global.css      shared reset, layout, header, footer and primitives
public/
  brand/                 owner-supplied PBS logo and brand library
  favicon.svg            PBS favicon
  favicon-32.png         small PNG favicon
  apple-touch-icon.png   PBS touch icon
  icon-192.png           manifest icon
  icon-512.png           manifest icon
  site.webmanifest       installable-site metadata
  og-image.png           1200 × 630 social preview
  CNAME                  production custom domain: pbsmarketing.ir
.github/workflows/deploy.yml
docs/PBS_Business_DNA.md
docs/PBS_Design_System.md
```

## Content and localization

The Persian and English homepages are separate typed content files. The
portfolio has its own content file for both locales. Edit them together; do not
translate word for word at the expense of clarity, and do not make a claim in one
locale that the other avoids. PBS facts live in the two briefs under `docs/`.

Key fields:

- `meta.locale` and `meta.direction` drive `<html lang>`/`dir` and locale
  formatting. `meta.path` drives the locale home route. Canonical URLs come from
  the built page path plus the deployment base.
- `localeLinks` publishes the two locales. `src/lib/routes.ts` maps a page key
  (`home`, `work`) to the equivalent path in each locale, so the language switch
  and `hreflang` agree.
- `navigation` can contain section entries and page entries. Section anchors are
  derived by `src/lib/sections.ts`; page entries resolve through
  `localePageHref()`. A fragment link without a rendered target fails the build.
- `patterns` is an illustrative scenario ledger and `reasons` describes working
  principles and capacity. Neither is a client case study or a claim of results.
  The portfolio is the only place for real, permitted project work.
- The hero uses an original conceptual scope map rendered as HTML and CSS. It
  shows the kinds of work PBS combines; it is not a dashboard, real project or
  performance claim.

### Portfolio policy

`src/config/pbs/work.ts` is intentionally empty in `projects` right now. While it
is empty:

- both portfolio routes render an honest publication state;
- both routes are `noindex, follow`;
- the sitemap excludes them;
- the header and footer still link to the page.

To publish a real project, add a `WorkProject` object with a title, summary,
problem, scope, outcome and optional client/year/cover/live URL. Use a cover
under `public/` only when the image belongs to the project and publication is
allowed. The page becomes indexable and enters the sitemap automatically when
the project is added to both locale portfolios. Never add a fictional project, invented screenshot
or client name without permission.

### Links and the deployment base

- Use `href()` for root-relative public assets and routes.
- Use `localeHref(site, target)` for any in-page fragment or config action.
  On `/en/`, `#contact` must resolve to `/en/#contact`, not the Persian root.
- Use `localePageHref(site, page)` for a page route in the current locale.
- Use `pagePath()` only for a path that may already carry the base.
- Keep canonical and `hreflang` URLs absolute and self-referential. The English
  canonical must never point at the Persian page.
- `src/lib/url.ts` and `src/lib/routes.ts` own these rules. Do not hardcode
  `/pbs-website/`.

## Configure the public contact channels

**One source of truth:** [`src/config/pbs/contact.ts`](src/config/pbs/contact.ts).
No phone number, handle or profile URL should appear anywhere else.

| Field | Expected value | Empty behaviour |
| --- | --- | --- |
| `whatsapp` | International number, digits only including country code, e.g. `989121234567` | Non-clickable "details coming soon" |
| `phone` | Number as it should read, e.g. `+98 21 1234 5678` | Non-clickable "details coming soon" |
| `telegram` | Full verified `https://` public profile URL | Non-clickable "details coming soon" |
| `bale` | Full verified `https://` public profile URL supplied by PBS | Non-clickable "details coming soon" |

Rules enforced by [`src/lib/contact.ts`](src/lib/contact.ts):

- WhatsApp builds `https://wa.me/<digits>` only from 8 to 15 digits.
- Phone builds `tel:` only from a valid number; the displayed value stays human-readable.
- Telegram and Bale accept an explicit `https:` URL only. The site does not guess
  Bale URL formats or invent handles.
- Messenger links open in a new tab with `noopener noreferrer`; phone links do not.
- Any invalid or empty value falls back to the pending state. There is no dead
  button, placeholder number or fake account.
- The main CTA scrolls to the contact section. When no channel is configured,
  that section states clearly that the official channels are being finalized.

There is no contact form, email endpoint, API or storage in the PBS site.

## SEO

- `src/pages/sitemap.xml.ts` generates the sitemap from `src/lib/routes.ts` and
  includes reciprocal `hreflang` links plus `x-default` for every indexable
  page. The portfolio is included only when both locale portfolios contain at
  least one real project.
- `src/pages/robots.txt.ts` generates `/robots.txt` with the absolute sitemap URL
  for the current deployment base. Production is at the origin root, so
  crawlers discover the sitemap normally; project-path builds are only a
  compatibility regression.
- `src/lib/schema.ts` generates JSON-LD from visible content: Organization,
  WebSite, WebPage, FAQPage on the homepage, Service plus BreadcrumbList on a
  service page, AboutPage plus BreadcrumbList on the about page, and breadcrumb
  plus ItemList on a published portfolio page. No ratings, prices or client
  claims are invented.
- Every indexable page has a self-referencing canonical. The portfolio is
  `noindex, follow` while empty.
- Titles and descriptions are specific to each page and stay within a useful
  search-result length. Headings follow one `h1` per page and a logical hierarchy.

### Search discoverability

Production uses the apex custom domain, so `robots.txt` and `sitemap.xml` are
served at the origin root and crawlers discover the sitemap normally. The
generated files contain absolute `https://pbsmarketing.ir/...` URLs derived from
`public/CNAME` (or `SITE_URL`).

After the first successful deployment, submit
`https://pbsmarketing.ir/sitemap.xml` in Google Search Console and Bing Webmaster
Tools.

A project-path build at `https://<owner>.github.io/<repo>/` still has the
origin-root `robots.txt` limitation. Use it only for compatibility testing, not
for the public launch.

## Brand assets

The owner-supplied PBS brand library is preserved under `public/brand/`. The
header and footer use two approved variants:

- `public/brand/Logo/pbs-logo-on-light.svg` in the light header and mobile menu.
  It is the PBS Navy wordmark with the cyan spark; intrinsic size `747 × 251`.
- `public/brand/Logo/pbs-logo-primary-dark.svg` in the footer. It is the
  transparent white wordmark with the cyan spark; intrinsic size `747 × 251`.
- `public/brand/Logo/pbs-logo-tagline-dark.svg` remains in the owner's library
  for dark brand surfaces outside this website.

The logo files are not redrawn, stretched, recoloured or colour-filtered. Each
locale config declares both `brand.logo` (light surfaces) and `brand.logoOnDark`
(the footer), and the `Logo` component preserves the intrinsic aspect ratio.

Public metadata and install icons use:

- `public/favicon.svg`, `public/favicon-32.png`, `public/apple-touch-icon.png`
- `public/icon-192.png`, `public/icon-512.png`, `public/site.webmanifest`
- `public/og-image.png` (1200 × 630), referenced as `meta.socialImage`

To replace a logo, update the file and the matching `brand.logo` or
`brand.logoOnDark` width/height in both locale configs. Keep the transparent
ratio; do not stretch it. To replace the social preview, update
`public/og-image.png` and keep the `1200 × 630` crop. The original brand files
also include the usage notes in `public/brand/web-usage-fa.md`.

## Fonts

PBS uses:

- **Vazirmatn** for Persian (Arabic + Latin coverage), OFL 1.1
- **Inter** for English (Latin variable subset), OFL 1.1

Both are local variable WOFF2 files in `src/assets/fonts/` with their full
licence texts in `src/assets/fonts/licenses/`. They are registered in
`src/lib/fonts.ts`; the active theme chooses one family per locale and preloads
only that file. There is no Google Fonts or CDN request at runtime.

Font provenance is recorded in [CREDITS.md](CREDITS.md). When changing a face,
add the WOFF2 and licence, register it, update the locale theme, and record it in
CREDITS.

## Design tokens and page sections

`src/config/pbs/shared.ts` owns the shared light palette, shape, content width
and spacing. `src/lib/theme.ts` emits one light theme (`color-scheme: only
light`). The contact section scopes semantic tokens for its intentional deep
surface; the footer does the same. There is no `paper` alternate palette, dark
token set or theme switch.

Current homepage order:

```text
hero → services → patterns → features → reasons → definition → faq → contact
```

The hero carries the offer and primary action; services explain the four
delivery families; patterns are illustrative scenarios; features is the single
four-stage process; reasons holds the working principles; definition is a
compact identity aside; FAQ and the deep contact/footer close the page.

The portfolio pages add a page hero, an honest empty or project state, a
publication standard and a closing contact band.

To add or remove a homepage section, follow the contract in `src/config/types.ts`
and `src/lib/sections.ts`, register it in `src/components/sections/index.ts`, and
add its navigation entry to both locale configs. A listed section without content
is dropped; a dead fragment link fails the build.

## Images and interaction

- The PBS public pages contain no stock photography. The hero scope map and
  portfolio empty state are original CSS compositions. A future project cover
  may be added only for real, permitted work.
- Icons are Lucide line icons rendered inline; no icon runtime dependency is
  shipped to the browser.
- The header is a sticky light surface with a responsive glass treatment and a
  solid `@supports` fallback. It is not a theme switch.
- The mobile menu uses a native `<dialog>`, traps focus, closes on Escape and
  restores focus. Without JavaScript, the button is hidden and a plain navigation
  fallback is shown.
- FAQ items use native `<details>` and need no JavaScript.
- Motion is limited to hover/focus transitions and the short mobile-menu entry.
  There are no scroll-driven reveals; content is never hidden behind an
  animation. Motion is disabled under `prefers-reduced-motion: reduce`.
- Interactive targets are at least 44 px in both axes where the layout allows,
  focus is visible, and contact links use safe external-link attributes.

## Deployment

Production is **https://pbsmarketing.ir** (apex), with **www** permanently
redirecting to the apex. It runs as a static nginx container on the ArvanCloud
VPS `185.226.119.68` and is managed by **Coolify** (project `PBS`, application
`pbs-web`). `public/CNAME` remains the build-time source of truth:
`astro.config.mjs` derives `site: "https://pbsmarketing.ir"` and `base: "/"`
from it. There is no server runtime.

### Topology

| Layer | What runs there |
| --- | --- |
| DNS | ArvanCloud zone; apex and `www` A records -> `185.226.119.68` |
| Edge | Coolify's Traefik: HTTP -> HTTPS, www -> apex, HTTP/2, HTTP/3, TLS |
| Origin | `Dockerfile`: Node 24 build stage, nginx 1.29 runtime on port 80 |
| Health | `GET /healthz` -> `200 ok`, checked by Coolify |
| Limits | 128 MB memory, 256 MB swap |
| Auto deploy | server-side poll of `main` every 60 s -> Coolify; the image build runs `npm run verify` |
| CI | `.github/workflows/verify.yml` runs `npm ci` and `npm run verify` |

The GitHub Pages workflow has been retired. `public/CNAME` is still used for
the canonical site URL, but the domain must not point at GitHub Pages.

### Deploy a change

```sh
git add .
git commit -m "..."
git push origin main
```

A systemd timer on the origin checks `main` every 60 seconds and queues a
Coolify deployment when the commit changes. Coolify clones the repository,
builds the image, runs `npm run verify` inside the build, starts the new
container, waits for `/healthz`, and retires the old one. The GitHub Actions
check runs in parallel. No manual command on the server is needed.

The poller exists because ArvanCloud's security group blocks inbound GitHub
webhook deliveries from most GitHub addresses. GitHub's own webhook can return
`502 failed to connect to host`; the outbound poll is reliable. The unit is
`pbs-autodeploy.timer`, the script is `/usr/local/sbin/pbs-autodeploy.sh`, and
the last deployed commit is stored in `/var/lib/pbs-autodeploy/last-sha`. The
deploy token is `/etc/pbs-autodeploy.token` (root-only, never in the repository).

Manual redeploy: Coolify -> PBS -> pbs-web -> Deploy. The application UUID is
`fl3nuechuacmtxtijqyvyfxs`. Do not put Coolify tokens or API secrets in the
repository.

### TLS and the ArvanCloud network boundary

The VPS sits behind ArvanCloud's `centralized_arCdnGroup` security group. It
accepts origin traffic from ArvanCloud CDN and Iranian networks but times out
from most US/EU addresses. As a result, Let's Encrypt HTTP-01 cannot reach port
80. A self-signed `pbsmarketing.ir` origin certificate is installed in Traefik
so ArvanCloud CDN can use **Full** (non-strict) origin TLS; until one of these
infrastructure changes is made, direct public HTTPS still shows a certificate
warning:

1. **Recommended:** enable ArvanCloud CDN for `pbsmarketing.ir` and
   `www.pbsmarketing.ir`. The edge terminates TLS with Arvan's managed
   certificate, caches the static site, and reaches the origin from its own
   network.
2. Open inbound `80/tcp` and `443/tcp` from `0.0.0.0/0` in the ArvanCloud
   security group. Traefik then completes HTTP-01 and obtains and renews a
   Let's Encrypt certificate automatically. This also makes the origin globally
   reachable.
3. With an ArvanCloud API key, issue a wildcard certificate over DNS-01
   (`pbsmarketing.ir`, `*.pbsmarketing.ir`) and install it in Traefik. This fixes
   HTTPS for the current network but does not remove the global-access limit.

The origin certificate lives in `/data/coolify/proxy/dynamic/certs/` and is
selected by Traefik for `pbsmarketing.ir` and `www.pbsmarketing.ir`. Do not
choose **Full (strict)** at the CDN for this self-signed origin; use **Full**
until a publicly trusted origin certificate is installed.

Do not claim HTTPS is complete until a normal client validates the certificate:

```sh
curl -sSI https://pbsmarketing.ir/
```

### DNS

| Type | Name | Value | Notes |
| --- | --- | --- | --- |
| `A` | `@` | `185.226.119.68` | required |
| `A` | `www` | `185.226.119.68` | Traefik redirects to the apex |

No apex `AAAA` record while the origin has no IPv6 address. Do not add a second
domain file or hardcode the host in components.

### What the container serves

`docker/nginx.conf` owns static delivery:

- HTML: `Cache-Control: no-cache` plus ETags.
- `/_astro/*`: one year; `/brand/*` and images: 30 days.
- gzip level 6 for HTML, CSS, JavaScript, JSON, XML and SVG.
- `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`,
  `Permissions-Policy` and one-year HSTS.
- Unknown paths return the static `404.html` with a 404 status.
- `/healthz` is an internal health endpoint, not linked from the site.

TLS, HTTP/2, HTTP/3 and the `www` redirect stay at Traefik.

### Build images

Docker Hub is filtered from this network. The image defaults to
`docker.iranserver.com/library/node:24-alpine` and
`docker.iranserver.com/library/nginx:1.29-alpine`; override the `NODE_IMAGE`
and `NGINX_IMAGE` build arguments elsewhere. Coolify also needs its helper
image locally before the first build:

```sh
docker pull docker.iranserver.com/coollabsio/coolify-helper:1.0.19
docker tag docker.iranserver.com/coollabsio/coolify-helper:1.0.19 \
  docker.io/coollabsio/coolify-helper:1.0.19
```

### Environment

No runtime environment variables are required. Do not add analytics, remote
fonts, third-party scripts, a chat widget or a form backend. The Coolify deploy
token is a root-only server setting, never a file in this repository.

### After a deploy

```sh
curl -sSI http://pbsmarketing.ir/ | head           # 301 to https
curl -sSI https://pbsmarketing.ir/ | head          # 200 with a valid certificate
curl -sS https://pbsmarketing.ir/robots.txt
curl -sS https://pbsmarketing.ir/sitemap.xml | head
```

### Release checklist

- [ ] `npm run verify` passes on the release commit.
- [ ] Coolify deployment finished and the container is `healthy`.
- [ ] `http://pbsmarketing.ir/` returns 301 to `https://pbsmarketing.ir/`.
- [ ] `https://pbsmarketing.ir/` has a valid certificate.
- [ ] `https://www.pbsmarketing.ir/...` returns 301 to the apex.
- [ ] `/_astro/*` answers with a one-year browser TTL.
- [ ] `robots.txt` and `sitemap.xml` reference `https://pbsmarketing.ir`.
- [ ] `pbs-autodeploy.timer` is active and a test push auto-deployed.
- [ ] The four contact identifiers are verified, or launch explicitly accepts
      the pending state.

### Compatibility regression

`astro.config.mjs` still supports `SITE_URL` / `BASE_PATH` project-path builds
for compatibility. That is not the production shape. After testing a subpath,
rerun `npm run verify` so `dist/` contains the production build.

## Verification

Start from the real scripts:

```sh
npm ci
npm run verify
SITE_URL=https://imdanialrashidi.github.io BASE_PATH=/pbs-website/ npm run build
BASE_PATH=/pbs-website/ npm run preview
npm run verify   # restore the production-domain build in dist/
```

Browser checks used for this site:

- 320, 360, 390, 768, 1024, 1120 and 1440 wide; check no horizontal overflow and
  that the headline, supporting line and primary CTA are visible in the first
  360 × 640 and 390 × 844 viewports.
- Persian RTL and English LTR: headings, navigation, footer and language switch
  mirror correctly.
- OS dark preference: the rendered page stays light (white canvas, light header)
  with no theme attributes or theme storage.
- No-JS: the plain navigation is usable, the menu trigger is hidden and FAQ
  details still open.
- Mobile menu open/close, Escape, focus containment/return and 44 px controls.
- FAQ keyboard operation and open/closed state.
- Language switch round-trip between `/` and `/en/`, between `/about/` and
  `/en/about/`, between each `/services/.../` pair, and between `/work/` and
  `/en/work/`, including locale-local anchors.
- Sticky-header anchor landing: no heading is hidden under the header after
  navigation.
- Contact channels: pending state with empty identifiers; safe links with
  verified identifiers (test in a throwaway build, then restore the empty
  config if the values are not ready).
- `prefers-reduced-motion: reduce` leaves all content visible.
- Production HTML at the custom-domain root: favicon, manifest, CSS, WOFF2, logo,
  canonical, `hreflang`, Open Graph, JSON-LD, sitemap, robots and the static 404
  all use `https://pbsmarketing.ir/`.

### Production checks

```sh
curl -sSI https://pbsmarketing.ir/ | grep -i -E '^server|^cache-control|^strict-transport-security'
asset=$(curl -sS https://pbsmarketing.ir/ | grep -o '/_astro/[^"]*\.css' | head -1)
curl -sSI "https://pbsmarketing.ir$asset" | grep -i '^cache-control'
curl -sS -o /dev/null -w 'http=%{http_code} version=%{http_version} total=%{time_total}s size=%{size_download}\n' \
  https://pbsmarketing.ir/
```

Expected: `server: nginx` (or `server: arvancloud` when the CDN is on), HTTP/2
or HTTP/3 negotiated, and a one-year `cache-control` on the hashed
`/_astro/*` asset. The origin enforces the security headers; verify them with
`curl -sSI`. Edge cache HITs only appear after ArvanCloud CDN is enabled.

Lighthouse lab results and field Core Web Vitals are not guaranteed by the build
itself. If you report them, use a production build and record the exact URL,
device and date. Do not report scores that were not actually captured.

## Delivery boundary

This repository does not commit, push, open a pull request, publish, or deploy.
Deployment is a separate, explicitly requested action.
