# Supabase Backend Setup & Deployment Guide

This directory contains the database schema, security policies, and serverless Edge Functions to connect your portfolio directly to [Supabase](https://supabase.com/).

---

## 🚀 Quick Setup Instructions

### Step 1: Create a Supabase Project
1. Log in to [Supabase Dashboard](https://database.new).
2. Click **New Project**, enter your project name (e.g. `portfolio-backend`), set a database password, and choose your preferred region.

---

### Step 2: Apply Database Schema (`schema.sql`)
1. In your Supabase Dashboard, go to **SQL Editor** on the left menu.
2. Click **New Query**.
3. Copy and paste the contents of [`supabase/schema.sql`](./schema.sql).
4. Click **Run** to create the `contact_messages` and `projects` tables along with Row Level Security (RLS) policies.

---

### Step 3: Connect Front-End to Supabase
1. In your Supabase Dashboard, navigate to **Project Settings > API**.
2. Copy your **Project URL** (`https://<project-ref>.supabase.co`) and **anon / public key**.
3. Open `index.html` or `supabase-client.js` in your project and update your credentials:

```javascript
window.SUPABASE_URL = "https://your-project-ref.supabase.co";
window.SUPABASE_ANON_KEY = "your-actual-anon-key";
```

---

### Step 4: Deploy Supabase Edge Functions (Optional)

To deploy the serverless contact API function:

1. Install Supabase CLI:
   ```bash
   npm install -g supabase
   ```

2. Log in to Supabase CLI:
   ```bash
   npx supabase login
   ```

3. Link your project & deploy Edge Function:
   ```bash
   npx supabase link --project-ref your-project-ref
   npx supabase functions deploy submit-contact
   ```

---

## 🔒 Security Policies Included
- **`contact_messages`**: Public users (`anon`) are granted `INSERT` access to send messages via the contact form. Only authenticated admins have `SELECT` access to view submitted messages.
- **`projects`**: Public read access (`SELECT`) is enabled so the portfolio can fetch projects dynamically from the database.
