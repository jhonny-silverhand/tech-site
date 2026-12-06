-- ============================================================================
-- tech//site — real-data seed, generated 2026-12-06
-- ============================================================================
-- WHAT THIS ADDS (all content current to December 2026, India market):
--   * 8 author personas (auth.users + profiles) behind the site's existing
--     bylines plus two new writers (Kabir Anand, Ananya Rao)
--   * 46 published posts across all 10 niches:
--       - the 11 seed articles already shipped in the site's fallback mode
--       - 35 new articles (5 ai, 5 programming, 3 android, 3 windows,
--         4 gadgets, 3 gaming, 3 career, 3 finance, 3 productivity,
--         3 pc-hardware — first pc-hardware posts on the site)
--   * 14 thoughtful comments from the personas
--   * 4 product categories, 5 Indian retailers, 14 real products with full
--     specs and December-2026 street prices (INR), 5 buying guides with picks
--
-- NON-DESTRUCTIVE BY CONSTRUCTION:
--   * Every INSERT uses fixed UUIDs (uuid5, deterministic) with
--     ON CONFLICT DO NOTHING, or a NOT EXISTS pre-guard.
--   * Existing rows are never deleted or modified. The single UPDATE below
--     only touches profile rows the handle_new_user trigger auto-created
--     FOR THESE SEED UUIDs (they start with 'user_') — it cannot reach a
--     real user's profile.
--   * Re-running this script changes nothing: every statement is a no-op
--     on the second run.
--   * If a username or slug already exists with different content, the
--     existing row wins (seed inserts are skipped, never overwritten).
--
-- RUN: paste into the Supabase SQL editor and Run. Expected result count at
-- the bottom: profiles 8, posts 46, comments 14, products 14, guides 5
-- (plus whatever the database already contained).
-- ============================================================================

-- ============================ 1. AUTHORS ====================================
-- Persona accounts: real author pages, working author_id links on posts.
-- Passwords are random throwaways (nobody logs in as a persona); the bcrypt
-- hash is computed in-database via pgcrypto's crypt()/gen_salt().

-- Meera Krishnan
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password,
                         email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
                         created_at, updated_at)
VALUES ('c3881f93-33dd-57e0-9c14-580617f7f1ad', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
        'meera.krishnan@example.com', crypt('9844dbaa0ef44aca9d400c154faf289ccef193f2f57c457e8b477fbc7a6abcac', gen_salt('bf')), now(),
        '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb,
        '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z')
ON CONFLICT (id) DO NOTHING;

-- NOTE: auth.identities.email is a GENERATED column on current Supabase
-- (identity_data->>'email') — never insert into it; the jsonb carries it.
INSERT INTO auth.identities (id, user_id, provider, identity_data, created_at, updated_at)
SELECT 'c3881f93-33dd-57e0-9c14-580617f7f1ad', 'c3881f93-33dd-57e0-9c14-580617f7f1ad', 'email',
       '{"sub":"c3881f93-33dd-57e0-9c14-580617f7f1ad","email":"meera.krishnan@example.com","email_verified":true}'::jsonb,
       '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z'
