%---------------------------------------------------------------------------%
%-                                                                         -%
%-                        NUDT 本科毕设 LaTeX 模板                          -%
%-                                                                         -%
%---------------------------------------------------------------------------%
%- Copyright (C) 2026 MountainChenCad
%- 基于刘本领 (liubenyuan) 与 TomHeaven 的 nudtpaper 改造而来。
%- This file may be distributed and/or modified under the conditions of
%- the LaTeX Project Public License, version 1.3a or later.
%---------------------------------------------------------------------------%
%->> 文档类声明
%---------------------------------------------------------------------------%
% 用法：
%   \documentclass[字体选项,可打印]{nudtthesis}
% 可选项：
%   [ttf]        使用 Windows 自带 ttf 字体（宋体/黑体/楷体/仿宋），默认
%   [fandol]     使用 TeX 发行版自带 fandol 字体（Linux/Overleaf 可用）
%   [otf]        使用 Adobe 字体
%   [twoside]    双面排版（默认），章首页位于奇数页
%   [oneside]    单面排版，章节连续排页
%---------------------------------------------------------------------------%
\NeedsTeXFormat{LaTeX2e}[1999/12/01]
\ProvidesClass{Style/nudtthesis}
[2026/12/08 v1.1 NUDT undergraduate thesis template]
%---------------------------------------------------------------------------%
%->> 选项处理
%---------------------------------------------------------------------------%
\newif\ifistwoside\istwosidetrue
\newif\ifnudtanon
\DeclareOption{anon}{\nudtanontrue}
\newif\ifnudtprint
\newif\ifnudtbiber
\newif\ifnudtauthoryear
\DeclareOption{print}{\nudtprinttrue\istwosidetrue}
\DeclareOption{bibtex}{\nudtbiberfalse}
\DeclareOption{biber}{\nudtbibertrue}
\DeclareOption{numbers}{\nudtauthoryearfalse}
\DeclareOption{authoryear}{\nudtauthoryeartrue}
\DeclareOption{twoside}{\istwosidetrue}
\DeclareOption{oneside}{\istwosidefalse}
\newif\ifisttf\isttftrue
\newif\ifisotf\isotffalse
\newif\ifisfandol\isfandolfalse
\DeclareOption{ttf}{\isttftrue\isotffalse\isfandolfalse}
\DeclareOption{otf}{\isotftrue\isttffalse\isfandolfalse}
\DeclareOption{fandol}{\isfandoltrue\isttffalse\isotffalse}
\DeclareOption*{\PackageWarning{nudtthesis}{Unknown Option '\CurrentOption'}}
\ProcessOptions*\relax
%---------------------------------------------------------------------------%
%->> 基础类与宏包
%---------------------------------------------------------------------------%
\input{Style/nudtthesis.cfg}
\RequirePackage{ifthen,calc}
\ifistwoside
  \LoadClass[a4paper,12pt,openright,twoside]{book}
\else
  \LoadClass[a4paper,12pt,openany,oneside]{book}
\fi
\RequirePackage[includeheadfoot]{geometry}
\RequirePackage{fontspec}
% 每一种中文字体都参与探测，避免仅安装了宋体时在后续加载楷体时报错。
\ifisttf
  \@for\nudt@font:=simsun.ttc,simhei.ttf,simkai.ttf,simfang.ttf\do{%
    \IfFontExistsTF{\nudt@font}{}{\isfandoltrue}}
\fi
\ifisfandol
  \RequirePackage[fontset=fandol]{ctex}
\else
  \RequirePackage[fontset=none]{ctex}
\fi
\RequirePackage{zhnumber}
\RequirePackage[pagestyles,clearempty]{titlesec}
\RequirePackage{titletoc}
\RequirePackage{graphicx}
\RequirePackage{pdfpages}
\RequirePackage{subfig}
\RequirePackage{float}
\RequirePackage{array,longtable,booktabs,multirow,tabularx}
\RequirePackage{Style/slashbox}
\RequirePackage[neverdecrease]{paralist}
\RequirePackage{enumitem}
\RequirePackage{xcolor}
\RequirePackage{amsmath,amssymb}
\RequirePackage{bm}
\RequirePackage[Symbolsmallscale]{upgreek}
\RequirePackage[amsmath,thmmarks,hyperref]{ntheorem}
\ifnudtbiber
  \ifnudtauthoryear
    \RequirePackage[backend=biber,style=gb7714-2015ay]{biblatex}
  \else
    \RequirePackage[backend=biber,style=gb7714-2015]{biblatex}
  \fi
