# SHAGGY DOWNLOAD HUB

A separate PHP 8.2 + MySQL application. This project is independent from the uploaded SHAGGY x MADUWA Movie HUB reference. It has its own schema, routes, admin authentication, settings and hosting configuration.

## Features
- Dark charcoal / red premium interface inspired by the reference design language.
- Movie catalogue, latest/popular sections, search and responsive cards.
- Admin login with PHP password hashing, session regeneration, HttpOnly/SameSite cookies and CSRF tokens.
- Add, edit, delete and search movies.
- Unique SEO-friendly movie slugs and copyable public links.
- One-time domain setting used for generated links.
- Manual authorized download server management; only active servers appear publicly.
- Provider page URL stored as a reference. No scraping, CAPTCHA/Cloudflare bypass, hidden-link extraction or automated provider access.
- MySQL 8 / MariaDB schema, sitemap, robots and `/health`.

## Requirements
PHP 8.2+, Apache with mod_rewrite, PDO MySQL, MySQL 8 or MariaDB 10.4+.

## Local setup
1. Create a new empty database, e.g. `shaggy_download_hub`.
2. Import `schema.sql`.
3. Configure `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`, `APP_URL`, and `INSTALL_KEY` in your local environment.
4. Point the web root to `public/`. Enable Apache rewrite rules. For PHP's built-in server, run `php -S 127.0.0.1:8080 -t public public/router.php` (see router below).
5. Open `/install?key=YOUR_INSTALL_KEY`, create an admin using a unique username and a password of at least 12 characters.
6. Remove `INSTALL_KEY` from the environment immediately after setup. The installer also refuses to run once an admin exists.
7. Visit `/admin/login`.

## EthioDeploy / Docker deployment
1. Create a NEW private GitHub repository for this folder. Do not upload this into the original repository.
2. Create a NEW EthioDeploy service from the new repository. Select Dockerfile as builder.
3. Add a NEW MySQL addon/database for this service. Do not reuse the old Movie HUB database. Import `schema.sql` into this new database.
4. Set `APP_URL` to the new domain and `INSTALL_KEY` to a long random one-time secret. Use the platform-provided `DATABASE_URL`.
5. Deploy. The Docker image serves `public/` as its document root, enables Apache rewrite/`.htaccess` support, and listens on `0.0.0.0:$PORT`.
6. Confirm `https://YOUR-DOMAIN/health` returns JSON with `ok:true` and database `connected`.
7. Open `/install?key=YOUR_INSTALL_KEY` once. Create your admin. Remove `INSTALL_KEY` from environment settings and redeploy.
8. Open `/admin/login`, set the domain under Domain settings, add a movie, then use Servers to add only authorized direct server URLs.

## Routes
- `/` homepage and search
- `/download/{slug}` public movie download page
- `/admin/login` admin sign-in
- `/admin` admin dashboard
- `/admin/servers?id={movie_id}` server management
- `/health` health check (includes database connectivity)
- `/sitemap.xml`, `/robots.txt`

## Security and provider integration
The provider URL field stores a provider page supplied by the administrator. The app does not automatically fetch or extract download destinations. If a provider publishes an official API or documented integration, it can be added separately after reviewing its terms. Otherwise, add authorized server URLs manually. The application validates URL syntax and opens server destinations in a new tab with `noopener noreferrer`.

## Notes
- Keep database credentials and INSTALL_KEY out of GitHub.
- Use HTTPS in production.
- Back up the new database separately.
- Do not publish or distribute content unless you own it or have permission.
