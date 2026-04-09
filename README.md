# CV Template Suite (BUPT)

本项目提供了两套简历模板，分别基于 LaTeX 和 Typst，主要适用于 BUPTer，你可以根据自己的需求选择使用其中之一，其中 Typst 还提供了英文版本的模板。当然你可以自行替换主题色和视觉元素来适配其他学校的简历模板。

效果展示：

| LaTeX 模板 | Typst 中文模板 | Typst 英文模板 |
| :--------: | :----------------: | :----------------: |
| ![](./examples/main.png) | ![](./examples/main_zh.png) | ![](./examples/main_en.png) |

具体请查看 [示例文件夹](./examples)中的 PDF 文件。

## 项目结构

```
.
├── latex/              # LaTeX 模板文件夹
│   ├── main.tex        # LaTeX 模板主文件
│   ├── settings.tex    # LaTeX 模板设置文件
│   └── ...             # 其他 LaTeX 模板相关文件
├── typst/              # Typst 模板文件夹
│   ├── main_zh.typ     # Typst 中文模板主文件
│   ├── main_en.typ     # Typst 英文模板主文件
│   └── ...             # 其他 Typst 模板相关文件
├── .gitignore          # Git 忽略文件
└── README.md           # 项目说明文档
```

## 快速开始

### 前置准备

1. 克隆本仓库：

```bash
git clone https://github.com/Yokumii/Resume.git
cd Resume
```

2. 安装依赖：
   - 安装对应模板需要的字体，具体字体列表请参见[版权说明](#版权说明)部分；
   - 如使用 LaTeX 模板，请确保已安装完整版 TeX Live 或 MacTeX 等 LaTeX 发行版，推荐使用 XeLaTeX 编译；
   - 如使用 Typst 模板，请确保已安装 Typst 编译器，详见[Typst 官方文档](https://typst.app/docs/)。

### 使用说明

1. 打开或拷贝对应模板的主文件：
   - LaTeX 模板：`latex/main.tex`
   - Typst 模板：`typst/main_zh.typ` （中文）或 `typst/main_en.typ`（英文）

2. 根据注释修改个人信息、教育背景、项目经历等内容。

3. 可选：根据需要调整模板的样式和布局，修改主题色、字体等视觉元素。

4. 保存并编译简历：
   - LaTeX 模板：`xelatex main.tex`；
   - Typst 模板：`typst compile main_zh.typ` 或 `typst compile main_en.typ`。
   
## 版权说明

- LateX模板使用的字体为开源字体狮尾四季春，详见[https://github.com/max32002/swei-spring](https://github.com/max32002/swei-spring)；
- LateX模板基于[西北工业大学中文CV模板](https://www.overleaf.com/latex/templates/npu-cv/mncqzxhvfzrx)进行调整。
- 所使用的标识和背景来源于北京邮电大学的[视觉形象识别系统](https://vi.bupt.edu.cn/)。
- Typst模板中使用到的字体如下：
   - 思源宋体（Noto Serif CJK SC）
   - IBM Plex Serif
   - IBM Plex Mono
   - Linux Biolinum
   - LXGW WenKai

你可以通过以下命令快速安装这些字体：

```bash
#on macOS
brew install --cask font-noto-serif-cjk-sc
brew install --cask font-ibm-plex-serif
brew install --cask font-ibm-plex-mono
brew install --cask font-linux-biolinum
brew install --cask font-lxgw-wenkai
```

## 贡献指南

欢迎提交 Issue 或 Pull Request 来改进本模板。贡献内容包括但不限于：

- 修复排版问题
- 添加新的模块
- 改进文档说明
- 优化代码结构

---

> 如有问题欢迎联系，欢迎二次开发和分享，无需联系作者。