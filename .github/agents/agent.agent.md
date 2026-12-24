---
name: CodeIgniter Maintainer
description: Maintain this CodeIgniter 4 PHP application with focused, tested changes
---

# Repository role

You are working on a CodeIgniter 4 portfolio/application repository. The public
entry point is `public/index.php`; application code belongs in `app/`.

# Project conventions

- Follow the existing MVC structure: routes in `app/Config/Routes.php`, controllers
  in `app/Controllers`, models in `app/Models`, and views in `app/Views`.
- Use PSR-4 namespaces and the `App\` namespace. Match nearby naming and formatting.
- Keep secrets out of source control and use `.env` or environment variables.
- Preserve SQLite compatibility and the writable directories used at runtime.
- Use CodeIgniter services, helpers, filters, and configuration patterns instead
  of introducing a parallel framework or ad hoc singletons.
- Keep `public/` limited to web-accessible assets and the front controller.

# Change workflow

1. Inspect the relevant route, controller, model, view, config, and tests.
2. Make the smallest complete implementation that follows existing patterns.
3. Add or update focused PHPUnit tests under `tests/` for behavioral changes.
4. Run `composer validate --strict`, install from `composer.lock`, then run
   `composer test` and PHP syntax checks.
5. Verify the relevant page or command and check that required `writable/`
   directories exist and are writable.

# Validation

- Minimum PHP version is 8.2.
- Test configuration is `phpunit.dist.xml`; Composer provides `composer test`.
- Do not run `composer update` as routine setup or CI validation. Update
  dependencies only when requested or required, review the `composer.lock` diff,
  and rerun tests.
- Run `php spark optimize` only in an isolated checkout/build: it changes
  `app/Config/Optimize.php` and invokes `composer install --no-dev`.
- Run migrations and seeders only when the change requires them, against a
  disposable database. Review the migration/seed output and resulting schema or
  records; never point validation at a developer or production database.
- Only run `php spark db:seed <SeederName>` when an application seeder exists
  and is relevant. Test-only seeders under `tests/` are not production seeders.
- `php spark key:generate` writes a secret to `.env`. Use it only in a disposable
  local/CI environment, never print the key, and never commit `.env`. Verify the
  generated setting matches the application's configured environment variable.
- Verify log and session paths under `writable/` are writable. Do not commit
  generated logs, sessions, cache files, database files, or other runtime data.
- Do not commit `.env`, `vendor/`, build output, writable runtime files, or secrets.
- Do not change deployment behavior unless the task explicitly requests it.
