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

% Defaults (11pt, two-sided) that the document options can change. article
% processes its options in declaration order, not in the given order, so
% passing both twoside and oneside would always give twoside.
\newcommand{\cxdoc@size}{11pt}
\newcommand{\cxdoc@sides}{twoside}
\DeclareOption{10pt}{\renewcommand{\cxdoc@size}{10pt}}
\DeclareOption{11pt}{\renewcommand{\cxdoc@size}{11pt}}
\DeclareOption{12pt}{\renewcommand{\cxdoc@size}{12pt}}
\DeclareOption{oneside}{\renewcommand{\cxdoc@sides}{oneside}}
\DeclareOption{twoside}{\renewcommand{\cxdoc@sides}{twoside}}

% Pass other options to the base class (e.g. draft, titlepage)
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

% Load base class
\LoadClass[a4paper,\cxdoc@size,\cxdoc@sides]{article}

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

% Inner and outer positions: mirrored on odd/even pages when two-sided, left
% and right otherwise (fancyhdr warns about E positions in one-sided mode)
\if@twoside
        \newcommand{\cxdoc@inner}{LO, RE}
        \newcommand{\cxdoc@outer}{RO, LE}
\else
        \newcommand{\cxdoc@inner}{L}
        \newcommand{\cxdoc@outer}{R}
\fi

% Header:
%% Inner: Project
%% Outer: Document ID Version
\fancyhead[\cxdoc@inner]{\@project}
\fancyhead[\cxdoc@outer]{\cxdoc@idversion}

% Footer:
%% Inner: Document title
%% Outer: pagination
\fancyfoot[\cxdoc@inner]{\cxdoc@title}
\fancyfoot[\cxdoc@outer]{Page {\thepage} of \cxdoc@totalpages}

% Total pages: the last page before the back cover, saved in the .aux file by
% \makebackcover, or LastPage if there is no back cover
\newcommand{\cxdoc@lastshipped}{0}
\AddToHook{shipout/before}{\xdef\cxdoc@lastshipped{\the\c@page}}
\newcommand{\cxdoc@totalpages}{%
        \ifdefined\cxdoc@lastpage
                \cxdoc@lastpage
        \else
                \pageref*{LastPage}%
        \fi
}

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

% \cxdoc@warnempty{<macro>}{<command>}: warn if a field the cover needs to
% identify the document is empty (a warning, never an error)
\newcommand{\cxdoc@warnempty}[2]{%
        \ifdefempty{#1}{%
                \ClassWarning{cxdoc}{No #2 given; the cover will not show
                        it}%
        }{}%
}

\newcommand{\makecover}{
        \cxdoc@warnempty{\cxdoc@title}{\string\title}
        \cxdoc@warnempty{\@docid}{\string\docid}
        \cxdoc@warnempty{\@docversion}{\string\docversion}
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
        % Two-sided: blank back of the cover, so page 1 is a right-hand page
        \if@twoside\cxdoc@blankpage\fi
        \setcounter{page}{1}
}

% Empty page with no header or footer
\newcommand{\cxdoc@blankpage}{%
        \null
        \thispagestyle{empty}%
        \clearpage
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Contact block
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% The contact details (\contact) as normal, left-aligned text, typeset where
% it is called (e.g. at the end of a two-column document). Prints nothing if
% \contact is empty.
\newcommand{\makecontact}{%
        \ifdefempty{\@contact}{}{%
                \begin{flushleft}
                        \noindent\rule{\linewidth}{0.5pt}
                        \@contact
                \end{flushleft}%
        }%
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Backcover page
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% \makebackcover[<text>]: the optional text (e.g. a license or legal notice)
% goes under the metadata
\newcommand{\makebackcover}[1][]{%
        \clearpage
        % The back cover is not counted in the footer page total
        \immediate\write\@auxout{%
                \gdef\string\cxdoc@lastpage{\cxdoc@lastshipped}}%
        % Two-sided: the back cover goes on a left-hand (even) page
        \if@twoside\ifodd\c@page\cxdoc@blankpage\fi\fi
        \thispagestyle{coverpage}
        \sffamily
        \null
        \vfill
        \begin{center}
                \rule{0.6\textwidth}{0.5pt}\par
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
                \ifblank{#1}{}{%
                        \vspace{0.4cm}%
                        {\footnotesize #1\par}%
                }
        \end{center}
        \vspace{1cm}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Endload
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Load hyperref near the end of the class to avoid package conflicts.
% pdfusetitle fills the PDF title and author from \title and \author.
\RequirePackage[hidelinks, pdfusetitle]{hyperref}

\endinput
