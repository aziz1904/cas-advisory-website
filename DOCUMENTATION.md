# CAS Advisory Website - Technical Documentation

## 🏗️ Architecture Overview

This website is built using **Astro's Static Site Generation (SSG)** approach, creating a fast, SEO-friendly, and accessible website for CAS Advisory and CSCX.AI.

### Core Technologies
- **Astro 4.x:** Modern static site generator
- **TailwindCSS 4.x:** Utility-first CSS framework
- **TypeScript:** Type-safe JavaScript
- **Content Collections:** Markdown-based content management

## 📋 Component Documentation

### Layout Components

#### `src/layouts/Layout.astro`
**Purpose:** Global page wrapper with SEO, accessibility, and styling setup.

**Key Features:**
- SEO meta tags from props
- Schema.org JSON-LD structured data
- Accessibility skip link
- Global CSS imports

**Props:**
```typescript
interface Props {
  title: string;        // Page title
  description: string;  // Meta description
  keywords?: string[];  // SEO keywords array
}
```

**Usage:**
```astro
<Layout 
  title="Page Title"
  description="Page description"
  keywords={["keyword1", "keyword2"]}
>
  <slot />
</Layout>
```

#### `src/components/Header.astro`
**Purpose:** Sticky navigation with responsive mobile menu and CTA buttons.

**Features:**
- Responsive navigation (desktop/mobile)
- Sticky positioning
- Accessibility-compliant focus states
- Mobile hamburger menu with JavaScript toggle

**Navigation Items:**
- Home, About, AI Advisory, CSCX.AI, Speaking & Research, Contact

**CTA Buttons:**
- "Book Free Assessment" → `/contact`
- "Join CSCX.AI Waitlist" → `/cscx#waitlist`

#### `src/components/Footer.astro`
**Purpose:** Simple footer with copyright and contact links.

**Content:**
- Copyright notice
- Email link
- LinkedIn profile link

### Content Components

#### `src/components/Hero.astro`
**Purpose:** Reusable hero section for page headers.

**Props:**
```typescript
interface Props {
  title: string;           // Main heading
  subtitle?: string;       // Optional subheading
  cta?: {                 // Optional call-to-action
    text: string;
    href: string;
  };
}
```

#### `src/components/Section.astro`
**Purpose:** Content wrapper with consistent spacing and typography.

**Features:**
- Responsive padding
- Prose styling for markdown content
- Maximum width container

#### `src/components/CTA.astro`
**Purpose:** Call-to-action sections with primary/secondary buttons.

**Props:**
```typescript
interface Props {
  title: string;
  description?: string;
  primaryButton: {
    text: string;
    href: string;
  };
  secondaryButton?: {
    text: string;
    href: string;
  };
}
```

## 📄 Content Management System

### Content Collections Setup

#### `src/content/config.ts`
Defines the schema for page content:

```typescript
import { defineCollection, z } from 'astro:content';

const pages = defineCollection({
  type: 'content',
  schema: z.object({
    title: z.string(),
    description: z.string(),
    keywords: z.array(z.string()).optional(),
  }),
});

export const collections = { pages };
```

### Content Structure

Each markdown file in `src/content/pages/` follows this format:

```markdown
---
title: "SEO-optimized page title"
description: "Meta description for search engines"
keywords: ["keyword1", "keyword2", "keyword3"]
---

# Page Content

Markdown content here...
```

### SEO Configuration

#### `src/data/seo.json`
Centralized SEO metadata:

```json
{
  "site": {
    "title": "Global site title",
    "description": "Global site description",
    "keywords": ["global", "keywords"]
  },
  "pages": {
    "/": {
      "title": "Page-specific title",
      "description": "Page-specific description",
      "keywords": ["page", "keywords"]
    }
  }
}
```

## 🎨 Styling System

### TailwindCSS Configuration

#### `src/styles/global.css`
Global styles and TailwindCSS imports:

```css
@import "tailwindcss";

/* Custom Properties */
html {
  font-size: 18px;           /* Base font size */
  line-height: 1.6;          /* Line height */
}

/* Typography Scale */
h1 {
  font-size: clamp(2.2rem, 5vw, 3.2rem);  /* Responsive heading */
}

/* Prose Styling for Markdown */
.prose {
  color: #ffffff;            /* White text */
  max-width: none;           /* Full width */
}

/* Accessibility */
.focus\:ring-2:focus {
  box-shadow: 0 0 0 2px rgba(255, 255, 255, 0.5);
}
```

### Design Tokens

#### Colors
```css
--color-bg: #000000;       /* Pure black background */
--color-text: #ffffff;     /* White text */
--color-gray-300: #d1d5db; /* Light gray */
--color-gray-800: #1f2937; /* Dark gray */
```

#### Typography
```css
--font-base: 18px;         /* Base font size */
--line-height: 1.6;        /* Line height */
--font-family: system-ui, -apple-system, sans-serif;
```