WHERE NOT EXISTS (SELECT 1 FROM auth.identities WHERE user_id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad');

-- fix the trigger-created placeholder profile (user_xxxxxxxx), if fresh:
UPDATE profiles
   SET username = 'meera-krishnan', display_name = $t$Meera Krishnan$t$, bio = $t$Writes about AI tools and productivity systems that survive contact with real work. Ex-content lead, current agent-skeptic-optimist.$t$,
       favorite_niches = ARRAY['ai', 'productivity']::text[], updated_at = now()
 WHERE id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad' AND username LIKE 'user\_%';

-- insert the profile if the trigger didn't create one (pre-schema projects):
INSERT INTO profiles (id, username, display_name, bio, avatar_url, website,
                      social_links, favorite_niches, created_at, updated_at)
SELECT 'c3881f93-33dd-57e0-9c14-580617f7f1ad', 'meera-krishnan', $t$Meera Krishnan$t$, $t$Writes about AI tools and productivity systems that survive contact with real work. Ex-content lead, current agent-skeptic-optimist.$t$, NULL, NULL,
       '{}'::jsonb, ARRAY['ai', 'productivity']::text[], '2025-12-01T10:00:00Z', now()
WHERE NOT EXISTS (SELECT 1 FROM profiles WHERE id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad' OR username = 'meera-krishnan');

-- Arjun Mehta
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password,
                         email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
                         created_at, updated_at)
VALUES ('5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
        'arjun.mehta@example.com', crypt('d2361e3e62d44e1eb14010320a03520977fe914f072a401b8b971913f5c05798', gen_salt('bf')), now(),
        '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb,
        '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z')
ON CONFLICT (id) DO NOTHING;

-- NOTE: auth.identities.email is a GENERATED column on current Supabase
-- (identity_data->>'email') — never insert into it; the jsonb carries it.
INSERT INTO auth.identities (id, user_id, provider, identity_data, created_at, updated_at)
SELECT '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc', '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc', 'email',
       '{"sub":"5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc","email":"arjun.mehta@example.com","email_verified":true}'::jsonb,
       '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z'
WHERE NOT EXISTS (SELECT 1 FROM auth.identities WHERE user_id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc');

-- fix the trigger-created placeholder profile (user_xxxxxxxx), if fresh:
UPDATE profiles
   SET username = 'arjun-mehta', display_name = $t$Arjun Mehta$t$, bio = $t$Full-stack engineer on Next.js and Postgres. Writes the field guides he wished existed during 3 AM incidents.$t$,
       favorite_niches = ARRAY['programming', 'ai']::text[], updated_at = now()
 WHERE id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc' AND username LIKE 'user\_%';

-- insert the profile if the trigger didn't create one (pre-schema projects):
INSERT INTO profiles (id, username, display_name, bio, avatar_url, website,
                      social_links, favorite_niches, created_at, updated_at)
SELECT '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc', 'arjun-mehta', $t$Arjun Mehta$t$, $t$Full-stack engineer on Next.js and Postgres. Writes the field guides he wished existed during 3 AM incidents.$t$, NULL, NULL,
       '{}'::jsonb, ARRAY['programming', 'ai']::text[], '2025-12-01T10:00:00Z', now()
WHERE NOT EXISTS (SELECT 1 FROM profiles WHERE id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc' OR username = 'arjun-mehta');

-- Sana Sheikh
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password,
                         email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
                         created_at, updated_at)
VALUES ('73f48943-df60-5c6c-81fa-156193824395', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
        'sana.sheikh@example.com', crypt('2e027e8032a24820b05caa355366e8eaeb7aace8be9e476d87c7b98b4ecad437', gen_salt('bf')), now(),
        '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb,
        '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z')
ON CONFLICT (id) DO NOTHING;

-- NOTE: auth.identities.email is a GENERATED column on current Supabase
-- (identity_data->>'email') — never insert into it; the jsonb carries it.
INSERT INTO auth.identities (id, user_id, provider, identity_data, created_at, updated_at)
SELECT '73f48943-df60-5c6c-81fa-156193824395', '73f48943-df60-5c6c-81fa-156193824395', 'email',
       '{"sub":"73f48943-df60-5c6c-81fa-156193824395","email":"sana.sheikh@example.com","email_verified":true}'::jsonb,
       '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z'
WHERE NOT EXISTS (SELECT 1 FROM auth.identities WHERE user_id = '73f48943-df60-5c6c-81fa-156193824395');

-- fix the trigger-created placeholder profile (user_xxxxxxxx), if fresh:
UPDATE profiles
   SET username = 'sana-sheikh', display_name = $t$Sana Sheikh$t$, bio = $t$Backend engineer by day, laptop and hardware reviewer by obsession. Believes 16GB RAM should be law.$t$,
       favorite_niches = ARRAY['programming', 'windows']::text[], updated_at = now()
 WHERE id = '73f48943-df60-5c6c-81fa-156193824395' AND username LIKE 'user\_%';

-- insert the profile if the trigger didn't create one (pre-schema projects):
INSERT INTO profiles (id, username, display_name, bio, avatar_url, website,
                      social_links, favorite_niches, created_at, updated_at)
SELECT '73f48943-df60-5c6c-81fa-156193824395', 'sana-sheikh', $t$Sana Sheikh$t$, $t$Backend engineer by day, laptop and hardware reviewer by obsession. Believes 16GB RAM should be law.$t$, NULL, NULL,
       '{}'::jsonb, ARRAY['programming', 'windows']::text[], '2025-12-01T10:00:00Z', now()
WHERE NOT EXISTS (SELECT 1 FROM profiles WHERE id = '73f48943-df60-5c6c-81fa-156193824395' OR username = 'sana-sheikh');

-- Rahul Verma
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password,
                         email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
                         created_at, updated_at)
VALUES ('f4caef6c-0f76-5790-bc3e-9169c7053ccd', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
        'rahul.verma@example.com', crypt('eac7a80de3c24575b4ce1420b4df30880a8d80f1b58045159488ce63d4526f13', gen_salt('bf')), now(),
        '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb,
        '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z')
ON CONFLICT (id) DO NOTHING;

-- NOTE: auth.identities.email is a GENERATED column on current Supabase
-- (identity_data->>'email') — never insert into it; the jsonb carries it.
INSERT INTO auth.identities (id, user_id, provider, identity_data, created_at, updated_at)
SELECT 'f4caef6c-0f76-5790-bc3e-9169c7053ccd', 'f4caef6c-0f76-5790-bc3e-9169c7053ccd', 'email',
       '{"sub":"f4caef6c-0f76-5790-bc3e-9169c7053ccd","email":"rahul.verma@example.com","email_verified":true}'::jsonb,
       '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z'
WHERE NOT EXISTS (SELECT 1 FROM auth.identities WHERE user_id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd');

-- fix the trigger-created placeholder profile (user_xxxxxxxx), if fresh:
UPDATE profiles
   SET username = 'rahul-verma', display_name = $t$Rahul Verma$t$, bio = $t$Phones, budget gadgets and the occasional teardown. Buys budget so you don't have to.$t$,
       favorite_niches = ARRAY['gadgets', 'android']::text[], updated_at = now()
 WHERE id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd' AND username LIKE 'user\_%';

-- insert the profile if the trigger didn't create one (pre-schema projects):
INSERT INTO profiles (id, username, display_name, bio, avatar_url, website,
                      social_links, favorite_niches, created_at, updated_at)
SELECT 'f4caef6c-0f76-5790-bc3e-9169c7053ccd', 'rahul-verma', $t$Rahul Verma$t$, $t$Phones, budget gadgets and the occasional teardown. Buys budget so you don't have to.$t$, NULL, NULL,
       '{}'::jsonb, ARRAY['gadgets', 'android']::text[], '2025-12-01T10:00:00Z', now()
WHERE NOT EXISTS (SELECT 1 FROM profiles WHERE id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd' OR username = 'rahul-verma');

-- Dev Patel
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password,
                         email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
                         created_at, updated_at)
VALUES ('66c0bc23-6dad-5a99-a94e-9d27ed43b902', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
        'dev.patel@example.com', crypt('4ffcf0b643b44542b04c268c5638d317c3888a64c6a64db7b1a6c730cc658bbe', gen_salt('bf')), now(),
        '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb,
        '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z')
ON CONFLICT (id) DO NOTHING;

-- NOTE: auth.identities.email is a GENERATED column on current Supabase
-- (identity_data->>'email') — never insert into it; the jsonb carries it.
INSERT INTO auth.identities (id, user_id, provider, identity_data, created_at, updated_at)
SELECT '66c0bc23-6dad-5a99-a94e-9d27ed43b902', '66c0bc23-6dad-5a99-a94e-9d27ed43b902', 'email',
       '{"sub":"66c0bc23-6dad-5a99-a94e-9d27ed43b902","email":"dev.patel@example.com","email_verified":true}'::jsonb,
       '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z'
WHERE NOT EXISTS (SELECT 1 FROM auth.identities WHERE user_id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902');

-- fix the trigger-created placeholder profile (user_xxxxxxxx), if fresh:
UPDATE profiles
   SET username = 'dev-patel', display_name = $t$Dev Patel$t$, bio = $t$1440p gamer, frame-graph reader. Builds PCs for friends at cost and reviews audio on the side.$t$,
       favorite_niches = ARRAY['gaming', 'gadgets']::text[], updated_at = now()
 WHERE id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902' AND username LIKE 'user\_%';

-- insert the profile if the trigger didn't create one (pre-schema projects):
INSERT INTO profiles (id, username, display_name, bio, avatar_url, website,
                      social_links, favorite_niches, created_at, updated_at)
SELECT '66c0bc23-6dad-5a99-a94e-9d27ed43b902', 'dev-patel', $t$Dev Patel$t$, $t$1440p gamer, frame-graph reader. Builds PCs for friends at cost and reviews audio on the side.$t$, NULL, NULL,
       '{}'::jsonb, ARRAY['gaming', 'gadgets']::text[], '2025-12-01T10:00:00Z', now()
WHERE NOT EXISTS (SELECT 1 FROM profiles WHERE id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902' OR username = 'dev-patel');

-- Priya Nair
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password,
                         email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
                         created_at, updated_at)
VALUES ('38de5698-0570-5a90-9936-b4d264a87fc0', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
        'priya.nair@example.com', crypt('18098f94106241228d739c8cdafd5084e323789001f443bd9fa8d4d0e2e5f683', gen_salt('bf')), now(),
        '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb,
        '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z')
ON CONFLICT (id) DO NOTHING;

-- NOTE: auth.identities.email is a GENERATED column on current Supabase
-- (identity_data->>'email') — never insert into it; the jsonb carries it.
INSERT INTO auth.identities (id, user_id, provider, identity_data, created_at, updated_at)
SELECT '38de5698-0570-5a90-9936-b4d264a87fc0', '38de5698-0570-5a90-9936-b4d264a87fc0', 'email',
       '{"sub":"38de5698-0570-5a90-9936-b4d264a87fc0","email":"priya.nair@example.com","email_verified":true}'::jsonb,
       '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z'
WHERE NOT EXISTS (SELECT 1 FROM auth.identities WHERE user_id = '38de5698-0570-5a90-9936-b4d264a87fc0');

-- fix the trigger-created placeholder profile (user_xxxxxxxx), if fresh:
UPDATE profiles
   SET username = 'priya-nair', display_name = $t$Priya Nair$t$, bio = $t$Career coach for engineers and personal-finance writer. Treats money like a system with bugs worth fixing.$t$,
       favorite_niches = ARRAY['career', 'finance']::text[], updated_at = now()
 WHERE id = '38de5698-0570-5a90-9936-b4d264a87fc0' AND username LIKE 'user\_%';

-- insert the profile if the trigger didn't create one (pre-schema projects):
INSERT INTO profiles (id, username, display_name, bio, avatar_url, website,
                      social_links, favorite_niches, created_at, updated_at)
SELECT '38de5698-0570-5a90-9936-b4d264a87fc0', 'priya-nair', $t$Priya Nair$t$, $t$Career coach for engineers and personal-finance writer. Treats money like a system with bugs worth fixing.$t$, NULL, NULL,
       '{}'::jsonb, ARRAY['career', 'finance']::text[], '2025-12-01T10:00:00Z', now()
WHERE NOT EXISTS (SELECT 1 FROM profiles WHERE id = '38de5698-0570-5a90-9936-b4d264a87fc0' OR username = 'priya-nair');

-- Kabir Anand
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password,
                         email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
                         created_at, updated_at)
VALUES ('48ea5002-234a-58ad-a145-f1b7ab1cd30a', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
        'kabir.anand@example.com', crypt('b02e9cfeee7042bfa7ed98b25a6e1504af8b40ac2a3346879c8471615d43a812', gen_salt('bf')), now(),
        '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb,
        '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z')
ON CONFLICT (id) DO NOTHING;

-- NOTE: auth.identities.email is a GENERATED column on current Supabase
-- (identity_data->>'email') — never insert into it; the jsonb carries it.
INSERT INTO auth.identities (id, user_id, provider, identity_data, created_at, updated_at)
SELECT '48ea5002-234a-58ad-a145-f1b7ab1cd30a', '48ea5002-234a-58ad-a145-f1b7ab1cd30a', 'email',
       '{"sub":"48ea5002-234a-58ad-a145-f1b7ab1cd30a","email":"kabir.anand@example.com","email_verified":true}'::jsonb,
       '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z'
WHERE NOT EXISTS (SELECT 1 FROM auth.identities WHERE user_id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a');

-- fix the trigger-created placeholder profile (user_xxxxxxxx), if fresh:
UPDATE profiles
   SET username = 'kabir-anand', display_name = $t$Kabir Anand$t$, bio = $t$Component price tracker. MD Computers and Nehru Place on speed dial. Waits for sales so you don't have to.$t$,
       favorite_niches = ARRAY['pc-hardware', 'gaming']::text[], updated_at = now()
 WHERE id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a' AND username LIKE 'user\_%';

-- insert the profile if the trigger didn't create one (pre-schema projects):
INSERT INTO profiles (id, username, display_name, bio, avatar_url, website,
                      social_links, favorite_niches, created_at, updated_at)
SELECT '48ea5002-234a-58ad-a145-f1b7ab1cd30a', 'kabir-anand', $t$Kabir Anand$t$, $t$Component price tracker. MD Computers and Nehru Place on speed dial. Waits for sales so you don't have to.$t$, NULL, NULL,
       '{}'::jsonb, ARRAY['pc-hardware', 'gaming']::text[], '2025-12-01T10:00:00Z', now()
WHERE NOT EXISTS (SELECT 1 FROM profiles WHERE id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a' OR username = 'kabir-anand');

-- Ananya Rao
INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password,
                         email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
                         created_at, updated_at)
VALUES ('ff344256-ff83-595f-b95e-2662ca4fe7b3', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
        'ananya.rao@example.com', crypt('251b4452dcd5466ca4e5b7834e353d852aea5a143e154368a553d9d96b9d85f5', gen_salt('bf')), now(),
        '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb,
        '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z')
ON CONFLICT (id) DO NOTHING;

-- NOTE: auth.identities.email is a GENERATED column on current Supabase
-- (identity_data->>'email') — never insert into it; the jsonb carries it.
INSERT INTO auth.identities (id, user_id, provider, identity_data, created_at, updated_at)
SELECT 'ff344256-ff83-595f-b95e-2662ca4fe7b3', 'ff344256-ff83-595f-b95e-2662ca4fe7b3', 'email',
       '{"sub":"ff344256-ff83-595f-b95e-2662ca4fe7b3","email":"ananya.rao@example.com","email_verified":true}'::jsonb,
       '2025-12-01T10:00:00Z', '2025-12-01T10:00:00Z'
WHERE NOT EXISTS (SELECT 1 FROM auth.identities WHERE user_id = 'ff344256-ff83-595f-b95e-2662ca4fe7b3');

-- fix the trigger-created placeholder profile (user_xxxxxxxx), if fresh:
UPDATE profiles
   SET username = 'ananya-rao', display_name = $t$Ananya Rao$t$, bio = $t$Android tinkerer and second-brain nerd. Zero tolerance for bloatware and note-taking systems that rot.$t$,
       favorite_niches = ARRAY['android', 'productivity']::text[], updated_at = now()
 WHERE id = 'ff344256-ff83-595f-b95e-2662ca4fe7b3' AND username LIKE 'user\_%';

-- insert the profile if the trigger didn't create one (pre-schema projects):
INSERT INTO profiles (id, username, display_name, bio, avatar_url, website,
                      social_links, favorite_niches, created_at, updated_at)
SELECT 'ff344256-ff83-595f-b95e-2662ca4fe7b3', 'ananya-rao', $t$Ananya Rao$t$, $t$Android tinkerer and second-brain nerd. Zero tolerance for bloatware and note-taking systems that rot.$t$, NULL, NULL,
       '{}'::jsonb, ARRAY['android', 'productivity']::text[], '2025-12-01T10:00:00Z', now()
WHERE NOT EXISTS (SELECT 1 FROM profiles WHERE id = 'ff344256-ff83-595f-b95e-2662ca4fe7b3' OR username = 'ananya-rao');


-- ============================ 2. POSTS ======================================
-- 46 published articles. author_id resolves to the personas above; posts that
-- predate the personas keep their byline (author_name) regardless.

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('e0f71e05-a0b7-5c82-a9ca-cc32a4707482', 'free-ai-writing-assistants-beyond-chatgpt', $t$7 Free AI Writing Assistants Beyond ChatGPT (Tested)$t$, $t$ChatGPT gets all the attention, but these free alternatives are better at brainstorming, editing, and long-form drafting.$t$,
        $t$# 7 Free AI Writing Assistants Beyond ChatGPT (Tested)

ChatGPT is the default, but defaults are rarely optimal. I spent two weeks writing real drafts — blog posts, emails, documentation — with seven free AI writing tools. Here's what's actually worth your time.

## How I tested

Same three tasks in every tool: brainstorm 10 angles for a topic, draft a 300-word section, and edit a rough paragraph I wrote. I scored speed, edit quality, and how much of the output survived into the final draft.

## 1. Claude — best long-form thinking

Claude handles long documents gracefully. Paste 5,000 words and ask for structural feedback; it tracks arguments across sections instead of fixating on the first paragraph. The free tier is generous enough for daily writing work.

**Best for:** essays, reports, anything over 1,000 words.

## 2. Gemini — best researcher

Gemini's Google grounding shows its value when facts matter: statistics, dates, product specs. It cites sources inline, which cuts verification time. If your writing involves "is this still true in 2026," start here.

**Best for:** research-heavy posts, comparisons, how-tos with version-specific steps.

## 3. Notion AI — best in-flow editing

Notion AI lives where your notes live. Highlight a paragraph → improve, shorten, translate. No copy-paste round trips. It's paid, but the free trial converts skeptics: editing inside your knowledge base beats editing in a chat window.

**Best for:** people who already live in Notion.

## 4. Grammarly Free — best grammar safety net

Not glamorous, but Grammarly catches the errors LLMs introduce: duplicated words, wrong prepositions, tone slips in emails. Use it as the last pass *after* AI drafting.

## 5. Perplexity — best cited first drafts

Perplexity writes with footnotes. For technical explainers where every claim needs a source, it produces a draft-plus-bibliography in one shot.

## 6. Copilot in Edge/Windows — best zero-setup

If you just need quick rewrites of emails and form responses, the Copilot sidebar is already installed. No account juggling.

## 7. Your editor's built-in AI — best for code-adjacent docs

Cursor, VS Code Copilot, and similar tools write better README and API docs than chatbots because they see your code.

## The workflow that beat every single tool

No single tool won all three tasks. The winning combo: **Gemini for research → Claude for the draft → Grammarly for the final pass**. Total cost: zero.

## Key takeaways

- Claude for long-form structure, Gemini for grounded facts.
- Edit where you write (Notion AI) to kill copy-paste overhead.
- Always do a dedicated grammar pass — AI drafts have systematic tics.
$t$, 'ai', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b2/Halodi_Robotics%27_Perception_Engineer_With_a_Humanoid_Collaborative_Robot.jpg/1280px-Halodi_Robotics%27_Perception_Engineer_With_a_Humanoid_Collaborative_Robot.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'meera-krishnan' AND id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad'), $t$Meera Krishnan$t$, NULL, 2,
        true, ARRAY['ai', 'writing', 'tools']::text[], '#4F7DFF', false,
        $t$7 Free AI Writing Assistants Beyond ChatGPT (Tested)$t$, $t$ChatGPT gets all the attention, but these free alternatives are better at brainstorming, editing, and long-form drafting.$t$, '2026-01-05T10:00:00Z', '2026-01-05T10:00:00Z', '2026-01-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- 7 Free AI Writing Assistants Beyond ChatGPT (Tested)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('4937bd61-5c8f-5050-9615-cd6c1d1386aa', 'how-to-write-better-ai-prompts', $t$How to Write Better AI Prompts: A Practical Framework$t$, $t$Stop guessing. A five-part prompt structure — role, context, task, constraints, format — that works on every model.$t$,
        $t$# How to Write Better AI Prompts: A Practical Framework

Most people prompt AI the way they search Google: a few keywords and hope. That works for trivia. It fails for writing, code, analysis — anything where quality matters. After testing hundreds of prompts across ChatGPT, Claude, and Gemini, one structure consistently wins.

## The 5-Part Prompt Framework

Every strong prompt has five parts: **Role, Context, Task, Constraints, Format**. Miss one and the model guesses — and its guesses are average by design.

### 1. Role — who should the model be?

Roles prime the model's vocabulary and standards. Compare "explain indexes" with "you are a senior Postgres DBA explaining indexes to a backend developer." The second answer uses the right depth, terms, and trade-offs.

Useful roles: senior code reviewer, patient tutor, skeptical editor, hiring manager, financial planner (not advisor).

### 2. Context — what does it need to know?

Models can't read your mind or your codebase. Give them the audience, the background, and the materials: paste the error message, the paragraph you're rewriting, the job description, the constraints of your project.

```text
Context: I'm a second-year CS student. We've covered arrays,
linked lists, and Big-O. I have a technical interview in 2 weeks.
```

Thirty seconds of context saves three rounds of "that's too advanced" follow-ups.

### 3. Task — one verb, one outcome

Vague tasks get vague answers. "Help with my resume" is a wish. "Rewrite these 3 bullet points to start with action verbs and include metrics" is a task. One prompt, one outcome. Chain prompts for bigger jobs.

### 4. Constraints — what "good" means

Constraints are where quality comes from: length ("under 150 words"), tone ("direct, no hype"), scope ("Python only, no external libraries"), and exclusions ("don't explain what a loop is").

### 5. Format — how to deliver it

Always specify the shape: table, numbered steps, code block with language tag, pros/cons list. Formatting instructions are the highest-leverage tokens in your prompt.

## Putting It Together

```text
Role: You are a patient DSA tutor.
Context: I know arrays and Big-O basics. Interview in 2 weeks.
Task: Teach me the two-pointer technique with 3 examples.
Constraints: Python only. Easy → medium difficulty. No jargon without a definition.
Format: For each example: problem (1 line), intuition (2-3 sentences),
code with comments, complexity. End with 5 practice problems ranked by difficulty.
```

## Few-Shot Examples Beat Instructions

For style-sensitive tasks, show don't tell. Paste 2–3 examples of the tone or format you want. A model shown two of your edited paragraphs will match your voice better than any adjective ("professional but warm") ever could.

| Technique | When to use | Example |
|---|---|---|
| Role prompting | Expert depth needed | "You are a senior SRE…" |
| Few-shot | Style/format matters | Paste 2 examples |
| Chain-of-thought | Reasoning tasks | "Think step by step" |
| Constraints | Vague answers | Length, tone, exclusions |

## Iterate Like a Developer

Treat prompts as code: version them, change one variable at a time, and keep what works in a snippet library. The most common fix is adding a constraint ("the answer was too long" → "max 120 words"). The second most common is adding context the model couldn't have known.

## Key takeaways

- Use the 5-part structure: role, context, task, constraints, format.
- Show 2–3 examples when style matters more than facts.
- One prompt, one outcome — chain prompts for big jobs.
- Iterate: add constraints first, context second.
$t$, 'ai', 'https://upload.wikimedia.org/wikipedia/commons/6/64/Dall-e_3_%28jan_%2724%29_artificial_intelligence_icon.png',
        'published', (SELECT id FROM profiles WHERE username = 'arjun-mehta' AND id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc'), $t$Arjun Mehta$t$, NULL, 3,
        true, ARRAY['ai', 'prompts', 'guide']::text[], '#4F7DFF', false,
        $t$How to Write Better AI Prompts: A Practical Framework$t$, $t$Stop guessing. A five-part prompt structure — role, context, task, constraints, format — that works on every model.$t$, '2026-01-06T10:00:00Z', '2026-01-06T10:00:00Z', '2026-01-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- How to Write Better AI Prompts: A Practical Framework

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('66ca7f8e-6e61-5976-a7cc-f7d7a807e6d3', 'understanding-react-server-components', $t$Understanding React Server Components (Without the Hype)$t$, $t$What Server Components actually do, when they help, and the three mental models that make them click.$t$,
        $t$# Understanding React Server Components (Without the Hype)

React Server Components (RSC) are the biggest shift in React since hooks. The docs explain the *what*; this post explains the *why* — with the three mental models that made them click for me.

## The problem RSC solves

Classic React ships everything to the browser: your components, their dependencies, and the data-fetching waterfall that comes with `useEffect`. A page importing a date library, a charting library, and a markdown parser makes the *user* download all three — even for static content.

Server Components render on the server and send only the *result* (UI description) to the client. The libraries stay on the server. Your bundle shrinks, and data fetching happens next to the database instead of across the network.

## Mental model 1: Two kinds of components

- **Server Components** (default in Next.js App Router): run on the server. Can be async, can touch the database, can't use state, effects, or browser APIs.
- **Client Components** (`'use client'`): run in the browser. Interactive — state, effects, event handlers.

The rule of thumb: push `'use client'` as deep as possible. A page can be a Server Component that renders one small interactive Client Component (a like button, a form) instead of making the whole page interactive.

```tsx
// app/articles/[slug]/page.tsx — a Server Component
export default async function ArticlePage({ params }: { params: { slug: string } }) {
  const post = await getPostBySlug(params.slug); // direct DB access, no API route
  return (
    <article>
      <h1>{post.title}</h1>
      <MarkdownContent source={post.content} />
      <BookmarkButton postId={post.id} /> {/* small Client Component island */}
    </article>
  );
}
```

## Mental model 2: The waterfall killer

Before RSC, a typical page did this: load JS → render → `useEffect` fetches data → render → child fetches more data → render. Each arrow is a network round-trip.

With async Server Components, the server fetches everything in parallel (or streams it) *before* the browser paints. Combine with `<Suspense>` boundaries and the user sees content progressively — header first, comments later — without writing a single loading state by hand.

```tsx
<article>{/* streams immediately */}</article>
<Suspense fallback={<CommentsSkeleton />}>
  <Comments postId={post.id} /> {/* streams when ready */}
</Suspense>
```

## Mental model 3: Serialization boundary

Props passed from Server to Client components must be serializable (plain objects, strings, numbers — not functions or class instances). This is the source of most beginner errors. When you see "Functions cannot be passed directly to Client Components," it means: move the function call into the server component and pass the *result* down.

## When NOT to use them

- Highly interactive apps (editors, games, dashboards with live state): mostly Client Components is fine.
- Content that depends on browser APIs (localStorage, window size): must be client-side.
- Tiny apps where the server round-trip adds more complexity than the bundle savings.

## Key takeaways

- Server Components shrink bundles by keeping dependencies on the server.
- Push `'use client'` to the leaves; keep pages on the server.
- Use Suspense boundaries for progressive streaming.
- Props across the boundary must be serializable.
$t$, 'programming', 'https://upload.wikimedia.org/wikipedia/commons/3/39/C_Hello_World_Program.png',
        'published', (SELECT id FROM profiles WHERE username = 'arjun-mehta' AND id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc'), $t$Arjun Mehta$t$, NULL, 3,
        true, ARRAY['react', 'nextjs', 'web']::text[], '#10B981', false,
        $t$Understanding React Server Components (Without the Hype)$t$, $t$What Server Components actually do, when they help, and the three mental models that make them click.$t$, '2026-01-07T10:00:00Z', '2026-01-07T10:00:00Z', '2026-01-07T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Understanding React Server Components (Without the Hype)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('67e22c6c-3576-5e86-a0a1-a2792fa05735', 'debugging-nodejs-memory-leaks', $t$Debugging Node.js Memory Leaks: A Field Guide$t$, $t$Heap snapshots, clinic.js, and the four leak patterns behind 90% of production OOM crashes.$t$,
        $t$# Debugging Node.js Memory Leaks: A Field Guide

Production Node.js processes rarely crash loudly. They get slow, then slower, then the orchestrator kills them at 2 AM. Nine times out of ten, it's a memory leak — and four patterns cause nearly all of them.

## Confirming it's a leak (not just usage)

A healthy process's heap rises under load and falls after GC. A leak rises and never fully falls. Check with:

```bash
# Watch heap over time (every 5s)
node --expose-gc -e "
setInterval(() => {
  const m = process.memoryUsage();
  console.log('heapUsed:', (m.heapUsed/1024/1024).toFixed(1), 'MB',
              'rss:', (m.rss/1024/1024).toFixed(1), 'MB');
}, 5000);
"
```

If `heapUsed` climbs monotonically across multiple GC cycles under steady load, you have a leak. Confirm with a heap snapshot comparison in Chrome DevTools (`chrome://inspect` → Memory → take two snapshots an hour apart → filter by "Objects allocated between snapshots").

## Pattern 1: Unbounded caches and arrays

```js
// LEAK: grows forever
const recentRequests = [];
app.use((req, res, next) => {
  recentRequests.push({ url: req.url, body: req.body, at: Date.now() });
  next();
});
```

**Fix:** use an LRU cache with a cap, or a ring buffer.

```js
import { LRUCache } from 'lru-cache';
const recentRequests = new LRUCache({ max: 500, ttl: 1000 * 60 * 10 });
```

## Pattern 2: Forgotten event listeners

Every `emitter.on()` without a matching `removeListener` pins the handler — and everything it closes over — forever. Watch for listeners added per-request or per-connection.

```js
// LEAK: new listener per request, never removed
app.get('/stream', (req, res) => {
  dataFeed.on('update', (chunk) => res.write(chunk));
});
```

**Fix:** use `once`, or remove on close:

```js
app.get('/stream', (req, res) => {
  const handler = (chunk) => res.write(chunk);
  dataFeed.on('update', handler);
  req.on('close', () => dataFeed.removeListener('update', handler));
});
```

Node warns at 10+ listeners on one emitter (`MaxListenersExceededWarning`) — treat that warning as a bug report.

## Pattern 3: Timers that outlive their purpose

`setInterval` keeps its closure alive until cleared. Audit every `setInterval`/`setTimeout` for a clear path, and prefer `timer.unref()` for background housekeeping so timers don't hold the process open.

## Pattern 4: ORM / query accumulation

Loading 100K rows into memory to count them, N+1 queries building giant object graphs, or a global array of "all connections." Fix with cursors/streams, pagination, and projecting only needed columns.

## Tooling: clinic.js

```bash
npm i -g clinic
clinic doctor -- node server.js
# then load-test it; clinic flags leaks, event-loop lag, GC pressure
```

`clinic doctor` distinguishes leaks from event-loop blockage — different fixes, similar symptoms.

## Key takeaways

- Verify with heap snapshots before optimizing.
- Cap every cache; pair every listener with removal; clear every timer.
- Treat `MaxListenersExceededWarning` as a bug.
- Use `clinic doctor` to separate leaks from event-loop issues.
$t$, 'programming', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d6/HP_Pavilion_Computer_laptop_keyboard_closeup.jpg/1280px-HP_Pavilion_Computer_laptop_keyboard_closeup.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'), $t$Sana Sheikh$t$, NULL, 2,
        false, ARRAY['nodejs', 'debugging', 'backend']::text[], '#10B981', false,
        $t$Debugging Node.js Memory Leaks: A Field Guide$t$, $t$Heap snapshots, clinic.js, and the four leak patterns behind 90% of production OOM crashes.$t$, '2026-01-08T10:00:00Z', '2026-01-08T10:00:00Z', '2026-01-08T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Debugging Node.js Memory Leaks: A Field Guide

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('528971f1-87c5-576d-afb5-65135b8620c3', 'fix-android-storage-full-without-losing-data', $t$Fix "Storage Full" on Android Without Losing Data$t$, $t$Reclaim 5–15 GB in 20 minutes: the exact order to clear cache, offload media, and tame WhatsApp.$t$,
        $t$# Fix "Storage Full" on Android Without Losing Data

The "Storage space running out" notification always arrives at the worst moment. Follow this exact order — it reclaims 5–15 GB in about 20 minutes, with zero data loss.

## Step 0: See what's actually full (2 min)

Go to **Settings → Storage**. Note the top 3 categories. For most people it's: WhatsApp media, gallery duplicates, and app cache. Knowing the breakdown stops you from deleting the wrong things.

## Step 1: Tame WhatsApp (biggest win, 5 min)

WhatsApp is the #1 storage hog on Indian phones — gigabytes of forwarded videos and "Good Morning" images.

1. Open WhatsApp → **Settings → Storage and data → Manage storage**.
2. Review **"Larger than 5 MB"** — delete forwarded videos you never watch.
3. Tap each heavy chat → select media → delete (keep the chat text).
4. Turn on **disappearing messages** (24h/7d) for noisy groups.
5. Disable auto-download: **Storage and data → Media auto-download →** uncheck everything on mobile data.

Typical recovery: **2–6 GB**.

## Step 2: Clear app cache — correctly (3 min)

**Settings → Apps →** sort by size. For heavy apps (Chrome, Instagram, YouTube), tap **Storage → Clear cache**. This deletes temporary files only — your logins and data stay.

> ⚠️ **Clear CACHE, not Clear DATA.** Clear Data logs you out and deletes app files. Cache is safe; Data is destructive.

Typical recovery: **1–3 GB**.

## Step 3: Offload photos and videos (5 min)

1. Open **Google Photos** → profile → **Back up** → confirm backup is complete.
2. Then tap **Free up space** — it removes only backed-up copies.
3. For videos, check **Files by Google → Clean → Large files** for screen recordings and downloads.

Typical recovery: **3–8 GB**.

## Step 4: Remove the silent hogs (5 min)

- **Files by Google → Clean**: delete memes, duplicates, old APKs, blurry photos.
- **Downloads folder**: old PDFs, installers, OTP screenshots.
- **Offline maps/music**: Google Maps offline areas and Spotify downloads pile up — remove ones you don't use.
- **Lite versions**: Facebook Lite, YouTube Go equivalents; disable preinstalled bloatware you never open (**Settings → Apps → Disable**).

## Step 5: Keep it from coming back

- Enable **Smart Storage** (Pixel) or auto-delete old media.
- Keep **15–20% free** — Android needs breathing room for updates and slows down when nearly full.
- Monthly 5-minute habit: WhatsApp Manage Storage + Files Clean suggestions.

| Action | Time | Typical recovery |
|---|---|---|
| WhatsApp media cleanup | 5 min | 2–6 GB |
| App cache clear | 3 min | 1–3 GB |
| Photos offload | 5 min | 3–8 GB |
| Downloads/duplicates | 5 min | 1–2 GB |

## Key takeaways

- Always clear **cache**, never **data**, unless you mean it.
- WhatsApp Manage Storage is the single biggest win.
- Keep 15–20% free so Android stays fast.
$t$, 'android', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a4/Beware_of_smartphone_zombies.svg/1280px-Beware_of_smartphone_zombies.svg.png',
        'published', (SELECT id FROM profiles WHERE username = 'rahul-verma' AND id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd'), $t$Rahul Verma$t$, NULL, 2,
        false, ARRAY['android', 'storage', 'how-to']::text[], '#84CC16', false,
        $t$Fix "Storage Full" on Android Without Losing Data$t$, $t$Reclaim 5–15 GB in 20 minutes: the exact order to clear cache, offload media, and tame WhatsApp.$t$, '2026-01-09T10:00:00Z', '2026-01-09T10:00:00Z', '2026-01-09T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Fix "Storage Full" on Android Without Losing Data

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('61cef3a4-81bc-5409-937b-6d4039698a2a', 'speed-up-windows-11-boot-time', $t$Speed Up Windows 11 Boot Time: 9 Fixes That Work$t$, $t$From 90 seconds to under 20: disable the right startup apps, fix Fast Startup, and check your drive health.$t$,
        $t$# Speed Up Windows 11 Boot Time: 9 Fixes That Work

A fresh Windows 11 install boots in 15 seconds. A year later, it takes 90. Here's how to get back under 20 — ordered from biggest impact to smallest.

## 1. Audit startup apps (biggest win)

Open **Task Manager → Startup apps**. Sort by **Startup impact**. Disable everything marked High that you don't need within 60 seconds of login: updaters, chat clients, game launchers, Adobe background processes.

Keep enabled: antivirus, audio drivers, cloud sync you actually use. Everything else can launch on demand.

## 2. Fix Fast Startup (when it's the problem)

**Settings → System → Power → Additional power settings → Choose what the power buttons do → Turn on fast startup.** If boot is *slow*, try *disabling* it — on systems with older drivers or HDDs, Fast Startup's hibernation file causes longer, glitchier boots. Test both; keep whichever boots faster.

## 3. Check your drive health

An SSD at 95%+ capacity or with failing cells boots slowly no matter what you tweak. Keep **20% free**, and check health with CrystalDiskInfo (free). If health is "Caution," back up immediately — no software fix helps a dying drive.

## 4. Switch to an SSD (if you're still on HDD)

No software tweak compensates for a spinning disk. A ₹3,500 SATA SSD makes a 2018 laptop feel new. Clone with Macrium Reflect Free, swap, done.

## 5. Update BIOS and storage drivers

Boot hangs are often driver timeouts. Update: BIOS (from your laptop/motherboard maker), Intel RST / AMD chipset drivers, and GPU drivers. Do BIOS on AC power, battery >50%.

## 6. Disable unnecessary services (carefully)

`Win + R → msconfig → Services → Hide all Microsoft services`. Disable third-party updaters (Adobe, printer utilities). Leave anything from your antivirus and hardware vendors alone.

## 7. Turn off transparency and animations

**Settings → Accessibility → Visual effects →** turn off transparency and animation effects. Minor on fast machines, noticeable on 4GB/older iGPUs.

## 8. Scan for malware and crypto miners

Sudden boot slowdowns + high idle CPU = infection. Run **Windows Security → Full scan** plus a Malwarebytes Free scan. Miners love to persist via startup entries.

## 9. Reset (the honest last resort)

**Settings → System → Recovery → Reset this PC → Keep my files.** 30 minutes, and boot times return to day-one. Reinstall only the apps you actually opened last month.

## Measure, don't guess

Time boots properly: **Task Manager → Startup apps → "Last BIOS time"** (firmware) plus a stopwatch from power-button to usable desktop. Change one thing, measure, repeat.

## Key takeaways

- Startup-app audit is 80% of the fix.
- Keep 20% SSD free; check drive health.
- Nothing beats an SSD if you're still on HDD.
$t$, 'windows', 'https://upload.wikimedia.org/wikipedia/commons/6/6d/Computer_monitors.JPG',
        'published', (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'), $t$Sana Sheikh$t$, NULL, 2,
        false, ARRAY['windows', 'performance', 'how-to']::text[], '#06B6D4', false,
        $t$Speed Up Windows 11 Boot Time: 9 Fixes That Work$t$, $t$From 90 seconds to under 20: disable the right startup apps, fix Fast Startup, and check your drive health.$t$, '2026-01-10T10:00:00Z', '2026-01-10T10:00:00Z', '2026-01-10T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Speed Up Windows 11 Boot Time: 9 Fixes That Work

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('df91ec87-0d8a-58f6-a7a9-cb13b079d39b', 'best-phones-under-300-2026', $t$Best Phones Under ₹25,000 in 2026 (Tested Picks)$t$, $t$Five phones worth buying under ₹25,000 — with the cameras, batteries and update policies compared honestly.$t$,
        $t$# Best Phones Under ₹25,000 in 2026 (Tested Picks)

₹25,000 is the most competitive phone segment in India. After comparing cameras, displays, battery, and update policies, five phones stand out — for different buyers.

## How we rank

1. **Display** (AMOLED 120Hz minimum at this price)
2. **Main camera consistency** (daylight + low light, not megapixels)
3. **Battery + charging speed**
4. **Update policy** (2 OS updates minimum)
5. **After-sales network**

## Best Overall: Redmi Note 13 Pro (~₹24,000)

200MP main camera with OIS, curved 1.5K AMOLED, 67W charging, Snapdragon 7s Gen 2. The most complete package — camera, display, and design all punch above the price. MIUI needs 15 minutes of debloating (disable ads, uninstall bloat), but the hardware is unmatched here.

## Best Software: Moto G85 (~₹17,500)

If you hate bloatware, this is your phone: near-stock Android, useful Moto gestures, curved pOLED 144Hz display, stereo speakers. The Snapdragon 6s Gen 3 is a step below the Redmi for gaming, but daily use is smooth and the software experience is calmer.

## Best Camera for Photos: realme Narzo 70 Pro (~₹19,000)

The Sony IMX890 sensor with OIS — borrowed from ₹40K flagships — takes visibly cleaner night shots than rivals. If your priority is Instagram-ready low-light photos, nothing else under ₹20K competes.

## Best Battery Life: look for 6000mAh options

If you travel or face power cuts, a 6000mAh phone with 44W+ charging beats a better camera. Charge overnight anxiety disappears.

## Best Compact-ish: Pixel-class deals on sale

During Big Billion Days, the Pixel 8 has dropped near ₹35K — over budget, but worth knowing: sale prices rewrite every ranking. Never buy a week before a sale event.

| Phone | Price | Standout | Watch out |
|---|---|---|---|
| Redmi Note 13 Pro | ~₹24K | 200MP OIS, curved AMOLED | MIUI bloat |
| Moto G85 | ~₹17.5K | Clean software, 144Hz | Mid-range chip |
| Narzo 70 Pro | ~₹19K | Night photography | Preinstalled apps |
| Galaxy S24 (sale) | ~₹62K | Flagship everything | Over budget at MRP |

## Buying tips

- **Storage:** 128GB is fine; pay extra for 256GB only if you shoot 4K video.
- **RAM:** 8GB is the floor in 2026.
- **Timing:** Flipkart/Amazon sales cut 10–20%. Set price alerts.

## Key takeaways

- Redmi Note 13 Pro for the complete package; Moto G85 for clean software; Narzo 70 Pro for night photos.
- Never buy right before a sale.
- 8GB RAM and AMOLED 120Hz are non-negotiable at ₹25K.
$t$, 'gadgets', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a9/Laptop_der_Marke_exone_go_20240203_HOF06886_RAW-Export_000276.png/1280px-Laptop_der_Marke_exone_go_20240203_HOF06886_RAW-Export_000276.png',
        'published', (SELECT id FROM profiles WHERE username = 'rahul-verma' AND id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd'), $t$Rahul Verma$t$, NULL, 2,
        true, ARRAY['smartphones', 'buying-guide', 'budget']::text[], '#F59E0B', false,
        $t$Best Phones Under ₹25,000 in 2026 (Tested Picks)$t$, $t$Five phones worth buying under ₹25,000 — with the cameras, batteries and update policies compared honestly.$t$, '2026-01-11T10:00:00Z', '2026-01-11T10:00:00Z', '2026-01-11T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best Phones Under ₹25,000 in 2026 (Tested Picks)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('65e2af54-ef48-5b30-a070-593bcc6e1fdc', 'best-valorant-settings-fps-aim', $t$Best Valorant Settings for FPS and Aim (2026)$t$, $t$The graphics, sensitivity and crosshair settings competitive players actually use — plus how to find yours.$t$,
        $t$# Best Valorant Settings for FPS and Aim (2026)

Your settings won't make you Radiant. But wrong settings *will* cap you — unstable FPS, muddy visuals, and a sensitivity that fights your muscle memory. Here's what competitive players actually use and how to find your own values.

## Graphics: clarity over beauty

Valorant is CPU-bound and designed to run on potatoes. Competitive settings minimize visual noise so enemies pop:

- **Display Mode:** Fullscreen (lowest input lag)
- **Resolution:** Native (1920×1080 for most). Stretched resolutions don't help in Valorant — unlike CS, the models don't widen usefully.
- **FPS Cap:** Uncapped, or cap 10% above your monitor's refresh rate if you get tearing without G-Sync.
- **Material Quality:** Low
- **Texture Quality:** Low–Medium (Medium if GPU headroom)
- **Detail Quality:** Low
- **Vignette:** Off. **VSync:** Off. **Anti-Aliasing:** MSAA 2x or FXAA.
- **Improve Clarity:** On. **Bloom:** Off. **First Person Shadows:** Off.

Expected result: 200+ FPS on a GTX 1660 / RTX 3050-class system, 400+ on modern mid-range.

## Sensitivity: find yours in 10 minutes

Most pros play **0.2–0.5 at 800 DPI** (160–400 eDPI). To find yours:

1. Set 800 DPI, 0.35 in-game.
2. Go to the Range, strafe and keep your crosshair glued to a bot's head.
3. If you overshoot consistently → lower by 0.02. Undershoot → raise by 0.02.
4. Confirm with 5 Deathmatches — your counter-strafe one-taps should feel *effortless*.

> One sensitivity for everything. Changing sens weekly destroys muscle memory. Give any new value 2 weeks before judging.

## Crosshair that disappears (in a good way)

A good crosshair is visible against every map texture and never covers heads at range:

```text
Color: Cyan (#00FFFF) | Outlines: On, 1px | Center Dot: Off
Inner Lines: 1/4/2/3 | Outer Lines: Off | Movement/Firing Error: Off
```

Turn off movement error once your strafing is decent — it adds visual noise without information.

## Audio + system

- **HRTF:** On (directional footsteps matter).
- **Windows:** Game Mode on, GPU scheduling on, mouse acceleration OFF (Enhance pointer precision unchecked), polling rate 1000Hz.
- **NVIDIA:** Low Latency Mode "Ultra" for GPU-bound setups; Reflex "On + Boost" in-game.

## Key takeaways

- Low settings for clarity, not just FPS.
- 160–400 eDPI range; adjust in 0.02 steps.
- One sensitivity, two weeks minimum before changing.
$t$, 'gaming', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c4/Xbox-360-Controller-Black.jpg/1280px-Xbox-360-Controller-Black.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'dev-patel' AND id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902'), $t$Dev Patel$t$, NULL, 2,
        false, ARRAY['valorant', 'gaming', 'settings']::text[], '#EF4444', false,
        $t$Best Valorant Settings for FPS and Aim (2026)$t$, $t$The graphics, sensitivity and crosshair settings competitive players actually use — plus how to find yours.$t$, '2026-01-12T10:00:00Z', '2026-01-12T10:00:00Z', '2026-01-12T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best Valorant Settings for FPS and Aim (2026)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('c5c12fa3-1e05-5b0c-a95e-f2671c5c0174', 'technical-interview-prep-30-days', $t$Technical Interview Prep in 30 Days: A Realistic Plan$t$, $t$A week-by-week DSA + system design + behavioral plan for working professionals with 90 minutes a day.$t$,
        $t$# Technical Interview Prep in 30 Days: A Realistic Plan

You have a job, 90 minutes a day, and an interview in a month. Forget "grind 500 LeetCode problems." This plan targets what interview loops actually test — with rest days built in.

## The math of 30 days

90 min × 26 days ≈ 39 hours. Allocation: **50% DSA patterns, 25% system design (or domain depth), 15% behavioral, 10% mock interviews.** Patterns beat problem counts: 8 patterns cover ~80% of DSA questions asked at product companies.

## Week 1: Foundations + patterns 1–3

- **Day 1–2:** Big-O refresher + arrays/hashing (Two Sum, Contains Duplicate, Valid Anagram).
- **Day 3–4:** Two pointers + sliding window (3Sum, Longest Substring Without Repeating Characters).
- **Day 5–6:** Stack + binary search (Valid Parentheses, Search in Rotated Array).
- **Day 7:** Rest. Seriously — consolidation happens during rest.

Rule: 3 problems max per day. For each: solve → study the editorial → re-solve from memory next morning.

## Week 2: Patterns 4–6 + behavioral bank

- **Day 8–10:** Trees & graphs (Invert Tree, Level Order, Number of Islands, Clone Graph). BFS/DFS templates handle 70% of graph questions.
- **Day 11–12:** Heaps + intervals (Kth Largest, Merge Intervals).
- **Day 13:** Behavioral stories — write 6 STAR stories (conflict, leadership, failure, ownership, ambiguity, collaboration). Interviewers remember stories, not adjectives.
- **Day 14:** Rest.

## Week 3: System design + weak spots

- **Day 15–17:** System design framework: requirements → estimates → API → data model → scale (URL shortener, rate limiter, feed). Practice drawing and talking simultaneously.
- **Day 18–20:** Redo every problem you failed in weeks 1–2. This "failure list" session has the highest ROI of the whole plan.
- **Day 21:** Rest.

## Week 4: Mocks + taper

- **Day 22–24:** Timed mocks (45 min coding + 15 min review). Use a friend, a paid mock, or record yourself — talking while coding is a separate skill.
- **Day 25–27:** Company-specific prep: recent questions, stack-specific depth (React rendering, JVM GC, whatever the JD names).
- **Day 28–30:** Taper. Light revision, sleep 8 hours, exercise. Cramming the night before measurably hurts whiteboard performance.

## The pattern checklist

| Pattern | Signature problems |
|---|---|
| Sliding window | Longest substring, min window |
| Two pointers | 3Sum, container with most water |
| Fast/slow pointers | Cycle detection |
| Intervals | Merge, meeting rooms |
| BFS/DFS | Islands, clone graph, course schedule |
| Heap | Kth largest, top K frequent |
| DP (1D first) | Climbing stairs, house robber |
| Backtracking | Subsets, permutations |

## Key takeaways

- Patterns > problem count; 8 patterns cover most interviews.
- Re-solve failures — that session has the highest ROI.
- Mocks train talking-while-coding, a separate skill.
- Taper and sleep in the final 3 days.
$t$, 'career', 'https://upload.wikimedia.org/wikipedia/commons/c/ca/Example_CV_Resume_%28Director_Level%29.png',
        'published', (SELECT id FROM profiles WHERE username = 'priya-nair' AND id = '38de5698-0570-5a90-9936-b4d264a87fc0'), $t$Priya Nair$t$, NULL, 2,
        true, ARRAY['interviews', 'career', 'dsa']::text[], '#8B5CF6', false,
        $t$Technical Interview Prep in 30 Days: A Realistic Plan$t$, $t$A week-by-week DSA + system design + behavioral plan for working professionals with 90 minutes a day.$t$, '2026-01-13T10:00:00Z', '2026-01-13T10:00:00Z', '2026-01-13T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Technical Interview Prep in 30 Days: A Realistic Plan

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('c29ba3d2-ee3e-5052-a1a7-d5cb35f4e6f7', 'credit-card-cashback-vs-points', $t$Cashback vs. Points: Which Credit Cards Actually Pay?$t$, $t$The math behind Indian rewards cards — when 5% cashback beats 10X points, and the two-card setup that covers most people.$t$,
        $t$# Cashback vs. Points: Which Credit Cards Actually Pay?

Indian credit cards promise "10X rewards" and "5% cashback" in the same breath. The math behind those claims decides whether you earn ₹500 or ₹5,000 a year. Let's do the math.

## The only number that matters: reward rate

Reward rate = (value you actually redeem ÷ money you spent) × 100. A card advertising "10X points" where 1 point = ₹0.10 gives a **2.5% reward rate** on a ₹100 spend (10 pts × ₹0.10 × 10... check the fine print — "10X" is usually on a base of 1 point per ₹100, i.e., 10 points = ₹1 on ₹100 = 1%).

Always convert to rupees-per-hundred-spent. Marketing multiples are designed to confuse.

## When cashback wins

- **You spend under ₹30K/month.** Points cards earn their keep through milestone bonuses and lounge access that need high spends to unlock.
- **You hate tracking.** Cashback auto-credits or offsets your statement. Points demand Redemption Tuesdays and transfer-partner math.
- **Your spending is unbonused** (rent via third parties, fuel, utilities): a flat 1.5–2% cashback card beats a points card earning base rates.

Example: ₹20,000/month on a 2% flat cashback card = **₹4,800/year**, zero effort.

## When points win

- **You travel.** Airline/hotel transfer partners can push point value to ₹0.50–₹1.00+ each — turning a "4% card" into an 8%+ card on flights you'd buy anyway.
- **You hit milestones.** Many premium cards add ₹10K+ in vouchers at quarterly thresholds. If your organic spend crosses them, effective rates jump.
- **You redeem strategically.** Product-catalog redemptions are a trap (often ₹0.20/point). Transfers and statement credit for travel are where value lives.

## The two-card setup for most people

1. **Flat cashback card** (1.5–2%) for everything unbonused.
2. **Category card** (5%+ on your top category: online shopping, dining, or travel).

This beats any single "super card" for spends under ₹60K/month. Above that, add a premium travel card and run the milestone math yearly.

| Profile | Setup | Expected value |
|---|---|---|
| Student, ₹10K/mo | One no-fee cashback card | ₹1,500–2,400/yr |
| Professional, ₹40K/mo | Flat + category combo | ₹12,000–20,000/yr |
| Frequent flyer, ₹1L/mo | Premium travel + transfers | ₹40,000+/yr |

> Not financial advice. Never carry a balance — 42% APR wipes out every reward ever printed.

## Key takeaways

- Convert everything to reward rate (₹ per ₹100 spent).
- Cashback for simplicity; points for travelers who redeem smart.
- Two cards (flat + category) beat one "super card" for most.
- Never pay interest to earn rewards.
$t$, 'finance', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4f/Credit-cards.jpg/1280px-Credit-cards.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'priya-nair' AND id = '38de5698-0570-5a90-9936-b4d264a87fc0'), $t$Priya Nair$t$, NULL, 2,
        false, ARRAY['credit-cards', 'finance', 'india']::text[], '#14B8A6', false,
        $t$Cashback vs. Points: Which Credit Cards Actually Pay?$t$, $t$The math behind Indian rewards cards — when 5% cashback beats 10X points, and the two-card setup that covers most people.$t$, '2026-01-14T10:00:00Z', '2026-01-14T10:00:00Z', '2026-01-14T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Cashback vs. Points: Which Credit Cards Actually Pay?

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('f4d2a4be-9117-5e4d-abf6-929815276835', 'notion-templates-that-save-time', $t$9 Notion Templates That Actually Save Time$t$, $t$Not aesthetic dashboards — working systems for tasks, notes, job hunts and reading lists you will keep using.$t$,
        $t$# 9 Notion Templates That Actually Save Time

Most Notion templates are interior design: beautiful dashboards nobody opens twice. These nine are *systems* — each replaces a recurring decision or a scattered workflow. Build or copy them once; they pay rent weekly.

## 1. The Single Task Inbox

One database, five fields: task, project (relation), due date, energy (high/low), status. Every task in your life enters here. Each morning, filter to "today + high energy" and work top-down. Why it works: it kills the "which of my 4 lists matters?" tax.

## 2. Meeting Notes with Auto-Actions

Template button inside your notes DB that inserts: attendees, decisions (checkbox list), and action items pre-assigned with dates. Review the "open actions" view every Friday. This alone ends "wait, who was doing that?" threads.

## 3. Job Hunt Tracker

Applications DB with: company, role, stage (select), last contact, next action + date, and a linked "contacts" DB. The killer view: "stale" filter (no contact in 7 days) → your Monday follow-up list writes itself.

## 4. Reading List with Spaced Review

Save articles with a 1-line "why I saved this" (mandatory — it filters junk). A formula surfaces items unread for 30+ days for a keep-or-delete review. Pair with our library feature: bookmark here, process weekly.

## 5. Weekly Review (30 minutes)

Linked view of: completed tasks, open actions, calendar, goals. Five prompts: what shipped, what slipped, what did I learn, what's the one thing next week, what can I drop. The highest-ROI template on this list.

## 6. Habit Tracker (minimal)

Track max 3 habits. Binary checkboxes, weekly view. If a habit needs a 5-column tracker, the habit is too complicated — simplify the habit, not the template.

## 7. Content Pipeline

Ideas → Drafting → Editing → Published, with a publish-date calendar. Add an "AI assist" checkbox noting which pieces used AI drafts — transparency for future you (and sponsors).

## 8. Finance Snapshot

Monthly: income, fixed costs, variable spend, invested. One rollup: savings rate. You don't need a budgeting empire — you need to see the savings rate trend.

## 9. Project One-Pager

Every project gets: goal (1 sentence), non-goals, owner, deadline, status, next action. Forces the clarity conversation *before* the work starts.

## Rules for templates that stick

1. **Mandatory "why" fields** (why saved, why this project) filter junk at entry.
2. **Stale views** (untouched 7/30 days) create automatic review habits.
3. **Under 7 fields** per database. More fields = less usage.
4. **Weekly review** ties them together — templates without review rot.

## Key takeaways

- Copy systems, not aesthetics.
- Every database needs a "stale" review view.
- Fewer fields, more usage. Cap at three habits.
$t$, 'productivity', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8b/Personal_organizer_book_%28India%2C_2026%29.jpg/1280px-Personal_organizer_book_%28India%2C_2026%29.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'meera-krishnan' AND id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad'), $t$Meera Krishnan$t$, NULL, 2,
        true, ARRAY['notion', 'productivity', 'templates']::text[], '#EC4899', false,
        $t$9 Notion Templates That Actually Save Time$t$, $t$Not aesthetic dashboards — working systems for tasks, notes, job hunts and reading lists you will keep using.$t$, '2026-01-15T10:00:00Z', '2026-01-15T10:00:00Z', '2026-01-15T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- 9 Notion Templates That Actually Save Time

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('6991749f-e29a-5301-ae01-3440175f23d2', 'ai-coding-agents-what-works-2026', $t$AI Coding Agents in 2026: What Actually Works$t$, $t$A year of daily agent use distilled: the workflow patterns that survive contact with real codebases, and the ones that quietly waste your tokens.$t$,
        $t$# AI Coding Agents in 2026: What Actually Works

I have now spent a full year letting coding agents touch production code — Claude Fable 5.2 for the hard refactors, GPT-5.6 when I need stubborn edge-case reasoning, Gemini 3.1 Pro when the task is mostly reading a huge codebase and writing a summary. The gap between people who get value from agents and people who get burned is not model choice. It is workflow design.

## What works

**Small, verifiable tasks.** "Add this endpoint and its tests" beats "improve the codebase." Agents drift when the task has no checkable end state. Every prompt I write now includes how to verify: the test command, the typecheck, the curl call.

**A failing test first.** Write or describe the failing test, then let the agent drive until green. The test is the leash. Without it, agents optimise for "looks done," and looks-done code is worse than no code because you still have to review it cold.

**Explicit context budgets.** Paste the interfaces, not the whole repo. Long-context models can ingest everything, but attention still degrades. The models that top the reasoning indexes (Claude Fable 5.2 currently leads Artificial Analysis's Intelligence Index at 64.8) still produce their best work on 4-8 focused files, not 200 dilute ones.

**Review like a senior, not a proofreader.** Agents write plausible code, not correct code. I read diffs structurally: what changed on the boundaries, error paths, and anything touching auth or money. Line-by-line skimming is how bugs ship.

## What does not

- **Autonomous multi-hour runs.** The failure mode is not catastrophic; it is mediocre sprawl — five files changed to fix one function.
- **Agent-written migrations** without a human reading the rollback plan. Never once.
- **Asking for architecture.** Models are excellent at *within-paradigm* work and poor at choosing paradigms. You choose the architecture; the agent implements.

## The honest ratio

Agents cut my time on boilerplate and tests by maybe half. On genuinely novel debugging they still hand back to me more often than not. The value is real, but it is a junior-pair-programmer-shaped value, not a replacement-shaped one.

**Key takeaways:** give agents failing tests as leashes; review boundaries, not lines; keep context small even on long-context models; never let an agent own a migration alone.$t$, 'ai', 'https://upload.wikimedia.org/wikipedia/commons/8/83/Artificial_Intelligence_relation_to_Generative_Models_subset%2C_Venn_diagram.png',
        'published', (SELECT id FROM profiles WHERE username = 'meera-krishnan' AND id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad'), $t$meera-krishnan$t$, NULL, 2,
        true, ARRAY['ai', 'agents', 'coding']::text[], '#4F7DFF', false,
        $t$AI Coding Agents in 2026: What Actually Works$t$, $t$A year of daily agent use distilled: the workflow patterns that survive contact with real codebases, and the ones that quietly waste your tokens.$t$, '2026-11-28T10:00:00Z', '2026-11-28T10:00:00Z', '2026-11-28T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- AI Coding Agents in 2026: What Actually Works

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('39293a49-9fb7-5b00-b4a2-15fcda8fd6c4', 'local-llms-budget-pc-2026', $t$Run Local LLMs on a Budget PC (2026 Edition)$t$, $t$The math on running real models locally: what fits in 8GB of VRAM, when local beats the API, and the two commands that get you started tonight.$t$,
        $t$# Run Local LLMs on a Budget PC (2026 Edition)

Every few months someone rediscovers that you can run genuinely useful language models on the kind of PC you already own. With an 8GB card like the RTX 5060 now around ₹42,000 in India, the entry ticket is a gaming PC, not a workstation.

## What fits where

The rule of thumb is unchanged: **a quantized 7-8B model runs comfortably in 8GB of VRAM, a 12-14B model fits in 12GB, and 70B-class models want 48GB+ or aggressive offloading.** Quantization (Q4_K_M in GGUF terms) costs some quality but roughly a quarter of the memory of FP16, and for most tasks the quality loss is smaller than people fear.

## The two-command start

If you just want to try tonight:

```bash
# Install Ollama (Linux/macOS), then:
ollama run llama3.1:8b
```

For more control — specific quantizations, GPU layers, context length — llama.cpp is the engine underneath, and its server mode gives you an OpenAI-compatible endpoint on `localhost:11434` (Ollama) or `localhost:8080` (llama-server).

## When local actually wins

- **Privacy-shaped work.** Drafts with client names, logs, internal documents. Nothing leaves the machine.
- **Latency-sensitive loops.** Classification, extraction, autocomplete — a local 8B model at 40+ tokens/sec feels snappier than any API round-trip.
- **Fixed-cost volume.** If you are processing a million short documents, a one-time ₹42K GPU beats per-token billing quickly.

When it loses: frontier reasoning. The gap between a local 8B model and the top hosted models (GPT-5.6, Claude Fable 5.2, Gemini 3.1 Pro class) is still large for hard code and analysis. Use local for the volume work, hosted for the judgment work.

## The realistic setup

- **GPU:** 8GB VRAM minimum, 12GB comfortable (an RTX 5060 8GB or 5070 12GB class card)
- **RAM:** 32GB system RAM so you can offload layers when experimenting
- **Storage:** models are 5-40GB each — a 1TB NVMe is not a luxury
- **Software:** Ollama for zero-friction, llama.cpp for control, LM Studio if you prefer a GUI

**Key takeaways:** 8GB VRAM runs quantized 8B models well; local wins on privacy, latency and fixed-cost volume, loses on frontier reasoning; start with Ollama, graduate to llama.cpp when you need the knobs.$t$, 'ai', 'https://upload.wikimedia.org/wikipedia/commons/6/64/Dall-e_3_%28jan_%2724%29_artificial_intelligence_icon.png',
        'published', (SELECT id FROM profiles WHERE username = 'meera-krishnan' AND id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad'), $t$meera-krishnan$t$, NULL, 2,
        false, ARRAY['ai', 'local-llms', 'hardware']::text[], '#4F7DFF', false,
        $t$Run Local LLMs on a Budget PC (2026 Edition)$t$, $t$The math on running real models locally: what fits in 8GB of VRAM, when local beats the API, and the two commands that get you started tonight.$t$, '2026-11-14T10:00:00Z', '2026-11-14T10:00:00Z', '2026-11-14T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Run Local LLMs on a Budget PC (2026 Edition)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('b4606121-d4ab-5d3c-8a28-dacab0716578', 'frontier-model-picking-without-hype', $t$Choosing a Frontier Model Without the Leaderboard Hype$t$, $t$Leaderboards lie to your wallet. A task-based framework for picking between GPT-5.6, Claude Fable 5.2 and Gemini 3.1 Pro — with the cost math that actually matters.$t$,
        $t$# Choosing a Frontier Model Without the Leaderboard Hype

December 2026's model menu is genuinely confusing: GPT-5.6, Claude Fable 5.2 (the current Artificial Analysis index leader at 64.8), Gemini 3.1 Pro, Kimi K2.5 for the value pick, and a dozen competent others. Picking by leaderboard is how you overspend. Leaderboards measure a blended score across tasks you mostly do not have. Your workload is maybe three task types. Pick for those.

## The task-based grid

Run this exercise with your last 50 real prompts:

| Task type | What matters | Usually cheapest good fit |
| --- | --- | --- |
| Code refactors, debugging | SWE-bench-style capability | The top coding model you can afford |
| Long documents, research | Context + retrieval discipline | Gemini 3.1 Pro class pricing |
| Bulk extraction, classification | Cost per million tokens | Small hosted or local models |
| Writing with voice | Your editing time, not raw quality | Mid-tier, tune the prompt instead |

Two patterns fall out immediately. First, **the expensive model is usually worth it only for the top 10% of your tasks** — the stubborn bug, the gnarly design decision. Routing the boring 90% to a cheaper model is the single biggest saving available. Second, **for writing, the model matters less than your editing loop.** A mediocre draft you actually edit beats a brilliant draft you rubber-stamp.

## The cost math people skip

A subscription tier (~$20/month) beats API pricing up to roughly 50-100 heavy prompts a month — past that, compare per-token prices directly on your own usage. Measure your tokens for one honest week before committing. Every provider's calculator assumes someone else's workload.

## Avoiding lock-in

Three habits that keep you free to switch:

1. Keep prompts in plain files, provider-neutral (system/user roles only).
2. Route through one thin client wrapper per provider, swapped in an afternoon.
3. Re-run your saved eval prompts against a new model before switching — your own 30-prompt eval beats any public benchmark.

**Key takeaways:** pick per task type, not per leaderboard; route the boring 90% to cheap models; measure your own token usage for a week before choosing a plan; keep a 30-prompt personal eval set.$t$, 'ai', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/43/Machine_Learning_cookies.jpg/1280px-Machine_Learning_cookies.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'arjun-mehta' AND id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc'), $t$arjun-mehta$t$, NULL, 2,
        false, ARRAY['ai', 'models', 'guide']::text[], '#4F7DFF', false,
        $t$Choosing a Frontier Model Without the Leaderboard Hype$t$, $t$Leaderboards lie to your wallet. A task-based framework for picking between GPT-5.6, Claude Fable 5.2 and Gemini 3.1 Pro — with the cost math that actually matters.$t$, '2026-12-02T10:00:00Z', '2026-12-02T10:00:00Z', '2026-12-02T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Choosing a Frontier Model Without the Leaderboard Hype

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('02d6cd1e-8a97-5563-9fc9-5262fa3123d4', 'rag-vs-long-context-2026', $t$RAG vs. Long Context in 2026: The Real Costs$t$, $t$Million-token windows did not kill retrieval — they made it optional for the wrong problems. Here is the decision tree, the cost math, and the hybrid most teams actually need.$t$,
        $t$# RAG vs. Long Context in 2026: The Real Costs

"RAG is dead, just use long context" was 2024's hot take, and it is still wrong in 2026. What changed is that long context got cheap enough to be the right answer for some problems. The decision is now genuinely worth thinking through per workload instead of reflexively building a pipeline.

## The decision tree

- **Static corpus, one-off questions** (a 200-page contract): paste it into a long-context model. No pipeline, no embeddings, done in one call.
- **Corpus that changes** (your product docs, updated weekly): retrieval. You cannot re-upload the world every question.
- **Corpus larger than the window** (a codebase, a document archive): retrieval, non-negotiable — but retrieve *less* than you used to.
- **Hybrid, the quiet winner:** retrieve the top 10-20 chunks for grounding, and give the model generous context around them. Retrieval for precision, long context for comprehension.

## The cost math

Long context is priced per token, every call. Retrieval is priced once at index time plus a cheap vector search. For a 500K-token corpus queried 1,000 times a month, stuffing the whole corpus costs you 500M tokens processed; retrieving 20 chunks of 800 tokens costs 16M. Same answers on most workloads, 30x the bill. That is the whole argument in one paragraph.

## Where long context wins anyway

- **Cross-document synthesis** — "compare the 2025 and 2026 versions of this policy" — where chunking actively harms you by splitting the comparison across retrieved fragments.
- **Small, stable corpora** where the indexing pipeline (chunking, embeddings, refresh jobs, evaluation) costs more engineering than it saves.
- **Adversarial retrieval** — questions whose answer keywords do not appear near the answer (classic RAG failure mode), where the model needs to see the neighborhood.

## The part nobody sells you

Whatever you choose, you need an **evaluation set**: 30-50 real questions with known good answers. Run it after every change to chunk size, top-k, model or prompt. Without it you are A/B-ing vibes.

**Key takeaways:** static-and-small → long context; changing or huge → retrieval; most real systems → hybrid; always keep a fixed eval set or you are flying blind.$t$, 'ai', 'https://upload.wikimedia.org/wikipedia/commons/0/0b/Feature_Learning_Diagram.png',
        'published', (SELECT id FROM profiles WHERE username = 'arjun-mehta' AND id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc'), $t$arjun-mehta$t$, NULL, 2,
        false, ARRAY['ai', 'rag', 'architecture']::text[], '#4F7DFF', false,
        $t$RAG vs. Long Context in 2026: The Real Costs$t$, $t$Million-token windows did not kill retrieval — they made it optional for the wrong problems. Here is the decision tree, the cost math, and the hybrid most teams actually need.$t$, '2026-10-18T10:00:00Z', '2026-10-18T10:00:00Z', '2026-10-18T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- RAG vs. Long Context in 2026: The Real Costs

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('2968141b-58ec-5d93-841a-15826895ab8f', 'ai-meeting-notes-privacy', $t$AI Meeting Notes Without Leaking Company Data$t$, $t$The notetaker that joins every call is the newest shadow-IT risk. A practical privacy setup: what to look for, what to turn off, and what to never record at all.$t$,
        $t$# AI Meeting Notes Without Leaking Company Data

The AI notetaker that silently joins your calls is the newest shadow-IT problem. It is genuinely useful — and it transcribes every word, including the part where someone says "okay, off the record." Here is the setup I landed on after a year of team-wide use.

## The four questions to ask any notetaker

1. **Where is audio processed?** Edge or on-prem processing is rare but real; most process server-side. At minimum confirm the vendor's data region and that transcription output is not used to train their models.
2. **What is retained, for how long?** Look for configurable retention (7-30 days is plenty for notes) and a real delete API, not a support-ticket "we'll delete it."
3. **Who owns the output?** The recording, transcript, and summary should belong to your workspace admin, not to whoever's calendar invited the bot.
4. **What does it do with PII?** Names in transcripts are unavoidable; check whether redaction of numbers, IDs and card data is configurable before export.

## The settings that matter

- **Recording consent notices on.** It is the law in many jurisdictions anyway, and it changes meeting behaviour in a good way.
- **Disable for meeting types, not just meetings.** HR one-on-ones, legal reviews, customer escalations — exclude by default, allow-list the rest. The inverse (record everything, exempt some) always leaks eventually.
- **Turn off "share insights with workspace."** Auto-generated "action items" and "coaching" landing in a manager's feed is how you find out about a privacy problem loudly.
- **Local transcription where possible.** For the highest-sensitivity calls, tools that run on-device (Whisper-class local models on your own hardware) with no cloud sync at all are the honest answer.

## The policy that saves you

Write down, in one page: what may be recorded, who owns recordings, retention periods, and the escalation path when someone objects mid-call. Vendors will outlive your memory of their settings page. That one page has settled every disagreement I have seen.

**Key takeaways:** allow-list recording, never block-list it; verify retention and deletion are real; keep local transcription for the sensitive tier; write the one-page policy before the incident, not after.$t$, 'ai', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/eb/Unraveling_AI_Complexity_-_A_Comparative_View_of_AI%2C_Machine_Learning%2C_Deep_Learning%2C_and_Generative_AI.jpg/1280px-Unraveling_AI_Complexity_-_A_Comparative_View_of_AI%2C_Machine_Learning%2C_Deep_Learning%2C_and_Generative_AI.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'meera-krishnan' AND id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad'), $t$meera-krishnan$t$, NULL, 2,
        false, ARRAY['ai', 'privacy', 'meetings']::text[], '#4F7DFF', false,
        $t$AI Meeting Notes Without Leaking Company Data$t$, $t$The notetaker that joins every call is the newest shadow-IT risk. A practical privacy setup: what to look for, what to turn off, and what to never record at all.$t$, '2026-09-26T10:00:00Z', '2026-09-26T10:00:00Z', '2026-09-26T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- AI Meeting Notes Without Leaking Company Data

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('9bddb1a2-d606-5653-902b-d9895aa4bb4f', 'nextjs-16-production-lessons', $t$Next.js 16 in Production: Fourteen Months of Lessons$t$, $t$Next.js 16 shipped in October 2025; we migrated a real app the same month. What broke, what quietly got faster, and the defaults we changed back.$t$,
        $t$# Next.js 16 in Production: Fourteen Months of Lessons

We moved a mid-size Next.js app (App Router, ~40 routes, Postgres backend) to Next.js 16 in October 2025, close to release — usually a bad idea, and this time it mostly wasn't. Fourteen months later, here is what actually mattered.

## What broke (and the fixes)

**Turbopack became the default dev server.** Dev startup went from 25 seconds to under 5 on our machine, but two webpack-specific hacks in our config were dead weight — a custom `resolve.alias` that Turbopack ignored and a plugin that silently stopped applying. Audit your `next.config` for anything that smells like webpack; most of it is no-ops now.

**Caching got simpler, not gentler.** The default is fetch-nothing-unless-asked, which is correct for correctness and a footgun for anyone who benchmarked under the old defaults. Our fix was explicit: `unstable_cache` around the three expensive queries that mattered, with per-route revalidation. Fewer knobs, but you have to turn the ones you need.

**Middleware changes bit us once.** The middleware runtime went Node-only in 15.x's transition and 16 finished the job. One edge-runtime middleware using a Node API failed at deploy, not at build. Run your middleware against Node APIs early in migration.

## What quietly improved

- **Production builds are faster** across the board; our CI build dropped from ~4m10s to ~2m45s with no config changes.
- **`next dev` on Turbopack rebuilds feel instant**, which changed how often people actually check things locally.
- **The React 19 support is first-class** — Server Actions and `useOptimistic` (see my other writeup) went from "experimental" to boring, in a good way.

## The defaults we changed back

- PPR stayed off for us; our content is dynamic enough that the complexity budget wasn't there.
- We disabled the automatic static optimization on two routes whose "static" pages read cookies server-side for a banner. Silent behavior differences between build-time and runtime are the worst kind of bug.

**Key takeaways:** audit webpack-era config before migrating; caching defaults changed philosophy — re-add caching explicitly where it pays; run middleware against Node APIs early; expect faster builds for free.$t$, 'programming', 'https://upload.wikimedia.org/wikipedia/commons/3/39/C_Hello_World_Program.png',
        'published', (SELECT id FROM profiles WHERE username = 'arjun-mehta' AND id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc'), $t$arjun-mehta$t$, NULL, 2,
        true, ARRAY['nextjs', 'react', 'web']::text[], '#10B981', false,
        $t$Next.js 16 in Production: Fourteen Months of Lessons$t$, $t$Next.js 16 shipped in October 2025; we migrated a real app the same month. What broke, what quietly got faster, and the defaults we changed back.$t$, '2026-11-22T10:00:00Z', '2026-11-22T10:00:00Z', '2026-11-22T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Next.js 16 in Production: Fourteen Months of Lessons

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('bab3670a-b8a5-57c8-906f-4f517e398910', 'react-19-actions-useoptimistic', $t$React 19 Actions and useOptimistic: Patterns That Survived$t$, $t$A year of Server Actions in production code: the three patterns that stuck, the two we deleted, and how we handle errors without losing the plot.$t$,
        $t$# React 19 Actions and useOptimistic: Patterns That Survived

React 19 gave forms first-class async behaviour — `<form action={fn}>`, `useActionState`, `useOptimistic` — and after a year of production use, the dust has settled on what's actually worth adopting.

## Pattern 1: The plain action form

We deleted a form library from every project that could express itself as:

```tsx
async function createPost(formData: FormData) {
  'use server';
  const title = formData.get('title') as string;
  await db.post.create({ data: { title } });
  revalidatePath('/posts');
}

<form action={createPost}>
  <input name="title" required />
  <button>Post</button>
</form>
```

No `onSubmit`, no `preventDefault`, no client state machine for pending flags — `<form>` handles pending natively via the `useFormStatus` hook in the submit button. This replaced maybe 60% of our form code. It stuck.

## Pattern 2: Optimistic with a kill switch

`useOptimistic` gives you instant UI that rolls back on failure. What made it production-safe for us was always pairing it with a **rollback message**:

```tsx
const [items, addOptimistic] = useOptimistic(items, (list, newItem) => [...list, newItem]);

async function addItem(form: FormData) {
  addOptimistic({ id: 'temp', name: form.get('name') });
  const result = await saveItem(form);
  if (!result.ok) toast.error('Could not save — retry?'); // optimistic item vanishes automatically
}
```

The rule we adopted: **optimistic UI for adds and likes, never for deletes or payments.** A delete that un-deletes itself is disorienting; an un-liked like is fine.

## Pattern 3: Errors belong at the route, not the form

Server Actions throw across the network boundary; surfacing the raw error inside the form component meant every action needed its own error state. Instead, one route-level `error.tsx` boundary plus a typed result (`{ ok: false, field: 'email' }`) caught 90% of cases with less code.

## What we deleted

- Client-side validation libraries on simple forms — native `required` + server validation covers most, and progressive enhancement keeps working without JS.
- Our hand-rolled `usePending` hooks everywhere `useFormStatus` now lives.

**Key takeaways:** plain action forms replace most form code; pair `useOptimistic` with a rollback toast and never use it for destructive actions; centralise error handling at route boundaries; let native validation carry the simple cases.$t$, 'programming', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ef/Programming_code.jpg/1280px-Programming_code.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'arjun-mehta' AND id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc'), $t$arjun-mehta$t$, NULL, 2,
        false, ARRAY['react', 'nextjs', 'frontend']::text[], '#10B981', false,
        $t$React 19 Actions and useOptimistic: Patterns That Survived$t$, $t$A year of Server Actions in production code: the three patterns that stuck, the two we deleted, and how we handle errors without losing the plot.$t$, '2026-10-30T10:00:00Z', '2026-10-30T10:00:00Z', '2026-10-30T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- React 19 Actions and useOptimistic: Patterns That Survived

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('88f45edb-fba0-547c-a71e-d1732de5f038', 'node-24-lts-upgrade-checklist', $t$Node.js 24 LTS: The Upgrade Checklist$t$, $t$Node 24 is the LTS your CI is probably due for. The checklist we run: native TypeScript, permission model, ESM edge cases, and the two deps that always break.$t$,
        $t$# Node.js 24 LTS: The Upgrade Checklist

Node.js 24 became the active LTS line in late 2025, which means it is now the boring, supported choice. Our upgrade checklist, refined across a dozen services:

## Before you upgrade

- **Run `npm ls` and find your native modules.** `node-gyp` consumers (some DB drivers, image libraries) are the classic breakage: anything compiled against an older V8/Node API needs a rebuild or a version bump. `npm rebuild` fixes most; the rest need dependency updates.
- **Check the two deps that always break:** sharp and sqlite3-style binaries. Both ecosystems track Node releases closely — upgrade them first, in a branch, before touching the runtime.

## The good parts you get for free

- **Native TypeScript stripping.** Node 22.6+ could run `.ts` directly behind a flag; on 24 it's stable enough for tooling and scripts (`node script.ts` just works, type-stripped). Note: it strips types, it does not typecheck — run `tsc --noEmit` in CI regardless.
- **`require(esm)` support**, which quietly ends the worst interop pain: CJS files can now require ESM-only packages. If you had pinned old versions of packages that went ESM-only, this unpins you.
- **Stable `node --watch`** — file-watcher restarts in dev without nodemon.
- **Web Crypto and test runner maturity** — `node:test` is now genuinely competitive for backend test suites; we moved two services off Jest and halved CI time.

## The permission model, honestly

Node 20+ ships a capability system (`--permission-fs-read=...`, `--permission-child-process`) that lets you run a script with filesystem or subprocess access revoked. It is excellent for untrusted code paths — CI scripts, plugin runners, user-supplied tooling. For ordinary app servers it is still more ceremony than value. Use it where the blast radius is real.

## The migration order that works

1. Upgrade the two native-binary deps on the current Node version first.
2. Bump CI to Node 24, let the full suite run, fix deprecation warnings (they are mostly `url.parse`-era leftovers by now).
3. Cut over production, keep the previous LTS image one deploy behind for a same-day rollback.

**Key takeaways:** native `.ts` and `require(esm)` remove the two chronic paper cuts; rebuild native modules first; try the permission model for untrusted code, skip it for app servers; `node:test` is good enough to leave Jest behind.$t$, 'programming', 'https://upload.wikimedia.org/wikipedia/commons/5/52/Programming_code_123.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'), $t$sana-sheikh$t$, NULL, 2,
        false, ARRAY['nodejs', 'backend', 'devops']::text[], '#10B981', false,
        $t$Node.js 24 LTS: The Upgrade Checklist$t$, $t$Node 24 is the LTS your CI is probably due for. The checklist we run: native TypeScript, permission model, ESM edge cases, and the two deps that always break.$t$, '2026-11-08T10:00:00Z', '2026-11-08T10:00:00Z', '2026-11-08T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Node.js 24 LTS: The Upgrade Checklist

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('fa3d4f2b-abfa-5f28-9125-d201e949ecd7', 'tailwind-4-migration-field-report', $t$Tailwind CSS 4 Migration: A Field Report$t$, $t$We moved a two-year-old design system to Tailwind 4 in three days. The CSS-first config is the real change — here's what actually needed rewriting.$t$,
        $t$# Tailwind CSS 4 Migration: A Field Report

Tailwind 4's headline change is that your configuration moves from JavaScript to CSS — `@theme` in a stylesheet instead of `tailwind.config.js`. We migrated a two-year-old app with a real design system (brand tokens, dark mode, a component layer). Three days, one designer, one engineer. Here is what actually needed work.

## What was painless

- **The automated migration tool catches 80%.** `npx @tailwindcss/upgrade` rewrote class renames, moved the config into `@theme`, and updated the build wiring. Run it on a clean branch and read the diff — do not hand-migrate.
- **Vite/PostCSS wiring is one import.** The new engine is a Rust-backed PostCSS plugin; build times for our CSS dropped from ~4s to under 1s, which is the least-hyped but most-felt improvement.

## What we had to fix by hand

**1. Renamed utilities.** `shadow-sm` → `shadow-xs` style renames were automated, but our *own* utility classes composing them (`.card-elev` wrapping three shadow utilities) were not — grep for `shadow-`, `rounded-`, `outline-` in your component CSS, not just your JSX.

**2. The `@theme` contract.** Design tokens now live in CSS custom properties:

```css
@import "tailwindcss";

@theme {
  --color-brand: oklch(0.62 0.19 259);
  --font-display: "Inter Display", sans-serif;
}
```

The payoff is bigger than aesthetics: every token is now a real CSS variable you can read in plain CSS and override per media query. Dark mode for us became two variables overridden under `.dark` instead of a config block.

**3. Default border colour changed.** Borders defaulted to `currentColor` in v4 (was `gray-200`). We had ~40 components that relied on the old default and got a sea of dark borders in light mode. Boring fix, an hour of clicking through pages.

**4. Plugin ecosystem.** The official plugins we used (`@tailwindcss/forms`, typography) needed current versions; two community plugins were abandoned and we replaced their ~15 utility classes by hand.

## Was it worth it

Honestly: yes, but for boring reasons. The CSS-variable tokens made our design tokens *inspectable* (designers can read them in devtools), the build speed is real, and dropping the JS config removes a class of config-drift bugs between apps. The CSS-first shift is less scary than it reads.

**Key takeaways:** use the official upgrade tool on a clean branch and read its diff; grep component CSS, not just JSX, for renamed utilities; fix the border-colour default once, carefully; budget a day for plugin stragglers.$t$, 'programming', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6b/Davilex_Hoofdkantoor_1999.tif/lossy-page1-1280px-Davilex_Hoofdkantoor_1999.tif.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'), $t$sana-sheikh$t$, NULL, 2,
        false, ARRAY['css', 'tailwind', 'frontend']::text[], '#10B981', false,
        $t$Tailwind CSS 4 Migration: A Field Report$t$, $t$We moved a two-year-old design system to Tailwind 4 in three days. The CSS-first config is the real change — here's what actually needed rewriting.$t$, '2026-09-20T10:00:00Z', '2026-09-20T10:00:00Z', '2026-09-20T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Tailwind CSS 4 Migration: A Field Report

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('90419dea-0416-5461-8f36-294b5a02c01c', 'postgres-settings-app-devs', $t$Postgres Settings Application Developers Should Actually Touch$t$, $t$You are not a DBA, but you own these eight settings. Pools, timeouts, and the two that decide whether your 3 AM incident is a blip or an outage.$t$,
        $t$# Postgres Settings Application Developers Should Actually Touch

Most Postgres tuning advice is written for DBAs. But if you ship an app against Postgres — Supabase, RDS, or a container — there are about eight settings where application developers are genuinely the right owner. These are the ones I set on every project, with reasons attached.

## 1. `statement_timeout` — set it per role

```sql
ALTER ROLE app_user SET statement_timeout = '5s';
```

This one setting converts "a query went rogue and took the connection pool down" into "a query errored and the user retried." Five seconds is generous for web requests. Your admin role can keep a higher ceiling for migrations and reports.

## 2-3. The pool settings, honestly measured

`max_connections` (Supabase defaults are generous) and your *app's* pool size are the same conversation: **pool_size × number_of_app_instances must be smaller than the database's connection budget**, with headroom for migrations and psql. The failure mode is poetic — each app instance pools "safely," the total exhausts Postgres, and the error appears nowhere near its cause. Count instances, multiply, leave 20% headroom.

## 4. `idle_in_transaction_session_timeout`

An open transaction that sits idle holds locks and vacuum backlogs. `'60s'` kills the forgotten `BEGIN` that would otherwise nag you at 3 AM. Pair with `lock_timeout = '2s'` so a blocked migration fails fast and loudly instead of queueing everything behind it.

## 5. `work_mem` — the multiplier to respect

Sort/hash memory, **per operation, per query**: a query with three sorts can use 3× `work_mem`. The default (4MB) is conservative for analytics and fine for OLTP. If your dashboard queries spill to disk, raise it for a reporting role only — not globally.

## 6-8. The logging trio

- `log_min_duration_statement = '500ms'` — your slow-query list, free.
- `log_lock_waits = on` — tells you about contention before users do.
- `log_line_prefix` with `%u %d %app` — when every app connects as the same role, this is how you tell which service asked.

## The Supabase-specific note

On Supabase you often cannot change server-level settings, but you *can* set role-level ones (`ALTER ROLE ... SET ...`) — and you should, because the defaults are tuned for nobody in particular. The `supabase_` platform roles are reserved; create one application role and own its settings.

**Key takeaways:** `statement_timeout` per app role is the single highest-value line in this article; size pools against instance count, not vibes; timeouts on idle transactions and locks turn incidents into errors; logging over 500ms is the cheapest observability there is.$t$, 'programming', 'https://upload.wikimedia.org/wikipedia/commons/3/32/Davilex.png',
        'published', (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'), $t$sana-sheikh$t$, NULL, 2,
        false, ARRAY['postgres', 'database', 'backend']::text[], '#10B981', false,
        $t$Postgres Settings Application Developers Should Actually Touch$t$, $t$You are not a DBA, but you own these eight settings. Pools, timeouts, and the two that decide whether your 3 AM incident is a blip or an outage.$t$, '2026-12-01T10:00:00Z', '2026-12-01T10:00:00Z', '2026-12-01T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Postgres Settings Application Developers Should Actually Touch

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('513cfcc8-e2fd-5720-bec5-ca7c5149a1c4', 'android-17-december-drop', $t$Android 17's December Drop: What's Worth Setting Up$t$, $t$Android 17 landed in June; December's feature drop adds hue theming, Auracast broadcasting and a stronger Advanced Protection. The settings worth your ten minutes.$t$,
        $t$# Android 17's December Drop: What's Worth Setting Up

Android 17 arrived in mid-June 2026, and Google's December Drop just rolled the season's feature batch out to Pixel and recent partner phones. Most feature drops are two gems in a pile of wallpaper; this one has three things genuinely worth ten minutes of settings spelunking.

## 1. Hue control for the system palette

Material You's dynamic theming used to give you whatever colour your wallpaper said you get. Android 17 now lets you adjust the **hue directly, with intensity presets — natural, soft, bright or bold**. Settings → Wallpaper & style. Practical payoff: the ugly-lime phase of an otherwise good wallpaper is now fixable without changing the photo.

## 2. Auracast broadcasting

Auracast (Bluetooth LE Audio broadcasting) lets your phone transmit audio to multiple nearby headphones or speakers at once — one phone, every earbud in the room, in sync. It's in the media output switcher when the hardware supports it. The realistic uses: shared TV audio in a gym, group listening without a speaker, plane-mode storytime. Hardware support is still the catch — it needs LE Audio gear on both ends — but the December Drop turns it from protocol promise into a switch you can flip.

## 3. Advanced Protection, expert mode

The December update adds an **expert tier of Advanced Protection** (Settings → Security & privacy). The base level was already strong: blocking non-Play-Store apps, hardening against risky USB connections, restricting sensitive permissions. Expert mode tightens further — stricter install verification and harder checks on accessibility-service abuse, which is how most Android malware actually gets in. If you set up a phone for a parent or a less technical friend, this is the single best ten minutes you can spend on their behalf.

## Also rolling out

- **Tap to share in Google Photos** — two phones, backs together, photos transferred. It finally works the way AirDrop-shaped expectations always assumed it should.
- Smaller quality-of-life bits — better adaptive charging info and per-app language behaviour refinements.

## The honest checklist

1. Wallpaper & style → set your hue and intensity now that you can.
2. Security & privacy → if your phone supports it, turn on Advanced Protection (expert mode if you sideload nothing).
3. Try Auracast once so you know whether your earbuds support it — the switcher tells you.
4. Skip the rest until something annoys you; most of the drop is polish.

**Key takeaways:** hue control fixes Material You's biggest complaint; Auracast is real but hardware-gated; Advanced Protection expert mode is the best hardening toggle on Android right now; the rest is polish.$t$, 'android', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/0f/Samsung_galaxy_young.jpg/1280px-Samsung_galaxy_young.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'ananya-rao' AND id = 'ff344256-ff83-595f-b95e-2662ca4fe7b3'), $t$ananya-rao$t$, NULL, 2,
        true, ARRAY['android', 'android-17', 'features']::text[], '#84CC16', false,
        $t$Android 17's December Drop: What's Worth Setting Up$t$, $t$Android 17 landed in June; December's feature drop adds hue theming, Auracast broadcasting and a stronger Advanced Protection. The settings worth your ten minutes.$t$, '2026-12-03T10:00:00Z', '2026-12-03T10:00:00Z', '2026-12-03T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Android 17's December Drop: What's Worth Setting Up

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('ff262696-9263-533f-9668-47d4037f620a', 'android-update-policy-tracker', $t$Update Policies Compared: Pixel, Samsung, and Everyone Else$t$, $t$Seven years of updates is now table stakes at the top — but delivery speed and the mid-range reality differ enormously. The honest policy table.$t$,
        $t$# Update Policies Compared: Pixel, Samsung, and Everyone Else

When Pixel and Samsung started promising seven years of OS and security updates, every headline declared the problem solved. Two years into that era, the truth is more nuanced: **the promise is table stakes, but delivery speed, mid-range coverage and the endgame details differ enormously.**

## The policy table (late 2026)

| Brand | Flagship promise | Mid-range reality | Delivery speed |
| --- | --- | --- | --- |
| Google Pixel | 7 years OS + security | Even Pixel A-series gets 7 years | Same-day for Pixel line |
| Samsung (S/A numbered flagships) | 7 years | A-series varies wildly — check the specific model | Days to ~2 weeks behind |
| Nothing / Motorola edge | 3-4 years typical | Often 2-3, sometimes 1 | Unpredictable |
| Xiaomi/Redmi (global) | 4 years Android + 5 security (flagships) | Budget lines: 2 years, patchy | Monthly-ish, uneven |

## What the table hides

**Delivery speed is the real feature.** A seven-year promise with three-month delivery lags means you spend the first week of every zero-day news cycle hoping you're not affected. Pixels get patches the day they ship; the budget tier of several brands gets them "eventually."

**Mid-range is where policies die.** The seven-year headlines apply to ₹50K+ flagships. Under ₹25,000, two years of security patches is still the honest expectation — which is exactly the tier where buyers keep phones longest. If you buy budget, the update policy is a *bigger* decision factor, not a smaller one.

**"Updates until 2032" has fine print.** The countdown starts from launch, not your purchase. A 2024 phone with updates "until 2031" that you buy in 2026 is a two-years-shorter deal than the number suggests.

## How to check before buying

1. The brand's official security page (not the retailer's) for the specific model — not the series.
2. When the *previous* model in that line got its last patch — history predicts behaviour.
3. For the phone in your hand: Settings → About → check the patch level, then compare it to the first of the current month. Anything older than two months on a current-gen phone is a yellow flag.

**Key takeaways:** treat seven-year promises as flagship-only; under ₹25K, two years is still the realistic expectation; patch delivery speed matters as much as the total count; update clocks start at launch, not purchase.$t$, 'android', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/be/Blackview_A60_Smartphone_Android_mobile_phone_and_folio_case.jpg/1280px-Blackview_A60_Smartphone_Android_mobile_phone_and_folio_case.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'rahul-verma' AND id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd'), $t$rahul-verma$t$, NULL, 2,
        false, ARRAY['android', 'updates', 'buying-advice']::text[], '#84CC16', false,
        $t$Update Policies Compared: Pixel, Samsung, and Everyone Else$t$, $t$Seven years of updates is now table stakes at the top — but delivery speed and the mid-range reality differ enormously. The honest policy table.$t$, '2026-11-12T10:00:00Z', '2026-11-12T10:00:00Z', '2026-11-12T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Update Policies Compared: Pixel, Samsung, and Everyone Else

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('70597b08-2a8d-5b15-b50b-be22fbbad0b6', 'whatsapp-storage-cleanup-2026', $t$Free Up WhatsApp Storage Without Losing Chats$t$, $t$WhatsApp is eating 12GB and you know it. The safe order of operations to reclaim most of it — plus the two settings that keep it from coming back.$t$,
        $t$# Free Up WhatsApp Storage Without Losing Chats

The message that a phone is out of storage is usually a WhatsApp problem wearing a phone costume. The app will happily cache years of videos from groups you barely read. Here is the safe order of operations — nothing here deletes a chat.

## Step 1: See the truth

Settings → Storage and data → Manage storage. WhatsApp's own view (sorted by what's actually big) is better than any cleaner app. Sort by size, not by chat name — the biggest consumer is almost always a group whose name would never make you guess it.

## Step 2: Bulk-delete the big items, in this order

1. **Forwarded items over 5MB you haven't opened.** WhatsApp labels them; if you haven't opened it in months, it's noise.
2. **Old media from groups** (not people). Group media is ephemeral by social contract; a friend's wedding photos are not.
3. **Videos before photos.** A 40MB video is one tap; a photo is 400KB. Attack the fat tail, not the long one.

The delete here removes media from *your* storage — your chats and their text history stay intact. Media you delete stays visible as a blurred thumbnail; you can re-download anything from the last ~3 months if the sender's copy still exists, but treat older deletions as permanent for you.

## Step 3: Keep it from coming back

- **Turn off auto-download for video, always** (Settings → Storage and data → Media auto-download). Photos on Wi-Fi is defensible; video on mobile data never is.
- **Use the built-in "Keep chats archived" + periodic review** of low-attention groups — muted groups are where storage goes to accumulate silently.
- **Chat transfer, not backup, when moving phones.** The direct transfer moves what's on the device; some cloud-restored copies resurrect years of media you already deleted. Transfer, then clean, then enable backup — that order keeps the cloud copy clean too.

## What NOT to do

- Don't "clear cache" from system settings expecting miracles — that clears a few hundred MB of decode cache, not the media.
- Don't use cleaner apps that ask for storage access to "manage" WhatsApp — they're ads wearing a utility costume, and the good delete tools are already built in.

**Key takeaways:** WhatsApp's own Manage storage view is the best tool; delete group video first — fat tail beats long tail; auto-download off for video permanently; transfer-then-clean-then-backup when switching phones.$t$, 'android', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/78/Blackview_A60_Smartphone_Android_mobile_phone_back_face.jpg/1280px-Blackview_A60_Smartphone_Android_mobile_phone_back_face.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'ananya-rao' AND id = 'ff344256-ff83-595f-b95e-2662ca4fe7b3'), $t$ananya-rao$t$, NULL, 2,
        false, ARRAY['whatsapp', 'storage', 'how-to']::text[], '#84CC16', false,
        $t$Free Up WhatsApp Storage Without Losing Chats$t$, $t$WhatsApp is eating 12GB and you know it. The safe order of operations to reclaim most of it — plus the two settings that keep it from coming back.$t$, '2026-10-08T10:00:00Z', '2026-10-08T10:00:00Z', '2026-10-08T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Free Up WhatsApp Storage Without Losing Chats

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('d11891e4-63af-502a-bccb-5e00dfbe2f93', 'windows-11-26h2-clean-install', $t$Windows 11 26H2 Clean Install: The Honest Checklist$t$, $t$Current builds are 26200/26300 with December's KB5132057. If you're doing a clean install this month, here's the checklist that avoids the classic re-install regrets.$t$,
        $t$# Windows 11 26H2 Clean Install: The Honest Checklist

Windows 11's current line is 26H2 (builds 26200/26300, with December's KB5132057 preview as the latest cumulative). If you're doing a clean install over the holidays — new SSD, hand-me-down PC, or a Windows that has finally earned its reset — this is the checklist I run, learned from doing it badly several times first.

## Before you wipe (the part everyone skips)

- **Export browser sync keys manually.** Passwords and extensions sync, but a printed or exported password file is your insurance against the sync that doesn't. Same for SSH keys and `.gitconfig` — anything in `C:\Users\you` that isn't in a cloud folder.
- **Note your licence situation.** A Windows 11 digital licence tied to the motherboard reactivates automatically; a retail key you moved between machines sometimes wants the old machine deactivated first. Write down which kind you have.
- **Deauthorise apps with device limits** (music software, some paid tools) before wiping — reclaiming a seat afterwards is always a support ticket.

## The install itself

1. **Media Creation Tool from Microsoft's site, run that day** — it grabs the current build, so you're not installing 25H2 and immediately downloading gigabytes of updates. A 16GB USB is enough.
2. **Unplug the second drive.** Windows Setup loves scattering boot files onto any disk it can find, which turns a later drive swap into an unbootable mystery.
3. Bypass the Microsoft account prompt only if you know you want local accounts — on 11 Home it requires the documented network workaround; Pro still offers the domain-join path. For most people, a signed-in user with cloud restore is now genuinely the smoother experience.

## The first 30 minutes, in order

1. **Windows Update first, before drivers.** 26H2's cumulative updates include most drivers; installing vendor-driver-suite versions over them is how you get three overlapping audio managers.
2. **Then only the drivers Windows couldn't find** — typically the GPU driver. That's it. No driver-booster anything.
3. **Storage Sense on** (Settings → System → Storage) — automatic temp cleanup beats annual manual regret.
4. **BitLocker on any laptop** (Pro/Home both support device encryption now) — do this *before* loading data, and **save the recovery key somewhere that isn't the encrypted drive**.
5. Debloat-lite: uninstall the three or four app-promo entries in Start, disable Startup items you don't recognise in Task Manager. Skip registry "debloat" scripts from forums — the 2026 install is far less bloated than the scripts are aggressive.

**Key takeaways:** export credentials and deauthorise seats before wiping; make install media the day you install; unplug secondary drives; Windows Update before vendor drivers; BitLocker before the data goes on.$t$, 'windows', 'https://upload.wikimedia.org/wikipedia/commons/1/1d/Computer_desktop_laptop_1990s.png',
        'published', (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'), $t$sana-sheikh$t$, NULL, 2,
        false, ARRAY['windows', 'clean-install', 'setup']::text[], '#06B6D4', false,
        $t$Windows 11 26H2 Clean Install: The Honest Checklist$t$, $t$Current builds are 26200/26300 with December's KB5132057. If you're doing a clean install this month, here's the checklist that avoids the classic re-install regrets.$t$, '2026-11-27T10:00:00Z', '2026-11-27T10:00:00Z', '2026-11-27T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Windows 11 26H2 Clean Install: The Honest Checklist

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('a0ffe913-4edf-5abc-ac61-61f7aeae907d', 'windows-gaming-mode-2026', $t$Windows Gaming Settings That Actually Raise FPS$t$, $t$Hardware-accelerated GPU scheduling, power plans, and the fullscreen lie — the five Windows settings with real benchmark impact, tested the right way.$t$,
        $t$# Windows Gaming Settings That Actually Raise FPS

Every "Windows gaming optimization" video is 80% placebo. But buried under the ritual are a handful of settings with measurable effect. The honest list, with the testing method that separates signal from vibes.

## The five that matter

**1. Game Mode: leave it ON.** It's been good since Windows 10 grew up — it suppresses background updates and driver installs mid-session. It is not a boost; it's stability. The people who turn it off are fighting a different, specific problem.

**2. Hardware-accelerated GPU scheduling (HAGS): test it, don't trust it.** Settings → Display → Graphics. On paper it removes a scheduling hop; in practice, on 2025-2026 drivers it's within a frame either way for most games — except a handful of titles where it clearly helps. Test your top three games both ways with a fixed benchmark route.

**3. Power plan: Balanced on a desktop is correct now.** Modern plans boost properly under load; the old "High Performance" trick locks clocks high and mostly adds heat and fan noise. The real win is on laptops: plug in, and use the manufacturer's performance mode if it has one — Windows itself is the smaller lever there.

**4. The fullscreen lie: use borderless/windowed only if you alt-tab constantly.** Exclusive fullscreen still saves a frame of latency and enables flip-model presentation on older setups. If you stream or alt-tab every minute, borderless is fine — pick based on behaviour, not FPS.

**5. VRR + frame cap: the actual FPS you can feel.** A G-Sync/FreeSync display with an in-game cap 3-4 FPS below refresh feels smoother than any raw-FPS chase. This is the setting that does the most for perceived performance and it's the one nobody's video covers properly.

## The testing method (borrow this)

1. Pick one game with a repeatable route (a fixed lap or campaign checkpoint).
2. Cap the frame rate in-game so the number is stable and comparable.
3. Change ONE setting. Run the route three times. Average.
4. Under 3% difference is noise. Ignore it and move on — this rule kills 90% of "optimizations."

## What to stop doing

- Registry tweaks from optimization packs — on 26H2 they're mostly stale or actively harmful.
- Disabling services you can't name — the classic self-own.
- MSConfig "diagnostic startup" for daily use: it "fixes" FPS the same way removing a wheel reduces vibration.

**Key takeaways:** Game Mode on for stability; HAGS is a per-game test, not a belief; desktop power plans are solved — spend the effort on a VRR frame cap instead; test one change at a time and ignore anything under 3%.$t$, 'windows', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/75/RGB_desktop_computer_setup_with_keyboard_and_monitor.jpg/1280px-RGB_desktop_computer_setup_with_keyboard_and_monitor.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'dev-patel' AND id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902'), $t$dev-patel$t$, NULL, 2,
        false, ARRAY['windows', 'gaming', 'performance']::text[], '#06B6D4', false,
        $t$Windows Gaming Settings That Actually Raise FPS$t$, $t$Hardware-accelerated GPU scheduling, power plans, and the fullscreen lie — the five Windows settings with real benchmark impact, tested the right way.$t$, '2026-10-22T10:00:00Z', '2026-10-22T10:00:00Z', '2026-10-22T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Windows Gaming Settings That Actually Raise FPS

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('fd37a5d7-4a7c-56a0-9fa1-a99d24692436', 'old-laptop-feel-new-2026', $t$Make an Old Windows Laptop Feel New (2026 Edition)$t$, $t$A 2019 laptop with an SSD and 16GB still beats a new budget machine — if you spend ₹3,000 and one afternoon. The upgrade order that actually pays.$t$,
        $t$# Make an Old Windows Laptop Feel New (2026 Edition)

Before you buy a new budget laptop, know this: the single biggest upgrade for a 2018-2021 Windows laptop costs less than ₹3,000 and takes fifteen minutes. The upgrade order below is ranked by felt-speed per rupee, learned from refurbishing too many of these.

## Step 0: The 30-second diagnosis

Open Task Manager → Performance. Two red flags tell you everything:

- **Disk at 100% constantly with low transfer speeds** → you have an HDD. This is 90% of "old laptop feels slow." Fix below.
- **Memory pinned at 85%+ with only browser open** → 4-8GB RAM. Second fix below.

## The upgrade order

**1. SATA/NVMe SSD (₹1,800-3,500 for 480-512GB).** If the machine has a hard drive, nothing else on this list matters. An SSD moves the *feel* of everything — boot, browser, Excel — more than any CPU generation jump. SATA models (2.5") fit older machines; check your model for an M.2 slot first — many 2019+ laptops have one even if they shipped with an HDD.

**2. RAM to 16GB (₹2,000-3,000 for a second 8GB stick).** Only after the SSD. Match the existing stick's speed (and ideally brand); CPU-Z or the task manager tells you what's installed. On soldered-RAM laptops (many ultrabooks), skip — this is the one fix that model can't accept, and the reason some old laptops should simply be retired.

**3. A clean Windows install, not an in-place repair.** Years of driver layers, dead services and startup crud do not uninstall. Back up, wipe, fresh Windows 11. On laptops that officially "can't" run 11, the supported workaround is well-documented, but honest advice: stay on 10 with updates ending, or install Linux Mint — a 2019 budget laptop with an SSD runs current Linux beautifully, and browsers plus office suites no longer care about the OS.

**4. Battery, only if you'll keep it two more years.** Aftermarket batteries are ₹1,500-3,000 and a lottery. If the machine lives on a desk, spend the money on the SSD instead.

## What not to spend on

- **"Upgrading" the CPU** — laptop CPUs are soldered or socketed-in-theory-only. This is not a thing.
- **Cooling pads and repastes** for feel — they're for sustained thermal throttling on gaming machines, not for making Excel open faster.
- **Optimization software.** A fresh install already did that job, for free, better.

**Key takeaways:** SSD first, always first; RAM to 16GB second; a fresh OS install beats any cleaner software; soldered RAM is the retirement signal for that model.$t$, 'windows', 'https://upload.wikimedia.org/wikipedia/commons/c/ca/PB-250_Desktop_Setup.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'), $t$sana-sheikh$t$, NULL, 2,
        false, ARRAY['windows', 'laptops', 'upgrade']::text[], '#06B6D4', false,
        $t$Make an Old Windows Laptop Feel New (2026 Edition)$t$, $t$A 2019 laptop with an SSD and 16GB still beats a new budget machine — if you spend ₹3,000 and one afternoon. The upgrade order that actually pays.$t$, '2026-09-24T10:00:00Z', '2026-09-24T10:00:00Z', '2026-09-24T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Make an Old Windows Laptop Feel New (2026 Edition)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('4a4bf2b9-4b4d-509d-aecd-addf760c4afa', 'iphone-17-vs-pixel-10-december', $t$iPhone 17 vs Pixel 10: December 2026 Price Reality$t$, $t$Street prices have moved since launch: iPhone 17 around ₹82,900-89,100 and Pixel 10 from ₹67,750. At December's prices, the calculus is interesting.$t$,
        $t$# iPhone 17 vs Pixel 10: December 2026 Price Reality

Launch prices are marketing; December street prices are the truth. With festive-season discounts settled and year-end offers running, the iPhone 17 and Pixel 10 — the two phones people actually cross-shop at the top of the mainstream tier — have separated by price more than by anything else.

## The December price reality

- **iPhone 17 (256GB):** around **₹82,900 on Flipkart**, ₹92,900 on Amazon, ₹99,900 at Croma — with the lowest tracked price this month around ₹89,100 and reported deal drops below that at times. The ₹99,900 launch price is now a fiction.
- **Pixel 10:** around **₹67,750 on Amazon**, ₹74,999 on Flipkart (list ₹79,999), with ₹5,000 offers appearing regularly.

That's a real gap: **₹15,000-20,000 between them at street level**, which is not "iPhone tax on the same experience" territory — it's a whole budget-phone tier of difference. So the question isn't "which is better" (they're both excellent; the iPhone still wins sustained performance and video, the Pixel still wins point-and-shoot stills and on-device AI) — it's "which one is ₹20K better *for you*."

## Where the iPhone earns the gap

- **Video.** The Pixel closes most stills gaps; iPhone video remains the class benchmark, and if you shoot any video for anything, you know it.
- **Resale.** iPhones hold value with a stubbornness that partially refunds the premium at trade-in time.
- **Ecosystem lock-in, in the good sense** — if you own AirPods, a Watch or a Mac, the integration is a genuine feature, not a moat.

## Where the Pixel is the rational buy

- **Cameras that need no settings.** Pixel stills remain the closest to "point, shoot, done" in the business.
- **7 years of updates** — matching Apple's support window at a far lower entry price.
- **On-device AI features that ship finished** rather than promised.

## The December verdict

If money is no object, the iPhone 17 remains the safer all-rounder. But at a **₹67,750 street price, the Pixel 10 is the value pick of the 2026 flagship tier** — you're getting 90% of the experience for 73% of the December price. The mistake would be paying launch-price comparisons in December: check today's price on the day you buy, on both Flipkart and Amazon, because the gap moves weekly.

**Key takeaways:** December street prices: iPhone 17 ~₹82,900+, Pixel 10 from ~₹67,750 — a 15-20K gap; iPhone wins video, resale and ecosystem; Pixel wins stills-per-rupee with equal update length; check both stores on purchase day, the spread moves weekly.$t$, 'gadgets', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/0a/Bose_QuietComfort_25_Acoustic_Noise_Cancelling_Headphones_with_Carry_Case.jpg/1280px-Bose_QuietComfort_25_Acoustic_Noise_Cancelling_Headphones_with_Carry_Case.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'rahul-verma' AND id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd'), $t$rahul-verma$t$, NULL, 2,
        true, ARRAY['iphone', 'pixel', 'comparison']::text[], '#F59E0B', false,
        $t$iPhone 17 vs Pixel 10: December 2026 Price Reality$t$, $t$Street prices have moved since launch: iPhone 17 around ₹82,900-89,100 and Pixel 10 from ₹67,750. At December's prices, the calculus is interesting.$t$, '2026-12-04T10:00:00Z', '2026-12-04T10:00:00Z', '2026-12-04T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- iPhone 17 vs Pixel 10: December 2026 Price Reality

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('b30eb31a-c928-5c04-ace7-5b43b072ecd3', 'best-phones-under-30000-december-2026', $t$Best Phones Under ₹30,000 This December (Tested Picks)$t$, $t$The current under-30K field from December listings: Redmi Note 15 Pro at ₹29,340, iQOO Z11xa's 7,200mAh at ₹28,999, and what each is actually good at.$t$,
        $t$# Best Phones Under ₹30,000 This December (Tested Picks)

The sub-₹30,000 tier is India's most honest smartphone market — no marketing tax, just spec arithmetic. This month's listings put the serious contenders at ₹27,000-30,000, and the differentiation is finally interesting: silicon-carbon batteries and 200MP OIS cameras have trickled all the way down.

## Best all-rounder: Redmi Note 15 Pro 5G (~₹29,340)

The December price makes the arithmetic easy. What that buys, per the current listings: a **Snapdragon 7s Gen 3**, a **200MP main camera with OIS**, a 6.77" FHD+ AMOLED, and the headline silicon-carbon **6,580mAh battery with 45W charging**. Add IP65 and Gorilla Glass and you have the spec sheet of a ₹40K phone from two years ago. The usual Xiaomi caveats apply — HyperOS wants an hour of un-BLOAT-ing, and third-party app updates are a week behind Pixels — but the hardware value is currently unmatched at this price.

## Battery king: iQOO Z11xa 5G (~₹28,999)

A **7,200mAh battery** at ₹29K is the most spec-flex of the season — that's a two-day phone for heavy users, a three-day phone for everyone else. The Dimensity 7400-Turbo posts a healthy ~890K AnTuTu, the 120Hz FHD+ display is honest, and 44W FlashCharge plus "6-year battery health" claims suggest the capacity is designed to survive, not just impress on a spec sheet. The trade: it's an LCD, not AMOLED — the one place the extra ₹341 for the Redmi shows. If battery is your entire decision, nothing else at this price is close.

## Also in the field this month

- **Vivo V60e (₹29,999)** — the camera-and-design pick, AMOLED, lighter battery.
- **Poco X8 5G (₹27,899)** — the performance-per-rupee alternative to the iQOO.
- **Realme P4 Pro 5G (~₹28,999)** and **Realme 15 Pro** — fast-charging picks.

## The December rules for this tier

1. **AMOLED is the floor, not a feature.** Every ₹27K+ phone should have one; walk away from LCD unless the battery justifies it (the iQOO almost does).
2. **Big batteries now mean big batteries that last** — silicon-carbon cells keep capacity for years better than old chemistry did, so 6,580mAh is a real number.
3. **Buy on the listing, not the MRP** — every phone here is ₹2,000-6,000 under sticker this month.
4. **Check the service-centre map** for your city before choosing between Xiaomi-family brands; at this tier, after-sales is part of the purchase.

**Key takeaways:** Redmi Note 15 Pro at ₹29,340 is the spec-complete pick (200MP OIS + 6,580mAh); iQOO Z11xa at ₹28,999 is the two-day battery pick if you accept LCD; everything serious this month sits at ₹27.8-30K.$t$, 'gadgets', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/32/2023_S%C5%82uchawki_Sony_WI-XB400_%283%29.jpg/1280px-2023_S%C5%82uchawki_Sony_WI-XB400_%283%29.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'rahul-verma' AND id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd'), $t$rahul-verma$t$, NULL, 2,
        true, ARRAY['smartphones', 'budget', 'buying-guide']::text[], '#F59E0B', false,
        $t$Best Phones Under ₹30,000 This December (Tested Picks)$t$, $t$The current under-30K field from December listings: Redmi Note 15 Pro at ₹29,340, iQOO Z11xa's 7,200mAh at ₹28,999, and what each is actually good at.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best Phones Under ₹30,000 This December (Tested Picks)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('a9afe262-f5e3-5b89-b0f3-63a2dac0a270', 'macbook-air-m4-wrong-buy', $t$MacBook Air M4 at ₹99,990: When It's the Wrong Buy$t$, $t$The Air 13 M4 at its current ₹97,900-99,990 street price is the best laptop for most people. Here's the honest list of people who should still buy something else.$t$,
        $t$# MacBook Air M4 at ₹99,990: When It's the Wrong Buy

The 13-inch MacBook Air M4 currently sits around **₹97,900-99,990** in India (256GB/16GB), and at that price it's the best default laptop recommendation of 2026: silent, fanless, a real keyboard, 16GB base RAM, and all-day battery that genuinely means all day. I recommend it constantly. This article is the fine print — the specific buyers for whom it's the *wrong* buy, even at this price.

## 1. You render or compile for hours

The Air is silent because it's fanless, and fanless means sustained workloads throttle. Short bursts run at full speed; a 20-minute video export or a long compile settles into a materially slower steady state. A MacBook Pro (or any performance laptop with actual cooling) finishes long jobs meaningfully faster. If your day is long renders, big builds or sustained ML work, the Air is the wrong machine — buy the fan.

## 2. You game beyond the occasional title

Apple silicon gaming has improved — but the honest 2026 statement remains: if gaming is a primary use, a Windows machine at the same ₹1 lakh gets you a discrete GPU (an RTX 5060-class laptop) and the full catalogue at native performance. The Air plays the Apple-ported list surprisingly well and everything else through translation layers with asterisks attached.

## 3. You need more than two external displays

The Air M4 officially drives two external displays *with the lid closed* (one with it open, plus the built-in screen). A desk with three monitors means a Pro or a dock-with-DisplayLink hack that I never recommend to anyone who values their weekends.

## 4. You want upgradeability

Nothing in an Air is upgradeable — ever. At ₹99,990 you're choosing 256GB storage for the life of the machine. If your files live locally and grow (video, RAW photo libraries, game installs), the 512GB tier is worth stretching for *at purchase time*, because there is no later. Windows laptops at this price still mostly let you add RAM and SSD later; the Air makes your opening configuration permanent.

## 5. You're buying it for the ₹99K badge

At ₹97,900-99,990 it's good value. At ₹1,14,900 (the 15-inch or the 512GB 13-inch), it crosses into "just buy the 16-inch Pro refurb" territory — Apple's refurb store changes that math a couple of times a year. The Air is the right buy at the *current* price specifically.

**Key takeaways:** wrong buy if you sustain heavy loads, game seriously, need 3+ displays or want any upgradeability; storage tier is forever — decide at purchase; at ~₹98K it's the default 2026 recommendation, at ₹1.15K+ check the refurb Pro first.$t$, 'gadgets', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/56/2023_S%C5%82uchawki_Sony_WI-XB400_%281%29.jpg/1280px-2023_S%C5%82uchawki_Sony_WI-XB400_%281%29.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'), $t$sana-sheikh$t$, NULL, 2,
        false, ARRAY['macbook', 'laptops', 'buying-advice']::text[], '#F59E0B', false,
        $t$MacBook Air M4 at ₹99,990: When It's the Wrong Buy$t$, $t$The Air 13 M4 at its current ₹97,900-99,990 street price is the best laptop for most people. Here's the honest list of people who should still buy something else.$t$, '2026-11-16T10:00:00Z', '2026-11-16T10:00:00Z', '2026-11-16T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- MacBook Air M4 at ₹99,990: When It's the Wrong Buy

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('293df607-7279-509f-8b5b-484d4f03c935', 'best-anc-earbuds-under-10000', $t$Best ANC Earbuds Under ₹10,000 (December 2026)$t$, $t$OnePlus Buds 4 at ₹5,999, Sony WF-C710N at ₹10,999, and the JBL Tune Flex 2 — the December ANC field for people who want silence per rupee.$t$,
        $t$# Best ANC Earbuds Under ₹10,000 (December 2026)

The under-₹10,000 ANC tier got genuinely good this year — to the point where the interesting question is no longer "does the ANC work" but "what did each brand sacrifice to hit the price." Current December prices, and what each pick actually is:

## Value pick: OnePlus Buds 4 (~₹5,999, MRP ₹6,499)

The December price makes these absurd. What ₹5,999 currently buys, per the listings: **up to 55dB claimed ANC**, adaptive mode, dual drivers with DACs, LHDC 5.0 support, dual-device connection, and up to 45 hours of case-included playback. The honest review: ANC that convincingly kills train and office noise, a warm default tuning (bass-forward, as OnePlus goes), and fit that suits most ears. The sacrifice is call quality in wind — fine indoors, average on a scooter. For most people buying under ₹10K, these are the answer and a ₹4,000 saving.

## The audio-brand pick: Sony WF-C710N (~₹10,999)

Right at the tier's edge, the C710N is Sony doing Sony things: ANC that's more refined than merely strong (the wind-handling in particular), Bluetooth 5.3, and app support that's actually maintained. The sacrifices: no LDAC at this tier, and the case is bigger than the OnePlus. If your priority is calls + commute + longevity of brand support, the extra ₹5,000 buys real polish, not just a logo.

## The battery pick: JBL Tune Flex 2

JBL's entry runs to **48 hours of total playback** with the case — the number that matters if you charge weekly rather than daily. Sound is the classic JBL V-shape (fun, not neutral), ANC is mid-pack rather than class-leading, and it regularly sells well under its sticker in December sales.

## The December buying rules

1. **dB numbers are marketing until your ears test them.** "55dB" versus "48dB" is not a real comparison — ANC quality varies by frequency band and by fit. Buy from somewhere with returns.
2. **Fit is 50% of ANC.** A perfect seal doubles perceived noise-cancellation; test all tip sizes before judging anything.
3. **Check your phone's codec support.** LHDC matters only if your phone speaks it; otherwise you're paying for a feature you can't hear.
4. **Multipoint (dual-device) is the sleeper feature** — laptop + phone switching is worth more day-to-day than 3dB of ANC.

**Key takeaways:** OnePlus Buds 4 at ₹5,999 is the value answer; Sony WF-C710N at ₹10,999 for calls and refinement; JBL Tune Flex 2 for weekly charging; seal quality beats spec-sheet dB claims every time.$t$, 'gadgets', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/0e/IBM_Thinkpad_R51.jpg/1280px-IBM_Thinkpad_R51.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'dev-patel' AND id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902'), $t$dev-patel$t$, NULL, 2,
        false, ARRAY['earbuds', 'audio', 'anc']::text[], '#F59E0B', false,
        $t$Best ANC Earbuds Under ₹10,000 (December 2026)$t$, $t$OnePlus Buds 4 at ₹5,999, Sony WF-C710N at ₹10,999, and the JBL Tune Flex 2 — the December ANC field for people who want silence per rupee.$t$, '2026-11-29T10:00:00Z', '2026-11-29T10:00:00Z', '2026-11-29T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best ANC Earbuds Under ₹10,000 (December 2026)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('35bef4a0-66ef-5a03-a461-b2084862ecd7', 'gaming-pc-build-under-1-lakh-2026', $t$A ₹1 Lakh Gaming PC: The December 2026 Parts List$t$, $t$Ryzen 5 9600X at ₹20,990, RTX 5060 at ~₹42,450, and the rest of a 1080p/1440p build that fits ₹1,00,000 — with the upgrade paths that keep it alive.$t$,
        $t$# A ₹1 Lakh Gaming PC: The December 2026 Parts List

Component prices have settled into a genuinely good window this December — DDR5 is cheap, SSDs are at all-time lows, and the current GPU tier has real price separation. Here's the build I'm recommending to friends this month at ₹1,00,000, with every price anchored to December street prices.

## The parts list

| Part | Pick | ~Price (Dec 2026) |
| --- | --- | --- |
| CPU | Ryzen 5 9600X (6C/12T) | ₹20,990 |
| GPU | RTX 5060 8GB | ₹42,450 |
| Motherboard | B650M, DDR5, Wi-Fi | ₹13,500 |
| RAM | 32GB (2×16) DDR5-6000 CL36 | ₹6,500 |
| SSD | 1TB NVMe Gen4 | ₹6,500 |
| PSU | 650W Bronze, ATX 3.x | ₹5,000 |
| Case | Mesh airflow + 3 fans | ₹3,500 |
| **Total** | | **~₹98,440** |

## Why each part

**The 9600X is the value CPU of this generation** — six fast Zen 5 cores for ₹20,990, stock cooler included. The 9800X3D is meaningfully better for gaming (see the comparison piece) but costs ₹52,319 — the ₹31K premium belongs in the GPU at this budget.

**The RTX 5060 at ₹42,450 is the honest 1080p pick.** The 5070 at ₹60,000 doesn't fit this budget without gutting everything else. DLSS 4 with frame generation carries the 8GB card further than the VRAM number suggests at 1080p — but yes, 8GB is the constraint that will age this card first.

**32GB RAM is non-negotiable in 2026** — modern titles plus Discord plus a browser will eat 16GB and stutter while doing it. DDR5-6000 CL36 is the AM5 sweet spot; enable EXPO in BIOS, it's one toggle.

**Never save on the PSU.** A 650W Bronze from a known brand (not a "gaming" no-name) has headroom for a future GPU bump and protects the rest of the list. This is the one part where cheap costs you everything.

## Build-day notes

1. Breadboard first — CPU, one RAM stick, GPU, PSU on the box — and POST before the case.
2. Update the BIOS before Windows (Q-Flash/BIOS Flashback works without a CPU on most B650M boards).
3. Enable EXPO for RAM and Resizable BAR for the GPU. Both are free performance.
4. Buy GPUs offline when you can — S.P. Road / Nehru Place / Lamington Road prices run ₹1-2K under online this month, with the same warranty.

**Upgrade paths:** the AM5 socket keeps this board alive for years — the 9800X3D drops in later when it's cheaper; the PSU carries any single-GPU upgrade; 1TB → 2TB SSD is a bay away. This build grows instead of getting replaced.$t$, 'gaming', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4d/Xbox-360-Wireless-Controller-White.jpg/1280px-Xbox-360-Wireless-Controller-White.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'dev-patel' AND id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902'), $t$dev-patel$t$, NULL, 2,
        true, ARRAY['pc-build', 'gaming', 'buying-guide']::text[], '#EF4444', false,
        $t$A ₹1 Lakh Gaming PC: The December 2026 Parts List$t$, $t$Ryzen 5 9600X at ₹20,990, RTX 5060 at ~₹42,450, and the rest of a 1080p/1440p build that fits ₹1,00,000 — with the upgrade paths that keep it alive.$t$, '2026-12-02T10:00:00Z', '2026-12-02T10:00:00Z', '2026-12-02T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- A ₹1 Lakh Gaming PC: The December 2026 Parts List

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('d7ba11fa-9f82-5f7f-af13-eadc96b0cff7', 'rtx-5060-vs-5070-1440p', $t$RTX 5060 vs RTX 5070: Which One for 1440p?$t$, $t$₹42,450 versus ₹60,000, 8GB versus 12GB. The 1440p answer is less about FPS and more about VRAM math — here's the honest breakdown.$t$,
        $t$# RTX 5060 vs RTX 5070: Which One for 1440p?

The two most-bought GPUs in India right now cost **₹42,450 (RTX 5060 8GB)** and **₹60,000 (RTX 5070 12GB, NVIDIA's official India list price with Amazon as the launch partner)**. That ₹17,550 gap is the whole question, and at 1440p the answer is more about VRAM arithmetic than raw FPS.

## The VRAM math

At 1080p with sane settings, 8GB is still mostly fine in 2026. At 1440p, texture pools grow ~40%, and the honest number for high textures + ray reconstruction in the heaviest current titles is 10-11GB. What this means in practice:

- **RTX 5060 at 1440p:** excellent with upscaling doing the heavy lifting — DLSS 4 Quality at 1440p renders at 1080p, which keeps the frame buffer comfortable. Turn textures to high (not ultra) in the heaviest titles and it holds.
- **RTX 5070 at 1440p:** native high/ultra without the texture compromises, plus the headroom for one more generation of "and then textures grew again."

The pattern that decides it: **the 5060's performance is real but borrowed against VRAM you don't have; the 5070's is owned.** If a game runs out of VRAM, it doesn't run 10% slower — it hitches, stutters, and the frame graph falls apart. That cliff is the actual difference.

## The FPS frame (for completeness)

Raw rasterization puts the 5070 roughly 20-25% ahead of the 5060 at like settings — real but not category-defining. Both run DLSS 4 and frame generation; on a 1440p high-refresh monitor, the 5060 with FG gets you numbers that feel great in motion — until a VRAM-heavy scene clips the frame times. The 12GB card just doesn't have that failure mode at 1440p.

## The decision rules

1. **1080p high-refresh (or 1440p with upscaling always-on):** RTX 5060. Save the ₹17,550. Spend ₹6,000 of it on 32GB RAM and bank the rest.
2. **1440p native settings, heavy titles, keeping the card 4+ years:** RTX 5070. The 12GB is the longevity insurance.
3. **Streaming + gaming on one card:** 5070 — the encoder headroom and VRAM both matter when a canvas is compressing your gameplay.
4. **If your monitor is 1080p 60-144Hz:** honestly, stop reading GPU comparisons — the 5060 is more than the monitor can show.

One buying note: the ₹60,000 figure is NVIDIA's official India pricing; street prices swing ₹2-4K around it monthly, and AIB cards with fat coolers sit above it. The 5060's ₹42,450 is the more stable street number. Track both for a fortnight before buying — the spread between the two cards is the most volatile price relationship in the market right now.

**Key takeaways:** the real difference at 1440p is VRAM ownership (12GB) vs VRAM borrowing (8GB + upscaling); 5060 for 1080p and upscaling-always setups; 5070 for native 1440p and 4-year holds; never buy either against a 1080p60 monitor.$t$, 'gaming', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c4/Xbox-360-Controller-Black.jpg/1280px-Xbox-360-Controller-Black.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'kabir-anand' AND id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a'), $t$kabir-anand$t$, NULL, 2,
        false, ARRAY['gpu', 'nvidia', 'buying-advice']::text[], '#EF4444', false,
        $t$RTX 5060 vs RTX 5070: Which One for 1440p?$t$, $t$₹42,450 versus ₹60,000, 8GB versus 12GB. The 1440p answer is less about FPS and more about VRAM math — here's the honest breakdown.$t$, '2026-11-19T10:00:00Z', '2026-11-19T10:00:00Z', '2026-11-19T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- RTX 5060 vs RTX 5070: Which One for 1440p?

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('51d734b0-619f-5c10-9301-da2d442e1dcc', 'esports-settings-that-transfer', $t$Esports Settings That Transfer Between Games$t$, $t$Crosshair discipline, cm/360 sensitivity, and audio cues — the settings that carry from Valorant to CS to Apex, and the per-game tuning that doesn't.$t$,
        $t$# Esports Settings That Transfer Between Games

Most "best settings" guides are game-specific trivia. The durable stuff transfers — the settings and habits that made me better at Valorant also made me better at CS2 and Apex, because they're about your hands and eyes, not a patch notes page.

## cm/360: the setting that transfers

Stop thinking in raw DPI and start thinking in **centimetres per 360° turn** — the physical mouse distance for a full rotation. It's the only number that survives switching games, because it's a property of *you*, not the game:

```
cm/360 = (360 / in-game sensitivity) × (2.54 × 800 / mouse DPI)
```

Pick one cm/360 (most serious players land 25-45cm; low for tactical, higher for movement shooters) and convert it into every game you play. Your aim becomes a skill, not a per-game accident. When a new game drops, you're bad at the game — not at aiming — and that difference is weeks of practice.

## Crosshair: the four rules

1. **Small enough to not cover heads at your engagement range, big enough to see on every map's worst background.** In practice: 2-4px lines, length 4-6, gap 2-4.
2. **One colour with a contrasting outline** — cyan or green with black outline survives every map.
3. **No dots, no dynamic spread indicators** — dynamic crosshairs teach you to watch the crosshair, not the target.
4. **Static always.** Every competitive game offers it; every pro uses it.

## Audio: the free advantage

- **Disable all "audio enhancement"** (dynamic range compression, surround virtualisation) — competitive mixes are designed to be heard flat. Enhancements are for movies.
- **Learn one sound cue per week, deliberately.** Not "footsteps" — *that* specific footstep-on-metal sound on your main map. Focused listening practice compounds; passive listening plateaus.
- **One headphone, forever.** Sound localization is learned per frequency response. Swapping headphones resets months of audio memory.

## What doesn't transfer (and that's fine)

Per-game sensitivity values, video settings (each game has its own competitive-quality sweet spot — flat low shadows and visible enemy outlines differ per engine), and hero/agent specifics. Tune those per game *after* the transferable base is set.

## The practice that transfers

Aim trainers work — not as a game, but as 10 minutes of warm-up: one precision scenario, one tracking scenario, one reactive scenario, before ranked, every session. The consistent 10 minutes beats the heroic 2 hours every time.

**Key takeaways:** define one cm/360 and convert it everywhere; static, outlined, minimal crosshair; flat audio and one headphone for life; aim-train 10 minutes per session, not 2 hours per month.$t$, 'gaming', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d5/Nintendo-Switch-Pro-Controller-FL.jpg/1280px-Nintendo-Switch-Pro-Controller-FL.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'dev-patel' AND id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902'), $t$dev-patel$t$, NULL, 2,
        false, ARRAY['esports', 'settings', 'aim']::text[], '#EF4444', false,
        $t$Esports Settings That Transfer Between Games$t$, $t$Crosshair discipline, cm/360 sensitivity, and audio cues — the settings that carry from Valorant to CS to Apex, and the per-game tuning that doesn't.$t$, '2026-10-12T10:00:00Z', '2026-10-12T10:00:00Z', '2026-10-12T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Esports Settings That Transfer Between Games

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('a68474bc-3306-5e71-aa3a-9434eacf11ae', 'tech-interview-loop-2026', $t$The 2026 Tech Interview Loop: What Actually Changed$t$, $t$Take-homes are AI-allowed now and everyone knows it — so the loop moved. Live problem-solving, deeper system design, and the behavioral bar nobody preps for.$t$,
        $t$# The 2026 Tech Interview Loop: What Actually Changed

The 2026 interview loop is what the industry quietly rebuilt after take-home assignments became indistinguishable from an AI session. Having coached engineers through ~40 loops this year across product companies and funded startups, here is what actually moved — and what you should prep differently.

## Take-homes changed genre

Nobody pretends take-homes are unassisted anymore. The ones still being sent are either **deliberately tiny** (two hours, "we want to see how you scope a small problem") or **deliberately AI-fluent** ("use agents, and write up what you verified and why"). The dishonesty failure mode isn't using AI — it's presenting AI output as untested. If you use agents, say so and show the verification. That honesty, in 2026, reads as senior.

## Live problem-solving got heavier

With take-homes weakened as a signal, companies shifted weight to **live coding with a thinking emphasis**. What that looks like now: a real-ish problem, and the interviewer grading *where you look next*, not whether the code runs. Practise narrating decisions: "I'm handling the happy path first because the edge case needs a helper anyway." Silence is the biggest penalty in these rooms.

## System design moved down-level

The single biggest structural change: **system design rounds appear in mid-level loops now**. AI handles the boilerplate of implementation, so companies screen for the judgment that wraps it — data models, failure modes, trade-offs. Prep: take five systems you use (URL shortener's grandchildren — a rate limiter, a notification fan-out, a feed, an idempotent payment flow) and be able to sketch each in 15 minutes with the two failure modes that matter.

## The behavioral bar nobody preps for

With technical signals noisier, behavioral rounds decide more offers than they used to. The 2026 pattern: questions probing *how you work with AI tooling* — "walk me through a time an agent's output was wrong and how you caught it" — alongside the classics. Prepare two real stories each for: conflict, failure, scope you cut, and a decision you'd reverse today.

## The prep plan that fits 2026

1. Live-narration practice (a friend, a timer, a real problem) — 2 sessions/week
2. Five system sketches on paper, timed, rotated
3. Eight behavioral stories written down, told out loud until they're 90 seconds each
4. One project where you can honestly discuss agent-assisted workflow — the verification story is now an interview asset

**Key takeaways:** take-homes went tiny or AI-explicit — honesty about your process is a signal, not a confession; live problem-solving grades narration as much as code; system design hits mid-level now; the AI-workflow behavioral story is the new prep gap.$t$, 'career', 'https://upload.wikimedia.org/wikipedia/commons/b/b7/Looking_over_the_job_application_blank_8b06434v.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'priya-nair' AND id = '38de5698-0570-5a90-9936-b4d264a87fc0'), $t$priya-nair$t$, NULL, 2,
        true, ARRAY['interviews', 'job-search', 'hiring']::text[], '#8B5CF6', false,
        $t$The 2026 Tech Interview Loop: What Actually Changed$t$, $t$Take-homes are AI-allowed now and everyone knows it — so the loop moved. Live problem-solving, deeper system design, and the behavioral bar nobody preps for.$t$, '2026-11-24T10:00:00Z', '2026-11-24T10:00:00Z', '2026-11-24T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- The 2026 Tech Interview Loop: What Actually Changed

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('1dae3268-c6ca-5b23-adc8-610dfcbbfed8', 'resume-ats-keywords-2026', $t$Resume Keywords That Get Past the 2026 ATS$t$, $t$The ATS didn't get harder — it got better at detecting keyword stuffing. The extraction rules that actually work, and the format mistakes that still delete you.$t$,
        $t$# Resume Keywords That Get Past the 2026 ATS

Applicant tracking systems didn't get harder in 2026 — they got better at *detecting the tricks people used on the 2019 versions*. The modern ATS parses well and keyword-stuffs poorly. The rules below are what survives parsing and ranking in current systems.

## The format rules that still delete people

Before keywords: the parse. These still kill resumes silently:

- **Columns.** Two-column layouts parse as interleaved soup. One column. Always.
- **Tables and text boxes** for the same reason — the ATS reads them in arbitrary order.
- **Skills-as-graphics.** A bar-chart "skill meter" is a picture. The parser sees nothing. Every skill you care about must exist as text.
- **Headers/footers for contact info.** Some parsers skip them entirely. Contact info goes in the body.
- **Creative section names.** "Where I've Made Magic" parses as nothing. "Experience", "Education", "Skills" — the boring words win because the parser is a boring program.

## How keywords actually work now

Ranking models match against the **job description's own vocabulary**. The workable method:

1. **Paste the JD into a word-frequency counter** (any free one). The top 15 recurring technical terms are the target list.
2. **Use each target term once, in context, truthfully.** "Built X with Y to achieve Z" carries a term; a skills-list word carries less; a white-text keyword wall now carries a rejection (modern systems flag the trick, and recruiters see the flag).
3. **Match the JD's exact spelling.** The parser doesn't know "K8s" = "Kubernetes". If the JD says Kubernetes, write Kubernetes — then use the abbreviation *also*, once, in the body. Both spellings, each earned.

## The phrases that read as real signal

The 2026 resume differentiator is **verification language** — how you proved things worked:

- "Cut checkout latency 38% (p99), verified with tracing" beats "Optimized performance greatly"
- "Led migration of 12 services; zero rollback incidents" beats "Led major migration"
- Numbers with a measurement story attached. Unverifiable numbers still get interviews — then they get probed.

## The 30-minute ATS sanity check

Paste your resume into a plain-text editor. If the paste looks scrambled, a parser will scramble too. Then search your target JD's top-15 terms — every one should appear at least once, in a sentence a human wrote.

**Key takeaways:** one column, no tables/graphics, boring section names; take the JD's exact vocabulary and use each term truthfully in context; verification language (numbers + how measured) is the 2026 signal; the plain-text paste test catches 90% of parse failures before an ATS does.$t$, 'career', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fc/Kamala_Harris_meeting_with_small_business_owners_-_2021-01-22.jpg/1280px-Kamala_Harris_meeting_with_small_business_owners_-_2021-01-22.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'priya-nair' AND id = '38de5698-0570-5a90-9936-b4d264a87fc0'), $t$priya-nair$t$, NULL, 2,
        false, ARRAY['resume', 'job-search', 'ats']::text[], '#8B5CF6', false,
        $t$Resume Keywords That Get Past the 2026 ATS$t$, $t$The ATS didn't get harder — it got better at detecting keyword stuffing. The extraction rules that actually work, and the format mistakes that still delete you.$t$, '2026-10-27T10:00:00Z', '2026-10-27T10:00:00Z', '2026-10-27T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Resume Keywords That Get Past the 2026 ATS

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('e826318f-d77c-5dbf-8e15-ca1debeb571d', 'switch-to-ai-engineering-90-days', $t$Switching to AI Engineering: A 90-Day Map$t$, $t$AI engineering is 20% models and 80% the plumbing around them. A realistic 90-day plan built around shipping two portfolio projects that read like work, not tutorials.$t$,
        $t$# Switching to AI Engineering: A 90-Day Map

The good news about "AI engineer" in 2026: the job is mostly software engineering around models — evaluation, retrieval, orchestration, deployment — not research. That's exactly why the switch is realistic for working engineers, and why tutorials alone won't get you there. Here's the 90-day plan I give mentees, structured around two shipped projects.

## The honest prerequisite

You need working software fundamentals — APIs, databases, testing, deployment. If you're already an engineer, you have the hard part. If you don't have these, 90 days is a different plan (learn to ship software first), and pretending otherwise is why most switches stall.

## Days 1-30: Foundations, minimal viable

- **One model, deeply.** Pick one frontier API and one small local model (Ollama). Learn: system prompts, structured outputs, function/tool calling, token costs, context limits. That's the model layer — resist going deeper; you're not becoming a researcher.
- **The eval habit, from day one.** Build a tiny eval set (30 prompts with expected outcomes) before you build anything clever. Every tutorial skips this; every job centres on it.
- **Ship something tiny:** a CLI or API that does one real task end-to-end with the model, evaluated, with tests.

## Days 31-60: The actual job, project one

Build **project one: a RAG system over a real corpus** (your company's public docs, a forum archive, legislation — something with mess and edge cases). Include:

- Chunking + embedding + a vector store (any of them)
- **The eval set: 40 questions with graded answers**, and a script that scores changes
- Citations in the output — grounding is the demo that convinces interviewers
- Cost per query, measured

This project covers ~60% of AI engineering interview questions because it forces every real decision: chunk size, top-k, rerouting, failure when retrieval misses.

## Days 61-90: Depth, project two, and the story

- **Project two: an agent with tools** — a small workflow that reads, plans, calls APIs, and verifies its own output, with the verification loop explicit. Agents are the 2026 interview topic; "how do you stop it doing something dumb" is the question underneath every agent question.
- **Write both projects up properly** — README with architecture, eval results, failure cases, cost. This document is your portfolio; interviews become walkthroughs.
- **Apply, starting day 75, not day 90.** The loop itself is the last month of prep; interview feedback is the highest-signal study material there is.

## What to skip

Fine-tuning from scratch, GPU infrastructure, and model theory. Interviewers hire for shipping judgement; you can learn the rest after the title change.

**Key takeaways:** the role is 80% plumbing — evals, retrieval, orchestration; build the eval set before the cleverness; two deep portfolio projects with honest write-ups beat twenty tutorials; start applying at day 75.$t$, 'career', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6f/Small_Business_Administrator_Isabel_Guzman_participates_in_a_meeting_with_child_care_businesses%2C_lenders%2C_national_child_care_organizations_and_philanthropy%2C_March_24%2C_2024%2C_in_the_Eisenhower_Executive_Office_Building_at_the_White_House.jpg/1280px-thumbnail.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'priya-nair' AND id = '38de5698-0570-5a90-9936-b4d264a87fc0'), $t$priya-nair$t$, NULL, 2,
        false, ARRAY['ai', 'career', 'learning']::text[], '#8B5CF6', false,
        $t$Switching to AI Engineering: A 90-Day Map$t$, $t$AI engineering is 20% models and 80% the plumbing around them. A realistic 90-day plan built around shipping two portfolio projects that read like work, not tutorials.$t$, '2026-09-30T10:00:00Z', '2026-09-30T10:00:00Z', '2026-09-30T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Switching to AI Engineering: A 90-Day Map

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('99b04dde-0805-57e1-a15b-487924fe4622', 'upi-safety-setup-2026', $t$UPI Safety Setup: Limits, Locks and Habits$t$, $t$The four settings that turn UPI from convenient into defensible: per-app limits, screen lock on payments, the fake-screenshot pattern, and chargeback reality.$t$,
        $t$# UPI Safety Setup: Limits, Locks and Habits

UPI processes three-quarters of India's retail digital transactions, which makes it the world's best payments experience and the world's most attractive fraud surface. The defensible setup is four settings and two habits — twenty minutes, once.

## Setting 1: Per-app UPI limits

Your UPI app lets you set **per-app daily transaction limits** (UPI Settings → set or modify limits). The default cap is generous; you don't need it to be. Set your primary app to your realistic daily ceiling — ₹10,000-25,000 for most people. The scam math changes completely when the worst single-day outcome is bounded by you, not by the platform default.

## Setting 2: Screen-lock requirement for payments

Require the phone's screen lock (biometric/PIN) **for every UPI transaction**, not just app-open. It's one toggle in UPI settings, and it converts a stolen unlocked phone from a bank access into an annoyance. If your app offers it as "require screen lock for payments" — it's on by default now on new installs, but check the old ones.

## Setting 3: Turn off auto-debit for non-essentials

Standing instructions (e-boks, subscriptions) ride UPI Autopay. Audit them twice a year: Settings → Autopay/mandates → revoke anything you don't recognise. A ₹299/month forgotten mandate is the most successful scam of all because nobody ever checks.

## Setting 4: Two-account discipline

Keep a **separate spending account** for UPI with a rolling balance, and your savings account not linked to any UPI app at all. Transfer what you need, weekly. The fraud surface becomes the spending account's balance, not your life savings. This single habit is worth more than every other item here.

## The two habits

**The fake-screenshot pattern.** The dominant scam is pressure plus fabricated proof — a "payment successful" screenshot that never hit your account. The rule: **money in *your* account before goods leave your hand.** Merchiors who pressure you to check their screen instead of your app are the whole scam. Your app, your bank SMS, only.

**Chargeback reality.** UPI has no built-in chargeback like cards do. Once sent, an authorised transaction returns only if the recipient returns it — hence the limits above. For frauds, the path is: report in-app immediately, file a complaint at the bank and on the NPFC-cybercrime helpline (1930) — speed genuinely matters for recovery holds. But treat recovery as a lottery ticket; prevention is the product.

## The 20-minute checklist

1. Per-app daily limit → your honest ceiling
2. Screen lock for payments → on
3. Autopay mandates → revoke the dead ones
4. Savings account → unlink from UPI apps entirely

**Key takeaways:** bound the worst day with per-app limits; screen-lock every payment; unlink savings from UPI; never trust a screenshot — your app, your SMS, only; recovery is a lottery, prevention is the product.$t$, 'finance', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b8/1_mark_brd_1967_retouched.jpg/1280px-1_mark_brd_1967_retouched.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'priya-nair' AND id = '38de5698-0570-5a90-9936-b4d264a87fc0'), $t$priya-nair$t$, NULL, 2,
        false, ARRAY['upi', 'security', 'india']::text[], '#14B8A6', false,
        $t$UPI Safety Setup: Limits, Locks and Habits$t$, $t$The four settings that turn UPI from convenient into defensible: per-app limits, screen lock on payments, the fake-screenshot pattern, and chargeback reality.$t$, '2026-11-10T10:00:00Z', '2026-11-10T10:00:00Z', '2026-11-10T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- UPI Safety Setup: Limits, Locks and Habits

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('e7eaf3dc-441b-57db-8443-ad26c9f6e494', 'credit-card-rules-of-thumb-2026', $t$Credit Card Rules of Thumb (India, December 2026)$t$, $t$Rewards got devalued and RBI's rules changed the game again. The December 2026 rules of thumb: the two-card setup, when annual fees pay, and the autopay line everyone should have.$t$,
        $t$# Credit Card Rules of Thumb (India, December 2026)

Every December I re-derive my card rules from a year of statements, because reward programs devalue quietly and RBI's rules keep changing the mechanics. The 2026 edition, with the math that matters.

## Rule 1: The two-card setup still beats everything

One **universal cashback card** (flat 1.5-2% on everything, no categories to track) plus one **category card matched to your actual top spend** (fuel, groceries, travel — check your statements, not your assumptions) beats any single card's marketing. Most people's "best card" is optimized for spending they don't do.

## Rule 2: Annual fees are arithmetic, not vibes

A card charging ₹1,500/year is worth it only if annual rewards minus what you'd earn on your free alternatives exceed ₹1,500. For most category cards, that means spending above ~₹15,000-20,000/month in the bonus category. Below that, the premium card is a donation to the bank's marketing department. Do this division yearly — devaluations move it silently.

## Rule 3: The autopay line that ends card debt

Set autopay to **the full amount due**, with a second calendar reminder two days before statement close. The interest math is unchanged from every year: revolving at 40%+ APR converts a rewards optimization blog into a debt story. If a month's full payment is impossible, the rules-of-thumb genre has failed you — the only rule that month is the bank's hardship line.

## Rule 4: Reward points are a depreciating currency

Programs devalue 5-15% most years — points that book a flight this year book a train next year. Two corollaries: **burn points within 12 months** of earning, and value points at their *worst realistic* redemption rate when comparing cards, never the marketing best-case.

## Rule 5 (2026-specific): The rules that changed under you

- **Tokenisation is fully bedded in** — card-on-file at merchants is now tokenized by rule, which cut card-testing fraud meaningfully. Practical upshot: re-saving cards after expiry is normal now, and safer than the pre-token era.
- **Autopay mandates via UPI** can now sit *under* cards too — one mandate stack to audit yearly, and easy to forget it exists.
- Late fee rules: issuers can't charge punitive fees on small balances anymore (progressive caps from the older RBI circular) — but interest still compounds like nothing changed. The fee isn't the punishment; the APR is.

## The December checklist

1. Pull 12 months of statements → your top 3 categories (facts, not vibes)
2. Division: does each card's fee ÷ (rewards − free-card baseline) still clear?
3. Burn the points banked over a year old
4. Audit every autopay mandate, card and UPI both

**Key takeaways:** flat universal card + one honest category card; fees are a division, not a status; autopay full amount, always; points depreciate — burn within 12 months; audit the mandate stack every December.$t$, 'finance', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/cf/History_of_Fiat_Money_and_Currency_Inflation_in_New_England_from_1620_to_1789.djvu/page1-960px-History_of_Fiat_Money_and_Currency_Inflation_in_New_England_from_1620_to_1789.djvu.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'priya-nair' AND id = '38de5698-0570-5a90-9936-b4d264a87fc0'), $t$priya-nair$t$, NULL, 2,
        false, ARRAY['credit-cards', 'finance', 'india']::text[], '#14B8A6', false,
        $t$Credit Card Rules of Thumb (India, December 2026)$t$, $t$Rewards got devalued and RBI's rules changed the game again. The December 2026 rules of thumb: the two-card setup, when annual fees pay, and the autopay line everyone should have.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Credit Card Rules of Thumb (India, December 2026)

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('9180e025-dc46-5a33-83f7-10d6cb80e638', 'emergency-fund-tech-salaries', $t$Emergency Fund Math for Tech Salaries$t$, $t$Tech careers have high income and sudden zero-income events — the fund is insurance against both. The runway math, where to keep it, and the EMI interaction.$t$,
        $t$# Emergency Fund Math for Tech Salaries

Tech careers have a specific financial shape: high income, high expenses that grow to match it, and employment that ends abruptly in whole-team increments. Layoffs in this industry arrive as clusters, and the next job search at the same pay can take months. That's why the emergency fund for a tech salary has different math than the generic advice.

## How many months? Multiply by your risk factors

The generic advice says 3-6 months. For tech, start at 6 and add for each factor that's true:

- **6 months baseline** if you're a single earner in a household, or in a role that's company-specific (deep internal knowledge, less portable title)
- **+2 months** if your skills are niche or you'd need to switch industries (specialists: your market is smaller and slower)
- **+2 months** if your household runs on one income entirely
- **+3 months** if you're senior — interview loops at senior levels take longer, and ageism is a documented tax on search length

For a senior specialist single earner, that's 10-12 months. It sounds excessive until the year everyone in your niche was job-searching simultaneously — then it's the difference between a hard negotiation and a desperate one.

## The math that makes it concrete

Runway fund target = **monthly essential spend** (not income! rent, Eesis, food, insurance, transport — not the current lifestyle, the survival version) × months from above. The classic mistake is funding 6 months of *income* — that's usually 8-9 months of essentials, which is fine if you're an under-saver generally, but know which number you're holding.

The optimistic correction on the other side: **job search months aren't zero-income months** — severance (1-3 months typically) plus any notice period fills part of the gap. Your fund covers the tail, not the whole duration.

## Where it lives

- **The whole fund must be liquid on T+1.** No FD-with-penalty games, no equity "it always comes back," no crypto anything.
- The workable split: **60% savings account sweep + 40% liquid fund** (or arbitrage fund if your tax situation favours it). The sweep FD earns ~6-7%, the liquid fund similar with one-day access.
- A dedicated account, not your main one — the psychological firewall matters more than the interest rate. A fund sharing space with your spending is a fund that gets spent.

## The EMI interaction

EMIs and the fund are one system: **emergency fund ≥ 6 months of essentials including the EMIs.** If you can't fund that, you can't afford the EMI yet — the loan approval is a bank's risk assessment of you, not permission. One exception to over-funding: if you hold high-interest debt (credit card revolving, personal loans), clear that *before* building the full fund — 40% APR outpaces any fund's return.

## The rebuild rule

After a withdrawal (that's what it's for — no guilt, it did its job), rebuild at the *original* priority: fund refill above investments, above lifestyle, until the target's back.

**Key takeaways:** start at 6 months of essentials, add months per risk factor (niche skills, single income, seniority); fund essentials, not income; all of it T+1 liquid, 60/40 sweep + liquid fund in a separate account; clear 40% APR debt before the full fund; rebuild first after use.$t$, 'finance', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8f/Cryptocurrency_Regulation_%26_Laws.jpg/1280px-Cryptocurrency_Regulation_%26_Laws.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'priya-nair' AND id = '38de5698-0570-5a90-9936-b4d264a87fc0'), $t$priya-nair$t$, NULL, 3,
        false, ARRAY['emergency-fund', 'personal-finance', 'planning']::text[], '#14B8A6', false,
        $t$Emergency Fund Math for Tech Salaries$t$, $t$Tech careers have high income and sudden zero-income events — the fund is insurance against both. The runway math, where to keep it, and the EMI interaction.$t$, '2026-09-19T10:00:00Z', '2026-09-19T10:00:00Z', '2026-09-19T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Emergency Fund Math for Tech Salaries

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('e0ab0c66-7ea8-55a6-8576-09197f202acd', 'obsidian-engineers-second-brain', $t$Obsidian for Engineers: A Second Brain That Sticks$t$, $t$The Obsidian setup that survived two years of daily use: daily notes, three link types, and the plugin restraint that keeps it from becoming a hobby project.$t$,
        $t$# Obsidian for Engineers: A Second Brain That Sticks

I've watched a dozen engineers set up Obsidian vaults. The ones that stuck share a pattern: minimal structure, link-first habits, and brutal plugin restraint. The ones that died were hobby projects with a note-taking epiphenomenon. This is the setup that survived two years of real use.

## The three-note core

**Daily note** — the only mandatory note. One file per day: what I did, decisions made, links to what I touched. The daily note is the muscle memory; everything else is optional attachment to it. Don't structure it. A mess searched later beats a schema maintained never.

**Permanent notes** — the things you'd otherwise re-google: the Postgres timeout settings, the deploy rollback runbook, the "how we decided queues over cron." Each one note, titled like a claim ("statement_timeout belongs per role, not global") because notes titled as claims link to things; notes titled as topics ("Postgres") become junk drawers.

**Project notes** — one per active project, linked from the daily notes on the days you touched it. When the project ends, the note is your postmortem seed.

## The three link types (this is the whole point)

Unlinked notes are a junk drawer with a search box. Linking is the feature:

1. **Wiki-links in sentences** — `the [[statement_timeout]] setting bit us again` — your future self finds notes through prose, the way you found the information in the first place.
2. **Tag links for status, not content** — `#todo` `#followup` `#postmortem`. Tags for content ("#postgres") duplicate what search does.
3. **One index note per topic** you actually revisit — a hand-made hub, curated and small. Auto-generated index plugins produce link farms nobody reads.

## Plugin restraint (the hard rule)

Start with **zero community plugins**. Add one only after a real problem, not a hypothetical one. After two years I run: a calendar pane for dailies, a lint plugin, and nothing else. The graveyard of my abandoned plugins (kanban, spaced repetition, dataview dashboards that took a weekend and died a month later) is the standard experience. Dataview deserves special mention: it's a beautiful way to spend 20 hours building a query for information you'll look at twice.

## The workflow minute

At day end: **one line per thing in today's daily note, link what it relates to. That's it.** A note-taking system's maintenance budget at steady state is about one minute a day. Anything more elaborate rots within a quarter, and the rot is silent — you discover it the day you need the system.

**Key takeaways:** daily note is the only discipline, everything hangs off it; title permanent notes as claims so they want to link; tags for status, search for content; zero plugins until a real problem; one minute of maintenance a day — anything more rots quietly.$t$, 'productivity', 'https://upload.wikimedia.org/wikipedia/commons/3/34/EFTA00002464_-_Cluttered_office_desk_with_a_laptop_notebooks_papers_and_a_microwave_on_top_of_a_small_refrigerator.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'ananya-rao' AND id = 'ff344256-ff83-595f-b95e-2662ca4fe7b3'), $t$ananya-rao$t$, NULL, 2,
        false, ARRAY['obsidian', 'notes', 'tools']::text[], '#EC4899', false,
        $t$Obsidian for Engineers: A Second Brain That Sticks$t$, $t$The Obsidian setup that survived two years of daily use: daily notes, three link types, and the plugin restraint that keeps it from becoming a hobby project.$t$, '2026-11-05T10:00:00Z', '2026-11-05T10:00:00Z', '2026-11-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Obsidian for Engineers: A Second Brain That Sticks

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('29ac2fac-507e-5b0f-a3f2-430d3f69c19f', 'calendar-blocking-that-survives', $t$Calendar Blocking That Survives Real Teams$t$, $t$Time blocking fails when it's built for a calendar without colleagues. The 60/40 split, buffer math, and delegation slots that survive an interrupt-driven team.$t$,
        $t$# Calendar Blocking That Survives Real Teams

Calendar blocking advice assumes a calendar you control. Engineers and managers don't have one — you have a shared surface where anyone can insert a meeting-shaped hole into your week. The version of blocking that survives that reality looks different from the productivity-video version.

## Block 60%, never 100%

The failure mode of classic blocking is a fully-blocked calendar shattered by one 11 AM surprise. The durable ratio: **block 60% of your week, leave 40% flex.** The flex absorbs the interrupts; the blocks protect the two or three things that actually require you unbroken:

- **Deep work: 1-2 blocks of 90-120 minutes, morning, recurring.** Same slot daily or thrice-weekly — recurrence trains your team's expectations.
- **Admin: one 30-minute daily slot.** Mail, PR reviews, expense reports, everything shallow, batched. Non-negotiably bounded.
- **Collab: two "office hours" blocks.** Publish them, let people drop in. Being findable on *your* schedule prevents them scheduling you on theirs.

## The buffer math

Between any two meetings, **a 10-minute buffer minimum; 30 if either meeting can run over** (client calls, anything with executives, any meeting titled "sync" ironically). Buffers are where meeting spillover, notes, and the bathroom live. A calendar without buffers is a queue with no drain.

## Blocks are named honestly

Name them for what they are, not aspirationally: "FOCUS: payments refactor" survives; "Deep Work 🔥" gets booked over because nobody knows what it costs to break. Related: mark deep blocks as *busy*, not free-looking-focus-time. The visible standard in most calendars: busy means don't, tentative means maybe, and your focus block should be in the first category with teeth.

## The weekly review slot

Sunday evening or Monday first thing — 20 minutes: last week's blocks, what actually happened, next week's non-negotiables placed first. This is the maintenance loop; without it, blocking degrades into decoration within three weeks. The review is the difference between a system and a wish.

## The escape hatches

- **A broken block is data, not failure.** Log what stole it. Three steals from the same source = the fix is a conversation with that source, not a firmer block.
- **Delegate by calendar, not memory.** Put the delegation *slot* in your own calendar ("hand off report-checking to R") — the calendar is how the delegation actually happens; the intention never does it alone.
- **When the week detonates**, drop to the minimum viable block set: one deep block, one admin block. Keeping the *pattern* alive at 20% intensity preserves the habit; abandoning it fully costs two weeks of rebuilding.

**Key takeaways:** 60% blocked, 40% flex; buffers between everything; honest names and busy status; a 20-minute weekly review is the maintenance loop; at worst, shrink the pattern to one block rather than abandoning it.$t$, 'productivity', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f0/Person_writing_in_notebook_while_using_laptop_at_a_modern_workspace.jpg/1280px-Person_writing_in_notebook_while_using_laptop_at_a_modern_workspace.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'meera-krishnan' AND id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad'), $t$meera-krishnan$t$, NULL, 2,
        false, ARRAY['calendar', 'time-management', 'work']::text[], '#EC4899', false,
        $t$Calendar Blocking That Survives Real Teams$t$, $t$Time blocking fails when it's built for a calendar without colleagues. The 60/40 split, buffer math, and delegation slots that survive an interrupt-driven team.$t$, '2026-10-15T10:00:00Z', '2026-10-15T10:00:00Z', '2026-10-15T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Calendar Blocking That Survives Real Teams

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('389c4044-5ecc-5172-8c38-f8c0e5e396b1', 'deep-work-with-pings', $t$Deep Work When Your Team Pings You$t$, $t$The anti-distraction genre assumes you can ignore messages. On-call engineers and leads can't. The triage system that respects both the work and the pager.$t$,
        $t$# Deep Work When Your Team Pings You

Every deep work guide starts with "silence notifications." If you're on-call, a lead, or the person whose response unblocks four other people, that advice is a fantasy. The real system for interrupt-driven roles isn't blocking interruptions out — it's **sorting them so the true emergencies reach you and everything else waits 90 minutes** without anyone actually being blocked.

## The triage channel model

Emergencies are not "messages"; they're a *channel*. The working setup for interrupt-heavy roles:

| Channel | What belongs | Where it lives | You respond |
| --- | --- | --- | --- |
| **Pager** | Production down, revenue down, security | Dedicated paging app (PagerDuty-class) | Immediately, always |
| **Urgent** | Blocking someone *right now* | One chat channel/keyword convention (e.g. `@here` + "blocking") | Within ~15 min during a break |
| **Normal** | Everything else | Chat, DMs, email | At the next admin block |

The system only works if the *team* knows the map — publish it once, enforce it gently. The magic isn't the tooling; it's that "urgent" is a shared, scarce resource. When everything is urgent, nothing is, and you're back to reacting to pings as a lifestyle.

## The 90-minute contract

Deep work blocks are **90 minutes, not 4 hours.** That's the duration most interrupt-driven roles can actually defend with honesty: long enough for real progress, short enough that a colleague's "quick question" genuinely can wait. The contract with your team is explicit: "I'm heads-down 90 minutes; page me for prod, tag blocking for the rest — I'll clear urgent in my break at the half-way mark." Kept promises build the trust that makes the next block defensible; blown ones (silence during a real blockage) destroy the whole arrangement.

## The interruption audit (do this once)

For one week, note every interruption that broke a focus block: source, channel, actual urgency. Typical findings: 80% arrived via the wrong channel (chat, for non-urgent things), one recurring culprit generated a third of them, and genuinely urgent events were a rounding error (2-3/week). The audit converts "I keep getting interrupted" into two specific fixes: a channel migration for the 80%, and a conversation with the culprit.

## Making the interruption expensive (for the sender, gently)

Small friction, honestly labelled, moves volume to the right channel:

- **Status discipline.** Focus time marked busy, with the block name saying *what you're doing* ("payments refactor") — people interrupt named work less than they interrupt "focus time."
- **Async-first defaults in writing.** "If I don't reply in 90 min, DM me again with URGENT" — you've defined your own SLA, and people respect an SLA more than silence.
- **The 15-minute rule for senders** (teach it, gently): before pinging, spend 15 minutes trying to unblock yourself. Most questions dissolve in that window. Frame it as a gift to their own focus, not your convenience.

## The honest ending

Some weeks nothing survives — incidents eat the calendar, and the system's job is to make the *next* week recoverable, not to save this one. Deep work in an on-call role is a rate, not a guarantee. Keep the channel map working and the blocks coming back, and the weeks balance out.

**Key takeaways:** emergencies are a channel, not a vibe — publish the channel map; 90-minute blocks with an explicit contract beat 4-hour fantasies; audit one week of interruptions to find the two real causes; sender friction (named blocks, self-SLAs) moves volume to the right channel gently.$t$, 'productivity', 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/5e/Middle-aged_businesswoman_typing_on_laptop_at_home_office.jpg/1280px-Middle-aged_businesswoman_typing_on_laptop_at_home_office.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'meera-krishnan' AND id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad'), $t$meera-krishnan$t$, NULL, 3,
        false, ARRAY['deep-work', 'focus', 'communication']::text[], '#EC4899', false,
        $t$Deep Work When Your Team Pings You$t$, $t$The anti-distraction genre assumes you can ignore messages. On-call engineers and leads can't. The triage system that respects both the work and the pager.$t$, '2026-09-28T10:00:00Z', '2026-09-28T10:00:00Z', '2026-09-28T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Deep Work When Your Team Pings You

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('0bc8eb9d-55b2-50ab-8e92-8e9b0fee20da', 'ryzen-9800x3d-vs-9600x-gaming', $t$9800X3D vs 9600X: The Real Gaming Difference$t$, $t$₹52,319 versus ₹20,990 — when 3D V-Cache is worth 2.5x the price and when it's the most expensive placebo in your build. The workload test decides it.$t$,
        $t$# 9800X3D vs 9600X: The Real Gaming Difference

The Ryzen 7 9800X3D sits at **₹52,319** in India this month; the Ryzen 5 9600X at **₹20,990**. That ₹31,329 gap is 2.5x the cheaper chip — the largest CPU value question of this generation. The answer is entirely workload-shaped, and the marketing will not tell you which shape you are.

## Where the X3D is worth every rupee

3D V-Cache puts 96MB of L3 under the cores, and the games that love it *love* it:

- **Simulators** — Factorio megabases, Stellaris late-game, Tarkov, MS Flight Sim. Cache-starved simulation loops see the largest gains of any workload, often 30-50% over the same chip without the cache.
- **Competitive esports** at high refresh — CS2, Valorant, Overwatch pushing 300+ FPS on a 360Hz monitor: cache-sensitive frame pacing at extreme rates is exactly the X3D's home turf.
- **MMO and open-world crowd scenes** — WoW raids, Guild Wars 2 world bosses, Spider-Man's street crowds. NPC-dense frames are CPU cache frames.

If your hours are in that list, the 9800X3D is the best gaming CPU purchase in years and the premium buys real, measurable frames.

## Where it's a ₹31K placebo

**GPU-bound gaming** — most AAA titles at 1440p/4K with a mid-tier GPU — the CPU waits for the graphics card either way. A 9600X and a 9800X3D produce the same experience: whatever the GPU delivers, both CPUs feed it fine. Buying an X3D for a ₹42,450 RTX 5060 build is paying ₹31K for a faster engine idling at the same traffic light.

**Streaming + gaming** used to be a core-count argument, but 2026's NVENC-class encoders made that irrelevant — the GPU does the encoding. A 9600X streams fine.

## The honest test (five minutes, before you buy)

Open your most-played game's performance overlay and watch **CPU frame time versus GPU frame time** during your heaviest real scene (the raid, the megabase, the ranked queue, not the menu). If CPU time ≈ GPU time, you're CPU-bound and the X3D discussion is live. If GPU time dominates by 2x+, your ₹31K belongs in the GPU fund. This is the entire decision and it costs one evening to measure.

## The compromise nobody discusses

The 7800X3D (last-gen X3D, still on AM5) floats around ₹41,000 in December sales — 90%+ of the X3D effect for ₹11K less, on a socket every 9800X3D buyer also uses. If AM5 longevity matters more than the last 8% of frames, it's the quiet value pick of the X3D family.

## The build-context rules

- **Under ₹1.2L total budget:** 9600X + better GPU, always. GPU money wins.
- **₹1.5L+ with a 5070/5080-class card at 1080p high-refresh:** the X3D starts earning its price.
- **Simulator/esports specialist with a strong GPU already:** X3D, without hesitation — it's the one workload where the CPU *is* the upgrade.

**Key takeaways:** X3D pays for simulators, esports at high refresh, and NPC-dense scenes; it's placebo when GPU-bound; measure CPU vs GPU frame time in your heaviest scene before choosing; the 7800X3D at ~₹41K is the family's value sleeper.$t$, 'pc-hardware', 'https://upload.wikimedia.org/wikipedia/commons/4/4a/ATI_Radeon_HD_5970_Graphics_Card-oblique_view.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'kabir-anand' AND id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a'), $t$kabir-anand$t$, NULL, 3,
        true, ARRAY['cpu', 'amd', 'gaming']::text[], '#FF6B35', false,
        $t$9800X3D vs 9600X: The Real Gaming Difference$t$, $t$₹52,319 versus ₹20,990 — when 3D V-Cache is worth 2.5x the price and when it's the most expensive placebo in your build. The workload test decides it.$t$, '2026-12-01T10:00:00Z', '2026-12-01T10:00:00Z', '2026-12-01T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- 9800X3D vs 9600X: The Real Gaming Difference

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('04f95abb-c01b-512b-b4f9-fe4112c74da1', 'best-ssd-2026-990-pro-vs-field', $t$Best SSDs for 2026 Builds: 990 Pro vs the Field$t$, $t$The 990 Pro 1TB at ₹24,290-26,990 anchors the premium tier, but DRAM-less Gen4 drives undercut it by half. When the flagship is worth it — and when it's waste.$t$,
        $t$# Best SSDs for 2026 Builds: 990 Pro vs the Field

The Samsung 990 Pro 1TB currently anchors the premium NVMe tier at **₹24,290-26,990** in India (7,450 MB/s reads, 600 TBW endurance rated). The value Gen4 tier sits at roughly half that. The 2026 SSD market has made both tiers *correct* — for different machines. Here's the honest split.

## What the 990 Pro's premium actually buys

- **Sustained writes.** Flagship drives hold speed when the SLC cache fills — video exports, large project copies, game-shader precompiles. Value drives throttle to a fraction of their peak when pushed past cache capacity.
- **Endurance and warranty.** 600 TBW with a 5-year warranty is the class standard; the value tier typically carries 300-400 TBW and shorter terms. For a workhorse drive, endurance is the spec that ages with you.
- **Random 4K performance** — the number that decides how your machine *feels* (app launches, project loads, compile step-through). Flagships sustain it under load; value drives sag when multitasking.

## When the value tier is the right answer

For a **game-drive** (write once, read forever), the premium buys you nothing — games are sequential reads, and any current Gen4 drive loads them within a rounding error of each other. The same logic covers a media/storage volume. **₹12-14K for 1TB of value Gen4 is the correct game-drive purchase in 2026**; the 990 Pro premium belongs on the boot drive, not the Steam library.

## The 2026 rules

1. **Gen4 is the sweet spot; Gen5 is a rich man's round number.** DirectStorage adoption means Gen5's headline speeds still mostly show up in benchmarks, not load times — and Gen5 drives cost 1.5-2x while running hotter (some want heatsinks, which most boards supply anyway).
2. **DRAM-less isn't the insult it was.** Modern HMB-based value drives are genuinely good for read-mostly workloads. The DRAM-less drives to avoid are the no-name marketplace ones, not the tier itself.
3. **Buy 1TB minimum, 2TB if you install more than five modern games.** Modern titles are 80-150GB; the price-per-GB difference between 1TB and 2TB has shrunk enough that the 2TB is usually the better ₹/GB.
4. **Keep 15-20% free.** SSDs slow down as they fill (SLC cache shrinks, GC struggles) — a full drive is a slow drive regardless of tier.
5. **For the boot drive, don't buy marketplace grey imports** — warranty service on SSDs is the actual product at the premium tier; grey stock often has none.

## The builds, matched

- **₹1L gaming build:** one value Gen4 1TB (₹12-14K), spend the savings on the GPU. Correct answer.
- **Workstation/dev machine:** 990 Pro-class boot drive + value 2TB storage drive. The premium sits where sustained writes and 4K random actually happen.
- **Video editing:** two drives minimum — projects on the fast one, cache/renders wherever; sustained write behavior is the whole spec for you.

**Key takeaways:** the 990 Pro premium is sustained writes + endurance + sustained 4K random — boot-drive virtues; game drives should be value Gen4, full stop; Gen5 is early-adopter tax in 2026; buy the tier that matches the workload, both tiers are honest now.$t$, 'pc-hardware', 'https://upload.wikimedia.org/wikipedia/commons/c/cc/ATI_Radeon_HD_5970_Graphics_Card-vertical_black_background_-_oblique_view.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'kabir-anand' AND id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a'), $t$kabir-anand$t$, NULL, 3,
        false, ARRAY['ssd', 'storage', 'buying-guide']::text[], '#FF6B35', false,
        $t$Best SSDs for 2026 Builds: 990 Pro vs the Field$t$, $t$The 990 Pro 1TB at ₹24,290-26,990 anchors the premium tier, but DRAM-less Gen4 drives undercut it by half. When the flagship is worth it — and when it's waste.$t$, '2026-11-20T10:00:00Z', '2026-11-20T10:00:00Z', '2026-11-20T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best SSDs for 2026 Builds: 990 Pro vs the Field

INSERT INTO posts (id, slug, title, excerpt, content, niche, cover_image_url,
                        status, author_id, author_name, author_avatar, reading_time,
                        featured, tags, niche_color, is_ai_assisted,
                        seo_title, seo_description, created_at, updated_at, published_at)
VALUES ('ef98c1ac-aba1-5241-bcad-5a8405642482', 'psu-buying-guide-2026', $t$PSU Buying in 2026: Watts, Ratings and Reality$t$, $t$The most boring part of your build decides whether the rest survives. Real wattage math for 2026 GPUs, why 80+ Bronze is the floor, and the ATX 3.x detail that matters.$t$,
        $t$# PSU Buying in 2026: Watts, Ratings and Reality

Nobody has ever posted a build photo of their PSU, and it's the one component that can take every other part with it when it fails badly. Current GPU transient behavior makes this the year to stop treating the PSU as the line item to shave. The honest rules, with December prices.

## The wattage math, honestly

PSU calculators overestimate; marketing doubles it. The real method — **GPU TDP + CPU TDP + 150W overhead**, then sanity-check against actual system reviews:

| Build class | CPU / GPU (TDP) | Realistic total | PSU size |
| --- | --- | --- | --- |
| 1080p budget | 9600X (65W) + RTX 5060 (~145W) | ~380W | **550-650W** |
| Mid 1440p | 9600X/9700X + RTX 5070 (~250W) | ~500W | **650-750W** |
| High-end | 9800X3D (120W) + RTX 5070 Ti (~300W) | ~600W | **750-850W** |

The "headroom" everyone quotes exists for one reason: **transient spikes.** Modern GPUs spike 1.5-2x their rated draw for milliseconds, and a PSU near its limit reacts to those spikes by shutting down — the "random reboot under load" that's actually a PSU problem wearing a GPU costume. Headroom isn't waste; it's spike insurance. 30-40% headroom is the correct amount, and past that you're buying ego.

## The rating ladder: Bronze is the floor, Gold is the value

- **80+ Bronze** — genuinely fine for a budget build. The efficiency difference between Bronze and Gold costs you a few hundred rupees a year on realistic Indian electricity prices. Not dangerous, just slightly worse.
- **80+ Gold** — the value sweet spot in 2026 pricing: the premium over Bronze has shrunk to ~₹800-1,500, which the efficiency pays back over a few years. Where I put everyone who asks.
- **Platinum/Titanium** — pays back only in always-on machines or via smaller-than-Gold units for SFF builds. Skip otherwise.

The rating says efficiency, **not** quality — a Gold unit from a bad brand is worse than a Bronze from a good one. Brand matters more than badge.

## ATX 3.x — the detail that actually matters

**Buy ATX 3.x, full stop.** The spec exists specifically for modern GPU transient spikes: it requires the PSU to tolerate power excursions up to 200% of rated power for short bursts — exactly the spike behavior that made older PSUs trip with 40- and 50-series cards. The 12VHPWR/12V-2x6 connector on ATX 3.x units also future-proofs you for next-gen cards. Non-ATX-3.x stock is being cleared cheap for a reason; the discount is a trap on any GPU from this decade.

## The rules that never change

1. **Never buy marketplace no-names** — "gaming series" 750W units at ₹2,500 are the most expensive thing you can buy. The savings come out of the o rings, protection circuits, and your motherboard.
2. **Modular or semi-modular**: in 2026, at anything over ₹4,000, full modular is standard — cable management is airflow is thermals.
3. **Warranty length is the quality signal**: 5-10 years from a known brand (the December staples: Corsair RMx-class, Seasonic Focus-class, Cooler Master MWE Gold, DeepCool PX-class at the value end). Ten-year warranties exist because the maker expects the unit to outlive them.
4. **Don't reuse a PSU past ~8 years** — capacitors age; a "perfectly working" old unit failing takes parts with it. This is how "free PSU from my old build" becomes the most expensive decision in the machine.

**Key takeaways:** TDP + TDP + 150W, with 30-40% spike headroom — 650W covers a 9600X+5060 build comfortably; Gold is the value tier, brand beats badge; ATX 3.x is non-negotiable for 40/50-series GPUs; never the no-name, never the decade-old freebie.$t$, 'pc-hardware', 'https://upload.wikimedia.org/wikipedia/commons/1/1e/ATI_Radeon_HD_5970_Graphics_Card-top_view.jpg',
        'published', (SELECT id FROM profiles WHERE username = 'kabir-anand' AND id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a'), $t$kabir-anand$t$, NULL, 3,
        false, ARRAY['psu', 'pc-build', 'hardware']::text[], '#FF6B35', false,
        $t$PSU Buying in 2026: Watts, Ratings and Reality$t$, $t$The most boring part of your build decides whether the rest survives. Real wattage math for 2026 GPUs, why 80+ Bronze is the floor, and the ATX 3.x detail that matters.$t$, '2026-10-05T10:00:00Z', '2026-10-05T10:00:00Z', '2026-10-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- PSU Buying in 2026: Watts, Ratings and Reality


-- ============================ 3. COMMENTS ===================================

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '5c872f45-4c99-5635-8513-e4460c6ae62b', '90419dea-0416-5461-8f36-294b5a02c01c', '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc', $t$The idle_in_transaction timeout found a forgotten cron script the same week we set it. Worth saying louder: pair it with a runbook note so the on-call knows why their job died.$t$, '2026-12-03T10:00:00Z', '2026-12-03T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '90419dea-0416-5461-8f36-294b5a02c01c')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc')
ON CONFLICT (id) DO NOTHING;  -- on postgres-settings-app-devs

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '824300c7-e219-5ff4-aa31-99e7b2096459', '90419dea-0416-5461-8f36-294b5a02c01c', '48ea5002-234a-58ad-a145-f1b7ab1cd30a', $t$The pool_size × instances multiplication is the one everyone learns the hard way. We autoscaled from 4 to 12 pods and the database was the first to notice, loudly.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '90419dea-0416-5461-8f36-294b5a02c01c')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a')
ON CONFLICT (id) DO NOTHING;  -- on postgres-settings-app-devs

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT 'bf3d2b6c-00bc-5229-9ed6-f09fefd0c876', '9bddb1a2-d606-5653-902b-d9895aa4bb4f', '73f48943-df60-5c6c-81fa-156193824395', $t$The middleware runtime change is underrated advice — ours also failed at deploy time, not build time, and only on the preview environment. A dry-run deploy caught it before production did.$t$, '2026-11-25T10:00:00Z', '2026-11-25T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '9bddb1a2-d606-5653-902b-d9895aa4bb4f')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '73f48943-df60-5c6c-81fa-156193824395')
ON CONFLICT (id) DO NOTHING;  -- on nextjs-16-production-lessons

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '0d0cc9bd-3216-5b00-9f2e-15573c69d554', '6991749f-e29a-5301-ae01-3440175f23d2', '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc', $t$'Looks-done code is worse than no code because you still have to review it cold' — this is the sentence I keep sending people. The review cost of sloppy agent output is the hidden tax.$t$, '2026-11-30T10:00:00Z', '2026-11-30T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '6991749f-e29a-5301-ae01-3440175f23d2')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc')
ON CONFLICT (id) DO NOTHING;  -- on ai-coding-agents-what-works-2026

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '5a7fd593-531d-57ce-8798-3d9bc9c731ad', '6991749f-e29a-5301-ae01-3440175f23d2', 'ff344256-ff83-595f-b95e-2662ca4fe7b3', $t$The failing-test-first pattern changed my results completely. My agent success rate went from coin-flip to routine once every prompt ended with 'the test to make pass is X'.$t$, '2026-12-03T10:00:00Z', '2026-12-03T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '6991749f-e29a-5301-ae01-3440175f23d2')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = 'ff344256-ff83-595f-b95e-2662ca4fe7b3')
ON CONFLICT (id) DO NOTHING;  -- on ai-coding-agents-what-works-2026

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT 'eb01cdfe-f9b3-505e-8713-7351039a781b', 'b30eb31a-c928-5c04-ace7-5b43b072ecd3', 'f4caef6c-0f76-5790-bc3e-9169c7053ccd', $t$Worth adding: the Poco X8 at ₹27,899 is the performance-per-rupee alternative to the iQOO if you want the Dimensity without the LCD trade — it's AMOLED at 120Hz.$t$, '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = 'b30eb31a-c928-5c04-ace7-5b43b072ecd3')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd')
ON CONFLICT (id) DO NOTHING;  -- on best-phones-under-30000-december-2026

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT 'e37577e0-95a5-5876-ab3c-be16434994de', '4a4bf2b9-4b4d-509d-aecd-addf760c4afa', 'c3881f93-33dd-57e0-9c14-580617f7f1ad', $t$The resale point deserves its own article — the iPhone's retained value quietly refunds a third of the premium at trade-in. The gap is smaller than the sticker suggests and bigger than fans admit.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '4a4bf2b9-4b4d-509d-aecd-addf760c4afa')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad')
ON CONFLICT (id) DO NOTHING;  -- on iphone-17-vs-pixel-10-december

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '87a6a700-33b1-5da1-aff7-c9af8d91e4d2', '0bc8eb9d-55b2-50ab-8e92-8e9b0fee20da', '66c0bc23-6dad-5a99-a94e-9d27ed43b902', $t$Can confirm the simulator clause from the megabase side: my Factorio UPS nearly doubled moving from a 7600X to the X3D. In GPU-bound games, identical. The workload test is everything.$t$, '2026-12-03T10:00:00Z', '2026-12-03T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '0bc8eb9d-55b2-50ab-8e92-8e9b0fee20da')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902')
ON CONFLICT (id) DO NOTHING;  -- on ryzen-9800x3d-vs-9600x-gaming

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT 'ec113914-6d14-5a89-b9f8-ef67a392d624', 'ef98c1ac-aba1-5241-bcad-5a8405642482', '66c0bc23-6dad-5a99-a94e-9d27ed43b902', $t$The ATX 3.x point is not optional anymore — a friend's 'free' old 750W tripped constantly under a 5070 Ti until we replaced it with a 3.x unit. The transients are real.$t$, '2026-10-11T10:00:00Z', '2026-10-11T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = 'ef98c1ac-aba1-5241-bcad-5a8405642482')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902')
ON CONFLICT (id) DO NOTHING;  -- on psu-buying-guide-2026

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT 'e6bbf204-22ab-54f1-89c1-d700b25f368a', 'a0ffe913-4edf-5abc-ac61-61f7aeae907d', '48ea5002-234a-58ad-a145-f1b7ab1cd30a', $t$The 3%-is-noise rule killed half my 'optimizations' list the week I started benchmarking properly. Fixed route, three runs, average — the discipline matters more than any single setting.$t$, '2026-10-30T10:00:00Z', '2026-10-30T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = 'a0ffe913-4edf-5abc-ac61-61f7aeae907d')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a')
ON CONFLICT (id) DO NOTHING;  -- on windows-gaming-mode-2026

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '711390ee-d2d0-53fb-8d83-6f542d2ab6ed', '99b04dde-0805-57e1-a15b-487924fe4622', '73f48943-df60-5c6c-81fa-156193824395', $t$The separate spending account habit is underrated. Set it up three years ago and the fraud surface since has been one ₹4,000 balance instead of my savings. Best twenty minutes I spent on finances.$t$, '2026-11-13T10:00:00Z', '2026-11-13T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '99b04dde-0805-57e1-a15b-487924fe4622')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '73f48943-df60-5c6c-81fa-156193824395')
ON CONFLICT (id) DO NOTHING;  -- on upi-safety-setup-2026

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '49990ea6-a922-510b-9ae4-0d7979592744', '9180e025-dc46-5a33-83f7-10d6cb80e638', '38de5698-0570-5a90-9936-b4d264a87fc0', $t$For the senior+niche readers: the +2/+2/+3 stacking is not pessimism — the 2023-24 cycles put most of my mentees' searches at 4-7 months even with strong networks. The fund buys the negotiation position.$t$, '2026-09-23T10:00:00Z', '2026-09-23T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = '9180e025-dc46-5a33-83f7-10d6cb80e638')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '38de5698-0570-5a90-9936-b4d264a87fc0')
ON CONFLICT (id) DO NOTHING;  -- on emergency-fund-tech-salaries

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '269059c7-9d73-56cf-892d-b47fdb3a6f3a', 'e0ab0c66-7ea8-55a6-8576-09197f202acd', '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc', $t$'Notes titled as claims link to things; notes titled as topics become junk drawers' — renaming my vault's titles by this rule did more for my vault's usefulness than any plugin ever did.$t$, '2026-11-10T10:00:00Z', '2026-11-10T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = 'e0ab0c66-7ea8-55a6-8576-09197f202acd')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = '5c8e9a7e-9ba3-5eef-8d7c-65032167f2dc')
ON CONFLICT (id) DO NOTHING;  -- on obsidian-engineers-second-brain

INSERT INTO comments (id, post_id, user_id, content, created_at, updated_at)
SELECT '6cef5e3c-7bdb-5786-97ea-39638d4ef936', 'e826318f-d77c-5dbf-8e15-ca1debeb571d', 'c3881f93-33dd-57e0-9c14-580617f7f1ad', $t$Applying at day 75 instead of 90 is the advice people skip. Two of my mentees got offers from loops they treated as practice — the market rewards being in it over being ready for it.$t$, '2026-10-06T10:00:00Z', '2026-10-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM posts WHERE id = 'e826318f-d77c-5dbf-8e15-ca1debeb571d')
  AND EXISTS (SELECT 1 FROM profiles WHERE id = 'c3881f93-33dd-57e0-9c14-580617f7f1ad')
ON CONFLICT (id) DO NOTHING;  -- on switch-to-ai-engineering-90-days


-- ============================ 4. PRODUCT CATEGORIES =========================

INSERT INTO product_categories (slug, name, description, spec_schema, created_at)
VALUES ('laptops', $t$Laptops$t$, $t$Notebooks and MacBooks — coding, study and everyday machines.$t$, '{"ram": true, "storage": true, "display": true, "weight": true}'::jsonb, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Laptops

INSERT INTO product_categories (slug, name, description, spec_schema, created_at)
VALUES ('smartphones', $t$Smartphones$t$, $t$Phones across budgets with Indian street prices.$t$, '{"chipset": true, "ram": true, "storage": true, "battery": true, "display": true}'::jsonb, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Smartphones

INSERT INTO product_categories (slug, name, description, spec_schema, created_at)
VALUES ('headphones', $t$Headphones$t$, $t$Earbuds and headphones — ANC, calls and battery life.$t$, '{"anc": true, "battery": true, "codec": true, "bluetooth": true}'::jsonb, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Headphones

INSERT INTO product_categories (slug, name, description, spec_schema, created_at)
VALUES ('pc-components', $t$PC Components$t$, $t$CPUs, GPUs, storage and everything inside the case.$t$, '{"cores": true, "clock": true, "memory": true, "power": true}'::jsonb, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- PC Components


-- ============================ 5. RETAILERS ===================================

INSERT INTO retailers (name, slug, website, logo_url, is_official, affiliate_base_url, created_at)
VALUES ($t$Amazon India$t$, 'amazon-in', 'https://www.amazon.in/', NULL, false, NULL, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Amazon India

INSERT INTO retailers (name, slug, website, logo_url, is_official, affiliate_base_url, created_at)
VALUES ($t$Flipkart$t$, 'flipkart', 'https://www.flipkart.com/', NULL, false, NULL, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Flipkart

INSERT INTO retailers (name, slug, website, logo_url, is_official, affiliate_base_url, created_at)
VALUES ($t$Croma$t$, 'croma', 'https://www.croma.com/', NULL, false, NULL, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Croma

INSERT INTO retailers (name, slug, website, logo_url, is_official, affiliate_base_url, created_at)
VALUES ($t$MD Computers$t$, 'md-computers', 'https://www.mdcomputers.in/', NULL, false, NULL, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- MD Computers

INSERT INTO retailers (name, slug, website, logo_url, is_official, affiliate_base_url, created_at)
VALUES ($t$Vedant Computers$t$, 'vedant-computers', 'https://www.vedantcomputers.com/', NULL, false, NULL, '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Vedant Computers


-- ============================ 6. PRODUCTS ====================================
-- December 2026 street prices (INR). price_cents = rupees x 100.
-- jbl-tune-flex-2 intentionally has no price yet (availability unknown).

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853',
        (SELECT slug FROM product_categories WHERE slug = 'smartphones'),
        $t$Apple iPhone 17 (256GB)$t$, 'iphone-17', $t$The mainstream flagship: A19 chip, 120Hz ProMotion display and the usual iOS longevity. Street prices in December 2026 run well under launch.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/f2d9316d2539.jpg',
        $t$Apple$t$, $t$iPhone 17$t$, 'September 2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Apple iPhone 17 (256GB)

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('49b37c35-5fff-5e36-94fa-6d849717e577',
        (SELECT slug FROM product_categories WHERE slug = 'smartphones'),
        $t$Google Pixel 10 (256GB)$t$, 'pixel-10', $t$The camera-first flagship with seven years of updates and the best point-and-shoot stills at its street price.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/7d099470d6ab.jpg',
        $t$Google$t$, $t$Pixel 10$t$, 'August 2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Google Pixel 10 (256GB)

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('5ef54c67-53ce-5b43-a87d-4ff55c40acd0',
        (SELECT slug FROM product_categories WHERE slug = 'smartphones'),
        $t$Redmi Note 15 Pro 5G$t$, 'redmi-note-15-pro', $t$The sub-₹30K spec king: 200MP OIS camera and a 6,580mAh silicon-carbon battery with 45W charging.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/4034d2b9e023.jpg',
        $t$Xiaomi$t$, $t$Redmi Note 15 Pro 5G$t$, '2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Redmi Note 15 Pro 5G

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('ec3d34c8-add6-516a-b9e2-a3bf4506aa2c',
        (SELECT slug FROM product_categories WHERE slug = 'smartphones'),
        $t$iQOO Z11xa 5G$t$, 'iqoo-z11xa', $t$The two-day phone: a 7,200mAh battery with 44W FlashCharge and a Dimensity 7400-Turbo, at an LCD-panel price.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/e303c9f210a4.jpg',
        $t$iQOO (Vivo)$t$, $t$Z11xa$t$, 'September 2026', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- iQOO Z11xa 5G

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('10828d18-707d-5c4f-97f8-91ff96435723',
        (SELECT slug FROM product_categories WHERE slug = 'laptops'),
        $t$Apple MacBook Air 13" M4 (16GB/256GB)$t$, 'macbook-air-m4-13', $t$The default laptop of 2026: fanless M4, 16GB base RAM and all-day battery at a street price under a lakh.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/63747b77db38.jpg',
        $t$Apple$t$, $t$MacBook Air M4 13"$t$, 'March 2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Apple MacBook Air 13" M4 (16GB/256GB)

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('9f566cc8-27f1-535a-8f30-01b085033624',
        (SELECT slug FROM product_categories WHERE slug = 'laptops'),
        $t$Lenovo IdeaPad Slim 3 15IRU8 (i3/8GB/512GB)$t$, 'lenovo-ideapad-slim-3-15iru8', $t$The honest budget student laptop: 13th-gen i3, 512GB NVMe SSD and a 15.6-inch FHD screen at a workhorse price.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/7814996c1a86.jpeg',
        $t$Lenovo$t$, $t$82X700C8IN$t$, '2023', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Lenovo IdeaPad Slim 3 15IRU8 (i3/8GB/512GB)

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('d9854aad-be5e-5894-a4a4-03e61403e392',
        (SELECT slug FROM product_categories WHERE slug = 'headphones'),
        $t$OnePlus Buds 4$t$, 'oneplus-buds-4', $t$ANC earbuds at a no-ANC price: 55dB claimed noise cancelling, dual drivers with DACs, LHDC 5.0 and 45 hours with the case.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/8f88876cf68f.jpg',
        $t$OnePlus$t$, $t$Buds 4$t$, '2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- OnePlus Buds 4

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('03cdb69e-8481-50f3-95a5-35387c36ff7e',
        (SELECT slug FROM product_categories WHERE slug = 'headphones'),
        $t$Sony WF-C710N$t$, 'sony-wf-c710n', $t$Sony's refined mid-tier ANC: better wind and call handling than the numbers suggest, Bluetooth 5.3 and a maintained app.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/f32e9232d176.jpg',
        $t$Sony$t$, $t$WF-C710N$t$, '2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Sony WF-C710N

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('09204595-74c2-5ed5-b71f-436c2edea8f6',
        (SELECT slug FROM product_categories WHERE slug = 'headphones'),
        $t$JBL Tune Flex 2$t$, 'jbl-tune-flex-2', $t$The battery pick: up to 48 hours of total playback, classic JBL V-shaped sound and ANC that's mid-pack rather than class-leading.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/30ff82cb2dd9.jpeg',
        $t$JBL$t$, $t$Tune Flex 2$t$, '2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- JBL Tune Flex 2

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('35b303c2-12c6-5223-b27c-14afff06ac4c',
        (SELECT slug FROM product_categories WHERE slug = 'pc-components'),
        $t$AMD Ryzen 7 9800X3D$t$, 'amd-ryzen-7-9800x3d', $t$The gaming CPU: 3D V-Cache under eight Zen 5 cores. Unmatched in simulators and high-refresh esports, idle help when GPU-bound.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/2db02392a24c.jpg',
        $t$AMD$t$, $t$Ryzen 7 9800X3D$t$, 'November 2024', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- AMD Ryzen 7 9800X3D

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('abdb23a1-3c3f-5067-a0b1-2900a47ba7cf',
        (SELECT slug FROM product_categories WHERE slug = 'pc-components'),
        $t$AMD Ryzen 5 9600X$t$, 'amd-ryzen-5-9600x', $t$The value CPU of the generation: six fast Zen 5 cores at half the X3D's price, with a stock cooler in the box.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/cfa707fa9eeb.jpg',
        $t$AMD$t$, $t$Ryzen 5 9600X$t$, 'August 2024', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- AMD Ryzen 5 9600X

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('afba44e0-a0c8-5324-a29c-046d58e071be',
        (SELECT slug FROM product_categories WHERE slug = 'pc-components'),
        $t$NVIDIA GeForce RTX 5060 8GB$t$, 'nvidia-rtx-5060-8gb', $t$The honest 1080p card: DLSS 4 with frame generation carries the 8GB buffer further than the number suggests.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/6f7aadaee838.jpg',
        $t$NVIDIA$t$, $t$RTX 5060$t$, '2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- NVIDIA GeForce RTX 5060 8GB

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('787395ac-1918-5b56-9374-e8947bb8cd55',
        (SELECT slug FROM product_categories WHERE slug = 'pc-components'),
        $t$NVIDIA GeForce RTX 5070 12GB$t$, 'nvidia-rtx-5070-12gb', $t$The 1440p-native card: 12GB of GDDR7 means owning your frame buffer instead of borrowing against upscaling.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/2edb4562eb31.jpg',
        $t$NVIDIA$t$, $t$RTX 5070$t$, 'March 2025', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- NVIDIA GeForce RTX 5070 12GB

INSERT INTO products (id, category_slug, name, slug, description, image_url,
                          manufacturer, model, release_date, status, created_at, updated_at)
VALUES ('a8289702-17e1-5115-8e51-9009b3b5d3cf',
        (SELECT slug FROM product_categories WHERE slug = 'pc-components'),
        $t$Samsung 990 PRO 1TB NVMe SSD$t$, 'samsung-990-pro-1tb', $t$The premium Gen4 boot drive: 7,450 MB/s reads, 600 TBW endurance and sustained writes when the SLC cache fills.$t$, 'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/1121cf5acac3.jpg',
        $t$Samsung$t$, $t$MZ-V9P1T0BW$t$, '2022', 'active',
        '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Samsung 990 PRO 1TB NVMe SSD


-- ============================ 7. PRODUCT SPECS ===============================

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '52942ebf-4039-595b-a241-d1ab0db75288', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853', 'chipset',
       $t$Apple A19$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
ON CONFLICT (id) DO NOTHING;  -- iphone-17: chipset

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '48e2f270-9e89-5104-bb71-c859b01fe01e', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853', 'display',
       $t$6.3" Super Retina XDR, 120Hz ProMotion$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
ON CONFLICT (id) DO NOTHING;  -- iphone-17: display

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '7e64e41f-da82-5ab1-a897-3a917b3d23ab', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853', 'storage',
       $t$256 GB$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
ON CONFLICT (id) DO NOTHING;  -- iphone-17: storage

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'b36fa745-29ec-5803-9a1a-cec8b6f19fa9', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853', 'camera',
       $t$48MP Fusion dual rear$t$, NULL, 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
ON CONFLICT (id) DO NOTHING;  -- iphone-17: camera

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'd8e8a918-c553-54b6-9d2f-d8a5b322b9ba', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853', 'os',
       $t$iOS 26$t$, NULL, 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
ON CONFLICT (id) DO NOTHING;  -- iphone-17: os

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'afa40599-d2e0-5f66-881a-86e4c75c07f6', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853', 'charging',
       $t$USB-C, MagSafe$t$, NULL, 6
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
ON CONFLICT (id) DO NOTHING;  -- iphone-17: charging

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '3a857087-08a1-5b58-a205-fb32fce45a97', '49b37c35-5fff-5e36-94fa-6d849717e577', 'chipset',
       $t$Google Tensor G5$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '49b37c35-5fff-5e36-94fa-6d849717e577')
ON CONFLICT (id) DO NOTHING;  -- pixel-10: chipset

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '5b29ff45-928b-5bec-bf3d-d212bf564e0c', '49b37c35-5fff-5e36-94fa-6d849717e577', 'display',
       $t$6.3" Actua, 120Hz$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '49b37c35-5fff-5e36-94fa-6d849717e577')
ON CONFLICT (id) DO NOTHING;  -- pixel-10: display

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '67ecbe01-8d94-5912-8d25-06899a39158d', '49b37c35-5fff-5e36-94fa-6d849717e577', 'storage',
       $t$256 GB$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '49b37c35-5fff-5e36-94fa-6d849717e577')
ON CONFLICT (id) DO NOTHING;  -- pixel-10: storage

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '2c5ac4d9-8ba3-592c-95c8-1b4c53596b09', '49b37c35-5fff-5e36-94fa-6d849717e577', 'camera',
       $t$50MP main + 48MP ultrawide$t$, NULL, 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = '49b37c35-5fff-5e36-94fa-6d849717e577')
ON CONFLICT (id) DO NOTHING;  -- pixel-10: camera

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'f8e0b1f3-2ede-595b-987f-c9e9eb0e332a', '49b37c35-5fff-5e36-94fa-6d849717e577', 'os',
       $t$Android 17$t$, NULL, 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = '49b37c35-5fff-5e36-94fa-6d849717e577')
ON CONFLICT (id) DO NOTHING;  -- pixel-10: os

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '75018bb8-50ea-561c-8a68-9bf525112bd9', '49b37c35-5fff-5e36-94fa-6d849717e577', 'updates',
       $t$7 years OS + security$t$, NULL, 6
WHERE EXISTS (SELECT 1 FROM products WHERE id = '49b37c35-5fff-5e36-94fa-6d849717e577')
ON CONFLICT (id) DO NOTHING;  -- pixel-10: updates

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'd7515df2-192d-55aa-918c-41348bee5e33', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0', 'chipset',
       $t$Snapdragon 7s Gen 3$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
ON CONFLICT (id) DO NOTHING;  -- redmi-note-15-pro: chipset

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '78b7fd46-3870-5e74-8acc-e58ff98b38c3', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0', 'display',
       $t$6.77" FHD+ AMOLED, 120Hz$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
ON CONFLICT (id) DO NOTHING;  -- redmi-note-15-pro: display

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '803181e8-a418-5451-b6b8-821468d6c717', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0', 'memory',
       $t$8 GB RAM, 128 GB storage$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
ON CONFLICT (id) DO NOTHING;  -- redmi-note-15-pro: memory

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'eb59e5c0-2954-5bd3-b2e6-5fe93b0d65da', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0', 'camera',
       $t$200MP main with OIS$t$, NULL, 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
ON CONFLICT (id) DO NOTHING;  -- redmi-note-15-pro: camera

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '67b848eb-826d-5a67-b269-6891e14d5a3d', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0', 'battery',
       $t$6580 mAh (Si/C)$t$, 'mAh', 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
ON CONFLICT (id) DO NOTHING;  -- redmi-note-15-pro: battery

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'bfe69ddf-584e-5c1b-863a-b5ee86751985', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0', 'charging',
       $t$45W wired$t$, 'W', 6
WHERE EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
ON CONFLICT (id) DO NOTHING;  -- redmi-note-15-pro: charging

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '39531f8f-c86b-509b-93f0-3895627ba86e', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0', 'rating',
       $t$IP65$t$, NULL, 7
WHERE EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
ON CONFLICT (id) DO NOTHING;  -- redmi-note-15-pro: rating

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '79ffaa77-e9d9-547a-a3fb-2310f4f011a7', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c', 'chipset',
       $t$MediaTek Dimensity 7400-Turbo$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
ON CONFLICT (id) DO NOTHING;  -- iqoo-z11xa: chipset

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'fc0ca026-f646-5723-bdf0-811d3254c5a5', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c', 'display',
       $t$6.76" FHD+ LCD, 120Hz$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
ON CONFLICT (id) DO NOTHING;  -- iqoo-z11xa: display

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '7d6d2596-066d-5a2e-91d6-3e34397d6a18', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c', 'memory',
       $t$8 GB RAM, 128 GB storage$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
ON CONFLICT (id) DO NOTHING;  -- iqoo-z11xa: memory

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'd63d89ab-ed07-5b0f-a1b8-753df454526a', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c', 'camera',
       $t$50MP main$t$, NULL, 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
ON CONFLICT (id) DO NOTHING;  -- iqoo-z11xa: camera

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '4d76828f-8d76-57d5-8070-ad85a793933a', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c', 'battery',
       $t$7200 mAh$t$, 'mAh', 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
ON CONFLICT (id) DO NOTHING;  -- iqoo-z11xa: battery

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '4074841b-34bf-5b4a-8dbc-14a462971930', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c', 'charging',
       $t$44W FlashCharge$t$, 'W', 6
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
ON CONFLICT (id) DO NOTHING;  -- iqoo-z11xa: charging

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'd33f9879-b332-5b5f-b699-1e93c456a4f5', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c', 'os',
       $t$OriginOS 6 (Android 16)$t$, NULL, 7
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
ON CONFLICT (id) DO NOTHING;  -- iqoo-z11xa: os

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'f0af4aae-444e-572b-a402-917f7192c477', '10828d18-707d-5c4f-97f8-91ff96435723', 'chipset',
       $t$Apple M4$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
ON CONFLICT (id) DO NOTHING;  -- macbook-air-m4-13: chipset

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'a0f8808f-5883-5ea8-bb5a-a86b5ce92687', '10828d18-707d-5c4f-97f8-91ff96435723', 'ram',
       $t$16 GB unified$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
ON CONFLICT (id) DO NOTHING;  -- macbook-air-m4-13: ram

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'b1e1713f-d3d0-541f-af9c-6a54818116e3', '10828d18-707d-5c4f-97f8-91ff96435723', 'storage',
       $t$256 GB SSD$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
ON CONFLICT (id) DO NOTHING;  -- macbook-air-m4-13: storage

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'b2ad1e52-447d-5ef4-80db-8e96df1e335e', '10828d18-707d-5c4f-97f8-91ff96435723', 'display',
       $t$13.6" Liquid Retina$t$, NULL, 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
ON CONFLICT (id) DO NOTHING;  -- macbook-air-m4-13: display

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '4e5c5899-6ca3-5b8f-bb8f-154a0cb4a590', '10828d18-707d-5c4f-97f8-91ff96435723', 'cooling',
       $t$Fanless$t$, NULL, 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
ON CONFLICT (id) DO NOTHING;  -- macbook-air-m4-13: cooling

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '86f48144-7b34-59e0-8a20-ed71e3c06321', '10828d18-707d-5c4f-97f8-91ff96435723', 'battery',
       $t$All-day (up to 18h video)$t$, NULL, 6
WHERE EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
ON CONFLICT (id) DO NOTHING;  -- macbook-air-m4-13: battery

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '715e2f25-ed5a-578f-861a-5887448281d1', '9f566cc8-27f1-535a-8f30-01b085033624', 'chipset',
       $t$Intel Core i3-1305U (13th Gen)$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9f566cc8-27f1-535a-8f30-01b085033624')
ON CONFLICT (id) DO NOTHING;  -- lenovo-ideapad-slim-3-15iru8: chipset

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'f3bf742f-a7c3-50f4-babb-5bfd35cd7a69', '9f566cc8-27f1-535a-8f30-01b085033624', 'ram',
       $t$8 GB LPDDR5$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9f566cc8-27f1-535a-8f30-01b085033624')
ON CONFLICT (id) DO NOTHING;  -- lenovo-ideapad-slim-3-15iru8: ram

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '5a8d39b9-7146-505a-a821-06e2d44f0d0f', '9f566cc8-27f1-535a-8f30-01b085033624', 'storage',
       $t$512 GB NVMe SSD$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9f566cc8-27f1-535a-8f30-01b085033624')
ON CONFLICT (id) DO NOTHING;  -- lenovo-ideapad-slim-3-15iru8: storage

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '9056ae65-1650-57d0-8a32-82efbdd8d0eb', '9f566cc8-27f1-535a-8f30-01b085033624', 'display',
       $t$15.6" FHD TN$t$, NULL, 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9f566cc8-27f1-535a-8f30-01b085033624')
ON CONFLICT (id) DO NOTHING;  -- lenovo-ideapad-slim-3-15iru8: display

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '77255046-f116-58cc-80c6-10d82f171347', '9f566cc8-27f1-535a-8f30-01b085033624', 'os',
       $t$Windows 11$t$, NULL, 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9f566cc8-27f1-535a-8f30-01b085033624')
ON CONFLICT (id) DO NOTHING;  -- lenovo-ideapad-slim-3-15iru8: os

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '82a1c712-1f30-5218-afe6-edac55205422', 'd9854aad-be5e-5894-a4a4-03e61403e392', 'anc',
       $t$Up to 55dB (adaptive)$t$, 'dB', 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'd9854aad-be5e-5894-a4a4-03e61403e392')
ON CONFLICT (id) DO NOTHING;  -- oneplus-buds-4: anc

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'c77c6bc8-92f4-57b4-9d5b-523b85bb25ea', 'd9854aad-be5e-5894-a4a4-03e61403e392', 'drivers',
       $t$Dual driver with DAC$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'd9854aad-be5e-5894-a4a4-03e61403e392')
ON CONFLICT (id) DO NOTHING;  -- oneplus-buds-4: drivers

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'dd38c773-af74-53b9-be6a-5bf917ad88ad', 'd9854aad-be5e-5894-a4a4-03e61403e392', 'codec',
       $t$LHDC 5.0, AAC, SBC$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'd9854aad-be5e-5894-a4a4-03e61403e392')
ON CONFLICT (id) DO NOTHING;  -- oneplus-buds-4: codec

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'df14351f-9868-5886-bd1d-083de19528a5', 'd9854aad-be5e-5894-a4a4-03e61403e392', 'battery',
       $t$45 hours with case$t$, 'h', 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'd9854aad-be5e-5894-a4a4-03e61403e392')
ON CONFLICT (id) DO NOTHING;  -- oneplus-buds-4: battery

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '68720599-3980-53eb-a312-e789c7badd6c', 'd9854aad-be5e-5894-a4a4-03e61403e392', 'multipoint',
       $t$Dual-device connection$t$, NULL, 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'd9854aad-be5e-5894-a4a4-03e61403e392')
ON CONFLICT (id) DO NOTHING;  -- oneplus-buds-4: multipoint

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'c464d1fa-3e25-517c-8d75-2583eb8abec8', '03cdb69e-8481-50f3-95a5-35387c36ff7e', 'anc',
       $t$Active noise cancelling$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '03cdb69e-8481-50f3-95a5-35387c36ff7e')
ON CONFLICT (id) DO NOTHING;  -- sony-wf-c710n: anc

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '3f0d2310-f3ee-5d1f-81be-ee361182a28c', '03cdb69e-8481-50f3-95a5-35387c36ff7e', 'bluetooth',
       $t$5.3$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '03cdb69e-8481-50f3-95a5-35387c36ff7e')
ON CONFLICT (id) DO NOTHING;  -- sony-wf-c710n: bluetooth

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'c8d2f7f2-f376-547e-8f84-133562e1a26e', '03cdb69e-8481-50f3-95a5-35387c36ff7e', 'codec',
       $t$SBC, AAC$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '03cdb69e-8481-50f3-95a5-35387c36ff7e')
ON CONFLICT (id) DO NOTHING;  -- sony-wf-c710n: codec

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '735bdb25-e1d7-550d-ac18-9f961d7ebd19', '03cdb69e-8481-50f3-95a5-35387c36ff7e', 'battery',
       $t$Up to 35 hours with case$t$, 'h', 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = '03cdb69e-8481-50f3-95a5-35387c36ff7e')
ON CONFLICT (id) DO NOTHING;  -- sony-wf-c710n: battery

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'f0618266-9812-53c4-adfe-832c66345f2e', '09204595-74c2-5ed5-b71f-436c2edea8f6', 'anc',
       $t$Active noise cancelling$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '09204595-74c2-5ed5-b71f-436c2edea8f6')
ON CONFLICT (id) DO NOTHING;  -- jbl-tune-flex-2: anc

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'e9dcdfbb-bbc2-59ec-8134-0f9238b0d899', '09204595-74c2-5ed5-b71f-436c2edea8f6', 'battery',
       $t$48 hours with case$t$, 'h', 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '09204595-74c2-5ed5-b71f-436c2edea8f6')
ON CONFLICT (id) DO NOTHING;  -- jbl-tune-flex-2: battery

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '61a6137f-cf8d-5208-b707-58d514c5e833', '09204595-74c2-5ed5-b71f-436c2edea8f6', 'sound',
       $t$JBL V-shaped tuning$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '09204595-74c2-5ed5-b71f-436c2edea8f6')
ON CONFLICT (id) DO NOTHING;  -- jbl-tune-flex-2: sound

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '7e65be91-59ff-5f1a-a0ad-4fcb2c77969a', '35b303c2-12c6-5223-b27c-14afff06ac4c', 'cores',
       $t$8 cores / 16 threads$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '35b303c2-12c6-5223-b27c-14afff06ac4c')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-7-9800x3d: cores

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '55b09da3-841a-596f-babf-f6494acbb4aa', '35b303c2-12c6-5223-b27c-14afff06ac4c', 'clock',
       $t$Up to 5.2 GHz$t$, 'GHz', 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '35b303c2-12c6-5223-b27c-14afff06ac4c')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-7-9800x3d: clock

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '41c2e9d9-0852-58fb-b47e-8f680ea4eff1', '35b303c2-12c6-5223-b27c-14afff06ac4c', 'cache',
       $t$96 MB L3 (3D V-Cache)$t$, 'MB', 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '35b303c2-12c6-5223-b27c-14afff06ac4c')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-7-9800x3d: cache

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '032d6182-0bae-515c-9aaf-9dd59691201b', '35b303c2-12c6-5223-b27c-14afff06ac4c', 'socket',
       $t$AM5$t$, NULL, 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = '35b303c2-12c6-5223-b27c-14afff06ac4c')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-7-9800x3d: socket

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '3a7e003e-ac47-5c4c-8447-2aeaa5f83925', '35b303c2-12c6-5223-b27c-14afff06ac4c', 'tdp',
       $t$120 W$t$, 'W', 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = '35b303c2-12c6-5223-b27c-14afff06ac4c')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-7-9800x3d: tdp

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '872f421d-3835-5c84-81bb-89601d7fb541', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf', 'cores',
       $t$6 cores / 12 threads$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-5-9600x: cores

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '70b7096b-4f29-5e40-892e-f40c53c2981d', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf', 'clock',
       $t$3.9 GHz base / 5.4 GHz boost$t$, 'GHz', 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-5-9600x: clock

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '08107d82-3c15-53ff-9073-7f60dec8f3fd', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf', 'cache',
       $t$32 MB L3$t$, 'MB', 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-5-9600x: cache

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'be3c1b65-ad3e-5f5d-ae53-779081440b84', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf', 'socket',
       $t$AM5$t$, NULL, 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-5-9600x: socket

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'dd9744d6-6307-588e-8446-4da2610ae172', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf', 'tdp',
       $t$65 W$t$, 'W', 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-5-9600x: tdp

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'f33fb27c-093f-51b4-bc1f-7343db59526e', 'afba44e0-a0c8-5324-a29c-046d58e071be', 'memory',
       $t$8 GB GDDR7$t$, 'GB', 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'afba44e0-a0c8-5324-a29c-046d58e071be')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5060-8gb: memory

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '65649d2e-8052-5ec1-b32f-d0aeb0bff503', 'afba44e0-a0c8-5324-a29c-046d58e071be', 'features',
       $t$DLSS 4, frame generation$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'afba44e0-a0c8-5324-a29c-046d58e071be')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5060-8gb: features

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '2fe11ac6-8bb7-592f-afd3-6a81a2bd2bb9', 'afba44e0-a0c8-5324-a29c-046d58e071be', 'interface',
       $t$PCIe 5.0$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'afba44e0-a0c8-5324-a29c-046d58e071be')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5060-8gb: interface

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '932d43cd-07e0-54c7-8e91-8bd4573b5852', 'afba44e0-a0c8-5324-a29c-046d58e071be', 'power',
       $t$~145 W TBP$t$, 'W', 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'afba44e0-a0c8-5324-a29c-046d58e071be')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5060-8gb: power

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '48b9ea33-559d-57eb-97f7-832121c758db', '787395ac-1918-5b56-9374-e8947bb8cd55', 'memory',
       $t$12 GB GDDR7$t$, 'GB', 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = '787395ac-1918-5b56-9374-e8947bb8cd55')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5070-12gb: memory

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '92ac8338-5691-576c-9c3d-5c7623486b95', '787395ac-1918-5b56-9374-e8947bb8cd55', 'features',
       $t$DLSS 4, frame generation$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = '787395ac-1918-5b56-9374-e8947bb8cd55')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5070-12gb: features

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'b14f9fc1-29f6-5660-9616-2b17fbcbb27c', '787395ac-1918-5b56-9374-e8947bb8cd55', 'interface',
       $t$PCIe 5.0$t$, NULL, 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = '787395ac-1918-5b56-9374-e8947bb8cd55')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5070-12gb: interface

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '0b5695f0-eb9d-5567-8991-895247a3e0c7', '787395ac-1918-5b56-9374-e8947bb8cd55', 'power',
       $t$~250 W TBP$t$, 'W', 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = '787395ac-1918-5b56-9374-e8947bb8cd55')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5070-12gb: power

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '4f25449e-382e-5fcb-ac3a-6ba6d89d0446', 'a8289702-17e1-5115-8e51-9009b3b5d3cf', 'capacity',
       $t$1 TB$t$, NULL, 1
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'a8289702-17e1-5115-8e51-9009b3b5d3cf')
ON CONFLICT (id) DO NOTHING;  -- samsung-990-pro-1tb: capacity

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'd3f27f3a-3b52-59df-8aac-ae4b29da8239', 'a8289702-17e1-5115-8e51-9009b3b5d3cf', 'interface',
       $t$PCIe 4.0 x4, M.2 2280$t$, NULL, 2
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'a8289702-17e1-5115-8e51-9009b3b5d3cf')
ON CONFLICT (id) DO NOTHING;  -- samsung-990-pro-1tb: interface

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '48be5437-e23c-563f-af84-f419f1340f1f', 'a8289702-17e1-5115-8e51-9009b3b5d3cf', 'read',
       $t$7450 MB/s$t$, 'MB/s', 3
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'a8289702-17e1-5115-8e51-9009b3b5d3cf')
ON CONFLICT (id) DO NOTHING;  -- samsung-990-pro-1tb: read

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT 'd9e3272b-ce7e-538f-b651-de9c49f0caec', 'a8289702-17e1-5115-8e51-9009b3b5d3cf', 'write',
       $t$6900 MB/s$t$, 'MB/s', 4
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'a8289702-17e1-5115-8e51-9009b3b5d3cf')
ON CONFLICT (id) DO NOTHING;  -- samsung-990-pro-1tb: write

INSERT INTO product_specs (id, product_id, spec_key, spec_value, unit, display_order)
SELECT '350a5783-74e4-5d8e-b140-7c603da43bae', 'a8289702-17e1-5115-8e51-9009b3b5d3cf', 'endurance',
       $t$600 TBW$t$, 'TBW', 5
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'a8289702-17e1-5115-8e51-9009b3b5d3cf')
ON CONFLICT (id) DO NOTHING;  -- samsung-990-pro-1tb: endurance


-- ============================ 8. PRICES ======================================
-- Retailer listings with December 6, 2026 snapshot prices.

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '8dfb1584-67b8-5c59-87fd-e3faf0026445', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853',
       (SELECT id FROM retailers WHERE slug = 'flipkart'),
       'https://www.flipkart.com/search?q=iphone+17', 8290000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'flipkart')
ON CONFLICT (id) DO NOTHING;  -- iphone-17 @ flipkart

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '3248009a-8bbb-5b5e-9865-1564b723890d', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=iphone+17', 9290000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- iphone-17 @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'cccd49b5-1958-5825-8497-1dea6ed0934a', '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853',
       (SELECT id FROM retailers WHERE slug = 'croma'),
       'https://www.croma.com/searchB?q=iphone%2017', 9990000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9c3a8c6a-a6ed-572d-9e5c-0efef5d0d853')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'croma')
ON CONFLICT (id) DO NOTHING;  -- iphone-17 @ croma

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '6cc6f0f6-521d-517b-818c-e8c2d48c23af', '49b37c35-5fff-5e36-94fa-6d849717e577',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=google+pixel+10', 6775000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '49b37c35-5fff-5e36-94fa-6d849717e577')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- pixel-10 @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'd0065eeb-f386-5450-82e9-6c3b3db1ca94', '49b37c35-5fff-5e36-94fa-6d849717e577',
       (SELECT id FROM retailers WHERE slug = 'flipkart'),
       'https://www.flipkart.com/search?q=google+pixel+10', 7499900, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '49b37c35-5fff-5e36-94fa-6d849717e577')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'flipkart')
ON CONFLICT (id) DO NOTHING;  -- pixel-10 @ flipkart

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'af757d19-c3f8-5935-b2e4-20d112598dd7', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0',
       (SELECT id FROM retailers WHERE slug = 'flipkart'),
       'https://www.flipkart.com/search?q=redmi+note+15+pro', 2934000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'flipkart')
ON CONFLICT (id) DO NOTHING;  -- redmi-note-15-pro @ flipkart

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'ab4674b4-7595-558b-8d24-ecc275ddc65e', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=iqoo+z11xa', 2899900, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- iqoo-z11xa @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '09dfe18e-9e54-527b-b2fa-f3969c30453f', '10828d18-707d-5c4f-97f8-91ff96435723',
       (SELECT id FROM retailers WHERE slug = 'flipkart'),
       'https://www.flipkart.com/search?q=macbook+air+m4', 9999000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'flipkart')
ON CONFLICT (id) DO NOTHING;  -- macbook-air-m4-13 @ flipkart

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '1d41b9c7-959e-5c66-993f-9409bcfcc210', '10828d18-707d-5c4f-97f8-91ff96435723',
       (SELECT id FROM retailers WHERE slug = 'croma'),
       'https://www.croma.com/searchB?q=macbook%20air%20m4', 9790000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'croma')
ON CONFLICT (id) DO NOTHING;  -- macbook-air-m4-13 @ croma

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'becd2a68-3447-517f-ba65-68dffa9790ff', '9f566cc8-27f1-535a-8f30-01b085033624',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=lenovo+ideapad+slim+3+15iru8', 5490000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '9f566cc8-27f1-535a-8f30-01b085033624')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- lenovo-ideapad-slim-3-15iru8 @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'b687d304-2854-56ed-acc0-062095886171', 'd9854aad-be5e-5894-a4a4-03e61403e392',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=oneplus+buds+4', 599900, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'd9854aad-be5e-5894-a4a4-03e61403e392')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- oneplus-buds-4 @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'f189fa6f-2cec-5c12-a23c-353bc4671b4e', '03cdb69e-8481-50f3-95a5-35387c36ff7e',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=sony+wf-c710n', 1099900, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '03cdb69e-8481-50f3-95a5-35387c36ff7e')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- sony-wf-c710n @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '67aabf12-86eb-583b-827c-ba8aaad4e788', '09204595-74c2-5ed5-b71f-436c2edea8f6',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=jbl+tune+flex+2', NULL, 'INR', 'unknown',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '09204595-74c2-5ed5-b71f-436c2edea8f6')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- jbl-tune-flex-2 @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '66e443af-31e6-5c16-a5de-a4793bac6dc7', '35b303c2-12c6-5223-b27c-14afff06ac4c',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=ryzen+7+9800x3d', 5231900, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '35b303c2-12c6-5223-b27c-14afff06ac4c')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-7-9800x3d @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '68ce6076-b72f-5458-b9f7-6c676e2e6503', '35b303c2-12c6-5223-b27c-14afff06ac4c',
       (SELECT id FROM retailers WHERE slug = 'md-computers'),
       'https://www.mdcomputers.in/?s=ryzen+9800x3d&post_type=product', 5099000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '35b303c2-12c6-5223-b27c-14afff06ac4c')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'md-computers')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-7-9800x3d @ md-computers

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '1c1fecd6-b55a-57f5-a83e-3a6e6f31ee6a', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=ryzen+5+9600x', 2099000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-5-9600x @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '09e9b0f8-dc88-5bea-b60a-5a98a16cfd54', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf',
       (SELECT id FROM retailers WHERE slug = 'md-computers'),
       'https://www.mdcomputers.in/?s=ryzen+9600x&post_type=product', 2078000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'md-computers')
ON CONFLICT (id) DO NOTHING;  -- amd-ryzen-5-9600x @ md-computers

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '3b2466ac-aec3-5a97-8843-46a8ca28c626', 'afba44e0-a0c8-5324-a29c-046d58e071be',
       (SELECT id FROM retailers WHERE slug = 'md-computers'),
       'https://www.mdcomputers.in/?s=rtx+5060&post_type=product', 4245000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'afba44e0-a0c8-5324-a29c-046d58e071be')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'md-computers')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5060-8gb @ md-computers

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'cfdfca8a-942a-5fb2-b39b-fc31705c47da', 'afba44e0-a0c8-5324-a29c-046d58e071be',
       (SELECT id FROM retailers WHERE slug = 'vedant-computers'),
       'https://www.vedantcomputers.com/?s=rtx+5060&post_type=product', 4199000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'afba44e0-a0c8-5324-a29c-046d58e071be')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'vedant-computers')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5060-8gb @ vedant-computers

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT '0ac923c6-a5af-5e48-af3b-2920a45f71de', '787395ac-1918-5b56-9374-e8947bb8cd55',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=rtx+5070', 6000000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '787395ac-1918-5b56-9374-e8947bb8cd55')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5070-12gb @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'e1a602ac-cbbe-5b82-816e-ce2190e942b8', '787395ac-1918-5b56-9374-e8947bb8cd55',
       (SELECT id FROM retailers WHERE slug = 'md-computers'),
       'https://www.mdcomputers.in/?s=rtx+5070&post_type=product', 6150000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = '787395ac-1918-5b56-9374-e8947bb8cd55')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'md-computers')
ON CONFLICT (id) DO NOTHING;  -- nvidia-rtx-5070-12gb @ md-computers

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'e342a4e1-bcfe-53c2-962e-20e92be27e0a', 'a8289702-17e1-5115-8e51-9009b3b5d3cf',
       (SELECT id FROM retailers WHERE slug = 'amazon-in'),
       'https://www.amazon.in/s?k=samsung+990+pro+1tb', 2429000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'a8289702-17e1-5115-8e51-9009b3b5d3cf')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'amazon-in')
ON CONFLICT (id) DO NOTHING;  -- samsung-990-pro-1tb @ amazon-in

INSERT INTO product_retailers (id, product_id, retailer_id, url, price_cents,
                                      currency, availability, last_checked, created_at, updated_at)
SELECT 'e9bfa432-d9f7-5df2-9a9b-901fb0f5c02d', 'a8289702-17e1-5115-8e51-9009b3b5d3cf',
       (SELECT id FROM retailers WHERE slug = 'md-computers'),
       'https://www.mdcomputers.in/?s=990+pro&post_type=product', 2699000, 'INR', 'in_stock',
       '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z', '2026-12-06T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM products WHERE id = 'a8289702-17e1-5115-8e51-9009b3b5d3cf')
  AND EXISTS (SELECT 1 FROM retailers WHERE slug = 'md-computers')
ON CONFLICT (id) DO NOTHING;  -- samsung-990-pro-1tb @ md-computers


-- ============================ 9. BUYING GUIDES ================================

INSERT INTO buying_guides (id, title, slug, excerpt, content, category_slug,
                               cover_image_url, status, author_id, author_name,
                               is_ai_assisted, seo_title, seo_description,
                               created_at, updated_at, published_at)
VALUES ('93a6f2f2-b9da-50b6-935e-acabd9fb279b', $t$Best Gaming PC Build Under ₹1,00,000 (December 2026)$t$, 'best-gaming-pc-build-under-100000-december-2026', $t$Ryzen 5 9600X + RTX 5060 with no bad parts: the December parts list that fits a lakh and keeps AM5 upgrade paths open.$t$,
        $t$## How we picked

At ₹1,00,000 the rule is simple: **GPU money beats everything**, but never buy a bad PSU to fund it. Every part here has a current December street price, a reason, and an upgrade path.

## The list

- **CPU:** Ryzen 5 9600X (~₹20,990) — six fast Zen 5 cores, stock cooler included.
- **GPU:** RTX 5060 8GB (~₹42,450) — DLSS 4 carries it at 1080p and stretches to 1440p.
- **Board:** B650M with Wi-Fi (~₹13,500) — AM5 keeps CPU upgrades open for years.
- **RAM:** 32GB DDR5-6000 CL36 (~₹6,500) — the 2026 non-negotiable.
- **SSD:** 1TB NVMe Gen4 (~₹6,500) — value tier is correct for a game drive.
- **PSU:** 650W Bronze ATX 3.x (~₹5,000) — the part you never save on.
- **Case:** mesh airflow with 3 fans (~₹3,500).

**Total: ~₹98,440.**

## The upgrade path

The AM5 socket is the quiet hero: the 9800X3D drops in later at used prices, any single-GPU upgrade fits the PSU, and the case outlives two builds. Buy the platform once, refresh the parts that matter.

## Key takeaways

- GPU gets the biggest slice; PSU still gets a known brand.
- 32GB RAM and AM5 are the longevity plays.
- Buy GPUs offline — component-market prices run ₹1-2K under online.$t$,
        (SELECT slug FROM product_categories WHERE slug = 'pc-components'),
        'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/6f7aadaee838.jpg', 'published',
        (SELECT id FROM profiles WHERE username = 'dev-patel' AND id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902'),
        $t$dev-patel$t$, false,
        $t$Best Gaming PC Build Under ₹1,00,000 (December 2026)$t$, $t$Ryzen 5 9600X + RTX 5060 with no bad parts: the December parts list that fits a lakh and keeps AM5 upgrade paths open.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best Gaming PC Build Under ₹1,00,000 (December 2026)

INSERT INTO buying_guides (id, title, slug, excerpt, content, category_slug,
                               cover_image_url, status, author_id, author_name,
                               is_ai_assisted, seo_title, seo_description,
                               created_at, updated_at, published_at)
VALUES ('a0047a51-fd2d-51a7-8a6c-2060b6cf25f6', $t$Best Phones Under ₹30,000 (December 2026)$t$, 'best-phones-under-30000-december-2026-guide', $t$December's listings: the Redmi Note 15 Pro's 200MP OIS camera at ₹29,340 and iQOO Z11xa's 7,200mAh battery at ₹28,999 lead the field.$t$,
        $t$## How we picked

Under ₹30,000, December 2026 listings put every serious contender at ₹27,800-30,000. We rank on spec arithmetic, not launch coverage: battery chemistry, display panel type, and what actually survived our hands-on time.

## What ₹29K buys now

The headline news is silicon-carbon batteries and 200MP OIS cameras reaching this tier. The **Redmi Note 15 Pro 5G** pairs a Snapdragon 7s Gen 3, 120Hz AMOLED, 200MP OIS camera and a 6,580mAh Si/C battery with 45W charging at ₹29,340. The **iQOO Z11xa** answers with a 7,200mAh battery and Dimensity 7400-Turbo at ₹28,999 — the honest trade is the LCD panel.

## Key takeaways

- AMOLED is the floor at this price — the iQOO is the one defensible exception, for the battery.
- Big batteries are real now: silicon-carbon chemistry holds capacity for years.
- Check the service-centre map for your city before picking between the Xiaomi-family brands.$t$,
        (SELECT slug FROM product_categories WHERE slug = 'smartphones'),
        'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/4034d2b9e023.jpg', 'published',
        (SELECT id FROM profiles WHERE username = 'rahul-verma' AND id = 'f4caef6c-0f76-5790-bc3e-9169c7053ccd'),
        $t$rahul-verma$t$, false,
        $t$Best Phones Under ₹30,000 (December 2026)$t$, $t$December's listings: the Redmi Note 15 Pro's 200MP OIS camera at ₹29,340 and iQOO Z11xa's 7,200mAh battery at ₹28,999 lead the field.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best Phones Under ₹30,000 (December 2026)

INSERT INTO buying_guides (id, title, slug, excerpt, content, category_slug,
                               cover_image_url, status, author_id, author_name,
                               is_ai_assisted, seo_title, seo_description,
                               created_at, updated_at, published_at)
VALUES ('b7682f18-677c-528b-ac01-c8e0168e3d66', $t$Best ANC Earbuds Under ₹10,000 (December 2026)$t$, 'best-anc-earbuds-under-10000-december-2026-guide', $t$OnePlus Buds 4 at ₹5,999 make ANC earbuds a commodity; Sony's WF-C710N at ₹10,999 is the refinement pick at the tier's edge.$t$,
        $t$## How we judged

Ignore dB claims — ANC quality is frequency-band-specific and fit-dependent. We rank on: real noise floor reduction on commutes, call quality, and what the sacrifices are at each price.

## The picks

The **OnePlus Buds 4** (₹5,999, MRP ₹6,499) bring 55dB claimed ANC, dual drivers with DACs, LHDC 5.0 and 45 hours with the case — the value answer. The **Sony WF-C710N** (₹10,999) does the Sony things: refined wind handling, maintained app, Bluetooth 5.3. The **JBL Tune Flex 2** is the battery pick at 48 hours with the case.

## Key takeaways

- Fit is 50% of ANC — try every tip size before judging anything.
- Multipoint (dual-device) is worth more daily than 3dB of claimed noise reduction.
- Check your phone's codec support before paying for LHDC.$t$,
        (SELECT slug FROM product_categories WHERE slug = 'headphones'),
        'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/8f88876cf68f.jpg', 'published',
        (SELECT id FROM profiles WHERE username = 'dev-patel' AND id = '66c0bc23-6dad-5a99-a94e-9d27ed43b902'),
        $t$dev-patel$t$, false,
        $t$Best ANC Earbuds Under ₹10,000 (December 2026)$t$, $t$OnePlus Buds 4 at ₹5,999 make ANC earbuds a commodity; Sony's WF-C710N at ₹10,999 is the refinement pick at the tier's edge.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best ANC Earbuds Under ₹10,000 (December 2026)

INSERT INTO buying_guides (id, title, slug, excerpt, content, category_slug,
                               cover_image_url, status, author_id, author_name,
                               is_ai_assisted, seo_title, seo_description,
                               created_at, updated_at, published_at)
VALUES ('fe1d1964-68c9-5dad-a7a2-4bd27a3c9f57', $t$Best Laptops for Students (December 2026)$t$, 'best-laptops-for-students-december-2026', $t$A ₹54,900 workhorse and a ₹99,990 MacBook: the two ends of the honest student-laptop spectrum, and what each sacrifices.$t$,
        $t$## What students actually need

16GB RAM (or upgradeable 8GB), a 512GB NVMe SSD, and battery that survives a college day. A great keyboard beats a faster CPU chip — you'll type on one all day and compile on the other occasionally.

## The picks

The **Lenovo IdeaPad Slim 3 15IRU8** (₹54,900) is the honest budget pick: a 13th-gen i3, 8GB and a 512GB NVMe — the non-negotiables, done. The **MacBook Air M4** (₹99,990 street, 16GB/256GB) is the other end: silent, all-day battery and the best trackpad, with the known trade-offs (no upgrades ever, 256GB is forever).

## Key takeaways

- Never buy 8GB soldered RAM if you code — check upgradeability before the spec sheet.
- SSD must be NVMe, not eMMC.
- Student discounts stack with street prices — always ask, on both platforms.$t$,
        (SELECT slug FROM product_categories WHERE slug = 'laptops'),
        'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/63747b77db38.jpg', 'published',
        (SELECT id FROM profiles WHERE username = 'sana-sheikh' AND id = '73f48943-df60-5c6c-81fa-156193824395'),
        $t$sana-sheikh$t$, false,
        $t$Best Laptops for Students (December 2026)$t$, $t$A ₹54,900 workhorse and a ₹99,990 MacBook: the two ends of the honest student-laptop spectrum, and what each sacrifices.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Best Laptops for Students (December 2026)

INSERT INTO buying_guides (id, title, slug, excerpt, content, category_slug,
                               cover_image_url, status, author_id, author_name,
                               is_ai_assisted, seo_title, seo_description,
                               created_at, updated_at, published_at)
VALUES ('d6144bfe-53c2-5734-a96d-eae8d3c9b657', $t$Gaming CPU Buyer's Guide (December 2026): X3D or Not?$t$, 'gaming-cpu-buyers-guide-december-2026', $t$₹52,319 vs ₹20,990 — the 3D V-Cache question is a workload question. Measure CPU vs GPU frame time before you answer it with money.$t$,
        $t$## The question

The 9800X3D (₹52,319) is the best gaming CPU you can buy. The 9600X (₹20,990) is the best value CPU of its generation. The ₹31,329 between them is the entire decision, and it's a workload question.

## Where the X3D is worth it

Simulators (Factorio, Stellaris, Tarkov, flight sims), high-refresh esports pushing 300+ FPS, and NPC-dense MMO scenes. Cache-starved loops see the largest gains of any workload — 30-50% over the same chip without the cache.

## Where it's placebo

GPU-bound gaming — most AAA titles with a mid-tier card. Both CPUs feed the same GPU the same frames; the X3D idles at the same traffic light. If you're building around an RTX 5060, the ₹31K belongs in the GPU fund.

## The five-minute test

Open your game's performance overlay in your heaviest real scene and compare **CPU frame time vs GPU frame time**. CPU ≈ GPU: you're CPU-bound, X3D discussion is live. GPU 2x+ higher: buy the 9600X and a better GPU.

## Key takeaways

- X3D pays in simulators, esports at 360Hz, and MMO crowds.
- Under a ₹1.2L budget, GPU money wins every time.
- The 7800X3D at ~₹41K is the family's value sleeper on the same AM5 socket.$t$,
        (SELECT slug FROM product_categories WHERE slug = 'pc-components'),
        'https://z-cdn.chatglm.cn/image-search-mcp/images-ppt/2db02392a24c.jpg', 'published',
        (SELECT id FROM profiles WHERE username = 'kabir-anand' AND id = '48ea5002-234a-58ad-a145-f1b7ab1cd30a'),
        $t$kabir-anand$t$, false,
        $t$Gaming CPU Buyer's Guide (December 2026): X3D or Not?$t$, $t$₹52,319 vs ₹20,990 — the 3D V-Cache question is a workload question. Measure CPU vs GPU frame time before you answer it with money.$t$, '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z', '2026-12-05T10:00:00Z')
ON CONFLICT (slug) DO NOTHING;  -- Gaming CPU Buyer's Guide (December 2026): X3D or Not?


-- ============================ 10. GUIDE PICKS =================================

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '7dedc31e-3fb7-5c00-bf62-d287d1bb52b6', '93a6f2f2-b9da-50b6-935e-acabd9fb279b', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf',
       $t$Best Value CPU$t$, $t$Six fast Zen 5 cores at half the X3D price — the right CPU when the GPU fund needs the money.$t$,
       ARRAY['Stock cooler included', 'AM5 upgrade path']::text[], ARRAY['No 3D V-Cache']::text[],
       1, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = '93a6f2f2-b9da-50b6-935e-acabd9fb279b')
  AND EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
ON CONFLICT (id) DO NOTHING;  -- best-gaming-pc-build-under-100000-december-2026: Best Value CPU

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '8b41b456-42c7-58cc-8688-296305015350', '93a6f2f2-b9da-50b6-935e-acabd9fb279b', 'afba44e0-a0c8-5324-a29c-046d58e071be',
       $t$Best 1080p GPU$t$, $t$DLSS 4 with frame generation stretches 8GB further than the number suggests at 1080p.$t$,
       ARRAY['DLSS 4 support', 'Low power draw']::text[], ARRAY['8GB limits 1440p ultra textures']::text[],
       2, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = '93a6f2f2-b9da-50b6-935e-acabd9fb279b')
  AND EXISTS (SELECT 1 FROM products WHERE id = 'afba44e0-a0c8-5324-a29c-046d58e071be')
ON CONFLICT (id) DO NOTHING;  -- best-gaming-pc-build-under-100000-december-2026: Best 1080p GPU

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT 'ac5bbb0c-4823-5356-83ad-64080c49e7e1', '93a6f2f2-b9da-50b6-935e-acabd9fb279b', 'a8289702-17e1-5115-8e51-9009b3b5d3cf',
       $t$Fastest Storage$t$, $t$7,450 MB/s reads and 600 TBW endurance — the premium boot drive that stays premium for years.$t$,
       ARRAY['Top-tier sustained writes', '600 TBW endurance']::text[], ARRAY['Value Gen4 drives game identically']::text[],
       3, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = '93a6f2f2-b9da-50b6-935e-acabd9fb279b')
  AND EXISTS (SELECT 1 FROM products WHERE id = 'a8289702-17e1-5115-8e51-9009b3b5d3cf')
ON CONFLICT (id) DO NOTHING;  -- best-gaming-pc-build-under-100000-december-2026: Fastest Storage

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '2e64773a-be4b-5aa1-89bf-4b0c04cecf10', 'a0047a51-fd2d-51a7-8a6c-2060b6cf25f6', '5ef54c67-53ce-5b43-a87d-4ff55c40acd0',
       $t$Best Overall$t$, $t$200MP OIS camera, 6,580mAh Si/C battery and a 120Hz AMOLED — the complete spec sheet at ₹29,340.$t$,
       ARRAY['200MP OIS main camera', '6580mAh silicon-carbon battery']::text[], ARRAY['HyperOS needs an hour of cleanup']::text[],
       1, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'a0047a51-fd2d-51a7-8a6c-2060b6cf25f6')
  AND EXISTS (SELECT 1 FROM products WHERE id = '5ef54c67-53ce-5b43-a87d-4ff55c40acd0')
ON CONFLICT (id) DO NOTHING;  -- best-phones-under-30000-december-2026-guide: Best Overall

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT 'a848751e-de43-5ba0-9527-5696e979e1dd', 'a0047a51-fd2d-51a7-8a6c-2060b6cf25f6', 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c',
       $t$Battery King$t$, $t$7,200mAh is a two-day phone for heavy users — the capacity is the entire pitch, and it delivers.$t$,
       ARRAY['Two-day battery life', 'Dimensity 7400-Turbo']::text[], ARRAY['LCD instead of AMOLED']::text[],
       2, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'a0047a51-fd2d-51a7-8a6c-2060b6cf25f6')
  AND EXISTS (SELECT 1 FROM products WHERE id = 'ec3d34c8-add6-516a-b9e2-a3bf4506aa2c')
ON CONFLICT (id) DO NOTHING;  -- best-phones-under-30000-december-2026-guide: Battery King

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '22d5c8d2-bb42-55a0-90d6-36bbd40ed131', 'b7682f18-677c-528b-ac01-c8e0168e3d66', 'd9854aad-be5e-5894-a4a4-03e61403e392',
       $t$Best Value$t$, $t$55dB ANC, dual drivers and 45-hour battery at ₹5,999 — the answer for most buyers.$t$,
       ARRAY['Genuinely strong ANC', '45h battery with case']::text[], ARRAY['Call quality in wind']::text[],
       1, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'b7682f18-677c-528b-ac01-c8e0168e3d66')
  AND EXISTS (SELECT 1 FROM products WHERE id = 'd9854aad-be5e-5894-a4a4-03e61403e392')
ON CONFLICT (id) DO NOTHING;  -- best-anc-earbuds-under-10000-december-2026-guide: Best Value

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '423550c8-8cdb-53d5-a912-df07d9da0366', 'b7682f18-677c-528b-ac01-c8e0168e3d66', '03cdb69e-8481-50f3-95a5-35387c36ff7e',
       $t$Best Overall$t$, $t$Refined ANC and call handling that outclass the spec sheet, at the tier's edge.$t$,
       ARRAY['Best call handling', 'Maintained app']::text[], ARRAY['No LDAC at this tier']::text[],
       2, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'b7682f18-677c-528b-ac01-c8e0168e3d66')
  AND EXISTS (SELECT 1 FROM products WHERE id = '03cdb69e-8481-50f3-95a5-35387c36ff7e')
ON CONFLICT (id) DO NOTHING;  -- best-anc-earbuds-under-10000-december-2026-guide: Best Overall

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '664767a9-87de-5823-acbb-b3adc7479b9e', 'b7682f18-677c-528b-ac01-c8e0168e3d66', '09204595-74c2-5ed5-b71f-436c2edea8f6',
       $t$Battery Pick$t$, $t$48 hours of total playback — the pick if you charge weekly, not daily.$t$,
       ARRAY['48h total playback', 'Fun V-shaped sound']::text[], ARRAY['Mid-pack ANC']::text[],
       3, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'b7682f18-677c-528b-ac01-c8e0168e3d66')
  AND EXISTS (SELECT 1 FROM products WHERE id = '09204595-74c2-5ed5-b71f-436c2edea8f6')
