# Peter Smart Stitches — website project

**Tagline:** Styling with a Difference.  
**Brand:** Peter Smart Stitches  
**Address:** 71 Lola Holloway Street, Omole Phase 1, Ikeja, Lagos, Nigeria  
**Phone:** 08060903670  
**WhatsApp:** +2348161663651  
**Email:** smartstitches2@gmail.com

A standalone Next.js website project prepared for deployment to a compatible Hostinger Node.js / Web Apps hosting plan.

## Included

- Editorial fashion homepage with collections, bespoke tailoring, process and atelier contact sections.
- Customer measurement enquiry form with optional private PDF/image attachment upload.
- Fitting appointment request form.
- Supabase-backed persistence for enquiries and appointment requests.
- Supabase Auth admin sign-in and protected admin dashboard.
- Private measurement attachment bucket; service-role credentials are used server-side only.
- Responsive layouts for mobile, tablet and desktop.

## Before launch

This is a prepared source project, not a live website. Backend forms and the admin dashboard will work only after the Supabase project is configured and the SQL setup below is completed.

1. Create a Supabase project.
2. In the Supabase SQL Editor, run `supabase/setup.sql`.
3. Copy `.env.example` to `.env.local` and fill in the Supabase project URL, anon key and service-role key. **Never expose the service-role key in a `NEXT_PUBLIC_` variable or commit it to source control.**
4. In Supabase Authentication, create an administrator user with a strong password. Copy the user's UUID and insert it into `public.admin_users` using the SQL comment at the end of `supabase/setup.sql`.
5. Install dependencies with `npm install` or `bun install`.
6. Run locally with `npm run dev`; check the website and forms before launch.
7. Deploy the project to a Hostinger plan that explicitly supports Next.js / Node.js applications. Add the same environment variables in the hosting control panel.

## Admin access

Visit `/admin/login`. Only a signed-in Supabase Auth user whose UUID is present in `public.admin_users` can access the dashboard. Middleware checks authentication; the dashboard separately checks administrator membership server-side.

## Privacy and operational notes

- Customer measurements and uploaded reference documents are sensitive personal information. The storage bucket is private and the database has row-level security enabled without public policies.
- Public submissions are accepted through server routes with basic field and file validation. Before a public launch, add rate limiting and a bot challenge (for example, Cloudflare Turnstile), a privacy notice and a retention/deletion policy.
- The first admin dashboard version shows enquiry counts and recent measurement submissions. Full order management, detailed appointment calendar, secure file preview/download, customer accounts, payment collection, WhatsApp notifications and role management are not yet implemented.
- The current fashion editorial artwork is an AI-generated image featuring Black Nigerian adult models, used across the hero and collection imagery. Replace or expand it with approved brand photography when available. The provided Peter Smart Stitches logo image is included unchanged at `public/peter-smart-stitches-logo.png`.
- The website is not yet connected to a domain, hosting account, email delivery provider or production database.
