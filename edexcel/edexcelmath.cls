\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{edexcelmath}[2026/07/27 Edexcel-style A Level Mathematics book]

% Copyright (C) 2026 Kayn Xu
% Portions derived from Ellis Dickinson's math-textbook-template.
% Modified by Kayn Xu in 2026.
% SPDX-License-Identifier: GPL-3.0-only
% This extracted edition omits all book-cover implementations.

\newif\ifedexcelmath@answers
\edexcelmath@answerstrue
\DeclareOption{answers=true}{\edexcelmath@answerstrue}
\DeclareOption{answers=false}{\edexcelmath@answersfalse}
\ProcessOptions\relax

\LoadClass[11pt,a4paper,openany]{book}

\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{edexcelmath}
    {This class requires XeLaTeX}
    {Compile the document with XeLaTeX.}
\fi

\RequirePackage[
  a4paper,
  top=1.8cm,
  bottom=2cm,
  inner=1.8cm,
  outer=2cm,
  headheight=22pt
]{geometry}

\RequirePackage{fontspec}
\RequirePackage{xeCJK}

\RequirePackage[semibold]{FiraSans}
\DeclareRobustCommand{\sbseries}{\firamedium}
\DeclareTextFontCommand{\textsb}{\sbseries}
\DeclareRobustCommand{\ebseries}{\firaextrabold}
\DeclareTextFontCommand{\texteb}{\ebseries}
\DeclareRobustCommand{\ltseries}{\firalight}
\DeclareTextFontCommand{\textlt}{\ltseries}
\IfFontExistsTF{PingFang SC}{
  \setCJKmainfont{PingFang SC}
  \setCJKsansfont{PingFang SC}
}{
  \setCJKmainfont{FandolSong-Regular}
  \setCJKsansfont{FandolHei-Regular}
}

\RequirePackage{microtype}
\RequirePackage{amsmath}
\RequirePackage{setspace}
\RequirePackage{graphicx}
\RequirePackage[dvipsnames,svgnames]{xcolor}
\RequirePackage{tikz}
\usetikzlibrary{
  backgrounds,
  calc,
  fit,
  matrix,
  positioning,
  shapes.misc
}
\RequirePackage[inline]{enumitem}
\RequirePackage{tasks}
\RequirePackage{multicol}
\RequirePackage{fancyhdr}
\RequirePackage[explicit]{titlesec}
\RequirePackage{needspace}
\RequirePackage{comment}
\RequirePackage{etoolbox}
\RequirePackage{hyperref}

\InputIfFileExists{themes/edexcel-standard.tex}{}{
  \ClassError{edexcelmath}
    {Standard Edexcel theme not found}
    {Compile from the Edexcel template directory.}
}

\AtBeginDocument{\color{EdexcelInk}}
\hypersetup{
  colorlinks=true,
  linkcolor=EdexcelBlue,
  citecolor=EdexcelBlue,
  urlcolor=EdexcelNavy,
  bookmarksopen=true,
  pdfencoding=auto
}

\setstretch{1.1}
\setlength{\parindent}{0cm}
\setlength{\parskip}{0pt}
\raggedbottom
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}

\setlist[itemize]{topsep=2pt,itemsep=-2pt}
\setlist[enumerate]{
  topsep=-2pt,
  partopsep=4mm,
  itemsep=0pt,
  label=\arabic*.,
  ref=\arabic*
}

\newcounter{edexcelmath@contentschapter}
\newcommand{\edexcelmath@contentscolor}{EdexcelContentsOne}
\newif\ifedexcelmath@contentsnumbered

\newcommand{\edexcelmath@detectnumbered}[1]{
  \edexcelmath@contentsnumberedfalse
  \edexcelmath@detectnumbered@i#1\@nil
}

\def\edexcelmath@detectnumbered@i#1#2\@nil{
  \ifx#1\numberline
    \edexcelmath@contentsnumberedtrue
  \fi
}

\newcommand{\edexcelmath@selectcontentscolor}{
  \pgfmathtruncatemacro{\edexcelmath@contentsindex}{
    mod(\value{edexcelmath@contentschapter}-1,7)
  }
  \ifcase\edexcelmath@contentsindex
    \def\edexcelmath@contentscolor{EdexcelContentsOne}
  \or
    \def\edexcelmath@contentscolor{EdexcelContentsTwo}
  \or
    \def\edexcelmath@contentscolor{EdexcelContentsThree}
  \or
    \def\edexcelmath@contentscolor{EdexcelContentsFour}
  \or
    \def\edexcelmath@contentscolor{EdexcelContentsFive}
  \or
    \def\edexcelmath@contentscolor{EdexcelContentsSix}
  \or
    \def\edexcelmath@contentscolor{EdexcelContentsSeven}
  \fi
}

