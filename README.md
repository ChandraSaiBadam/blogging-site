# Blogging Platform

A simple blogging platform built with Next.js, Supabase, and Tailwind CSS.

## Features

- User registration and login
- Profile picture upload
- Submit one blog post per user
- View all blog posts
- Clean and minimal UI

## Tech Stack

- Frontend: Next.js with TypeScript and Tailwind CSS
- Backend: Supabase (Auth, Database, Storage)
- Deployment: Vercel

## Setup Instructions

### 1. Clone the repository

```bash
git clone <repository-url>
cd blogging-platform
```

### 2. Install dependencies

```bash
npm install
```

### 3. Set up Supabase

1. Create a new project at [Supabase](https://supabase.com)
2. Go to Settings > API to get your project URL and anon key
3. Update `.env.local` with your Supabase credentials:

```
NEXT_PUBLIC_SUPABASE_URL=your-supabase-project-url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key
```

4. Run the SQL schema in Supabase SQL Editor:

Copy the contents of `supabase-schema.sql` and execute it in your Supabase project's SQL editor.

### 4. Run locally

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

### 5. Deploy to Vercel

1. Push your code to a GitHub repository
2. Connect your repository to Vercel
3. Add environment variables in Vercel dashboard:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
4. Deploy

## Usage

- Visit the homepage to see all blog posts
- Register/Login to access the dashboard
- In dashboard, upload profile picture and submit your blog post
- Only one post per user is allowed

## Screenshots

(Add screenshots here after deployment)

## Links

- GitHub: https://github.com/ChandraSaiBadam
- LinkedIn: https://www.linkedin.com/in/chandra-sai-badam-883176240/
- Phone: 7780673633
# blogging-site
