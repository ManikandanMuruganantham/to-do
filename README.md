# Daymark

A small, responsive daily planner. It runs as a static website with no build step or third-party dependencies.

## Run it

- Open `index.html` in a modern browser, or
- From this folder, run `python -m http.server 8000` and open <http://localhost:8000>.
- Browser notifications require a secure origin such as `localhost` or HTTPS; they may not work when opening the file directly.

## Daily use

- The schedule opens on today. Choose any other day in **View day**, or use **Yesterday** for a quick look at the previous day.
- The selected schedule day is remembered after refresh. The **Upcoming tasks** list groups unfinished tasks under **Today**, **Tomorrow**, or their date.
- Unfinished tasks on another date have a move icon that moves them to today, keeping their title and time. Completed tasks cannot be moved.
- On HTTPS or localhost, select **Enable alerts** and allow browser notifications. Chrome and Edge can show these in Windows notifications, but the app must stay open; these are not reliable background or exact-time alarms.
- Tasks are saved immediately in the current browser. By default, local storage is separate for each browser, profile, device, and origin; the `file:///` copy is separate from the hosted `github.io` site.
- Use **Export backup** regularly. Keep the downloaded JSON somewhere safe; optionally place it in `data/` in this project. Use **Restore backup** to import one. When signed in, restoring replaces tasks across synced devices too.
- Do not commit personal task backups. The `data/*.json` ignore rule keeps them out of Git.

## Enable sync between devices

Daymark is still hosted as a static GitHub Pages site. To share tasks between your phone and computer, connect it to a Supabase project:

1. Create a Supabase project, then open its **SQL Editor** and run [`supabase-setup.sql`](./supabase-setup.sql). The table uses row-level security so each signed-in user can access only their own task record.
2. In the Supabase project settings, copy the **Project URL** and the public **publishable/anon key**. Put them in [`supabase-config.js`](./supabase-config.js), replacing the two `YOUR_...` values.
3. Commit and push `supabase-config.js` to the GitHub repository so GitHub Pages serves it. The publishable/anon key is intended for browser use and is safe to publish when the SQL row-level security policies are enabled. **Never put a `service_role` key in this file.**
4. Open the same HTTPS GitHub Pages link on both devices. Select the sync icon, create an account on one device, confirm the email if prompted, then sign in with the same email and password on the other device.

On first sign-in, Daymark merges local tasks from that device with the account's tasks; tasks with matching IDs resolve to the most recently updated version. Add, complete, move, and delete changes save locally immediately and sync when online. Open pages check for remote changes about every 15 seconds and when brought back online or into view. If sync fails, the page reports the error and keeps the local copy. Deleted task records are retained as sync tombstones so an offline device does not restore them accidentally.

If a task disappears after refresh on the same device, verify you are reopening the exact same HTTPS URL in the same non-private browser profile and that browser site data is not being cleared. The local `file:///` page and the GitHub Pages URL do not share storage.

## Publish with GitHub Pages

The included GitHub Actions workflow publishes the static site whenever changes are pushed to the `main` branch.

1. Create a GitHub repository and add this project to it.
2. In the repository, open **Settings → Pages** and select **GitHub Actions** as the build and deployment source.
3. Push the project to the `main` branch. Check the **Actions** tab for the Pages deployment. The live URL will be shown in the workflow's deployment details.

GitHub Pages serves the app, but task records remain local to each visitor's browser. A private repository does not automatically make its Pages site private; verify the site's access settings and your plan before publishing sensitive content.
