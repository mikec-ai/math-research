import Limits
import BinaryLift

/-! Complete classification for the two edge pairings after grouping
any positive number of copies, at any nontrivial integral modulus. -/
namespace Detector
set_option autoImplicit false

/-- A lift in the full set of allowed maps exists precisely in the
binary case modulo two. The witness actually lies in the orbit. -/
theorem classification {n m d : ℕ} (hn : 1 ≤ n) (hm : 2 ≤ m) (hd : 1 < d) :
    lifts (pairing n m) d ↔ m = 2 ∧ d = 2 := by
  constructor
  · intro h
    by_cases e : m = 2
    · subst m
      exact ⟨rfl, binary_only hn hd h⟩
    · exact (large_exclusion hn (by omega) hd h).elim
  · rintro ⟨rfl,rfl⟩
    obtain ⟨U, hu, ho⟩ := binary_lift n
    exact ⟨U, hu, Or.inl (orbit_in_closure ho)⟩

#print axioms classification

end Detector
