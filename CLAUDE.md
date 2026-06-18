# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repository is

This is an OpenClassrooms exercise ("devoir openclassroom", see `README.txt`) whose
purpose is to practice Git, not to ship software. It contains only short French-language
text files and the requirement, per `README.txt`, is simply to have at least two files of
your own choosing plus at least four distinct commits showing files being added and then
modified.

There is **no source code, build system, dependencies, linter, or test suite**. There is
nothing to compile or run.

## Files

- `README.txt` — describes the exercise requirements.
- `Love.txt`, `bleu.txt`, `guerre.txt` — free-form opinion text files (the "files of your choice").

## Working in this repository

Because the exercise is about Git history, the meaningful workflow is committing changes:

- Make a change (add a new `.txt` file or edit an existing one).
- Stage and commit with a clear message — existing commits use short French summaries
  (e.g. "Ajout avis sur l'amour", "Ajout préférence"). Match that style for consistency.
- Keep each commit focused on a single addition or modification, since the exercise is
  graded on having distinct, meaningful commits.

Development happens on branch `claude/claude-md-docs-fe0bxs`; push with
`git push -u origin claude/claude-md-docs-fe0bxs`. Do not push to `master` without
explicit permission.
