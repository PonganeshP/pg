# PG | Engineering Notes

A static personal technical blog using Hugo and the MIT-licensed PaperMod theme. No VM, database, paid domain, external analytics or account system is required.

## Included

- Responsive PaperMod theme with system-aware light/dark mode and a manual switch.
- Markdown posts, syntax highlighting, copy buttons, reading time and tables of contents.
- Five example posts across .NET, Azure, System Design, AI Engineering and Engineering Leadership.
- Category/tag pages, client-side search, RSS, About page and custom styling.
- GitHub Actions deployment and build verification.

The included articles are original illustrative examples; review or replace them before publishing. The site is public by design, not a private notes service.

## 1. Install tools

Install Git and **Hugo Extended 0.173.2** from the official release:

https://github.com/gohugoio/hugo/releases/tag/v0.173.2

On Windows, extract the Windows x64 extended archive and place the folder containing hugo.exe on PATH. On another OS, choose its corresponding extended package. Confirm with:

```powershell
git --version
hugo version
```

The project bundles PaperMod at commit 2ede2cdb9cdbfffdf2419a40d238bc80dd87c227, verified with Hugo 0.173.2. Upgrade Hugo and PaperMod together after testing.

## 2. Prepare the theme and preview

Extract this ZIP into a folder and open a terminal in the folder containing hugo.yaml.

Windows PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/setup-theme.ps1
hugo server -D
```

macOS or Linux:

```bash
bash scripts/setup-theme.sh
hugo server -D
```

Visit http://localhost:1313/. The ZIP includes both your blog source and the official PaperMod source, pinned at the commit above, with its MIT license. The setup script is a no-op when the theme is already present; if missing, it retrieves the exact pinned commit.

## 3. Customize

Edit hugo.yaml:

- Change title, description and author.
- Replace baseURL with your own site address (keep the trailing slash). The deployment workflow also supplies the correct Pages URL automatically.
- Edit homeInfoParams for your homepage introduction.

Edit content/about.md for your actual biography. Style overrides live in assets/css/extended/brand.css.

## 4. Deploy for free

1. Sign into GitHub and create an empty **public** repository called YOUR-USERNAME.github.io (replace YOUR-USERNAME with your GitHub username). For a project site, use another repository name; the workflow handles the corresponding base path.
2. Set baseURL in hugo.yaml to https://YOUR-USERNAME.github.io/ (or https://YOUR-USERNAME.github.io/REPO/ for a project site).
3. If you ran theme setup, commit the populated themes/PaperMod directory with the rest of your source. This preserves the theme even if the upstream project disappears.
4. Run the following from the project directory:

```bash
git init
git add .
git commit -m "Initialize engineering blog"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/YOUR-USERNAME.github.io.git
```

5. In the GitHub repository, open Settings > Pages > Build and deployment, then choose **GitHub Actions** as the source.
6. Push the project:

```bash
git push -u origin main
```

7. Open Actions and wait for the Build and deploy blog workflow to succeed. If the first job ran before Pages was configured, rerun it after selecting GitHub Actions.
8. Open the site URL from the deploy job or Settings > Pages.

The workflow builds the site and uploads the generated static files; it never commits the public directory. Each push to main triggers a deployment. No GitHub secret is required beyond normal repository access.

## 5. Publish an article

```bash
hugo new content posts/my-first-article.md
```

Open the generated file, add Markdown content and set draft: false when ready. Example front matter:

```yaml
---
title: "My first article"
date: 2026-12-29
draft: false
description: "A short article summary."
categories: ["dotnet"]
tags: ["C#", "Design"]
---
```

Add images under static/images/ (use paths relative to the site base via page bundles for project sites, or use a Markdown image named next to the article in a page bundle). Use the five existing category names consistently: dotnet (displayed as .NET), Azure, System Design, AI Engineering and Engineering Leadership. Articles should have a valid publication date no later than the build date.

Preview drafts with hugo server -D. Commit and push when ready. Never add confidential work material, credentials or private notes to this public repository, including drafts: draft status only hides the rendered page, not the source.

## 6. Build and test

```bash
hugo --gc --minify
python3 scripts/check-build.py public
```

On Windows, use py -3 instead of python3 if needed. Test the light/dark toggle, search for "Redis", open each category, verify the RSS link and resize the browser to a mobile viewport. For a project site, check links using the deployed repository URL.

## 7. Long-term backup and recovery

The source of truth is the Git repository: your Markdown files, assets, configuration, workflow and vendored theme.

- Keep a local clone and periodically make an independent backup. GitHub is not a guarantee of indefinite retention.
- After theme setup and commit, create a portable Git bundle with all refs:

```bash
git bundle create engineering-notes.bundle --all
git bundle verify engineering-notes.bundle
```

- Copy the bundle outside the repository to personal cloud storage or an external disk. A Git bundle does not contain uncommitted files.
- Recover with git clone engineering-notes.bundle recovered-blog, then install the pinned Hugo version and run hugo. If the theme was not committed, run theme setup first.
- Periodically confirm that a backup can be restored. GitHub Pages can be replaced by any static hosting provider; Hugo's public output is portable.

Hosting costs ₹0 within GitHub's free public repository and Pages limits, assuming the free offering continues. A custom domain is optional and generally costs extra.

## References

- Hugo deployment: https://gohugo.io/host-and-deploy/deploy-to-github-pages/
- PaperMod repository: https://github.com/adityatelange/hugo-PaperMod
- PaperMod documentation: https://github.com/adityatelange/hugo-PaperMod/wiki/Features
- Pinned PaperMod source: https://github.com/adityatelange/hugo-PaperMod/tree/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227
