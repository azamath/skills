---
name: code-architecture
description: Use when deciding where new code should go, setting up a project's folder structure, handling errors or data from outside the system, or critiquing or refactoring existing structure. Contains opinionated guidance on where logic lives, how modules are bounded, how dependencies flow, and how state and data move through the system.
---

# Code Architecture

A library of opinionated, self-contained topics on code architecture — where logic lives, how modules are bounded, how dependencies flow, and how state and data move through the system. Each topic is a file under `references/`. This file maps situations to the right topic.

Match the situation to a topic below, read its file, and apply it — load only the ones the current task needs.

## Topics

- **`references/folder-organization/principles.md`** — where files and folders go: top-level project layout, how to group code (by feature vs. by layer), shared code, naming, and where new code should live. Read when setting up a new project's structure, adding a feature and unsure where it belongs, or critiquing/refactoring an existing layout. Start here for any folder question, then read the matching stack file below.
  - **`references/folder-organization/nextjs.md`** — concrete Next.js App Router layout: how the framework-owned `app/` directory and reserved route filenames coexist with your domain-organized `features/`. Read when working in a Next.js project.
  - **`references/folder-organization/monorepos.md`** — the top level of a monorepo: how to split it across independently deployed parts. Read when setting up or restructuring a repo that holds several deployable units.
- **`references/boundaries.md`** — where external data meets business logic. Read when code takes data from a form, request, external API, or env, calls an external service, or mixes a business rule with reading and saving data.
- **`references/error-handling.md`** — which errors to catch and where logging lives. Read when writing or reviewing a `try/catch`, a fallback, or error logging, or deciding what happens when a step fails.

<!--
Add a bullet per topic. Keep each to: the file path + a one-line trigger describing
WHEN to read it (the situation), not what it says. The detailed guidance stays in the
reference file.
-->
