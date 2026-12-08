# `nudtthesis` 国防科技大学本科毕业设计（论文）LaTeX 模板

## 模板下载

- 在仓库首页选择 **Code → Download ZIP**，或直接[下载压缩包](https://github.com/MountainChenCad/nudtthesis/archive/refs/heads/main.zip)。
- [模板使用说明.pdf](模板使用说明.pdf) 是编译好的论文样稿。编译方法、章节安排、图表和参考文献的用法见附录 B。

[![样稿封面与实验结果页](Img/preview.png)](模板使用说明.pdf)

## 模板简介

本模板供国防科技大学本科生撰写毕业设计（论文）使用。样稿从本科毕业论文封面开始，依次排入原创性声明和使用授权说明、中英文摘要、目录、图表清单、符号说明和正文，文末附参考文献、致谢、在学期间成果和附录。封面填写、签字页和送审材料以学院当年的要求为准。

正文以室内温度记录的缺测值插补为例，共五章。公式、算法、三线表、双语图题和交叉引用都有对应的写法。附录 A 列出了三组原始数据，可用来复算第四章的结果。附录 B 另有按研究问题分章的写法。

## 编译环境

模板用 **XeLaTeX** 编译。在 Windows、Linux 或 macOS 上使用 TeX Live 时，需安装中文支持。编译脚本调用 latexmk，目录、交叉引用和参考文献会随正文一起更新。默认使用 BibTeX，改用 Biber 时还需安装 Biber 和 biblatex-gb7714-2015。

| 环境 | 编译方法 |
| --- | --- |
| Windows | 在模板根目录运行 `build.bat` |
| Linux、macOS | 在模板根目录运行 `./build.sh` |
| Overleaf | 上传模板压缩包，将主文件设为 `Thesis.tex`，编译器选 XeLaTeX |

脚本把编译好的 `Thesis.pdf` 放在模板根目录，中间文件放在 `Tmp/`。在 BibTeX 和 Biber 之间切换时，先用 `build.bat clean` 或 `./build.sh clean` 清理中间文件，再编译一次。

## 模板使用

| 文件 | 用途 |
| --- | --- |
| [Thesis.tex](Thesis.tex) | 论文主文件，在这里选择排版选项、调整各部分的先后顺序 |
| [Tex/Frontinfo.tex](Tex/Frontinfo.tex) | 封面各栏，包括中英文课题名称、学员姓名、学号、专业、指导教员、申请学位类别、培养单位及论文提交日期等 |
| [Tex/Declaration.tex](Tex/Declaration.tex) | 原创性声明与使用授权说明，默认双面版位于封面后的下一张正面 |
| [Tex/Frontmatter.tex](Tex/Frontmatter.tex) · [Tex/Prematter.tex](Tex/Prematter.tex) | 前者放中英文摘要和关键词，后者放符号和缩写 |
| [Tex/Mainmatter.tex](Tex/Mainmatter.tex) | 正文章节的顺序在这里调整，每章的内容写在各自的 `Tex/Chap_*.tex` 文件中 |
| [Img/](Img) · [Biblio/ref.bib](Biblio/ref.bib) | 插图放在 `Img/`，参考文献条目写在 `ref.bib` |
| [Tex/Backmatter.tex](Tex/Backmatter.tex) · [Tex/Appendix.tex](Tex/Appendix.tex) | 前者放致谢和在学期间成果，后者放附录 |
| [Style/](Style) | 论文文档类、校名和页眉设置、排版宏包及自定义命令 |

封面采用可填写的“本科毕业论文”底版，各栏在 `Tex/Frontinfo.tex` 中填写。已有填好的封面时，将 PDF 命名为 `cover.pdf`，放到 `Thesis.tex` 所在目录。编译时会取它的第一页作封面。匿名评阅版始终使用模板自带的封面。

先编译一次全文。之后若只改实验章，可以在 `Thesis.tex` 中去掉 `\includeonly{Tex/Chap_Experiment}` 行首的 `%`。定稿时把这一行重新注释掉，再编译全文。模板默认在封面后排印 `Tex/Declaration.tex` 中的原创性声明及使用授权说明；如需改用学院的签字页 PDF，可将文件保存为 `Img/Declaration.pdf`，在主文件中改用对应的 `\includepdf` 行替代 `\input{Tex/Declaration}`。

### 文档选项

选项写在 `Thesis.tex` 的 `\documentclass` 方括号内。例如，`\documentclass[print,fandol]{Style/nudtthesis}` 使用开源字体，按双面打印版排版。

| 选项 | 说明 |
| --- | --- |
| `oneside`、`twoside`、`print` | 默认双面排版，封面背面留白，声明页和各章从右页开始。上一章在奇数页结束时补一张空白页，偶数页结束时直接开下一章。`oneside` 用于单面排版，`print` 用于双面打印；默认链接也与正文同色 |
| `anon` | 匿名评阅版隐去封面上的姓名、学号等身份信息，清空 PDF 作者信息，并略去签字页、致谢和成果页。送审前仍需检查正文、自引和插图中的署名 |
| `ttf`、`fandol`、`otf` | `ttf` 使用 Windows 系统字体，`fandol` 使用 TeX 发行版自带的 Fandol 和 TeX Gyre，`otf` 使用已安装的 Adobe 中文字体 |
| `bibtex`、`biber` | 选择处理参考文献的程序，默认为 BibTeX |
| `numbers`、`authoryear` | 默认按引用顺序编号，`\upcite` 可生成上标引用。采用著者－出版年制时，用 `\citet` 将作者写入句中，用 `\citep` 作括号引用 |

## 常见问题

- **找不到中文字体**　在主文件的文档选项中加上 `fandol`。如果只有个别字显示不全，在 `Tmp/Thesis.log` 中搜索 `Missing character` 可查到缺的是哪个字。
- **引用显示问号**　检查 `\ref` 对应的标签或 `\cite` 使用的文献键，再用脚本编译全文。仍有问号时，查看 `Tmp/Thesis.log`，文献引用还可查 `Tmp/Thesis.blg`。
- **怎样去掉样稿中的使用指南**　注释掉主文件末尾的 `\input{Tex/Chap_Guide}` 即可。论文附录写在 `Tex/Appendix.tex` 中。

## 致谢

感谢刘本领和 TomHeaven 维护国防科技大学论文模板，本模板的中文排版以他们的工作为基础。文档类和 BibTeX 样式的署名、许可见各自文件开头。[nudtpaper](https://github.com/liubenyuan/nudtpaper) · [nudt_thesis](https://github.com/TomHeaven/nudt_thesis) · [GB/T 7714 BibTeX 样式](https://github.com/CTeX-org/gbt7714-bibtex-style)
