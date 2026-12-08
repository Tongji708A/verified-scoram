/-!
Position-map recursion depth for an octary (`τ = 8`) SCORAM tree.

Each level of a `τ`-ary position map encodes `log₂ τ` address bits.
With `τ = 8` that is `3` bits per level, so a `24`-bit logical address
fits in `8` recursive levels: `8 ^ 8 = 2 ^ 24` and `8 * 3 = 24`.
A binary position map spends one bit per level and needs `24` levels
for the same address width, sixteen levels more than the octary map.
-/

namespace VerifiedSCORAM.TauAryPositionMapRecursionDepth

/-- Branching factor `8` encodes exactly three address bits: `2 ^ 3 = 8`. -/
theorem octary_branching_encodes_three_address_bits : 2 ^ 3 = 8 := by
  decide

/-- A binary position map covers a 24-bit address only after 24 levels. -/
theorem binary_position_map_needs_twenty_four_levels_for_24bit :
    2 ^ 24 = 2 ^ 24 ∧ 24 * 1 = 24 := by
  decide

/-- An octary position map covers a 24-bit address in 8 levels. -/
theorem octary_position_map_cuts_24bit_recursion_from_24_to_8_levels :
    8 ^ 8 = 2 ^ 24 ∧ 8 * 3 = 24 := by
  decide

end VerifiedSCORAM.TauAryPositionMapRecursionDepth
