# `nudtthesis` 国防科技大学本科毕业设计（论文）LaTeX 模板

## 模板下载

- 在仓库首页选择 **Code → Download ZIP**，或直接[下载模板](https://github.com/MountainChenCad/nudtthesis/archive/refs/heads/main.zip)。
- [模板使用说明.pdf](模板使用说明.pdf) 包含完整样稿，附录 B 介绍编译、分章写作、图表排版和参考文献引用。

[![论文样稿预览，左为本科毕业设计封面，右为含双语图题的实验结果页](Img/preview.png)](模板使用说明.pdf)

## 模板简介

`nudtthesis` 用于排版国防科技大学本科毕业设计（论文）。模板包含中文封面、中英文摘要、目录、图表清单、符号说明、正文、参考文献、致谢、在学期间成果和附录。封面字段、签字页和评阅材料以所在学院当年发布的要求为准。

样稿以五章正文演示公式编号、算法、三线表、双语图题和交叉引用。附录给出实验数据与计算过程，并说明多个研究问题分章论述时的组织方式。

## 编译环境

使用 **XeLaTeX** 编译。Windows、Linux 和 macOS 均可使用含中文支持的 TeX Live。构建脚本通过 latexmk 处理交叉引用，默认使用 BibTeX。选用 Biber 时需安装 Biber 和 biblatex-gb7714-2015。

| 环境 | 编译方法 |
| --- | --- |
| Windows | 在模板根目录运行 `build.bat` |
| Linux、macOS | 在模板根目录运行 `./build.sh` |
| Overleaf | 上传模板 ZIP，指定主文件 `Thesis.tex`，编译器选择 XeLaTeX |

本地脚本在根目录生成 `Thesis.pdf`，中间文件位于 `Tmp/`。更换文献后端时，先运行 `build.bat clean` 或 `./build.sh clean`，再重新编译。

## 模板使用

| 文件 | 用途 |
| --- | --- |
| [Thesis.tex](Thesis.tex) | 主文件，设置文档选项和各部分的排版顺序 |
| [Tex/Frontinfo.tex](Tex/Frontinfo.tex) | 填写编号、密级、课题名称、学员姓名、学号、两类专业、命题学院、年级、指导教员、职称与所属单位 |
| [Tex/Frontmatter.tex](Tex/Frontmatter.tex) · [Tex/Prematter.tex](Tex/Prematter.tex) | 中英文摘要、关键词、符号与缩写 |
| [Tex/Mainmatter.tex](Tex/Mainmatter.tex) | 按顺序引入各章，章节内容分别保存在 `Tex/Chap_*.tex` |
| [Img/](Img) · [Biblio/ref.bib](Biblio/ref.bib) | 插图与参考文献数据库 |
| [Tex/Backmatter.tex](Tex/Backmatter.tex) · [Tex/Appendix.tex](Tex/Appendix.tex) | 致谢、成果与附录 |
| [Style/](Style) | 文档类、学校名称配置、排版设置和自定义命令 |

封面采用“本科毕业论文”原表。通常在 `Tex/Frontinfo.tex` 填写各栏；已有填妥的 PDF 时，将它命名为 `cover.pdf` 并放在 `Thesis.tex` 同一目录，构建时直接采用第一页。匿名版使用可填写底版。

完整编译一次后，可在导言区启用 `\includeonly{Tex/Chap_Experiment}` 单独编译实验章。定稿时注释该行，重新编译全文。学院提供的签字页可保存为 `Img/Declaration.pdf`，在主文件封面后的 `\includepdf` 处启用。

### 文档选项

在 `Thesis.tex` 的 `\documentclass` 中设置选项。例如，`\documentclass[print,fandol]{Style/nudtthesis}` 生成采用开源字体的双面打印版。

| 选项 | 说明 |
| --- | --- |
| `oneside`、`twoside`、`print` | 默认双面，封面背面留白，各章从右页开始。章节在奇数页结束时补空白背面，在偶数页结束时直接开下一章。`oneside` 连续排页，`print` 使用印刷链接颜色 |
| `anon` | 匿名评阅，隐藏封面姓名、学号、导师和 PDF 作者信息，省略签字页、致谢与成果页。正文、自引及插图需由作者核查 |
| `ttf`、`fandol`、`otf` | 分别使用 Windows 系统字体、发行版自带的 Fandol 与 TeX Gyre、已安装的 Adobe 中文字体 |
| `bibtex`、`biber` | 文献处理后端，默认使用 BibTeX |
| `numbers`、`authoryear` | 顺序编码制或著者－出版年制。顺序编码可用 `\upcite` 作上标，著者年份可用 `\citet` 或 `\citep` |

## 常见问题

- **中文字体缺失**　可在主文件指定 `fandol`。个别汉字显示异常时，查看 `Tmp/Thesis.log` 中的 `Missing character` 记录。
- **引用显示问号**　核对标签及引用键，完整运行构建脚本，再查看 `Tmp/Thesis.log` 和 `Tmp/Thesis.blg`。
- **移除使用指南**　在主文件末尾注释 `\input{Tex/Chap_Guide}`，保留论文所需的附录。

## 致谢

NUDT 中文版式基于刘本领与 TomHeaven 的工作。文档类及 BibTeX 样式的作者和许可见相应文件头。 [nudtpaper](https://github.com/liubenyuan/nudtpaper) · [nudt_thesis](https://github.com/TomHeaven/nudt_thesis) · [GB/T 7714 BibTeX 样式](https://github.com/CTeX-org/gbt7714-bibtex-style)
