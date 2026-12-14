% PPGEM/PUCPR dissertation and thesis class.
% Author: William Schineider Rabelo (v0.0.1).
% Revised implementation: digital, single-sided layout.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ppgem}[2026/12/14 v0.1.1 PPGEM digital thesis class]

% 1. Class options and dependencies
\newif\ifppgem@pdfa
\ppgem@pdfatrue
\newif\ifppgem@exactfont
\newif\ifppgem@logo
\DeclareOption{pdfa}{\ppgem@pdfatrue}
\DeclareOption{nopdfa}{\ppgem@pdfafalse}
\DeclareOption{exactfont}{\ppgem@exactfonttrue}
\DeclareOption{coverlogo}{\ppgem@logotrue}
\DeclareOption{oneside}{}
\DeclareOption{openany}{}
\DeclareOption{a4paper}{}
\DeclareOption{12pt}{}
\DeclareOption*{\ClassWarningNoLine{ppgem}{Unsupported option `\CurrentOption' ignored}}
\ProcessOptions\relax
\LoadClass[12pt,a4paper,oneside,openany]{book}
\RequirePackage{iftex,ifthen,etoolbox}
\RequirePackage[english,brazil]{babel}
\RequirePackage{amsmath}
\ifppgem@exactfont
  \ifPDFTeX
    \ClassError{ppgem}{exactfont requires LuaLaTeX or XeLaTeX}{Use a Unicode engine and install Times New Roman locally.}
  \else
    \RequirePackage{fontspec}
    \setmainfont{Times New Roman}
    \RequirePackage{newtxmath}
  \fi
\else
  % Preserve the original portable Times-like font; it is not genuine TNR.
  \RequirePackage[T1]{fontenc}
  \RequirePackage{newtxtext,newtxmath}
\fi
\RequirePackage{geometry,setspace,indentfirst}
\RequirePackage{graphicx,xcolor,adjustbox}
\RequirePackage{lipsum,enumitem}
\RequirePackage{caption,subcaption}
\RequirePackage[bottom]{footmisc}
\RequirePackage{footnote}
\RequirePackage{algorithm,algpseudocode,listings}
\RequirePackage{tikz}
\usetikzlibrary{shapes.geometric,arrows.meta}
\RequirePackage{titlesec,fancyhdr}
\PassOptionsToPackage{hypertexnames=false,bookmarksnumbered=true}{hyperref}
\ifppgem@pdfa
  \RequirePackage[a-2b,mathxmp]{pdfx}
\else
  \RequirePackage{hyperref}
\fi
\RequirePackage{bookmark,pdfpages}
\RequirePackage[noforwardlinks]{acronym}
\RequirePackage[alf,no-abnt-option-file,bibleftalign,abnt-etal-list=0,abnt-and-type=e,abnt-emphasize=bf]{abntex2cite}
% The legacy BibTeX style supports mixed-case parenthetical names.
\AtBeginDocument{\citeoption{ppgem-author-date}}
% Use the small, collision-free companion database for all BibTeX calls.
\let\ppgem@originalbibliography\bibliography
\renewcommand{\bibliography}[1]{\ppgem@originalbibliography{ppgem-options,#1}}

\hypersetup{hidelinks}
\ifppgem@pdfa\else
  \AtBeginDocument{\hypersetup{pdftitle={\@title},pdfauthor={\@author}}}
\fi

% 2. Institutional geometry and user-authorized digital footer.
\geometry{a4paper,left=3cm,right=2cm,top=3cm,bottom=2cm,
  headheight=15pt,headsep=0pt,footskip=1cm}
\setlength{\parindent}{1.25cm}
\setlength{\parskip}{0pt}
\AtBeginDocument{\onehalfspacing}
\newif\ifppgem@pretextual
\ppgem@pretextualtrue
\newcommand{\setfancyhf}{%
  \fancyhf{}%
  \fancyfoot[R]{\normalfont\footnotesize\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \ifppgem@pretextual\else
    \fancyfoot[R]{\normalfont\footnotesize\thepage}%
  \fi
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{empty}

% 3. Public metadata interface (legacy names retained).
\def\@idioma{pt-br}
\newcommand{\idioma}[1]{%
  \ifstrequal{#1}{pt-br}{\gdef\@idioma{pt-br}}{%
    \ifstrequal{#1}{en-us}{\gdef\@idioma{en-us}}{%
      \ClassError{ppgem}{Unknown language `#1'}{Use pt-br or en-us.}}}}
\newcommand{\ppgem@ifpt}[2]{\ifdefstring{\@idioma}{pt-br}{#1}{#2}}
\def\@universidade{Pontifícia Universidade Católica do Paraná}
\def\@university{Pontifical Catholic University of Paraná}
\def\@programa{Programa de Pós-Graduação em Engenharia Mecânica}
\def\@program{Graduate Program in Mechanical Engineering}
\def\@escola{Escola Politécnica}
\def\@school{Polytechnic School}
\def\@cidade{Curitiba}
\def\@ano{\number\year}
\def\@mes{}
\def\@month{}
\def\@orientador{}
\def\@coorientador{}
\def\@coorientadorUniversidade{}
\newcommand{\universidade}[1]{\gdef\@universidade{#1}}
\newcommand{\university}[1]{\gdef\@university{#1}}
\newcommand{\programa}[1]{\gdef\@programa{#1}}
\newcommand{\program}[1]{\gdef\@program{#1}}
\newcommand{\escola}[1]{\gdef\@escola{#1}}
\newcommand{\school}[1]{\gdef\@school{#1}}
\newcommand{\cidade}[1]{\gdef\@cidade{#1}}
\newcommand{\ano}[1]{\gdef\@ano{#1}}
\newcommand{\mes}[1]{\gdef\@mes{#1}}
\newcommand{\ppgemmonth}[1]{\gdef\@month{#1}}
% Legacy \month{...} is accepted in the preamble; restore TeX's primitive
% at document start. Prefer \ppgemmonth in new documents.
\let\ppgem@texmonth\month
\def\month#1{\ppgemmonth{#1}}
\AtBeginDocument{\let\month\ppgem@texmonth}
\newcommand{\orientador}[1]{\gdef\@orientador{#1}}
\newcommand{\coorientador}[1]{\gdef\@coorientador{#1}}
\newcommand{\coorientadorUniversidade}[1]{\gdef\@coorientadorUniversidade{#1}}
\def\@doctype{msc}
\newcommand{\tipodocumento}[1]{%
  \ifboolexpr{test {\ifstrequal{#1}{msc}} or test {\ifstrequal{#1}{phd}}
    or test {\ifstrequal{#1}{pdm}} or test {\ifstrequal{#1}{pdd}}}
    {\gdef\@doctype{#1}}{\ClassError{ppgem}{Unknown document type `#1'}{Use msc, phd, pdm or pdd.}}}
\newcommand{\ppgem@degree}{%
  \ifboolexpr{test {\ifdefstring{\@doctype}{msc}} or test {\ifdefstring{\@doctype}{pdm}}}
    {\ppgem@ifpt{Mestre}{Master}}{\ppgem@ifpt{Doutor}{PhD}}}
\newcommand{\ppgem@type}{%
  \ifdefstring{\@doctype}{msc}{\ppgem@ifpt{Dissertação de Mestrado}{Master's Thesis}}{%
  \ifdefstring{\@doctype}{phd}{\ppgem@ifpt{Tese de Doutorado}{PhD Dissertation}}{%
  \ifdefstring{\@doctype}{pdm}{\ppgem@ifpt{Projeto de Dissertação}{Master's Thesis Project}}%
    {\ppgem@ifpt{Projeto de Tese}{PhD Dissertation Project}}}}}
\newcommand{\ppgem@majorfield}{\ppgem@ifpt{Engenharia e Ciências Térmicas}{Thermal Science and Engineering}}
\newcommand{\majorfield}[1]{\gdef\ppgem@majorfield{#1}}
\newcommand{\ppgem@labels}{%
  \ppgem@ifpt{%
    \selectlanguage{brazil}%
    \renewcommand{\contentsname}{Sumário}%
    \renewcommand{\listfigurename}{Lista de Figuras}%
    \renewcommand{\listtablename}{Lista de Tabelas}%
    \renewcommand{\quadroname}{Quadro}%
    \renewcommand{\listquadroname}{Lista de Quadros}%
    \floatname{algorithm}{Algoritmo}%
    \renewcommand{\listalgorithmname}{Lista de Algoritmos}%
    \renewcommand{\lstlistingname}{Código}%
    \renewcommand{\lstlistlistingname}{Lista de Códigos-fonte}%
    \def\listacronymname{Lista de Abreviaturas e Siglas}%
    \def\listsymbolsname{Lista de Símbolos}%
    \renewcommand{\bibname}{Referências}%
    \def\ppgem@appendixname{Apêndice}%
    \def\ppgem@annexname{Anexo}%
    \def\ppgem@glossaryname{Glossário}%
    \def\acknowledgmentsname{Agradecimentos}%
  }{%
    \selectlanguage{english}%
    \renewcommand{\quadroname}{Chart}%
    \renewcommand{\listquadroname}{List of Charts}%
    \floatname{algorithm}{Algorithm}%
    \renewcommand{\listalgorithmname}{List of Algorithms}%
    \renewcommand{\lstlistingname}{Code}%
    \renewcommand{\lstlistlistingname}{List of Codes}%
    \def\listacronymname{List of Abbreviations and Acronyms}%
    \def\listsymbolsname{List of Symbols}%
    \renewcommand{\bibname}{References}%
    \def\ppgem@appendixname{Appendix}%
    \def\ppgem@annexname{Annex}%
    \def\ppgem@glossaryname{Glossary}%
    \def\acknowledgmentsname{Acknowledgements}%
  }%
}
\AtBeginDocument{\ppgem@labels}

% 4. Headings and paragraph-level lists (guide sections 2.4 and 2.5).
\titleformat{\chapter}[hang]{\normalfont\normalsize\bfseries}{\thechapter}{1em}{\MakeUppercase}
\titleformat{name=\chapter,numberless}[display]{\normalfont\normalsize\bfseries\filcenter}{}{0pt}{\MakeUppercase}
\titleformat{\section}[hang]{\normalfont\normalsize}{\thesection}{1em}{\MakeUppercase}
\titleformat{\subsection}[hang]{\normalfont\normalsize\bfseries}{\thesubsection}{1em}{}
\titleformat{\subsubsection}[hang]{\normalfont\normalsize}{\thesubsubsection}{1em}{}
\titleformat{\paragraph}[hang]{\normalfont\normalsize}{\theparagraph}{1em}{}
\titlespacing{\chapter}{0pt}{0pt}{1.5\baselineskip}
\titlespacing{name=\chapter,numberless}{0pt}{0pt}{1.5\baselineskip}
\titlespacing{\section}{0pt}{\baselineskip}{\baselineskip}
\titlespacing{\subsection}{0pt}{\baselineskip}{\baselineskip}
\titlespacing{\subsubsection}{0pt}{\baselineskip}{\baselineskip}
\titlespacing{\paragraph}{0pt}{\baselineskip}{\baselineskip}
\setcounter{secnumdepth}{4}
\setcounter{tocdepth}{4}
\setlist[enumerate,1]{label=\alph*),labelindent=1.25cm,labelsep=.5em,leftmargin=*,itemsep=0pt}
\setlist[enumerate,2]{label=--,leftmargin=*,itemsep=0pt}
\setlist[itemize]{label=--,labelindent=1.25cm,leftmargin=*,itemsep=0pt}

% 5. Floats, captions, quotations and footnotes.
\counterwithout{figure}{chapter}
\counterwithout{table}{chapter}
\floatstyle{plaintop}
\newfloat{quadro}{tbp}{los}
\floatname{quadro}{Quadro}
\newcommand{\quadroname}{Quadro}
\newcommand{\listquadroname}{Lista de Quadros}
\renewcommand{\fnum@quadro}{\quadroname\nobreakspace\thequadro}
\newcommand{\listofquadros}{\chapter*{\listquadroname}\@starttoc{los}}
\DeclareCaptionFont{fonteDez}{\fontsize{10}{12}\selectfont\setstretch{1}}
\DeclareCaptionLabelSeparator{ppgemdash}{\space\textendash\space}
\captionsetup{font=fonteDez,labelfont=normalfont,labelsep=ppgemdash,
  position=top,singlelinecheck=false,justification=centering,skip=6pt}
% Call after the illustration/table; the author supplies the real attribution.
\newcommand{\fonte}[1]{\par\smallskip{\centering\setstretch{1}\fontsize{10}{12}\selectfont
  \ppgem@ifpt{Fonte:}{Source:} #1\par}}
\newenvironment{longcitation}{%
  \begin{list}{}{\setlength{\leftmargin}{4cm}\setlength{\rightmargin}{0pt}%
  \setlength{\topsep}{1.5cm}\setlength{\parsep}{0pt}\setlength{\partopsep}{0pt}}%
  \item\relax\normalfont\fontsize{10}{12}\selectfont\setstretch{1}}{\end{list}}
\renewcommand{\footnotesize}{\@setfontsize\footnotesize{10}{12}}
\setlength{\footnotesep}{12pt}

% 6. Front matter: page counting and optional file handling.
\newcommand{\ppgem@cityyear}{\MakeUppercase{\@cidade}\par\@ano\par}
% Keep institutional metadata in normal case without acronyms.
% Apply uppercase and append abbreviations only in the two page headings.
\newcommand{\ppgem@institutionheading}{%
  {\centering\bfseries
    \ppgem@ifpt{%
      \MakeUppercase{\@universidade} – PUCPR\par
      \MakeUppercase{\@escola}\par
      \MakeUppercase{\@programa} – PPGEM\par
    }{%
      \MakeUppercase{\@university} – PUCPR\par
      \MakeUppercase{\@school}\par
      \MakeUppercase{\@program} – PPGEM\par
    }%
  }%
}
\renewcommand{\maketitle}{%
  \clearpage\thispagestyle{empty}%
  \begingroup\centering\normalfont\normalsize\bfseries\onehalfspacing
  \ifppgem@logo
    \IfFileExists{template/PUCPR_logo_2.jpg}{\includegraphics[height=2cm]{template/PUCPR_logo_2.jpg}\par\medskip}{}%
  \fi
  \ppgem@institutionheading
  \vfill\MakeUppercase{\@author}\par
  \vfill\MakeUppercase{\@title}\par
  \vfill\vfill\ppgem@cityyear
  \endgroup\clearpage
}
\newcommand{\backcover}{%
  \clearpage\thispagestyle{empty}%
  \begingroup\centering\normalfont\normalsize\onehalfspacing
  \ppgem@institutionheading\vfill
  {\bfseries\MakeUppercase{\@author}\par}\vfill
  {\bfseries\MakeUppercase{\@title}\par}\vspace{2cm}
  \noindent\hfill\begin{minipage}{.55\textwidth}\setstretch{1}\normalfont\normalsize
    \ppgem@ifpt{\ppgem@type{} apresentada ao \@programa{} da \@universidade{}
      como requisito parcial para obtenção do título de \ppgem@degree{} em Engenharia Mecânica.\par
      \medskip Área de Concentração: \ppgem@majorfield\par\medskip Orientador: \@orientador\par
      \ifdefempty{\@coorientador}{}{Coorientador: \@coorientador\par}}
    {\ppgem@type{} presented to the \@program{} at the \@university{}
      as a partial requirement for the degree of \ppgem@degree{} in Mechanical Engineering.\par
      \medskip \textbf{Major Field:} \ppgem@majorfield\par\medskip \textbf{Supervisor:} \@orientador\par
      \ifdefempty{\@coorientador}{}{\textbf{Co-supervisor:} \@coorientador\par}}%
  \end{minipage}\par\vfill\vfill
  {\bfseries\ppgem@cityyear}
  \endgroup\clearpage
}
\def\@pathfichacatalografica{catalogacao.pdf}
\def\@pathdeclaracaoconclusao{declaracao_defesa.pdf}
\newcommand{\pathfichacatalografica}[1]{\gdef\@pathfichacatalografica{#1}}
\newcommand{\pathdeclaracaoconclusao}[1]{\gdef\@pathdeclaracaoconclusao{#1}}
\newcommand{\ppgem@placeholder}[1]{\clearpage\thispagestyle{empty}\null\vfill\begin{center}#1\end{center}\vfill\null\clearpage}
% Official sheets are imported without floats; preserve their own page design.
\newcommand{\ppgem@officialsheet}[2]{%
  \ifdefstring{#1}{NONE}{\ppgem@placeholder{#2}}{%
    \IfFileExists{#1}{\includepdf[pages=1,pagecommand={\thispagestyle{empty}}]{#1}}{%
      \IfFileExists{#1.pdf}{\includepdf[pages=1,pagecommand={\thispagestyle{empty}}]{#1.pdf}}{%
        \ClassWarningNoLine{ppgem}{Official sheet missing: #1}%
        \ppgem@placeholder{#2}}}}}
\newcommand{\fichacatalografica}{%
  \ppgem@officialsheet{\@pathfichacatalografica}{Espaço dedicado para a ficha catalográfica. Não alterar.}%
  % The catalog sheet is not counted (guide section 3.3.1).
  \addtocounter{page}{-1}%
}
\newcommand{\paginadeclaracaoconclusao}{%
  \ppgem@officialsheet{\@pathdeclaracaoconclusao}{Espaço dedicado para a declaração de conclusão emitida pelo programa. Não alterar.}}
\newcommand{\ppgem@optionalchapter}[2]{%
  \IfFileExists{#2.tex}{\chapter*{#1}\input{#2}\clearpage}{}}
\newcommand{\dedicationpage}{%
  \IfFileExists{frontmatter/dedication.tex}{\clearpage\thispagestyle{empty}\null\vfill
    \begin{flushright}\input{frontmatter/dedication}\end{flushright}\clearpage}{}}
\newcommand{\acknowledgments}{\ppgem@optionalchapter{\acknowledgmentsname}{frontmatter/agradecimentos}}
\newcommand{\citationpage}{%
  \IfFileExists{frontmatter/citation.tex}{\clearpage\thispagestyle{empty}\null\vfill
    \noindent\hfill\begin{minipage}{\dimexpr\textwidth-7.5cm\relax}\raggedleft
    \input{frontmatter/citation}\end{minipage}\par\clearpage}{}}
\newcommand{\acronyms}{\ppgem@optionalchapter{\listacronymname}{frontmatter/glossary}}
\newcommand{\symbolslist}{\ppgem@optionalchapter{\listsymbolsname}{frontmatter/symbols}}
\newenvironment{simbolos}{\begin{singlespace}\begin{description}\setlength{\itemsep}{0pt}\setlength{\parsep}{0pt}}{\end{description}\end{singlespace}}
\newcommand{\ppgem@abstractstart}[2]{%
  \clearpage\thispagestyle{empty}\selectlanguage{#2}\setstretch{1}\setlength{\parindent}{0pt}%
  \noindent{\centering\bfseries #1\par}\vspace{1.5cm}\noindent\ignorespaces}
\newenvironment{abstract}{\ppgem@abstractstart{ABSTRACT}{english}}{\par}
\newenvironment{resumo}{\ppgem@abstractstart{RESUMO}{brazil}}{\par}
\newcommand{\palavraschave}[1]{\par\vspace{1.5cm}\noindent\textbf{Palavras-chave:} #1\par}
\newcommand{\keywords}[1]{\par\vspace{1.5cm}\noindent\textbf{Keywords:} #1\par}
\newcommand{\abstractpage}{%
  \IfFileExists{frontmatter/resumo.tex}{\input{frontmatter/resumo}\clearpage}{\ClassWarningNoLine{ppgem}{Portuguese abstract missing}}%
  \IfFileExists{frontmatter/abstract.tex}{\input{frontmatter/abstract}\clearpage}{\ClassWarningNoLine{ppgem}{English abstract missing}}%
  \ppgem@labels
}

% 7. Lists and table of contents. Retain legacy conditional-list commands.
\RequirePackage[figure,table,quadro,algorithm,lstlisting]{totalcount}
\newcommand{\conditionalLoFigures}{\iftotalfigures\listoffigures\clearpage\fi}
\newcommand{\conditionalLoTables}{\iftotaltables\listoftables\clearpage\fi}
\newcommand{\conditionalLoQuadros}{\iftotalquadros\listofquadros\clearpage\fi}
\renewcommand{\listofalgorithms}{\chapter*{\listalgorithmname}\@starttoc{loa}}
\newcommand{\conditionalLoAlgoritmos}{\iftotalalgorithms\listofalgorithms\clearpage\fi}
\newcommand{\conditionalLoCodigos}{\iftotallstlistings\lstlistoflistings\clearpage\fi}
\newcommand{\ppgem@floatlist}[4]{\begingroup\def\numberline##1{\hb@xt@#1{#2\space##1\space\textendash\hfil}}%
  \@dottedtocline{1}{0pt}{#1}{#3}{#4}\endgroup}
\renewcommand{\l@figure}[2]{\ppgem@floatlist{7em}{\figurename}{#1}{#2}}
\renewcommand{\l@table}[2]{\ppgem@floatlist{7em}{\tablename}{#1}{#2}}
\newcommand{\l@quadro}[2]{\ppgem@floatlist{7em}{\quadroname}{#1}{#2}}
\providecommand{\l@algorithm}{}
\renewcommand{\l@algorithm}[2]{\ppgem@floatlist{8em}{\fname@algorithm}{#1}{#2}}
\providecommand{\l@lstlisting}{}
\renewcommand{\l@lstlisting}[2]{\ppgem@floatlist{7em}{\lstlistingname}{#1}{#2}}
\newlength{\ppgem@tocwidth}
\setlength{\ppgem@tocwidth}{5em}
\newcommand{\ppgem@tocline}[4]{\begingroup#2\@dottedtocline{#1}{0pt}{\ppgem@tocwidth}{#3}{#4}\endgroup}
\renewcommand{\l@chapter}[2]{\ppgem@tocline{0}{\bfseries}{\MakeUppercase{#1}}{#2}}
\renewcommand{\l@section}[2]{\ppgem@tocline{1}{}{\MakeUppercase{#1}}{#2}}
\renewcommand{\l@subsection}[2]{\ppgem@tocline{2}{\bfseries}{#1}{#2}}
\renewcommand{\l@subsubsection}[2]{\ppgem@tocline{3}{}{#1}{#2}}
\renewcommand{\l@paragraph}[2]{\ppgem@tocline{4}{}{#1}{#2}}
\renewcommand{\tableofcontents}{%
  \chapter*{\contentsname}\pdfbookmark[0]{\contentsname}{ppgem.toc}%
  \begingroup\singlespacing\@starttoc{toc}\endgroup}
% Suppress only preliminary ToC entries, never float-list writes.
\let\pucpr@orig@addcontentsline\addcontentsline
\renewcommand{\addcontentsline}[3]{%
  \ifppgem@pretextual\ifstrequal{#1}{toc}{}{\pucpr@orig@addcontentsline{#1}{#2}{#3}}%
  \else\pucpr@orig@addcontentsline{#1}{#2}{#3}\fi}

\renewcommand{\frontmatter}{%
  \clearpage\ppgem@pretextualtrue\@mainmatterfalse
  \pagenumbering{arabic}\setcounter{page}{0}\pagestyle{empty}%
  \ppgem@labels\maketitle\backcover\fichacatalografica\paginadeclaracaoconclusao
  \ppgem@optionalchapter{\ppgem@ifpt{Errata}{Errata}}{frontmatter/errata}%
  \dedicationpage\acknowledgments\citationpage\abstractpage
  \conditionalLoFigures\conditionalLoTables\conditionalLoQuadros
  \conditionalLoAlgoritmos\conditionalLoCodigos\acronyms\symbolslist\tableofcontents
}
\renewcommand{\mainmatter}{%
  \clearpage\ppgem@pretextualfalse\@mainmattertrue
  \setfancyhf\pagestyle{fancy}}

% 8. Bibliography and post-textual elements.
\AfterTheBibliography{\singlespacing\normalfont\normalsize\raggedright
  \setlength{\itemsep}{\baselineskip}\setlength{\parsep}{0pt}}
\newcommand{\ppgem@bibfile}{references}
\newcommand{\ppgembibliography}[1]{\gdef\ppgem@bibfile{#1}}
\renewcommand{\backmatter}{%
  \clearpage\ppgem@pretextualfalse\@mainmatterfalse
  \phantomsection\addcontentsline{toc}{chapter}{\protect\numberline{}\bibname}%
  \bibliographystyle{abntex2-alf}\bibliography{\ppgem@bibfile}%
  \IfFileExists{backmatter/glossary.tex}{\chapter*{\ppgem@glossaryname}%
    \addcontentsline{toc}{chapter}{\protect\numberline{}\ppgem@glossaryname}%
    \input{backmatter/glossary}}{}%
  \clearpage}
\newcounter{ppgemappendix}
\newcounter{ppgemannex}
% Alphabetic identifiers continue with two letters after Z.
\ExplSyntaxOn
\cs_new:Npn \ppgem@letters #1 { \int_to_Alph:n { \value{#1} } }
\ExplSyntaxOff
\renewcommand{\theppgemappendix}{\ppgem@letters{ppgemappendix}}
\renewcommand{\theppgemannex}{\ppgem@letters{ppgemannex}}
\newcommand{\ppgem@supplement}[3]{%
  \clearpage\refstepcounter{#1}%
  \chapter*{#2 \ppgem@letters{#1} \textendash\ #3}%
  \addcontentsline{toc}{chapter}{\protect\numberline{}#2 \ppgem@letters{#1} \textendash\ #3}}
\newcommand{\appendixchapter}[1]{\ppgem@supplement{ppgemappendix}{\ppgem@appendixname}{#1}}
\newcommand{\annexchapter}[1]{\ppgem@supplement{ppgemannex}{\ppgem@annexname}{#1}}

% 9. Listings: preserve the public style name; default to black text.
\definecolor{commentsColor}{RGB}{36, 161, 156}
\definecolor{numColor}{RGB}{71, 96, 114}
\definecolor{stringColor}{RGB}{205, 63, 62}
\definecolor{kwColor}{RGB}{248, 6, 204}
\definecolor{bgCodeColor}{RGB}{255, 249, 249}

% Style of code snippets
\lstdefinestyle{codeSnippet} {
  backgroundcolor=\color{bgCodeColor},
  commentstyle=\color{commentsColor},
  keywordstyle=\color{kwColor},
  numberstyle=\tiny\color{numColor},
  stringstyle=\color{stringColor},
  basicstyle=\ttfamily\footnotesize,
  breakatwhitespace=false,
  breaklines=true,
  captionpos=b,
  keepspaces=true,
  numbers=left,
  numbersep=5pt,
  showspaces=false,
  showstringspaces=false,
  showtabs=false,
  tabsize=2
}

\lstdefinestyle{ppgemAcademicCode}{style=codeSnippet,backgroundcolor=\color{white},
  commentstyle=\color{black},keywordstyle=\bfseries,stringstyle=\color{black},
  numberstyle=\tiny\color{black},captionpos=t}
\lstset{style=ppgemAcademicCode,numberbychapter=false}
\endinput
