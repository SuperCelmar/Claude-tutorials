# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Claude How To is a tutorial collection for mastering Claude Code (v2.1+). It contains 10 progressive tutorial modules (`01-slash-commands/` through `10-cli/`), each with a README.md entry point, practical examples, and Mermaid architecture diagrams.

## Build & Development Commands

```bash
# Build EPUB from tutorials (main build script)
uv run scripts/build_epub.py
uv run scripts/build_epub.py --verbose              # with debug output
uv run scripts/build_epub.py --output path/out.epub  # custom output path
uv run scripts/build_epub.py --max-concurrent 5      # limit API concurrency

# Tests
uv run --with pytest pytest scripts/tests/ -v

# Code quality (Python in scripts/)
pre-commit run --all-files
pre-commit install    # one-time setup
```

Python 3.10+ required. Dependencies managed via `scripts/pyproject.toml` with uv.

## Architecture

**Tutorial modules** (01-10): Each folder contains a README.md plus example files (skills, agents, hooks, configs, scripts) that demonstrate the feature. Modules are ordered by learning dependency — earlier modules are prerequisites for later ones.

**Custom skills** (`.claude/skills/`): Two interactive skills — `self-assessment` (proficiency quiz across 10 feature areas) and `lesson-quiz` (per-lesson knowledge checks). Both use `AskUserQuestion` for multi-round interaction and reference tutorial content.

**Build pipeline** (`scripts/build_epub.py`): Converts all tutorial READMEs into an EPUB. Renders Mermaid diagrams via Kroki.io API with async concurrent fetching. Generates cover image from project logo.

**CI/CD** (`.github/workflows/`): ci.yml, test.yml, docs-check.yml, release.yml.

## Content Conventions

- Tutorials use Markdown with Mermaid diagrams for visual architecture explanations
- Each tutorial README follows: H1 → Overview → Quick Reference Table → Architecture Diagram → Sections → Examples → Best Practices → Troubleshooting
- Example files go inside the tutorial folder (e.g., `06-hooks/format-code.sh`, `04-subagents/code-reviewer.md`)
- Code examples must be copy-paste ready with language-tagged fences
- Explain "why" not just "what"; comments for non-obvious logic only

## File Naming

- Lesson folders: numbered + kebab-case (`01-slash-commands/`)
- Feature files: kebab-case (`code-reviewer.md`, `format-code.sh`)
- Top-level docs: UPPER_CASE (`CATALOG.md`, `CONTRIBUTING.md`)
- Config files: standard names (`.mcp.json`, `settings.json`)

## Commit Format

Conventional commits: `type(scope): description`
- Types: feat, fix, docs, refactor, style, test, chore
- Example: `feat(slash-commands): Add API documentation generator`
- Example: `docs(memory): Improve personal preferences example`

## Pre-commit Hooks

Configured in `.pre-commit-config.yaml` targeting `scripts/`:
- Ruff (linting + formatting), Bandit (security), YAML validation, trailing whitespace, merge conflict detection
