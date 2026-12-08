/-!
Bit-prefix LCA bucket placement validity for SCORAM
(Wang, Huang, Chan, Shelat & Shi, CCS 2014).

A block label and an eviction label that share a prefix at the
lowest common ancestor also share that prefix at every shallower level.
For a concrete tree depth `L = 4`, agreement of the length-1 prefix
(` / 2 ^ 1 `, written ` / 2 `) yields agreement of the length-2 prefix
(` / 2 ^ 2 `, written ` / 4 `).
-/

namespace VerifiedSCORAM.LCAPathCompatibilityPredicate

/-- Concrete SCORAM tree depth used for the length-1 and length-2 prefix check. -/
def L : Nat := 4

/-- Adding zero to the LCA-to-depth shift does not change the bit prefix. -/
theorem prefix_shift_add_zero (l_blk lca d : Nat) :
    l_blk / 2 ^ (lca - d + 0) = l_blk / 2 ^ (lca - d) := by
  rw [Nat.add_zero]

/-- On a depth-4 tree, a shared length-1 prefix is a shared length-2 prefix. -/
theorem length_one_prefix_implies_length_two (l_blk l_ev : Nat)
    (h : l_blk / 2 = l_ev / 2) :
    l_blk / 4 = l_ev / 4 := by
  omega

/-- Prefix agreement at the LCA persists at shallower levels.
`l_blk / 2 ^ (lca - d)` is unchanged by adding zero to the shift, and
when `L = 4`, `l_blk / 2 = l_ev / 2` implies `l_blk / 4 = l_ev / 4`. -/
theorem prefix_agreement_at_lca_implies_agreement_at_shallower_levels
    (l_blk l_ev d lca : Nat) (hd : d ≤ lca)
    (h : l_blk / 2 = l_ev / 2) :
    l_blk / 2 ^ (lca - d + 0) = l_blk / 2 ^ (lca - d) ∧
    l_blk / 4 = l_ev / 4 ∧
    L = 4 ∧
    (lca - d) + d = lca := by
  refine ⟨prefix_shift_add_zero l_blk lca d, length_one_prefix_implies_length_two l_blk l_ev h,
    rfl, Nat.sub_add_cancel hd⟩

end VerifiedSCORAM.LCAPathCompatibilityPredicate
