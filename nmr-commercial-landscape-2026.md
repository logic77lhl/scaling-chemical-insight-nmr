# AI × NMR 产业化调研（2026-12）：商业软件 · 仪器 · 药企 · 化工

- 调研日期：2026-12-18（Asia/Shanghai）
- 范围：商业软件/仪器厂商、制药公司、化工与农化公司、中国厂商的公开进展
- 证据等级：★★★ 官方产品页/论文/官方新闻；★★ 可靠媒体、招聘页、会议资料；★ 搜索片段、个人资料、弱证据
- 检索限制：Bing 引擎本轮持续失效（回退 exa/keenable）；chemrxiv.org、rsc.org、acdlabs.com、sigmaaldrich.com 部分页面被 Cloudflare/403/超时拦截；BioSpace 429；LinkedIn 仅能取到搜索片段。因此“未见公开”不等于“没有”。

---

## 0. 一句话结论

1. **药企是需求与人才的主要来源，但公开的“生产级 AI 解谱系统”几乎没有**。领先者是 **AstraZeneca**（多谱融合 MMST + 推理型 LLM）和 **Merck & Co.**（MagNET 化学位移基础模型，联合 MIT/Harvard/Colorado State/Rowan/Sanofi）；**AbbVie** 有专门的 AI/ML NMR 结构验证团队和实习项目，**Sanofi** 以 R&D Data & Computational Science 身份参与 MagNET。
2. **仪器/软件厂商的 AI 目前是“副驾层”**：Bruker 把通用 RAG 助手 TopChat 嵌进 TopSpin 5.1；JEOL JASON 6.0 引入 ML 峰拾取、6.3 推出 LLM 插件 MolAIClue；Wiley KnowItAll 仍是“数据库 + 预测”；Rombo AI 与 Rowan Scientific 才是把 NMR 基础模型当核心卖点的新玩家。
3. **化工更看重过程分析/性质预测而非解谱**：BASF 与 axio concept 做了 4 个月 PoC（分子结构 → 预测 NMR，Azure ML），并在招 NMR 数据科学博士后；Syngenta、Corteva 主要是传统自动化/色谱；其他化工巨头未见公开成果。

---

## 1. 商业软件与数据平台

