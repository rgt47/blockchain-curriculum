# Review B: Cryptography, Consensus and Algebra Appendix
*2026-12-21 18:41 PST*

All three files were read in full. 'C1', 'C2' and 'A' denote `01-consensus-problem.qmd`, `02-cryptographic-primitives.qmd` and `appendix-algebra.qmd`. Tags: [O] page opened, [S] search snippet only, [R] run locally in R. No repository file was edited.

**Verdict.** The mathematics is mostly durable. The quantum section is stale. December 2026 events also make the elliptic-curve and Groth16 passages time-sensitive. Several errors are unrelated to dates.

## P0: factually wrong

1. **C2:1394-1405, malleability.** Claims BIP 62's low-*s* rule was later enforced through SegWit. WRONG. BIP 62 and BIP 146 are both 'Closed'. Low-*s* is relay policy (Bitcoin Core 0.11.1), not a consensus rule. SegWit instead removed signatures from the transaction identifier. Also, *s* to *n* - *s* is negation, not flipping a 'low bit'. Confidence high. Rewrite paragraph. [O] https://github.com/bitcoin/bips/blob/master/bip-0146.mediawiki, bip-0062, bip-0141

2. **C2:1445-1449, MuSig2.** Claims it defeats key cancellation by committing to all keys before nonces are revealed. WRONG. It weights each key by a hash of the full key list, and nonces may be exchanged before the signer set is known. The combined key is therefore a weighted sum, not the plain sum at 1434. High. Two sentences; drop the commit-then-reveal analogy. [O] https://github.com/bitcoin/bips/blob/master/bip-0327.mediawiki

3. **C2:628-630, 862-865, 2068-2073, Merkle code.** Claims no record can be added without changing the root, and that forging a proof requires a collision or preimage. WRONG for this code [R]. Records (a,b,c) and (a,b,c,c) give the same root. A concatenated pair of child hashes also verifies as a 'record'. The first flaw is Bitcoin's CVE-2012-2459 [S]. High. Use distinct leaf and node prefixes, as RFC 6962 does, promote odd nodes, and publish the record count. Alternatively, make the flaw Exercise 4. Paragraph plus code. https://bitcoinops.org/en/topics/merkle-tree-vulnerabilities/

4. **C2:1413-1414.** Says the Schnorr identification protocol was met 'earlier'. WRONG: it first appears at 1729. High. Change to 'later in this chapter'. Line 1791 is correct.

5. **C2:1780-1793.** Says the chapter 'established' that the hash behaves as a random oracle, and calls the tests 'load-bearing' for Fiat-Shamir. WRONG, and contradicts C2:127-132. A 2025 attack proves false statements in a Fiat-Shamir proof system whichever hash is used. High. Replace 'established' with 'assumes' and add two sentences. Paper seen as [S]; talk abstract [O] https://crypto.stanford.edu/seclab/sem-24-25/rothblum.html

6. **C1:606-607.** Calls PBFT the template for 'every' permissioned blockchain in production. WRONG, and contradicts C1:962-967. Fabric recommends Raft, which is not Byzantine tolerant. High. One word: 'many'. [O] https://hyperledger-fabric.readthedocs.io/en/latest/orderer/ordering_service.html

7. **C1:192-195, 496-500, 1301-1305.** Says no protocol whatever works below 3*f*+1. WRONG as stated. The bound needs unsigned messages or an asynchronous or partially synchronous network. With signatures and synchrony, broadcast tolerates any *f* < *n*, a result in the Lamport paper the book cites. The trial ledger uses signatures, so this matters. Line 1159 also credits the quorum inequalities to that paper, whose proof differs. High; from established literature, with [S] support: https://arxiv.org/pdf/2001.04235. Two sentences.

## P1: materially stale

8. **C2:1510-1560, quantum section.** Declines to name a scheme because the field is 'still settling'. STALE. The replaceable-layer advice remains sound, but the stated reason does not.
   - FIPS 203, 204 (ML-DSA) and 205 (SLH-DSA) have been final since August 2024. [O] https://csrc.nist.gov/projects/post-quantum-cryptography
   - NIST IR 8547, final 27 October 2026, deprecates ECDSA after 2030 and disallows it after 2035. [O] https://csrc.nist.gov/pubs/ir/8547/final
   - On 3 December NIST said it will soon issue a tighter timeline, while remaining confident in its post-quantum standards. [O] https://www.nist.gov/pqc/nist-statement-implications-recent-research-cryptographic-security
   - Part of the field is unsettled. FIPS 206 was being respecified in September [O], and no public draft was found [S]. HAWK was withdrawn in July [O]. New theoretical results lowered confidence in structured lattices without a practical attack [O, press].

   High. Replace the final paragraph: name ML-DSA and SLH-DSA, give the dates, and note that SLH-DSA rests on hashes, which matches the book's own advice.

9. **C2:1522, 'sufficiently large' computer.** INCOMPLETE. Google estimates under 500,000 physical qubits and minutes of runtime for secp256k1 (March 2026) [O] https://arxiv.org/abs/2603.28846. RSA-2048 fell from 20 million to under one million (May 2025) [O] https://arxiv.org/abs/2505.15917. Lower figures exist for other hardware, under untested assumptions. Google's current processor has 105 [O, press]. High. Two sentences giving the trend and the caveat, not a predicted date.

