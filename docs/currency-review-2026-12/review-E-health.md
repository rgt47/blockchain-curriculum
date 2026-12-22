# Review E: health and regulatory claims
*2026-12-21 18:38 PST*

Evidence key: [O] opened page or document text; [S] search summary only. Line numbers refer to files in `/Users/zenn/prj/tch/11-blockchain-curriculum/analysis/report/`. No repository file was edited.

## Findings

**1. P0, STALE and WRONG. HTI-1 algorithm transparency.** preface.qmd:132-143; 00-intro.qmd:163-166.
- Present claim: 2025 US rules require source-attribute disclosure; the requirement is contested, but the direction is 'not in doubt'. The introduction says regulators require a 'tamper-evident account' of data and models.
- Now: ONC's HTI-5 final rule (28 Oct 2026) removes source-attribute support, access and modification, and intervention risk management, from 45 CFR 170.315(b)(11)(iv) to (vi). These removals take effect 28 Dec 2026, so the old rule technically applies for one more week. An 11 Dec correction does not affect them. ONC found no evidence that users relied on the information; most commenters opposed removal. ONC may reconsider some elements later. The criterion survives, narrowed.
- Separate error: the removed provisions concerned disclosure. Nothing I read in them required tamper evidence.
- Source: https://www.govinfo.gov/content/pkg/FR-2026-10-28/html/2026-21943.htm [O]. Confidence: high.
- Change: rewrite both passages (paragraph each). Delete 'not in doubt'. The reversal is a good example of narrative presented as fact.

**2. Citation: P0, WRONG. Claim: P1, unverified. A 'genuine shared ledger' serving DSCSA.** 00-intro.qmd:155-159.
- Present claim: at least one production system serving the mandate is a shared ledger. This sits awkwardly with preface.qmd:69-80.
- Citation error: `fda2023dscsa` is titled as FDA's final report, but its URL (media/168283) opens the MediLedger pilot's own report, submitted by AmerisourceBergen. FDA's final report is media/168307, already cited as `fda2023pilot`. A pilot report supports neither a production claim nor preface.qmd:59-62.
- Claim: NABP bought the MediLedger verification product on 14 Jun 2023 for its Pulse platform, so it was transferred, not closed. Pulse reportedly verifies through the industry's Verification Router Service [S]. I could not establish whether a ledger remains underneath; pulse.pharmacy refused access.
- Sources: https://www.fda.gov/media/168283/download [O]; https://www.fda.gov/media/168307/download [O]; https://nabp.pharmacy/news/news-releases/nabp-acquires-patient-safety-tool-from-chronicled-inc/ [O]. Confidence: high on citation and sale, low on architecture.
- Change: repair the entry; delete the clause unless a current primary source is found (sentence).

**3. P1, INCOMPLETE. DSCSA phase-in.** preface.qmd:59-62; 00-intro.qmd:155-157.
- Now: exemptions for eligible trading partners ended 27 May 2025 (manufacturers, repackagers), 27 Aug 2025 (wholesalers) and 27 Nov 2025 (dispensers with 26 or more relevant full-time employees). In August 2026 FDA extended the small-dispenser exemption to 27 Nov 2027. It covers owners with 25 or fewer pharmacists and qualified technicians, and certain requirements only.
- Enforcement: a law firm describes an April 2026 letter to a medical spa as apparently the first DSCSA warning letter to a dispenser. It concerned unauthorized sourcing and missing identifiers, not interoperable exchange.
- Sources: https://www.fda.gov/media/182584/download [O]; https://www.fda.gov/drugs/drug-supply-chain-security-act-dscsa/waivers-and-exemptions-beyond-stabilization-period [O, current to 26 Aug 2026]; https://www.sidley.com/en/insights/newsupdates/2026/04/us-fda-issues-first-drug-supply-chain-security-act-warning-letter-targeting-a-dispenser [O]. Confidence: high.
- Change: two sentences.