| 公司/产品 | 最新公开进展（日期） | AI 成分 | 证据 |
|---|---|---|---|
| **Bruker TopSpin / TopChat** | TopSpin 5.1.0 集成 TopChat；LinkedIn 2026-11-19 “TopSpin goes AI” | RAG 检索 Bruker 文档并给引用；可本地部署或接外部 LLM；多语言、可定制知识库（官方 application note） | ★★★ 官方 application note、LinkedIn |
| **Bruker 软件组合** | CMC-assist 自 2022-04-01 停售、2025-03-31 支持终止，功能转至 Mnova Bruker Chemist Suite；NMRtist 为云端蛋白归属/结构产品 | CMC-assist 为规则/数据库辅助；NMRtist 非生成式 | ★★★ 官方产品页 |
| **SciY（Bruker 旗下）** | Bruker 通过收购 Mestrelab Research、ZONTAL、Optimal Industrial Technologies/Automation、Arxspan、Signals 组建；vendor-agnostic、AI-ready 数据基础设施 | 数据层/平台层 | ★★★ sciy.com/en/about/history.html |
| **JEOL JASON** | 6.0（2026-02-02）：可选 ML 1D peak picking（非默认，官方称继续开发 ML/AI）；6.3（2026-11-06）：**MolAIClue** 插件 | 把 NMR 数据交给 ChatGPT/Claude/Gemini 或本地 OpenAI 兼容模型，回答：未知物匹配哪个结构 / 确认候选 / 给多个候选排序；所有 LLM 同一结果格式；插件免费，LLM 可能收费。6.1（4/29）、6.2（8/10）为常规更新 | ★★★ jeoljason.com 官方博客 |
| **Wiley KnowItAll** | 2026-01-05 与 Nanalysis 推 **Nanalysis Edition**（内置 Nanalysis 库，针对 60/100 MHz 台式优化）；2025-10-07 Nanalysis 宣布 KnowItAll 2026 支持其格式；KnowItAll NMR 库 >128 万条 1D 谱（1H/13C/11B/15N/17O/19F/29Si/31P） | 预测/验证模型可 license（IR/Raman/NMR/MS/立体化学）；明确不对外提供数据做 ML；未见 NMR 基础模型产品 | ★★★ 官方新闻稿/产品页 |
| **ACD/Labs** | NMR Suite / Spectrus；官方称 30 年 NMR predictor 经验、最受同行评议的 CASE 系统；**ChemisTwin**：2023-09-18 宣布与 MilliporeSigma 合作，结合 ACD/Labs NMR 软件 + dRMs 自动 NMR/IR 结构确认与定量（FAQ 称定量为开发中功能） | 预测器/CASE 为传统算法；“AI-supported” 表述来自 Merck 资料 | ★★ 搜索片段/ACD 新闻稿（acdlabs.com 直取 403） |
| **Mestrelab** | Mnova 是 Bruker Chemist Suite 核心，现属 SciY；本轮未查到独立 AI 产品公告 | 自动化/结构验证为主 | ★★ |
| **Rombo AI**（意大利 Cagliari，2023 成立，LinkedIn 约 5 人） | 两条线：① ROSE 1H NMR 基础模型（ChemRxiv 15007823，GitHub/HF `romboai/rose-1h-nmr`）；② 工业平台：60 MHz 台式谱 → 理化性质/蒸馏曲线/风险指标 <15 分钟、100% 本地部署、LIMS-ready，基于 500+ 原油全分析、24 种原油参考库、3 项专利，定制模型约 10 个校准样；③ **Spectra Agent** 2026-09-13 公测 alpha 0.6.0：浏览器上传谱 → 候选结构排名 | 公司自述“非通用处理套件、不控制采集”；证据主要来自自家网站 | ★★ 官网/自家博客/Changelog |
| **Rowan Scientific**（Boston） | 2026-07-23 上线 NMR workflow：用 **MagNET** 替代 DFT 步预测 1H/13C 谱；与 Merck、MIT、Harvard、Colorado State 等合作多年 | 把前沿模型产品化的计算化学 SaaS | ★★★ rowansci.com/tools/nmr、Substack |
| Dotmatics / Revvity / Schrödinger | Dotmatics 推 agentic AI 数据平台 Luma；Revvity 宣传 AI-powered informatics；Schrödinger Jaguar 为 DFT 谱预测 | 通用或计算，非 AI NMR 解谱 | ★★ |

---

## 2. 仪器厂商

| 厂商 | 产品/进展 | AI 程度 | 证据 |
|---|---|---|---|
| **Bruker** | TopSpin 5 + TopChat（RAG 助手）；SciY 数据平台；NMRtist 蛋白归属；台式 Fourier 60/80 MHz；SpinPilot 自动化 | 助手/工作流层；未公开端到端 de novo 解谱产品 | ★★★ |
| **JEOL** | JASON 6.x（ML 峰拾取 + MolAIClue LLM 插件）；JASON 6.3 另含 SolidSpin v2、SDF browser、Apple Silicon 原生 | 仪器软件里走得最远的“LLM 结构推理” | ★★★ |
| **Nanalysis** | 60/100 MHz 台式 NMR；NMReady-CONNECT API；与 Wiley 的 KnowItAll Nanalysis Edition 合作 | 仪器+库/预测生态，未见自研 AI 模型 | ★★★ |
| **Magritek** | Spinsolve 台式 NMR；AI 主要在学术合作（深度学习 NPS 筛选、ANN 定量、深度回归匀场等） | 研究级；与 ETC 八家药企（AbbVie、Amgen、Biogen、J&J 等）做 ETC-NMR 台式反应监测/QC，非 AI | ★★ |
| **Agilent / Thermo Fisher / Shimadzu / Hitachi / Oxford Instruments / Anasazi** | 未查到产品级 AI NMR；Hitachi 有材料 AI 平台 PROACCELA（2026-05，非 NMR 专用）；Oxford 有 AZtecAsbestos 深度学习（非 NMR 产品）；Anasazi 为 60/90 MHz NMR 厂商 | 未见 | ★★ “未见公开” |

