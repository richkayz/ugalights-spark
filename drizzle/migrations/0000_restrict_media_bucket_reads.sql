DROP POLICY IF EXISTS "media objects read" ON storage.objects;
CREATE POLICY "media objects staff read" ON storage.objects FOR SELECT TO authenticated
USING (bucket_id = 'media' AND (select public.is_staff((select auth.uid()))));