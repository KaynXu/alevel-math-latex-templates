# Edexcel-style Mathematics Template

This directory contains the interior layout system for Pearson Edexcel
International A Level Mathematics notes and books. It does not include a book
cover.

## Structure

```text
edexcel/
  edexcelmath.cls
  main.tex
  themes/
    edexcel-standard.tex
  content/
    sample-chapter.tex
```

Keep the entry file in this directory so that the theme and content paths
resolve correctly. The class uses Fira Sans from the TeX distribution.

## Start a volume

```tex
\documentclass[answers=true]{edexcelmath}

\begin{document}

\frontmatter
\coursecontents

\mainmatter
\input{content/sample-chapter}

\end{document}
```

Use `answers=false` for a student edition without solution environments.

## Chapter structure

```tex
\chapter{Chapter title}
\lesson{Lesson title}
\subsection{Subsection title}
```

To place an image on a chapter opening, set it immediately before the chapter:

```tex
\chapterimage{assets/chapter-01.jpg}
\chapter{Chapter title}
```

## Teaching environments

Worked examples support ordinary solutions and annotated solutions:

```tex
\begin{example}
Question text.

\begin{annotatedsolution}
  \annotationrow{First calculation}{First teaching note.}
  \annotationrow{Second calculation}{Second teaching note.}
\end{annotatedsolution}
\end{example}
```

Exercises can use ordinary `enumerate` lists or the bundled `tasks`
environment.

## Course Structure

`\coursecontents` creates a two-column contents page from chapter and lesson
entries. Compile twice after changing the book structure.

## Theme

`themes/edexcel-standard.tex` loads automatically. To customize the palette,
create another theme file with only the color roles you want to override and
load it immediately after `\documentclass`.

## Compile

```sh
cd edexcel
xelatex main.tex
xelatex main.tex
```
