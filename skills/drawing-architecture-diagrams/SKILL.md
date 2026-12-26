---
name: drawing-architecture-diagrams
description: Architecture diagrams with logos, as SVG. Use when a README, a doc or a presentation needs a readable diagram. Triggers on "architecture diagram", "schematic", "draw.io", "logos", "README image".
---

# Architecture diagrams with logos

One diagram, from left to right, with the official logos, as a self-contained SVG that renders on GitLab and GitHub. 20 nodes at most. Details go in a table under the diagram.

```bash
SKILL=/path/to/drawing-architecture-diagrams      # the folder of this file
"$SKILL/setup.sh"                                 # once, creates the venv
PYTHONPATH="$SKILL" ~/.cache/drawing-architecture-diagrams/venv/bin/python spec.py docs/architecture.svg
```

`diagram.py` gives `Diagram(w, h)` with `frame`, `node`, `person`, `arrow`, `text`, `save`, `zoom`. Its first 20 lines hold a full example: read only those. The spec file stays out of the repository.

**Always look at the PNG** that `save` writes in `~/.cache/drawing-architecture-diagrams/` before delivering.

| Step | Read |
|---|---|
| Before the first diagram | `steps.md` |
| Find a logo | `logos.md` |
| After a render | `review.md` |
