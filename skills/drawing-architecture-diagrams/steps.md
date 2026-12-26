# Style and steps

## Principle

A single diagram that tells the system's story from left to right, with the **official logos**. The result is a **self-contained SVG** (logos embedded as data URIs): it renders the same on GitLab and GitHub, which block external links inside an SVG.

**The mandatory style:**

- white background, logos in the brand's color, size 56 (50 for cloud services);
- under each logo: a black title, then a short grey caption;
- black right-angle arrows, label in **bold**;
- rounded frames: `cloud` (dashed blue), `cluster` (solid blue), `zone` (dashed grey);
- external actors (people, SaaS, Terraform) **outside** the frames, on the edges.

## Steps

1. **List** the components and the flows, then write the story in one sentence from left to right.
2. **Place on a grid**: columns spaced 150 to 160 px apart, rows 100 to 190 px apart. Starting canvas 1280 x 720.
3. **Choose the logos** (`logos.md`).
4. **Write the spec** in Python in the scratchpad, not in the repository.
5. **Render, then look at the PNG.** Zoom with `zoom` on each busy area.
6. **Fix** using the checklist, then repeat step 5.
7. **Deliver** the SVG in `docs/`, and in the README: `![Architecture](docs/architecture.svg)`.
