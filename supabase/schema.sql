-- ============================================================================
-- Supabase Database Schema & Security Policies for Developer Portfolio
-- ============================================================================

-- 1. Create Contact Messages Table
CREATE TABLE IF NOT EXISTS public.contact_messages (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    message TEXT NOT NULL,
    status TEXT DEFAULT 'unread' CHECK (status IN ('unread', 'read', 'archived')),
    ip_address TEXT
);

-- Enable Row Level Security (RLS) on contact_messages
ALTER TABLE public.contact_messages ENABLE ROW LEVEL SECURITY;

-- Allow anonymous & public user to insert contact form messages
CREATE POLICY "Allow public inserts to contact_messages"
    ON public.contact_messages
    FOR INSERT
    TO anon, authenticated
    WITH CHECK (true);

-- Only authenticated users (admins) can view or modify messages
CREATE POLICY "Allow admin select contact_messages"
    ON public.contact_messages
    FOR SELECT
    TO authenticated
    USING (true);


-- 2. Create Projects Table for Dynamic Portfolio Items
CREATE TABLE IF NOT EXISTS public.projects (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    category TEXT NOT NULL CHECK (category IN ('web', 'ai', 'ecommerce')),
    image_url TEXT NOT NULL,
    live_url TEXT,
    github_url TEXT,
    tags TEXT[] DEFAULT '{}'::TEXT[],
    featured BOOLEAN DEFAULT true,
    display_order INT DEFAULT 0
);

-- Enable RLS on projects
ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;

-- Allow public read access to portfolio projects
CREATE POLICY "Allow public read access to projects"
    ON public.projects
    FOR SELECT
    TO anon, authenticated
    USING (true);


-- 3. Seed Sample Projects Data
INSERT INTO public.projects (title, description, category, image_url, live_url, github_url, tags, featured, display_order)
VALUES
(
    'Nexus Analytics Dashboard',
    'Real-time SaaS analytics dashboard with custom dynamic charting, dark glassmorphism layout, and instant telemetry streaming.',
    'web',
    'project_preview_1.png',
    '#',
    '#',
    ARRAY['React', 'TypeScript', 'Tailwind', 'ChartJS'],
    true,
    1
),
(
    'Aether AI Workspace',
    'Interactive AI copilot chat interface integrated with LLM streaming APIs, prompt templates, and conversational memory.',
    'ai',
    'project_preview_2.png',
    '#',
    '#',
    ARRAY['Next.js', 'OpenAI API', 'CSS Modules', 'Node.js'],
    true,
    2
),
(
    'Velox E-Commerce Store',
    'High-performance headless e-commerce platform with instant filtering, cart management, and Stripe integration.',
    'ecommerce',
    'project_preview_3.png',
    '#',
    '#',
    ARRAY['JavaScript', 'GraphQL', 'Stripe', 'PostgreSQL'],
    true,
    3
);
