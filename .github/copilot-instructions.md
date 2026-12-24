# Copilot repository instructions

This is a PHP 8.2+ CodeIgniter 4 application.

- Public web files live in `public/`; application code lives in `app/`.
- Use existing CodeIgniter 4 routes, services, models, controllers, views, and
  configuration conventions.
- Use `App\` PSR-4 namespaces and match nearby code style.
- Add or update PHPUnit coverage under `tests/` for behavior changes.
- Validate dependencies with `composer validate --strict`; install from the
  committed lockfile and run `composer test` plus PHP syntax checks.
- Run `composer update` only when explicitly requested or needed for a dependency
  change, then review the lockfile diff and run tests.
- Run `php spark optimize` only in an isolated build because it changes
  `app/Config/Optimize.php` and removes development dependencies.
- Run migrations and seeders only against a disposable database when relevant;
  review their results and never use a developer or production database.
- `php spark key:generate` writes a secret into `.env`: do not print or commit it,
  and verify it matches the application's configured key variable.
- Check that required `writable/` log, session, cache, and upload paths are
  writable; never commit generated runtime files.
- Never commit secrets or environment-specific `.env` files.
