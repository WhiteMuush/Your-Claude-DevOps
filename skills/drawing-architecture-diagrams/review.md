# Review of a render

## Checklist after each render

- A logo is empty: its SVG had no `viewBox` or the slug does not exist.
- A logo is cut off or keeps a piece of text: adjust `crop`.
- A label touches an arrow, a logo or a frame border: move it with `at=`.
- An arrow crosses a caption: change its path or shift the node.
- An arrow comes in from below: the caption takes about 45 px under the logo, so the tip stops lower, or the arrow comes in from the side.
- An arrow touches the logo: leave 2 to 4 px between the tip and the edge of the logo.
- More than 20 nodes: the diagram is no longer readable, make two of them or merge nodes.

## Common mistakes

| Mistake | Consequence |
|---|---|
| Delivering without looking at the PNG | Invisible logo or unreadable label discovered by the user |
| Mermaid when you want logos | Text boxes, different rendering between GitLab and GitHub |
| `<image href="https://...">` in the SVG | Logo missing on GitLab and GitHub |
| All the technical details in the diagram | Unreadable: details go in a table under the diagram |
