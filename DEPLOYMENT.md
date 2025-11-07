# Deployment Guide - CAS Advisory Website

## 🚀 AWS S3 + CloudFront Deployment (Recommended)

### Prerequisites
- AWS CLI configured with appropriate permissions
- S3 bucket created for static hosting
- CloudFront distribution set up

### Step-by-Step Deployment

#### 1. Build the Site
```bash
npm run build
```

#### 2. Create S3 Bucket (One-time setup)
```bash
# Create bucket
aws s3 mb s3://casadvisory-website

# Enable static website hosting
aws s3 website s3://casadvisory-website \
  --index-document index.html \
  --error-document 404.html

# Set bucket policy for public read
aws s3api put-bucket-policy \
  --bucket casadvisory-website \
  --policy file://bucket-policy.json
```

**bucket-policy.json:**
```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::casadvisory-website/*"
    }
  ]
}
```

#### 3. Deploy to S3
```bash
# Sync files to S3
aws s3 sync dist/ s3://casadvisory-website --delete

# Set cache headers for assets
aws s3 cp dist/ s3://casadvisory-website \
  --recursive \
  --exclude "*.html" \
  --cache-control "max-age=31536000"

# Set cache headers for HTML files
aws s3 cp dist/ s3://casadvisory-website \
  --recursive \
  --exclude "*" \
  --include "*.html" \
  --cache-control "max-age=3600"
```

#### 4. CloudFront Setup
```bash
# Create CloudFront distribution
aws cloudfront create-distribution \
  --distribution-config file://cloudfront-config.json

# Invalidate cache after deployment
aws cloudfront create-invalidation \
  --distribution-id YOUR_DISTRIBUTION_ID \
  --paths "/*"
```

**cloudfront-config.json:**
```json
{
  "CallerReference": "cas-advisory-2025",
  "Comment": "CAS Advisory Website",
  "DefaultRootObject": "index.html",
  "Origins": {
    "Quantity": 1,
    "Items": [
      {
        "Id": "S3-casadvisory-website",
        "DomainName": "casadvisory-website.s3.amazonaws.com",
        "S3OriginConfig": {
          "OriginAccessIdentity": ""
        }
      }
    ]
  },
  "DefaultCacheBehavior": {
    "TargetOriginId": "S3-casadvisory-website",
    "ViewerProtocolPolicy": "redirect-to-https",
    "Compress": true,
    "CachePolicyId": "4135ea2d-6df8-44a3-9df3-4b5a84be39ad"
  },
  "Enabled": true,
  "PriceClass": "PriceClass_100"
}
```

### Automated Deployment Script

**deploy.sh:**
```bash
#!/bin/bash
set -e

echo "🏗️  Building site..."
npm run build

echo "📤 Uploading to S3..."
aws s3 sync dist/ s3://casadvisory-website --delete

echo "🔄 Invalidating CloudFront cache..."
aws cloudfront create-invalidation \
  --distribution-id YOUR_DISTRIBUTION_ID \
  --paths "/*"

echo "✅ Deployment complete!"
echo "🌐 Site available at: https://your-domain.com"
```

## 🔧 Alternative Deployment Options

### Netlify Deployment

