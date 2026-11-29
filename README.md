# Endless Quest

Source of a personal blog, written in Typst.

## Dependencies

- [tdg](https://github.com/frisbro303/tdg): Typst package providing the site templates, HTML output and per-post PDFs. Install it as `@local/tdg:0.1.0` by copying the repo's `typst/` directory to `~/.local/share/typst/packages/local/tdg/0.1.0`.
- [wgw](https://github.com/frisbro303/wgw): interactive figures. Each widget is a Rust crate in `posts/<post>/widgets/<name>/`, compiled to WebAssembly by `cargo wgw` into `posts/<post>/figures/<name>.wgw`. Install with `cargo install --git https://github.com/frisbro303/wgw cargo-wgw` (requires the `wasm32-unknown-unknown` target).

## Build

```sh
cargo wgw
typst compile --features html,bundle --format bundle site.typ _site
typst compile --features html,bundle --format bundle --input tdg=pdf site.typ _site
typst compile pages/cv.typ _site/about/cv.pdf
```

`python3 serve.py` runs the build, serves `_site/` on `localhost:8000`, and rebuilds on change.

Pushes to `main` are published to GitHub Pages by `.github/workflows/publish.yml`.
