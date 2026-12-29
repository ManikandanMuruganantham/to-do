# Daymark

A small, responsive daily planner. It runs as a static website with no build step or third-party dependencies.

## Run it

- Open `index.html` in a modern browser, or
- From this folder, run `python -m http.server 8000` and open <http://localhost:8000>.
- Browser notifications require a secure origin such as `localhost` or HTTPS; they may not work when opening the file directly.

## Daily use

- The schedule opens on today. Choose any other day in **View day**, or use **Yesterday** for a quick look at the previous day.
- The selected schedule day is remembered after refresh. **Up next** shows the next pending task across today and future dates.
- Unfinished tasks have a move icon. It moves that task from the selected day to the next calendar day, keeping its title and time. Completed tasks cannot be moved.
- Tasks are saved in the current browser's local storage. They are not uploaded or synced to another browser or device.
- Use **Export backup** regularly. Keep the downloaded JSON somewhere safe; optionally place it in `data/` in this project. Use **Restore backup** to import one. Restoring replaces the tasks currently saved in that browser.
- Do not commit personal task backups. The `data/*.json` ignore rule keeps them out of Git.

## Publish with GitHub Pages

The included GitHub Actions workflow publishes the static site whenever changes are pushed to the `main` branch.

1. Create a GitHub repository and add this project to it.
2. In the repository, open **Settings → Pages** and select **GitHub Actions** as the build and deployment source.
3. Push the project to the `main` branch. Check the **Actions** tab for the Pages deployment. The live URL will be shown in the workflow's deployment details.

GitHub Pages serves the app, but task records remain local to each visitor's browser. A private repository does not automatically make its Pages site private; verify the site's access settings and your plan before publishing sensitive content.
