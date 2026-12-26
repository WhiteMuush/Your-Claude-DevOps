# Graph colors and frozen positions

## Graph colors

`colorGroups` in `.obsidian/graph.json`, one entry per folder:

```json
{ "query": "path:\"Terraform/\"", "color": { "a": 1, "rgb": 9133302 } }
```

- The trailing `/` is required: `path:"Terraform"` also colors `Secrets/Secrets Terraform.md`.
- `rgb` is decimal: `0x8B5CF6` = `9133302`.
- Obsidian rewrites this file: make sure it is closed before writing (on WSL, `tasklist.exe | grep -i obsidian`).
- The graph's "Restore default settings" button also wipes the colors.

## Frozen positions

Obsidian does not keep node positions. Without a third-party plugin: copy `frozen-graph/` into `.obsidian/plugins/` (one readable file, no dependency, no network).

- Commands "Freeze the graph" and "Release the graph". Dragging a node releases the graph, dropping it freezes everything again.
- Undocumented internal API (`renderer.worker.postMessage({ forceNode })`): an Obsidian update can disable it, without breaking anything.
- Enabling it means leaving Obsidian's restricted mode: read `main.js` first, and install no other plugin.
- Tests: `node --test frozen-graph/main.test.js`.