\else
  \ifnudtauthoryear
    \RequirePackage[authoryear,round]{natbib}
  \else
    \RequirePackage[numbers,sort&compress,square]{natbib}
  \fi
\fi
\RequirePackage[colorlinks=true,linkcolor=black,citecolor=black,urlcolor=black,pdfborder=0 0 0]{hyperref}
\ifnudtprint\hypersetup{hidelinks}\fi
\ifnudtanon
  \AddToHook{begindocument/before}{\hypersetup{pdfauthor={}}}
\fi
\RequirePackage{indentfirst}
\RequirePackage{lastpage}
%---------------------------------------------------------------------------%
%->> 字体配置
%---------------------------------------------------------------------------%
% Fandol 模式仅使用 TeX 发行版字体。文件名方式也适用于未注册系统字体的环境。
\newcommand\nudt@gyrefont[2]{%
  #1[Extension=.otf,UprightFont=*-regular,BoldFont=*-bold,
     ItalicFont=*-italic,BoldItalicFont=*-bolditalic]{texgyre#2}}
\ifisfandol
  \nudt@gyrefont\setmainfont{termes}
  \nudt@gyrefont\setsansfont{heros}
  \nudt@gyrefont\setmonofont{cursor}
\else
  \IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{\nudt@gyrefont\setmainfont{termes}}
  \IfFontExistsTF{Arial}{\setsansfont{Arial}}{\nudt@gyrefont\setsansfont{heros}}
  \IfFontExistsTF{Courier New}{\setmonofont{Courier New}}{\nudt@gyrefont\setmonofont{cursor}}
  \ifisttf
    \IfFontExistsTF{STZhongsong.ttf}{%
      \setCJKmainfont[BoldFont=STZhongsong.ttf,ItalicFont=simkai.ttf]{simsun.ttc}
    }{\setCJKmainfont[AutoFakeBold=2.5,ItalicFont=simkai.ttf]{simsun.ttc}}
    \setCJKsansfont[AutoFakeBold=2.5]{simhei.ttf}
    \setCJKmonofont{simfang.ttf}
    \setCJKfamilyfont{zhsong}{simsun.ttc}
    \setCJKfamilyfont{zhhei}{simhei.ttf}
    \setCJKfamilyfont{zhfs}{simfang.ttf}
    \setCJKfamilyfont{zhkai}{simkai.ttf}
  \else
    \setCJKmainfont[AutoFakeBold=2.5,ItalicFont={Adobe Kaiti Std}]{Adobe Song Std}
    \setCJKsansfont{Adobe Heiti Std}
    \setCJKmonofont{Adobe Fangsong Std}
    \setCJKfamilyfont{zhsong}{Adobe Song Std}
    \setCJKfamilyfont{zhhei}{Adobe Heiti Std}
    \setCJKfamilyfont{zhfs}{Adobe Fangsong Std}
    \setCJKfamilyfont{zhkai}{Adobe Kaiti Std}
  \fi
\fi
%---------------------------------------------------------------------------%
%->> 字号与字体命令
%---------------------------------------------------------------------------%
\newcommand{\cusong}{\bfseries}
\newcommand{\song}{\CJKfamily{zhsong}}     % 宋体
\newcommand{\fs}{\CJKfamily{zhfs}}         % 仿宋体
\newcommand{\kai}{\CJKfamily{zhkai}}       % 楷体
\newcommand{\hei}{\CJKfamily{zhhei}}       % 黑体
\newcommand{\timesnr}{\rmfamily}
\def\songti{\song}
\def\fangsong{\fs}
\def\kaishu{\kai}
\def\heiti{\hei}
% 声明页独立使用小二号宋体标题和仿宋_GB2312 正文。
\ifisfandol
  \let\nudtdeclarationsong\songti
  \let\nudtdeclarationfang\fangsong
\else
\IfFontExistsTF{simsun.ttc}{%
  \newCJKfontfamily\nudtdeclarationsong[AutoFakeBold=2]{simsun.ttc}%
}{\let\nudtdeclarationsong\songti}
\IfFontExistsTF{仿宋_GB2312.ttf}{%
  \newCJKfontfamily\nudtdeclarationfang{仿宋_GB2312.ttf}%
}{\IfFontExistsTF{FangSong_GB2312.ttf}{%
    \newCJKfontfamily\nudtdeclarationfang{FangSong_GB2312.ttf}%
  }{\IfFontExistsTF{FangSong_GB2312}{%
      \newCJKfontfamily\nudtdeclarationfang{FangSong_GB2312}%
    }{\let\nudtdeclarationfang\fangsong}}}
\fi
\newlength\thu@linespace
\newcommand{\thu@choosefont}[2]{%
    \setlength{\thu@linespace}{#2*\real{#1}}%
    \fontsize{#2}{\thu@linespace}\selectfont}
\def\thu@define@fontsize#1#2{%
    \expandafter\newcommand\csname #1\endcsname[1][\baselinestretch]{%
    \thu@choosefont{##1}{#2}}}
\thu@define@fontsize{chuhao}{42bp}
\thu@define@fontsize{xiaochu}{36bp}
\thu@define@fontsize{yihao}{26bp}
\thu@define@fontsize{xiaoyi}{24bp}
\thu@define@fontsize{erhao}{22bp}
\thu@define@fontsize{xiaoer}{18bp}
\thu@define@fontsize{sanhao}{16bp}
\thu@define@fontsize{xiaosan}{15bp}
\thu@define@fontsize{sihao}{14bp}
\thu@define@fontsize{banxiaosi}{13bp}
\thu@define@fontsize{xiaosi}{12bp}
\thu@define@fontsize{dawu}{11bp}
\thu@define@fontsize{wuhao}{10.5bp}
\thu@define@fontsize{xiaowu}{9bp}
\thu@define@fontsize{liuhao}{7.5bp}
\thu@define@fontsize{xiaoliu}{6.5bp}
\thu@define@fontsize{qihao}{5.5bp}
\thu@define@fontsize{bahao}{5bp}
%---------------------------------------------------------------------------%
%->> 常用命令
%---------------------------------------------------------------------------%
\ifnudtbiber
  % 保留顺序编码制原有的带方括号上标；\cite 与 \citep 统一为行内括注。
  \ifnudtauthoryear\else
    \let\upcite\cite
  \fi
  \let\cite\parencite
  \let\citep\parencite
  \providecommand{\citet}{\textcite}
\else
  \ifnudtauthoryear\let\cite\citep\fi
  \newcommand{\upcite}[1]{\textsuperscript{\citep{#1}}}
\fi
% 模板名命令，正文中可用 \nudtthesis{} 指代本模板
\def\nudtthesis{\textsc{Nudt}\textsc{Thesis}}
% PDF 书签命令：\intobmk{标题}，先执行 \cleardoublepage 再加入书签
\newcommand{\intobmk}[1]{\pdfbookmark[0]{#1}{#1}}
% 加入目录命令：\intotoc{标题}，无编号章（如参考文献）加入书签
\newcommand{\intotoc}[1]{\pdfbookmark[0]{#1}{bm:#1}}
%---------------------------------------------------------------------------%
%->> 页面设置
%---------------------------------------------------------------------------%
\geometry{top=25.4mm,bottom=25.4mm,left=30mm,right=26mm}
\geometry{headheight=9mm,headsep=6mm,footskip=9mm}
\renewcommand\contentsname{目\hspace{1em}录}
\renewcommand\listfigurename{图\hspace{1em}目\hspace{1em}录}
\renewcommand\listtablename{表\hspace{1em}目\hspace{1em}录}
\renewcommand\bibname{参考文献}
\renewcommand\figurename{图}
\renewcommand\tablename{表}
\renewcommand\appendixname{附录}
\renewcommand\zhtoday{\zhdigits{\the\year}年\zhnumber{\the\month}月}
\newcommand\entoday{\monthname{}, \the\year}
%---------------------------------------------------------------------------%
%->> 页眉页脚：页眉居中为"国防科技大学本科毕业论文"，页脚居中页码
%---------------------------------------------------------------------------%
\renewpagestyle{plain}{
\sethead{}{{\songti \wuhao \nudtheadertext}}{}%
\setfoot{}{{\songti \wuhao 第~\thepage~页}}{}%
% 页眉下方双横线：上粗下细，紧贴页眉文字，不改变正文页边距。
\def\makeheadrule{\rlap{\rule[-4.2bp]{\linewidth}{0.8bp}}\rule[-6.6bp]{\linewidth}{0.5bp}}%
\footrule%
}
\setfootrule{1bp}
\pagestyle{plain}
%---------------------------------------------------------------------------%
%->> 三部式页码：前置部分罗马数字，正文阿拉伯数字
%---------------------------------------------------------------------------%
\newif\ifnudt@bodypages
\renewcommand\frontmatter{%
    \cleardoublepage
    \nudt@bodypagesfalse
    \@mainmatterfalse
    \pagenumbering{Roman}
    \pagestyle{plain}}
\renewcommand\mainmatter{%
    \cleardoublepage
    \nudt@bodypagestrue
    \@mainmattertrue
    \pagenumbering{arabic}
    \pagestyle{plain}}
% 末章若在右页结束，也输出与它配对的空白背面。
\AtEndDocument{\if@twoside\cleardoublepage\fi}
%---------------------------------------------------------------------------%
%->> 目录格式
%---------------------------------------------------------------------------%
\contentsmargin{3em}
\titlecontents{chapter}[0pt]{\vspace{0.25\baselineskip} \heiti \xiaosi[1.25]}{第\thecontentslabel 章\quad}{}{\hspace{.5em}\titlerule*{.}\contentspage}
\titlecontents{section}[2em]{\songti \xiaosi[1.25]}
    {\thecontentslabel\quad}{}
    {\hspace{.5em}\titlerule*{.}\contentspage}
\titlecontents{subsection}[4em]{\songti \xiaosi[1.25]}
    {\thecontentslabel\quad}{}
    {\hspace{.5em}\titlerule*{.}\contentspage}
\titlecontents{figure}[0pt]{\songti \xiaosi[1.25]}
    {\makebox[3.5em][l]{图~\thecontentslabel\quad}}{}
    {\hspace{.5em}\titlerule*{.}\contentspage}
\titlecontents{table}[0pt]{\songti \xiaosi[1.25]}
    {\makebox[3.5em][l]{表~\thecontentslabel\quad}}{}
    {\hspace{.5em}\titlerule*{.}\contentspage}
%---------------------------------------------------------------------------%
%->> 章节标题格式：章"第1章"居中黑体三号，节左对齐黑体四号
%---------------------------------------------------------------------------%
\titleformat{\chapter}{\filcenter\heiti\sanhao[1.25]}{第\thechapter\,章\,}{1em}{}
\titleformat{\section}{\heiti\sihao[1.25]}{\thesection}{1em}{}
\titleformat{\subsection}{\heiti\xiaosi[1.25]}{\thesubsection}{1em}{}
\titleformat{\subsubsection}{\bfseries\xiaosi[1.25]}{\thesubsubsection}{1em}{}
\titlespacing{\chapter}{0pt}{2.4ex}{2.4ex}
\titlespacing{\section}{0pt}{2ex}{2ex}
\titlespacing{\subsection}{0em}{2ex}{2ex}
\titlespacing{\subsubsection}{0em}{1ex}{1ex}
\renewcommand\backmatter{%
    \cleardoublepage
    \@mainmatterfalse
    \pagestyle{plain}}
% 附录：章标题与目录改为"附录A"形式
\let\nudt@bookappendix\appendix
\renewcommand\appendix{%
    \cleardoublepage
    \nudt@bookappendix
    \titleformat{\chapter}{\filcenter \heiti \sanhao}{附录\,\thechapter\,}{1em}{}%
    \titlecontents{chapter}[0pt]{\vspace{0.25\baselineskip} \heiti \xiaosi[1.25]}
      {附录\,\thecontentslabel\quad}{}
      {\hspace{.5em}\titlerule*{.}\contentspage}
    \pagestyle{plain}}
%---------------------------------------------------------------------------%
%->> 正文版式：小四字号，1.5 倍行距，段首缩进两字符
%---------------------------------------------------------------------------%
\renewcommand\normalsize{%
\@setfontsize\normalsize{12bp}{18bp}%
\renewcommand{\baselinestretch}{1.3}%
\setlength\abovedisplayskip{10bp}%
\setlength\abovedisplayshortskip{10bp}%
\setlength\belowdisplayskip{\abovedisplayskip}%
\setlength\belowdisplayshortskip{\abovedisplayshortskip}%
}
\newlength\CJK@twochars
\def\CJKindent{%
  \settowidth\CJK@twochars{中国}%
  \parindent\CJK@twochars}
\AtBeginDocument{%
  \CJKindent\relax
}
\setlength{\parskip}{0bp}
%---------------------------------------------------------------------------%
%->> 图表格式
%---------------------------------------------------------------------------%
\setlength{\floatsep}{12bp}
\setlength{\intextsep}{12bp}
\setlength{\textfloatsep}{12bp}
\setlength{\@fptop}{0bp}
\setlength{\@fpsep}{12bp}
\setlength{\@fpbot}{0bp}
\renewcommand{\textfraction}{0.01}
\renewcommand{\topfraction}{0.98}
\renewcommand{\bottomfraction}{0.98}
\renewcommand{\floatpagefraction}{0.90}
\clubpenalty=5000
\widowpenalty=5000
\displaywidowpenalty=5000
\let\old@tabular\@tabular
\def\thu@tabular{\wuhao[1.25]\old@tabular}
\DeclareCaptionLabelFormat{thu}{{\wuhao[1.25]\song#1~\rmfamily #2}}
\DeclareCaptionLabelSeparator{thu}{\hspace{1em}}
\DeclareCaptionFont{thu}{\wuhao[1.25]}
\captionsetup{labelformat=thu,labelsep=thu,font=thu}
\captionsetup[table]{position=top,belowskip=0bp,aboveskip=6bp}%
\captionsetup[figure]{position=bottom,belowskip=-3bp,aboveskip=6bp}%
\captionsetup[subfloat]
{labelformat=simple,font=thu,captionskip=6bp,nearskip=6bp,farskip=0bp,topadjust=0bp}
\renewcommand{\thesubfigure}{(\alph{subfigure})}
\renewcommand{\thesubtable}{(\alph{subtable})}
%---------------------------------------------------------------------------%
%->> 摘要环境
%---------------------------------------------------------------------------%
\newcommand{\cabstractname}{摘\hspace{1em}要}
\newcommand{\eabstractname}{Abstract}
\newcommand{\ckeywordsname}{关键词}
\newcommand{\ckeywords}[1]{{\hei\xiaosi \ckeywordsname：#1}}
\newcommand{\ekeywordsname}{Key Words}
\newcommand{\ekeywords}[1]{\textbf{\textsf{\xiaosi \ekeywordsname: }{#1}}}
\newenvironment{cabstract}{%
    \chapter*{\cabstractname}%
    \addcontentsline{toc}{chapter}{摘要}%
    \xiaosi
    \@afterheading}
    {\par\vspace{2em}\par}
\newenvironment{eabstract}{%
    \chapter*{\textsf{\eabstractname}}%
    \addcontentsline{toc}{chapter}{Abstract}%
    \xiaosi
    \@afterheading}
    {\par\vspace{2em}\par}
%---------------------------------------------------------------------------%
%->> 符号列表环境
%---------------------------------------------------------------------------%
\newenvironment{denotation}[1][2.71828cm]{
    \chapter*{符号说明}%
    \addcontentsline{toc}{chapter}{符号说明}%
    \noindent\vskip-4bp\begin{list}{}%
    {\vskip-30bp\xiaosi[1.5]
    \renewcommand\makelabel[1]{\textbf{##1}\hfil}
    \setlength{\labelwidth}{#1}
    \setlength{\labelsep}{0cm}
    \setlength{\itemindent}{0em}
    \setlength{\leftmargin}{\labelwidth+\labelsep+2em}
    \setlength{\rightmargin}{0cm}
    \setlength{\parsep}{0cm}
    \setlength{\itemsep}{0cm}
    \setlength{\listparindent}{0pt}
    \setlength{\topsep}{0pt}
}}{\end{list}}
%---------------------------------------------------------------------------%
%->> 致谢、成果、附录环境
%---------------------------------------------------------------------------%
\newenvironment{ack}{%
    \chapter*{致\hspace{1em}谢}%
    \addcontentsline{toc}{chapter}{致谢}%
    \xiaosi%
    \@afterheading}
    {\par\vspace{2em}\par}
\newenvironment{resume}{%
    \chapter*{在学期间取得的学术成果}%
    \addcontentsline{toc}{chapter}{在学期间取得的学术成果}%
    \xiaosi
    \@afterheading}
    {\par\vspace{2em}\par}
%---------------------------------------------------------------------------%
%->> 参考文献表格式（著录顺序编码制，GB/T 7714）
%---------------------------------------------------------------------------%
\ifnudtbiber\else
  \renewcommand\bibsection{\chapter*{\bibname}\addcontentsline{toc}{chapter}{\bibname}}
  \setlength{\bibsep}{0pt}
\fi
%---------------------------------------------------------------------------%
%->> 定理类环境
%---------------------------------------------------------------------------%
\theoremstyle{plain}
\theorembodyfont{\kai\xiaosi[1.3]}
\theoremheaderfont{\hei\xiaosi[1.3]}
\theoremsymbol{}
\newtheorem{definition}{定义}[chapter]
\newtheorem{lemma}{引理}[chapter]
\newtheorem{theorem}{定理}[chapter]
\newtheorem{axiom}{公理}[chapter]
\newtheorem{corollary}{推论}[chapter]
\newtheorem{proposition}{命题}[chapter]
\newtheorem{example}{例}[chapter]
\newtheorem{remark}{注释}[chapter]
\newtheorem{proof}{证明}[chapter]
%---------------------------------------------------------------------------%
%->> 封面信息命令
%---------------------------------------------------------------------------%
\def\covernumber#1{\def\@covernumber{#1}} % 兼容旧版字段，不再显示于封面
\let\classification\covernumber % 兼容旧版封面字段
\newcommand{\appointmentmajor}[1]{\def\@appointmentmajor{#1}}
\newcommand{\classyear}[1]{\def\@classyear{#1}}
\newcommand{\supervisorrank}[1]{\def\@supervisorrank{#1}}
\newcommand{\degreecategory}[1]{\def\@degreecategory{#1}} % 申请学位类别
\newcommand{\affiliation}[1]{\def\@affiliation{#1}} % 培养单位
\newcommand{\submissiondate}[1]{\def\@submissiondate{#1}} % 论文提交日期
\def\serialno#1{\def\@serialno{#1}}             % 学号
\def\UDC#1{\def\@UDC{#1}}                        % UDC
\def\confidentiality#1{\def\@confidential{#1}}   % 密级
\def\title#1{\def\@title{#1}}                    % 中文题目
\newtoks\displaytitle
\def\author#1{\def\@author{#1}}                  % 作者
\def\zhdate#1{\def\@zhdate{#1}}                  % 中文日期
\def\subject#1{\def\@subject{#1}}                % 专业
\def\college#1{\def\@college{#1}}                % 学院
\def\researchfield#1{\def\@researchfield{#1}}    % 研究方向
\def\supervisor#1{\def\@supervisor{#1}}          % 指导教师
\def\defensedate#1{\def\@defensedate{#1}}        % 答辩日期
\def\entitle#1{\def\@entitle{#1}}
\def\enauthor#1{\def\@enauthor{#1}}
\def\ensupervisor#1{\def\@ensupervisor{#1}}
\def\ensubject#1{\def\@ensubject{#1}}
\def\endate#1{\def\@endate{#1}}
% 匿名评阅版保留个人信息栏的留白。
\newcommand{\nudt@identity}[1]{\ifnudtanon\else#1\fi}
\newcommand{\checkparameter}
{
  \@ifundefined{@serialno}{\serialno{}}{}%
  \@ifundefined{@covernumber}{\covernumber{}}{}%
  \@ifundefined{@appointmentmajor}{\appointmentmajor{}}{}%
  \@ifundefined{@classyear}{\classyear{}}{}%
  \@ifundefined{@supervisorrank}{\supervisorrank{}}{}%
  \@ifundefined{@degreecategory}{\degreecategory{}}{}%
  \@ifundefined{@affiliation}{\affiliation{}}{}%
  \@ifundefined{@submissiondate}{\submissiondate{}}{}%
  \@ifundefined{@UDC}{\UDC{}}{}%
  \@ifundefined{@confidential}{\confidentiality{公开}}{}%
  \@ifundefined{@college}{\college{}}{}%
  \@ifundefined{@defensedate}{\defensedate{}}{}%
  \@ifundefined{@title}{\title{}}{}%
  \@ifundefined{@entitle}{\entitle{}}{}%
  \@ifundefined{@author}{\author{}}{}%
  \@ifundefined{@zhdate}{\zhdate{}}{}%
  \@ifundefined{@subject}{\subject{}}{}%
  \@ifundefined{@researchfield}{\researchfield{}}{}%
  \@ifundefined{@supervisor}{\supervisor{}}{}%
}
%---------------------------------------------------------------------------%
%->> 封面
%---------------------------------------------------------------------------%
% 底版与填写项均使用原页坐标（PDF bp，左下为原点）。
% 过长字段等比缩小；题名可用 \\ 手动分行，末行基线落在原位置。
\newsavebox{\nudt@fieldbox}
\newcommand{\nudt@field}[4]{%
  \sbox{\nudt@fieldbox}{\begin{tabular}[b]{@{}c@{}}#4\end{tabular}}%
  \put(#1,#2){\makebox[0pt][c]{%
    \ifdim\wd\nudt@fieldbox>#3bp
      \resizebox{#3bp}{!}{\usebox{\nudt@fieldbox}}%
    \else
      \usebox{\nudt@fieldbox}%
    \fi}}}
\ifisfandol
  \newCJKfontfamily\nudt@coverfont[AutoFakeBold=2.5]{FandolFang-Regular.otf}
\else
  \IfFontExistsTF{FangSong_GB2312.ttf}
    {\newCJKfontfamily\nudt@coverfont[AutoFakeBold=2.5]{FangSong_GB2312.ttf}}
    {\IfFontExistsTF{simfang.ttf}
       {\newCJKfontfamily\nudt@coverfont[AutoFakeBold=2.5]{simfang.ttf}}
       {\let\nudt@coverfont\fangsong}}
\fi
\newcommand{\nudt@coverfields}{%
  \setlength{\unitlength}{1bp}%
  \rmfamily\nudt@coverfont\bfseries\fontsize{14.04bp}{18bp}\selectfont
  \nudt@field{465.90}{734.52}{86}{\@confidential}%
  {\fontsize{15.96bp}{20bp}\selectfont
   \nudt@field{375.08}{490.00}{306}{\@title}%
   \fontsize{15.96bp}{16bp}\selectfont
   \nudt@field{375.08}{432.00}{306}{\@entitle}}%
  \nudt@field{239.64}{370.36}{134}{\nudt@identity{\@author}}%
  \nudt@field{472.56}{370.36}{112}{\nudt@identity{\@serialno}}%
  \nudt@field{239.64}{338.68}{134}{\@appointmentmajor}%
  \nudt@field{472.56}{338.68}{112}{\@subject}%
  \nudt@field{239.64}{306.88}{134}{\@college}%
  \nudt@field{472.56}{306.88}{112}{\@classyear}%
  \nudt@field{239.64}{275.20}{134}{\nudt@identity{\@supervisor}}%
  \nudt@field{472.56}{275.20}{112}{\nudt@identity{\@supervisorrank}}%
  \nudt@field{350.04}{243.52}{356}{\@degreecategory}%
  \nudt@field{350.04}{211.84}{356}{\nudt@identity{\@affiliation}}%
  \nudt@field{350.04}{180.16}{356}{\@submissiondate}%
}
% 先读取原页尺寸，再禁用缩放。否则 pdfpages 会为适配纸张重算比例。
\newcommand{\nudt@coverpage}[2]{%
  \begingroup
  \sbox{\nudt@fieldbox}{\includegraphics[page=1]{#1}}%
  \paperwidth=\wd\nudt@fieldbox
  \paperheight=\dimexpr\ht\nudt@fieldbox+\dp\nudt@fieldbox\relax
  \includepdf[pages=1,noautoscale,fitpaper,pagecommand={\thispagestyle{empty}},
    picturecommand={#2}]{#1}%
  \endgroup}
\newcommand{\nudt@editablecover}{\nudt@coverpage{Style/cover-form.pdf}{\nudt@coverfields}}
\renewcommand{\maketitle}{%
  \checkparameter
  \pagenumbering{alph}%
  \ifnudtanon
    \nudt@editablecover
  \else
    \IfFileExists{./cover.pdf}
      {\nudt@coverpage{./cover.pdf}{}}
      {\nudt@editablecover}%
  \fi
  \cleardoublepage}
\endinput
