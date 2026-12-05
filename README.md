# Note LaTeX Template

自己写数学、编程、算法笔记用的 LaTeX 模板。深青当主色，一级标题前面一条竖条；题头框、摘要框、提示框、定理、代码块统一成"浅色底 + 左侧色条 + 圆角"这一套，配色压得比较低。

原本是单个文件堆下来的，后来实在不好改，就按职责拆成了 `config/` 下几个文件。想换主题，基本只动 `colors.tex`。

![正文页示例](figures/preview.png)

## 编译

必须用 XeLaTeX。里面用了 `fontspec` 和中文字体，pdfLaTeX 会直接报错。

```bat
Compile.bat
```

不带参数就是编译，等价于：

```bat
latexmk -xelatex main
```

PDF 和中间文件都在 `build/`。`latexmkrc` 里改了输出目录，根目录不会再多出一堆 `.aux`、`.log`。

其余参数：`clean` 只删中间文件，`cleanall` 清空 `build`，`wordcount` 调 texcount 数中文字数。

## 目录

```
main.tex              入口。按顺序 input 七个配置文件，再装摘要、正文、参考文献
config/
  metadata.tex        标题、副标题、作者、页眉页脚文字
  packages.tex        全部宏包
  colors.tex          配色和标题竖条
  fonts.tex           中英文字体
  boxes.tex           盒子样式、定理环境、代码块、强调命令
  layout.tex          页面、段落、标题、页眉页脚、目录
  functions.tex       列表、图表、数学宏、文献、超链接
contents/
  00-abstract.tex     首页摘要
  01-introduction.tex 示例章节，往后按 02、03 加
refs.bib              文献库
figures/              图片放这里
build/                编译产物，已 gitignore
```

`config` 里的顺序不能随便调。`boxes` 要排在 `layout` 前面，因为目录里那条分组色带用了盒子的样式；`hyperref` 在 `packages.tex` 里排最后，前面得先有 `natbib`、`tocloft`、`tcolorbox`。

## 写正文

题头和摘要：

```latex
\notetitle{\noteMetaHeader}{\noteMetaTitle}{\noteMetaSubtitle}{\noteMetaAuthor}{\noteMetaYear}

\begin{noteabstract}
摘要写这里。
\end{noteabstract}
```

这几个 `\noteMeta...` 在 `config/metadata.tex` 里定义，换一篇笔记只改那里。

定理和提示框：

```latex
\begin{theorem}[名字]
...
\end{theorem}

\begin{noteinfobox}[补充]
...
\end{noteinfobox}
```

代码块：

```latex
\begin{notecode}[language=Python]
...
\end{notecode}
```

默认不带行号，复制代码时不会把行号一起带走。确实要行号，在参数里加 `style=mynumbered`，只对当前这一块生效。

正文强调只留两个颜色：`\emnote{}` 是莓紫，标关键结论；`\hlred{}` 是砖红，标易错点。`\hlblue`、`\hlgreen` 是早期版本留下的，青和金已经分给标题和提示框了，正文里再用会乱。

笔记长了要分卷，用 `\notegroup{主题名}`，会在目录里插一条通栏色带。短笔记用不上。

## 改样式

- 配色：`config/colors.tex`，改 `notePrimary` 那几行就能换主色，其余颜色都是围绕它配的
- 字体：`config/fonts.tex`
- 页边距、行距、标题间距：`config/layout.tex`
- 盒子圆角、内边距、代码块样式：`config/boxes.tex`，统一写在 `notebox` 这个 tcolorbox 样式里

## 已知问题

- 字体用的是 Windows 自带的 Times New Roman、微软雅黑、宋体、Consolas。换到 Linux 或 macOS 要改 `config/fonts.tex`，中文等宽大概率得装 Sarasa Mono SC 之类的字体。
- 代码块里的中文注释跟 Consolas 对不齐，系统自带字体里没法定量解决，只能换中英等宽字体。
- 文献编号 `[1]` 点进去只跳到第一次引用的那一页，后面重复引用不会单独生成链接。
- 一级标题那条竖条的位置是对着 300dpi 截图量的，动了字号可能得重新调 `\noteTitleBar` 的参数。

## License

MIT © 2026 Zhengwen Li