**4. P1, MISSING. Final EDPB blockchain guidelines.** 10-onchain-data.qmd:1415-1472 and 1508-1523.
- Now: version 2 of Guidelines 02/2025 was adopted in July 2026. It advises against registering personal data on-chain in clear, encrypted or hashed form; says erasure must be satisfied by design; prefers permissioned chains; and suggests other tools where strong integrity is unnecessary. It also accepts keyed hashes and commitments as possible safeguards.
- Effect: strongly supports the chapter. 'Unsettled research question' remains fair technically, but the regulator's position is now explicit.
- Source: https://www.edpb.europa.eu/system/files/2026-07/edpb_guidelines_202502_blockchain_v2_en.pdf [O]. Confidence: high.
- Change: one paragraph and a citation.

**5. P1, INCOMPLETE. Deployment evidence.** preface.qmd:97-117; 01-consensus-problem.qmd:1007-1030.
- Now: Yaghobian et al., JMIR, 7 Oct 2026, searched literature to February 2026. Of 892 studies with an implemented or evaluated artifact, 418 were prototypes, 455 simulations or benchmarks, 18 pilots and 1 an operational deployment. Maturity did not shift as publication grew. The deployment is a Thai network reported across more than 350 hospitals.
- Caveats: this counts publications, not systems, and there was no formal risk-of-bias assessment. Its 1 in 892 should not be compared directly with Ng's 9 in 415, because the inclusion criteria differ.
- Shaikh et al. (2025), 82 studies, also reports few systems integrated into clinical production. Its favorable effectiveness claims rest largely on test or simulated data.
- **The book's claim stands and is strengthened.** I found no randomized trial with patient outcomes.
- Sources: https://doi.org/10.2196/96098 [O, abstract and full text via Europe PMC]; https://pmc.ncbi.nlm.nih.gov/articles/PMC12071524/ [O]. Confidence: high.
- Change: two or three sentences in the preface, one in chapter 1.

**6. P1, MISSING. ICH E6(R3).** The trial ledger is the running case, yet E6(R3) appears nowhere in the .qmd or .bib files. Best location: 02-cryptographic-primitives.qmd:1044-1050, beside Part 11.
- Now: EMA applied the principles and Annex 1 from 23 Jul 2025; FDA published them 9 Sep 2025. FDA published final Annex 2 on 3 Dec 2026; EMA applies it from 15 Jan 2027. Section 4 covers data governance, including metadata, audit trails and corrections. The ICH text (Principles and Annex 1) contains neither 'blockchain' nor 'distributed ledger'.
- Add FDA's October 2024 final guidance on electronic systems, records and signatures. I found no later replacement.
- Sources: https://www.federalregister.gov/documents/2026/12/03/2026-24478/e6r3-good-clinical-practice-annex-2-international-council-for-harmonisation-guidance-for-industry [O]; https://www.ema.europa.eu/en/ich-e6-good-clinical-practice-scientific-guideline [O]; https://database.ich.org/sites/default/files/ICH_E6%28R3%29_Step4_FinalGuideline_2025_0106.pdf [O]; https://www.govinfo.gov/content/pkg/FR-2024-10-02/html/2024-22562.htm [S]. Confidence: high.
- Change: one paragraph.

**7. P2, INCOMPLETE. WHO network.** preface.qmd:46-53; 00-intro.qmd:152-155.
- Now: on 1 Oct 2026 WHO listed 85 participants, of which 34 were onboarded, 33 in progress and 18 in discussion. The headline 'over 80 countries' therefore overstates production use. IOM joined in March 2026. WHO's undated FAQ still limits current use to COVID-19 certificates. A wallet initiative for ASEAN states will start with digital vaccination certificates.
- Sources: https://worldhealthorganization.github.io/smart-trust/index.html [O]; https://www.who.int/initiatives/global-digital-health-certification-network/global-digital-health-certification-network-faqs [O]; https://www.who.int/news/item/26-03-2026-who-welcomes-iom-into-the-global-digital-health-certification-network [O]; https://www.who.int/news/item/23-03-2026-who-and-partners-launch-new-initiative-to-expand-use-of-digital-health-wallets [O]. Confidence: high on counts.
- Change: two sentences.

