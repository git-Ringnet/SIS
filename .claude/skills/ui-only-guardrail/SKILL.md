---
name: ui-only-guardrail
description: MANDATORY guardrail for ALL AI agents and models working on the test-UI branch. Strictly prohibits modifying backend/, database, API contracts, or business logic. Read and obey before editing ANY file in this repository.
---

# UI-Only Guardrail (Read-Only Backend Policy)

> [!CAUTION]
> **CRITICAL RULE FOR ALL MODELS & AGENTS (Claude, Gemini, GPT, Codex, Cursor, etc.):**
> This repository is in **UI-ONLY EDITING MODE** (`test-UI` branch). You MUST NOT modify, delete, refactor, or run destructive commands against any backend code, database, or API contract.

## 1. Strictly Forbidden (DO NOT TOUCH)

You are **STRICTLY PROHIBITED** from creating, editing, or deleting any files in:

- `backend/` (including `app/`, `routes/`, `database/`, `config/`, `resources/`, `tests/`, `composer.json`, `.env`, etc.)
- `scripts/` and root configuration/deployment files
- `frontend/src/services/` (API client modules, endpoints, request payloads, response mapping)
- `frontend/src/router/` (route paths, auth guards, meta permissions — unless purely adding a UI-only visual route approved by the user)

You are also **STRICTLY PROHIBITED** from:
- Running `php artisan migrate`, `db:seed`, `db:wipe`, or any command that alters database schema/data.
- Changing API URLs, HTTP methods, payload field names, query parameters, or expected JSON response structures in `frontend/`.
- Removing or altering existing event handlers, form validations, permission checks, or data bindings in `<script>` blocks when restyling `<template>` / `<style>`.
- Installing or removing packages in `frontend/package.json` or `backend/composer.json` without explicit user approval.

## 2. Allowed Scope (UI & Visual Layer Only)

You may **ONLY** edit visual/presentation aspects in:

- `frontend/src/views/` — HTML/Vue `<template>` layout, Tailwind CSS classes, `<style>` blocks, spacing, colors, typography, responsive design, and purely visual UI states (e.g., dropdown open/close, active tab, modal visibility).
- `frontend/src/components/` — Reusable UI components, icons (`lucide-vue-next`), styling, and visual polish.
- `frontend/src/assets/` — Stylesheets, images, icons, fonts.
- `frontend/index.html` — Page title, favicon, or font imports if requested.

## 3. Mandatory Pre-Edit & Post-Edit Checklist

Before making any edit:
1. Confirm you are only touching files under `frontend/src/` (excluding `services/` and auth/business logic).
2. Read the existing component's `<script>` section to understand all `props`, `emits`, `v-model`, API calls, and computed properties so you do NOT break them when restructuring `<template>`.

After making edits:
1. Run `git status` and `git diff --name-only` to verify **zero files** outside `frontend/src/` were modified.
2. If any file in `backend/` appears in `git status`, immediately revert it (`git checkout -- backend/`) before finishing.
3. Verify the frontend builds cleanly (`cd frontend && npm run build`) if requested or after significant template/CSS changes.

## 4. When a UI Request Needs Backend Changes

If the user asks for a UI feature that requires a new API endpoint, new database column, new permission, or changed backend logic:
1. **STOP** — Do NOT edit `backend/` and do NOT fake/hardcode mock data to pretend it works.
2. Clearly inform the user:
   - What UI part can be styled/prepared now.
   - What backend/API support is missing and must be implemented by the backend developer.
