#import "@preview/octique:0.1.0": *

#let brand-mark = "images/bupt_logo_name_footer.png"
#let profile-photo = "images/avatar.png"
#let avatar-size = 2.00cm
#let avatar-slot-width = 2.00cm

#show heading: set text(font: "Linux Biolinum")

#show link: underline

// Uncomment the following lines to adjust the size of text
// The recommend resume text size is from `10pt` to `12pt`

#set text(
  size: 10pt,
)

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

#let chiline() = {v(-3pt); line(length: 100%); v(-5pt)}

#let resume-header(name, contacts) = [
  #grid(
    columns: (avatar-slot-width, 1fr, avatar-slot-width),
    gutter: 0.35cm,
    [],
    [
      #set par(justify: false)
      #align(center)[
        #name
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
  [
    #text(size: 24pt)[*Lin Che*] #text(font: "LXGW WenKai", size: 20pt)[林澈]
  ],
  [
    #octique-inline("mail") #link("mailto:linche@example.com")[#text("linche@example.com")]
    |
    #emoji.phone.receiver (+86) 138-0000-4521
    |
    #octique-inline("globe") #link("https://linche.com")[linche.com]
    |
    #octique-inline("book") #link("https://notes.example.com")[Blog]
    |
    #octique-inline("location") Urban District
  ],
)
#v(0.25cm)

== Education
#chiline()

#link("https://example.edu/research-a")[*Research University Example A*] #h(1fr) *Example Urban District* \
Ph.D., School of Intelligent Systems; Advisor: *Example Advisor A* #h(1fr) Sep. 2022 -- Present \
- Research interests: large model systems, inference optimization, resource orchestration

#link("https://example.edu/engineering-b")[*Engineering College Example B*] #h(1fr) *Example Coastal District* \
B.Eng. in Computer Science and Technology (Honors Class) #h(1fr) Sep. 2018 -- Jun. 2022 \
- Sample honors: university scholarship, outstanding graduation project

== Research Projects
#chiline()

#link("https://example.com/atlasserve")[*AtlasServe: Elastic Scheduling System for Multi-Tenant Inference Platforms*] #h(1fr) (preprint) \
#text(style: "italic", size: 7.4pt)[*Author A*, Author B, Author C, Author D] \
- Designed a unified scheduling layer for multi-model serving scenarios, supporting tiered scheduling by tenant priority, resource budget, and latency objectives.
- Reduced queueing delay during peak traffic and improved GPU utilization with asynchronous batching, hot-loading caches, and queue shaping mechanisms.
- In anonymized stress-test scenarios, reduced average response latency by *43%* and improved throughput by *1.4x* over the baseline implementation.

*VectorLake: Hybrid Caching and Indexing Framework for Retrieval-Augmented Systems* #h(1fr) (under review) \
#text(style: "italic", size: 7.4pt)[*Author A*, Collaborator A, Collaborator B] \
- Built a retrieval service framework for multi-source data access, integrating vector recall, keyword filtering, and result reranking into a unified data path.
- Proposed a hierarchical caching strategy to incrementally warm up hot knowledge chunks and frequent query templates, reducing repeated encoding and cold-start overhead.
- On anonymized evaluation sets, reduced time-to-first-byte by *31%* and improved cache hit rate to *82%*.

#link("https://example.com/shardflow")[*ShardFlow: Fragmentation-Aware Orchestration for Shared GPU Clusters*] #h(1fr) (demo) \
#text(style: "italic", size: 7.4pt)[*Author A*, Collaborator C, Collaborator D] #h(1fr) #octique-inline("mark-github") #link("https://github.com/example/shardflow")[example/shardflow] \
- Established interpretable fragmentation metrics for mixed training and inference clusters to measure imbalance in cross-node resource distribution.
- Added fragmentation-gradient-based scoring to the scheduler, improving placement stability and reducing subsequent rescheduling overhead.
- Compared with baseline policies, reduced the anonymized cluster fragmentation metric by *37%*.

*NimbusShare: Resource Overcommitment and Priority Isolation Module*
- Implemented tiered quota management, resource borrowing, and priority-based reclamation for shared compute clusters, allowing low-priority jobs to run elastically during idle windows.
- Designed a two-layer architecture with node-side agents and a control-plane controller to synchronize the resource ledger periodically and correct allocatable capacity dynamically.

#link("https://example.com/tuneweaver")[*TuneWeaver: Automatic Parameter Search and Configuration Tool for Online Services*] #h(1fr) (tooling) \
#text(style: "italic", size: 7.4pt)[*Author A*, Collaborator E] #h(1fr) #octique-inline("mark-github") #link("https://github.com/example/tuneweaver")[example/tuneweaver]
- Implemented an automated tuning pipeline for online services that jointly searches batch size, concurrency level, caching strategy, and resource quotas.
- Combined historical experiment logs with heuristic search to converge on strong configurations quickly under a fixed cost budget.

== Work Experience
#chiline()

*Company Example A* #h(1fr) *Example Science Park* \
_Systems R&D Intern_, Platform Engineering Group; Reporting to: *Example Manager A* #h(1fr) Jun. 2024 -- Dec. 2024 \
- Responsible for experimental validation and engineering delivery of an inference service platform, contributing to cache systems, scheduling policies, and load-testing pipelines.

*Research Institute Example B* #h(1fr) *Example Urban District* \
_Algorithm Engineering Intern_, Intelligent Applications Group #h(1fr) Jul. 2023 -- Dec. 2023 \
- Participated in retrieval-augmented QA and classification model experiments, organized annotation workflows, and completed multiple rounds of offline evaluation and error analysis.

== Technical Skills
#chiline()

- *Programming Languages:* Python, Go, C++, SQL, Bash \
- *Machine Learning:* PyTorch, Transformers, Pandas, Matplotlib, Scikit-learn \
- *Engineering and Systems:* Linux, Docker, Kubernetes, Redis, PostgreSQL, Git, CI/CD \
