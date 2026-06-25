-- Create the custom_banners table
CREATE TABLE IF NOT EXISTS public.custom_banners (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title TEXT,
    subtitle TEXT,
    button_text TEXT,
    button_link TEXT,
    image_url TEXT,
    is_active BOOLEAN DEFAULT true,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Setup RLS
ALTER TABLE public.custom_banners ENABLE ROW LEVEL SECURITY;

-- Enable Realtime for the table
begin;
  -- drop publication if it doesn't exist, we just add the table to the existing one
  alter publication supabase_realtime add table public.custom_banners;
commit;

-- Allow public read access
CREATE POLICY "Allow public read access on custom_banners"
    ON public.custom_banners FOR SELECT
    USING (true);

-- Allow authenticated users (admin) to do all
DROP POLICY IF EXISTS "Allow authenticated full access on custom_banners" ON public.custom_banners;

CREATE POLICY "Allow authenticated insert on custom_banners"
    ON public.custom_banners FOR INSERT
    WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Allow authenticated update on custom_banners"
    ON public.custom_banners FOR UPDATE
    USING (auth.role() = 'authenticated')
    WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "Allow authenticated delete on custom_banners"
    ON public.custom_banners FOR DELETE
    USING (auth.role() = 'authenticated');

-- Create storage bucket if not exists
INSERT INTO storage.buckets (id, name, public)
VALUES ('custom-banners', 'custom-banners', true)
ON CONFLICT (id) DO NOTHING;

-- Set up storage policies for the bucket
CREATE POLICY "Public Access"
ON storage.objects FOR SELECT
USING ( bucket_id = 'custom-banners' );

CREATE POLICY "Authenticated Users can insert"
ON storage.objects FOR INSERT
WITH CHECK ( bucket_id = 'custom-banners' AND auth.role() = 'authenticated' );

CREATE POLICY "Authenticated Users can update"
ON storage.objects FOR UPDATE
USING ( bucket_id = 'custom-banners' AND auth.role() = 'authenticated' );

CREATE POLICY "Authenticated Users can delete"
ON storage.objects FOR DELETE
USING ( bucket_id = 'custom-banners' AND auth.role() = 'authenticated' );
