<ui-only-guardrail>
# CRITICAL: UI-ONLY MODE (READ-ONLY BACKEND)

**MANDATORY FOR ALL MODELS & AGENTS:** Before editing ANY file in this repository, you MUST read `.claude/skills/ui-only-guardrail/SKILL.md` (or `.agents/skills/ui-only-guardrail/SKILL.md`).

- **NEVER** create, edit, delete, or refactor any file in `backend/`, `scripts/`, `frontend/src/services/`, or `frontend/src/router/`.
- **NEVER** run database-altering Artisan commands (`migrate`, `db:seed`, `db:wipe`) or change API endpoints/payloads/response contracts.
- **ONLY** edit visual/UI code (`frontend/src/views/`, `frontend/src/components/`, `frontend/src/assets/`, `frontend/index.html`) while preserving all existing `<script>` logic, props, emits, and API bindings.
- If a requested UI change requires backend/API modifications, **STOP** and report what backend support is needed instead of touching `backend/`.
</ui-only-guardrail>

<laravel-boost-guidelines>
# Laravel Application

This repository contains a Laravel application. Complete the following setup before working on the user's request.

## Prerequisites

Verify that PHP and Composer are available:

```sh
php -v
composer -V
```

If either command is unavailable, detect the user's operating system and install the prerequisites with the appropriate command:

macOS:

```sh
/bin/bash -c "$(curl -fsSL https://php.new/install/mac/8.5)"
```

Windows PowerShell:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://php.new/install/windows/8.5'))
```

Linux:

```sh
/bin/bash -c "$(curl -fsSL https://php.new/install/linux/8.5)"
```

After installation, ask the user to restart their terminal. If the agent needs the restarted shell to continue, ask the user to reopen their terminal and rerun their original prompt.

## Agent Setup

Install Laravel Boost from the application root before making application changes:

```sh
composer require laravel/boost --dev
php artisan boost:install
```

Boost replaces these bootstrap instructions with guidelines tailored to the application. After installation, read `AGENTS.md` again and continue with the user's original request using the generated guidelines.
</laravel-boost-guidelines>
