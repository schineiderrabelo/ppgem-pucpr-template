% -------------------------------------------------------------------
%  @LaTeX-class-file{
%     filename        = "ppgem.cls",
%     codetable       = "ISO/ASCII",
%     keywords        = "LaTeX, PUCPR, PPGEM, Thesis, Dissertation",
%     docstring       = "Class for a PPGEM/PUCPR thesis or dissertation.",
%     version         = "v0.0.1",
%	  author          = "William Schineider Rabelo"}
% --------------------------------------------------------------------

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ppgem}[PPGEM Dissertation and Thesis Class]

% -- GENERAL SETUP --

% type
\LoadClass[12pt,a4paper,oneside]{book}

% page geometry
\RequirePackage[
  a4paper,
  left=3cm,
  right=2cm,
  bottom=2cm,
  footskip=1.5cm,
  footnotesep=1cm
]{geometry}

% número de página a 2 cm da borda superior; texto a 3 cm
\geometry{
  includehead,
  headheight=14pt,
  headsep=0.6cm,
  top=2cm
}

% export in PDF/X, PDF/A, etc...
\RequirePackage{etoolbox}
\RequirePackage{colorprofiles}
\RequirePackage[a-2b,mathxmp]{pdfx}[\today]

% lorem ipsum generator
\RequirePackage{lipsum} 

% language, font and encodings
\RequirePackage[T1]{fontenc}
\RequirePackage{newtxtext,newtxmath}

%Referências no Formato ABNT:
\RequirePackage[alf,bibjustif,abnt-etal-list=0,abnt-and-type=&]{abntex2cite}

% -- USEFUL PACKAGES --

% spacings (\onehalfsize, \doublesize)
\RequirePackage{setspace}

% indent first line of paragraph
\RequirePackage{indentfirst}

% captions
\RequirePackage{caption}
\RequirePackage{subcaption}

% footnotes
\RequirePackage{footnote}
\RequirePackage[bottom]{footmisc}

% mathematics
\RequirePackage{amsmath}

% links
\RequirePackage{hyperref}
\RequirePackage{url}

% colors
\RequirePackage{color}

% graphics
\RequirePackage{graphicx}

% algorithms
\RequirePackage{algorithm}
%\RequirePackage{algorithmic}
\usepackage{algpseudocode}


% code snippets
\RequirePackage{listings}

% plots, drawings etc...
\RequirePackage{tikz}
\usetikzlibrary{shapes.geometric, arrows.meta}

% references
%\RequirePackage[autostyle]{csquotes}
%\RequirePackage[backend=biber]{biblatex}
%\addbibresource{references.bib}

% cria float do tipo quadro
% https://www.cnltx.de/2017/04/define-new-floating-environment/
\newcounter{quadro}% the counter
\renewcommand*\thequadro{\arabic{chapter}.\arabic{quadro}}% the default format for the counter
\newcommand*\fps@quadro{tbp}% default floating options
\newcommand*\ftype@quadro{4}% float type number, needs to be a power of 2;
                            % \ftype@figure=1, \ftype@table=2
\newcommand*\ext@quadro{los}% extension of file for the list of schemes
\newcommand*\fnum@quadro{\quadroname\nobreakspace\thequadro}% used in caption
\newcommand*\quadroname{Quadro}% the name
\newcommand*\listquadroname{Lista de Quadros}% the name of the list
\newenvironment{quadro}{\@float{quadro}}{\end@float}% the environment
\newenvironment{quadro*}{\@dblfloat{quadro}}{\end@dblfloat}% the starred
% version for twocolumn documents
\newcommand*\listofquadros{% the list of schemes
	\if@twocolumn \@restonecoltrue \onecolumn \else \@restonecolfalse \fi \chapter *{\listquadroname }\@mkboth {\MakeUppercase \listquadroname }{\MakeUppercase \listquadroname }\@starttoc {\ext@quadro}\if@restonecol \twocolumn \fi
}
\let\l@quadro\l@figure % layout of list is the same as for figures
\let\l@algorithm\l@figure % layout of list is the same as for figures

% -- DEFINITIONS --

% idioma
\def\idioma#1{\gdef\@idioma{#1}}

% universidade
\def\universidade#1{\gdef\@universidade{#1}}
\def\university#1{\gdef\@university{#1}}

