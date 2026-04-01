---
name: status-report
description: Generate a project status report with git activity and open issues
disable-model-invocation: true
argument-hint: [days]
---

## Context

- Current branch: !`git branch --show-current`
- Recent commits (last 7 days): !`git log --oneline --since="7 days ago"`
- Files changed recently: !`git diff --stat HEAD~5 2>/dev/null || echo "Less than 5 commits"`
- Uncommitted work: !`git status --short`

## Project Info

@CLAUDE.md

## Your task

Generate a concise project status report covering:

1. **What changed** — Summarize recent commits by category (features, fixes, docs)
2. **What's in progress** — Describe any uncommitted changes
3. **What's next** — Suggest logical next steps based on the changes

If $ARGUMENTS is provided, use it as the number of days to look back (default: 7).

Format as a clean markdown report with headers and bullet points.
