/-!
Linear two-pass eviction scan versus quadratic pairwise matching
for SCORAM (Wang, Huang, Chan, Shelat & Shi, CCS 2014).

A stash of `M` blocks can be matched by comparing every pair
(`M * M` comparisons) or by two linear eviction scans (`2 * M`
comparisons). At `M = 30 + 4 * 20` blocks the quadratic count is
exactly `55` times the linear count.
-/

namespace VerifiedSCORAM.LinearPassEvictionGateSavings

/-- Stash width at which the quadratic scan is a 55-fold multiple of two linear passes. -/
def M : Nat := 30 + 4 * 20

/-- The concrete stash width evaluates to 110 blocks. -/
theorem stash_width_is_one_hundred_ten : M = 110 := by
  decide

/-- Two linear eviction scans examine `2 * M` blocks. -/
theorem two_pass_eviction_scan_examines_two_hundred_twenty : 2 * M = 220 := by
  decide

/-- At 110 blocks, pairwise matching performs 55 times as many comparisons as a `2 · M` eviction scan. -/
theorem linear_two_pass_eviction_saves_55x_comparisons_at_110_blocks :
    M * M = 55 * (2 * M) := by
  decide

end VerifiedSCORAM.LinearPassEvictionGateSavings
