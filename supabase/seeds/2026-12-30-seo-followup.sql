-- CMS text for the December 2026 SEO follow-up (VEL-407).
-- NOT a migration. Run once in the Supabase SQL editor, then redeploy. Safe to re-run,
-- but it overwrites later edits to the four descriptions.
begin;

-- Search descriptions shortened to 155 characters or fewer.
update public.posts set seo_description = 'Looking for a luxury wedding venue near Austin? See the indoor hall, oak-shaded lawn and bridal suite at Infinity at Rio Ranch in Liberty Hill, TX.' where slug = 'luxury-wedding-venue-near-austin';
update public.posts set seo_description = 'How to choose an outdoor wedding venue near Austin: shade, seating, lighting and an indoor backup, with a look at Infinity at Rio Ranch in Liberty Hill.' where slug = 'outdoor-wedding-venue-near-austin';
update public.posts set seo_description = 'Looking for an event venue near Austin? What to check on space, parking, catering and weather backup, and what Infinity at Rio Ranch offers.' where slug = 'event-venue-near-austin';
update public.posts set seo_description = 'How to compare Texas wedding and event centers: indoor and outdoor space, capacity, location and the questions to ask before you book near Austin.' where slug = 'best-wedding-event-center-in-texas';

-- Facts confirmed by the client on 29 Dec 2026. No prices: the client does not want them published.
insert into public.list_items (list, value, sort)
select 'included', 'Cleaning', coalesce(max(sort), 0) + 1 from public.list_items where list = 'included'
having not exists (select 1 from public.list_items where list = 'included' and value = 'Cleaning');

insert into public.faqs (question, answer, sort)
select 'What is included in the venue rental?', 'Every rental includes tables, chairs, the private bridal suite and cleaning. On-site parking is also available.', coalesce(max(sort), 0) + 1 from public.faqs
having not exists (select 1 from public.faqs where question = 'What is included in the venue rental?');

insert into public.faqs (question, answer, sort)
select 'How many hours is the venue rental?', 'You can book an 8-hour Half-Day Package or a 12-hour Full-Day Package. Your hours are one continuous block that covers decorating, the event and taking decorations down.', coalesce(max(sort), 0) + 1 from public.faqs
having not exists (select 1 from public.faqs where question = 'How many hours is the venue rental?');

commit;
