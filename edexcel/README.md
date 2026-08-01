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

`\coursecontents` creates a two-column bilingual Course Structure page from
chapter and lesson entries. Compile twice after changing the book structure.

## Past Paper questions

Use the unboxed `pastpaper` environment for exam-style questions. Its body may
break across pages, so it is suitable for a complete question and worked
solution rather than a short decorative callout.

```tex
% Source: WMA11/01, January 2026, Q2, 6 marks.
% Question database ID: 1234.
\begin{pastpaper}[Adapted from WMA11, January 2026, Q2 | Simultaneous equations]
Question text goes here.

\readingcue{Identify the command word, key structure, and first step.}
\markallocation{6}

\begin{solution}
Write a complete, mark-scheme-aware solution here.
\end{solution}
\end{pastpaper}
```

Keep the optional heading concise: source first, then the recurring question
type. For every sourced or adapted question, retain the exact paper reference
and question database ID in TeX comments. `\readingcue` should teach the
student how to read the problem, while `\markallocation` prints the total mark
value. With `answers=false`, the question, reading cue, and mark allocation
remain visible while `solution` and `annotatedsolution` are removed.

For bilingual revision books, write chapter, lesson, and subsection titles in
English-first order, for example `Graphs and Transformations 图像与变换`.
Explanations may remain primarily Chinese while official command words and
mathematical vocabulary stay in English.

## Theme

`themes/edexcel-standard.tex` loads automatically. `EdexcelBluePale` controls
the Reading Cue background. To customize the palette, create another theme
file with only the color roles you want to override and load it immediately
after `\documentclass`.

## Compile

```sh
cd edexcel
xelatex main.tex
xelatex main.tex
```
