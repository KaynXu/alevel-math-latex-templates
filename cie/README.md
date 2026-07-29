# CIE-style Mathematics Template

This directory contains the interior layout system for Cambridge International
AS & A Level Mathematics notes and books. It does not include a book cover.

## Structure

```text
cie/
  ciemath.cls
  main.tex
  themes/
    cie-standard.tex
  content/
    sample-chapter.tex
```

Keep `ciemath.cls` as the shared layout source. Put each chapter in its own
file and load the files from `main.tex`.

## Document setup

```tex
\documentclass[answers=true]{ciemath}
\input{themes/cie-standard}

\title{A Level Mathematics}
\subtitle{Pure Mathematics}
\runningtitle{Cambridge International AS \& A Level Mathematics}
```

`\title` and `\subtitle` provide the fallback running title.
`\runningtitle` sets it explicitly.

## Chapter structure

Use the following hierarchy:

```tex
\chapter{Chapter title}
\section{Section title}
\subsection{Subsection title}
```

A full-page chapter opener can include an optional chapter image:

```tex
\begin{chapteropener}[
  image={assets/chapter-01.jpg},
  image scale=1.06,
  image xshift=0cm,
  image yshift=0cm
]{Chapter title}
  \begin{chapterobjectives}
    \item First learning objective.
    \item Second learning objective.
  \end{chapterobjectives}
\end{chapteropener}
```

Omit `image` to use the built-in mathematical background.

## Teaching environments

```tex
\begin{explore}[Testing a conjecture]
Investigation or discussion prompt.
\end{explore}

\begin{example}[Solving by factorisation]
Question text.

\begin{solution}
Worked solution.
\finalanswer{Final answer.}
\end{solution}
\end{example}

\begin{exercise}
\begin{enumerate}
  \item First question.
  \item Second question.
\end{enumerate}
\end{exercise}
```

Set `answers=false` in the document-class options to hide all `solution`
environments.

## Theme

Load `themes/cie-standard.tex` after the class. For an alternate palette, copy
that file and change the HTML values while keeping the color names unchanged.

## Compile

```sh
cd cie
xelatex main.tex
xelatex main.tex
```
