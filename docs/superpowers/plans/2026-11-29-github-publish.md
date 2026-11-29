# GitHub Publish Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Publish the ELITE FITNESS CLUB delivery files to the existing public GitHub repo `GigiM2004/elite-fitness-club`, excluding WordPress core and all local credentials.

**Architecture:** Keep the live XAMPP project untouched. Expand `.gitignore` so only theme, core plugin, uploads, database dump, WXR export, docs, tests and README are tracked. Initialise Git locally, commit on `main`, attach the existing remote, then hand authentication/push to the user via GitHub CLI.

**Tech Stack:** Git for Windows 2.56.1, GitHub CLI (`gh`), HTTPS remote, Windows Credential Manager.

**Spec:** brainstorming decision 2026-11-29 — "A seçeneği, ama bilgilerimi koruyarak. DB şifresi falan onları dışla".

## Global Constraints

- Repo: `https://github.com/GigiM2004/elite-fitness-club.git`, branch `main` (already exists, currently README-only).
- Never commit `wp-config.php`, `.htaccess`, WordPress core (`wp-admin/`, `wp-includes/`, root `wp-*.php`, `license.txt`, `readme.html`), logs, or local temp files.
- Local XAMPP files and database must remain unchanged.
- Git identity must not expose a personal e-mail: use `GigiM2004 <GigiM2004@users.noreply.github.com>`.
- No credentials or tokens are stored in the repository or pasted into chat.

## Review Focus

- `wp-config.php` (DB name/user/password/salts) must stay local — verified with `git ls-files`.
- `.htaccess` and `*.log` must stay local — verified with `git ls-files`.
- WordPress core must not be tracked — verified by counting tracked files under `wp-admin/`, `wp-includes/` and root `*.php`.
- SQL dump and WXR export must be present so a clone can restore content.
- Authentication must be performed by the user in a browser — no PAT in chat or files.

---

### Task 1: Ignore WordPress core and secrets

**Files:**
- Modify: `.gitignore`

- [ ] **Step 1: Append ignore rules for WordPress core and local-only artifacts**

Add `/wp-admin/`, `/wp-includes/`, `/wp-content/upgrade/`, `/wp-content/languages/`, `/*.php`, `/license.txt`, `/readme.html`, `/tests/*.tmp`.

- [ ] **Step 2: Verify**

Run `git status --short` in `C:\xampp\htdocs\proje`. Expected: no `wp-admin/`, `wp-includes/`, root `wp-*.php`, `wp-config.php` or `.htaccess` entries.

### Task 2: Initialize and commit

**Files:**
- Create: `.git/` (local only, never pushed as a file)

- [ ] **Step 1: Init, set identity, attach remote**

Run: `git init -b main`, `git config user.name "GigiM2004"`, `git config user.email "GigiM2004@users.noreply.github.com"`, `git remote add origin https://github.com/GigiM2004/elite-fitness-club.git`.

- [ ] **Step 2: Stage and audit**

Run `git add -A`, then `git ls-files`. Expected: zero matches for `wp-config.php`, `.htaccess`, `^wp-admin/`, `^wp-includes/`, `^wp-[a-z-]+\.php$`; non-zero for `database/proje-elite-fitness.sql`, `exports/elite-fitness-wordpress.xml`, `wp-content/themes/elite-fitness/style.css`, `wp-content/plugins/elite-fitness-core/elite-fitness-core.php`, `README.md`.

- [ ] **Step 3: Commit**

Run `git commit -m "feat: publish Elite Fitness Club WordPress delivery"`.

### Task 3: Authenticate and push

**Files:** none (user动作)

- [ ] **Step 1: Install GitHub CLI**

Run `winget install --id GitHub.GitHubCLI -e --accept-source-agreements --accept-package-agreements --disable-interactivity`.

- [ ] **Step 2: User signs in**

User runs `gh auth login` and chooses GitHub.com → HTTPS → browser. This is the only step requiring their account.

- [ ] **Step 3: Wire Git to gh, then push**

Run `gh auth setup-git`, then `git push -u origin main`.

- [ ] **Step 4: Verify**

Fetch `https://github.com/GigiM2004/elite-fitness-club` and confirm the folder list contains `database`, `docs`, `exports`, `tests`, `wp-content`, `README.md`.
