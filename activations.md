# The four first steps

Written for the Factory desktop app, from docs.factory.com (December 2026). If a menu or command named
here isn't in the user's app, say so and give the doc link.

Plain names to use with the user (never the internal row names):
- **Have Droid review a pull request**
- **Have Droid sort your open PRs and issues**
- **Connect Sentry / Supabase / Vercel so Droid can see your live app**
- **Have Droid write tests for your recent changes**

## Review a pull request
- **Why it's a good first step:** the user sees Droid read real code and find real bugs in minutes.
- **First step (Droid does it now):** pick the oldest waiting outside PR (on a fork, from the original
  project). Read its diff and post the review here in chat: bugs first, then risky spots, skip style.
  Post nothing on GitHub unless the user asks.
- **Where you'll see it:** the review, posted here in the chat.
- **Also show them (skip for forks and repos they don't own):** the app has a review screen with Droid
  beside it. Press Cmd+K (Ctrl+K on Windows), paste the PR link, and choose **Open in Code Review**. It
  needs GitHub connected and the Factory GitHub app installed on the account that owns the repo.
- **Make it automatic (needs merge rights):** in a session on this repo, type `/install-code-review`.
  It opens a PR that adds Droid's review to every new PR; merging it turns it on. Needs a Factory API
  key saved as a GitHub secret named `FACTORY_API_KEY` (on GitHub: the repo's **Settings**, then
  **Secrets and variables**, then **Actions**; the doc below shows where to create the key).
  If an AI reviewer already runs only when mentioned, say what changes:
  every PR gets reviewed, outside contributors' included.
- **On a fork:** the user can merge to their own fork, so they can see automatic review work there:
  type `/install-code-review` in a session on the fork and merge the PR it opens, then ask Droid to make
  a small change on a new branch and open it as a PR on the fork. Droid's review shows up on that PR.
  This is also when to mention the **Open in Code Review** screen (Cmd+K, paste the PR link).
- Doc: https://docs.factory.com/automations/code-review-ci

## Sort open PRs and issues
- **Why it's a good first step:** one pass turns a scary queue into a short to-do list.
- **First step (Droid does it now):** read every open PR and stale issue and post a table here: ready to
  merge, needs changes, superseded, and risky (data loss, security, crashes) at the top. Draft polite
  closing notes for superseded ones. Close or comment on nothing without the user's OK.
- **Where you'll see it:** a table here in the chat.
- **Make it automatic (needs merge rights):** open **Automations** in the sidebar, choose **New
  automation**, then **Create with Droid**, and paste instructions you draft for this repo: the
  first-run sort, then weekly: label new stale items, nudge authors who went quiet after a maintainer
  asked for changes (never authors waiting on a maintainer), send a short digest. Schedule: every
  Monday at 9am. Needs GitHub connected to Factory (the app asks you to connect it the first time a
  feature needs it). If the repo already has a stale bot, say the automation adds the sorting and the
  digest, and they can remove the old one (delete `.github/stale.yml` or the stale workflow file).
  Scheduled runs on your own computer need the app open; Droid Computers (Factory-hosted machines)
  run them in the cloud.
- Doc: https://docs.factory.com/automations/custom

## Read production data (Sentry, Supabase, Vercel)
- **Why it's a good first step:** Droid stops guessing from code and works from what's actually
  happening in production.
- **First step:** the user connects the account, then Droid runs the first prompt below.
  To connect: **Settings**, then **Connectors**, pick the app, **Connect**, and sign in. Or the user can
  type "Connect my Sentry account" here and open the link Droid returns. Read-only actions run on their
  own; anything that writes asks first.
- **Where you'll see it:** Droid's findings here in the chat, with any proposed fix as a diff.
- **Make it automatic:** Sentry only, for now: in **Automations**, add the **Error Triage** starter. It
  checks Sentry every hour.

| Service | Detected by | First prompt Droid runs after connecting |
|---|---|---|
| Sentry | `@sentry/*`, `sentry-sdk`, `sentry.*.config.*` | "Read the latest Sentry errors for <busiest folder>, match them to this code, and propose a fix." |
| Supabase | `@supabase/*`, `supabase` (Python), a `supabase/` folder with migrations or `config.toml` | "Compare my Supabase tables to `<path>/supabase/migrations` and the generated types in my code. List anything out of sync." |
| Vercel | `vercel.json`, `.vercelignore`, a `vercel/` folder, or `@vercel/analytics`, `speed-insights`, `functions`, `blob`, `kv`, `postgres`. Not `@vercel/og`, not `.vercel` in `.gitignore` | "Check my recent Vercel deployments for this project. If one failed, find out why." |

- If a connector can't do what the prompt asks (for example, read build logs), say so.
- Doc: https://docs.factory.com/harness/connectors/index

## Write tests for recent changes
- **Why it's a good first step:** the user sees Droid write code, run it, and fix it, and reviews the
  result as a diff.
- **First step (Droid does it now):** needs the code on this computer. If this session isn't already
  in the repo, ask before cloning it into a new folder. Then: find files changed in the busiest folder
  in the last 2 weeks, write tests for untested ones, run them, fix failures, and show the diff.
  Commit or push nothing without the user's OK. Use the test runner the repo already uses. If there's
  none, set up the one that fits its package manager and stack (e.g. `bun test` for a Bun repo, Vitest
  for other Next.js apps), and say so. Skip tests that need live services or logins.
- **Where you'll see it:** the new test files as a diff (the line-by-line changes) beside this chat.
- **Make it automatic (needs merge rights):** if work lands through PRs, open **Automations** and add the
  **Test Coverage** starter (Droid writes tests on every PR). If work is pushed straight to main, the
  Docs and Tests recipe runs as a GitHub Action instead: https://docs.factory.com/droid-exec/recipes/daily-docs-tests
  (weekly if the repo has under 10 commits in 90 days).

## Glossary (explain the first time a term comes up)
- **Droid:** Factory's coding agent, the one in this chat.
- **Session:** one conversation with Droid, tied to a folder or repo on your computer.
- **Diff:** the line-by-line changes Droid made, shown beside the chat for you to review.
- **Automations:** jobs Droid runs on a schedule or when something happens on GitHub. In the sidebar.
- **Connectors:** links to other apps (Sentry, Supabase, Vercel) so Droid can use them. In Settings.
- **GitHub Action:** a job GitHub runs on your repo, set up by adding a file to the repo.
- **Merge rights:** permission to accept PRs into the repo; needed for anything that changes the repo's settings.

## Extras (one line, in message 3, only if there's no other suggestion)
- No AGENTS.md (a file of project instructions for Droid): suggest `/readiness-report`.
- Product built around auth, payments, databases or LLM calls: suggest a one-time security review
  (`/security-review deep audit`).
