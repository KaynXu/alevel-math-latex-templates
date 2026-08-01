\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ciemath}[2026/07/27 Cambridge-style A Level Mathematics book]

% Copyright (C) 2026 Kayn Xu
% SPDX-License-Identifier: GPL-3.0-only
% This extracted edition omits all book-cover implementations.

\RequirePackage{kvoptions}
\SetupKeyvalOptions{
  family=ciemath,
  prefix=ciemath@
}
\DeclareBoolOption[true]{answers}
\ProcessKeyvalOptions*

\LoadClass[11pt,a4paper,openany]{book}

\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{ciemath}
    {This class requires XeLaTeX}
    {Compile the document with XeLaTeX.}
\fi

\RequirePackage[
  a4paper,
  top=3.05cm,
  bottom=2.35cm,
  inner=2.55cm,
  outer=2.35cm,
  headheight=45pt,
  headsep=16pt
]{geometry}

\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\RequirePackage{unicode-math}

\IfFontExistsTF{Times New Roman}{
  \setmainfont{Times New Roman}
}{
  \setmainfont{TeX Gyre Termes}
}
\IfFontExistsTF{Avenir Next}{
  \setsansfont{Avenir Next}
}{
  \setsansfont{TeX Gyre Heros}
}
\IfFileExists{/System/Library/Fonts/HelveticaNeue.ttc}{
  \newfontface\ciemath@headerfont{HelveticaNeue.ttc}[
    Path=/System/Library/Fonts/,
    FontIndex=4
  ]
}{
  \newcommand{\ciemath@headerfont}{\sffamily\bfseries}
}
\IfFontExistsTF{STIX Two Math}{
  \setmathfont{STIX Two Math}
}{
  \setmathfont{Latin Modern Math}
}
\IfFontExistsTF{PingFang SC}{
  \setCJKmainfont{PingFang SC}
  \setCJKsansfont{PingFang SC}
}{
  \setCJKmainfont{FandolSong-Regular}
  \setCJKsansfont{FandolHei-Regular}
}

\RequirePackage{microtype}
\RequirePackage{amsmath}
\RequirePackage{graphicx}
\RequirePackage[dvipsnames,svgnames]{xcolor}
\RequirePackage{tikz}
\usetikzlibrary{calc,positioning}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage[explicit]{titlesec}
\RequirePackage{needspace}
\RequirePackage{comment}
\RequirePackage{etoolbox}
\RequirePackage{tcolorbox}
\tcbuselibrary{breakable,skins}
\RequirePackage{hyperref}

\definecolor{CIETeal}{HTML}{007F92}
\definecolor{CIEDarkTeal}{HTML}{003A46}
\definecolor{CIEPaleTeal}{HTML}{DDF1F3}
\definecolor{CIESky}{HTML}{67C6D0}
\definecolor{CIEOrange}{HTML}{ED7A1A}
\definecolor{CIEPaleOrange}{HTML}{FCE8D4}
\definecolor{CIEInk}{HTML}{202A2D}
\definecolor{CIEExploreGreen}{HTML}{39A648}
\definecolor{CIESectionTeal}{HTML}{26758A}
\definecolor{CIEExerciseOrange}{HTML}{F29A23}
\definecolor{CIEHeaderInk}{HTML}{0D141B}
\definecolor{CIEHeaderTeal}{HTML}{2D788B}

\color{CIEInk}
\hypersetup{
  colorlinks=true,
  linkcolor=CIETeal,
  citecolor=CIETeal,
  urlcolor=CIEDarkTeal,
  bookmarksopen=true,
  pdfencoding=auto
}

\setlength{\parindent}{1.4em}
\setlength{\parskip}{0.15em}
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{1}

\setlist{
  leftmargin=*,
  itemsep=0.35em,
  topsep=0.45em
}
\setlist[itemize]{
  label=\textcolor{CIETeal}{
    \raisebox{0.25ex}{\rule{0.65ex}{0.65ex}}
  }
}
\setlist[enumerate]{
  label=\arabic*.,
  ref=\arabic*
}

