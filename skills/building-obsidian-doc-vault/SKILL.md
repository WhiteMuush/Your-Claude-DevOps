---
name: building-obsidian-doc-vault
description: Obsidian vaults of technical notes. Use to create or reorganize a vault, fix an unreadable graph, or find the user's usual methods in their notes. Triggers on "Obsidian", "vault", "graph view", "cheat sheet".
---

# Quick-docs Obsidian vault

A strict tree: hub, themes, sub-themes, notes. The graph stays readable as long as a note links **only to its parent and its children**.

- One folder per theme, holding a note named exactly like the folder, which lists its children as `[[...]]`.
- The hub, at the root, lists only the top-level themes.
- Note names start with their theme (`Terraform State GitLab`): unique in the vault, and easy to search by name.
- No frontmatter, no templates. A pointer to another branch is plain text, never a `[[link]]`.

A note: line 1 `Theme: [[Parent]]`, then `# Title`, one sentence on what it is for, then numbered steps with the block to copy.

After every change: `check-vault.sh <vault> [hub]`. It reports any break of these rules.

Graph colors, or a graph that moves: read `graph.md`. Before publishing: `gitleaks git .`, and keep `.obsidian/workspace*.json` and `.obsidian/plugins/*` (except `frozen-graph/`) out of Git.
