$ErrorActionPreference = 'Stop'
$meta = $PSScriptRoot
$root = Split-Path -Parent $meta

# ---------- arXiv papers ----------
$arxiv = Get-Content "$meta\arxiv-meta.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$arxivMap = [ordered]@{
  '2606.20756' = 'ultranmr'
  '2509.21861' = 'specmol'
  '2602.10158' = 'nmrtrans'
  '2601.18524' = 'nmrnetpp'
  '2512.03127' = 'chefnmr'
  '2602.08752' = 'nmrpeak'
  '2603.23101' = 'specxmaster'
  '2601.15763' = 'nmrgym'
  '2605.18791' = 'specx'
  '2512.18531' = 'nmr1d_limits'
}
$sources = New-Object System.Collections.Generic.List[object]
foreach ($a in $arxiv) {
  $base = $a.id -replace 'v\d+$',''
  $key = $arxivMap[$base]
  if (-not $key) { continue }
  $pubDate = if ($a.published -is [datetime]) { $a.published.ToString('yyyy-MM-dd') } else { "$($a.published)".Substring(0,10) }
  $sources.Add([pscustomobject][ordered]@{
    id = $key
    kind = 'paper'
    title = $a.title
    authors = $a.authors
    date = $pubDate
    venue = 'arXiv'
    doi = ''
    url = "https://arxiv.org/abs/$($a.id)"
    file = "papers/${key}_arxiv${base}.pdf"
    candidates = @(
      [pscustomobject]@{ url = "https://arxiv.org/pdf/$($a.id)"; file = "papers/${key}_arxiv${base}.pdf"; type = 'pdf' }
      [pscustomobject]@{ url = "https://arxiv.org/abs/$($a.id)"; file = "papers/${key}_arxiv${base}.landing.html"; type = 'html' }
    )
  })
}