---

## 3. 制药公司

### AstraZeneca ★★★（公开成果最完整）
- **MMST**：“Advancing Structure Elucidation with a Flexible Multi-Spectral AI Model”，*Angew. Chem. Int. Ed.* 65(2):e17611，online 2025-11-26，DOI 10.1002/anie.202517611。作者：Martin Priessner、Richard J. Lewis、Isak Lemurell、Magnus J. Johansson、Jon Paul Janet、Anna Tomberg（AstraZeneca Mölndal, Sweden）+ Jonathan M. Goodman（Cambridge）。NMR + IR + MS 多谱直接预测结构；400 万模拟化合物训练；top-1 72%、top-3 80%；主动学习循环生成相似化学空间分子以应对分布外；纯模拟训练但实验谱表现好。
- **ChemStructLLM**：“Enhancing molecular structure elucidation with reasoning-capable LLMs”，*Digital Discovery* 2026, 5(3):1237–1251，DOI 10.1039/d5dd00359h（online 2026-02-11；ChemRxiv 预印本 10.26434/chemrxiv-2025-8l64w，2025-05-06）。工作流：候选结构生成（逆合成预测、区域异构体探索、直接基于谱的方法）+ 推理型 LLM 评估候选、分析谱证据、解释差异；推理使 top-1 正确结构识别 **+26.4%**，加噪声/溶剂峰的模拟谱 **+35.3%**；LLM 置信度与准确率相关；当前针对 HSQC。
- 开源：GitHub `AstraZeneca/hsqc_structure_elucidation`。

### Merck & Co.（MSD）★★★
- **MagNET**：“Chemical Shift Prediction Beyond the Electronic Structure Limit”，ChemRxiv 2026-07-13，DOI 10.26434/chemrxiv.15005989/v1。作者跨 MIT（Keir Adams、Tess Smidt、Connor W. Coley）、Rowan Scientific（Corin C. Wagen）、Merck（John Wolford、Eugene E. Kwan）、Harvard（Marcus H. Sak、Jonah S. Downs、Sophia Z. Li、Amelia I. Liu、Richard Y. Liu）、IQS/Universitat Ramon Llull（Josep Saurí）、Colorado State（Zhitao Feng、Abhijeet S. Bhadauria、Robert S. Paton）、Sanofi（Michael A. Bailey）。
- 内容：等变神经网络家族 MagNET；显式建模 **rovibrational effects 与 solute-solvent interactions**，突破现有化学位移预测的“电子结构极限”平台；训练于迄今最大计算 shielding 数据集（百万级 solute/solvated poses）；常规隐式溶剂场景把高质量预测从数小时降到数秒；指向 **automated shift-only structure elucidation**。
- 产品化：Rowan 的 NMR workflow 已用 MagNET 替代 DFT 步（2026-07-23 上线）。

