# Upload the atlas ZIP here

Place exactly one project archive in this folder, for example:

`georgia-demographic-atlas-georgian.zip`

A ZIP upload triggers the GitHub Actions workflow. The workflow extracts the archive, runs `npm ci`, builds the Vite project with a relative base path, and deploys the resulting `dist/` directory to GitHub Pages.

Do not upload extracted `node_modules/` or `dist/` folders.