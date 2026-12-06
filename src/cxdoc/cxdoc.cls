% SPDX-License-Identifier: LPPL-1.3c
%
% Document class for the CX project.
% It extends the article class with a common page layout, header and footer,
% and optional helpers for a cover page (\makecover) and a back cover
% (\makebackcover). Standard commands such as \maketitle are not redefined.
%
%% Copyright (c) 2026 Carlos Madrid
%%
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.3
%% of this license or (at your option) any later version.
%% The latest version of this license is in
%%   https://www.latex-project.org/lppl.txt
%% and version 1.3c or later is part of all distributions of LaTeX
%% version 2008 or later.
%%
%% This work has the LPPL maintenance status `maintained'.
%%
%% The Current Maintainer of this work is Carlos Madrid.
%%
%% This work consists of the cxdoc.cls file.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cxdoc}[2026/12/06 v0.2.0-rc4 CX Project document class]

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Base class and options
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Pass unknown options to the base class (e.g. draft, twoside)
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

% Load base class
\LoadClass[a4paper,11pt, twoside]{article}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Package inclusion
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Core and layout
\RequirePackage[
        top=2.5cm,
        bottom=2.5cm,
        left=2.5cm,
        right=2.5cm,
        headheight=14pt
]{geometry}

% Structure
\RequirePackage{etoolbox}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
% Pages left blank by \cleardoublepage get no header or footer
\RequirePackage{emptypage}

% Graphics
\RequirePackage{graphicx}

% Captions
\RequirePackage{caption}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Project metadata definitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% All metadata is optional: it starts empty and empty values are not printed
\newcommand{\@project}{}
\newcommand{\project}[1]{\renewcommand{\@project}{#1}}

\newcommand{\@docid}{}
\newcommand{\docid}[1]{\renewcommand{\@docid}{#1}}

\newcommand{\@docversion}{}
\newcommand{\docversion}[1]{\renewcommand{\@docversion}{#1}}

\newcommand{\@client}{}
\newcommand{\client}[1]{\renewcommand{\@client}{#1}}

\newcommand{\@logo}{}
\newcommand{\logo}[1]{\renewcommand{\@logo}{#1}}

% Contact details for the back cover; lines can be split with \\
\newcommand{\@contact}{}
\newcommand{\contact}[1]{\renewcommand{\@contact}{#1}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Title, author and date copies
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% \maketitle clears the values, so to use them we need to redefine them and make
% a hook so that other commands can reuse them

\def\cxdoc@title{}
\def\cxdoc@author{}
\def\cxdoc@date{}

% This are kept for \maketitle, but the class copies them as empty values.
\let\cxdoc@notitle\@title
\let\cxdoc@noauthor\@author

\newcommand{\cxdoc@savetitle}{%
        \ifx\@title\cxdoc@notitle
                \def\cxdoc@title{}%
        \else
                \let\cxdoc@title\@title
        \fi
        \ifx\@author\cxdoc@noauthor
                \def\cxdoc@author{}%
        \else
                \let\cxdoc@author\@author
        \fi
        \let\cxdoc@date\@date
}

% "<ID> <version>", without the space when one of them is empty
\newcommand{\cxdoc@idversion}{%
        \@docid
        \ifboolexpr{test {\ifdefempty{\@docid}}
                or test {\ifdefempty{\@docversion}}}{}{\ }%
        \@docversion
}

% \cxdoc@coverrow{<label>}{<macro>}: cover table row, only if not empty
\newcommand{\cxdoc@coverrow}[2]{%
        \ifdefempty{#2}{}{\textbf{#1:} & #2 \\}%
}

\AddToHook{begindocument/end}{\cxdoc@savetitle}
\AddToHook{cmd/maketitle/before}{\cxdoc@savetitle}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Headers and footers
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\pagestyle{fancy}
\fancyhf{} % Clear default header and footer

% Header:
%% L: Project
%% R: Document ID Version
\fancyhead[LO, RE]{\@project}
\fancyhead[RO, LE]{\cxdoc@idversion}

% Footer:
%% L: Document title
%% R: pagination
\fancyfoot[LO, RE]{\cxdoc@title}
\fancyfoot[RO, LE]{Page {\thepage} of \pageref*{LastPage}}

\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0.4pt}

% The plain style (used by \maketitle and other first pages) gets the same
% header and footer instead of only the page number
\fancypagestyle{plain}[fancy]{}

% Clean style without headers/footers for cover and back cover pages
\fancypagestyle{coverpage}{
        \fancyhf{}
        \renewcommand{\headrulewidth}{0pt}
        \renewcommand{\footrulewidth}{0pt}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Cover page
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\newcommand{\makecover}{
        \begin{titlepage}
                \thispagestyle{coverpage}
                \sffamily

                \begin{flushright}
                        \ifdefempty{\@logo}{}{%
                                \includegraphics[height=1.8cm]{\@logo}%
                        }
                \end{flushright}

                \vspace{2cm}

                \ifdefempty{\@project}{}{%
                        {\large\bfseries\@project\par}%
                        \vspace{0.5cm}%
                }
                {\Huge\bfseries\cxdoc@title\par}
                \vspace{0.4cm}
                \noindent\rule{\textwidth}{1.5pt}

                \vfill

                % Metadata summary block on the cover page
                \begin{tabular}{@{}ll@{}}
                        \cxdoc@coverrow{Document ID}{\@docid}
                        \cxdoc@coverrow{Version}{\@docversion}
                        \cxdoc@coverrow{Client}{\@client}
                        \cxdoc@coverrow{Author}{\cxdoc@author}
                        \cxdoc@coverrow{Date}{\cxdoc@date}
                \end{tabular}

                \vspace{1cm}
        \end{titlepage}
        \setcounter{page}{1}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Backcover page
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Contact block: the back cover details, typeset where it is called, with no
% page break, page style or positioning (e.g. at the end of a two-column
% document). Prints nothing if all the details are empty.
\newcommand{\makecontact}{%
        \ifboolexpr{test {\ifdefempty{\@project}}
                and test {\ifdefempty{\@docid}}
                and test {\ifdefempty{\@docversion}}
                and test {\ifdefempty{\@client}}
                and test {\ifdefempty{\cxdoc@date}}
                and test {\ifdefempty{\@contact}}}{}{\cxdoc@contact}%
}

\newcommand{\cxdoc@contact}{%
        \begin{center}
                \sffamily
                \rule{0.6\linewidth}{0.5pt}\par
                \vspace{0.4cm}
                \ifdefempty{\@project}{}{%
                        {\small\bfseries\@project\par}%
                        \vspace{0.2cm}%
                }
                \ifboolexpr{test {\ifdefempty{\@docid}}
                        and test {\ifdefempty{\@docversion}}
                        and test {\ifdefempty{\@client}}}{}{%
                        {\footnotesize
                                \cxdoc@idversion
                                \ifboolexpr{(test {\ifdefempty{\@docid}}
                                        and test {\ifdefempty{\@docversion}})
                                        or test {\ifdefempty{\@client}}}%
                                        {}{\ | }%
                                \@client\par}%
                        \vspace{0.2cm}%
                }
                \ifdefempty{\cxdoc@date}{}{%
                        {\footnotesize \cxdoc@date\par}%
                }
                \ifdefempty{\@contact}{}{%
                        \vspace{0.4cm}%
                        {\footnotesize\@contact\par}%
                }
        \end{center}
}

\newcommand{\makebackcover}{%
        \clearpage
        \thispagestyle{coverpage}
        \null
        \vfill
        \makecontact
        \vspace{1cm}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Endload
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Load hyperref near the end of the class to avoid package conflicts.
% pdfusetitle fills the PDF title and author from \title and \author.
\RequirePackage[hidelinks, pdfusetitle]{hyperref}

\endinput
