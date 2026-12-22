# Review C: chapters 06, 08 and 09 against the state of Ethereum
*2026-12-21 18:38 PST*

All three chapters were read in full. No repository file was edited. **[O]** means I opened the source, **[S]** means I saw only a search summary. Most [O] pages were read through a fetch tool that summarizes. Consensus-spec files, the live block and the Nethermind PDF excerpts were read as raw text.

**Two dates govern timing.** Glamsterdam activates on mainnet on January 26, 2027 (epoch 505600), so it is not live yet. A core-developer call on December 22 is due to confirm or reject the attester-slashing pause (finding 1, listed under P1).

## P0: factually wrong now

**2. 06:178-183, 482-483, 504. An externally owned account holds no code.** WRONG since May 7, 2025 (Pectra). EIP-7702 lets such an account store a pointer to contract code, which then runs in the account's context. The claim that only these accounts originate transactions still holds. Source: eips.ethereum.org/EIPS/eip-7702 [O]. Confidence high. Change: table cell plus two sentences. For the consent example, note that one signature can delegate a hospital's account.

**3. 06:859-862, 877-879. Blob pricing is 'entirely separate' from the gas market.** WRONG since December 3, 2025 (Fusaka). EIP-7918 sets a reserve price for blob gas equal to 1/16 of the execution base fee, so the two controllers are coupled. Source: eips.ethereum.org/EIPS/eip-7918 [O]. High. Change: paragraph. It suits the chapter's control-system framing.

**4. 06:1156-1158. The base chain has 'near-immediate finality'.** WRONG. Finality takes about 15 minutes. Source: ethereum.org/roadmap/security [O]. High. Change: sentence.

**5. 08:689-742 (figure), 757-764, 878, 1237. The builder auction is sealed-bid.** WRONG for MEV-Boost. Relays publish bid values, and Yang, Nayak and Zhang describe an open ascending auction similar to an English auction. A theory paper notes that last-moment bidding can approximate a sealed first-price auction [S]. Under EIP-7732, bids are gossiped publicly, although off-protocol arrangements remain possible. Sources: arxiv.org/html/2405.01329v4 [O]; eips.ethereum.org/EIPS/eip-7732 [O]. High. Change: paragraph, figure label, table cell, exercise 5.

**6. 08:776-786, 879. With private order flow 'the sandwich opportunity never forms'.** WRONG as an absolute. A September 2026 study counts 30,607 sandwiches against protected transactions on Ethereum over three years, through order-flow auctions and reorganized blocks. Source: arxiv.org/abs/2609.28115 [O]. High. Change: paragraph. This is a direct example of the chapter's 'audit the protection claim' lesson.

**7. 09:1006-1011, 1022-1027, 1070-1072. One restaked bond is exposed to slashing by several services at once.** WRONG for EigenLayer as deployed. Its unique-stake rule makes each allocated portion slashable by only one operator set at a time. Slashing was scheduled for April 17, 2025, and most sources report it went live then. Sources: ELIP-002 in github.com/eigenfoundation/ELIPs [O]; CoinDesk, April 4, 2025 [O]. High on design, medium-high on date. Change: rewrite two paragraphs and the figure caption. **Keep the simulation.** Its loss measure, the share of services slashing, matches a bond split equally among services (my reading of the code). The correlated tail survives, but the 'leverage' argument weakens.

## P1: materially stale or incomplete

**1. 09:403-441, 513-516, 541-551, 568. Conflicting finality destroys at least a third of stake.** Correct today, but possibly suspended from January 26. Draft EIP-8560 would make blocks containing attester slashings invalid from Glamsterdam until a later fork, Izar, which has no date. The reason is that one recovered aggregate signing key could slash up to 131,072 validators. Proposer slashings continue. A December 18 working call agreed, and formal confirmation is pending. My inference: signed evidence would remain, but the automatic penalty behind the 0.34 coefficient would not operate. Sources: eips.ethereum.org/EIPS/eip-8560 [O]; pq.ethereum.org/updates [O]; consensus-specs PR 6043, open [O]. High on the proposal, unknown on the outcome. Change: callout after the decision. Teach the theorem as durable and its enforcement as a protocol setting.