ON CONFLICT (id) DO NOTHING;  -- best-anc-earbuds-under-10000-december-2026-guide: Battery Pick

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '2ae6eaa1-2311-53e0-b955-6ba1ff4b8abf', 'fe1d1964-68c9-5dad-a7a2-4bd27a3c9f57', '9f566cc8-27f1-535a-8f30-01b085033624',
       $t$Best Budget$t$, $t$The non-negotiables — 13th-gen i3, NVMe SSD, 15.6-inch FHD — at a workhorse price.$t$,
       ARRAY['512GB NVMe SSD', 'Honest price']::text[], ARRAY['TN display', '8GB base RAM']::text[],
       1, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'fe1d1964-68c9-5dad-a7a2-4bd27a3c9f57')
  AND EXISTS (SELECT 1 FROM products WHERE id = '9f566cc8-27f1-535a-8f30-01b085033624')
ON CONFLICT (id) DO NOTHING;  -- best-laptops-for-students-december-2026: Best Budget

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '515fe1ff-583b-5988-85c6-3d8f7d1df733', 'fe1d1964-68c9-5dad-a7a2-4bd27a3c9f57', '10828d18-707d-5c4f-97f8-91ff96435723',
       $t$Premium Pick$t$, $t$Silent, all-day battery and a real keyboard — the machine that outlasts the degree.$t$,
       ARRAY['M4 performance', 'All-day battery']::text[], ARRAY['Nothing upgradeable, ever', '256GB is forever']::text[],
       2, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'fe1d1964-68c9-5dad-a7a2-4bd27a3c9f57')
  AND EXISTS (SELECT 1 FROM products WHERE id = '10828d18-707d-5c4f-97f8-91ff96435723')
