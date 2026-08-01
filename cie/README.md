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
\subtitle{Pure Mathematics 1 纯数学 1}
\runningtitle{CIE 9709: Pure Mathematics 1 纯数学 1}
```

`\title` and `\subtitle` provide the fallback running title.
`\runningtitle` sets it explicitly.

Visible teaching labels can be redefined in the volume entry file without
editing the shared class:

```tex
\renewcommand{\chapterobjectiveslabel}{Learning Goals 学习目标}
\renewcommand{\workedexamplelabel}{WORKED EXAMPLE 例题}
\renewcommand{\solutionlabel}{Solution 解答}
\renewcommand{\finalanswerlabel}{Answer 答案:}
\renewcommand{\explorelabel}{EXPLORE 探索}
\renewcommand{\exerciselabel}{EXERCISE 练习}
\renewcommand{\exampatternlabel}{EXAM PATTERN 题型}
\renewcommand{\pastpaperlabel}{PAST PAPER 真题}
\renewcommand{\markslabel}{marks / 分}
```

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
  symbol={x^2},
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

Omit `image` to use the built-in mathematical background. Use `symbol` to
choose the faint formula on that background.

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

`solution` starts a visually separate solution region inside worked examples,
Explore activities, exercises, and the boxed single-question Past Paper
environment.

### Exam pattern

Use the compact `exampattern` environment for a recurring recognition cue or
method choice:

```tex
\begin{exampattern}[Tangency means a repeated root]
Form one quadratic equation and set its discriminant equal to zero.
\end{exampattern}
```

### Past paper questions

For one boxed question, pass an optional topic, a source identifier, and total
marks:

```tex
\begin{pastpaper}[Tangency and a parameter]{9709/12/M/J/2020 Q6}{6}
Question text.

\begin{solution}
Worked solution checked against the official mark scheme.
\end{solution}
\end{pastpaper}
```

For a generated question collection, pass the compact source code and original
question number as separate metadata. A generator can read both values from
its manifest or `split.json`; authors do not need to match them by hand. The
collection is unboxed and streams naturally across pages.

```tex
\begin{pastpapers}
  \begin{pastpaperitem}{S21 QP11}{3}
    \input{generated/s21-qp11-q3.tex}
  \end{pastpaperitem}

  \begin{pastpaperitem}{W22 QP12}{7}
    \input{generated/w22-qp12-q7.tex}
  \end{pastpaperitem}
\end{pastpapers}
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
