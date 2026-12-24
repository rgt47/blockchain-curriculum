# Plan: Updating the Book to the State of the Technology, December 2026
*2026-12-21 18:44 PST*

> **Status, 22 December 2026.** The Phase 1 corrections have been made in the
> chapters. For item 1.2 the code was corrected, as option A in section 8. The
> sources labeled R in Phase 1 were reopened before use. Phase 2
> has also been made. It includes the short signature notice of section 5.1,
> the dated page of section 7, and removal of the `source-rmd/` mentions.
> Phase 3 has not begun. File names and line numbers refer to the chapters as they stood
> on 21 December 2026, before the corrections.
>
> **Status, 23 December 2026.** Items 1 and 6 of Phase 4 have been made. Item 1
> uses Tables 4 and 6 of arXiv:2602.19520, which were read in the paper. The
> data in that preprint end in December 2025.
>
> **Status, 24 December 2026.** Item 2 of Phase 4 has been drafted in
> `05`. It uses the published counts of Lee and Kim (AFT 2026), and it adds
> a simulation of our own. Item 3 has also been drafted in `05`. Items 4
> and 5 have not begun.
>
> **Addition to item 1.1.** Section 11 of Nakamoto (2008) gives five
> confirmations, not six, for q = 0.10 and a tolerance of 0.1 percent. The
> exact formula gives six. The chapter now states both results.

## 1. Method and evidence

Five reviews compared the chapters with current sources. The preface,
introduction and chapters 1 to 10 were read in full. Health and regulatory
claims inside the chapters were located by keyword search. The full reports,
with source addresses, are in `docs/currency-review-2026-12/`.

Each item below carries one of three evidence labels.

- **V**: verified directly for this plan, by opening the primary source or by
  running the calculation.
- **R**: a reviewer reports having opened the source. It was not reopened.
- **S**: seen only in a search summary. It must be confirmed before use.

## 2. Principal findings

1. **Most of the mathematics is durable.** Quorum counting, the birthday
   bound, the base-fee rule, swap formulas and the selfish-mining formula all
   remain correct.
2. **Many of the most serious defects are errors, not outdated facts.** They
   were wrong in July 2026 as well. They can be corrected now.
3. **The treatment of digital signatures is the most time-sensitive topic.**
   Events between 1 and 18 December 2026 changed the outlook for
   elliptic-curve signatures. Several related decisions are due in January
   2027.
4. **The central claim about health care is supported by newer evidence.**
   A 2026 review of 892 studies classified one as an operational deployment
   (R).

## 3. Phase 1: corrections that do not depend on current events

These can begin immediately.

| # | Location | Present text | Correction | Evidence |
|---|---|---|---|---|
| 1.1 | `03`:692-728, 913-928, 1337-1343 | Nakamoto's Poisson calculation is treated as exact, and Grunspan and Perez-Marco are said to place it 'on firm footing' | They correct it. For q = 0.10 and z = 6 the exact probability is 0.00059, not 0.00024. One in a million requires depth 12, not 11. | V |
| 1.2 | `02`:628-660, 862-865, 2066-2071 | The Merkle root changes if any record is added | In the printed code, records (a, b, c) and (a, b, c, c) give the same root. An internal node is also accepted as a record. Add leaf and node prefixes and handle odd nodes differently. | V |
| 1.3 | `07`:615-622 | Price doubling costs about 2 percent and a four-fold move about 6 percent | The book's own formula gives 5.7 and 20.0 percent | V |
| 1.4 | `07`:1489-1494 | A 50 percent move is 'survived comfortably' at 20 percent fees | The net result is a loss of 0.38 percent. Break-even is a fee yield of 24.6 percent. | V |
| 1.5 | `10`:896-899 | The poorest 90 percent hold a 'negligible fraction' | The plotted data give 23 percent | V |
| 1.6 | `10`:1213-1215 | Any Brier score below 0.25 is informative | This holds only for a base rate of 0.5. Always forecasting a 10 percent base rate scores 0.09. Add a skill score. | V |
| 1.7 | `07`:79-90, 895-903, 1669-1671 | The World Bank pandemic bonds paid late and partially for Ebola | Ebola funds of $61.4 million came from a separate cash window. The insurance payout of $195.84 million was for COVID-19. | V |
| 1.8 | `02`:1394-1405 | Bitcoin's low-s rule was enforced through SegWit | BIP 62 and BIP 146 were closed without activation. SegWit removed signatures from the transaction identifier. | V, R |
| 1.9 | `02`:1445-1449 | MuSig2 commits to all keys before nonces are revealed | It weights each key by a hash of the key list. Nonces may be exchanged before the signers are fixed. | V |
| 1.10 | `02`:1413-1414 | The Schnorr protocol was met 'earlier' | It appears later in the chapter | V |
| 1.11 | `02`:1780-1793 | The chapter 'established' that the hash is a random oracle | The tests are consistent with that assumption and do not establish it, as lines 127-132 state | R |
| 1.12 | `01`:192-195, 496-500, 606-607, 1301-1305 | No protocol works below 3f+1 participants, and PBFT is the template for 'every' permissioned chain | State the conditions: unsigned messages, or an asynchronous or partially synchronous network. Fabric commonly uses Raft, which is not Byzantine tolerant. | R |
| 1.13 | `05`:299-334, 376-386, 1183-1190 | Mining hardware is 'general-purpose' and keeps its value, and an attack is priced at 0.51 of existing hash rate | Bitcoin hardware is specialized. An outside attacker must add more than the honest rate. | R |
| 1.14 | `05`:615-634, 702-713, 926-937 | Selfish mining above the threshold is profitable | It is not more profitable than honest mining until difficulty adjusts | R |
| 1.15 | `07`:639-642 | Loss versus rebalancing is another name for impermanent loss | The two use different benchmarks | R |
| 1.16 | `08`:757-787, 878-879 | The builder auction is sealed-bid, and private order flow prevents sandwich attacks | Relays publish bids. A 2026 study identifies 30,607 sandwich attacks on Ethereum against transactions intended to be protected. | R, V |
| 1.17 | `09`:1006-1027, 1070-1072 | One restaked bond is exposed to several services at once | This describes the original design. EigenLayer now assigns each portion of stake to one operator set. | V (design) |
| 1.18 | `09`:616-631 | Attestation committees are drawn in proportion to stake | Ethereum shuffles validators uniformly and weights votes by balance | R |
| 1.19 | `10`:1417-1421, 1175-1177 | HIPAA presumes eventual destruction, and an earlier chapter treats perpetual funding | The amendment section grants no deletion right. No chapter treats perpetual funding. | R |
| 1.20 | `00`:155-159 and `references.bib` | A production supply-chain system is a shared ledger, cited to an FDA final report | The cited address opens an industry pilot report. Remove the claim unless a current source is found. | R |

