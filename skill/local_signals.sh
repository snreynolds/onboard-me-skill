#!/usr/bin/env bash
# Usage: repo_stats.sh <path-to-clone>
# Prints the local signals the onboard-me skill reads from a clone.
set -u
cd "$1" || exit 1
echo "== $(basename "$1")"
echo "last commit: $(git log -1 --format=%cs)"
echo "commits last 90d: $(git log --since='90 days ago' --oneline | wc -l)"
echo "commits last 365d: $(git log --since='365 days ago' --oneline | wc -l)"
echo "authors last 365d (non-bot):"
git log --since='365 days ago' --format='%an' | grep -viE 'bot|dependabot|renovate' | sort | uniq -c | sort -rn | head -6
src=$(git ls-files | grep -E '\.(ts|tsx|js|jsx|py|go|rs|rb)$' | grep -viE '(^|/)(test|tests|__tests__|spec|e2e|examples?|docs?|templates?)/|\.(test|spec)\.|_test\.|test_' | wc -l)
tst=$(git ls-files | grep -E '\.(ts|tsx|js|jsx|py|go|rs|rb)$' | grep -iE '(^|/)(test|tests|__tests__|spec|e2e)/|\.(test|spec)\.|_test\.|(^|/)test_' | wc -l)
echo "source files: $src  test files: $tst"
echo "README lines: $(wc -l < "$(git ls-files | grep -iE '^readme' | head -1)" 2>/dev/null || echo 0)"
echo "docs files: $(git ls-files | grep -iE '^(docs?|website)/' | wc -l)"
echo "AGENTS.md/CLAUDE.md: $(git ls-files | grep -iE '(^|/)(agents|claude)\.md$' | tr '\n' ' ')"
echo "CONTRIBUTING: $(git ls-files | grep -iE 'contributing' | tr '\n' ' ')"
echo "CI workflows: $(git ls-files | grep -E '^\.github/workflows/' | tr '\n' ' ')"
echo "CI runs tests: $(git ls-files | grep -E '^\.github/workflows/' | xargs grep -lE '(npm (run )?test|yarn test|pnpm (run )?test|bun (run )?test|pytest|vitest|jest |tox|go test|cargo test|make test)' 2>/dev/null | tr '\n' ' ')"
echo "days since last commit: $(( ( $(date +%s) - $(git log -1 --format=%ct) ) / 86400 ))"
echo "commits landed via PR (title has (#n) or Merge pull request) / all, last 365d: $(git log --since='365 days ago' --format=%s | grep -cE '\(#[0-9]+\)$|^Merge pull request') / $(git log --since='365 days ago' --oneline | wc -l)"
echo "commits last 90d (all authors incl. agents): $(git log --since='90 days ago' --oneline | wc -l)"
echo "existing stale/triage config: $(git ls-files | grep -iE 'stale\.ya?ml|^\.github/workflows/.*stale|^\.github/lock\.ya?ml' | tr '\n' ' ')"
echo "dependabot open-pull-requests-limit: $(git ls-files | grep -iE 'dependabot\.ya?ml' | xargs grep -h 'open-pull-requests-limit' 2>/dev/null | tr -s ' ' | tr '\n' ' ')"
echo "folders holding 3+ markdown docs (not root): $(git ls-files | grep -iE '\.mdx?$' | grep / | grep -v '^\.github/' | xargs -n1 dirname 2>/dev/null | sort | uniq -c | awk '$1>=3{print $2}' | head -5 | tr '\n' ' ')"
echo "agent commits last 365d: $(git log --since='365 days ago' --format='%an %ae' | grep -ciE 'claude|copilot|droid|factory|agent|cursor|devin|codex|flightdeck|localhost')"
echo "dependabot/renovate: $(git ls-files | grep -iE 'dependabot|renovate' | tr '\n' ' ')"
echo "manifests: $(git ls-files | grep -E '(^|/)(package\.json|pyproject\.toml|setup\.py|requirements[^/]*\.txt|go\.mod|Cargo\.toml)$' | grep -v node_modules | head -5 | tr '\n' ' ')"
echo "auth/security-sensitive paths: $(git ls-files | grep -iE 'auth|login|password|token|crypto|session|secret' | head -5 | tr '\n' ' ')"
echo "remote PR refs (all-time): $(git ls-remote origin 'refs/pull/*/head' 2>/dev/null | wc -l)"
manifests=$(git ls-files | grep -E '(^|/)(package\.json|pyproject\.toml|requirements[^/]*\.txt)$' | grep -v node_modules)
dep() { [ -n "$manifests" ] && echo "$manifests" | xargs grep -lE "$1" 2>/dev/null | head -3 | tr '\n' ' '; }
echo "stack: sentry: $(dep '"@sentry/|sentry-sdk|^sentry')$(git ls-files | grep -E 'sentry\.[a-z]+\.config\.' | head -2 | tr '\n' ' ')"
echo "stack: supabase: $(dep '"@supabase/|^supabase')$(git ls-files | grep -E '(^|/)supabase/(migrations/|config\.toml)' | head -2 | tr '\n' ' ')"
echo "stack: vercel: $(git ls-files | grep -E '(^|/)(vercel\.json|\.vercelignore)$|(^|/)vercel/' | head -2 | tr '\n' ' ')$(dep '"@vercel/(analytics|speed-insights|functions|blob|kv|postgres)"')"
echo "AI review workflows: $(git ls-files | grep -E '^\.github/workflows/' | xargs grep -liE 'claude-code-action|coderabbit|copilot.*review|droid-action|pr-agent|ellipsis' 2>/dev/null | tr '\n' ' ')"
echo "CI test jobs behind a switch (don't count): $(git ls-files | grep -E '^\.github/workflows/' | xargs grep -lE 'if:.*vars\.' 2>/dev/null | tr '\n' ' ')"
echo "how work lands, last 20 commits via PR: $(git log -20 --format=%s | grep -cE '\(#[0-9]+\)$|^Merge pull request') / 20"
