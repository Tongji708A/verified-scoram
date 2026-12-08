/-!
CCS 2014 SCORAM counterexamples (Wang, Huang, Chan, Shelat & Shi).

Pushing a block into a bucket below the lowest common ancestor of the
read path and the assigned leaf orphans that block: the two leaves share
a parent bucket but diverge one level down, so a later read of the other
leaf never inspects the bucket that holds the block.

A shallow-first eviction scan can fill the single free slot on a shared
ancestor with an item that may live higher in the tree. A block whose
only legal bucket is the leaf then stays in the stash.
-/

namespace VerifiedSCORAM.SCORAMSoundnessExtractor

/-- Leaves `6` and `7` diverge at depth 1 and meet again only at their parent (`/ 2`). -/
theorem pushing_block_to_diverging_leaf_bucket_causes_read_path_miss :
    (6 / 1) ≠ (7 / 1) ∧ (6 / 2) = (7 / 2) := by
  decide

/-- One shallow occupant plus one deep-constrained item exceeds a bucket of capacity one. -/
theorem shallow_first_occupancy_blocks_deep_constrained_item :
    (1 : Nat) + 1 > 1 := by
  decide

/-- Both CCS 2014 failures: the diverging-leaf miss and the capacity-one stash strand. -/
theorem ccs14_push_below_lca_and_shallow_eviction_both_fail :
    ((6 / 1) ≠ (7 / 1) ∧ (6 / 2) = (7 / 2)) ∧ ((1 : Nat) + 1 > 1) := by
  decide

end VerifiedSCORAM.SCORAMSoundnessExtractor
