# Prisma 8 RLS Support Desk

Code for the tutorial "Build a Multi-Tenant SaaS With Row-Level Security in Prisma 8". The project is a multi-tenant support desk built with Prisma 8 and PostgreSQL.

This repository currently covers Steps 1 and 2 only.

## Requirements

- Node.js 22.18+, 24.11+ or 26+
- PostgreSQL 15 or newer

## Setup for Steps 1 and 2

Run these commands from the project folder, in order.

1. Install the dependencies:

   ```bash
   npm install
   ```

2. Create the database:

   ```bash
   createdb support_desk
   ```

3. Copy the roles script:

   ```bash
   cp sql/roles.example.sql sql/roles.sql
   ```

   **You must change the sample passwords.** Replace `owner_password` and `user_password` in `sql/roles.sql` with your own.

4. Create the roles, connected as a PostgreSQL superuser:

   ```bash
   psql -d support_desk -f sql/roles.sql
   ```

5. Copy the environment file:

   ```bash
   cp .env.example .env
   ```

   Replace the sample passwords in `.env` with the same ones you set in `sql/roles.sql`.

6. Emit the contract:

   ```bash
   npx prisma contract emit
   ```

   You should see `Emitted contract.json and contract.d.ts`.

Git ignores `sql/roles.sql` and `.env`, so your passwords stay out of the repository.
