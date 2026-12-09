-- Close the "table publicly accessible" warning.
-- Public visitors can still read portfolio content.
-- Only a signed-in user can insert, update, or delete.
-- Run this once in the Supabase SQL Editor for project asad-abbas-portfolio.
-- After it succeeds, turn off public sign-ups:
-- Authentication → Sign In / Providers → Email → disable "Allow new users to sign up".

DO $$
DECLARE
  table_name text;
BEGIN
  FOREACH table_name IN ARRAY ARRAY['projects', 'blog_posts', 'services']
  LOOP
    EXECUTE format('ALTER TABLE public.%I ENABLE ROW LEVEL SECURITY', table_name);
    EXECUTE format('REVOKE ALL ON TABLE public.%I FROM PUBLIC, anon', table_name);
    EXECUTE format('GRANT SELECT ON TABLE public.%I TO anon, authenticated', table_name);
    EXECUTE format('GRANT INSERT, UPDATE, DELETE ON TABLE public.%I TO authenticated', table_name);

    EXECUTE format('DROP POLICY IF EXISTS "Public read" ON public.%I', table_name);
    EXECUTE format(
      'CREATE POLICY "Public read" ON public.%I FOR SELECT TO anon, authenticated USING (true)',
      table_name
    );

    EXECUTE format('DROP POLICY IF EXISTS "Authenticated insert" ON public.%I', table_name);
    EXECUTE format(
      'CREATE POLICY "Authenticated insert" ON public.%I FOR INSERT TO authenticated WITH CHECK (true)',
      table_name
    );

    EXECUTE format('DROP POLICY IF EXISTS "Authenticated update" ON public.%I', table_name);
    EXECUTE format(
      'CREATE POLICY "Authenticated update" ON public.%I FOR UPDATE TO authenticated USING (true) WITH CHECK (true)',
      table_name
    );

    EXECUTE format('DROP POLICY IF EXISTS "Authenticated delete" ON public.%I', table_name);
    EXECUTE format(
      'CREATE POLICY "Authenticated delete" ON public.%I FOR DELETE TO authenticated USING (true)',
      table_name
    );
  END LOOP;
END $$;
