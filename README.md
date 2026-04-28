# AI Textbooks in LaTeX

This repository contains three extensive, standalone LaTeX textbooks:

1. `math_textbook.tex` — Mathematics
2. `physics_textbook.tex` — Physics
3. `computation_textbook.tex` — Computation

## What each textbook includes

- history (origins to contemporary developments)
- core theories and methods
- applications and case-study style examples
- ethics, governance, and societal impact
- explicit future directions ("what's to come")
- learning objectives and chapter-end exercises
- glossary and bibliography sections
- visual figures drawn with TikZ

## Build options

### Option A: latexmk (recommended)

```bash
make all
```

This runs `latexmk` with `biber` to resolve bibliography and references.

### Option B: manual build

```bash
pdflatex math_textbook.tex
biber math_textbook
pdflatex math_textbook.tex
pdflatex math_textbook.tex
```

Repeat for `physics_textbook` and `computation_textbook`.

## Useful targets

```bash
make math
make physics
make computation
make clean
```
