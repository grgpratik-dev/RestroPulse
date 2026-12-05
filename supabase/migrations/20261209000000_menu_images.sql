-- =========================================================
-- Dish photos
--
-- menu-images holds one photo per dish in two sizes, made on
-- the phone before upload:
--
--   <restaurant id>/<menu item id>/<time>.jpg        1200 px
--   <restaurant id>/<menu item id>/<time>_thumb.jpg   360 px
--
-- menu_items.image_path stores the full photo's path; the
-- thumbnail is found by adding "_thumb" before ".jpg". A new
-- <time> per upload keeps cached old photos from showing.
--
-- The bucket is public: dish photos are not private (they are
-- what a menu shows), and a public URL lets the app show and
-- cache them without signing each one. Only the restaurant's
-- owner can add, replace or delete files, and only inside
-- their own restaurant's folder.
-- =========================================================

insert into storage.buckets (
  id,
  name,
  public,
  file_size_limit,
  allowed_mime_types
)
values (
  'menu-images',
  'menu-images',
  true,
  1048576, -- 1 MB; the app uploads ~150-300 KB
  array[
    'image/jpeg',
    'image/png',
    'image/webp'
  ]
)
on conflict (id) do nothing;


-- Members list their restaurant's files (the storage API reads
-- before it deletes or replaces). Public reads by URL do not
-- go through this policy.
create policy "Members can read own restaurant dish photos"
on storage.objects
for select
to authenticated
using (
  bucket_id = 'menu-images'
  and
  (storage.foldername(name))[1]
    = public.current_user_restaurant_id()::text
);


create policy "Owners can upload dish photos"
on storage.objects
for insert
to authenticated
with check (
  bucket_id = 'menu-images'
  and public.is_restaurant_owner()
  and
  (storage.foldername(name))[1]
    = public.current_user_restaurant_id()::text
);


create policy "Owners can update dish photos"
on storage.objects
for update
to authenticated
using (
  bucket_id = 'menu-images'
  and public.is_restaurant_owner()
  and
  (storage.foldername(name))[1]
    = public.current_user_restaurant_id()::text
)
with check (
  bucket_id = 'menu-images'
  and public.is_restaurant_owner()
  and
  (storage.foldername(name))[1]
    = public.current_user_restaurant_id()::text
);


create policy "Owners can delete dish photos"
on storage.objects
for delete
to authenticated
using (
  bucket_id = 'menu-images'
  and public.is_restaurant_owner()
  and
  (storage.foldername(name))[1]
    = public.current_user_restaurant_id()::text
);
