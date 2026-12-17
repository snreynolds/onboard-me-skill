# onboard-me

For people trying Factory for the first time. Run it on a GitHub repo inside the Factory desktop app.
Droid looks at the repo, picks **one great first step** that shows what Factory is good at, does it
with you right there in the chat, and then shows you how to make it happen automatically.

## Use

In a session in the Factory app:

```text
/onboard-me https://github.com/owner/repo
```

## The four first steps

| First step | Picked when | Make it automatic |
|---|---|---|
| **Have Droid review a pull request** | Outside contributors' PRs are waiting | `/install-code-review`: Droid reviews every new PR |
| **Have Droid sort your open PRs and issues** | Stale PRs and issues are piling up, or the repo has gone quiet | A weekly Automation that keeps the queue tidy |
| **Connect Sentry, Supabase or Vercel** | The repo uses them and you confirm a live project | Sentry's hourly Error Triage automation |
| **Have Droid write tests for your recent changes** | Code changes often and nothing checks it | Test Coverage on every PR, or a daily GitHub Action |

## What a run looks like

1. Droid reads the repo's public activity (about 6 GitHub API calls, no login). Forks are read from
   the original project.
2. Only if Sentry, Supabase or Vercel is the pick, one quick check: "Do you have a Sentry project
   getting errors from your live app?" Everything else works on any repo, no questions asked.
3. **"A great first step with Factory here: ..."**, two numbers from the repo that explain why, and
   "Want me to start?"
4. Droid does it in the chat: a review, a sorted table, or new tests as a diff. Nothing is pushed or
   posted without your OK.
5. How to make it automatic, using the app's Automations, Connectors and Code Review.

## Example

On a fork of `elie222/inbox-zero`, Droid read the original project's 60 open PRs and reviewed the
oldest waiting one from an outside contributor, #4118. It found that the new calendar tool emails
invitations to every attendee with no confirmation step, and that the AI is told to use it for
"events described in an email", guarded only by a prompt line.

See `evals/` for the test repos, the predictions written before each round, and what changed.

## Limits

- Public repos only. Steps follow docs.factory.com as of December 2026.
- Whether connectors are on every Factory plan isn't stated in the docs.

Coming in V2: suggesting a Workstream for a first big job (clearing a large PR queue, a migration).
