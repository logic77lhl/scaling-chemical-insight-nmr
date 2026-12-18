# ai-nmr-sources — AI+NMR 论文、公司文章与代码仓库本地库

把两轮调研（见上层 `../nmr-scaling-landscape-2026.md`、`../nmr-commercial-landscape-2026.md`）引用的论文原文、公司/行业文章、代码仓库下载到本地，供离线阅读与后续解析。

## 目录结构

- `papers/` 论文 PDF 或落地页 HTML（25 篇）
- `industry/` 公司与行业文章（25 篇）
- `code/` GitHub 仓库 ZIP（10 个）
- `meta/`
  - `sources.json` — 60 条源清单（来源信息与候选 URL）
  - `arxiv-meta.json` / `arxiv-meta.xml` — arXiv 元数据（10 篇）
  - `crossref-*.json` — Crossref 元数据（15 个 DOI）
  - `download.mjs` — 下载脚本（支持断点续传、有效性校验）
  - `build_sources.ps1` — 由元数据生成 `sources.json`
  - `download-log.txt` / `download-results.json` — 下载日志与结果

## 下载脚本用法

```powershell
node meta/download.mjs                 # 全部 60 条
node meta/download.mjs paper           # 只下论文
node meta/download.mjs industry        # 只下公司文章
node meta/download.mjs code            # 只下代码
node meta/download.mjs nmrnet,rose     # 按 id 下
$env:NMR_CONCURRENCY = "5"             # 并发数（默认 5）
$env:NMR_MAXTIME = "900"               # 单次 curl 超时秒数（默认 480）
$env:NMR_ATTEMPTS = "8"                # 每 URL 最大尝试数（默认 8）
```

- PDF 校验：首字节 `%PDF` + 尾部含 `%%EOF`。
- ZIP 校验：首两字节 `PK`（注意：仅检查文件头，建议再用 `tar -tf` 复核完整性）。
- HTML 校验：含 HTML 标签且标题不是 Cloudflare/403/404 挑战页。
- 因网络慢且不稳，常需多次重跑；已存在且有效的文件会自动跳过。

## 状态摘要（截至最后一次完整下载）

首轮完整下载耗时约 33 分钟，**42/60** 成功：
- 论文 14/25：10 篇 arXiv PDF + `nmrexp`、`nmrpeak_journal`、`nmrsolver`，另 `nmrnet` 仅落地页。
- 公司文章 18/25：Bruker（TopChat / TopSpin / CMC Assist / NMRtist）、JEOL Jason 6.0/6.3、Wiley×Nanalysis、Rowan、Rombo、Axio×BASF、Pfizer×Spectrus 等。
- 代码 10/10（ZIP 头校验）。

常见失败原因：ChemRxiv / Wiley / RSC / ACS / AIP 的 Cloudflare 挑战页，acdlabs.com 403，sigmaaldrich.com 超时，LinkedIn 不可抓。
失败论文多为开放获取，正在通过 PubMed Central / 机构库 / ChemRxiv API 等替代源补抓；详见 `meta/download-log.txt` 与 `meta/download-results.json`。

## 已知缺口

- 11 篇论文仍缺全文（prism 的 PMC 副本、rose/blind/magnet/nmrarena 的 ChemRxiv、mmst 的 ChemRxiv、nmrchallenge 的 mdsoar 机构库、chemstructllm 的剑桥机构库、nmrmind、jcim_review、aip_review 为闭源）。
- 7 个行业页缺正文（Bruker ENC 2026 新闻稿、ACD×MilliporeSigma / Pfizer / Syngenta、ETC portfolio、Sigma ChemisTwin、Rowan blog）。
- 部分失败项在 `papers/` 留下约 5KB 的无效挑战页 `.pdf` / `.landing.html`，待清理或标注。

## 关联报告

- `../nmr-scaling-landscape-2026.md` — AI+NMR 项目全景（20+ 项目）
- `../nmr-commercial-landscape-2026.md` — 商业软件与制药公司进度

---

## 恢复更新（2026-12-18 13:11）

首轮下载后对失败项做了替代源补抓，最终状态：

- **prism / mmst**：从 EuropePMC 拿到可读全文。
  - `papers/prism_pmc_article.html` (274943B) + `papers/prism_anie_2026_fulltext.xml` (JATS, 185610B)
  - `papers/mmst_pmc_article.html` (181879B) + `papers/mmst_anie_2026_fulltext.xml` (JATS, 96385B)
  - PRISM 数据点：1.19M 实测 NMR–SMILES 对；spec2mol top-1 60.1%（含立体）/72.5%（不含）；mol2spec 1H MAE 0.036 ppm、13C MAE 0.358 ppm；推理 <0.3 s/分子；demo https://prism.uni-muenster.de/
- **az_hsqc**：codeload 不支持 HTTP Range，git clone 与 raw.githubusercontent 均被重置/超时。最终用 GitHub `git/blobs` API 逐文件抓取，跳过 3 个大二进制（96MB .sd 数据 + 2×19MB .pt 模型）及 __pycache__ 和 >200KB 图片；`code/az_hsqc.zip` 2.0MB，tar 校验通过，29 个条目（代码/文档/CSV/小图）。跳过的文件清单见 `meta/az_parts/SKIPPED_LARGE_FILES.txt`。
- 其余无效项（rose/blind/magnet/nmrarena/chemstructllm 的 ChemRxiv、nmrmind ACS、jcim_review、aip_review、nmrnet Nat Comput Sci、acd_syngenta_case 等）受 Cloudflare/403/超时/闭源限制，仅保留落地页或元数据，详见 `meta/recovery-notes.txt` 与 `meta/status-update.md`。

`manifest.csv` 中 prism/mmst 状态更新为 `fulltext-xml`，az_hsqc 更新为 `ok-header`（代码子集）。