**8. 09:286-347, 102-106. Slashing destroys the bond.** INCOMPLETE. Since Pectra the initial penalty is 1/4096 of effective balance. A second penalty scales with three times the share of stake slashed in the surrounding window, so an isolated fault costs little and a one-third fault costs everything. Source: consensus-specs, electra and bellatrix [O, raw]. High. Change: paragraph and figure label. The protocol itself prices correlation, which supports the chapter's main theme.

**9. 09:616-631, 649, 652-658. Committees are drawn in proportion to stake.** WRONG for Ethereum attestation committees, correct for Ouroboros and Algorand. Ethereum shuffles validators uniformly into committees and weights votes by balance. Only proposer and sync-committee selection is balance-weighted. This mattered little when balances were capped at 32 ETH, but the cap is now 2,048 ETH. Sources: consensus-specs phase0 and electra [O, raw]; EIP-7251 [O]. High. Change: paragraph. Unequal weights reduce the effective sample size, a design effect the reader knows.

**10. 08:684-695. Relays are trusted intermediaries.** Correct now, STALE on January 26. EIP-7732 places the builder's commitment and payment in the protocol and adds a 512-member payload timeliness committee. It removes the need for a trusted relay, not MEV. Sources: consensus-specs v1.7.0 mainnet config [O, raw]; EIP-7732 [O]. High. Change: paragraph.

**11. 08:768-774. Separation improves decentralization.** INCOMPLETE. It helps proposers while building has concentrated. For the seven days to December 22 (UTC), Titan built 53.8% of blocks, Quasar 16.2% and BuilderNet 15.0%. Two relays carried 64% of payloads. Source: relayscan.io [O]. High. Change: paragraph with a dated figure.

**12. 06:1025-1034, 1047, 1091-1094. Validity rollups need no trust beyond proof soundness.** INCOMPLETE twice over.

- On December 6, 2026 the Ethereum Foundation said the BN254 curve, used by many proof systems, should be treated as insecure even against classical attackers. Known attacks remain practically infeasible. Sources: blog.ethereum.org/2026/12/06/bn254-security-warning [O]; blog.zksecurity.xyz [O].
- Upgrade keys also matter. ETHBEAT, formerly L2BEAT, lists 13 rollups at Stage 0, 6 at Stage 1 and 3 at Stage 2. Several validity rollups are at Stage 0. Source: ethbeat.org/scaling/summary [O].

High on the warning, medium on the counts. Change: paragraph. Check chapter 2 for the same curve.

**13. 06:855-858. Blobs are 'stored by the consensus layer'.** INCOMPLETE. Since Fusaka, data-availability sampling (PeerDAS) means a node keeps a subset of the data, about one eighth. The maximum is 21 blobs per block since January 7, 2026, with a target of 14. Sources: consensus-specs config [O, raw]; ethereum.org/roadmap/fusaka [O]. High. Change: paragraph. The sampling argument is a natural exercise.

**14. 06:1414-1421. Every full node holds a complete copy of chain state 'in perpetuity'.** STALE. Since July 8, 2025 all execution clients can drop pre-Merge history. The conclusion survives in better form: deletion can never be guaranteed. Source: blog.ethereum.org/2025/07/08/partial-history-exp [O]. High. Change: two sentences.

**15. 06:730 (code), 535-555, 586. Gas limit of 30 million.** STALE. The live block I queried showed 60 million. The specification schedules 200 million from January 26. Fusaka also caps any transaction at 16,777,216 gas, which strengthens the bounded-termination argument. Sources: public node query and consensus-specs config [O, raw]; EIP-7825 [O]. High. Change: one constant and one sentence. Plotted results do not change, because usage is a fraction of the limit.

**16. 06:413-424, 435. Account-model execution cannot be parallelized without inspecting storage.** Correct now, INCOMPLETE from January 26. EIP-7928 requires each block to list the state it touches, which permits parallel execution. Source: eips.ethereum.org/EIPS/eip-7928 [O]. High. Change: two sentences.

