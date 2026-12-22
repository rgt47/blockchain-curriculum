# Review D: DeFi (ch. 7) and On-Chain Data (ch. 10)
*2026-12-21 18:44 PST*

I read both files in full and edited nothing in the repository. **[O]** = source opened (web pages through a summarizing fetch tool, PDFs as extracted text). **[S]** = search snippet only. Items marked **(internal)** are errors in the book's own arithmetic or logic, not staleness.

## P0: factually wrong

1. **07:79-90, 895-903, 1669-1671. The Ebola bond payout was 'delayed', 'partial and late'.** WRONG. The bonds paid nothing for that outbreak. A separate cash window paid US$61.4M. The bonds paid US$195.84M for COVID-19, allocated 2020-04-27, and the facility closed 2021-04-30. The text omits the trigger's requirement of 20 deaths in a second country. [O] https://www.worldbank.org/en/brief/2020/04/27/fact-sheet-pandemic-emergency-financing-facility [O] https://pmc.ncbi.nlm.nih.gov/articles/PMC7270368 [O] https://media.nature.com/original/magazine-assets/d41586-019-02415-9/d41586-019-02415-9.pdf Confidence high. Paragraph, plus two echoes. The corrected case is stronger.

2. **07:615-622. Doubling costs 'about two percent', a four-fold move 'about six percent' (internal).** WRONG. The book's formula gives **5.7%** and **20.0%**. Two percent is the 1.5-fold loss. 'Not catastrophic' also needs revision. Confidence high (rerun). Two sentences.

3. **07:1489-1494. A 50% move is 'survived comfortably' at 20% fees (internal).** WRONG. Loss 2.02%, 30-day fees 1.64%, net **-0.38%**. Break-even is about 24.6% annually. Confidence high (rerun). Sentence.

4. **10:896-899. The poorest 90% hold 'a negligible fraction' (internal).** WRONG. The plotted data give 23%. Confidence high (rerun). Sentence.

5. **07:240-241. 'Most DeFi exploits are, at root, attacks on the oracle'.** WRONG. In 2026 oracle manipulation was 45 of 379 incidents and under 1% of dollars, a total inflated by the Binance theft. [O] https://castlelabs.io/research/crypto-hacks Excluding exchanges, since January 2025: about 4%. [S] https://coinpaprika.com/education/defi-risks/ Counterexample: Balancer v2, 2025-11-03, a rounding error, over $100M. [O] https://blog.trailofbits.com/2025/11/07/balancer-hack-analysis-and-guidance-for-the-defi-ecosystem/ Oracles also fail by misconfiguration, as at Moonwell, February 2026. [S] https://www.theblock.co/post/390302/defi-lending-protocol-moonwell-hit-with-1-8-million-bad-debt-after-oracle-misconfiguration Confidence high on direction, medium on shares. Two sentences, and soften 07:290 and 07:1663.

6. **07:639-642. 'Loss versus rebalancing' is another name for impermanent loss.** WRONG. The benchmarks differ: fixed initial holdings versus a rebalanced portfolio. Risk-neutral expectations agree, and the two coincide over one step, but realized paths differ. [O] https://arxiv.org/abs/2208.06046 (section 8, already in the bibliography as `milionis2022lvr`). Confidence high. Two sentences.

7. **10:1213-1215. Any Brier score below 0.25 'is informative' (internal).** WRONG unless the base rate is 0.5. Always forecasting a 10% base rate scores 0.09 without skill. Confidence high (algebra). Two sentences adding a skill score.

## P1: materially stale or misleading

8. **07:915-922. Fiat stablecoins are 'auditable in principle'.** STALE. Final OCC (October 2026) and FDIC (2026-12-10) rules under the GENIUS Act take effect **2027-01-18**. The OCC rule requires full reserves, redemption within two business days and monthly examined reports. Issuer-paid interest is barred. [O] https://www.gibsondunn.com/the-genius-act-occ-finalizes-its-payment-stablecoin-framework/ [O] https://www.fdic.gov/news/press-releases/2026/fdic-board-approves-final-rule-implementing-genius-act Federal Reserve and some Treasury rules appear pending. [S] In the EU, MiCA's service-provider transition ended 2026-07-01. [O] https://www.esma.europa.eu/sites/default/files/2026-04/ESMA75-113276571-1679_Statement_on_the_end_of_transitional_periods_under_MiCA.pdf By 2026-09-30, 45 e-money tokens and no asset-referenced tokens had been issued. [O] https://www.eba.europa.eu/sites/default/files/2026-12/2b8940fd-27d2-435d-9623-a2624ab5f0a7/Report%20on%20stablecoin%20market%20developments.pdf Confidence high. Dated paragraph.

