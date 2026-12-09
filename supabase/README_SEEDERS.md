# Portfolio Seeders

This directory contains SQL seeders for adding portfolio projects to the database.

## PropertyAxis Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_propertyaxis.sql`
4. Run the query
5. The project will be added to your portfolio

### Option 2: TypeScript Script

If you prefer running via command line:

```bash
# Make sure you have tsx installed (or use ts-node)
npx tsx scripts/seed-propertyaxis.ts
```

<!--
## OGOW Health Seeder

Commented out: OGOW Health is hidden from the site. Uncomment this section to seed it again.

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_ogow.sql`
4. Run the query
5. The project will be added to your portfolio

### Option 2: TypeScript Script

If you prefer running via command line:

```bash
# Make sure you have tsx installed (or use ts-node)
npx tsx scripts/seed-ogow.ts
```
-->

## Quick Steps Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_quicksteps.sql`
4. Run the query
5. The project will be added to your portfolio

### Option 2: TypeScript Script

If you prefer running via command line:

```bash
# Make sure you have tsx installed (or use ts-node)
npx tsx scripts/seed-quicksteps.ts
```

## Bio Tail Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_biotail.sql`
4. Run the query
5. The project will be added to your portfolio

### Option 2: TypeScript Script

If you prefer running via command line:

```bash
# Make sure you have tsx installed (or use ts-node)
npx tsx scripts/seed-biotail.ts
```

## Health Sure Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_healthsure.sql`
4. Run the query
5. The project will be added to your portfolio

### Option 2: TypeScript Script

If you prefer running via command line:

```bash
# Make sure you have tsx installed (or use ts-node)
npx tsx scripts/seed-healthsure.ts
```

## Travel Expert Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_travelexpert.sql`
4. Run the query
5. The project will be added to your portfolio

### Option 2: TypeScript Script

If you prefer running via command line:

```bash
# Make sure you have tsx installed (or use ts-node)
npx tsx scripts/seed-travelexpert.ts
```

## MY PSYCHIATRIST Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_mypsychiatrist.sql`
4. Run the query
5. The project will be added to your portfolio

### Option 2: TypeScript Script

If you prefer running via command line:

```bash
# Make sure you have tsx installed (or use ts-node)
npx tsx scripts/seed-mypsychiatrist.ts
```

## WORK HIVE Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_workhive.sql`
4. Run the query
5. The project will be added to your portfolio

### Option 2: TypeScript Script

If you prefer running via command line:

```bash
# Make sure you have tsx installed (or use ts-node)
npx tsx scripts/seed-workhive.ts
```

## AQUIBOT Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_aquibot.sql`
4. Run the query
5. The project will be added to your portfolio

This seeder adds the AQUIBOT project, which is a unified AI chat platform that provides a single interface to interact with major LLM providers (OpenAI GPT, Anthropic Claude, Google Gemini, Meta Llama, and Hugging Face models) without switching apps.

## ITWestStore Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_itweststore.sql`
4. Run the query
5. The project will be added to your portfolio

This seeder adds the ITWestStore project, which is an AI-powered e-commerce platform for technology products with intelligent product discovery, personalized recommendations, and instant customer assistance via natural language AI assistant.

## Customizing the Image

The seeders use placeholder image URLs. Before running, you may want to:

1. Upload your project images to a hosting service (e.g., Supabase Storage, Cloudinary, etc.)
2. Update the `image` field in the seeder with your actual image URL

## Services Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_services.sql`
4. Run the query
5. All 6 services will be added to your services table

This seeder adds the following services:

- AI-Powered Application Development
- Intelligent Automation & Workflow Optimization
- Backend & API Engineering
- Full-Stack Application Development
- AI Integration for Existing Products
- Technical Consulting & Architecture

## Blog Posts Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_blogs.sql`
4. Run the query
5. The blog posts will be added to your blog_posts table. The OGOW Health post is commented out in the script.

This seeder adds blog posts related to portfolio projects:

- Building AI-Driven Real Estate Platforms: Lessons from PropertyAxis
<!-- - Revolutionizing Healthcare Access: Building OGOW Health for Underserved Communities -->
- Building Comprehensive SaaS Platforms: The WORK HIVE Story
- Building HIPAA-Compliant Telepsychiatry Platforms: MY PSYCHIATRIST Case Study
- Connecting Travelers and Agents: Building Travel-Expert Platform
- Building Specialized E-Commerce Platforms: The Bio Tail Experience

## Full Stack Enterprise Application Development Service Seeder

### Option 1: SQL Script (Recommended)

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `seed_enterprise_fullstack.sql`
4. Run the query
5. The service will be added to your services table

This seeder adds the "Full Stack Enterprise Application Development" service, which includes:

- Enterprise-grade architecture
- Scalable & secure applications
- Microservices & cloud-native solutions
- API integrations & third-party services
- Performance optimization & monitoring
- DevOps & CI/CD pipelines

## Adding Gallery Column to Projects Table

If you need to add the `gallery` field to your projects table (for storing additional project images):

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `migrations/add_gallery_to_projects.sql`
4. Run the query
5. The `gallery` column will be added to your projects table

Note: This adds a `TEXT[]` column that stores an array of image URLs. You can then add gallery images through the admin panel at `/admin/portfolio/new` or `/admin/portfolio/[id]/edit`.

## Removing Images Column from Projects Table

If you want to remove the redundant `images` column (since we now use `gallery` instead):

1. Open your Supabase Dashboard
2. Go to SQL Editor
3. Copy and paste the contents of `migrations/remove_images_from_projects.sql`
4. Run the query
5. The `images` column will be removed from your projects table

**Warning:** This will permanently delete the `images` column and any data stored in it. Make sure you've migrated any important images to the `gallery` column before running this migration.

## Adding More Projects

To add more projects, you can:

1. Create similar SQL files following the same structure
2. Use the admin panel at `/admin/portfolio/new` for easier management
3. Copy the structure from existing seeders and modify the values
