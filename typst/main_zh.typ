#import "@preview/octique:0.1.0": *

#let font = (
  main: "IBM Plex Serif",
  mono: "IBM Plex Mono",
  cjk: "Noto Serif CJK SC",
)

#let brand-mark = "images/bupt_logo_name_footer.png"
#let profile-photo = "images/avatar.png"
#let avatar-size = 2.00cm
#let avatar-slot-width = 2.00cm

// #show heading: set text(font: "Linux Biolinum")

#show link: underline

// Uncomment the following lines to adjust the size of text
// The recommend resume text size is from `10pt` to `12pt`

#set text(font: (font.main, font.cjk), size: 10pt, lang: "zh")

// Feel free to change the margin below to best fit your own CV
#set page(
  margin: (x: 0.9cm, y: 1.3cm),
  background: context {
    if counter(page).get().first() == 1 [
      #place(
        top + left,
        dx: 0.25cm,
        dy: 0.15cm,
        image(brand-mark, width: 5.1cm),
      )
    ]
  },
)

// For more customizable options, please refer to official reference: https://typst.app/docs/reference/

#set par(justify: true)

#show outline: it => {
  show heading: set align(center)
  it
}

#let chiline() = {v(-5pt); line(length: 100%); v(-6pt)}

#let resume-header(name, contacts) = [
  #grid(
    columns: (avatar-slot-width, 1fr, avatar-slot-width),
    gutter: 0.35cm,
    [],
    [
      #set par(justify: false)
      #align(center)[
        #text(size: 20pt)[*#name*]
        #v(0.35em)
        #text(10pt)[#contacts]
      ]
    ],
    [
      #align(center + top)[
        #block(
          stroke: 0.6pt + rgb("#D0D7E2"),
          radius: 4pt,
          inset: 1.5pt,
          clip: true,
        )[
          #image(profile-photo, width: avatar-size, height: avatar-size, fit: "cover")
        ]
      ]
    ],
  )
]

// = Placeholder Resume

#resume-header(
  [林澈],
  [
    #octique-inline("mail") #link("mailto:linche@example.com")[#text("linche@example.com")]
    |
    #emoji.phone.receiver (+86) 138-0000-4521
    |
    #octique-inline("globe") #link("https://linche.com")[linche.com]
    |
    #octique-inline("book") #link("https://notes.example.com")[博客]
    |
    #octique-inline("location") 城区
  ],
)
#v(0.25cm)

== 教育背景
#chiline()

#link("https://example.edu/research-a")[*研究型大学示例甲*] #h(1fr) *示例城区* \
博士，智能系统学院；导师：*示例导师甲* #h(1fr) 2022 年 9 月 -- 至今 \
- 研究方向：大模型系统、推理优化、资源编排

#link("https://example.edu/engineering-b")[*工程学院示例乙*] #h(1fr) *示例滨海区* \
本科，计算机科学与技术（示例班） #h(1fr) 2018 年 9 月 -- 2022 年 6 月 \
- 示例荣誉：校级奖学金、优秀毕业设计

== 研究项目
#chiline()

以下内容为匿名化后的示例项目描述，用于展示排版结构和信息密度，可按实际履历逐项替换。

#link("https://example.com/atlasserve")[*AtlasServe：面向多租户推理平台的弹性调度系统*] #h(1fr) (preprint) \
#text(style: "italic", size: 7.4pt)[*作者甲*, 作者乙, 作者丙, 作者丁] \
- 设计了面向多模型服务场景的统一调度层，支持按租户优先级、资源预算和请求延迟目标进行分级调度。
- 通过异步批处理、热加载缓存与队列整形等机制，降低高峰期排队时间并提升 GPU 利用率。
- 在示例压测场景中，相比基础实现可将平均响应时延降低 *43%*，吞吐提升 *1.4×*。

*VectorLake：面向检索增强场景的混合缓存与索引框架* #h(1fr) (under review) \
#text(style: "italic", size: 7.4pt)[*作者甲*, 协作者甲, 协作者乙] \
- 构建了适用于多数据源接入的检索服务框架，将向量召回、关键词过滤与结果重排合并到统一的数据通路。
- 提出分层缓存策略，对热点知识块和高频查询模板做增量预热，减少重复编码与冷启动损耗。
- 在匿名化评测集中，首字节延迟下降 *31%*，缓存命中率提升至 *82%*。

#link("https://example.com/shardflow")[*ShardFlow：面向共享 GPU 集群的碎片感知编排策略*] #h(1fr) (demo) \
#text(style: "italic", size: 7.4pt)[*作者甲*, 协作者丙, 协作者丁] #h(1fr) #octique-inline("mark-github") #link("https://github.com/example/shardflow")[example/shardflow] \
- 面向混部训练与推理集群，建立了可解释的碎片指标，用于度量跨节点资源分布的不均衡程度。
- 在调度器中加入基于碎片梯度的打分项，提升了作业放置的稳定性，并减少后续重调度开销。
- 与基线策略相比，可将示例集群的资源碎片指标降低 *37%*。

*NimbusShare：资源超卖与优先级隔离控制模块*
- 为共享计算集群实现了分级配额管理、资源借调与优先级回收机制，支持低优先级任务在空闲窗口内弹性运行。
- 设计了节点侧 agent 与控制面 controller 的双层架构，周期性同步资源账本并动态修正可分配容量。

#link("https://example.com/tuneweaver")[*TuneWeaver：服务参数自动搜索与配置工具*] #h(1fr) (tooling) \
#text(style: "italic", size: 7.4pt)[*作者甲*, 协作者戊] #h(1fr) #octique-inline("mark-github") #link("https://github.com/example/tuneweaver")[example/tuneweaver]
- 实现了面向在线服务的自动调参流水线，可联合搜索批大小、并发度、缓存策略和资源配额等参数。
- 结合历史实验记录与启发式搜索，在限定成本预算下快速收敛到较优配置。

== 工作经验
#chiline()

*企业示例甲* #h(1fr) *示例园区* \
_系统研发实习生_，平台工程组；汇报对象：*示例主管甲* #h(1fr) 2024 年 6 月 -- 2024 年 12 月 \
- 负责推理服务平台的实验验证与工程落地，参与缓存系统、调度策略和压测链路的建设。

*研究机构示例乙* #h(1fr) *示例城区* \
_算法工程实习生_，智能应用组 #h(1fr) 2023 年 7 月 -- 2023 年 12 月 \
- 参与检索增强问答与分类模型实验，整理标注流程并完成多轮离线评测与误差分析。

== 技术栈
#chiline()

- *编程语言：* Python, Go, C++, SQL, Bash \
- *机器学习：* PyTorch, Transformers, Pandas, Matplotlib, Scikit-learn \
- *工程与系统：* Linux, Docker, Kubernetes, Redis, PostgreSQL, Git, CI/CD \
