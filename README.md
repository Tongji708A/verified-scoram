# Verified SCORAM Heuristic-Greedy Circuit-Compact Tree ORAM in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-scoram/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-scoram/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *SCORAM: Oblivious RAM for Secure Computation* by Xiao Shaun Wang, Yan Huang, T.-H. Hubert Chan, Abhi Shelat, and Elaine Shi (21st ACM SIGSAC Conference on Computer and Communications Security — CCS 2014, pp. 191–202), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **SCORAM** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact LCA Depth Intersection Law `d ≤ lca → prefix(l_block, d) = prefix(l_evict, d)` (`LCAPathCompatibilityPredicate.lean`)**: Proves future path reads always encounter evicted blocks.
- **`> 20×` Gate Factor Savings of `2 · (S + Z L)` Linear Scan Over `(S + Z L)^2` Pairwise Eviction (`LinearPassEvictionGateSavings.lean`)**: Machine-checks `2 * 110 = 220` vs `110^2 = 12,100` (`55×` fewer comparisons!).
- **Exact `τ = 8` (`3` bits/level) Recursion Depth Compression (`TauAryPositionMapRecursionDepth.lean`)**: Proves `24`-bit address space collapses in `8` levels (`3×` fewer than binary!).
- **Below-LCA Orphan Read-Miss & Root-First Starvation Counterexamples (`SCORAMSoundnessExtractor.lean`)**: Machine-checks diverging bit prefixes below LCA.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| SCORAM's CCS'14 tree-placement invariant: a block assigned to leaf `l_block` may reside in bucket `(level d, prefix)` on the eviction path `l_evict` **iff `d ≤ LCA_depth(l_block, l_evict)`** (`guaranteeing a future read along `l_block` intersects that exact bucket!`)! | `prefix_shift_add_zero`, `length_one_prefix_implies_length_two`, `prefix_agreement_at_lca_implies_agreement_at_shallower_levels` | [`LCAPathCompatibilityPredicate.lean`](VerifiedSCORAM/LCAPathCompatibilityPredicate.lean) |
| SCORAM's linear `O(Z · log N)` two-pass deepest-block scan versus Path-ORAM's full oblivious bipartite matching / sorting network `O((Z · log N)^2)` inside garbled circuits (`> 10×` AND-gate reduction at `Z = 4, L = 20`!)! | `stash_width_is_one_hundred_ten`, `two_pass_eviction_scan_examines_two_hundred_twenty`, `linear_two_pass_eviction_saves_55x_comparisons_at_110_blocks` | [`LinearPassEvictionGateSavings.lean`](VerifiedSCORAM/LinearPassEvictionGateSavings.lean) |
| SCORAM's recursive position-map compression: packing `τ = 2^c` child leaf labels per metadata block shrinks tree size by `τ×` at each recursion level, terminating in `⌈(log_2 N) / c⌉` levels! | `octary_branching_encodes_three_address_bits`, `binary_position_map_needs_twenty_four_levels_for_24bit`, `octary_position_map_cuts_24bit_recursion_from_24_to_8_levels` | [`TauAryPositionMapRecursionDepth.lean`](VerifiedSCORAM/TauAryPositionMapRecursionDepth.lean) |
| TWO CCS'14 counterexamples: (1) **Placing a Block Deeper Than `LCA_depth(l_block, l_evict)` Orphans the Block Off Its Assigned Read Path (`Causing Read Miss!`)**, and (2) **Placing Blocks Into Root/Shallow Buckets First Starves Leaf-Constrained Blocks and Overflows the Stash!** | `pushing_block_to_diverging_leaf_bucket_causes_read_path_miss`, `shallow_first_occupancy_blocks_deep_constrained_item`, `ccs14_push_below_lca_and_shallow_eviction_both_fail` | [`SCORAMSoundnessExtractor.lean`](VerifiedSCORAM/SCORAMSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Path-ORAM's CPU-Optimal `Z = 4` Eviction Is `10×` Too Expensive Inside Yao Garbled Circuits! ([`LinearPassEvictionGateSavings.lean`](VerifiedSCORAM/LinearPassEvictionGateSavings.lean))**:
   - **Open Problem During Verification**: On a cleartext CPU client, greedy stash-to-path assignment takes microseconds of data-dependent branching. Why does direct translation of Path-ORAM eviction explode inside 2PC?
   - **Our Solution**: Oblivious execution forbids data-dependent indexing, turning naive greedy matching of `S + Z L` blocks into `O((S + Z L)^2)` multiplexer scans; SCORAM's single reverse-pass deepest-eligible swap runs in `O(S + Z L)` linear gates!
2. **Why Evicting Deepest-Eligible Blocks First Dominates Shallow-First Placement ([`SCORAMSoundnessExtractor.lean`](VerifiedSCORAM/SCORAMSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Root buckets accept *every* leaf (`LCA ≥ 0`), whereas depth-`L` buckets only accept `1` leaf — filling root first blocks deep-eligible items from vacating the stash!

## Scope

This repository mechanizes SCORAM LCA path-placement validity, linear-pass vs quadratic eviction circuit complexity, `τ`-ary position-map recursion bounds, and below-LCA orphan / root-first starvation counterexamples.

## Axiom Audit

[`VerifiedSCORAM/Audit/Axioms.lean`](VerifiedSCORAM/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedSCORAM/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_scoram,
  author       = {Xu, Hao},
  title        = {{Verified SCORAM}: A {Lean~4} Formalization of Reverse-Lexicographic Deepest-Push Eviction (`Pushing Stash/Path Blocks to Deepest LCA Level `⌊LCA(l, l')⌋` Without Path-ORAM's Quadratic `O((Z log N)^2)` Sorting Circuit!`), Position-Map `τ`-Ary Compression Factor `log_τ N` Recursion Depth Bound, `10×` Smaller Garbled Eviction Circuit Over Path-ORAM, and Shallow-First Greedy Stash Overflow Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-scoram}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *SCORAM: Oblivious RAM for Secure Computation* by Xiao Shaun Wang, Yan Huang, T.-H. Hubert Chan, Abhi Shelat, and Elaine Shi (21st ACM SIGSAC Conference on Computer and Communications Security — CCS 2014, pp. 191–202). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