9. **07:923-928, 942. Dai is backed by 'volatile crypto assets'.** STALE. Dai fell with USDC in March 2023 through its one-to-one USDC module. USDC reached about $0.86. [O] https://www.federalreserve.gov/econres/notes/feds-notes/in-the-shadow-of-bank-run-lessons-from-the-silicon-valley-bank-failure-and-its-impact-on-stablecoins-20251217.html Dai now shares collateral with USDS. [S] Current shares are unverified. Confidence high on mechanism. Three sentences.

10. **07:327-331, 445, 1626-1631. Constant product is 'the dominant design', with a 'standard' 0.30% fee.** STALE. Uniswap v4 adds hooks, dynamic fees and an optional rather than built-in oracle. [O] https://app.uniswap.org/whitepaper-v4.pdf It carried about half of Uniswap volume in some 2026 months. [S] https://blockworks.com/insights/uniswap-data-dashboard-primer Launch date unverified. Confidence medium-high. Say 'the original design' and add two sentences.

11. **07:679-681. Aave and Compound are 'the two largest'.** STALE. Aave, then Morpho, with Compound about seventh. [S] https://defillama.com/protocols/lending Confidence medium-high. Sentence.

12. **07:869-875. TWAP manipulation cost rises 'by roughly a factor of N'.** INCOMPLETE. Under proof of stake, a proposer of consecutive blocks can avoid arbitrage losses, though short attacks on deep pools stay very expensive. [O] https://blog.uniswap.org/uniswap-v3-oracles Mackinga and colleagues dispute linear scaling. [S] https://eprint.iacr.org/2022/445 Confidence high. Two sentences, plus Exercise 5.

13. **10:1417-1421. HIPAA presumes data can be 'in the end destroyed'.** WRONG. Section 164.526 grants amendment, by appending or linking, and no deletion right. [O] https://www.govinfo.gov/content/pkg/CFR-2023-title45-vol2/xml/CFR-2023-title45-vol2-sec164-526.xml Confidence high for that section. Sentence.

14. **10:1446-1511. Hashes on the ledger.** INCOMPLETE. EDPB Guidelines 02/2025, final 2026-07-07, treat even keyed hashes as personal data and unsalted hashes as generally insufficient. Erasure must be possible by design (paras 52-54, 102-104). [O] https://www.edpb.europa.eu/system/files/2026-07/edpb_guidelines_202502_blockchain_v2_en.pdf The CJEU (EDPS v SRB, 2025-09-04) made identifiability depend on the recipient's means. [O] https://www.goodwinlaw.com/en/insights/publications/2025/09/alerts-technology-dpc-personal-data-or-not Confidence high. Paragraph, and amend the callout.

15. **10:1175-1177. A cascade 'met in the study of perpetual funding' (internal).** WRONG. No chapter treats it. Confidence high (searched). Sentence.

## P2: worthwhile additions

16. **07:773-785. Real cascades.** MISSING. On 2025-10-10 over $19B was liquidated. Binance priced USDe near $0.65 from its own market while other venues stayed near $1. [O] https://www.fticonsulting.com/insights/articles/crypto-crash-october-2025-leverage-met-liquidity On 2026-12-04/05 about $700M of DeFi debt was liquidated, with negligible bad debt at Aave. [O] https://governance.aave.com/t/market-report-aave-during-the-4-5-december-crash/26674 (affiliated source). Confidence high. Paragraph contrasting oracle designs.