**8. P2, INCOMPLETE. SMART Health Cards.** preface.qmd:53-57; 00-intro.qmd:148-152.
- 'Into the hands of hundreds of millions' overstates the sources, which count people with *access*: 150 million or more (VCI) and 225 million in the US (Microsoft). Both are self-reported [S]. The cited specification was not checked for a count.
- Successor: SMART Health Links underlie CMS's check-in program, which listed seven EHR vendors as available on 30 Jul 2026.
- Sources: https://www.cms.gov/initiatives/health-technology-ecosystem/overview/health-tech-ecosystem-categories/provider-kill-clipboard-guide [O]; https://www.microsoft.com/en-us/industry/microsoft-in-business/?p=67852 [S]. Confidence: moderate.
- Change: 'made available to', plus one sentence.

**9. P2, INCOMPLETE. European medicine verification.** preface.qmd:57-59.
- 'Since 2019 ... across an entire continent' is too broad. Greece and Italy had extended transitions. Italy reportedly connected in May 2026, with stabilization to February 2027. The system also covers only participating countries.
- Sources: https://rm.coe.int/emvo-and-emvs-update/48802ba1b6 [S; fetch refused]; https://www.iconplc.com/insights/blog/2026/07/14/italys-new-serialisation-framework-navigating-transition-hybrid-model [S]. Confidence: moderate.
- Change: 'across most of the European Union', and add a citation; none is present.

**10. P2, MISSING. Credentials and wallets.** preface.qmd:129-131.
- W3C Verifiable Credentials 2.0 became a Recommendation on 15 May 2025. EU states must offer a wallet by 24 Dec 2026. An 18 Dec 2026 analysis found seven of 27 running government apps with credentials, none certified.
- Sources: https://www.w3.org/news/2025/the-verifiable-credentials-2-0-family-of-specifications-is-now-a-w3c-recommendation [O]; https://www.atlanticcouncil.org/dispatches/who-owns-the-identity-layer-europes-wallet-deadline-and-the-digital-sovereignty-test/ [O]. Confidence: high on standard and deadline, moderate on counts.
- Change: two sentences. Recheck wallet status before publication.

**11. P3, INCOMPLETE. European Health Data Space.** 10-onchain-data.qmd:1435-1440. Add dates: in force 26 Mar 2025; key implementing acts due March 2027; main obligations from March 2029, further categories March 2031. Source: https://health.ec.europa.eu/ehealth-digital-health-and-care/european-health-data-space-regulation-ehds_en [O]. Confidence: high. One sentence.

## Checked and still correct

- FDA selected 20 pilots (preface.qmd:71) [O].
- FDA's January 2024 guidance recommends EPCIS and never names blockchain [O].
- The 2023 MediLedger sale and move to financial reconciliation [O]. The company's present status is unverified: mediledger.com now serves an unrelated football site, which does not itself prove closure.
- WHO's network uses public-key infrastructure [O].
- Few blockchain health systems reach clinical use [O].
- Keeping personal data off-chain is sound; EDPB agrees [O].

## Considered, not recommended

- C2PA: no health-specific requirement found [S]; media provenance is peripheral.
- US mobile driver's licenses: counts change quickly and add no health argument.
- EU AI Act: high-risk duties reportedly deferred to December 2027 and August 2028 [S]. At most a clause in finding 1.
- FDA's drug AI credibility guidance: no final version found [S].
- New EU pharmaceutical legislation (in force 23 Dec 2026, mostly applicable 24 Dec 2028) [O]: its safety-feature provisions were not verified.
- Verifiable Credentials 2.1: still a draft [S].

## Not checked or unresolved

- Whether Estonia still runs KSI on health records. Searches returned mostly 2016 material. Date the claims at preface.qmd:62-66 and 00-intro.qmd:159-163 (P2, sentence) rather than using the present perfect.
- The Ng, Lacson, Fang, Chandak, Phuyal and Semenzin figures were compared with the project's citation file, not reopened.
- HIPAA's Privacy Rule was amended 19 Nov 2026 (compliance 19 Jul 2027). I read only its summary, which concerns access and care coordination. Separately, 10-onchain-data.qmd:1417-1420 implies HIPAA presumes eventual destruction of data; verify that against the regulation.
- EMVO's primary slides and non-English deployments were not examined.
- Chapters 01 to 10 were searched by keyword and relevant passages read, not read in full.
