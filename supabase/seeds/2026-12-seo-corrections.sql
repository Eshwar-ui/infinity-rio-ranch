-- One-off CMS text corrections from the December 2026 SEO audit (VEL-407).
-- NOT a migration. Review, then run once in the Supabase SQL editor. Re-running
-- overwrites later edits to these fields. Order: deploy VEL-407, run this file,
-- then redeploy so crawlers see it.
begin;

-- Gallery captions: say what each photo actually shows.
update public.gallery set label = 'Indoor Reception Hall' where src = '/assets/site/DSC3669-2.jpg';
update public.gallery set label = 'Oak-Shaded Lawn' where src = '/assets/site/wed.jpg';
update public.gallery set label = 'Pavilion Under the Oaks' where src = '/assets/site/f11.jpg';
update public.gallery set label = 'Timber Pavilion' where src = '/assets/site/DSC3705.jpg';
update public.gallery set label = 'Path to the Hall' where src = '/assets/site/DSC3707.jpg';
update public.gallery set label = 'Sunlight Through the Oaks' where src = '/assets/site/DSC3712.jpg';
update public.gallery set label = 'Arbor Walkway' where src = '/assets/site/DSC3699-2.jpg';
update public.gallery set label = 'Lawn and Pavilion' where src = '/assets/site/DSC3692.jpg';
update public.gallery set label = 'Indoor Hall' where src = '/assets/site/DSC3674.jpg';
update public.gallery set label = 'Arbor at the Entrance' where src = '/assets/site/arch.png';
update public.gallery set label = 'Entrance Walkway' where src = '/assets/site/DSC3699-Edit-2.jpg';
update public.gallery set label = 'Crystal Chandelier' where src = '/assets/site/DSC3678.jpg';
update public.gallery set label = 'Walkway to the Hall' where src = '/assets/site/DSC3699.jpg';

-- Serve the ten camera-size gallery photos from the site's optimised copies
-- (24 MB down to responsive files). RUN ONLY AFTER the VEL-407 deploy is live:
-- before that these paths 404. The originals stay in Storage.
update public.gallery set src = '/assets/site/gallery/IMG_25171.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/0e47814a-b000-4ab7-b67b-de19117a9ff6-IMG_25171.jpg';
update public.gallery set src = '/assets/site/gallery/IMG_2534.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/18787da1-78fa-4e94-b89d-ee265fbf6986-IMG_2534.jpg';
update public.gallery set src = '/assets/site/gallery/DSC03058.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/4f733012-9550-4a8e-8f59-e5424fc632f8-DSC03058.jpg';
update public.gallery set src = '/assets/site/gallery/IMG_25121.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/64808e82-7c6c-451d-9c56-5d5df2b6c8f6-IMG_25121.jpg';
update public.gallery set src = '/assets/site/gallery/DSC08485.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/6a54e088-0f29-482f-9fed-2d789049374c-DSC08485.jpg';
update public.gallery set src = '/assets/site/gallery/DSC08886.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/70213010-6c93-4aca-bfb4-a2236fa584b6-DSC08886.jpg';
update public.gallery set src = '/assets/site/gallery/DSC08436.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/74fdef9e-c76e-4f76-9a28-80621c332aec-DSC08436.jpg';
update public.gallery set src = '/assets/site/gallery/DSC08442.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/767935a9-5ef5-465e-a87c-887338d99e93-DSC08442.jpg';
update public.gallery set src = '/assets/site/gallery/DSC08653.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/87917e9f-e59e-4e56-bcff-20764cf09b11-DSC08653.jpg';
update public.gallery set src = '/assets/site/gallery/DSC03054.jpg' where src = 'https://xmnneacpgjwaihwcvayx.supabase.co/storage/v1/object/public/gallery/d5816da9-343f-45ff-93f6-396b09e5e77e-DSC03054.jpg';

-- A date is held on signature and deposit (matches /terms-conditions), not on inquiry.
update public.faqs set answer = 'Send an inquiry with your preferred date and we’ll be in touch within one business day to confirm availability and arrange a tour. Your date is held once the rental agreement is signed and the deposit is received.' where question = 'How do we reserve a date?';

-- Page headings that name the venue type and place.
update public.site_copy set value = 'Liberty Hill, near Austin · Wedding & Event Venue' where key = 'home.hero.eyebrow';
update public.site_copy set value = 'Our Oak-Shaded Lawn' where key = 'home.welcome.caption';
update public.site_copy set value = 'A Two-Acre Venue in Liberty Hill' where key = 'about.hero.title';
update public.site_copy set value = 'Wedding & Event Gallery' where key = 'gallery.hero.title';
update public.site_copy set value = 'A look around Infinity at Rio Ranch' where key = 'gallery.intro.title';
update public.site_copy set value = 'A look around our two acres in Liberty Hill, Texas: the oak-shaded lawn, the timber pavilion, the 2,600 sq ft indoor reception hall and real event setups. Filter by ceremony, reception, outdoor spaces or details, and tap any photo to enlarge.' where key = 'gallery.intro.body';
update public.site_copy set value = 'Book a Tour or Check Your Date' where key = 'contact.hero.title';

-- Post descriptions over 160 characters, and cover alt text that described people or tables not in the photo.
update public.posts set seo_description = 'Luxury wedding venue in Liberty Hill, near Austin: a 2,600 sq ft climate-controlled hall, oak-shaded lawn and private bridal suite. Book a tour.' where slug = 'luxury-wedding-venue-near-austin';
update public.posts set seo_description = 'How to choose an outdoor wedding venue near Austin: lawns, shade, rain plans and indoor backup, with a look at a two-acre venue in Liberty Hill, TX.' where slug = 'outdoor-wedding-venue-near-austin';
update public.posts set seo_description = 'How to choose an event venue near Austin: space, layout, parking, catering and the questions to ask, with a look at a two-acre Liberty Hill venue.' where slug = 'event-venue-near-austin';
update public.posts set cover_alt = 'Arbor walkway leading to the event hall between oak trees at Infinity at Rio Ranch, Liberty Hill, Texas' where slug = 'luxury-wedding-venue-near-austin';
update public.posts set cover_alt = 'Indoor reception hall with herringbone floor and chandelier at Infinity at Rio Ranch, Liberty Hill, Texas' where slug = 'wedding-reception-venue-near-austin';
update public.posts set cover_alt = 'Indoor reception hall with herringbone floor and chandelier at Infinity at Rio Ranch, Liberty Hill, Texas' where slug = 'best-wedding-event-center-in-texas';

-- Claims the site cannot support, and one contradiction (9-12 vs 9-14 months in the same post).
update public.posts set body = replace(body, 'mature trees, and panoramic Hill Country views gives', 'and mature oak trees gives') where slug = 'luxury-wedding-venue-near-austin';
update public.posts set body = replace(body, '9–12 months in advance', '9–14 months in advance') where slug = 'luxury-wedding-venue-near-austin';
update public.posts set body = replace(body, 'The ones that consistently earn five-star reviews and repeat referrals tend to share', 'Good venues tend to share') where slug = 'best-wedding-event-center-in-texas';
update public.posts set body = replace(body, 'Why Liberty Hill, TX Is Becoming Austin''s Favorite Wedding Destination', 'Why Consider Liberty Hill, TX for a Wedding Near Austin') where slug = 'best-wedding-event-center-in-texas';

commit;
