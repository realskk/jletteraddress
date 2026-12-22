%%
%% Copyright (c) 2014 Shin'ya Ueoka <ibenza@i-beam.org>
%%

\NeedsTeXFormat{pLaTeX2e}
\ProvidesClass{jletteraddress}

\newif\ifjl@bookmarks
\jl@bookmarkstrue
\DeclareOption{nobookmarks}{\jl@bookmarksfalse}
\ProcessOptions\relax
\LoadClass[]{article}

\usepackage{plext,xparse}
\usepackage{xstring}
\ifx\kanjiskip\undefined\else
  \usepackage{atbegshi}
  \ifx\ucs\undefined
    \ifnum 42146=\euc"A4A2
      \AtBeginShipoutFirst{\special{pdf:tounicode EUC-UCS2}}
    \else
      \AtBeginShipoutFirst{\special{pdf:tounicode 90ms-RKSJ-UCS2}}
    \fi
  \else
    \AtBeginShipoutFirst{\special{pdf:tounicode UTF8-UCS2}}
  \fi
  \ifjl@bookmarks\usepackage[dvipdfmx]{hyperref}\fi

  %% Set a paper size for dvipdfmx
  \special{papersize=100truemm,148truemm}
\fi

%% Layouts
\setlength{\hoffset}{-1truein}
\setlength{\voffset}{-1truein}
\setlength{\oddsidemargin}{0pt}
\setlength{\evensidemargin}{0pt}
\setlength{\topmargin}{0pt}
\setlength{\topmargin}{0pt}
\setlength{\headheight}{0pt}
\setlength{\headsep}{0pt}
\setlength{\paperwidth}{100truemm}
\setlength{\paperheight}{148truemm}

\setlength{\tabcolsep}{0pt}
\setlength\tabbingsep{0pt}
\setlength{\unitlength}{1truemm} %

%% Sender macros
\def\sendername#1{\gdef\@sendername{#1}}
\def\senderpostcode#1{\gdef\@senderpostcode{#1}}
\def\senderaddressa#1{\gdef\@senderaddressa{#1}}
\def\senderaddressb#1{\gdef\@senderaddressb{#1}}