#### Spacing
```css
--spacing-4: 1rem;         /* 16px */
--spacing-8: 2rem;         /* 32px */
--spacing-16: 4rem;        /* 64px */
--spacing-20: 5rem;        /* 80px */
```

## 🔧 Page Generation

### Route Structure

Each page in `src/pages/` follows this pattern:

```astro
---
import Layout from '../layouts/Layout.astro';
import Section from '../components/Section.astro';
import CTA from '../components/CTA.astro';
import { getEntry } from 'astro:content';

// Load content from markdown file
const page = await getEntry('pages', 'filename');
const { Content } = await page.render();
---

<Layout 
  title={page.data.title}
  description={page.data.description}
  keywords={page.data.keywords}
>
  <Section>
    <Content />
  </Section>
  
  <CTA 
    title="Call to Action Title"
    primaryButton={{
      text: "Primary Action",
      href: "/contact"
    }}
  />
</Layout>
```

### Dynamic Sitemap

#### `src/pages/sitemap.xml.ts`
Generates XML sitemap automatically:

```typescript
export async function GET() {
  const pages = [
    { url: '/', lastmod: '2025-01-01' },
    { url: '/about', lastmod: '2025-01-01' },
    // ... other pages
  ];

  const sitemap = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${pages.map(page => `  <url>
    <loc>https://casadvisory.ai${page.url}</loc>
    <lastmod>${page.lastmod}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>${page.url === '/' ? '1.0' : '0.8'}</priority>
  </url>`).join('\n')}
</urlset>`;

  return new Response(sitemap, {
    headers: { 'Content-Type': 'application/xml' }
  });
}
```

## 🚀 Build Process

### Development Workflow

1. **Content Updates:** Edit markdown files in `src/content/pages/`
2. **Styling:** Modify TailwindCSS classes or global CSS
3. **Components:** Update Astro components for functionality
4. **SEO:** Adjust metadata in `src/data/seo.json`

### Production Build

```bash
npm run build
```

**Build Output:**
- Static HTML files in `dist/`
- Optimized CSS bundle
- Compressed assets
- Generated sitemap.xml

### Performance Optimizations

1. **Static Generation:** All pages pre-rendered at build time
2. **CSS Purging:** TailwindCSS removes unused styles
3. **Asset Optimization:** Images and fonts optimized
4. **Minimal JavaScript:** Only essential JS included

## 🔒 Security & Accessibility

### Security Features
- **Static Files Only:** No server-side vulnerabilities
- **Content Security Policy Ready:** Easy to implement CSP headers
- **HTTPS Enforced:** Via CloudFront configuration

### Accessibility Compliance

#### WCAG 2.1 AA Features
- **Keyboard Navigation:** All interactive elements accessible
- **Focus Indicators:** Visible focus states on all controls
- **Color Contrast:** 4.5:1 ratio minimum (white on black)
- **Skip Links:** "Skip to content" for screen readers
- **Semantic HTML:** Proper heading hierarchy and landmarks

#### Implementation Details
```astro
<!-- Skip Link -->
<a href="#main" class="sr-only focus:not-sr-only">
  Skip to content
</a>

<!-- Focus States -->
<button class="focus:outline-none focus:ring-2 focus:ring-white">
  Button Text
</button>

<!-- Semantic Structure -->
<main id="main">
  <h1>Page Title</h1>
  <section>
    <h2>Section Title</h2>
  </section>
</main>
```

## 📊 Performance Metrics

### Target Metrics
- **Lighthouse Performance:** 100/100
- **First Contentful Paint:** < 1.5s
- **Largest Contentful Paint:** < 2.5s
- **Cumulative Layout Shift:** < 0.1
- **Bundle Size:** < 50KB (excluding images)

### Optimization Techniques
1. **Critical CSS Inlining:** Above-the-fold styles inlined
2. **Font Loading:** System fonts for instant rendering
3. **Image Optimization:** WebP format with fallbacks
4. **Code Splitting:** Minimal JavaScript bundles

## 🔄 Maintenance

### Regular Updates
- **Dependencies:** Monthly security updates
- **Content:** Update markdown files as needed
- **SEO:** Monitor and adjust metadata
- **Performance:** Regular Lighthouse audits

### Monitoring
- **Analytics:** Google Analytics 4 ready
- **Error Tracking:** Sentry integration possible
- **Performance:** Core Web Vitals monitoring
- **Uptime:** CloudWatch or external monitoring

## 🤝 Contributing

### Code Standards
- **TypeScript:** Strict mode enabled
- **Formatting:** Prettier configuration
- **Linting:** ESLint with Astro rules
- **Commits:** Conventional commit messages

### Development Setup
```bash
git clone <repository>
cd cas-advisory-website
npm install
npm run dev
```

### Pull Request Process
1. Create feature branch
2. Make changes with tests
3. Update documentation
4. Submit PR with description
5. Code review and merge