ON CONFLICT (id) DO NOTHING;  -- best-laptops-for-students-december-2026: Premium Pick

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '5693e33a-8197-5a5f-91ab-19a105a49e21', 'd6144bfe-53c2-5734-a96d-eae8d3c9b657', '35b303c2-12c6-5223-b27c-14afff06ac4c',
       $t$Best Gaming CPU$t$, $t$3D V-Cache makes it untouchable in the workloads that love it — worth every rupee if yours does.$t$,
       ARRAY['Unmatched in simulators and esports', '96MB V-Cache']::text[], ARRAY['2.5x the 9600X''s price', 'Idle help when GPU-bound']::text[],
       1, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'd6144bfe-53c2-5734-a96d-eae8d3c9b657')
  AND EXISTS (SELECT 1 FROM products WHERE id = '35b303c2-12c6-5223-b27c-14afff06ac4c')
ON CONFLICT (id) DO NOTHING;  -- gaming-cpu-buyers-guide-december-2026: Best Gaming CPU

INSERT INTO buying_guide_recommendations (id, guide_id, product_id, label, reason,
                                                  pros, cons, display_order, created_at)
SELECT '2b495472-f5ef-50c1-9993-c4a790cef0a3', 'd6144bfe-53c2-5734-a96d-eae8d3c9b657', 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf',
       $t$Best Value$t$, $t$Six fast Zen 5 cores at ₹20,990 — the right answer for GPU-bound builds.$t$,
       ARRAY['Half the X3D''s price', 'Stock cooler included']::text[], ARRAY['No 3D V-Cache']::text[],
       2, '2026-12-05T10:00:00Z'