%% Accept both the original five arguments and the seven-argument variant.
\NewDocumentCommand{\addaddress}{m m m m m g g}{%
  \IfNoValueTF{#6}{%
    \jl@card{#1}{\jl@legacy{50}{#1}{#2}}{#3}{#4}{#5}%
  }{%
    \jl@card{#1}{\jl@legacy{50}{#1}{#2}\jl@legacy{40}{#3}{#4}}{#5}{#6}{#7}%
  }}
\newcommand{\jl@legacy}[3]{%
  \put(#1,120){\kanjiskip=.3zw\fontsize{27pt}{0pt}\selectfont%
    \parbox<t>[t]{90truemm}{\hfil#2\hskip1zw#3}\hfil}}

%% Family columns. Measure the printed names so that glyph macros work too.
\newcount\jl@count
\newdimen\jl@width
\newdimen\jl@x
\newdimen\jl@step
\newcommand{\addfamilyaddress}[5]{%
  \jl@card{#1}{\jl@family{#1}{#2}}{#3}{#4}{#5}}
\def\jl@measure#1#2{%
  \setbox\z@=\hbox{#1}%
  \ifdim\wd\z@>\jl@width \jl@width=\wd\z@\fi}
\def\jl@family#1#2{%
  \begingroup
  \jl@count=0
  \@for\jl@pair:=#2\do{\advance\jl@count by 1}%
  \ifnum\jl@count<1 \ClassError{jletteraddress}{Empty family list}{}\fi
  \ifnum\jl@count>5 \ClassError{jletteraddress}{Maximum five recipients}{}\fi
  \ifcase\jl@count\or
    \def\jl@size{27}\jl@step=11pt\or
    \def\jl@size{27}\jl@step=11pt\or
    \def\jl@size{26}\jl@step=10.5pt\or
    \def\jl@size{23}\jl@step=9.5pt\or
    \def\jl@size{19}\jl@step=8pt%
  \fi
  \fontsize{\jl@size pt}{0pt}\selectfont
  \kanjiskip=.4zw
  \jl@width=2.4zw
  \@for\jl@pair:=#2\do{\expandafter\jl@measure\jl@pair}%
  % Picture coordinates in mm, represented as pt for arithmetic.
  \jl@x=\jl@step
  \advance\jl@count by -1
  \multiply\jl@x by \jl@count
  \divide\jl@x by 2
  \advance\jl@x by 49pt
  \def\jl@surname{#1}%
  \@for\jl@pair:=#2\do{%
    \expandafter\jl@column\jl@pair
    \def\jl@surname{\phantom{#1}}%
    \advance\jl@x by -\jl@step}%
  \endgroup}
\def\jl@column#1#2{%
  \put(\strip@pt\jl@x,110){%
    \parbox<t>[t]{98truemm}{%
      \jl@surname\hskip .8zw%
      \hbox to \jl@width{\kanjiskip=.4zw plus 1fill\hfil#1\hfil}%
      \hskip .7zw #2}}}

\def\sendernameb#1{\gdef\@sendernameb{#1}}
\sendernameb{}
\newcommand{\jl@card}[5]{%
  \clearpage
  \ifjl@bookmarks
    \refstepcounter{section}%
    \addcontentsline{toc}{section}{#1}%
  \fi
  \noindent %
  \begin{picture}(100,148)(0,0)%
    \put(43,136){ %
      \vtop to 8truemm{\vfil\hbox{\fontsize{15pt}{0pt}\selectfont%
        \hbox to 7truemm{\hfil\StrChar{#3}{1}\hfil}%
        \hbox to 7truemm{\hfil\StrChar{#3}{2}\hfil}%
        \hbox to 7truemm{\hfil\StrChar{#3}{3}\hfil}\hskip0.4truemm
        \hbox to 6.8truemm{\hfil\StrChar{#3}{4}\hfil}%
        \hbox to 6.8truemm{\hfil\StrChar{#3}{5}\hfil}%
        \hbox to 6.8truemm{\hfil\StrChar{#3}{6}\hfil}%
        \hbox to 6.8truemm{\hfil\StrChar{#3}{7}\hfil}%
    }\vfil}}
    \put(83,120){\fontsize{15pt}{0pt}\selectfont%
        \parbox<t>[t]{100truemm}{#4}}
    \put(75,120){\fontsize{15pt}{0pt}\selectfont%
        \parbox<t>[t]{100truemm}{\hfil#5}}
    #2%
    \put(25,100){\fontsize{12pt}{0pt}\selectfont%
        \parbox<t>[t]{75truemm}{\@senderaddressa}}
    \put(19,100){\fontsize{12pt}{0pt}\selectfont%
        \parbox<t>[t]{75truemm}{\@senderaddressb}}
    \put(13,80){\kanjiskip=0.3zw\fontsize{15pt}{0pt}\selectfont%
        \parbox<t>[t]{55truemm}{\hfil\@sendername}\hfil}
    \put(7,80){\fontsize{15pt}{0pt}\selectfont%
        \parbox<t>[t]{55truemm}{\hfil\@sendernameb}\hfil}
    \put(3.5,24){ %
      \vtop to 6.5truemm{\vfil\hbox{\fontsize{12pt}{0pt}\selectfont%
        \hbox to 4truemm{\hfil\StrChar{\@senderpostcode}{1}\hfil}%
        \hbox to 4truemm{\hfil\StrChar{\@senderpostcode}{2}\hfil}%
        \hbox to 4truemm{\hfil\StrChar{\@senderpostcode}{3}\hfil}\hskip1truemm %
        \hbox to 4truemm{\hfil\StrChar{\@senderpostcode}{4}\hfil}%
        \hbox to 4truemm{\hfil\StrChar{\@senderpostcode}{5}\hfil}%
        \hbox to 4truemm{\hfil\StrChar{\@senderpostcode}{6}\hfil}%
        \hbox to 4truemm{\hfil\StrChar{\@senderpostcode}{7}\hfil}%
    }\vfil}}
  \end{picture} %
}

