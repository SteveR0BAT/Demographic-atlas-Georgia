# Georgia Demographic Atlas

This repository is the public deployment target for the Georgian/English Georgia Demographic Atlas (1991–present).

## Automatic deployment

1. Upload the project archive as a ZIP file into `uploads/` (for example, `uploads/georgia-demographic-atlas-georgian.zip`).
2. The GitHub Actions workflow automatically extracts it, installs the locked npm dependencies, builds the Vite site, and deploys the result to GitHub Pages.
3. The public site URL will be:

   https://stever0bat.github.io/Demographic-atlas-Georgia/

## One-time GitHub Pages setup

In **Settings → Pages → Build and deployment**, set **Source** to **GitHub Actions**. This is a repository setting and must be selected once before the first deployment.

The archive itself is not kept as the site output. It remains in `uploads/` as the source package; the workflow extracts it in the runner and publishes only the built `dist/` directory.

## Source archive contents

The uploaded ZIP should contain the project root with `package.json`, `package-lock.json`, `index.html`, and `src/` (either directly at archive root or one directory below it).
