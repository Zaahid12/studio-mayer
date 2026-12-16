# Can Serena — Boutique Hotel Mallorca

Multilingual hospitality website for **Can Serena**, a 16th-century finca boutique hotel in Palma de Mallorca, built with Next.js App Router, TypeScript, Tailwind CSS, and `next-intl`.

## Overview

The application delivers an editorial, motion-driven web experience across three locales (`en`, `de`, `es`) with localized routing, interactive room and experience showcases, and an availability inquiry bar.

### Routes & Pages

All user-facing routes are localized under `/[locale]` (`en`, `de`, `es`):

- `/` — Landing page featuring the hero banner, booking inquiry widget, hotel story, rooms preview, Mallorca highlights, and curated experiences
- `/rooms` — Rooms & Suites showcase (Garden Room, Terrace Suite, Master Suite)
- `/wellness` — Wellness & Spa treatments and sanctuary details
- `/dining` — Farm-to-table Mediterranean dining and culinary offerings
- `/experiences` — Curated island excursions and activities
- `/contact` — Location details and contact page

## Tech Stack

- **Framework:** Next.js 16 (`output: 'standalone'`) & React 19
- **Language:** TypeScript 5
- **Styling:** Tailwind CSS 4 with custom `@theme` tokens (`sand`, `olive`, `terracotta`, `sea`) and `Cormorant Garamond` / `Inter` typography
- **Animations & Scroll:** Framer Motion, GSAP, SplitType, and Lenis smooth scrolling
- **Internationalization:** `next-intl` (`en`, `de`, `es`)
- **SEO & Metadata:** Schema.org `Hotel` JSON-LD, dynamic `sitemap.ts` and `robots.ts`, localized Open Graph & alternate language tags

## Project Structure

```text
├── messages/               # Locale translation bundles (en.json, de.json, es.json)
├── public/                 # Static assets, icons, and Open Graph imagery
├── src/
│   ├── app/
│   │   ├── [locale]/       # Localized pages and locale layout
│   │   ├── globals.css     # Tailwind v4 theme variables and utility styles
│   │   ├── layout.tsx      # Root layout, fonts, and Hotel JSON-LD
│   │   ├── robots.ts       # Robots configuration
│   │   └── sitemap.ts      # Localized XML sitemap generator
│   ├── components/
│   │   ├── layout/         # Navigation and Footer
│   │   ├── sections/       # Hero, BookingWidget, About, Rooms, Mallorca, Experiences
│   │   └── ui/             # Preloader, SmoothScroll, CursorTrail, NoiseOverlay, TiltCard
│   ├── i18n/               # Locale config, routing, navigation helpers, request loader
│   └── middleware.ts       # next-intl locale middleware
├── Dockerfile              # Multi-stage Node 22 Alpine production build
└── next.config.ts          # Next.js and next-intl configuration
```

## Getting Started

### Prerequisites

- Node.js 20+ (Node 22 recommended)
- `pnpm` or `npm`

### Local Development

```bash
git clone https://github.com/Zaahid12/studio-mayer.git
cd studio-mayer
pnpm install
cp .env.example .env.local
pnpm dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

### Scripts

- `pnpm dev` — Start the development server
- `pnpm build` — Build the production standalone bundle
- `pnpm start` — Start the production server
- `pnpm lint` — Run ESLint

### Docker

Build and run the production container using the included multi-stage `Dockerfile`:

```bash
docker build -t studio-mayer .
docker run -p 3000:3000 studio-mayer
```

## Environment Variables

See `.env.example` for available configuration:

- `NEXT_PUBLIC_SITE_URL` — Base site URL (defaults to `http://localhost:3000` locally)
- `NEXT_PUBLIC_UMAMI_URL` / `NEXT_PUBLIC_UMAMI_WEBSITE_ID` — Optional Umami analytics

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.