17. **10:1271-1284. Prediction-market calibration.** MISSING. Three preprints: errors concentrate in thin contracts [O] https://arxiv.org/abs/2612.15568, political prices are compressed toward 50% [O] https://arxiv.org/abs/2602.19520, and favorite-longshot bias depends on contract grouping [O] https://arxiv.org/abs/2609.12878. Confidence medium. Paragraph and exercise. This is the best new teaching material.

18. **10:525-537. Clustering error rates.** INCOMPLETE. Against provider-reported mappings, full-cluster precision was 0.36 and recall 0.44. [O] https://arxiv.org/abs/2607.07414 (preprint). Confidence medium as a general rate. Two sentences.

19. **10:670-693. Legal status of mixers.** MISSING. The Fifth Circuit held immutable contracts unsanctionable, 2024-11-26. [O] https://www.sidley.com/en/insights/newsupdates/2024/12/fifth-circuit-issues-rare-finding Treasury delisted Tornado Cash 2025-03-21. [O] https://home.treasury.gov/news/press-releases/sb0057 Roman Storm was convicted on one count in August 2025. An acquittal ruling is due **2027-01-08** and retrial **2027-04-26**. [O] https://www.theblock.co/news/regulation/2026-12-15-us-court-jan-8-oral-ruling-tornado-cash-roman-storm-455725 Confidence high. Dated paragraph.

20. **10:695-712. Zcash.** INCOMPLETE. A circuit flaw found in May 2026 could have allowed undetectable counterfeiting. No exploitation was found. [O] https://www.theblock.co/news/ecosystems/2026-07-28-zcash-ironwood-upgrade-launching-new-shielded-pool-after-orchard-vulnerability-409934 Confidence high. Two sentences.

21. **07:929-943. Strategy-backed and synthetic tokens.** MISSING. USR depegged in March 2026 after 80M unbacked tokens were minted. [O] https://www.theblock.co/news/defi/2026-03-22-resolvs-usr-stablecoin-depegs-after-attacker-mints-80-million-unbacked-tokens-extracts-roughly-25-million-394582 xUSD depegged in November 2025 after a $93M manager loss. [S] https://decrypt.co/347285 Confidence high. Table row.

22. **10:1434-1441. European Health Data Space.** INCOMPLETE. It applies from 2027-03-26, and secondary use mostly from 2029-03-26. Its text never mentions blockchain or ledgers, which supports the book. [O] https://www.sanidad.gob.es/areas/saludDigital/espacioEuropeoDS/docs/OJ_L_202500327_EN_TXT.pdf (Official Journal PDF, Article 105). Confidence high. Sentence.

## P3: optional

23. **07:1616-1621. *Mastering Ethereum*.** STALE. The second edition (October 2025) has a DeFi chapter. [S] https://www.oreilly.com/library/view/mastering-ethereum-2nd/9781098168414/ Confidence medium. Sentence.

## Checked and still correct

- Swap, slippage and impermanent-loss formulas, and the cascade result (99.75% liquidated).
- Monero still uses ring signatures. No replacement date was set in late November 2026. [S]
- Erasure versus immutability remains unsettled.

## Considered, do not add

- **Binance theft** (2026-10-29, $6.36B, TRM Labs [O]) and **Bybit** ($1.5B, FBI [O]): custody failures, not DeFi mechanisms.
- **CLARITY Act**: Senate cloture failed 49-50 on 2026-09-15 [O]. Nothing settled to teach.
- **SEC/CFTC taxonomy** (2026-03-23 [O]), **tokenized assets** (SEC exemption, 2026-09-17 [O]), **perpetual venues** (about 13% decentralized [O]): outside the chapters' mathematics.
- **Prediction-market litigation**: unresolved [O].
- **Parametric insurance**: only a lead, Munich Re pandemic cover, February 2026 [S].

## Not checked

- The shared web-search budget ran out, so follow-ups on Monero, KelpDAO and tokenized Treasuries did not run.
- MiCA's 2024 stablecoin start date and the TerraUSD account were not re-sourced.
- Balancer's post-mortem returned 403. Its reported loss was $94.8M [S].
- The SRB and *Van Loon* opinions were read only in summary.
- Unverified: a Balancer Labs shutdown, 2026 USDT depeg claims.
- Health-economics and trial-payment citations were out of scope.