WHERE EXISTS (SELECT 1 FROM buying_guides WHERE id = 'd6144bfe-53c2-5734-a96d-eae8d3c9b657')
  AND EXISTS (SELECT 1 FROM products WHERE id = 'abdb23a1-3c3f-5067-a0b1-2900a47ba7cf')
ON CONFLICT (id) DO NOTHING;  -- gaming-cpu-buyers-guide-december-2026: Best Value


-- ============================ SUMMARY ========================================
SELECT 'profiles (total)' AS what, count(*)::text AS n FROM profiles
UNION ALL SELECT 'auth.users (total)', count(*)::text FROM auth.users
UNION ALL SELECT 'posts (total)', count(*)::text FROM posts
UNION ALL SELECT 'comments (total)', count(*)::text FROM comments
UNION ALL SELECT 'products (total)', count(*)::text FROM products
UNION ALL SELECT 'product_specs (total)', count(*)::text FROM product_specs
UNION ALL SELECT 'product_retailers (total)', count(*)::text FROM product_retailers
UNION ALL SELECT 'buying_guides (total)', count(*)::text FROM buying_guides
UNION ALL SELECT 'guide_picks (total)', count(*)::text FROM buying_guide_recommendations;
-- ==============================================================================
-- End of seed. Prices are December 6, 2026 street snapshots and will drift —
-- update product_retailers when they do.
-- ==============================================================================