% programa
\def\programa#1{\gdef\@programa{#1}}
\def\program#1{\gdef\@program{#1}}

% escola
\def\escola#1{\gdef\@escola{#1}}
\def\school#1{\gdef\@school{#1}}

% cidade
\def\cidade#1{\gdef\@cidade{#1}}

% mes
\def\mes#1{\gdef\@mes{#1}}
\def\month#1{\gdef\@month{#1}}

% define tipo do Titulo (mestrado ou doutorado)
% define tb o tipo do titulo (Mestrado ou Doutorado)
% e tb o tipodocumentoextenso (Dissertação ou Tese)
% definindo campo de concentracao
\def\tipodocumento#1{
	% msc
	\ifthenelse{\equal{#1}{msc}}{
		\ifthenelse{\equal{\@idioma}{pt-br}}{
			\gdef\@tipotitulocompleto{Mestrado em Engenharia Mecânica}
			\gdef\@tipotitulo{Mestre}
			\gdef\@tipodocumentoextenso{Dissertação de Mestrado}			
		}{ %en-us
			\gdef\@tipotitulocompleto{Masters in Mechanical Engineering}
			\gdef\@tipotitulo{Master}
			\gdef\@tipodocumentoextenso{Master Thesis}
		}
	}{ 
		% phd
		\ifthenelse{\equal{#1}{phd}}{ 
			\ifthenelse{\equal{\@idioma}{pt-br}}{
				\gdef\@tipotitulocompleto{Doutorado em Engenharia Mecânica}
				\gdef\@tipotitulo{Doutor}
				\gdef\@tipodocumentoextenso{Tese de Doutorado}
			}{ %en-us
				\gdef\@tipotitulocompleto{PhD in Mechanical Engineering}
				\gdef\@tipotitulo{PhD}
				\gdef\@tipodocumentoextenso{PhD Dissertation}
			}
		}{ 
			% pdm
			\ifthenelse{\equal{#1}{pdm}}{
				\ifthenelse{\equal{\@idioma}{pt-br}}{
					\gdef\@tipotitulocompleto{Mestrado em Engenharia Mecânica}
					\gdef\@tipotitulo{Mestre}
					\gdef\@tipodocumentoextenso{Projeto de Dissertação}	
				}{ %en-us
					\gdef\@tipotitulocompleto{Masters in Mechanical Engineering}
					\gdef\@tipotitulo{Master}
					\gdef\@tipodocumentoextenso{Master Thesis Project}
				}
			}{
				% pdd
				\ifthenelse{\equal{\@idioma}{pt-br}}{
					\gdef\@tipotitulocompleto{Doutorado em Engenharia Mecânica}
					\gdef\@tipotitulo{Doutor}
					\gdef\@tipodocumentoextenso{Projeto de Tese}
				}{ %en-us
					\gdef\@tipotitulocompleto{PhD in Mechanical Engineering}
					\gdef\@tipotitulo{PhD}
					\gdef\@tipodocumentoextenso{PhD Dissertation Project}
				}
			}
		}
	}

	\ifthenelse{\equal{\@idioma}{pt-br}}{
		\gdef\@majorfield{Engenharia e Ciências Térmicas}
		\floatname{algorithm}{Algoritmo}
	}{ %en-us
		\gdef\@majorfield{Thermal Science and Engineering}
		\floatname{algorithm}{Algorithm}
	}
	% definindo o nome para o sumário
	\ifthenelse{\equal{\@idioma}{pt-br}}{
		\renewcommand{\listquadroname}{Lista de Quadros}	
  %	\newcommand{\listschemename}{Lista of Charts}	
	}{
		\renewcommand{\listquadroname}{List of Charts}		
  %	\newcommand{\listschemename}{Lista de Quadros}	
	}			
	
	% definindo idioma do documento por conta dos headers
	\ifthenelse{\equal{\@idioma}{pt-br}}{
		\RequirePackage[brazil]{babel}
	}{
		\RequirePackage[english]{babel}	
	}	
}

% ano
\def\ano#1{\gdef\@ano{#1}}

% student ID
%\def\studentId#1{\gdef\@studentId{#1}}

% orientador
\def\orientador#1{\gdef\@orientador{#1}}

% co-advisor (if one)
\def\coorientador#1{\gdef\@coorientador{#1}}
\def\coorientadorUniversidade#1{\gdef\@coorientadorUniversidade{#1}}

\def\@coorientador{\@empty}

% -- LINKS SETUP --

% set all links to black color
\hypersetup{
  colorlinks,
  citecolor=black,
  filecolor=black,
  linkcolor=black,
  urlcolor=black
}

% -- ITEMS AND ENUMARATIONS --

% reduce spacing for items and enumerations
\RequirePackage[shortlabels]{enumitem}
\setlist[enumerate,1]{label=\alph*), labelindent=1.25cm, labelsep=0.5em,
  leftmargin=*, itemsep=0pt, topsep=0.5\baselineskip}
\setlist[enumerate,2]{label=--, labelindent=1.25cm, leftmargin=*, itemsep=0pt}
\setlist[itemize]{label=--, labelindent=1.25cm, leftmargin=*, itemsep=0pt}

% italic for quotes
\let\savedquote\quote
\let\endsavedquote\endquote
\renewenvironment{quote}
    {\itshape\savedquote}
    {\endsavedquote}

% -- HEADERS AND FOOTERS --

% custom headers and footers
\RequirePackage{fancyhdr}

% custom title style
\RequirePackage{titlesec}

% remove headers and footers in blank pages
\RequirePackage{scrextend}

% box for titles
\RequirePackage{adjustbox}

% seções primárias — negrito, maiúsculas, sem a palavra "capítulo" (guia 2.4.2)
\titleformat{\chapter}[hang]
  {\normalfont\normalsize\bfseries}
  {\thechapter}
  {1em}
  {\MakeUppercase}
\titlespacing*{\chapter}{0pt}{0pt}{1.5\baselineskip}

% títulos não numerados — centralizados, negrito, maiúsculas (guia 2.4.1)
\titleformat{name=\chapter,numberless}[display]
  {\normalfont\normalsize\bfseries\filcenter}
  {}
  {0pt}
  {\MakeUppercase}
\titlespacing*{name=\chapter,numberless}{0pt}{0pt}{1.5\baselineskip}

% style for sections
\titleformat{\section}[hang]
  {\normalfont\normalsize}
  {\thesection}
  {1em}
  {\MakeUppercase}
\titlespacing*{\section}{0pt}{1.5\baselineskip}{1.5\baselineskip}


% style for subsections
\titleformat{\subsection}[hang]
  {\normalfont\normalsize\bfseries}
  {\thesubsection}
  {1em}
  {}
\titlespacing*{\subsection}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% style for subsubsections
\renewcommand{\thesubsubsection}{\thesection.\arabic{subsubsection}}
\titleformat{\subsubsection}[hang]
  {\normalfont\normalsize}
  {\thesubsubsection}
  {1em}
  {}
\titlespacing*{\subsubsection}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% seções quinárias — sem negrito, minúsculas (guia 2.4.2)
\renewcommand{\theparagraph}{\thesubsubsection.\arabic{paragraph}}
\titleformat{\paragraph}[hang]
  {\normalfont\normalsize}
  {\theparagraph}
  {1em}
  {}
\titlespacing*{\paragraph}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% style for subsubsubsections
\titleformat{\paragraph}[hang]
  {\normalfont\normalsize}
  {\theparagraph}
  {1em}
  {}
\titlespacing*{\paragraph}{0pt}{1.5\baselineskip}{1.5\baselineskip}

% style for caption
\DeclareCaptionFont{fonteDez}{\fontsize{10}{12}\selectfont}
\captionsetup{
  font=fonteDez,
  singlelinecheck=false,
  justification=centering,
  skip=0.5\baselineskip
}

% remove line headers
\renewcommand{\headrulewidth}{0ex}

% style for headers and footers
% Paginação no alto, à direita, a 2 cm da borda superior.
% Em impressão frente e verso, a posição horizontal deve alternar:
% lado externo à direita nas páginas ímpares e à esquerda nas pares.
\newcommand{\setfancyhf} {
  \fancyhf{}
  % marca do capítulo exibida no cabeçalho
  \renewcommand{\headrulewidth}{0pt}
  \setlength{\headheight}{14pt}
  \setlength{\headsep}{1cm}
  \fancyfoot[RE, LO]{}
}

% -- Omissor de listagens não usadas
\usepackage[figure,table,quadro,algorithm,lstlisting]{totalcount}
\newcommand\conditionalLoFigures{%
  \iftotalfigures
    \chapter*{\listfigurename}%
    \@mkboth{\MakeUppercase\listfigurename}{\MakeUppercase\listfigurename}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{\listfigurename}%
    \@starttoc{lof}%
  \fi}
\newcommand\conditionalLoTables{%
  \iftotaltables
    \chapter*{\listtablename}%
    \@mkboth{\MakeUppercase\listtablename}{\MakeUppercase\listtablename}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{\listtablename}%
    \@starttoc{lot}%
  \fi}
\newcommand\conditionalLoQuadros{%
  \iftotalquadros
    \chapter*{\listquadroname}%
    \@mkboth{\MakeUppercase\listquadroname}{\MakeUppercase\listquadroname}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{\listquadroname}%
    \@starttoc{los}%
  \fi}
\newcommand\conditionalLoAlgoritmos{%
  \iftotalalgorithms
    \chapter*{\listalgorithmname}%
    \@mkboth{\MakeUppercase\listalgorithmname}{\MakeUppercase\listalgorithmname}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{\listalgorithmname}%
    \@starttoc{loa}%
  \fi}
\newcommand\conditionalLoCodigos{%
  \iftotallstlistings
    \chapter*{\lstlistlistingname}%
    \@mkboth{\MakeUppercase\lstlistlistingname}{\MakeUppercase\lstlistlistingname}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{\lstlistlistingname}%
    \@starttoc{lol}%
  \fi}

  \newcommand{\dedicationpage}{%
  \IfFileExists{frontmatter/dedication.tex}{%
    \chapter*{Dedicatória}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{Dedicatória}%
    \input{frontmatter/dedication}%
    \clearpage
  }{}}
  
% -- FRONTMATTER --

\renewcommand{\frontmatter} {
    
 % algarismos arábicos; a capa não é contada (guia 2.3 d)
  \pagenumbering{arabic}
  \setcounter{page}{0}
  \pagestyle{empty}

  % capa
  \maketitle
  
  % creates back cover
  \backcover

  % ficha de catalogacao
  \fichacatalografica
  
  % pagina de declaracao
  \paginadeclaracaoconclusao

  % reset fancy headers
  \setfancyhf

  % oculta cabeçalho/rodapé no restante do pré-textual
  \pagestyle{empty}

  % set head witdth
  \setlength{\headwidth}{\textwidth}

  % custom titles

  \ifthenelse{\equal{\@idioma}{pt-br}}{
  	\renewcommand{\contentsname}{Sumário}
	  \renewcommand{\listfigurename}{Lista de Figuras}
	  \renewcommand{\listtablename}{Lista de Tabelas}
	  %\renewcommand{\listquadroname}{Lista de Quadros}
	  \renewcommand{\listalgorithmname}{Lista de Algoritmos}
	  \renewcommand{\lstlistingname}{Código} % Caption name of code snippets
	  \renewcommand{\lstlistlistingname}{Lista de Códigos-fonte}
	  \def\listacronymname{Lista de Acrônimos}
    \def\listsymbolsname{Lista de Símbolos}
	  \renewcommand{\bibname}{Referências}
	  \def\acknowledgmentsname{Agradecimentos}
  }{ %en-us
    \renewcommand{\contentsname}{Contents}	  
	  \renewcommand{\listfigurename}{List of Figures}
	  \renewcommand{\listtablename}{List of Tables}
	  %\renewcommand{\listquadroname}{List of Charts (?)}	  
	  \renewcommand{\listalgorithmname}{List of Algorithms}
	  \renewcommand{\lstlistingname}{Code} % Caption name of code snippets
	  \renewcommand{\lstlistlistingname}{List of Codes}
	  \def\listacronymname{List of Acronyms}
    \def\listsymbolsname{List of Symbols}
	  \renewcommand{\bibname}{References}
	  \def\acknowledgmentsname{Acknowledgements}
  }
  
  % reseta contadores de página para iniciar daqui  
  % \pagestyle{plainheader}
  \setcounter{page}{1}

  % insert dedication page
  %\dedicationpage

  % insert acknowledgements
  \acknowledgments

  \clearpage

  %insert citation page
  \citationpage

  \clearpage

  % insert abstract
  \abstractpage

  \clearpage

  % insert list of figures
  \phantomsection
  %\listoffigures
  \conditionalLoFigures

  \clearpage

  % insert list of tables
  \phantomsection
  % \setcounter{page}{13}
  % \listoftables
	\conditionalLoTables
  % \addcontentsline{toc}{chapter}{\listtablename}  
  % \clearpage
  
  \clearpage

  % inserts list of charts
  \phantomsection
  % \setcounter{page}{17}
	\conditionalLoQuadros
  % \listofquadros
  % \addcontentsline{toc}{chapter}{\listquadroname} 

  \clearpage

  % insert list of algorithms
  \phantomsection
  % \setcounter{page}{15}
  % \listofalgorithms
	\conditionalLoAlgoritmos
  % \addcontentsline{toc}{chapter}{\listalgorithmname}

  \clearpage

  % insert list of code snippets
  \phantomsection
  %\setcounter{page}{19}
  %\lstlistoflistings
  %\addcontentsline{toc}{chapter}{\lstlistlistingname}
	\conditionalLoCodigos

  \clearpage

  % insert list of abbreviations/acronyms
  % \setcounter{page}{21}
  \acronyms

  \clearpage
  
  % insert list of symbols
  \symbolslist

  % initializes the counter
  % \setcounter{page}{1}
  % insert table of contents
  \tableofcontents
  %\clearpage
}

% -- TITLE/COVER --

\renewcommand{\maketitle} {
  %set custom geometry
  \newgeometry{
    top=1.5cm,
    bottom=2cm,
    inner=2cm,
    outer=2cm,
    headheight=3.5cm,
    includehead,
    includefoot,
  }

  % set head width
  \setlength{\headwidth}{\textwidth}

  % set academic year in footer
  \ifthenelse{\equal{\@idioma}{pt-br}}{
  	\cfoot{\normalsize\textsc{
          \textbf{\@cidade} \\
          \textbf{\@mes}, \textbf{\@ano}}}
  }{ %en-us
	  \cfoot{\normalsize\textsc{
          \textbf{\@cidade} \\
          \textbf{\@month}, \textbf{\@ano}}}
  }
  
  % set university logo in header

  \chead{
    \includegraphics[height=4cm]{template/PUCPR_logo_2}
  }

  % content
  \begin{center}

    % parte superior
	\null\vspace{\stretch{-0.1}}
    
  \ifthenelse{\equal{\@idioma}{pt-br}}{
  	\normalsize\textsc{
      \large{\textbf{\@universidade}}\\
      {
        \fontsize{14}{16}
        \selectfont
        \textbf{\@escola}\\
        \textbf{\@programa}
      }\\
    }
  }{ %en-us
	  \normalsize\textsc{
      \large{\textbf{\@university}}\\
      {
        \fontsize{14}{16}
        \selectfont
        \textbf{\@school}\\
        \textbf{\@program}
      }\\
    }
  }

  % author
  \vspace{7em}

	\begin{center}
	\normalsize{\@author}

  % title
  \vspace{2em}

  \vspace{\stretch{2}}
  \LARGE\textbf{\@title} \\
  \vspace{\stretch{2}}

	\end{center}
    \vspace{\stretch{1}} \null
  \end{center}

  \clearpage
  \restoregeometry
  \onehalfspacing
}

% -- FICHA CATALOGRAFICA
\newcommand{\pathfichacatalografica}[1]{
  \gdef\@pathfichacatalografica{#1}
}

\gdef\@pathfichacatalografica{./catalogacao}

\newcommand{\fichacatalografica}[0]{
	\ifthenelse{\equal{\@pathfichacatalografica}{NONE}}{
		% nenhuma ficha definida
		\newpage
		\thispagestyle{empty}
		\phantomsection
		\cfoot{}
		\rhead{}
		\vfill
		\begin{center}
			Espaço dedicado para a ficha catalográfica. Não alterar.
		\end{center}
		\vfill
    \addtocounter{page}{-1}% ficha catalográfica não é contada (guia 2.3 f)
	}{		
    \chead{} % limpa logo da puc no head
  	\cfoot{}
		\rhead{}
		\begin{figure}[hbt!]
			\vspace*{-2cm}
			\hspace*{-2cm}
	        \begin{center}
				\makebox[\linewidth]{
					\includegraphics[width=208mm]{\@pathfichacatalografica}   
				}
    	    \end{center}
		\end{figure}
    \addtocounter{page}{-1}% ficha catalográfica não é contada (guia 2.3 f)
	}
}

% -- DECLARACAO DE DEFESA
\newcommand{\pathdeclaracaoconclusao}[1]{
	\gdef\@pathdeclaracaoconclusao{#1}
}

\gdef\@pathdeclaracaoconclusao{./declaracao_defesa}

\newcommand\paginadeclaracaoconclusao[0]{
	\ifthenelse{\equal{\@pathdeclaracaoconclusao}{NONE}}{
		% Imprime aviso sobre declaracao
		\newpage
		\thispagestyle{empty}
		\phantomsection
		\cfoot{}
		\rhead{}
		~\\

		\begin{center}
			Espaço dedicado para a declaração de conclusão emitida pelo programa. Não alterar.
		\end{center}
  	%\vfill
		\clearpage
	}{
		% imprime a declaracao em pagina cheia

		\begin{figure}[hbt!]
			\vspace*{-2cm}
			\hspace*{-2cm}
	        \begin{center}
				\makebox[\linewidth]{
					\includegraphics[width=208mm]{\@pathdeclaracaoconclusao}   
				}
	        \end{center}
		\end{figure}		
		\clearpage
	}

}

% -- CONTRACAPA

\def\backcover{
  %set custom geometry
  \newgeometry{
    top=1.5cm,
    bottom=2cm,
    inner=2cm,
    outer=2cm,
    headheight=3.5cm,
    includehead,
    includefoot,
  }

  % set head width
  \chead{} % limpra logo da puc no head
  \setlength{\headwidth}{\textwidth}

  % set academic year in footer
  \ifthenelse{\equal{\@idioma}{pt-br}}{
  	\cfoot{\normalsize\textsc{
          \textbf{\@cidade} \\
          \textbf{\@mes}, \textbf{\@ano}}}
  }{ %en-us
	  \cfoot{\normalsize\textsc{
          \textbf{\@cidade} \\
          \textbf{\@month}, \textbf{\@ano}}}
  }

  % content
  \begin{center}

    % parte superior
    \null\vspace{\stretch{-2.5}}
    \ifthenelse{\equal{\@idioma}{pt-br}}{
  	  \normalsize\textsc{
        \large{\textbf{\@universidade}}\\
        {
          \fontsize{14}{16}
          \selectfont
          \textbf{\@escola}\\
          \textbf{\@programa}
        }\\
    }
    }{ %en-us
      \normalsize\textsc{
        \large{\textbf{\@university}}\\
        {
          \fontsize{14}{16}
          \selectfont
          \textbf{\@school}\\
          \textbf{\@program}
        }\\
      }
    }

    % authors, advisors etc...
    \doublespacing

	  \begin{center}
    \vspace{\stretch{2}}
		\normalsize{\@author} 
		\vspace{\stretch{2}}

    % title
    \LARGE\textbf{\@title} \\
    \vspace{\stretch{2}}

	\end{center}

	\begin{flushright}
		\begin{minipage}{80mm}
      \fontsize{10pt}{12pt}\selectfont
      \ifthenelse{\equal{\@idioma}{pt-br}}{
				\@tipodocumentoextenso ~apresentada ao Programa de Pós-Graduação em Engenharia Mecânica como requisito parcial para obtenção do título de \@tipotitulo ~em Engenharia Mecânica.\\
				\textsc{\textbf{Área de Concentração}}: \@majorfield\\				
				\vspace{\baselineskip} \\
        \textsc{\textbf{Orientador}: \@orientador} \\
				% co-orientador (se houver)
				\ifthenelse{\equal{\@coorientador}{\@empty}}{
					~ % nao faz nada caso seja vazio
				}{
					% adiciona os dados do co-orientador
					\textsc{\textbf{Co-orientador}: \@coorientador} \\
				}			
			}{ %en-us
        \fontsize{10pt}{12pt}\selectfont
				\@tipodocumentoextenso ~presented to the \textit{Graduate Program in Mechanical Engineering} as a partial requirement for the degree of \@tipotitulo ~in Mechanical Engineering.\\
				\textsc{\textbf{Major Field}}: \@majorfield\\
				\vspace{\baselineskip} \\
        \textsc{\textbf{Supervisor}: \@orientador} \\
				% co-orientador (se houver)
				\ifthenelse{\equal{\@coorientador}{\@empty}}{
					~ % nao faz nada caso seja vazio
				}{
					% adiciona os dados do co-orientador
					\textsc{\textbf{Co-supervisor}: \@coorientador} \\
				}
			}
		\end{minipage}
	\end{flushright}
    \vspace{\stretch{1}} \null
  \end{center}
  \restoregeometry
  \onehalfspacing
}

\newcommand{\acknowledgments}{%
  \IfFileExists{frontmatter/agradecimentos.tex}{%
    \chapter*{\acknowledgmentsname}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{\acknowledgmentsname}%
    \input{frontmatter/agradecimentos}%
  }{}}

% -- CITATION PAGE --
\newcommand{\citationpage} {
  % set empty style for this page (no headers and footers)
  \thispagestyle{empty}

  \phantomsection
  
  % \null \vspace{\stretch{1}}
  \null \vfill

  \begin{flushright}
    \input{frontmatter/citation}
  \end{flushright}

  % \vspace{\stretch{4}} \null
  
  % insert pages for alignment
  \clearpage
}

% -- DEDICATION --

%\newcommand{\dedicationpage} {
%  \newpage
%  % set empty style for this page (no headers and footers)
%  \thispagestyle{empty}
%
%  \phantomsection
%  
%  % \null \vspace{\stretch{1}}
%  \null \vfill
%
%  \begin{flushright}
%    \input{frontmatter/dedication}
%  \end{flushright}
%
%  % \vspace{\stretch{4}} \null
%  
%  % insert pages for alignment
%  \clearpage
%}

% -- ACRONYMS/ABBREVIATIONS --

\RequirePackage{acronym}

\newcommand{\acronyms}{%
  \IfFileExists{frontmatter/glossary.tex}{%
    \chapter*{\listacronymname}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{\listacronymname}%
    \input{frontmatter/glossary}%
    \clearpage
  }{}}

% -- LISTA DE SÍMBOLOS --

\newcommand{\symbolslist}{%
  \IfFileExists{frontmatter/symbols.tex}{%
    \chapter*{\listsymbolsname}%
    \phantomsection
    \pucpr@orig@addcontentsline{toc}{chapter}{\listsymbolsname}%
    \input{frontmatter/symbols}%
    \clearpage
  }{}}

% ambiente das entradas: símbolo + significado
\newenvironment{simbolos}
  {\begin{spacing}{0.5}\begin{description}%
   \setlength{\itemsep}{0pt}\setlength{\parsep}{0pt}}
  {\end{description}\end{spacing}}

% ABSTRACT

\newenvironment{abstract}{
  \null
  \begin{center}
    \normalsize{\textbf{ABSTRACT}}
  \end{center}
  \phantomsection
  \pucpr@orig@addcontentsline{toc}{chapter}{ABSTRACT}%
}

% RESUMO

\newenvironment{resumo}{
  \null
  \begin{center}
    \normalsize{\textbf{RESUMO}}
  \end{center}
  \phantomsection
  \pucpr@orig@addcontentsline{toc}{chapter}{RESUMO}%
}

% -- Citacao longa
\newenvironment{longcitation}[0]{
	\begin{flushright}	
	\footnotesize
	\itshape
}{	
	\end{flushright}
}

\def\palavraschave#1{~\\\noindent \textbf{Palavras-chave}:~{#1}}
\def\keywords#1{~\\\noindent \textbf{Key-words}:~{#1}}

\newcommand{\abstractpage}{%
  \ifthenelse{\equal{\@idioma}{pt-br}}{%
    \IfFileExists{frontmatter/resumo.tex}{\input{frontmatter/resumo}\clearpage}{}%
    \IfFileExists{frontmatter/abstract.tex}{\input{frontmatter/abstract}\clearpage}{}%
  }{%
    \IfFileExists{frontmatter/abstract.tex}{\input{frontmatter/abstract}\clearpage}{}%
    \IfFileExists{frontmatter/resumo.tex}{\input{frontmatter/resumo}\clearpage}{}%
  }%
}

% -- MAIN MATTER --

\renewcommand{\mainmatter} {
  \clearpage

  % reset chapter counter
  \setcounter{chapter}{0}

  % reativa a paginação visível a partir do capítulo 1
  \pagestyle{fancy}
  \fancyhf{}
  \renewcommand{\headrulewidth}{0pt}
  \fancyhead[R]{\thepage}% 2 cm da borda superior e direita (guia 2.3 b)
}

% -- BACKMATTER --

\renewcommand{\backmatter}{
  \clearpage
  \phantomsection

  % add references
  \addcontentsline{toc}{chapter}{\bibname}
  % \printbibliography
  \bibliographystyle{abntex2-alf}
  \bibliography{references.bib}
  
  \clearpage
  \phantomsection

  % add acknowledgments
  % \addcontentsline{toc}{chapter}{\acknowledgmentsname}
  % \acknowledgments
}

% -- CODE SNIPPETS --

% Colors for code snippets highlights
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

\lstset{style=codeSnippet}

% =====================================================================
%  SUMÁRIO CONFORME O GUIA DE TRABALHOS ACADÊMICOS DA PUCPR
%  (NBR 6027/2012 + NBR 6024/2012)
% =====================================================================
\makeatletter

% (1) Elementos pré-textuais NÃO entram no sumário --------------------
\newif\ifpucpr@pretextual
\pretocmd{\frontmatter}{\pucpr@pretextualtrue}{}{}
\pretocmd{\mainmatter}{\pucpr@pretextualfalse}{}{}
\pretocmd{\backmatter}{\pucpr@pretextualfalse}{}{}

% (1b) 'plain' (usado por \chapter*) fica vazio no pré-textual --------
\let\pucpr@ps@plain\ps@plain
\def\ps@plain{\ifpucpr@pretextual\ps@empty\else\pucpr@ps@plain\fi}

\let\pucpr@orig@addcontentsline\addcontentsline
\renewcommand{\addcontentsline}[3]{%
  \ifpucpr@pretextual
  \else
    \pucpr@orig@addcontentsline{#1}{#2}{#3}%
  \fi}

% (2) Sem número no pré-textual; número no alto, à direita, no textual

% (3) Profundidade: até seção quaternária (2.2.2.1) ------------------
\setcounter{secnumdepth}{4}% até seção quinária (guia 2.4.2)
\setcounter{tocdepth}{4}

% (4) Entradas: indicativos à esquerda, títulos alinhados, pontilhado
\newcommand*\pucpr@tocindent{4.5em}

\def\pucpr@tocline#1#2#3#4{%
  \ifnum #1>\c@tocdepth \else
    \vskip \z@ \@plus.2\p@
    {\leftskip \z@ \rightskip \@tocrmarg \parfillskip -\rightskip
     \parindent \z@ \@afterindenttrue
     \interlinepenalty\@M
     \leavevmode
     \@tempdima \pucpr@tocindent\relax
     \advance\leftskip \@tempdima \null\nobreak\hskip -\leftskip
     {#2{#3}}\nobreak
     \leaders\hbox{$\m@th
        \mkern \@dotsep mu\hbox{.}\mkern \@dotsep mu$}\hfill
     \nobreak
     \hb@xt@\@pnumwidth{\hfil\normalfont \normalcolor #4}%
     \par}%
  \fi}

\def\l@chapter#1#2{\pucpr@tocline{-1}{\bfseries\MakeUppercase}{#1}{#2}}
\def\l@section#1#2{\pucpr@tocline{1}{\MakeUppercase}{#1}{#2}}
\def\l@subsection#1#2{\pucpr@tocline{2}{\bfseries}{#1}{#2}}
\def\l@subsubsection#1#2{\pucpr@tocline{3}{}{#1}{#2}}
\def\l@paragraph#1#2{\pucpr@tocline{4}{}{#1}{#2}}
\def\l@subparagraph#1#2{\pucpr@tocline{5}{}{#1}{#2}}

% (5) Título centralizado, negrito, maiúsculas, sem numeração --------
\renewcommand{\tableofcontents}{%
  \clearpage
  \phantomsection
  \pdfbookmark[1]{\contentsname}{toc}%
  \@mkboth{\MakeUppercase{\contentsname}}{\MakeUppercase{\contentsname}}%
  \noindent{\centering\textbf{\MakeUppercase{\contentsname}}\par}%
  \vspace{0.5\baselineskip}%
  \singlespacing
  \@starttoc{toc}%
  \onehalfspacing
}

\makeatother