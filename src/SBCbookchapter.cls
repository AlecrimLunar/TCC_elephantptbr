%
% SBCbookchapter - Adaptado para o formato de Artigo da SBC
%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{SBCbookchapter}[2005/05/18 v0.1 SBC article style]

%=======================================================================
% Declaration of class options
%=======================================================================
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

%=======================================================================
% Main class inheritance and package loading
%=======================================================================
\LoadClass[12pt,a4paper,twoside]{article}
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[english,brazil]{babel}
\RequirePackage{times}
\RequirePackage{mathptmx}
\DeclareSymbolFont{cletters}{OML}{cmm}{m}{it}
\DeclareMathSymbol{\kappa}{\mathord}{cletters}{"14}
\RequirePackage{graphicx}
\RequirePackage{indentfirst}
\RequirePackage{float}
\RequirePackage{tabularx}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{xurl}
\RequirePackage[breaklinks=true, hidelinks]{hyperref}
\RequirePackage[labelfont=bf,textfont=bf]{caption}
\captionsetup[table]{position=top,skip=6pt}
\captionsetup[quadro]{position=top,skip=6pt}
\captionsetup[figure]{position=bottom,skip=6pt}
\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18, /pgf/number format/use comma}
\usepgfplotslibrary{statistics}
\RequirePackage{pgf-pie}
\RequirePackage{pdfpages}

%=======================================================================
% Page layout: margins, numbering, paragraph skips and indentation
%=======================================================================
% top margin = 10 + 10 + 15 = 35mm
\setlength{\topmargin}{10mm}
\setlength{\headheight}{10mm}
\setlength{\headsep}{15mm}
\addtolength{\topmargin}{-1in}
\setlength{\topskip}{18pt}

% bottom margin = 297 - top margin - 237 = 25mm
\setlength{\textheight}{237mm}
\setlength{\footskip}{15mm}

% left/right margin = (210 - 150) / 2 = 30mm
\setlength{\oddsidemargin}{30mm}
\setlength{\textwidth}{150mm}
\addtolength{\oddsidemargin}{-1in}
\setlength{\evensidemargin}{\oddsidemargin}

\pagestyle{empty}
\raggedbottom
\sloppy

% parskip must be a rubber length
\setlength{\parskip}{6pt}
\setlength{\parindent}{.5in}

%=======================================================================
% Font sizes and First Page elements (SBC Article Standard)
%=======================================================================
% Título: Centralizado, negrito, Times 16pt
\newcommand{\titlesize}{\fontsize{16}{20}\selectfont}
% Autores: Centralizados, 12pt
\newcommand{\authorsize}{\fontsize{12}{15}\selectfont}
% Afiliação: Centralizada, 10pt
\newcommand{\addresssize}{\fontsize{10}{12}\selectfont}
% E-mail: Courier New (\ttfamily), 10pt
\newcommand{\emailsize}{\fontsize{10}{12}\selectfont\ttfamily}
\newcommand{\sectionsize}{\fontsize{13}{17}\selectfont}
\providecommand{\captionsize}{\fontsize{10}{12}\selectfont}
\renewcommand{\captionsize}{\fontsize{10}{12}\selectfont}

\newcommand{\@address}{}
\newcommand{\address}[1]{\renewcommand{\@address}{#1}}
\newcommand{\@email}{}
\newcommand{\email}[1]{\renewcommand{\@email}{#1}}
\newcommand{\inst}[1]{\unskip$^{#1}$}
\newcommand{\nextinstitute}{\\[1ex]}

%=======================================================================
% Redefinition of \maketitle (Article Format)
%=======================================================================
\renewcommand{\maketitle}{%
	\begin{center}
		{\titlesize\bfseries\@title\par}
		\vspace{2ex}
		{\authorsize\bfseries\@author\par}
		\ifx\@address\@empty\else
			\vspace{1.5ex}
			{\addresssize\@address\par}
		\fi
		\ifx\@email\@empty\else
			\vspace{1ex}
			{\emailsize\@email\par}
		\fi
		\vspace{2ex}
	\end{center}
}

%=======================================================================
% [Re]definition of environments abstract and resumo
%=======================================================================
\renewenvironment{abstract}[1][Abstract]{%
	\itshape
	\begin{center}
	\textbf{#1}
	\end{center}
	\noindent\ignorespaces
}{%
	\par\vspace{1ex}
}

\newenvironment{resumo}{%
	\begin{abstract}[Resumo]
}{%
	\end{abstract}
}

%=======================================================================
% Section heading and numbering
%=======================================================================
\renewcommand{\section}{%
	\@startsection{section}{1}{0pt}{-12pt}{6pt}
		{\reset@font\sectionsize\bfseries\boldmath}%
}
\renewcommand{\subsection}{%
	\@startsection{subsection}{2}{0pt}{-12pt}{6pt}
		{\reset@font\normalsize\bfseries\boldmath}%
}
\renewcommand{\subsubsection}{%
	\@startsection{subsubsection}{3}{0pt}{-12pt}{6pt}
		{\reset@font\normalsize\bfseries\boldmath}%
}
\renewcommand{\thesection}{\arabic{section}}
\def\@seccntformat#1{\csname the#1\endcsname.\hspace{.5em}}

%=======================================================================
% Figure, Table, and Quadro setup (preserving original tables & quadros)
%=======================================================================
\captionsetup{
    skip=6pt,
    font=small,
    singlelinecheck=true,
    justification=centering
}

\setlength{\intextsep}{12pt}
\setlength{\textfloatsep}{12pt}
\setlength{\floatsep}{12pt}
\setlength{\@fptop}{0pt}
\setlength{\@fpsep}{12pt}
\setlength{\@fpbot}{0pt plus 1fil}

\newcommand{\fonte}[1]{%
  \vspace{-1.0em}
  {\centering{\small Fonte: #1\par}}
}

\floatstyle{plaintop}
\newfloat{quadro}{htbp}{loq}
\floatname{quadro}{Quadro}

\renewcommand{\thefigure}{\arabic{figure}}
\renewcommand{\thetable}{\arabic{table}}
\renewcommand{\thequadro}{\arabic{quadro}}

\renewcommand{\@biblabel}[1]{}
\renewcommand{\labelitemi}{---}
