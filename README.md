# elieattias1.github.io

Personal site of Elie Attias, served by GitHub Pages from `index.html` (no build step; `.nojekyll` turns Jekyll off).

- `index.html` holds the whole page: content, styles and scripts.
- `supabase/schema.sql` creates the two Supabase tables the page uses:
  - `projects` feeds the "Things I've built" list. Add, edit, reorder (`sort_order`) or hide (`published = false`) a project in the Supabase table editor and the site picks it up on the next visit. If Supabase can't be reached, the page shows the list written into `index.html`.
  - `contact_messages` stores messages sent from the contact form. Visitors can insert but never read them; read them in the Supabase dashboard.
- Set `SUPABASE_URL` and `SUPABASE_KEY` (the project's publishable key) near the top of the script in `index.html`.
- `files/` keeps the PDFs the old site linked to, so existing links still work.