10. **C2:1170-1183, Pollard's rho and the '2^128 wall'.** INCOMPLETE and moving quickly. On 2 December US agencies said AI companies had disclosed discoveries weakening some deployed cryptography, and judged the threat neither immediate nor widespread. They named no algorithm. [O] https://www.whitehouse.gov/wp-content/uploads/2026/12/Encryption-Statement.pdf. Unreviewed preprints claim subexponential classical attacks, but their authors claim no advantage at 256 bits. Published lower security figures for secp256k1 are unverified. Medium. Add one dated sentence: the figure describes the best *published* attack. Recheck before each printing.

11. **C2:1813-1815, Groth16 'widely deployed'.** INCOMPLETE. On 6 December the Ethereum Foundation said BN254, a curve used by many such systems, should be treated as insecure even against classical attackers. Ethereum's base layer was described as not at risk. [O, index page] https://blog.ethereum.org/. Bit estimates (68 to 78) are secondary. High for the advisory. One sentence.

12. **C2:1439-1442, BIP 340 'deterministic nonce'.** STALE wording. The default mixes in fresh auxiliary randomness. High. One phrase. [O] https://github.com/bitcoin/bips/blob/master/bip-0340.mediawiki

## P2: worthwhile additions

13. **C2:1795-1839, zero-knowledge.** MISSING: a sound protocol can have an unsound implementation. RISC Zero disclosed forged-receipt flaws on 11 November and 15 December 2026 [O] https://github.com/risc0/risc0/security/advisories. Zcash's Orchard flaw, found in May 2026, could have allowed undetected counterfeiting [O] https://schneier.com/blog/archives/2026/06/critical-zcash-vulnerability-found-and-fixed.html. In the book's terms, the nominal type-one error omits implementation error. High. One paragraph.

14. **C2:1539-1557, 'harvest now, forge later'.** INCOMPLETE. NIST states that signatures are not subject to harvest-now-decrypt-later. The archival risk is backdating, and a trusted timestamp made before the break preserves the evidence. RFC 4998 standardizes renewal, extending the RFC 3161 example already cited. High. Paragraph. [O] https://datatracker.ietf.org/doc/html/rfc4998

15. **C2:1044-1050, Part 11.** INCOMPLETE. FDA's October 2024 guidance accepts digital signatures as one method and mandates none. It requires time-stamped audit trails protected from modification. ICH E6(R3) asks for unambiguous times, such as UTC. FDA issued E6(R3) in September 2025; the Annex 2 notice was scheduled for 3 December 2026. A text search found neither 'blockchain' nor 'hash' in either document (the January 2025 ICH text for E6). High. Paragraph. [O] https://www.fda.gov/media/166215/download

16. **C2:987-993, transparency logs.** STALE citations. RFC 9162 (Experimental) formally obsoletes RFC 6962, and Trillian is in maintenance mode, recommending Tessera. The argument is unaffected. High. One sentence. [O] https://github.com/google/trillian

17. **C2:1929-1950.** Nonces come from R's seeded, non-cryptographic generator, so anyone with the seed can regenerate them. High (inspected). One 'why' comment.

## P3: optional

18. **C1:966-967.** Date Byzantine ordering to Fabric v3.0; v2.5 remains the long-term-support release. [O] https://hyperledger-fabric.readthedocs.io/en/latest/whatsnew.html
19. **C2:1763-1770.** The simulation shown proves zero-knowledge for an *honest* verifier only. One phrase.
20. **C1:237-239.** The substitution is reversed: Nakamoto replaced a deterministic guarantee *with* a probabilistic one.
21. **C2:1816-1820, STARKs 'rest on hashes alone'.** Some deployed parameters also relied on coding conjectures disproved in 2025 [S] https://eprint.iacr.org/2025/2046. One phrase.

## Checked and still correct

- SHA-256 collision cost near 2^128. Attacks reach only 38 or 39 of 64 steps; 39 is theoretical and the 38-step collision is unreviewed [S].
- Grover's quadratic effect, and hashes as the more robust primitive. IR 8547 keeps SHA-256.
- Schnorr and ECDSA algebra; Taproot in 2021. The curve counts of 79 and 100 are verified [R].
- Fabric's execute-order-validate design and Raft as the usual choice.
- RFC 3161 usage. The appendix has no errors that I found.

## Considered and not recommended

- **BIP 360, 361, 363 and the Waystone and Hashstone plans.** All are drafts or proposals and change weekly. At most, one sentence: Bitcoin has no activated post-quantum signature.
- **Ethereum's first-half 2027 target.** Its own page calls it a target, not a date.
- **FROST (BIP 445, Draft) and Taproot usage share.** Neither changes the argument.
- **HQC and ML-KEM.** These are for encryption, which the chapter does not teach.
- **New consensus protocols (Alpenglow, Simplex).** The quorum argument is unchanged.
- **AI-company narratives, price moves and quantum arrival forecasts.** Not durable.

## Not checked

- The search budget ran out. NSA and IACR pages refused access, so ePrint items rest on snippets or secondary pages.
- Whether BLS12-381 (C2:1451-1482) is affected. One researcher called it more exposed than secp256k1, without published evidence.
- The Scrybe paper's conclusion (C2:1047), and whether the Annex 2 notice actually appeared.
- The health-literature counts at C1:1011-1030, which were outside this brief.
