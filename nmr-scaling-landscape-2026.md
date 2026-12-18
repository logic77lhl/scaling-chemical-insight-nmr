# Scaling Chemical Insight · NMR —— 项目调研（截至 2026-12-18）

> 说明：在 arXiv、Crossref、OpenAlex、GitHub、HuggingFace 及通用搜索中均未找到名为 “Scaling Chemical Insight” 的论文/项目/竞赛/公司。本报告按“用 NMR 规模化获取化学洞见（AI + 大规模谱数据）”这一研究方向梳理，共 20+ 个项目。
> 另：CASMI 2026（Enveda × Kaggle）是**质谱**分子鉴定赛，不是 NMR；ChemInsight（arXiv:2611.11794）是通用化学 LLM 基准，与本方向无关。

## 1. 基础模型 / 大规模预训练

| 项目 | 时间 | 机构 | 核心 | 规模/数据 | 链接 |
|---|---|---|---|---|---|
| **UltraNMR** | 2026-06 | — | 模拟→真实适应的 NMR 基础模型；多领域预训练；谱向量检索库 | 1.58 亿配对模拟 1H/13C 谱；9400 万唯一分子谱库 | [arXiv:2606.20756](https://arxiv.org/abs/2606.20756) · [HF](https://huggingface.co/milesyc/ultranmr) |
| **PRISM** | 2026-10 | Münster 大学 Glorius 组 | 双向基础模型：SMILES→峰列表 与 峰列表→SMILES（beam search） | in-house 整理 NMR 语料；在线 demo | [论文](https://doi.org/10.1002/anie.7185622) · [demo](https://prism.uni-muenster.de/) · [GitHub](https://github.com/alhqlearn/PRISM) |
| **ROSE** | 2026-08 | RomboAI 等 | 可复用 1H NMR 基础表征；去噪/峰检/检索/结构预测 | 780 万参数；320 万实验+模拟 1H 谱 | [ChemRxiv](https://doi.org/10.26434/chemrxiv.15007823/v2) · [GitHub](https://github.com/romboai/rose-1h-nmr) · [HF](https://huggingface.co/romboai/rose-1h-nmr) |
| **SpecMol**（MolSpectLLM） | 2026 | 多机构 | 谱学接地的基础模型：谱解释 + 分子表示 + 3D 生成 | SpecMol-Bench | [arXiv:2509.21861](https://arxiv.org/abs/2509.21861) · [GitHub](https://github.com/Eurekashen/SpecMol) |
| **NMRTrans** | 2026-02（KDD'26） | — | 首个纯实验谱训练的 set-transformer（ISAB+PMA）+ T5 解码 SMILES | NMRSpec 文献挖掘实验谱；Top-10 61.15% vs 43.33% | [arXiv:2602.10158](https://arxiv.org/abs/2602.10158) · [GitHub](https://github.com/little1d/NMRTrans) |
| **NMRNet** | 2025-03 | 厦门大学 AI4EC + 深势科技等 | 化学位移预测统一 benchmark + 框架（Uni-Mol 预训练） | — | [Nat. Comput. Sci.](https://doi.org/10.1038/s43588-025-00783-z) |
| **NMRNet++** | 2026-01（ICML'26） | 深势科技等 | 文献未指派谱半监督化学位移预测；permutation-invariant set loss（可化为排序损失）；含溶剂效应、F/P/B/Si | 百万级文献谱 | [arXiv:2601.18524](https://arxiv.org/abs/2601.18524) · [GitHub](https://github.com/YongqiJin/NMRNetplusplus) |
| **NMR-Solver** | 2026-04 | 深势科技等（E Weinan 组） | 大规模谱匹配 + 物理引导片段优化 | SimNMR-PubChem（373GB + 128GB 索引） | [Nat. Commun.](https://doi.org/10.1038/s41467-026-71315-0) · [GitHub](https://github.com/YongqiJin/NMR-Solver) |
| **ChefNMR** | 2025-12（NeurIPS'25） | — | 原子扩散模型，NMR 谱→结构 | SpectraBase/USPTO/SpectraNP 等 | [arXiv:2512.03127](https://arxiv.org/abs/2512.03127) · [GitHub](https://github.com/ml-struct-bio/chefnmr) |
| **BLIND** | 2026 | 俄罗斯合作组 | “chemistry-ignorant” 双模态 Transformer，仅峰列表（无需分子式/片段库） | OdanChem >550 万实验谱；主集 >50%、外部验证 >80% exact | [ChemRxiv](https://doi.org/10.26434/chemrxiv.15006080.v1) · [GitHub](https://github.com/nochemi2k/BLIND) |
| **NMRPeak** | 2026-12 | — | 跨模态协同学习，即用型解谱系统 | — | [Nat. Commun.](https://doi.org/10.1038/s41467-026-79806-w) · [arXiv:2602.08752](https://arxiv.org/abs/2602.08752) |
| **NMRMind** | 2025-10 | — | 多维 NMR→结构 Transformer | — | [Anal. Chem.](https://doi.org/10.1021/acs.analchem.5c03783) |
| **SpecXMaster** | 2026-03 | 深势科技等 20+ 作者 | Agentic RL 框架；从原始 FID 自动提取 1H/13C multiplicity，端到端 FID→结构 | — | [arXiv:2603.23101](https://arxiv.org/abs/2603.23101) |
| **ChemStructLLM** | 2026-02 | 牛津/阿斯利康等 | 候选生成 + HSQC 峰匹配 + 谱预测 + LLM 推理 | — | [Digital Discovery](https://doi.org/10.1039/d5dd00359h) · [GitHub](https://github.com/mpriessner/ChemStructLLM_) |
| **SECS** | 2024 | Lamalab | 多模态嵌入 + 离散优化（NMR/IR/MS） | IBM Multimodal Spectroscopic Dataset | [GitHub](https://github.com/lamalab-org/secs) |

## 2. 数据集与基准

- **NMRexp**：337 万条实验 NMR 记录、6 种核（Sci Data 2025-12-18）— [论文](https://doi.org/10.1038/s41597-025-06245-5) · [Zenodo](https://zenodo.org/records/17296666)
- **NMRGym**：269,999 唯一分子，高保真 1H/13C 实验谱 + 峰-原子级标注，scaffold 防泄漏划分；4 任务（NMR2Mol、官能团、毒性、谱模拟）— [arXiv:2601.15763](https://arxiv.org/abs/2601.15763) · [HF](https://huggingface.co/datasets/meaw0415/NMRGym)
- **SpecX**：170 万分子，NMR/IR/MS/UV/Raman/FL 多模态三层基准 — [arXiv:2605.18791](https://arxiv.org/abs/2605.18791)
- **NMRSpec**：NMRTrans 配套的大规模文献实验 1H/13C 语料
- **NMR-Challenge for LLMs**：112 道 NMR 题（Easy/Medium/Hard），评 LLM — [JCIM](https://doi.org/10.1021/acs.jcim.6c00481) · [GitHub](https://github.com/ATOMSLab/LLM-NMR)
- **NMRArena**：105 分子实验 1H+13C 基准（+1015 分子防泄漏集），评 6 个通用 LLM + 4 个专用模型；论文 “Can AI Help Chemists To Solve NMR?” 指出所有模型偏向小分子、丢失 1H 沉默基团 — [GitHub](https://github.com/odanchem/NMRArena) · [ChemRxiv](https://doi.org/10.26434/chemrxiv.15006195/v3)
- 传统公开数据：CH-NMR-NP、CASCADE、SDBS、NMRShiftDB(2)、HMDB、NP-MRD、SpectraBase、OdanChem

## 3. 工具与开源生态（GitHub ★ 为 2026-12 数据）

NMR2Struct ★30、NMRTrans ★19、hsqc_structure_elucidation (AstraZeneca) ★18、NMRViT ★9、Curie ★2（RAG+前向谱验证）、NMR-structure-elucidation（Claude Code skill）★1、PINS ★1、SpectraAI ★1、NMR-Metabolomics-Foundational-Model；化学位移预测：nmr_mpnn_pytorch ★11、CSTShift ★11、nmr_sgnn ★10、nmr_mpnn ★9、boron-nmr-predictor、MIM_ML、SLAE-CS/SLAE-ERR。

传统/商业：NMRium（开源 web）、nmrglue、NMRPipe、TopSpin、MestReNova、ACD/Labs NMR Predictors、Chemaxon、JEOL JASON、Bruker InsightMR/CMC-assist、DP4-AI/DP4+（DFT 验证）、Mol Insight ARGI（130 万虚拟库解析）、Spinhance（低场 1H 耦合常数）。

## 4. 趋势判断

1. **数据 scaling 是主线**：模拟谱（UltraNMR 1.58 亿）与文献实验谱挖掘（NMRexp 337 万、OdanChem 550 万、NMRSpec、NMRNet++）两条路线并行；2026 年出现 26 万分子级的 NMRGym、170 万分子级的 SpecX。
2. **模型形态**：从“化学位移预测器”走向双向基础模型（PRISM、ROSE、SpecMol）与集合 Transformer（NMRTrans、BLIND）；“chemistry-ignorant” vs “物理/检索引导”（NMR-Solver、ChefNMR、SECS、Curie）两派并存。
3. **Agent 化**：SpecXMaster（agentic RL，raw FID→结构）、ChemStructLLM、Curie 把 LLM 推理/工具调用接入解谱流程。
4. **评测收紧**：NMRArena、NMRGym 开始针对泄漏、scaffold 划分、SMILES 严格匹配设防；通用 LLM 仍明显落后于专用模型，且存在小分子偏置。

## 5. 时间线

2025-03 NMRNet → 2025-10 NMRMind → 2025-12 ChefNMR / NMRexp → 2026-01 NMRGym / NMRNet++ → 2026-02 NMRTrans / ChemStructLLM / NMRPeak → 2026-03 SpecXMaster → 2026-04 NMR-Solver → 2026-05 SpecX → 2026-06 UltraNMR → 2026-07 NMRArena 论文 → 2026-08 ROSE → 2026-10 PRISM → 2026-12 NMRPeak 期刊版 / NMRArena 更新