### 其他药企
| 公司 | 公开进展 | 证据 |
|---|---|---|
| **AbbVie** | 2026 AI/ML & NMR Structural Verification PhD Intern 岗位（BioSpace 3030979；LinkedIn 招聘人 Yicheng (Cassie) Yang，Principal Research Scientist I，2025-11-21）；首位该方向实习生 Olivia N. Fisher 2026-05-27 入职 | ★★ 招聘/个人动态 |
| **Sanofi** | R&D Data & Computational Science 的 Michael A. Bailey 参与 MagNET | ★★★ 论文作者单位 |
| **Merck KGaA / MilliporeSigma** | **ChemisTwin** 门户 + NMR/IR **数字参考物质（dRMs）**：几键确认结构、定量；dRMs 是标准物质的数字孪生（ISO 9001 体系）；网页称 AI-supported；与 ACD/Labs 合作（2023 SMASH 宣布） | ★★ 官网/搜索片段（直取 ECONNRESET） |
| **Pfizer** | PSSM 团队用 ACD/Labs Spectrus 统一 LC/UV/MS、NMR、PXRD 数据；单界面处理、化学上下文数据库、FAIR；处理时间 5–10 分钟/样 → 1–2 分钟；可导出 JSON/XML 为 AI/ML 做准备（Scientific Computing World 2024-10-02，ACD/Labs 的 Baljit Bains 撰） | ★★ 数据治理层，非已部署 AI 模型 |
| **Roche** | Roche Pharma Day 2026（LinkedIn 2026-10-01）：AI 生成蛋白构象指导 HDX-NMR 实验与 NMR 数据再精修 | ★ 蛋白构象，非小分子解谱 |
| **Novartis / Boehringer Ingelheim** | 仅见 NMR 博士后/研究岗（蛋白、配体、fragment screening），非 AI | ★ |
| **GSK / Lilly / BMS / J&J / Takeda / Novo Nordisk / Bayer** | 本轮未查到公开的 AI NMR 成果或产品（Bing 失效，证据弱） | ★ |

### 药企联合体
- **ETC（Enabling Technologies Consortium）**：16 家药企的预竞争合作组织；**ETC-NMR** 项目由 8 家成员（AbbVie、Amgen、Biogen、Johnson & Johnson 等）参与，Magritek 2025-11-06 网络研讨会分享，方向是台式 NMR 反应监测/QC 平台，不是 AI。

---

## 4. 化工 / 农化公司

| 公司 | 公开进展 | 证据 |
|---|---|---|
| **BASF** | axio concept GmbH 案例“KI beschleunigt chemische Strukturaufklärung”：为 BASF SE 开发 AI 模型由分子结构预测 NMR 谱；与 BASF 专家合作 4 个月完成 PoC；输入 `.mol`（内部化合物库），Azure ML 训练/评估，比较多种网络架构；技术栈 Azure、Azure ML、Keras、Python、RDKit；目标：预测谱 vs 实测谱对比 → 自动结构解析、简化内部流程、提高通量；NMR 实验室负责人 Dr. Tassilo Grün 背书；PoC 将继续改进。另 2026-09-22 招 **Postdoc NMR Data Science**（Ludwigshafen，NMR × 机器学习，联系人 Dr. Christian Adam） | ★★★ 供应商案例页 + 招聘页 |
| **Syngenta** | ACD/Labs 案例：Automated Structure Verification for High-Throughput QC（Part 1）——自动结构验证做高通量 QC | ★★ 传统自动化，非明确 AI |
| **Corteva** | ACD/Labs AutoChrom 做色谱方法开发；个人资料提及 2020–2023 开发 ML 模型用于自动分子识别 | ★ 弱证据 |
| **Dow / Evonik / Mitsubishi / Sinopec / Wanhua / Givaudan / DSM-Firmenich** | 本轮未查到公开 AI NMR 成果 | ★ “未见公开” |
| **Rombo AI（供应商视角）** | 60 MHz 台式 NMR + ROSE 基础模型 → 原油蒸馏曲线、理化性质、运营风险指标，<15 分钟、本地部署、LIMS-ready，已有 500+ 原油全分析数据与 24 种原油参考库 | ★★ 化工/能源的过程分析路线 |

---

## 5. 中国

- **深势科技 NMR-Solver**：2026-04-07 上线网页版，“三步出结构”；源自北大/北京科学智能研究院/深势科技，*Nature Communications* 论文；动脉网等报道。（详见第一份报告）
- **晶泰科技 XtalGazer**：晶型预测，非 NMR 解谱。
- **中石化**：2023 年录井技术综述涉及三维核磁测井，非 AI 解谱。
- 华为、万华等未见公开 AI NMR 产品/论文。

---

## 6. 格局判断

