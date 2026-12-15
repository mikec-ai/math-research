import Strip
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.RingTheory.Polynomial.RationalRoot

/-! Restrict the Pascal collision equation to a rational line. -/
namespace PascalCount
open Polynomial
noncomputable section

def falling (x : ℚ) (h : ℕ) : ℚ := ∏ k ∈ Finset.range h, (x-k)

def equation (d b c : ℕ) (x y : ℚ) : Prop :=
  falling x d + falling y d =
    falling x b * falling y (d-b) + falling x c * falling y (d-c)

def factor (v u : ℚ) (k : ℕ) : ℚ[X] := C v * X + C (u - k)
def along (v u : ℚ) (h : ℕ) : ℚ[X] := ∏ k ∈ Finset.range h, factor v u k

lemma factor_deg (v u : ℚ) (k : ℕ) : (factor v u k).natDegree ≤ 1 := by
  unfold factor
  apply (natDegree_add_le _ _).trans
  simp only [max_le_iff, natDegree_C]
  exact ⟨(natDegree_C_mul_le _ _).trans (by simp), Nat.zero_le _⟩

lemma along_deg (v u : ℚ) (h : ℕ) : (along v u h).natDegree ≤ h := by
  refine (natDegree_prod_le (Finset.range h) (factor v u)).trans ?_
  simpa using Finset.sum_le_sum (s := Finset.range h) (fun k _ => factor_deg v u k)

lemma along_coeff (v u : ℚ) (h : ℕ) : (along v u h).coeff h = v^h := by
  have hh := coeff_prod_of_natDegree_le (Finset.range h) (factor v u) 1
    (fun k _ => factor_deg v u k)
  simpa [along, factor, coeff_C_mul] using hh

lemma along_eval (v u y : ℚ) (h : ℕ) : (along v u h).eval y = falling (v*y+u) h := by
  simp [falling, along, factor, eval_prod, ← add_sub_assoc]

def mixed (v u : ℚ) (d h : ℕ) : ℚ[X] := along v u h * along 1 0 (d-h)

lemma mixed_deg (v u : ℚ) {d h : ℕ} (hh : h ≤ d) : (mixed v u d h).natDegree ≤ d := by
  simpa [mixed, Nat.add_sub_of_le hh] using
    natDegree_mul_le_of_le (along_deg v u h) (along_deg 1 0 (d-h))

lemma mixed_coeff (v u : ℚ) {d h : ℕ} (hh : h ≤ d) : (mixed v u d h).coeff d = v^h := by
  simpa [mixed, Nat.add_sub_of_le hh, along_coeff] using
    coeff_mul_of_natDegree_le (along_deg v u h) (along_deg 1 0 (d-h))

def secant (v u : ℚ) (d b c : ℕ) : ℚ[X] :=
  along v u d + along 1 0 d - (mixed v u d b + mixed v u d c)

lemma secant_deg (v u : ℚ) {d b c : ℕ} (hb : b < d) (hc : c < d) :
    (secant v u d b c).natDegree ≤ d := by
  simpa [secant] using natDegree_sub_le_of_le
    (natDegree_add_le_of_le (along_deg v u d) (along_deg 1 0 d))
    (natDegree_add_le_of_le (mixed_deg v u hb.le) (mixed_deg v u hc.le))

lemma slope_nonzero {v : ℚ} {d b c : ℕ} (hb : b < d) (hc : c < d)
    (hv : 0 < v) (hv' : v < 1) : v^d + 1 - (v^b + v^c) ≠ 0 := by
  have hdeg : (1 - (X^b+X^c) : ℤ[X]).degree < d := by
    apply lt_of_le_of_lt (degree_sub_le _ _)
    rw [max_lt_iff, degree_one]
    constructor
    · exact_mod_cast (Nat.zero_le b).trans_lt hb
    · apply lt_of_le_of_lt (degree_add_le _ _)
      rw [max_lt_iff, degree_X_pow, degree_X_pow]
      exact_mod_cast And.intro hb hc
  intro he
  have hz : aeval v (X^d + (1 - (X^b+X^c)) : ℤ[X]) = 0 := by
    simp only [map_add, map_pow, aeval_X, map_sub, map_one]
    linarith
  obtain ⟨z,hz',_⟩ := exists_integer_of_is_root_of_monic (monic_X_pow_add hdeg) hz
  rw [hz'] at hv hv'
  change (0 : ℚ) < (z : ℚ) at hv
  change (z : ℚ) < 1 at hv'
  have h₁ : 0 < z := by exact_mod_cast hv
  have h₂ : z < 1 := by exact_mod_cast hv'
  omega

lemma secant_ne {v : ℚ} (u : ℚ) {d b c : ℕ} (hb : b < d) (hc : c < d)
    (hv : 0 < v) (hv' : v < 1) : secant v u d b c ≠ 0 := by
  intro he
  have h := congrArg (fun f : ℚ[X] => f.coeff d) he
  apply slope_nonzero hb hc hv hv'
  simpa [secant, coeff_add, coeff_sub, along_coeff, mixed_coeff _ _ hb.le,
    mixed_coeff _ _ hc.le] using h

/-- For the actual falling-factorial equation, any sufficiently thin short strip
contains at most d lattice points. The slope need not be known to be irrational. -/
theorem card_strip {s : Finset Point} {ρ w E L : ℝ} {d b c : ℕ}
    (hb : b < d) (hc : c < d) (H : Strip s ρ w E L)
    (h : ∀ p ∈ s, equation d b c p.1 p.2) : s.card ≤ d := by
  by_cases hs : 1 < s.card
  · obtain ⟨v,u,hv,hv',line⟩ := H.line hs
    have hne := secant_ne u hb hc hv hv'
    refine le_trans ?_ ((secant v u d b c).roots.toFinset_card_le.trans
      ((card_roots' _).trans (secant_deg v u hb hc)))
    apply Finset.card_le_card_of_injOn (fun p : Point => (p.2 : ℚ))
    · intro p hp
      rw [Multiset.mem_toFinset, mem_roots hne, IsRoot.def]
      have hf := h p hp
      rw [line p hp] at hf
      simpa [secant, mixed, along_eval, sub_eq_zero, equation] using hf
    · intro p hp q hq he
      exact H.same hp hq (Int.cast_injective he)
  · omega

#print axioms card_strip
end
end PascalCount