Item 1.2 needs one decision, given in section 8.

## 4. Phase 2: outdated passages with settled replacements

| # | Location | Update | Evidence |
|---|---|---|---|
| 2.1 | `preface`:132-143; `00`:163-166 | The US rule requiring source attributes for predictive algorithms is being withdrawn. The HTI-5 final rule of 28 October 2026 takes effect on 28 December 2026. Delete 'not in doubt'. | V |
| 2.2 | `preface`:59-62 | Supply-chain tracing exemptions ended in stages during 2025. Small dispensers are exempt from certain requirements until 27 November 2027. | R, V (small dispensers) |
| 2.3 | `10`:1415-1523 | Final European data-protection guidelines on blockchain were adopted on 7 July 2026. They treat hashes of personal data as personal data. They advise against recording personal data on a chain in clear, encrypted or hashed form, and prefer keyed hashes or commitments where a record is necessary. This supports the chapter. | V |
| 2.4 | `preface`:97-117; `01`:1007-1030 | Add the October 2026 review of 892 studies. Do not compare its rate directly with the earlier 9 of 415, because the inclusion criteria differ. | R |
| 2.5 | `02`:1044-1050 | Add ICH E6(R3) and FDA's 2024 guidance on electronic records. The book's running example is a trial, and it does not cite E6(R3). | R |
| 2.6 | `06`:178-183, 482-483 | Since May 2025 an externally owned account can delegate to contract code (EIP-7702). | V |
| 2.7 | `06`:855-879 | Since December 2025 the blob fee has a reserve price tied to the execution base fee (EIP-7918). The maximum is 21 blobs per block. | V |
| 2.8 | `06`:535-555, 730, 1156-1158, 1414-1421 | Update the gas limit and finality time, and note that clients may discard old history. | R |
| 2.9 | `09`:286-347 | Describe slashing as a small initial penalty plus one that grows with the share of stake slashed. This supports the chapter's theme of correlated loss. | V |
| 2.10 | `07`:240-241, 327-331, 679-681, 923-928 | Revise claims about oracle attacks, the dominant exchange design, the largest lenders and the backing of Dai. | R, S |
| 2.11 | `05`:838-862 | Add dated figures for mining-pool concentration. | R |

## 5. Phase 3: topics to revise after known dates

Rewriting these passages now would probably require a second revision within
weeks.

| Date | Event | Passage affected |
|---|---|---|
| 28 Dec 2026 | HTI-5 rule takes effect | Item 2.1 |
| 8 Jan 2027 | Ruling due in the Tornado Cash prosecution (R) | `10`:670-693 |
| 18 Jan 2027 | US stablecoin rules take effect (R) | `07`:915-922 |
| 26 Jan 2027 | Ethereum's Glamsterdam upgrade: builder separation in the protocol, block access lists, higher gas limit (V for date) | `08`:684-695; `06`:413-435 |
| 26 Jan 2027 | Possible suspension of attester slashing (draft EIP-8560, V) | `09`:403-441, 513-568 |
| End of Jan 2027 | Bitcoin developers' draft post-quantum proposals (S) | `02`:1508-1558 |
| Undated | Revised NIST timeline, announced as coming 'soon' (V) | `02`:1508-1558 |