1. **三层结构**：
   - **副驾层（已落地）**：Bruker TopChat（RAG 文档助手）、JEOL MolAIClue（LLM 插件）——2026 年集中出现，低风险、不直接给出“端到端自动解谱”承诺。
   - **专业软件层（渐进式）**：Wiley KnowItAll（库+预测+渠道）、ACD/Labs（预测/CASE + ChemisTwin 数字参考物质）、Mestrelab（Mnova 自动化，并入 SciY）。
   - **基础模型层（早期）**：药企自研（AZ 的 MMST/ChemStructLLM、Merck 的 MagNET）+ 新公司（Rombo 的 ROSE/Spectra Agent、Rowan 的 MagNET 产品化）。
2. **药企“两超多强”**：AZ 走“多谱融合 + 推理 LLM 重排”，工程链路最完整（有开源代码）；Merck 走“物理 + 等变网络”的化学位移基础模型，精度/速度路线最硬核；AbbVie、Sanofi 是明确的组织投入信号；Pfizer 目前停在数据治理与 AI-ready 数据；Merck KGaA 走“数字参考物质 + 云平台”的标准化路线。
3. **仪器端没有厂商公开宣称成熟“端到端 de novo AI 解谱”产品**；AI 功能集中在 ML 峰拾取、结构验证辅助、LLM 插件与文档助手。
4. **化工与能源**：价值点在过程分析/性质预测（Rombo 模式）和 BASF 式“结构→谱”PoC，离生产级仍有距离。
5. **注意营销噪音**：“AI-supported”“AI-ready”“AI-powered” 等表述多来自营销页，需按证据等级看；部分结论依赖搜索片段。

---

## 7. 建议跟踪的节点

- **ENC 2027**（通常 3–4 月）与 **SMASH 2027**（9 月）：Bruker/JEOL 下一代 AI 功能。
- **JEOL JASON 6.4+**、**Bruker TopSpin 5.2 / SciY** 的 AI 发布。
- **AstraZeneca GitHub** 与 MMST/ChemStructLLM 后续（是否从 HSQC 走向 1H/13C-only、是否产品化）。
- **Rowan NMR workflow** 的付费/企业版、**Rombo Spectra Agent** 是否 GA。
- **BASF** PoC 是否转生产、NMR Data Science 博士后成果。
- 中国：深势科技 NMR-Solver 的商业化、其他 AI4S 公司的跟进。

---

### 主要链接
- Bruker TopChat application note: https://www.bruker.com/en/products-and-solutions/mr/nmr-software/topspin.html （TopChat 相关）
- JEOL JASON 6.0: https://www.jeoljason.com/2026/02/02/introducing-jason-6-0/
- JEOL JASON 6.3 / MolAIClue: https://www.jeoljason.com/new-version-jason-6-3/
- SciY history: https://sciy.com/en/about/history.html
- Wiley ML: https://sciencesolutions.wiley.com/machine-learning-and-prediction-at-wiley-science-solutions/
- Rombo: https://rombo.ai/ ; https://rombo.ai/spectra ; https://spectra.rombo.ai/changelog/initial-launch
- Rowan NMR: https://rowansci.com/tools/nmr
- AstraZeneca MMST: https://doi.org/10.1002/anie.202517611
- AstraZeneca ChemStructLLM: https://doi.org/10.1039/d5dd00359h
- Merck MagNET: https://doi.org/10.26434/chemrxiv.15005989/v1
- BASF/axio concept: https://www.axioconcept.com/case-study-basf-nmr-spektroskopie.html
- BASF 招聘: https://ammrl.org/archives/September-2026/0060.html
- Pfizer/Spectrus: https://www.scientific-computing.com/article/digitalisation-helps-streamline-analytical-lab-data-pfizer
- ChemisTwin/dRMs: https://www.sigmaaldrich.com/US/en/services/software-and-digital-platforms/digital-reference-materials
- ACD/Labs–MilliporeSigma: https://acdlabs.com/resource/acd-labs-announce-milliporesigma-partnership-at-smash-2023
