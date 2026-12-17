---
name: onboard-me
description: For someone new to Factory. Given a GitHub repo, find the one thing Droid can do for it right now that shows what Factory is good at (review a PR, sort the backlog, read production errors from Sentry/Supabase/Vercel, or write tests), do that first step together in this session, then show how to make it automatic. Use when a new user runs /onboard-me or asks what to try first on a repo.
---

# Onboard me

**What this does:** looks at a repo, picks the single best first thing to try with Factory, and does it
with the user right here in the session. Then it shows how to make it happen automatically.

The user has probably never used Factory. They're in the Factory desktop app. Write for them:
- Lead with an action, never a diagnosis. Every message says what happens next.
- Plain words. Never show the internal setup letters, scores or rule names below.
- Explain a Factory term the first time you use it (e.g. "Automations, the app's scheduled jobs").
- There is always a first step. Never end with "your repo looks fine".

The four first steps and their app instructions are in `activations.md`. Read it first.

Input: a GitHub URL or `owner/repo`. If none, use this session's repository.

## 1. Look at the repo (no questions yet)

Use the public GitHub API with `curl`, no login, at most 6 calls (the limit is about 60 an hour): the
repo, open issues and PRs (`/issues?state=open&per_page=100`; PRs have a `pull_request` key), recent
commits, the file tree, the main CI workflow, and dependency manifests (`package.json`,
`pyproject.toml`, `requirements*.txt`). If the API fails, ask before cloning, then run
`${DROID_PLUGIN_ROOT}/scripts/local_signals.sh <clone>`.

**Forks:** if the repo has `fork: true`, its history and code come from the original project
(`parent.full_name`). Read open PRs and issues from the original, and say so in one line. The user
can't act on the original's queue, so skip "sort the backlog" for forks.

Measure (keep the numbers; anything not measured is "not checked"):
- **Active:** a commit in the last 180 days (agents count). Otherwise quiet.
- **Stale:** no update in 30+ days.
- **Outside PRs:** from CONTRIBUTOR, FIRST_TIME_CONTRIBUTOR or NONE authors, not bots. Recent = opened in the last 12 months.
- **How work lands:** of the last 20 commits, `(#123)` or "Merge pull request" titles = via PR. Half or more = "through PRs"; fewer = "pushed straight to main".
- **Tests:** test files / source files (skip vendored and example folders); does CI run tests on every push or PR.
- **AI reviewer already there:** a workflow using an AI review action, and whether it runs on every PR or only on mention.
- **Stack:** Sentry, Supabase, Vercel (see "Detected by" in `activations.md`).
- **Busiest folder:** two levels deep (e.g. `src/features`, `apps/web`), counting only folders with code
  files, the one with the most changes in the last 90 days.
- **Already there:** a stale bot (`.github/stale.yml` or an `actions/stale` workflow) and the test
  runner in use (`bun test`, Vitest, Jest, pytest...).

## 2. Pick the first step

Stop at the first rule that decides.
1. **Archived:** say there's nothing to work on, and suggest trying the original or another repo.
2. **Quiet repo with a queue:** sort the backlog.
3. **Outside PRs waiting on busy maintainers** (3+ recent outside PRs stale, and at least a third of
   them): review a PR, unless an AI reviewer already runs on every PR.
4. **Otherwise score each, 0 to 3,** take the highest; ties go tests, backlog, review, stack.

| | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| **Review a PR** | No open outside PRs | 1 to 5 | 6 to 11 | 12+ |
| **Sort the backlog** | Under 5 stale PRs and issues, or a fork | 5 to 9 | 10 to 19 | 20+ |
| **Read production data** | None of Sentry/Supabase/Vercel | Vercel only | Supabase, or two | Sentry on an active repo, or all three |
| **Write tests** | Ratio 0.3+ and CI runs tests, or under 5 commits in 90 days | Ratio 0.15 to 0.3 | CI doesn't run tests | No CI, or ratio under 0.15 |

If nothing scores above 0: review a PR if any outside PR is open; otherwise write tests for the
busiest folder. Every repo gets a first step.

**One quick check, only when needed.** If the pick is read production data, ask one question before
recommending. Open with one line of context so it isn't a cold question:
"I'm Droid, Factory's coding agent. I've looked through <repo>. Quick check before I suggest a first
step: I see `@sentry/nextjs` in `apps/web/package.json`. Do you have a Sentry project getting errors
from your live app (a demo counts)?" If no, drop that option and pick again. Remember the answer;
never ask the same thing twice. The other three first steps need no question up front: they work on
any repo. Merge rights only matter for making it automatic (message 3).

## 3. Do it together, one message at a time

**Message 1, the first step.** If you haven't asked a quick check, start with "I'm Droid, Factory's
coding agent." (and "This is a fork, so I read the original project, <parent>." for forks). Then:
> **A great first step with Factory here: [plain action].** One sentence on what Droid will do, and
> where the result shows up (the "Where you'll see it" line in `activations.md`). Nothing is pushed or
> posted without their OK.
> **Why this one:** 2 bullets with real numbers from the repo.
> Want me to start?

**Message 2, do it.** Follow the "First step" in `activations.md`. Do the work in this session. End by
saying where the result is and offering the obvious next action (e.g. "Want me to post this as a
comment on the PR?", "Want me to commit these tests?"). On a fork, never offer to post on the original
project; offer to draft a fix for the top finding instead.

**Message 3, make it automatic.** Use the "Make it automatic" steps in `activations.md` with the app's
real menu names, as numbered steps. Explain each Factory or GitHub term the first time (see the
glossary in `activations.md`). Drafted automation instructions go in a code block, which doesn't count
toward the word limit. If it needs merge rights and you haven't asked yet, ask now. For forks, use the "On a fork" line in
`activations.md`: the user owns the fork, so they can try the automatic version there. Never end on
"go try another repo". If the first step was the backlog sort, the automation only needs the weekly
part (the first sort is done).
Then at most one line on something else worth trying (another option that scored 1+). For Sentry,
Supabase or Vercel that wasn't confirmed, say "If you use Sentry, ...". Extras from `activations.md`
only if there's no other suggestion.

Spell out "pull request (PR)" the first time, and say "people outside the project" rather than
"outside contributors". Use the repo's real default branch name (it may be `master`).
Copy numbers, dates and paths from the data; never estimate them. Keep messages 1 and 3 under 120
words (code blocks excluded).