# ---------- DOI papers ----------
$doiMap = [ordered]@{
  prism = @{ doi='10.1002/anie.7185622'; pub='wiley'; name='prism_anie_2026' }
  rose = @{ doi='10.26434/chemrxiv.15007823/v2'; pub='chemrxiv'; name='rose_chemrxiv_2026' }
  nmrnet = @{ doi='10.1038/s43588-025-00783-z'; pub='nature'; name='nmrnet_natcompsci_2025' }
  nmrsolver = @{ doi='10.1038/s41467-026-71315-0'; pub='nature'; name='nmrsolver_natcommun_2026' }
  blind = @{ doi='10.26434/chemrxiv.15006080/v1'; pub='chemrxiv'; name='blind_chemrxiv_2026' }
  nmrmind = @{ doi='10.1021/acs.analchem.5c03783'; pub='acs'; name='nmrmind_analchem_2025' }
  chemstructllm = @{ doi='10.1039/d5dd00359h'; pub='rsc'; name='chemstructllm_dd_2026' }
  nmrexp = @{ doi='10.1038/s41597-025-06245-5'; pub='nature'; name='nmrexp_scidata_2025' }
  nmrchallenge = @{ doi='10.1021/acs.jcim.6c00481'; pub='acs'; name='nmrchallenge_jcim_2026' }
  nmrarena = @{ doi='10.26434/chemrxiv.15006195/v3'; pub='chemrxiv'; name='nmrarena_chemrxiv_2026' }
  magnet = @{ doi='10.26434/chemrxiv.15005989/v1'; pub='chemrxiv'; name='magnet_chemrxiv_2026' }
  mmst = @{ doi='10.1002/anie.202517611'; pub='wiley'; name='mmst_anie_2026' }
  nmrpeak_journal = @{ doi='10.1038/s41467-026-79806-w'; pub='nature'; name='nmrpeak_natcommun_2026' }
  jcim_review = @{ doi='10.1021/acs.jcim.6c02915'; pub='acs'; name='review_jcim_small_molecule_nmr_2026' }
  aip_review = @{ doi='10.1063/5.0277355'; pub='aip'; name='review_aip_ai_nmr_2026' }
}
foreach ($key in $doiMap.Keys) {
  $info = $doiMap[$key]
  $doi = $info.doi
  $cf = "$meta\crossref-$key.json"
  if (-not (Test-Path $cf)) { Write-Warning "missing crossref for $key"; continue }
  $m = (Get-Content $cf -Raw -Encoding UTF8 | ConvertFrom-Json).message
  $title = ($m.title -join ' ') -replace '\s+',' '
  $venue = ''
  if ($m.'container-title') { $venue = ($m.'container-title' -join '; ') }
  if (-not $venue) { $venue = 'ChemRxiv (preprint)' }
  $dp = $m.published.'date-parts' | Select-Object -First 1
  $date = ($dp -join '-')
  $authors = @()
  if ($m.author) {
    foreach ($au in $m.author) { $authors += ((($au.given + ' ' + $au.family).Trim())) }
  }
  $authStr = ($authors -join '; ')
  $name = $info.name
  $cands = @()
  switch ($info.pub) {
    'wiley' {
      $cands += [pscustomobject]@{ url = "https://onlinelibrary.wiley.com/doi/pdf/$doi"; file = "papers/${name}.pdf"; type = 'pdf' }
      $cands += [pscustomobject]@{ url = "https://onlinelibrary.wiley.com/doi/pdfdirect/$doi"; file = "papers/${name}.pdf"; type = 'pdf' }
      $cands += [pscustomobject]@{ url = "https://onlinelibrary.wiley.com/doi/full/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
      $cands += [pscustomobject]@{ url = "https://doi.org/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
    }
    'nature' {
      $suffix = $doi -replace '^10\.1038/',''
      $cands += [pscustomobject]@{ url = "https://www.nature.com/articles/$suffix.pdf"; file = "papers/${name}.pdf"; type = 'pdf' }
      $cands += [pscustomobject]@{ url = "https://www.nature.com/articles/$suffix"; file = "papers/${name}.landing.html"; type = 'html' }
      $cands += [pscustomobject]@{ url = "https://doi.org/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
    }
    'rsc' {
      $cands += [pscustomobject]@{ url = "https://pubs.rsc.org/en/content/articlepdf/2026/dd/d5dd00359h"; file = "papers/${name}.pdf"; type = 'pdf' }
      $cands += [pscustomobject]@{ url = "https://pubs.rsc.org/en/content/articlehtml/2026/dd/d5dd00359h"; file = "papers/${name}.landing.html"; type = 'html' }
      $cands += [pscustomobject]@{ url = "https://doi.org/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
    }
    'acs' {
      $cands += [pscustomobject]@{ url = "https://pubs.acs.org/doi/pdf/$doi"; file = "papers/${name}.pdf"; type = 'pdf' }
      $cands += [pscustomobject]@{ url = "https://pubs.acs.org/doi/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
      $cands += [pscustomobject]@{ url = "https://doi.org/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
    }
    'chemrxiv' {
      $cands += [pscustomobject]@{ url = "https://chemrxiv.org/doi/pdf/$doi"; file = "papers/${name}.pdf"; type = 'pdf' }
      $cands += [pscustomobject]@{ url = "https://chemrxiv.org/doi/full/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
      $cands += [pscustomobject]@{ url = "https://doi.org/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
    }
    'aip' {
      $pdfLink = ($m.link | Where-Object { $_.'content-type' -eq 'application/pdf' } | Select-Object -First 1).URL
      if ($pdfLink) { $cands += [pscustomobject]@{ url = $pdfLink; file = "papers/${name}.pdf"; type = 'pdf' } }
      $cands += [pscustomobject]@{ url = "https://doi.org/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
    }
    default {
      $cands += [pscustomobject]@{ url = "https://doi.org/$doi"; file = "papers/${name}.landing.html"; type = 'html' }
    }
  }
  $sources.Add([pscustomobject][ordered]@{
    id = $key
    kind = 'paper'
    title = $title
    authors = $authStr
    date = $date
    venue = $venue
    doi = $doi
    url = "https://doi.org/$doi"
    file = "papers/${name}.pdf"
    candidates = $cands
  })
}

# ---------- Industry pages / documents ----------
$industry = @(
  @{ id='bruker_topchat'; title='TopChat: Bruker Knowledge at Your Fingertips - An AI Assistant Built into TopSpin 5.1.0'; url='https://www.bruker.com/en/resources/library/application-notes-mr/topchat-bruker-knowledge-at-your-fingertips-an-ai-assistant-built-into-topspin.html'; type='html' }
  @{ id='bruker_topchat_whitepaper'; title='Bruker TopChat whitepaper (BS-100183)'; url='https://www.bruker.com/en/resources/library/application-notes-mr/topchat-bruker-knowledge-at-your-fingertips-an-ai-assistant-built-into-topspin/_jcr_content/root/overviewstage/contentpar/introlinks_copy_copy.download-asset.pdf/introlink_1/BS-100183_TopChat-Bruker-Knowledge-at-Your-Fingertips.pdf'; type='pdf' }
  @{ id='bruker_topspin'; title='Bruker TopSpin NMR software'; url='https://www.bruker.com/en/products-and-solutions/mr/nmr-software/topspin.html'; type='html' }
  @{ id='bruker_cmc_assist'; title='Bruker CMC-assist (end of life)'; url='https://www.bruker.com/en/products-and-solutions/mr/nmr-software/cmc-assist.html'; type='html' }
  @{ id='bruker_nmrtist'; title='Bruker NMRtist'; url='https://www.bruker.com/en/products-and-solutions/mr/nmr-software/nmrtist.html'; type='html' }
  @{ id='bruker_enc2026_press'; title='Bruker Unveils New NMR Products and Workflow Solutions at ENC 2026'; url='https://ir.bruker.com/press-releases/press-release-details/2026/Bruker-Unveils-New-NMR-Products-and-Workflow-Solutions-at-ENC-2026/default.asp'; type='html' }
  @{ id='jeol_jason_60'; title='Introducing JASON 6.0'; url='https://www.jeoljason.com/2026/02/02/introducing-jason-6-0/'; type='html' }
  @{ id='jeol_jason_63'; title='New version JASON 6.3 (MolAIClue)'; url='https://www.jeoljason.com/new-version-jason-6-3/'; type='html' }
  @{ id='sciy_history'; title='SciY history'; url='https://sciy.com/en/about/history.html'; type='html' }
  @{ id='wiley_ml'; title='Wiley Machine Learning and Prediction'; url='https://sciencesolutions.wiley.com/machine-learning-and-prediction-at-wiley-science-solutions/'; type='html' }
  @{ id='wiley_nanalysis_edition'; title='Wiley Announces Nanalysis Edition of KnowItAll Software'; url='https://sciencesolutions.wiley.com/news-wiley-announces-nanalysis-edition-of-knowitall-software/'; type='html' }
  @{ id='nanalysis_wiley_2025'; title='Nanalysis announces support from Wiley for NMR Instruments in KnowItAll 2026'; url='https://nanalysis.com/s/Nanalysis-announces-support-from-Wiley-for-NMR-Instruments-in-KnowItAll-2026.pdf'; type='pdf' }
  @{ id='rowan_nmr'; title='Rowan NMR Prediction (MagNET)'; url='https://rowansci.com/tools/nmr'; type='html' }
  @{ id='rowan_blog'; title='Rowan blog: NMR spectroscopy'; url='https://rowansci.substack.com/p/nmr-spectroscopy'; type='html' }
  @{ id='rombo_home'; title='Rombo AI'; url='https://rombo.ai/'; type='html' }
  @{ id='rombo_spectra'; title='Rombo Spectra Agent'; url='https://rombo.ai/spectra'; type='html' }
  @{ id='rombo_changelog'; title='Spectra Agent initial launch changelog'; url='https://spectra.rombo.ai/changelog/initial-launch'; type='html' }
  @{ id='axio_basf_case'; title='axio concept case study: BASF NMR spectroscopy'; url='https://www.axioconcept.com/case-study-basf-nmr-spektroskopie.html'; type='html' }
  @{ id='basf_postdoc'; title='BASF Postdoc NMR Data Science (AMMRL, Sep 2026)'; url='https://ammrl.org/archives/September-2026/0060.html'; type='html' }
  @{ id='pfizer_spectrus'; title='Digitalisation helps streamline analytical lab data at Pfizer'; url='https://www.scientific-computing.com/article/digitalisation-helps-streamline-analytical-lab-data-pfizer'; type='html' }
  @{ id='acd_milliporesigma'; title='ACD/Labs Announce MilliporeSigma Partnership at SMASH 2023'; url='https://acdlabs.com/resource/acd-labs-announce-milliporesigma-partnership-at-smash-2023'; type='html' }
  @{ id='sigma_chemistwin'; title='ChemisTwin Portal and Digital Reference Materials (dRMs)'; url='https://www.sigmaaldrich.com/US/en/services/software-and-digital-platforms/digital-reference-materials'; type='html' }
  @{ id='acd_pfizer_blog'; title='ACD/Labs blog: Shining a Light on Dark Data - How Pfizer Collects Analytical Knowledge'; url='https://www.acdlabs.com/blog/shining-a-light-on-dark-data-how-pfizer-collects-analytical-knowledge-for-access-and-reuse/'; type='html' }
  @{ id='acd_syngenta_case'; title='ACD/Labs case study: Automated Structure Verification at Syngenta'; url='https://www.acdlabs.com/wp-content/uploads/download/docs/case_study/case-study-automated-structure-verification-syngenta.pdf'; type='pdf' }
  @{ id='etconsortium_portfolio'; title='Enabling Technologies Consortium project portfolio'; url='https://etconsortium.org/project-portfolio/'; type='html' }
)
foreach ($it in $industry) {
  $ext = if ($it.type -eq 'pdf') { 'pdf' } else { 'html' }
  $sources.Add([pscustomobject][ordered]@{
    id = $it.id
    kind = 'industry'
    title = $it.title
    authors = ''
    date = ''
    venue = 'industry page'
    doi = ''
    url = $it.url
    file = "industry/$($it.id).$ext"
    candidates = @(
      [pscustomobject]@{ url = $it.url; file = "industry/$($it.id).$ext"; type = $it.type }
    )
  })
}

# ---------- Code repositories ----------
$repos = @(
  @{ id='az_hsqc'; owner='AstraZeneca'; repo='hsqc_structure_elucidation' }
  @{ id='chemstructllm'; owner='mpriessner'; repo='ChemStructLLM_' }
  @{ id='rose_code'; owner='romboai'; repo='rose-1h-nmr' }
  @{ id='nmrsolver_code'; owner='YongqiJin'; repo='NMR-Solver' }
  @{ id='chefnmr_code'; owner='ml-struct-bio'; repo='chefnmr' }
  @{ id='nmrtrans_code'; owner='little1d'; repo='NMRTrans' }
  @{ id='nmrnetpp_code'; owner='YongqiJin'; repo='NMRNetplusplus' }
  @{ id='prism_code'; owner='alhqlearn'; repo='PRISM' }
  @{ id='specmol_code'; owner='Eurekashen'; repo='SpecMol' }
  @{ id='secs_code'; owner='lamalab-org'; repo='secs' }
)
foreach ($r in $repos) {
  $sources.Add([pscustomobject][ordered]@{
    id = $r.id
    kind = 'code'
    title = "GitHub repository: $($r.owner)/$($r.repo)"
    authors = ''
    date = ''
    venue = 'GitHub'
    doi = ''
    url = "https://github.com/$($r.owner)/$($r.repo)"
    file = "code/$($r.id).zip"
    candidates = @(
      [pscustomobject]@{ url = "https://codeload.github.com/$($r.owner)/$($r.repo)/zip/refs/heads/main"; file = "code/$($r.id).zip"; type = 'zip' }
      [pscustomobject]@{ url = "https://codeload.github.com/$($r.owner)/$($r.repo)/zip/refs/heads/master"; file = "code/$($r.id).zip"; type = 'zip' }
    )
  })
}

$sources | ConvertTo-Json -Depth 8 | Set-Content "$meta\sources.json" -Encoding UTF8
"total sources: $($sources.Count)"
"papers: $(@($sources | Where-Object kind -eq 'paper').Count)  industry: $(@($sources | Where-Object kind -eq 'industry').Count)  code: $(@($sources | Where-Object kind -eq 'code').Count)"