\newcommand{\edexcelmath@contentstitle}[1]{
  \noindent
  {\sffamily\ebseries\fontsize{24}{26}\selectfont
    \color{EdexcelHeaderDark}\MakeUppercase{#1}\par}
  \vspace{0.9em}
}

\newcommand{\edexcelmath@detailedchapter}[2]{
  \edexcelmath@detectnumbered{#1}
  \ifedexcelmath@contentsnumbered
    \stepcounter{edexcelmath@contentschapter}
    \edexcelmath@selectcontentscolor
    \edexcelmath@detailedchapter@numbered#1\@nil{#2}
  \else
    \def\edexcelmath@contentscolor{EdexcelHeaderDark}
    \edexcelmath@detailedchapter@print{#1}{#2}
  \fi
}

\def\edexcelmath@detailedchapter@numbered\numberline#1#2\@nil#3{
  \edexcelmath@detailedchapter@print{CHAPTER #1\enspace #2}{#3}
}

\newcommand{\edexcelmath@detailedchapter@print}[2]{
  \par
  \addvspace{1.0em}
  \noindent
  \begingroup
    \sffamily\ebseries\fontsize{13.5}{15.0}\selectfont
    \color{\edexcelmath@contentscolor}
    \parbox[t]{\dimexpr\columnwidth-1.0cm\relax}{
      \raggedright\MakeUppercase{#1}
    }
    \hfill
    \makebox[0.75cm][r]{#2}
    \par
  \endgroup
  \nobreak
  \vspace{0.45em}
}

\newcommand{\edexcelmath@detailedsection}[2]{
  \edexcelmath@detectnumbered{#1}
  \ifedexcelmath@contentsnumbered
    \edexcelmath@detailedsection@numbered#1\@nil{#2}
  \else
    \edexcelmath@detailedsection@print{}{#1}{#2}{
      \edexcelmath@contentscolor
    }
  \fi
}

\def\edexcelmath@detailedsection@numbered\numberline#1#2\@nil#3{
  \edexcelmath@detailedsection@print{#1}{#2}{#3}{EdexcelHeaderDark}
}

\newcommand{\edexcelmath@detailedsection@print}[4]{
  \par
  \noindent
  \begingroup
    \hspace*{0.45cm}
    \sffamily\ebseries\fontsize{10.2}{12.2}\selectfont
    \color{#4}
    \parbox[t]{\dimexpr\columnwidth-1.35cm\relax}{
      \raggedright
      \hangindent=2.15em
      \hangafter=1
      \ifstrempty{#1}{}{
        \makebox[2.15em][l]{#1}
      }
      \MakeUppercase{#2}
    }
    \hfill
    \makebox[0.65cm][r]{
      \color{#4}#3
    }
    \par
  \endgroup
  \vspace{0.08em}
}

\newcommand{\edexcelmath@contentsblock}{}
\newif\ifedexcelmath@contentsblockopen

\newcommand{\edexcelmath@appendcontentsblock}[1]{
  \appto\edexcelmath@contentsblock{#1}
}

\newcommand{\edexcelmath@flushcontentsblock}{
  \ifedexcelmath@contentsblockopen
    \noindent
    \vbox{
      \hsize=\columnwidth
      \edexcelmath@contentsblock
    }
    \par
  \fi
  \def\edexcelmath@contentsblock{}
  \edexcelmath@contentsblockopenfalse
}

\newcommand{\coursecontents}{
  \clearpage
  \phantomsection
  \label{edexcel-course-structure}
  \pdfbookmark[0]{Course Structure}{edexcel-course-structure-bookmark}
  \thispagestyle{empty}
  \edexcelmath@contentstitle{Course Structure 课程结构}
  \begingroup
    \def\contentsline##1##2##3##4{
      \ifstrequal{##1}{chapter}{
        \edexcelmath@flushcontentsblock
        \edexcelmath@contentsblockopentrue
        \edexcelmath@appendcontentsblock{
          \edexcelmath@detailedchapter{##2}{##3}
        }
      }{
        \ifstrequal{##1}{section}{
          \edexcelmath@appendcontentsblock{
            \edexcelmath@detailedsection{##2}{##3}
          }
        }{}
      }
    }
    \setcounter{edexcelmath@contentschapter}{0}
    \setlength{\columnsep}{0.95cm}
    \def\edexcelmath@contentsblock{}
    \edexcelmath@contentsblockopenfalse
    \begin{multicols}{2}
      \@input{\jobname.toc}
      \edexcelmath@flushcontentsblock
    \end{multicols}
  \endgroup
  \begingroup
    \let\contentsline\@gobblefour
    \@starttoc{toc}
  \endgroup
  \clearpage
}

\newcommand{\edexcelmath@chapterimage}{}

\newcommand{\chapterimage}[1]{\gdef\edexcelmath@chapterimage{#1}}

\newcommand{\edexcelmath@oddpagehead}{%
  \begin{tikzpicture}[
    x=\headwidth,
    y=1mm,
    baseline=(edexcelheaderbase)
  ]
    \coordinate (edexcelheaderbase) at (0,0);
    \path[use as bounding box] (0,-3.75) rectangle (1,3.75);
    \fill[EdexcelHeaderDark] (0,-3.75) rectangle (0.455,3.75);
    \fill[EdexcelHeaderBlue] (0.455,-3.75) rectangle (0.91,3.75);
    \fill[EdexcelHeaderPage] (0.91,-3.75) rectangle (0.95,3.75);
    \fill[EdexcelHeaderBlue] (0.95,-3.75) rectangle (1,3.75);
    \node[
      anchor=west,
      text=white,
      font=\sffamily\ebseries\fontsize{10.5}{11.5}\selectfont
    ] at (0.008,0) {\MakeUppercase{\leftmark}};
    \node[
      anchor=west,
      text=white,
      font=\sffamily\ebseries\fontsize{10.5}{11.5}\selectfont
    ] at (0.463,0) {CHAPTER \thechapter};
    \node[
      anchor=center,
      text=white,
      font=\sffamily\bfseries\fontsize{10.5}{11.5}\selectfont
    ] at (0.93,0) {\thepage};
  \end{tikzpicture}%
}

\newcommand{\edexcelmath@evenpagehead}{%
  \begin{tikzpicture}[
    x=\headwidth,
    y=1mm,
    baseline=(edexcelheaderbase)
  ]
    \coordinate (edexcelheaderbase) at (0,0);
    \path[use as bounding box] (0,-3.75) rectangle (1,3.75);
    \fill[EdexcelHeaderBlue] (0,-3.75) rectangle (0.05,3.75);
    \fill[EdexcelHeaderPage] (0.05,-3.75) rectangle (0.09,3.75);
    \fill[EdexcelHeaderBlue] (0.09,-3.75) rectangle (0.545,3.75);
    \fill[EdexcelHeaderDark] (0.545,-3.75) rectangle (1,3.75);
    \node[
      anchor=center,
      text=white,
      font=\sffamily\bfseries\fontsize{10.5}{11.5}\selectfont
    ] at (0.07,0) {\thepage};
    \node[
      anchor=west,
      text=white,
      font=\sffamily\ebseries\fontsize{10.5}{11.5}\selectfont
    ] at (0.098,0) {CHAPTER \thechapter};
    \node[
      anchor=west,
      text=white,
      font=\sffamily\ebseries\fontsize{10.5}{11.5}\selectfont
    ] at (0.553,0) {\MakeUppercase{\leftmark}};
  \end{tikzpicture}%
}

\pagestyle{fancy}
\fancyhf{}
\fancyheadoffset[LE,RO]{2cm}
\fancyheadoffset[LO,RE]{0.6cm}
\fancyhead[CO]{\edexcelmath@oddpagehead}
\fancyhead[CE]{\edexcelmath@evenpagehead}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\chaptermark}[1]{\markboth{#1}{}}
\renewcommand{\sectionmark}[1]{}

\newcommand{\edexcelmath@chapterformat}[1]{
  \thispagestyle{empty}
  \ifdefempty{\edexcelmath@chapterimage}{}{
    \begin{tikzpicture}[remember picture,overlay]
      \node[
        anchor=center,
        inner sep=0pt
      ] at (current page.center) {
        \includegraphics[
          width=\paperwidth,
          height=\paperheight
        ]{\edexcelmath@chapterimage}
      };
      \fill[
        black,
        opacity=0.08
      ] (current page.south west) rectangle (current page.north east);
    \end{tikzpicture}
  }
  \noindent
  \hspace*{-0.8cm}
  \begin{tikzpicture}
    \node[
      anchor=north west,
      fill=EdexcelHeaderDark,
      text=white,
      text width=0.62\textwidth,
      align=left,
      inner xsep=4.5mm,
      inner ysep=3.2mm,
      execute at begin node={
        \hyphenpenalty=10000
        \exhyphenpenalty=10000
      },
      font=\sffamily\ebseries\fontsize{45}{44}\selectfont
    ] {
      \thechapter\hspace{0.24em}\MakeUppercase{#1}
    };
  \end{tikzpicture}
  \par
  \global\let\edexcelmath@chapterimage\@empty
}

\newcommand{\edexcelmath@chapterformatstar}[1]{
  \noindent
  {\sffamily\bfseries\fontsize{30}{34}\selectfont
    \color{EdexcelNavy}#1\par}
  \vspace{0.5em}
  {\color{EdexcelBlue}\rule{0.96\linewidth}{2.0pt}}
}

\titleformat{\chapter}[block]
  {\normalfont}
  {}
  {0pt}
  {\edexcelmath@chapterformat{#1}}
  [\clearpage]
\titleformat{name=\chapter,numberless}[block]
  {\normalfont}
  {}
  {0pt}
  {\edexcelmath@chapterformatstar{#1}}
\titlespacing*{\chapter}{0pt}{-0.6cm}{1.0em}

% Lesson and exercise title-bar geometry vendored from Ellis Dickinson's
% math-textbook-template, commit bd67ed1c81313b7ae170fa4121e13ac9cb5797c5.
% Only the counter hooks bridge the upstream article hierarchy to this book.
% Copyright (C) 2021 Ellis Dickinson. Licensed under GPL-3.0-only.
% https://github.com/ellisdickinson46/math-textbook-template
\newlength{\edexcelmath@titlewidth}
\newcommand{\edexcelmath@lessonbar}{%
  \hspace*{-0.1cm}%
  \tikz[baseline,trim right=3.1cm] {%
    \settowidth{\edexcelmath@titlewidth}{%
      \pgfinterruptpicture
        \textbf{\sffamily\thesection}%
      \endpgfinterruptpicture
    }%
    \fill[
      primarythemecol!30!white,
      rounded corners=1.9475ex
    ] (2.5cm,-1.28ex)
      rectangle
      (\textwidth-\edexcelmath@titlewidth+2.65cm,2.615ex);
    \node[
      fill=primarythemecol,
      text=white,
      anchor=base east,
      rounded rectangle,
      inner sep=2mm,
      minimum height=3.89ex
    ] at (3cm,0) {
      \bfseries\thesection
    };
  }%
}

\titleformat{\section}
  {\large\sffamily}
  {\edexcelmath@lessonbar}
  {0.1cm}
  {#1}
\titlespacing*{\section}{0pt}{1.7em}{0.8em}

\NewDocumentCommand{\lesson}{m}{
  \section{#1}
}

\titleformat{\subsection}
  {\normalfont\sffamily\bfseries\large\color{EdexcelBlue}}
  {\thesubsection}
  {0.7em}
  {#1}
\titlespacing*{\subsection}{0pt}{1.25em}{0.4em}

\newlength{\edexcelmath@capsulewidth}
\newlength{\edexcelmath@capsulegap}
\newcommand{\edexcelmath@capsuleheading}[2]{%
  \settowidth{\edexcelmath@capsulewidth}{%
    {\sffamily\ebseries\fontsize{15}{16.5}\selectfont #1}%
  }%
  \settowidth{\edexcelmath@capsulegap}{%
    {\sffamily\ebseries\fontsize{15}{16.5}\selectfont E}%
  }%
  \setlength{\edexcelmath@capsulegap}{%
    \dimexpr 3\edexcelmath@capsulegap/2\relax
  }%
  \addtolength{\edexcelmath@capsulewidth}{9.2mm}%
  \addtolength{\edexcelmath@capsulewidth}{\edexcelmath@capsulegap}%
  \noindent
  \begin{tikzpicture}[baseline=(pill.base)]
    \node[
      anchor=west,
      fill=EdexcelMagenta,
      rounded corners=4.25mm,
      minimum height=8.5mm,
      minimum width=\edexcelmath@capsulewidth,
      inner sep=0pt
    ] (pill) at (0,0) {};
    \node[
      anchor=base west,
      inner sep=0pt,
      text=white,
      font=\sffamily\ebseries\fontsize{15}{16.5}\selectfont
    ] at ([xshift=4mm,yshift=-1.65mm]pill.west) {#1};
    \node[
      circle,
      anchor=center,
      fill=white,
      draw=EdexcelMagenta,
      line width=1.2pt,
      minimum size=10mm,
      inner sep=1pt,
      text=EdexcelInk,
      font=\sffamily\bfseries\fontsize{15}{16.5}\selectfont
    ] (number) at ([xshift=-0.2mm]pill.east) {#2};
  \end{tikzpicture}%
}

\newcounter{example}[chapter]
\renewcommand{\theexample}{\arabic{example}}

\NewDocumentEnvironment{example}{}{
  \Needspace{10\baselineskip}
  \refstepcounter{example}
  \par
  \addvspace{1.2\baselineskip}
  \edexcelmath@capsuleheading{Example 例题}{\theexample}
  \par
  \vspace{0.6em}
  \noindent
  \ignorespaces
}{
  \par
  \addvspace{1.0\baselineskip}
}

\newcounter{annotationrow}
\newlength{\edexcelmath@annotationwidth}
\newdimen\edexcelmath@annotationsourcey
\newdimen\edexcelmath@annotationnorthy
\newdimen\edexcelmath@annotationsouthy
\newif\ifedexcelmath@annotationstraight

% The optional label identifies a question part such as a, b, or c.
\NewDocumentCommand{\annotationrow}{O{} m m}{%
  \stepcounter{annotationrow}%
  \settowidth{\edexcelmath@annotationwidth}{#2}%
  \addtolength{\edexcelmath@annotationwidth}{3mm}%
  \ifstrempty{#1}{}{%
    \addtolength{\edexcelmath@annotationwidth}{1.8em}%
  }%
  \expandafter\xdef
    \csname edexcelmath@annotationwidth@\arabic{annotationrow}\endcsname{%
      \the\edexcelmath@annotationwidth
    }%
  {%
    \ifstrempty{#1}{}{%
      \makebox[1.8em][l]{%
        \sffamily\bfseries\color{EdexcelNavy}#1%
      }%
    }%
    #2%
  }%
  \&
  {#3}%
  \\
}

\NewDocumentEnvironment{solution}{}{
  \par
  \vspace{0.55em}
  \noindent
  {\sffamily\bfseries\color{EdexcelBlue}Solution 解答}
  \par
  \smallskip
  \noindent
  \ignorespaces
}{
  \par
}

\NewDocumentEnvironment{annotatedsolution}{+b}{
  \Needspace{12\baselineskip}
  \par
  \addvspace{0.8em}
  \setcounter{annotationrow}{0}
  \noindent
  \begin{tikzpicture}
    \matrix (worked) [
      matrix of nodes,
      ampersand replacement=\&,
      anchor=south west,
      row sep=2mm,
      column sep=1.2cm,
      column 1/.style={
        nodes={
          anchor=west,
          align=left,
          text width=0.40\linewidth,
          inner xsep=3mm,
          inner ysep=2.5mm
        }
      },
      column 2/.style={
        nodes={
          anchor=west,
          align=left,
          text width=0.36\linewidth,
          inner xsep=3mm,
          inner ysep=2.5mm,
          fill=EdexcelCalloutYellow,
          font=\sffamily\small
        }
      }
    ] {
      #1
    };
    \ifnum\value{annotationrow}>0
      \begin{scope}[on background layer]
        \node[
          fit=(worked-1-1)(worked-\arabic{annotationrow}-1),
          fill=white,
          draw=EdexcelExampleHalo,
          line width=2.2mm,
          inner sep=1.8mm
        ] {};
        \node[
          fit=(worked-1-1)(worked-\arabic{annotationrow}-1),
          fill=white,
          draw=EdexcelExampleBorder,
          line width=0.55pt,
          inner sep=1mm
        ] {};
      \end{scope}
      \foreach \row in {1,...,\arabic{annotationrow}} {
        \coordinate (annotation-source-\row) at
          ([xshift=\csname
            edexcelmath@annotationwidth@\row
          \endcsname]worked-\row-1.base west);
        \coordinate (annotation-target-\row) at
          (worked-\row-2.west);
        \pgfextracty{\edexcelmath@annotationsourcey}{%
          \pgfpointanchor{annotation-source-\row}{center}%
        }
        \pgfextracty{\edexcelmath@annotationnorthy}{%
          \pgfpointanchor{worked-\row-2}{north}%
        }
        \pgfextracty{\edexcelmath@annotationsouthy}{%
          \pgfpointanchor{worked-\row-2}{south}%
        }
        \edexcelmath@annotationstraightfalse
        \ifdim
          \edexcelmath@annotationsourcey
          <
          \dimexpr\edexcelmath@annotationnorthy-1mm\relax
          \ifdim
            \edexcelmath@annotationsourcey
            >
            \dimexpr\edexcelmath@annotationsouthy+1mm\relax
            \edexcelmath@annotationstraighttrue
          \fi
        \fi
        \ifedexcelmath@annotationstraight
          \draw[
            EdexcelConnector,
            line width=0.55pt
          ]
            (annotation-source-\row)
            --
            (worked-\row-2.west |- annotation-source-\row);
        \else
          \coordinate (annotation-route-\row) at
            ($(annotation-source-\row)!0.55!(annotation-target-\row)$);
          \draw[
            EdexcelConnector,
            line width=0.55pt
          ]
            (annotation-source-\row)
            --
            (annotation-route-\row |- annotation-source-\row)
            --
            (annotation-route-\row |- annotation-target-\row)
            --
            (annotation-target-\row);
        \fi
        \fill[
          EdexcelConnector
        ] (annotation-source-\row) circle[radius=1.1pt];
      }
    \fi
  \end{tikzpicture}
  \par
  \addvspace{0.9em}
}{}

\ifedexcelmath@answers
\else
  \excludecomment{solution}
  \excludecomment{annotatedsolution}
\fi

\NewDocumentCommand{\finalanswer}{m}{
  \par
  \smallskip
  \noindent
  {\sffamily\bfseries\color{EdexcelNavy}Answer 答案:\quad}
  #1
  \par
}

\newcounter{exercise}[chapter]
\renewcommand{\theexercise}{\thechapter\Alph{exercise}}

\NewDocumentEnvironment{exercise}{}{
  \Needspace{10\baselineskip}
  \refstepcounter{exercise}
  \par
  \addvspace{1.4\baselineskip}
  \edexcelmath@capsuleheading{Exercise 练习}{\theexercise}
  \par
  \vspace{0.7em}
  \noindent
  \ignorespaces
}{
  \par
  \addvspace{1.0\baselineskip}
}

\newcounter{pastpaper}[chapter]
\renewcommand{\thepastpaper}{\arabic{pastpaper}}

% A deliberately light-weight exam-question treatment. The body is not
% boxed, so long questions and their solutions can break across pages.
\NewDocumentEnvironment{pastpaper}{O{}}{
  \Needspace{8\baselineskip}
  \refstepcounter{pastpaper}
  \par
  \addvspace{1.5\baselineskip}
  \noindent
  \begin{minipage}[b]{0.37\linewidth}
    \begin{tikzpicture}[baseline=(pastpapertitle.base)]
      \node[
        anchor=base west,
        fill=EdexcelNavy,
        text=white,
        rounded corners=1.4mm,
        outer sep=0pt,
        inner xsep=3.5mm,
        inner ysep=1.8mm,
        font=\sffamily\ebseries\fontsize{13.5}{15}\selectfont
      ] (pastpapertitle) at (0,0) {
        Past Paper \thepastpaper\enspace 真题 \thepastpaper
      };
    \end{tikzpicture}
  \end{minipage}
  \hfill
  \begin{minipage}[b]{0.60\linewidth}
    \raggedleft
    {\sffamily\small\color{EdexcelNavy}#1\par}
  \end{minipage}
  \par
  \vspace{0.15em}
  \noindent
  {\color{EdexcelBlue}\rule{\linewidth}{0.7pt}}
  \par
  \vspace{0.6em}
  \noindent
  \ignorespaces
}{
  \par
  \addvspace{1.1\baselineskip}
}

\NewDocumentCommand{\readingcue}{m}{
  \Needspace{5\baselineskip}
  \par
  \smallskip
  \noindent
  \begin{tikzpicture}
    \node[
      anchor=north west,
      fill=EdexcelBluePale,
      text=EdexcelInk,
      text width=\dimexpr\linewidth-8mm\relax,
      inner xsep=3mm,
      inner ysep=2mm,
      font=\sffamily\small
    ] at (0,0) {
      \textbf{Reading Cue 审题提示:}\enspace #1
    };
  \end{tikzpicture}
  \par
  \smallskip
}

\NewDocumentCommand{\markallocation}{m}{
  \par
  \nobreak
  \hfill
  {\sffamily\bfseries\color{EdexcelNavy}
    (#1\ifnum#1=1\relax\ mark\else\ marks\fi)}
  \par
}

\endinput
