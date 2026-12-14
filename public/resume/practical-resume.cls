\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{practical-resume}[2020/07/01 Practical Résumé Class]
\LoadClass[8pt]{article}
\pagenumbering{arabic} %page numbering

% Standards
\RequirePackage{xunicode}
\RequirePackage[top=.5in, bottom=.5in, left=.5in, right=.5in]{geometry}
\RequirePackage{xltxtra}
\RequirePackage{fontspec}
\RequirePackage{ifmtarg} 
\RequirePackage{csquotes}
\RequirePackage{listings}
\RequirePackage{enumitem}
\RequirePackage{multicol} %for multiple columns

% Personalized colors
\RequirePackage[svgnames,dvipsnames]{xcolor}
\definecolor{linkpink}{HTML}{E91E63} % A nice pink (material pink 500)
\definecolor{linkgreen}{HTML}{388E3C}% Define a nice green color for email links
\definecolor{transp50}{gray}{0.5}

% Refs
\RequirePackage[ %(email, website)
    colorlinks=true,
    linkcolor=linkpink,
    urlcolor=linkpink,
    citecolor=linkpink
]{hyperref} 


% Footer
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
%center footnote
\fancyfoot[C]{
    \textcolor{transp50}{\sffamily\addfontfeature{LetterSpace=20}\selectfont\MakeUppercase\foot}
}

% Page counting
\RequirePackage{pageslts}
\pagenumbering{arabic} % Make sure to use the pagenumbering from pageslts
%\fancyfoot[R]{
%  \sffamily\small\MakeUppercase{Page} \thepage/\hypersetup{hidelinks}%\pageref{LastPages}%
%}

% Name Section
\DeclareTextFontCommand{\namefont}{\sffamily\addfontfeature{LetterSpace=15}\fontsize{20}{50}\selectfont}
\newcommand*{\namehead}{
	\centering\namefont{
		\MakeUppercase\name}
	\par
	\vspace{0em}
	}

% Address Section
\newcommand{\addressstyle}{%
  \centering\sffamily\addfontfeature{LetterSpace=15}\fontsize{10}{12}\selectfont
}

% Define the address environment with 2 columns (Address LEFT, Contact RIGHT)
\newenvironment{address}[4]{% <-- takes 4 arguments
  \addressstyle
  \begin{multicols}{2} % Start two-column layout
  \columnsep=-0.5em % Adjust space between columns

  % LEFT column — Mailing Address
  \raggedright
    {\rmfamily\mdseries\addfontfeature{LetterSpace=0}\fontsize{15}{11}\selectfont #1\par}

  \columnbreak % Break to second column

  % RIGHT column — Last updated, Email, Website
  \raggedright % Align all on the left in this column

  \noindent
  \textbf{Email:}~\href{mailto:#2}{#2} \par \par
  \vspace{0.1em}
  \noindent
  \textbf{Website:}~\href{#3}{#3} \par
	\noindent
  
  \end{multicols} \vspace{-1em}
}


% Section Headings

\DeclareTextFontCommand{\headingfont}{\sffamily\bfseries\addfontfeature{LetterSpace=5}\fontsize{8}{10}\selectfont} 
\newenvironment*{sectionheadingtop}[1]{
	\vspace{-0.5em}
	\raggedright\hrulefill\par
	\headingfont{\textbf{\MakeUppercase{#1}}}
	\vspace{-1em}
	\newline\par
}

\DeclareTextFontCommand{\headingfont}{\sffamily\bfseries\addfontfeature{LetterSpace=5}\fontsize{8}{10}\selectfont} 
\newenvironment*{sectionheading}[1]{
	\vspace{-0.8em}
	\raggedright\hrulefill\par
	\vspace{-0.25em}
	\headingfont{\textbf{\MakeUppercase{#1}}}
	\vspace{-0.8em}
	\newline\par
}



% Company Name, Location, Dates
\makeatletter
	\newenvironment*{organization}[3]{
		\vspace*{0em}
		\raggedright
		{\Large #1{\@ifmtarg{#2}{}{,}}} 
		#2
		\hfill {#3}
		\par
		\vspace{-0.25em}
	}
\makeatother

\makeatletter
	\newenvironment*{smallorganization}[3]{
		\vspace*{0em}
		\raggedright
		{#1{\@ifmtarg{#2}{}{,}}} 
		#2
		\hfill {#3}
		\par
		\vspace{-0.25em}
	}
\makeatother


% Position and responsibilites
\usepackage{ifthen} % Add this in your preamble

\makeatletter
\newenvironment{position}[3][]{%
    \def\@position@uselisting{#1}%
    \vspace{0.4em}%
    {\@ifmtarg{#2}{\empty\vspace*{0em}}{\itshape #2}}%
    {\@ifmtarg{#3}{\empty}{#3}}%
    \ifthenelse{\equal{\@position@uselisting}{noitemize}}{}{%
        \begin{itemize}[leftmargin=2.5em, labelsep=0.3 em,itemsep=-0.2em,label=\raisebox{0.2em}{\tiny$\bullet$}]%
        \vspace{-0.5em}%
    }%
}{%
    \ifthenelse{\equal{\@position@uselisting}{noitemize}}{\vspace{0.4em}
        }{%
        \end{itemize}%
    }%
    \vspace*{0.4em}%
}
\makeatother


% Abstract
\RequirePackage{ragged2e}
\newcommand{\justifiedpar}{\justifying\setlength{\parindent}{0pt}}
\newenvironment{cvabstract}{%
    \par\vspace{0.5em}
    \hspace{0.5em}\textbf{Abstract: }%
    \justifiedpar
}{%
    \vspace{0em}%
}

% Optional: Create shorthand commands for common label types
\newcommand{\labelitem}[2]{\item[\textbf{#1:}] #2}

\usepackage{tabularx}
