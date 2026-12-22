# Review A: Proof-of-work chapters (03, 04, 05)
*2026-12-21 18:36 PST*

Evidence labels: [O] page or API opened; [S] search result only; [C] computed here. Line numbers refer to the current .qmd files. No repository file was edited.

**Summary.** These chapters contain few dated Bitcoin statistics, so little is stale. The main problems are technical errors that predate 2026 and missing recent cases. Fix 1 to 4 first.

## Findings

**1. 03:1337-1343, 03:692-728, 03:913-928. WRONG. P0.** The text says Grunspan and Perez-Marco put the Poisson mixture 'on firm footing'. Their abstract says they correct Nakamoto's analysis and that more confirmations are needed [O, https://arxiv.org/abs/1702.02867]. The attacker's block count over z honest blocks is negative binomial, not Poisson.

- At q = 0.10, z = 6: Nakamoto 0.000243, exact 0.000591 [C, closed form; one million simulated races gave 0.000591].
- 'Six confirmations below one in a thousand' survives. 'One in a million at depth eleven' does not. Exact is 2.7e-6 at 11, and depth 12 is required [C].
- *Change:* correct the annotation (sentence), add a paragraph and the one-line exact formula `pbeta(4*q*(1-q), z, 0.5)`, and revise 913-928. The Monte Carlo check at 831 also assumes Poisson, so it cannot detect this. Exercise 4 (1261-1270) will expose it: a direct race at q = 0.25, z = 6 gives 0.069, not 0.050 [C]. Confidence high.

