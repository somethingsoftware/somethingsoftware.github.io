# somethingsoftware.github.io

GitHub Pages website for Something Software (`something.software`).

## Structure

- `public/` — Static site root deployed directly to GitHub Pages
  - `index.html` — Main landing page
  - `css/` — Local font definitions (`fonts.css`) and "Bold and Dark" overrides (`theme.css`)
  - `fonts/` — Self-hosted Inter `.woff2` font files
  - `images/` — Site images
  - `vendor/bootstrap/` — Vanilla Bootstrap 5.3.9 CSS and JS bundle
- `open.sh` — macOS-only helper that serves `public/` via `python3 -m http.server` and opens it in the default browser
- `.github/workflows/deploy-pages.yml` — GitHub Actions workflow that uploads and deploys `public/` directly to GitHub Pages

## Local Preview (macOS)

```bash
./open.sh
```

Serves `public/` at `http://127.0.0.1:8000` (override with `PORT=<port> ./open.sh`) and opens it in your default browser. Press `Ctrl+C` to stop the server.

## Deployment

Pushes to `main` (or manual runs via `workflow_dispatch`) trigger `.github/workflows/deploy-pages.yml`, which uploads `public/` directly to GitHub Pages with no build step.

In **Repository Settings → Pages → Build and deployment**, set **Source** to **GitHub Actions** and keep the custom domain (`something.software`) configured.