\newcommand{\ciemath@subtitle}{}
\newcommand{\ciemath@runningtitle}{}
\newcommand{\chapterobjectiveslabel}{In this chapter you will learn how to:}
\newcommand{\workedexamplelabel}{WORKED EXAMPLE}
\newcommand{\solutionlabel}{Answer}
\newcommand{\finalanswerlabel}{Answer:}
\newcommand{\explorelabel}{EXPLORE}
\newcommand{\exerciselabel}{EXERCISE}
\newcommand{\exampatternlabel}{EXAM PATTERN}
\newcommand{\pastpaperlabel}{PAST PAPER}
\newcommand{\markslabel}{marks}
\newcommand{\ciemath@solutionbreak}{}
\newcommand{\ciemath@exerciseenumerates}{
  \setlist[enumerate,1]{
    label=\arabic*,
    ref=\arabic*,
    font=\bfseries,
    leftmargin=2.2em
  }
  \setlist[enumerate,2]{
    label=\alph*,
    ref=\theenumi\alph*,
    font=\bfseries,
    leftmargin=2.0em
  }
}

\newcommand{\subtitle}[1]{\gdef\ciemath@subtitle{#1}}
\newcommand{\runningtitle}[1]{\gdef\ciemath@runningtitle{#1}}

\newcommand{\ciemath@runningtitletext}{
  \ifstrempty{\ciemath@runningtitle}{
    \@title
    \ifstrempty{\ciemath@subtitle}{}{: \ciemath@subtitle}
  }{
    \ciemath@runningtitle
  }
}

\newcommand{\ciemath@pagechrome}{
  \begin{tikzpicture}[remember picture,overlay]
    \draw[CIEHeaderTeal,line width=0.4pt]
      ([yshift=-0.48cm]current page.north west)
      --
      ([yshift=-0.48cm]current page.north east);
    \ifodd\value{page}\relax
      \fill[CIEHeaderTeal]
        ([yshift=-0.48cm]current page.north west)
        rectangle
        ([yshift=-2.05cm]current page.north east);
      \node[
        anchor=base east,
        text=white,
        inner sep=0pt,
        font=\ciemath@headerfont\fontsize{11.5}{13.5}\selectfont
      ] at ([xshift=-1.65cm,yshift=-1.66cm]current page.north east)
        {\leftmark};
      \node[
        anchor=east,
        fill=CIEHeaderTeal,
        text=white,
        minimum width=1.08cm,
        minimum height=0.86cm,
        inner sep=0pt,
        font=\sffamily\bfseries\small
      ] at (current page.east) {\thepage};
    \else
      \fill[CIEHeaderInk]
        ([yshift=-0.48cm]current page.north west)
        rectangle
        ([xshift=14.55cm,yshift=-2.05cm]current page.north west);
      \fill[CIEHeaderTeal]
        ([xshift=14.55cm,yshift=-0.48cm]current page.north west)
        rectangle
        ([yshift=-2.05cm]current page.north east);
      \node[
        anchor=base west,
        text=white,
        text width=12.8cm,
        align=left,
        inner sep=0pt,
        font=\ciemath@headerfont\fontsize{11.5}{13.5}\selectfont
      ] at ([xshift=1.65cm,yshift=-1.66cm]current page.north west)
        {\ciemath@runningtitletext};
      \node[
        anchor=west,
        fill=CIEHeaderTeal,
        text=white,
        minimum width=1.08cm,
        minimum height=0.86cm,
        inner sep=0pt,
        font=\sffamily\bfseries\small
      ] at (current page.west) {\thepage};
    \fi
  \end{tikzpicture}
}

\fancypagestyle{ciemath}{
  \fancyhf{}
  \fancyhead[C]{\ciemath@pagechrome}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}
\pagestyle{ciemath}
\fancypagestyle{plain}{
  \fancyhf{}
  \fancyhead[C]{\ciemath@pagechrome}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}
\fancypagestyle{empty}{
  \fancyhf{}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}
\renewcommand{\cleardoublepage}{
  \clearpage
  \if@twoside
    \ifodd\c@page\else
      \begingroup
        \pagestyle{empty}
        \hbox{}
        \newpage
        \if@twocolumn
          \hbox{}
          \newpage
        \fi
      \endgroup
    \fi
  \fi
}

\renewcommand{\tableofcontents}{
  \cleardoublepage
  \begingroup
    \pagestyle{empty}
    \thispagestyle{empty}
    \hypersetup{hidelinks}
    \phantomsection
    \pdfbookmark[0]{\contentsname}{contents}
    \markboth{\contentsname}{\contentsname}
    \vspace*{-1.45cm}
    \noindent
    {\sffamily\bfseries\fontsize{31}{35}\selectfont
      \color{CIESectionTeal}\contentsname\par}
    \vspace{1.05em}
    \setlength{\parskip}{0pt}
    \renewcommand{\@pnumwidth}{2em}
    \renewcommand{\@tocrmarg}{2.7em}
    \@starttoc{toc}
    \clearpage
  \endgroup
}

\renewcommand*\l@chapter[2]{
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}
    \vskip 0.72em \@plus\p@
    \setlength\@tempdima{1.65em}
    \begingroup
      \parindent \z@
      \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode
      \advance\leftskip\@tempdima
      \hskip -\leftskip
      {\bfseries\color{CIESectionTeal}
        \fontsize{11.8}{14.4}\selectfont #1}
      \nobreak\hfill
      \nobreak\hb@xt@\@pnumwidth{
        \hss
        {\bfseries\color{CIESectionTeal}
          \fontsize{11.8}{14.4}\selectfont #2}
        \kern-\p@\kern\p@
      }
      \par
      \penalty\@highpenalty
    \endgroup
  \fi
}

\newcommand{\ciemath@tocplainline}[6]{
  \ifnum #1>\c@tocdepth\else
    \vskip #4
    \begingroup
      \leftskip #2\relax
      \rightskip \@tocrmarg
      \parfillskip -\rightskip
      \parindent #2\relax
      \@afterindenttrue
      \interlinepenalty\@M
      \leavevmode
      \@tempdima #3\relax
      \advance\leftskip\@tempdima
      \null\nobreak\hskip -\leftskip
      {\fontsize{11.4}{14.2}\selectfont #5}
      \nobreak\hfill
      \nobreak\hb@xt@\@pnumwidth{
        \hfil
        {\normalfont\normalcolor\fontsize{11.4}{14.2}\selectfont #6}
        \kern-\p@\kern\p@
      }
      \par
    \endgroup
  \fi
}

\renewcommand*\l@section[2]{
  \ciemath@tocplainline
    {1}
    {0em}
    {2.75em}
    {0.10em \@plus 0.15\p@}
    {\normalfont\color{CIEInk}#1}
    {#2}
}

\renewcommand*\l@subsection[2]{}

\newcommand*\l@chapterreview[2]{
  \ciemath@tocplainline
    {1}
    {0em}
    {0em}
    {0.10em \@plus 0.15\p@}
    {\normalfont\color{CIEInk}#1}
    {#2}
}

\newcommand*\l@revision[2]{
  \ciemath@tocplainline
    {1}
    {2.75em}
    {0em}
    {0.28em \@plus 0.15\p@}
    {\bfseries\color{CIEOrange}#1}
    {\bfseries\color{CIEOrange}#2}
}

\providecommand*{\toclevel@chapterreview}{1}
\providecommand*{\toclevel@revision}{1}

\NewDocumentCommand{\tocreview}{m}{
  \phantomsection
  \addcontentsline{toc}{chapterreview}{#1}
}

\NewDocumentCommand{\tocrevision}{m}{
  \phantomsection
  \addcontentsline{toc}{revision}{#1}
}

\renewcommand{\chaptermark}[1]{
  \if@mainmatter
    \markboth{Chapter \thechapter: #1}{}
  \else
    \markboth{#1}{}
  \fi
}
\renewcommand{\sectionmark}[1]{\markright{\thesection\ #1}}

\newif\ifciemath@chapteropeneractive
\ciemath@chapteropeneractivefalse

\newcommand{\ciemath@chapterformat}[1]{
  \ifciemath@chapteropeneractive
    \mbox{}
  \else
    \noindent
    \colorbox{CIEDarkTeal}{
      \parbox{\dimexpr\linewidth-2\fboxsep-8pt\relax}{
        \color{white}
        \sffamily
        \vspace{0.2em}
        {\bfseries\large CHAPTER \thechapter\par}
        \vspace{0.2em}
        {\bfseries\fontsize{30}{34}\selectfont #1\par}
        \vspace{0.25em}
      }
    }
  \fi
}

\newcommand{\ciemath@chapterformatstar}[1]{
  \noindent
  {\sffamily\bfseries\fontsize{30}{34}\selectfont
    \color{CIEDarkTeal}#1\par}
  \vspace{0.35em}
  {\color{CIETeal}\rule{\linewidth}{1.3pt}}
}

\titleformat{\chapter}[block]
  {\normalfont}
  {}
  {0pt}
  {\ciemath@chapterformat{#1}}
\titleformat{name=\chapter,numberless}[block]
  {\normalfont}
  {}
  {0pt}
  {\ciemath@chapterformatstar{#1}}
\titlespacing*{\chapter}{0pt}{-1.2cm}{1.0em}

\newcommand{\ciemath@sectionformat}[1]{
  \noindent
  {\sffamily\bfseries\fontsize{12}{14.5}\selectfont
    \color{CIESectionTeal}
    \if@mainmatter\thesection\space\fi
    #1\par}
}

\titleformat{\section}[block]
  {\normalfont}
  {}
  {0pt}
  {\ciemath@sectionformat{#1}}
\titlespacing*{\section}{0pt}{1.3em}{0.2em}

\titleformat{\subsection}
  {\normalfont\sffamily\bfseries\large\color{CIETeal}}
  {\thesubsection}
  {0.7em}
  {#1}
\titlespacing*{\subsection}{0pt}{1.25em}{0.4em}

\newcommand{\ciemath@chapteropenerimage}{}
\newcommand{\ciemath@chapteropenerimagescale}{1}
\newcommand{\ciemath@chapteropenerimagexshift}{0cm}
\newcommand{\ciemath@chapteropenerimageyshift}{0cm}
\newcommand{\ciemath@chapteropenersymbol}{x^2}
\newsavebox{\ciemath@chapteropenerbodybox}

\pgfkeys{
  /ciemath/chapteropener/.is family,
  /ciemath/chapteropener,
  image/.store in=\ciemath@chapteropenerimage,
  image scale/.store in=\ciemath@chapteropenerimagescale,
  image xshift/.store in=\ciemath@chapteropenerimagexshift,
  image yshift/.store in=\ciemath@chapteropenerimageyshift,
  symbol/.store in=\ciemath@chapteropenersymbol
}

\newcommand{\ciemath@chapteropenerdefaultbackground}{
  \fill[CIEDarkTeal]
    (current page.south west) rectangle (current page.north east);
  \fill[CIETeal,opacity=0.24]
    (current page.south west)
    rectangle
    ([yshift=-9.2cm]current page.north east);
  \draw[
    white,
    opacity=0.12,
    line width=0.45pt,
    xstep=1.25cm,
    ystep=1.25cm
  ]
    ([xshift=0.8cm,yshift=0.8cm]current page.south west)
    grid
    ([xshift=-0.8cm,yshift=-0.8cm]current page.north east);
  \draw[
    CIESky,
    opacity=0.78,
    line width=5pt
  ]
    ([xshift=-1.0cm,yshift=2.2cm]current page.south west)
    .. controls
      ([xshift=1.8cm,yshift=13.2cm]current page.south west)
      and
      ([xshift=-4.3cm,yshift=-6.0cm]current page.north east)
    ..
    ([xshift=1.2cm,yshift=-2.0cm]current page.north east);
  \draw[
    CIEOrange,
    opacity=0.86,
    line width=3.2pt
  ]
    ([xshift=-1.5cm,yshift=-4.6cm]current page.north west)
    .. controls
      ([xshift=7.2cm,yshift=-14.0cm]current page.north west)
      and
      ([xshift=-7.8cm,yshift=10.0cm]current page.south east)
    ..
    ([xshift=1.4cm,yshift=4.2cm]current page.south east);
  \node[
    anchor=center,
    rotate=-18,
    text=white,
    opacity=0.055,
    font=\sffamily\bfseries\fontsize{132}{132}\selectfont
  ] at ([yshift=3.1cm]current page.center)
    {\(\ciemath@chapteropenersymbol\)};
}

\newcommand{\ciemath@chapteropenerbackground}{
  \ifdefempty{\ciemath@chapteropenerimage}{
    \ciemath@chapteropenerdefaultbackground
  }{
    \IfFileExists{\ciemath@chapteropenerimage}{
      \begin{scope}
        \clip
          (current page.south west)
          rectangle
          (current page.north east);
        \node[
          anchor=center,
          inner sep=0pt,
          xshift=\ciemath@chapteropenerimagexshift,
          yshift=\ciemath@chapteropenerimageyshift
        ] at (current page.center) {
          \scalebox{\ciemath@chapteropenerimagescale}{
            \includegraphics[
              height=\paperheight
            ]{\ciemath@chapteropenerimage}
          }
        };
        \fill[CIEDarkTeal,opacity=0.10]
          (current page.south west)
          rectangle
          (current page.north east);
      \end{scope}
    }{
      \ClassWarning{ciemath}{
        Chapter opener image `\ciemath@chapteropenerimage' not found.
        Using the default background
      }
      \ciemath@chapteropenerdefaultbackground
    }
  }
}

\NewDocumentEnvironment{chapteropener}{O{} m +b}{
  \begingroup
  \def\ciemath@chapteropenerimage{}
  \def\ciemath@chapteropenerimagescale{1}
  \def\ciemath@chapteropenerimagexshift{0cm}
  \def\ciemath@chapteropenerimageyshift{0cm}
  \def\ciemath@chapteropenersymbol{x^2}
  \pgfkeys{/ciemath/chapteropener,#1}
  \ciemath@chapteropeneractivetrue
  \chapter{#2}
  \thispagestyle{empty}
  \sbox{\ciemath@chapteropenerbodybox}{
    \begin{minipage}{16.9cm}
      \color{CIEDarkTeal}
      #3
    \end{minipage}
  }
  \ifdim
    \dimexpr
      \ht\ciemath@chapteropenerbodybox+
      \dp\ciemath@chapteropenerbodybox
    \relax
    >5.65cm
    \ClassWarning{ciemath}{
      Chapter opener objectives are unusually long.
      Consider shortening or splitting the list
    }
  \fi
  \begin{tikzpicture}[remember picture,overlay]
    \ciemath@chapteropenerbackground

    \fill[CIEHeaderInk]
      ([yshift=-14.55cm]current page.north west)
      rectangle
      ([yshift=-19.05cm]current page.north east);

    \node[
      anchor=base west,
      text=CIEHeaderTeal,
      inner sep=0pt,
      font=\sffamily\bfseries\fontsize{25}{29}\selectfont
    ] at ([xshift=2.05cm,yshift=-16.55cm]current page.north west)
      {Chapter \thechapter};

    \node[
      anchor=base west,
      text=white,
      text width=17.0cm,
      align=left,
      inner sep=0pt,
      font=\sffamily\bfseries\fontsize{30}{35}\selectfont
    ] at ([xshift=2.05cm,yshift=-18.18cm]current page.north west)
      {#2};

    \fill[CIEHeaderTeal]
      ([xshift=-1.25cm,yshift=-14.55cm]current page.north east)
      rectangle
      ([yshift=-15.62cm]current page.north east);
    \node[
      anchor=center,
      text=white,
      inner sep=0pt,
      font=\sffamily\bfseries
    ] at ([xshift=-0.625cm,yshift=-15.085cm]current page.north east)
      {\thepage};

    \node[
      anchor=north west,
      outer sep=0pt,
      inner xsep=2.05cm,
      inner ysep=0.55cm,
      minimum width=\paperwidth,
      minimum height=3.05cm,
      fill=white,
      fill opacity=0.90,
      text opacity=1
    ] at ([yshift=-19.05cm]current page.north west)
      {\usebox{\ciemath@chapteropenerbodybox}};
  \end{tikzpicture}
  \null
  \clearpage
  \endgroup
}{}

\NewDocumentEnvironment{chapterfigure}{}{
  \par
  \vspace{0.45em}
  \noindent
  \begin{minipage}{\linewidth}
  \centering
}{
  \end{minipage}
  \par
  \vspace{0.65em}
}

\NewDocumentCommand{\chapterintro}{m}{
  \par
  \noindent
  {\large #1\par}
  \vspace{0.7em}
}

\NewDocumentEnvironment{chapterobjectives}{}{
  \par
  \noindent
  {\sffamily\bfseries\color{CIEHeaderInk}
    \chapterobjectiveslabel
  }
  \begin{itemize}[
    label=\textcolor{CIEHeaderTeal}{\rule{0.52em}{0.52em}},
    leftmargin=1.35em,
    labelsep=0.72em,
    topsep=0.45em,
    itemsep=0.18em,
    parsep=0pt
  ]
}{
  \end{itemize}
  \par
}

\newcounter{example}[chapter]
\renewcommand{\theexample}{\thechapter.\arabic{example}}

\NewDocumentEnvironment{example}{O{}}{
  \Needspace{8\baselineskip}
  \refstepcounter{example}
  \def\ciemath@solutionbreak{\tcblower}
  \begin{tcolorbox}[
    enhanced,
    breakable,
    sharp corners,
    colback=white,
    colframe=CIETeal,
    colupper=CIEInk,
    collower=CIETeal,
    segmentation hidden,
    middle=0pt,
    boxrule=0.9pt,
    left=10pt,
    right=10pt,
    top=14pt,
    bottom=10pt,
    before skip=1.45\baselineskip,
    after skip=1.0\baselineskip,
    title={\workedexamplelabel\ \theexample},
    fonttitle=\sffamily\bfseries\large,
    coltitle=white,
    attach boxed title to top left,
    boxed title style={
      sharp corners,
      colback=CIETeal,
      colframe=CIETeal,
      boxrule=0pt,
      left=10pt,
      right=10pt,
      top=5pt,
      bottom=5pt
    }
  ]
  \ifstrempty{#1}{}{
    {\sffamily\bfseries\color{CIEDarkTeal}#1\par}
    \smallskip
  }
  \ignorespaces
}{
  \end{tcolorbox}
}

\ifciemath@answers
  \BeforeBeginEnvironment{solution}{\ciemath@solutionbreak}
  \NewDocumentEnvironment{solution}{}{
    \par
    \vspace{0.7em}
    \begingroup
    \noindent
    {\sffamily\bfseries\color{CIEInk}\solutionlabel}
    \par
    \smallskip
    \noindent
    \color{CIETeal}
    \ignorespaces
  }{
    \par
    \endgroup
  }
\else
  \excludecomment{solution}
\fi

\NewDocumentCommand{\finalanswer}{m}{
  \par
  \smallskip
  \noindent
  {\sffamily\bfseries\color{CIEDarkTeal}\finalanswerlabel\quad}
  #1
  \par
}

\newcounter{explore}[chapter]
\renewcommand{\theexplore}{\thechapter.\arabic{explore}}

\NewDocumentEnvironment{explore}{O{}}{
  \Needspace{8\baselineskip}
  \refstepcounter{explore}
  \def\ciemath@solutionbreak{\tcblower}
  \begin{tcolorbox}[
    enhanced,
    breakable,
    sharp corners,
    colback=white,
    colframe=CIEExploreGreen,
    colupper=CIEInk,
    collower=CIETeal,
    segmentation hidden,
    middle=0pt,
    boxrule=0.9pt,
    left=10pt,
    right=10pt,
    top=14pt,
    bottom=10pt,
    before skip=1.45\baselineskip,
    after skip=1.0\baselineskip,
    title={\explorelabel\ \theexplore},
    fonttitle=\sffamily\bfseries\large,
    coltitle=white,
    attach boxed title to top left,
    boxed title style={
      sharp corners,
      colback=CIEExploreGreen,
      colframe=CIEExploreGreen,
      boxrule=0pt,
      left=10pt,
      right=10pt,
      top=5pt,
      bottom=5pt
    }
  ]
  \ifstrempty{#1}{}{
    {\sffamily\bfseries\color{CIEExploreGreen}#1\par}
    \smallskip
  }
  \ignorespaces
}{
  \end{tcolorbox}
}

\newcounter{exercise}[chapter]
\renewcommand{\theexercise}{\thechapter\Alph{exercise}}

\NewDocumentEnvironment{exercise}{O{}}{
  \Needspace{8\baselineskip}
  \refstepcounter{exercise}
  \def\ciemath@solutionbreak{\tcblower}
  \begin{tcolorbox}[
    enhanced,
    breakable,
    sharp corners,
    frame hidden,
    colback=white,
    colupper=CIEInk,
    collower=CIETeal,
    segmentation hidden,
    middle=0pt,
    before lower={\ciemath@exerciseenumerates},
    boxrule=0pt,
    boxsep=0pt,
    left=0pt,
    right=0pt,
    top=12pt,
    bottom=0pt,
    before skip=1.45\baselineskip,
    after skip=1.0\baselineskip,
    borderline north={0.7pt}{0pt}{CIEExerciseOrange},
    title={\exerciselabel\ \theexercise},
    fonttitle=\sffamily\bfseries,
    coltitle=white,
    attach boxed title to top left,
    boxed title style={
      sharp corners,
      frame hidden,
      colback=CIEExerciseOrange,
      boxrule=0pt,
      boxsep=0pt,
      left=8pt,
      right=8pt,
      top=4pt,
      bottom=4pt
    }
  ]
  \ciemath@exerciseenumerates
  \ifstrempty{#1}{}{
    {\sffamily\bfseries\color{CIEInk}#1\par}
    \smallskip
  }
  \ignorespaces
}{
  \end{tcolorbox}
}

\newcounter{exampattern}[chapter]
\renewcommand{\theexampattern}{\thechapter.\arabic{exampattern}}

\NewDocumentEnvironment{exampattern}{O{}}{
  \Needspace{7\baselineskip}
  \refstepcounter{exampattern}
  \begin{tcolorbox}[
    enhanced,
    breakable,
    sharp corners,
    frame hidden,
    colback=CIEPaleTeal!42!white,
    boxrule=0pt,
    left=11pt,
    right=11pt,
    top=9pt,
    bottom=9pt,
    before skip=1.15\baselineskip,
    after skip=0.9\baselineskip,
    borderline west={2.2pt}{0pt}{CIETeal}
  ]
  \noindent
  {\sffamily\bfseries\color{CIEDarkTeal}
    \exampatternlabel\ \theexampattern}
  \ifstrempty{#1}{}{
    \par
    \smallskip
    {\sffamily\bfseries\color{CIEInk}#1}
  }
  \par
  \smallskip
  \ignorespaces
}{
  \end{tcolorbox}
}

\newcounter{pastpaper}[chapter]
\renewcommand{\thepastpaper}{\thechapter.\arabic{pastpaper}}

\NewDocumentEnvironment{pastpaper}{O{} m m}{
  \Needspace{9\baselineskip}
  \refstepcounter{pastpaper}
  \def\ciemath@solutionbreak{\tcblower}
  \begin{tcolorbox}[
    enhanced,
    breakable,
    sharp corners,
    colback=white,
    colframe=CIEHeaderInk,
    colupper=CIEInk,
    collower=CIETeal,
    segmentation hidden,
    middle=0pt,
    boxrule=0.65pt,
    left=11pt,
    right=11pt,
    top=12pt,
    bottom=10pt,
    before skip=1.4\baselineskip,
    after skip=1.0\baselineskip,
    borderline north={2.2pt}{0pt}{CIEOrange},
    title={\pastpaperlabel\ \thepastpaper},
    fonttitle=\sffamily\bfseries,
    coltitle=white,
    colbacktitle=CIEHeaderInk,
    colframe=CIEHeaderInk,
    titlerule=0pt
  ]
  \noindent
  \begin{minipage}[t]{0.72\linewidth}
    {\sffamily\bfseries\color{CIEDarkTeal}#2}
    \ifstrempty{#1}{}{
      \par
      \smallskip
      {\sffamily\bfseries\color{CIEInk}#1}
    }
  \end{minipage}
  \hfill
  \begin{minipage}[t]{0.23\linewidth}
    \raggedleft
    \colorbox{CIEPaleOrange}{
      \strut\hspace{0.45em}
      {\sffamily\bfseries\color{CIEInk}#3 \markslabel}
      \hspace{0.45em}
    }
  \end{minipage}
  \par
  \medskip
  \ignorespaces
}{
  \end{tcolorbox}
}

\newcommand{\ciemath@pastpaperitemlabel}[2]{
  \llap{
    \begin{minipage}[b]{4.0em}
      \centering
      {\sffamily\fontsize{6.3}{7.2}\selectfont
        \color{CIEInk!76}#1\par}
      \vspace{0.12em}
      {\rmfamily\bfseries\fontsize{14}{15.5}\selectfont
        \color{CIEInk}#2\par}
    \end{minipage}
    \hspace{0.9em}
  }
}

\NewDocumentEnvironment{pastpapers}{}{
  \par
  \addvspace{0.6\baselineskip}
  \begingroup
  \setlength{\parindent}{0pt}
}{
  \par
  \endgroup
  \addvspace{0.35\baselineskip}
}

\NewDocumentEnvironment{pastpaperitem}{m m}{
  \Needspace{5\baselineskip}
  \refstepcounter{pastpaper}
  \par
  \addvspace{1.1\baselineskip}
  \begingroup
  \def\ciemath@solutionbreak{}
  \setlength{\parindent}{0pt}
  \noindent
  \ciemath@pastpaperitemlabel{#1}{#2}
  \strut
  \par
  \vspace{-\baselineskip}
  \ignorespaces
}{
  \par
  \endgroup
  \addvspace{0.55\baselineskip}
}

\endinput
