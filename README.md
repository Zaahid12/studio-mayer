# Can Serena — Boutique Hotel Template

> A premium boutique hotel website template with video hero, booking widget, multi-language support, and elegant Mediterranean design. Perfect for luxury hotels, resorts, and hospitality brands.

![Next.js](https://img.shields.io/badge/Next.js-16.1-black?style=flat-square&logo=next.js)
![React](https://img.shields.io/badge/React-19-61DAFB?style=flat-square&logo=react)
![TypeScript](https://img.shields.io/badge/TypeScript-5.x-3178C6?style=flat-square&logo=typescript)
![Tailwind CSS](https://img.shields.io/badge/Tailwind-4.0-06B6D4?style=flat-square&logo=tailwindcss)

---

## Features

### Core Features

- **Next.js 16** — App Router with Turbopack
- **Internationalization** — EN, DE, ES with next-intl
- **Tailwind CSS 4** — Custom Mediterranean design system
- **Framer Motion** — Smooth animations throughout
- **Responsive Design** — Mobile-first approach

### Hotel Features

- **Video Hero** — Full-screen video background with overlay
- **Booking Widget** — Guest/room configuration
- **Room Showcase** — Three room types with galleries
- **Dining Section** — Restaurant highlights
- **Spa & Wellness** — Treatment menus and facilities
- **Experiences** — Curated activities
- **SEO Optimized** — Meta tags per language

---

## Pages

| Page | Route | Description |
|------|-------|-------------|
| Homepage | `/[locale]` | Video hero, booking, rooms preview, dining, experiences |
| Rooms & Suites | `/[locale]/rooms` | Three room categories with galleries |
| Wellness & Spa | `/[locale]/wellness` | Treatments, facilities, booking CTA |
| Dining | `/[locale]/dining` | Three restaurants with menus |
| Experiences | `/[locale]/experiences` | Curated activities and adventures |
| Contact | `/[locale]/contact` | Contact form and information |

---

## Quick Start

### Prerequisites

- Node.js 20.x or higher
- pnpm (recommended)

### Installation

```bash
# Install dependencies
pnpm install

# Start development server
pnpm dev

# Build for production
pnpm build

# Start production server
pnpm start
```

Open [http://localhost:3000](http://localhost:3000) to view the site.

---

## Project Structure

```
src/
├── app/
│   ├── [locale]/              # Internationalized routes
│   │   ├── page.tsx           # Homepage
│   │   ├── layout.tsx         # Locale layout with SEO
│   │   ├── rooms/             # Rooms & Suites
│   │   │   └── page.tsx
│   │   ├── wellness/          # Spa & Wellness
│   │   │   └── page.tsx
│   │   ├── dining/            # Dining & Restaurants
│   │   │   └── page.tsx
│   │   ├── experiences/       # Activities
│   │   │   └── page.tsx
│   │   └── contact/           # Contact
│   │       └── page.tsx
│   └── globals.css            # Global styles
├── components/
│   ├── layout/
│   │   ├── Navigation.tsx     # Header with locale switcher
│   │   └── Footer.tsx         # Site footer
│   ├── sections/
│   │   ├── Hero.tsx           # Video hero with booking
│   │   ├── BookingWidget.tsx  # Date/guest selector
│   │   ├── About.tsx          # Hotel introduction
│   │   ├── Rooms.tsx          # Room preview grid
│   │   ├── Mallorca.tsx       # Location showcase
│   │   └── Experiences.tsx    # Activity cards
│   └── ui/
│       ├── Button.tsx
│       ├── Card.tsx
│       └── Container.tsx
├── i18n/                      # Internationalization config
│   ├── request.ts
│   └── routing.ts
└── messages/                  # Translations
    ├── en.json
    ├── de.json
    └── es.json
```

---

## Design System

### Color Palette

Inspired by Mediterranean landscapes:

```css
:root {
  /* Sand - Warm neutrals */
  --sand-50: #faf9f6;
  --sand-100: #f5f3ef;
  --sand-200: #e8e4dc;
  --sand-300: #d4cfc3;

  /* Olive - Nature greens */
  --olive-500: #6b7c5e;
  --olive-600: #5a6b4d;
  --olive-700: #4a5a3d;

  /* Terracotta - Earth tones */
  --terracotta-400: #c4a574;
  --terracotta-500: #b8956a;

  /* Sea - Coastal blues */
  --sea-400: #7ba3b3;
  --sea-500: #5a8a9c;
}
```

### Typography

```tsx
// Headings - Elegant serif
fontFamily: 'Cormorant Garamond', serif

// Body - Clean sans-serif
fontFamily: 'Inter', sans-serif
```

### Tailwind Config

```js
module.exports = {
  theme: {
    extend: {
      colors: {
        sand: { 50: '#faf9f6', 100: '#f5f3ef', 200: '#e8e4dc' },
        olive: { 500: '#6b7c5e', 600: '#5a6b4d', 700: '#4a5a3d' },
        terracotta: { 400: '#c4a574', 500: '#b8956a' },
        sea: { 400: '#7ba3b3', 500: '#5a8a9c' },
      },
      fontFamily: {
        display: ['Cormorant Garamond', 'serif'],
        body: ['Inter', 'sans-serif'],
      }
    }
  }
}
```

---

## Internationalization

### Supported Languages

| Code | Language | Status |
|------|----------|--------|
| `en` | English | Default |
| `de` | German | ✓ |
| `es` | Spanish | ✓ |

### Adding a Language

1. Create translation file:
```bash
cp messages/en.json messages/fr.json
```

2. Update routing config:
```typescript
// i18n/routing.ts
export const locales = ['en', 'de', 'es', 'fr'] as const;
```

3. Translate content:
```json
// messages/fr.json
{
  "hero": {
    "title": "Bienvenue à Can Serena",
    "subtitle": "Votre refuge méditerranéen"
  }
}
```

### Using Translations

```tsx
import { useTranslations } from 'next-intl';

export default function Hero() {
  const t = useTranslations('hero');

  return <h1>{t('title')}</h1>;
}
```

---

## Components

### BookingWidget

```tsx
import BookingWidget from '@/components/sections/BookingWidget';

<BookingWidget
  checkIn={new Date()}
  checkOut={new Date()}
  guests={2}
  rooms={1}
  onSearch={(data) => console.log(data)}
/>
```

### Hero with Video

```tsx
import Hero from '@/components/sections/Hero';

<Hero
  videoSrc="/videos/hotel-hero.mp4"
  fallbackImage="/images/hero-fallback.jpg"
  title={t('hero.title')}
  subtitle={t('hero.subtitle')}
/>
```

### Room Card

```tsx
import RoomCard from '@/components/ui/RoomCard';

<RoomCard
  name="Deluxe Suite"
  description="Spacious suite with sea view"
  size="45 m²"
  guests={2}
  price="€350"
  image="/rooms/deluxe-suite.jpg"
  href="/rooms/deluxe-suite"
/>
```

---

## Customization

### Branding

Update brand name in translations:

```json
// messages/en.json
{
  "brand": {
    "name": "Your Hotel Name",
    "tagline": "Your Tagline Here"
  }
}
```

### Images

Replace images in `/public/`:

```
public/
├── videos/
│   └── hero.mp4          # 1920x1080, max 10MB
├── rooms/
│   ├── junior-suite.jpg  # 1200x800
│   ├── deluxe-suite.jpg
│   └── grand-suite.jpg
├── dining/
│   ├── restaurant-1.jpg
│   ├── restaurant-2.jpg
│   └── restaurant-3.jpg
├── wellness/
│   ├── spa.jpg
│   └── pool.jpg
└── experiences/
    ├── yacht.jpg
    ├── wine-tasting.jpg
    └── hiking.jpg
```

### Room Types

Edit room data in components or create a data file:

```typescript
// lib/rooms.ts
export const rooms = [
  {
    id: 'junior-suite',
    name: 'Junior Suite',
    size: '35 m²',
    guests: 2,
    price: 250,
    amenities: ['King bed', 'Garden view', 'Rain shower'],
  },
  // ...
];
```

---

## Deployment

### Docker

```bash
# Build image
docker build -t can-serena-hotel .

# Run container
docker run -p 3000:3000 can-serena-hotel
```

### Vercel

```bash
vercel deploy
```

### Environment Variables

```env
# Optional: Booking system integration
NEXT_PUBLIC_BOOKING_URL=https://your-booking-system.com

# Optional: Analytics
NEXT_PUBLIC_GA_ID=G-XXXXXXXXXX
```

---

## Performance

### Optimizations

- **Video:** Compressed MP4, lazy loading
- **Images:** Next.js Image with AVIF/WebP
- **Fonts:** next/font with display: swap
- **Animations:** Framer Motion with reduced motion support

### Target Scores

| Metric | Target |
|--------|--------|
| Performance | 85+ |
| Accessibility | 95+ |
| Best Practices | 100 |
| SEO | 100 |

---

## Use Cases

- Boutique hotels
- Luxury resorts
- Beach hotels
- Wellness retreats
- Villa rentals
- Bed & breakfasts
- Hospitality brands

---

## Browser Support

- Chrome/Edge 90+
- Firefox 90+
- Safari 14+
- Mobile browsers

---

## License

This template is provided for commercial use. Replace all placeholder content with your own material.

---

**Premium boutique hotel template with Mediterranean elegance.**