**17. 09:1004-1012. EigenLayer.** STALE. The project is now listed as EigenCloud. DefiLlama reports $3.1 billion locked, against a reported 2025 peak near $22 billion [S]. A December 17 draft would end token emissions, and engineering is moving toward AI services. Sources: api.llama.fi [O]; defiprime.com [O]. Medium-high. Change: two sentences, presenting restaking as a case study and not a growing sector.

## P2: worthwhile additions

**18. 08 after 825, or 06:1165. MISSING: United States v. Peraire-Bueno.** After a November 2025 mistrial, the judge acquitted both brothers on November 16, 2026, finding no material misrepresentation in a $25 million exploit of sandwich bots through a relay. Sources: The Block [O]; CoinDesk [O]. High. Paragraph.

**19. 09:457-462. MISSING: finality in practice.** In December 2025 a Prysm fault cut participation to about 75%, with 248 of 1,344 slots missed, yet finality held. Finality was delayed in May 2023. Source: Nethermind report, August 2026 [O, excerpts]. High. Paragraph.

**20. 09, near 510. MISSING: signature risk.** The Foundation made post-quantum security its top priority on December 8 and favors a fork (Hegotá) in Q1 2027. Source: blog.ethereum.org/2026/12/08/pqai-2 [O]. High. Short paragraph.

**21. 09:603-606. Exit before penalty.** The exit queue is about 25 days. Glamsterdam's EIP-8061 uncaps exits and shortens the weak-subjectivity period from about 15.7 to 7.0 days. Sources: validatorqueue.com [O]; EIP-8061 [O]. High. Two sentences.

**22. 06:1086-1089. Single sequencers.** Correct. Add Base's two June 2026 outages, of 116 and 20 minutes. Source: houstonnewsbuzz.com [O], secondary. Medium. Sentence.

**23. 08:958-960. One percent is a common wallet default.** Likely STALE. Uniswap's wallet reportedly sets 0.5% to 5.5% automatically [S]. Medium-low. Sentence.

**24. 06:1793-1796, 08:1259, 09:1385. Reading pointers.** Correct for the 2018 edition. A second edition exists, with the EVM in chapter 14, consensus in 15, scaling in 16 and zero-knowledge proofs in 17. Source: masteringethereum.xyz [O]. High. Update the pointers and bibliography.

## P3: optional

- **09:531.** The illustrative $100 billion stake is now nearer $62 billion: 44.6 million ETH [O] at about $1,400 [S].
- **09:811-816.** One sentence on Solana's Alpenglow, reported active October 21, 2026 [S; one secondary page O]. It finalizes with 80% of stake in one round or 60% in two.
- **06:1033-1036.** Text says zero-knowledge material 'shall' be taken up in chapter 2, which has already passed.

## Checked and still correct

- Base-fee rule, the 1/8 gain and the half-limit target. A simple transfer stays at 21,000 gas after Glamsterdam.
- Blob retention of about 18 days (4,096 epochs), and 128 KB blobs.
- 'Hundreds of thousands' of validators: 612,955, falling through consolidation, with 36.5% of supply staked.
- The slashing coefficient, until finding 1 is decided.
- Optimistic withdrawals 'of the order of a week' (Base: 5.5 days).
- Stake concentration as a concern (Lido about 22%).
- The Avalanche description. The September 2026 Helicon upgrade reportedly changed execution, not consensus [S].

## Considered, not recommended

- **Inclusion lists (EIP-7805) as scheduled.** Declined for Hegotá on December 10. Many articles still say otherwise.
- **Faster finality (Minimmit) and 10-second slots.** Neither is assigned to a fork.
- **Shared sequencing, Firedancer, Helicon.** Product detail without new mathematics.
- **Validator, queue and price snapshots in running text.** They date within weeks. Use one dated table.

## Not checked

- The search quota ran out, so I could not look for published criticism of EIP-8560.
- The court opinion, Solana's own Alpenglow page and EigenCloud's documentation refused access.
- No confirmed EigenLayer slashing event was found, which does not show that none occurred.
- Sandwich volume appears to have fallen sharply since 2024 [S], but I did not open primary data.
- No R code was run.