### 5.1 Digital signatures

The present text declines to name a post-quantum scheme because the field is
'still settling'. That reason no longer holds.

**Established facts**

- NIST published three post-quantum standards in August 2024 (R). Two of
  them, ML-DSA and SLH-DSA, are signature schemes.
- NIST's transition report was finalized in October 2026 (V). The reviewer
  reports that it deprecates ECDSA after 2030 and disallows it after 2035.
- On 3 December 2026 NIST said that it will soon issue a more aggressive
  timeline (V).
- On 2 December 2026 US agencies said that AI companies had disclosed
  discoveries affecting some cryptography in use. The agencies did not
  consider this an immediate and widespread threat (V).
- On 6 December 2026 the Ethereum Foundation advised treating the BN254 curve
  as insecure against classical attackers (V). Many zero-knowledge systems
  use that curve. The notice says that Ethereum's base layer is not at risk.
- The draft EIP-8560 states that validators will stop using BLS signatures at
  a later upgrade, which has no date (V).

**Not established.** Two searches found no published classical attack on
Bitcoin's curve at its full size. Technical details of the companies'
discoveries have not been released (S).

**Recommended treatment**

1. Insert a short dated notice now. It should say that elliptic-curve
   signatures are being replaced, name the two standards, and state that the
   2^128 figure describes the best published attack.
2. Rewrite the section after the January dates. Teach a signature by its
   function, which is that only the key holder can sign and anyone can verify.
   Present ECDSA and Schnorr as worked examples of one generation.
3. Add a short, simple hash-based signature example. It needs only hash
   functions, which the chapter already teaches, and no new algebra.
4. Revise the 'harvest now, forge later' passage. The archival risk is a
   backdated signature. A trusted timestamp made beforehand preserves the
   evidence (R).

## 6. Phase 4: additions with teaching value

These are optional and listed in order of recommendation.

1. **Calibration of prediction markets** (`10`). Three 2026 preprints supply
   data for the chapter's Brier-score material (R).
2. **Monero and Qubic, 2025** (`05`). A real test of the selfish-mining
   formula. It predicts a 24.56 percent share where 25.75 percent was observed
   (R).
3. **Subsidy and fees** (`05`). The term 'security budget' is used but not
   explained. Fees were about 0.8 percent of recent miner revenue (R).
4. **Liquidations of October 2025** (`07`). A comparison of oracle designs
   under stress (R).
5. **Flawed implementations of sound proofs** (`02`). Implementation error is
   absent from the nominal type-one error rate (R).
6. **Nakamoto (2008) as first reading** (`00`:376). The paper is cited
   throughout but is missing from the 'Recommended reading' list (V).

## 7. Keeping the book current

1. **Collect changing values in one place.** Add a dated page, 'State of the
   Technology', for hash rate, pool shares, fork dates, validator counts and
   regulatory deadlines. Chapters would refer to it.
2. **Attach a date to every remaining changing claim.** Replace 'currently'
   and 'today' with a month and year.
3. **Review the dated page before each term.** Chapter prose would then need
   revision only when a mechanism changes.

**Recommended exclusions.** Token prices, software version numbers, pending
legislation, the OP_RETURN dispute and exchange thefts. They change quickly
and add no mathematics.

## 8. Decisions required

1. **Merkle code (item 1.2).** Option A corrects the code. Option B keeps the
   flaw and makes finding it an exercise. Option A is recommended, with the
   flaw described in Exercise 4. Readers may reuse the printed code.
2. **Signature section (5.1).** The recommendation is a short notice now and
   a full rewrite after January. The alternative is one rewrite now, with a
   probable second revision.
3. **Dated page (section 7).** This adds a page to the book's structure.
4. **`source-rmd/`.** The preface tells readers that this directory
   accompanies the book, and `credits` also mentions it. It is excluded from
   the repository. Either publish it
   or remove the statement.

## 9. Verification for each phase

- Reopen every source labeled R or S before its claim enters the text.
- Recompute every number that appears in revised prose.
- Render HTML and PDF, and compare saved output with the previous version.
  Only the chunks that were edited should change.
- Confirm that citations and cross-references resolve.

## 10. Limitations of this review

- The reviewers' web-search allowance ran out, so some follow-up searches were
  not made.
- Several papers were read only as abstracts.
- Most health-literature counts already in the book were not rechecked against
  the original papers.
- The current status of Estonia's health-record timestamping is unknown.
- The absence of a published attack in two searches is not evidence that none
  exists.