**2. 05:376-386, repeated in the tables at 05:1183-1190. WRONG. P0.** Mining hardware is called 'general-purpose' and said to retain almost all its value. Bitcoin mining uses specialized hardware [O, https://www.jbs.cam.ac.uk/2026/paying-for-bitcoins-security-as-the-subsidy-fades/, 20 October 2026]. Budish (QJE 2025) treats loss of the attacker's capital value as a distinct case, tied to collapse of the system or to law [O, abstract, https://ideas.repec.org/a/oup/qjecon/v140y2025i1p1-62..html]. *Change:* rewrite the paragraph. Recovery is doubtful for specialized hardware if the attack lowers the coin price. `budish2025trust` is already in references.bib. Confidence high.

**3. 05:299-334, 05:954-960. WRONG in part, INCOMPLETE. P1.**

- The helper prices 0.51 of existing hash rate. An outside attacker adding new hash power needs more than 1.0 times the honest rate. The 0.51 figure holds only if existing miners are diverted.
- The helper gives about $98 million per day, but line 958 says 'millions of dollars per day' [C].
- The illustrative $0.02 per TH/s-hour is about 22 times gross mining revenue of $21.76 per PH/s-day on 20 December 2026 [C, using a Hashrate Index figure relayed by trade press, O, https://finwire.io/news/crypto-news/bitcoin-hashrate-hits-five-week-low-as-miners-add-86-btc-to-reserves].
- At that revenue rate, matching the network costs roughly $21 million per day [C]. Cambridge reports negligible SHA-256 hash rate for rent, and hardware costs in the tens of billions of dollars (source in item 2). Rental pricing therefore suits small chains, not Bitcoin.
- *Change:* one paragraph, new defaults (about 9.6e8 TH/s), and an explicit multiplier. Confidence high.

**4. 05:615-634, 05:702-713, 05:762-784, 05:926-937. INCOMPLETE. P1.** Relative revenue above alpha is presented as profit. Withholding is not more profitable than honest mining until difficulty adjusts [O, abstract, https://arxiv.org/abs/1805.08281]. A peer-reviewed 2026 paper reports tens of weeks to break even in the classic case [O, abstract, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.AFT.2026.29]. *Change:* one paragraph, with a cross-reference to the controller in chapter 4. Confidence high.

**5. 05, after 784. MISSING: Monero and Qubic, 2025. P1.** A direct test of the chapter's formula. Lee and Kim (AFT, October 2026) report [O, https://arxiv.org/html/2512.01437v5]:

- Qubic averaged 23.4% of hash rate, and 28.3% in ten suspected withholding periods. Its share exceeded 50% only in brief hourly intervals, never in daily or weekly aggregates.
- With gamma near 0, the Eyal-Sirer formula predicts 24.56% revenue at 28.33% share. The book's formula gives 24.56% [C].
- The observed main-chain share was 25.75%. Reward stayed 4.0% below honest mining after later difficulty effects.
- Separately, an 18-block reorganization on 14 September 2025 reversed about 117 transactions, beyond Monero's 10-block lock. The Block states that responsibility was not established [O, https://www.theblock.co/post/370628].
- *Change:* a subsection plus an exercise. Confidence high.

**6. 05:838-862. INCOMPLETE. P1.** Pool concentration is described without numbers. For the month to 21 December 2026, Foundry found 24.0% of blocks, AntPool 21.9% and F2Pool 15.2%, or 61.1% together. Foundry's one-year share is 27.6% [O, https://mempool.space/api/v1/mining/pools/1m and /1y; shares C]. Cambridge reports 60.8% for the top three and warns that shared block templates understate concentration (source in item 2). *Change:* one paragraph. Note that a pool's share is not one owner's hash rate, and that Cambridge reports no observed selfish mining on Bitcoin mainnet. At q = 0.276 the exact depth for one in a thousand is 25 [C]. Confidence high.

**7. 05, new subsection near 05:864. MISSING: subsidy and fees. P1.** 'Security budget' is never explained.

- The subsidy is 3.125 BTC. It falls to 1.5625 at block 1,050,000, estimated for April 2028 [S].
- Height was 981,126 on 21 December 2026 [O, mempool.space API].
- Fees were 0.81% of miner revenue over the last 4,320 blocks [C from O, https://mempool.space/api/v1/mining/reward-stats/4320], and 0.67% over the 90 days to 4 October 2026 [O, Cambridge].
- *Change:* a short section citing Cambridge and Budish. Confidence high.

**8. 04:755-771. INCOMPLETE. P2.** 'Difficulty has fallen' lacks a current example. Difficulty was 148.26T on 25 December 2025 (UTC) and 134.68T after the 12 December 2026 adjustment, a 9.2% fall. Thirteen of 25 adjustments so far in 2026 were downward [C from O, https://mempool.space/api/v1/mining/difficulty-adjustments/1y]. The 30-day mean hash rate fell about 7%, from 1,036 to 960 EH/s [C, same API]. *Change:* two dated sentences. Confidence high.

**9. 04:884-965 and 03:455-464. MISSING real fork data. P2.** On 23 March 2026 Foundry's branch displaced two blocks, from AntPool and ViaBTC, at heights 941881 and 941882. The previous two-block case listed there was May 2023 [O, https://mirror.b10c.me/bnoc-xyz/2026-03-23-two-block-reorg-at-height-941880-id97.html]. That thread cites public stale-block datasets. *Change:* paragraph plus exercise. Confidence high on the event, moderate on rarity.

**10. 04:534-561 and 04:1101-1105. INCOMPLETE. P2.** The controller trusts miner-set timestamps, and the timewarp attack exploits this. BIP 54 states that a majority attacker could drive difficulty to its minimum within 38 days. Its status is Complete [O, https://raw.githubusercontent.com/bitcoin/bips/master/bip-0054.md]. The Bitcoin Core implementation, which excludes mainnet activation, was still open when checked on 21 December 2026 [O, https://api.github.com/repos/bitcoin/bitcoin/pulls/35793]. *Change:* one paragraph. Confidence high.

**11. 05:973-1000. MISSING case. P2.** On 25 April 2026 a software flaw let invalid Litecoin transactions onto one branch, and a 13-block reorganization removed them. Some swap services reported losses [O, https://www.theblock.co/post/398892/litecoin-rewrites-three-hours-of-history-to-undo-its-first-major-privacy-layer-exploit]. This is deep reversal without a majority attack, which the q-and-z model omits. *Change:* two sentences. Confidence high on the event. Whether the flaw was already known is disputed.

**12. 05:838 or 05:192. MISSING: Stratum V2. P3.** Pools holding at least 75% of hash rate joined the working group in May 2026 [O, https://forklog.com/en/news/major-bitcoin-pools-back-stratum-v2-adoption]. In mid-2026 a vendor tracker found effectively one production pool accepting miner-built templates [O, https://d-central.tech/stratum-v2-deployment-tracker/]. *Change:* one sentence. Confidence moderate.

**13. Energy. MISSING. P3.** Chapter 1 (01:958, 01:985) is qualitative only. Cambridge estimated 138 TWh per year, about 0.5% of world electricity [O, https://www.jbs.cam.ac.uk/2025/cambridge-study-sustainable-energy-rising-in-bitcoin-mining/]. A preliminary update gives about 190 TWh annualized for December 2025 [O, trade press, https://theenergymag.com/news/market-news/bitcoin-energy-consumption-mix-cambridge-eif]. *Change:* one sentence. Confidence moderate.

## Checked and still correct

- 2016-block epoch and ten-minute target (03, 04), consistent with BIP 54.
- Selfish-mining closed form and thresholds (05:608-624). The 2026 AFT paper uses the same formula.
- Optimal policies lower the threshold (05:762-784) [O, https://arxiv.org/abs/1507.06183].
- A majority cannot forge signatures or change issuance (05:285-297). The table at 05:227-232 should credit issuance to node validation rules, not cryptography (P2, one cell). Taproot also added Schnorr signatures, so 05:414-419 should not name ECDSA alone (P3, one clause) [O, https://raw.githubusercontent.com/bitcoin/bips/master/bip-0341.mediawiki].

## Considered, recommend not adding

- **OP_RETURN dispute and BIP 110.** Core 30.0 raised the default data limit to 100,000 bytes [O, https://bitcoincore.org/en/releases/30.0/]. BIP 110 was marked Closed on 9 August 2026 after a stalled chain split [O, https://raw.githubusercontent.com/bitcoin/bips/master/bip-0110.mediawiki]. A governance dispute that will date quickly.
- **Bitcoin Core versions.** The current major release is 32.1, October 2026 [O, https://bitcoincore.org/en/releases/32.1/]. Not durable.
- **Covenant proposals (CTV, OP_CAT).** I found no activation [S], and they lie outside scope.
- **'Selfish mining below 1%'** (ePrint 2026/893) [O, abstract]. A preprint assuming a state-level network adversary.
- **Fast difficulty adjustment** (ePrint 2026/1116) [O, abstract]. Too advanced.
- **November 2026 Stratum V1 hijacking** [O, trade press]. Thefts from miners, not consensus failures.
- **Hashprice records and the move to AI hosting.** Market news.

## Not verified

- Full texts of Budish, the AFT time-to-profit paper and the Cambridge PDF. I read abstracts or summary pages only.
- A current, sourced Bitcoin stale-block rate.
- Whether Monero adopted checkpoints by default, and whether Qubic has stopped mining Monero.
- Any 2026 majority attack on a smaller proof-of-work chain. Three searches found none.
- The claim at 04:743-749 that the [1/4, 4] clamp exists 'precisely' to limit oscillation. I did not research it.
- Dated claims outside Bitcoin, including the exposure-notification figures (03:950-984) and chapter 5's health citations.
- BIP 360 (post-quantum), searched only. It belongs with chapter 2.
