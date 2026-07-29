# A Level Mathematics LaTeX Templates

Two unofficial XeLaTeX book templates for writing A Level mathematics notes,
worked examples, exercises, and complete textbooks:

- `cie/`: Cambridge International AS & A Level Mathematics 9709 inspired
  editorial layout.
- `edexcel/`: Pearson Edexcel International A Level Mathematics inspired
  lesson, example, exercise, and Course Structure layout.

This repository contains the interior layout systems only. It does not include
book-cover code, cover artwork, or cover assets.

## Features

Both templates provide:

- A4 book layout with chapter, section, and subsection hierarchy.
- Numbered worked examples, exercises, and optional solutions.
- An `answers=true` or `answers=false` class option.
- Customizable color themes.
- English and Chinese text support through XeLaTeX.

The CIE template also includes chapter openers, Explore activities, and a
standard table of contents. The Edexcel template includes lesson bars,
annotated worked solutions, task layouts, and a two-column Course Structure
page.

## Requirements

- XeLaTeX.
- `latexmk` for the included `Makefile`.
- A reasonably complete TeX Live, MacTeX, or MiKTeX installation.
- The Fira Sans package, included in standard full TeX distributions.

## Build

Build both sample books from the repository root:

```sh
make
```

Or compile either template directly:

```sh
cd cie
xelatex main.tex
xelatex main.tex

cd ../edexcel
xelatex main.tex
xelatex main.tex
```

The second run resolves contents entries and page references.

## Start a book

Choose one template directory, copy it into your project, and replace
`content/sample-chapter.tex` with your own chapter files. Keep the class,
theme, fonts, and entry file in the same relative structure.

Use `answers=false` for a student edition without solution environments:

```tex
\documentclass[answers=false]{ciemath}
```

or:

```tex
\documentclass[answers=false]{edexcelmath}
```

See [`cie/README.md`](cie/README.md) and
[`edexcel/README.md`](edexcel/README.md) for template-specific commands.

## Naming and trademarks

These templates use examination-board names only to describe their intended
syllabus and visual direction. They do not include publisher logos and do not
imply endorsement by Cambridge International or Pearson.

## License

GNU General Public License version 3. See [`LICENSE`](LICENSE) and
[`NOTICE.md`](NOTICE.md).
