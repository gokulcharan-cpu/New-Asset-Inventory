# New Asset Inventory

Phone-friendly page to scan laptop QR/barcodes, pick a location (Mumbai, Bengaluru, Chennai, Gurugram) and save serial + model to one shared list. Anyone with the link can view the list, preview it and download Excel.

Files: `index.html` (the whole site), `setup.sql` (database table).

## 1. Create the database (Supabase, free)
1. Go to supabase.com, sign in, click **New project**. Pick a name and region (Mumbai/Singapore), set a database password, create.
2. Open **SQL Editor > New query**, paste the contents of `setup.sql`, click **Run**.
3. Open **Project Settings > API**. Copy the **Project URL** and the **anon public** key.
   (Never use the `service_role` key in the website.)

## 2. Put the keys in the page
1. Open this folder in VS Code.
2. In `index.html`, find `SUPABASE_URL` and `SUPABASE_KEY` and paste your two values between the quotes.
3. Test locally: install the "Live Server" extension, right-click `index.html`, **Open with Live Server**. Add a test asset and check it appears.

## 3. Publish on GitHub Pages (free, gives an https link)
1. Create a GitHub repository (private is fine if your plan supports Pages on private repos, otherwise public).
2. In the VS Code terminal, inside this folder:
   ```
   git init
   git add .
   git commit -m "New Asset Inventory"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<repo-name>.git
   git push -u origin main
   ```
3. On GitHub: **Settings > Pages > Build and deployment > Source: Deploy from a branch > Branch: main, folder / (root) > Save**.
4. After a minute the site is live at `https://<your-username>.github.io/<repo-name>/`. Open it on your phone, allow the camera, and share that link with the offices.

## Notes
- The link is open: anyone who has it can view the list and add assets. Share it only inside Uniqus. For staff-only access, host it on Azure Static Web Apps with Microsoft sign-in instead.
- The anon key is meant to be in the page; the table's row-level security rules in `setup.sql` are what limit access. Do not loosen them.
- Edits and deletes are done in Supabase (**Table Editor > assets**), which also lets you export CSV.
- Free Supabase projects pause after a week of no use; opening the dashboard wakes them.
- The camera scan uses the phone's camera app (one photo per label). The page works on HTTPS only, which GitHub Pages provides.
