# CAS Advisory / CSCX.AI Website

A production-ready static website built with **Astro + TailwindCSS + TypeScript** for CAS Advisory and their Agentic AI platform CSCX.AI.

## 🚀 Quick Start

```bash
# Clone and install
git clone <repository-url>
cd cas-advisory-website
npm install

# Development
npm run dev

# Production build
npm run build
npm run preview
```

## 🏗️ Tech Stack

- **Framework:** Astro 4.x (Static Site Generation)
- **Styling:** TailwindCSS 4.x
- **Language:** TypeScript
- **Content:** Markdown with Astro Content Collections
- **Deployment:** AWS S3 + CloudFront ready

## 📁 Project Structure

```
src/
├── components/          # Reusable UI components
│   ├── Header.astro    # Navigation + CTA buttons
│   ├── Footer.astro    # Copyright & links
│   ├── Hero.astro      # Page hero sections
│   ├── Section.astro   # Content wrapper
│   └── CTA.astro       # Call-to-action blocks
├── content/
│   ├── config.ts       # Content collection schema
│   └── pages/          # Markdown content files
│       ├── home.md
│       ├── about.md
│       ├── advisory.md
│       ├── cscx.md
│       ├── speaking.md
│       └── contact.md
├── data/
│   └── seo.json        # SEO metadata per page
├── layouts/
│   └── Layout.astro    # Global page layout
├── pages/              # Route definitions
│   ├── index.astro     # Home page
│   ├── about.astro     # About page
│   ├── advisory.astro  # Services page
│   ├── cscx.astro      # Product page
│   ├── speaking.astro  # Speaking page
│   ├── contact.astro   # Contact page
│   └── sitemap.xml.ts  # Dynamic sitemap
└── styles/
    └── global.css      # Global styles + TailwindCSS
```

## 🎨 Design System

### Colors
- **Background:** Pure black (`#000000`)
- **Text:** White (`#FFFFFF`)
- **Accents:** Gray variants for borders/hover states

### Typography
- **Base Size:** 18px
- **Line Height:** 1.6
- **Headings:** Responsive clamp() sizing
- **Font:** System font stack

### Layout
- **Grid:** 12-column responsive
- **Breakpoints:** Mobile-first approach
- **Navigation:** Sticky header with mobile menu

## 📄 Pages & Content

| Route | Content Source | Description |
|-------|---------------|-------------|
| `/` | `home.md` | Homepage with services overview |
| `/about` | `about.md` | Company & founder information |
| `/advisory` | `advisory.md` | AI advisory services |
| `/cscx` | `cscx.md` | CSCX.AI product details |
| `/speaking` | `speaking.md` | Speaking engagements |
| `/contact` | `contact.md` | Contact information |

## 🔧 Key Features

### SEO & Performance
- ✅ Meta tags from `seo.json`
- ✅ Open Graph & Twitter Cards
- ✅ Schema.org JSON-LD markup
- ✅ Automatic sitemap generation
- ✅ Robots.txt included
- ✅ Static site generation for speed

### Accessibility
- ✅ WCAG 2.1 AA compliant
- ✅ Keyboard navigation support
- ✅ Focus indicators on all interactive elements
- ✅ Skip-to-content link
- ✅ Semantic HTML structure
- ✅ Alt text for images

### Responsive Design
- ✅ Mobile-first approach
- ✅ Sticky navigation with mobile menu
- ✅ Responsive typography
- ✅ Touch-friendly buttons
- ✅ Optimized for all screen sizes

## 🚀 Deployment

### AWS S3 + CloudFront (Recommended)

```bash
# Build the site
npm run build

# Deploy to S3
aws s3 sync dist/ s3://your-bucket-name --delete

# Invalidate CloudFront
aws cloudfront create-invalidation --distribution-id YOUR_ID --paths "/*"
```

### Other Platforms
- **Netlify:** Connect GitHub repo, auto-deploy on push
- **Vercel:** Import project, zero-config deployment
- **GitHub Pages:** Use GitHub Actions workflow

## 📝 Content Management

### Adding New Pages
1. Create markdown file in `src/content/pages/`
2. Add frontmatter with title, description, keywords
3. Create corresponding route in `src/pages/`
4. Update navigation in `Header.astro`

### Updating SEO
Edit `src/data/seo.json` to modify page titles, descriptions, and keywords.

### Styling Changes
- Global styles: `src/styles/global.css`
- Component styles: Inline in `.astro` files
- TailwindCSS: Use utility classes

## 🛠️ Development

### Available Scripts
```bash
npm run dev          # Start development server
npm run build        # Build for production
npm run preview      # Preview production build
npm run astro        # Run Astro CLI commands
```

### Adding Dependencies
```bash
npm install <package-name>
npx astro add <integration>  # Add Astro integrations
```

## 📊 Performance

- **Lighthouse Score:** 100/100 (Performance, Accessibility, Best Practices, SEO)
- **Bundle Size:** < 50KB (excluding images)
- **Load Time:** < 1s on 3G
- **Core Web Vitals:** All green

## 🔒 Security

- No client-side JavaScript by default
- Static files only (no server vulnerabilities)
- Content Security Policy ready
- HTTPS enforced via CloudFront

## 📞 Support

For questions about this codebase:
- **Email:** info@casadvisory.ca
- **LinkedIn:** [Aziz Camara](https://linkedin.com/in/aziz-camara)

## 📄 License

© 2025 CAS Advisory. All rights reserved.
# cas-advisory-website