#### 1. Connect Repository
1. Go to [Netlify](https://netlify.com)
2. Click "New site from Git"
3. Connect your GitHub repository
4. Configure build settings:
   - **Build command:** `npm run build`
   - **Publish directory:** `dist`

#### 2. Environment Variables (if needed)
```bash
# In Netlify dashboard > Site settings > Environment variables
NODE_VERSION=18
```

#### 3. Custom Headers (netlify.toml)
```toml
[build]
  publish = "dist"
  command = "npm run build"

[[headers]]
  for = "/*"
  [headers.values]
    X-Frame-Options = "DENY"
    X-XSS-Protection = "1; mode=block"
    X-Content-Type-Options = "nosniff"
    Referrer-Policy = "strict-origin-when-cross-origin"

[[headers]]
  for = "/assets/*"
  [headers.values]
    Cache-Control = "max-age=31536000"

[[redirects]]
  from = "/*"
  to = "/index.html"
  status = 404
```

### Vercel Deployment

#### 1. Install Vercel CLI
```bash
npm i -g vercel
```

#### 2. Deploy
```bash
# Login to Vercel
vercel login

# Deploy
vercel --prod
```

#### 3. Configuration (vercel.json)
```json
{
  "buildCommand": "npm run build",
  "outputDirectory": "dist",
  "framework": "astro",
  "headers": [
    {
      "source": "/assets/(.*)",
      "headers": [
        {
          "key": "Cache-Control",
          "value": "max-age=31536000"
        }
      ]
    }
  ]
}
```

### GitHub Pages Deployment

#### 1. GitHub Actions Workflow (.github/workflows/deploy.yml)
```yaml
name: Deploy to GitHub Pages

on:
  push:
    branches: [ main ]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      
      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '18'
          cache: 'npm'
      
      - name: Install dependencies
        run: npm ci
      
      - name: Build site
        run: npm run build
      
      - name: Upload artifact
        uses: actions/upload-pages-artifact@v2
        with:
          path: ./dist

  deploy:
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    needs: build
    steps:
      - name: Deploy to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v2
```

## 🔒 Security Configuration

### Content Security Policy (CSP)
Add to your hosting platform:

```
Content-Security-Policy: default-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data: https:; font-src 'self'; connect-src 'self'; script-src 'self'
```

### Security Headers
```
X-Frame-Options: DENY
X-Content-Type-Options: nosniff
X-XSS-Protection: 1; mode=block
Referrer-Policy: strict-origin-when-cross-origin
Strict-Transport-Security: max-age=31536000; includeSubDomains
```

## 📊 Performance Optimization

### Caching Strategy
- **HTML files:** 1 hour (`max-age=3600`)
- **Assets (CSS/JS):** 1 year (`max-age=31536000`)
- **Images:** 1 month (`max-age=2592000`)

### Compression
Enable gzip/brotli compression:
- **CloudFront:** Enable compression in behavior settings
- **Netlify:** Automatic compression
- **Vercel:** Automatic compression

### CDN Configuration
- **CloudFront:** Use PriceClass_100 for cost optimization
- **Netlify:** Global CDN included
- **Vercel:** Edge Network included

## 🔍 Monitoring & Analytics

### Google Analytics 4 Setup
Add to `Layout.astro`:

```html
<!-- Google tag (gtag.js) -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_MEASUREMENT_ID');
</script>
```

### Performance Monitoring
- **Core Web Vitals:** Monitor via Google Search Console
- **Lighthouse CI:** Automated performance testing
- **Real User Monitoring:** Consider tools like SpeedCurve

## 🚨 Troubleshooting

### Common Issues

#### Build Failures
```bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install
npm run build
```

#### S3 Sync Issues
```bash
# Check AWS credentials
aws sts get-caller-identity

# Verify bucket permissions
aws s3api get-bucket-policy --bucket casadvisory-website
```

#### CloudFront Cache Issues
```bash
# Force invalidation
aws cloudfront create-invalidation \
  --distribution-id YOUR_ID \
  --paths "/*"
```

### Performance Issues
1. **Large bundle size:** Check for unused dependencies
2. **Slow loading:** Optimize images and enable compression
3. **Layout shift:** Ensure proper image dimensions

### SEO Issues
1. **Missing meta tags:** Check `seo.json` configuration
2. **Broken links:** Run link checker tool
3. **Sitemap errors:** Validate XML sitemap format

## 📞 Support

For deployment issues:
- **AWS:** Check CloudWatch logs
- **Netlify:** Check deploy logs in dashboard
- **Vercel:** Check function logs
- **GitHub Pages:** Check Actions tab for workflow status
