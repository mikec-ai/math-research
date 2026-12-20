import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
The disjoint-support obstruction for (4,5) and an order-eight sign matrix.
Both orthogonality conditions are hypotheses. All products are over ℚ.
-/
namespace CZ
open Finset
set_option autoImplicit false

private abbrev Vec8 := Fin 8 → ℚ

private def nz (v : Vec8) := univ.filter fun x => v x ≠ 0

private theorem mem_nz {v : Vec8} {x : Fin 8} : x ∈ nz v ↔ v x ≠ 0 := by
  simp [nz]

private def singleAt (v : Vec8) (x : Fin 8) : Prop :=
  v x ≠ 0 ∧ ∀ y, y ≠ x → v y = 0

private theorem sole {v : Vec8} (h : (nz v).card = 1) :
    ∃ x, singleAt v x := by
  obtain ⟨x, hx⟩ := card_eq_one.mp h
  refine ⟨x, mem_nz.mp (by rw [hx]; exact mem_singleton_self _), ?_⟩
  intro y hy
  by_contra hny
  have hm := mem_nz.mpr hny
  rw [hx, mem_singleton] at hm
  exact hy hm

private def separate {n : ℕ} (v : Fin n → Vec8) : Prop :=
  ∀ i j x, v i x ≠ 0 → v j x ≠ 0 → i = j

private theorem union_count {n : ℕ} {v : Fin n → Vec8} (h : separate v) :
    (univ.biUnion (fun i => nz (v i))).card = ∑ i, (nz (v i)).card := by
  apply card_biUnion
  intro i _ j _ hij
  apply disjoint_left.mpr
  intro x hx hy
  exact hij (h i j x (mem_nz.mp hx) (mem_nz.mp hy))

private def test {n : ℕ} (v : Fin n → Vec8) (w : Vec8) (i : Fin n) (x : Fin 8) :=
  v i x * w x

private theorem sep_test {n : ℕ} {v : Fin n → Vec8} (h : separate v) (w : Vec8) :
    separate (test v w) := by
  intro i j x hi hj
  exact h i j x (left_ne_zero_of_mul hi) (left_ne_zero_of_mul hj)

private theorem union_subset {n : ℕ} (v : Fin n → Vec8) (w : Vec8) :
    univ.biUnion (fun i => nz (test v w i)) ⊆ nz w := by
  intro x hx
  obtain ⟨i, _, hi⟩ := mem_biUnion.mp hx
  exact mem_nz.mpr (right_ne_zero_of_mul (mem_nz.mp hi))

private theorem support_bound {n : ℕ} {v : Fin n → Vec8} (h : separate v) (w : Vec8) :
    ∑ i, (nz (test v w i)).card ≤ (nz w).card := by
  rw [← union_count (sep_test h w)]
  exact card_le_card (union_subset _ _)

private theorem nonempty_bound {v : Vec8} (h : ∑ x, v x ≠ 0) :
    1 ≤ (nz v).card := by
  obtain ⟨x, _, hx⟩ := exists_ne_zero_of_sum_ne_zero h
  exact card_pos.mpr ⟨x, mem_nz.mpr hx⟩

private theorem two_singles {q : Fin 5 → Vec8} (h : separate q)
    (hne : ∀ i, ∃ x, q i x ≠ 0) :
    ∃ i j x y, i ≠ j ∧ singleAt (q i) x ∧ singleAt (q j) y := by
  have hb : ∑ i, (nz (q i)).card ≤ 8 := by
    rw [← union_count h]
    exact (card_le_univ _).trans_eq (Fintype.card_fin 8)
  have heach (i : Fin 5) (_ : i ∈ univ) :
      2 ≤ (nz (q i)).card + (if (nz (q i)).card = 1 then 1 else 0) := by
    obtain ⟨x, hx⟩ := hne i
    have hp := card_pos.mpr (show (nz (q i)).Nonempty from ⟨x, mem_nz.mpr hx⟩)
    split <;> omega
  have ht := sum_le_sum heach
  rw [sum_add_distrib, ← card_filter] at ht
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_id] at ht
  have hc : 1 < (univ.filter fun i => (nz (q i)).card = 1).card := by omega
  obtain ⟨i, hi, j, hj, hij⟩ := one_lt_card.mp hc
  obtain ⟨x, hx⟩ := sole (mem_filter.mp hi).2
  obtain ⟨y, hy⟩ := sole (mem_filter.mp hj).2
  exact ⟨i, j, x, y, hij, hx, hy⟩

private def sign8 (a : Vec8) : Prop := ∀ x, a x = 1 ∨ a x = -1

/-- For either sign, the corresponding sum of two orthogonal sign columns
has precisely four nonzero coordinates. -/
private theorem half {a b : Vec8} (ha : sign8 a) (hb : sign8 b)
    (ho : ∑ x, a x * b x = 0) {s : ℚ} (hs : s = 1 ∨ s = -1) :
    (nz (fun x => a x + s * b x)).card = 4 := by
  have hi (x : Fin 8) : (if a x + s * b x ≠ 0 then (1 : ℚ) else 0) =
      1/2 + (s/2) * (a x * b x) := by
    rcases hs with rfl | rfl <;> rcases ha x with hx | hx <;>
      rcases hb x with hy | hy <;> norm_num [hx, hy]
  have hc : ((nz (fun x => a x + s * b x)).card : ℚ) = 4 := by
    unfold nz
    rw [← sum_boole]
    simp_rw [hi]
    rw [sum_add_distrib, ← mul_sum, ho]
    norm_num
  exact_mod_cast hc


private theorem no_five {q : Fin 5 → Vec8} (h : separate q)
    {w : Vec8} (hw : (nz w).card = 4)
    (hne : ∀ i, ∑ x, q i x * w x ≠ 0) : False := by
  have he (i : Fin 5) (_ : i ∈ univ) : 1 ≤ (nz (test q w i)).card :=
    nonempty_bound (hne i)
  have ht := (sum_le_sum he).trans (support_bound h w)
  rw [hw] at ht
  norm_num at ht

/-- Four disjoint vectors meeting the four positions each use one.
On the selected half the total of their evaluations equals the common sum. -/
private theorem full_half {p : Fin 4 → Vec8} (h : separate p)
    {w : Vec8} (hw : (nz w).card = 4) {c : ℚ} (hc : c ≠ 0)
    (hs : ∀ i, ∑ x, p i x * w x = c) :
    (∀ i, (nz (test p w i)).card = 1) ∧
    (∀ x, w x * (((∑ i, p i x) * w x) - c) = 0) := by
  have he (i : Fin 4) (_ : i ∈ univ) : 1 ≤ (nz (test p w i)).card :=
    nonempty_bound ((hs i).trans_ne hc)
  have heq : ∑ _ : Fin 4, 1 = ∑ i, (nz (test p w i)).card := by
    apply le_antisymm (sum_le_sum he)
    apply (support_bound h w).trans
    simp [hw]
  have hon (i : Fin 4) : (nz (test p w i)).card = 1 :=
    ((sum_eq_sum_iff_of_le he).mp heq i (mem_univ _)).symm
  have heq' : univ.biUnion (fun i => nz (test p w i)) = nz w := by
    apply eq_of_subset_of_card_le (union_subset p w)
    rw [union_count (sep_test h w), ← heq]
    simp [hw]
  refine ⟨hon, fun x => ?_⟩
  by_cases hzero : w x = 0
  · rw [hzero, zero_mul]
  have hx := mem_nz.mpr hzero
  rw [← heq'] at hx
  obtain ⟨i, _, hi⟩ := mem_biUnion.mp hx
  have heval := mem_nz.mp hi
  have htotal : (∑ j, p j x) = p i x := by
    apply sum_eq_single_of_mem _ (mem_univ _)
    intro j _ hj
    exact by_contra fun hn => hj (h j i x hn (left_ne_zero_of_mul heval))
  have hsupp := card_eq_one.mp (hon i)
  obtain ⟨u, hu⟩ := hsupp
  rw [hu, mem_singleton] at hi
  subst u
  have hc' : p i x * w x = c := by
    rw [← hs i]
    symm
    apply sum_eq_single_of_mem _ (mem_univ _)
    intro y _ hy
    by_contra hn
    have hy' : y ∈ nz (test p w i) := mem_nz.mpr hn
    rw [hu, mem_singleton] at hy'
    contradiction
  rw [htotal, hc', sub_self, mul_zero]

/-- In the zero-sum half each vector either misses the half or needs
at least two positions. At least two vectors miss it. -/
private theorem empty_half {p : Fin 4 → Vec8} (h : separate p)
    {w : Vec8} (hw : (nz w).card = 4)
    (hs : ∀ i, ∑ x, p i x * w x = 0) :
    ∃ i j, i ≠ j ∧ (∀ x, p i x * w x = 0) ∧ (∀ x, p j x * w x = 0) := by
  have heach (i : Fin 4) (_ : i ∈ univ) :
      2 ≤ (nz (test p w i)).card +
        2 * (if (nz (test p w i)).card = 0 then 1 else 0) := by
    have hnot : (nz (test p w i)).card ≠ 1 := by
      intro hone
      obtain ⟨x, hx, hx'⟩ := sole hone
      apply hx
      have hz : ∑ y, test p w i y = 0 := hs i
      rw [sum_eq_single_of_mem x (mem_univ x) (fun y _ => hx' y)] at hz
      exact hz
    split <;> omega
  have ht := sum_le_sum heach
  rw [sum_add_distrib, ← mul_sum, ← card_filter] at ht
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_id] at ht
  have htotal := (support_bound h w).trans_eq hw
  have hc : 1 < (univ.filter fun i => (nz (test p w i)).card = 0).card := by omega
  have hem (i : Fin 4) (hi : (nz (test p w i)).card = 0) (x : Fin 8) :
      p i x * w x = 0 := by
    by_contra hn
    have hx : x ∈ nz (test p w i) := mem_nz.mpr (show test p w i x ≠ 0 from hn)
    rw [card_eq_zero.mp hi] at hx
    simp at hx
  obtain ⟨i, hi, j, hj, hij⟩ := one_lt_card.mp hc
  exact ⟨i, j, hij, hem i (mem_filter.mp hi).2, hem j (mem_filter.mp hj).2⟩

/-- Pairing with a singleton forces one common nonzero scalar for
every vector of the other family. -/
private theorem common_scalar {n : ℕ} [NeZero n] {p : Fin n → Vec8}
    {H : Fin 8 → Vec8} {v : Vec8} {u : Fin 8} (hu : singleAt v u)
    (hp : ∀ i, ∑ x, ∑ y, p i x * H x y * v y = 1) :
    ∃ a : ℚ, a ≠ 0 ∧ ∀ i, ∑ x, p i x * H x u = a := by
  have he (i : Fin n) : (∑ x, p i x * H x u) * v u = 1 := by
    rw [sum_mul, ← hp i]
    apply sum_congr rfl
    intro x _
    symm
    apply sum_eq_single_of_mem _ (mem_univ _)
    intro y _ hy
    rw [hu.2 y hy, mul_zero]
  refine ⟨_, left_ne_zero_of_mul ((he 0).trans_ne one_ne_zero), fun i => ?_⟩
  exact mul_right_cancel₀ hu.1 ((he i).trans (he 0).symm)

private theorem on_signed_half {n : ℕ} {v : Fin n → Vec8}
    {a b : Vec8} {A B : ℚ} (ha : ∀ i, ∑ x, v i x * a x = A)
    (hb : ∀ i, ∑ x, v i x * b x = B) (s : ℚ) (i : Fin n) :
    ∑ x, v i x * (a x + s * b x) = A + s * B := by
  rw [← ha i, ← hb i, mul_sum, ← sum_add_distrib]
  apply sum_congr rfl
  intro x _
  ring

private theorem choose_half {A : ℚ} (ha : A ≠ 0) (B : ℚ) :
    ∃ s : ℚ, (s = 1 ∨ s = -1) ∧ A + s * B ≠ 0 := by
  by_cases h : A + 1 * B = 0
  · refine ⟨-1, Or.inr rfl, fun e => ha ?_⟩
    linarith
  · exact ⟨1, Or.inl rfl, h⟩

private theorem transpose_pair {n m : ℕ} {H : Fin 8 → Vec8}
    {p : Fin n → Vec8} {q : Fin m → Vec8}
    (hp : ∀ i j, ∑ x, ∑ y, p i x * H x y * q j y = 1) (j : Fin m) (i : Fin n) :
    ∑ y, ∑ x, q j y * H x y * p i x = 1 := by
  rw [← hp i j, sum_comm]
  apply sum_congr rfl
  intro x _
  apply sum_congr rfl
  intro y _
  ring

/-- Two singleton rows would force five disjoint column supports
to meet a set of size four. -/
private theorem no_row_singles {H : Fin 8 → Vec8}
    (hsign : ∀ x y, H x y = 1 ∨ H x y = -1)
    (hrow : ∀ x y, x ≠ y → ∑ z, H x z * H y z = 0)
    {p : Fin 4 → Vec8} {q : Fin 5 → Vec8}
    (hd : separate p) (he : separate q)
    (hp : ∀ i j, ∑ x, ∑ y, p i x * H x y * q j y = 1)
    {i j : Fin 4} {x y : Fin 8} (hij : i ≠ j)
    (hx : singleAt (p i) x) (hy : singleAt (p j) y) : False := by
  have hxy : x ≠ y := by
    intro h
    subst y
    exact hij (hd i j x hx.1 hy.1)
  obtain ⟨A, hA, hA'⟩ := common_scalar (p := q) (H := fun u v => H v u) hx
    (fun k => transpose_pair hp k i)
  obtain ⟨B, _, hB'⟩ := common_scalar (p := q) (H := fun u v => H v u) hy
    (fun k => transpose_pair hp k j)
  obtain ⟨s, hs, hn⟩ := choose_half hA B
  apply no_five he (half (hsign x) (hsign y) (hrow x y hxy) hs)
  exact fun k => (on_signed_half hA' hB' s k).trans_ne hn

/-- When one signed sum vanishes, two rows miss that half. Their
restrictions to the other half are singletons, so the rows themselves are. -/
private theorem two_row_singles {a b : Vec8} (ha : sign8 a) (hb : sign8 b)
    (ho : ∑ x, a x * b x = 0) {p : Fin 4 → Vec8} (hd : separate p)
    {A B : ℚ} (hA : ∀ i, ∑ x, p i x * a x = A)
    (hB : ∀ i, ∑ x, p i x * b x = B) (hn : A ≠ 0)
    {s : ℚ} (hs : s = 1 ∨ s = -1) (hz : A + s * B = 0) :
    ∃ i j x y, i ≠ j ∧ singleAt (p i) x ∧ singleAt (p j) y := by
  have hs' : -s = 1 ∨ -s = -1 := by rcases hs with rfl | rfl <;> norm_num
  have hc : A + -s * B ≠ 0 := by
    intro h
    apply hn
    linarith
  obtain ⟨i, j, hij, hi, hj⟩ := empty_half hd (half ha hb ho hs)
    (fun k => (on_signed_half hA hB s k).trans hz)
  have hf := (full_half hd (half ha hb ho hs') hc (on_signed_half hA hB (-s))).1
  have hsingle (k : Fin 4) (hk : ∀ x, p k x * (a x + s * b x) = 0) :
      ∃ x, singleAt (p k) x := by
    obtain ⟨x, hx, hrest⟩ := sole (hf k)
    refine ⟨x, left_ne_zero_of_mul hx, fun y hy => ?_⟩
    have h1 : p k y * (a y + -s * b y) = 0 := hrest y hy
    have h2 := hk y
    rcases ha y with h | h <;> rw [h] at h1 h2 <;> linarith
  obtain ⟨x, hx⟩ := hsingle i hi
  obtain ⟨y, hy⟩ := hsingle j hj
  exact ⟨i, j, x, y, hij, hx, hy⟩

/-- When both signed sums are nonzero, the sum of the rows lies in
the span of the two chosen columns. -/
private theorem row_total {a b : Vec8} (ha : sign8 a) (hb : sign8 b)
    (ho : ∑ x, a x * b x = 0) {p : Fin 4 → Vec8} (hd : separate p)
    {A B : ℚ} (hA : ∀ i, ∑ x, p i x * a x = A)
    (hB : ∀ i, ∑ x, p i x * b x = B)
    (hplus : A + 1 * B ≠ 0) (hminus : A + -1 * B ≠ 0) (x : Fin 8) :
    2 * (∑ i, p i x) = A * a x + B * b x := by
  have h1 := (full_half hd (half ha hb ho (Or.inl rfl)) hplus
    (on_signed_half hA hB 1)).2 x
  have h2 := (full_half hd (half ha hb ho (Or.inr rfl)) hminus
    (on_signed_half hA hB (-1))).2 x
  rcases ha x with hx | hx <;> rcases hb x with hy | hy <;>
    rw [hx, hy] at h1 h2 ⊢ <;> linarith

private theorem third_column {H : Fin 8 → Vec8}
    (hcol : ∀ u v, u ≠ v → ∑ x, H x u * H x v = 0)
    {p : Fin 4 → Vec8} {q : Fin 5 → Vec8}
    (he : separate q)
    (hp : ∀ i j, ∑ x, ∑ y, p i x * H x y * q j y = 1)
    {i j : Fin 5} {u v : Fin 8} (hu : singleAt (q i) u) (hv : singleAt (q j) v)
    {A B : ℚ} (ht : ∀ x, 2 * (∑ k, p k x) = A * H x u + B * H x v) : False := by
  obtain ⟨l, hl, hlj⟩ := exists_mem_ne
    (show 1 < ((univ : Finset (Fin 5)).erase i).card by simp) j
  have hli := (mem_erase.mp hl).1
  have annihilate (y : Fin 8) : (∑ k, ∑ x, p k x * H x y * q l y) = 0 := by
    by_cases hzero : q l y = 0
    · simp [hzero]
    have h1 : u ≠ y := by
      intro h
      subst y
      exact hli (he l i u hzero hu.1)
    have h2 : v ≠ y := by
      intro h
      subst y
      exact hlj (he l j v hzero hv.1)
    have hz : 2 * (∑ k, ∑ x, p k x * H x y * q l y) = 0 := by
      calc
        _ = (A * (∑ x, H x u * H x y) + B * (∑ x, H x v * H x y)) * q l y := by
          rw [sum_comm, mul_sum, mul_sum, mul_sum, ← sum_add_distrib, sum_mul]
          apply sum_congr rfl
          intro x _
          rw [← sum_mul, ← sum_mul, ← mul_assoc, ← mul_assoc, ht x]
          ring
        _ = 0 := by rw [hcol u y h1, hcol v y h2]; ring
    linarith
  have hall : (∑ k, ∑ x, ∑ y, p k x * H x y * q l y) = 0 := by
    simp_rw [show ∀ k, (∑ x, ∑ y, p k x * H x y * q l y) =
      ∑ y, ∑ x, p k x * H x y * q l y from fun _ => sum_comm]
    rw [sum_comm]
    exact sum_eq_zero fun y _ => annihilate y
  simp_rw [hp] at hall
  norm_num at hall

/-- No two families of sizes four and five with disjoint supports in
each family have all cross-pairings equal to one for an order-eight
Hadamard matrix over the rationals. Unused coordinates are allowed. -/
theorem walsh_no (H : Fin 8 → Fin 8 → ℚ)
    (p : Fin 4 → Fin 8 → ℚ) (q : Fin 5 → Fin 8 → ℚ)
    (hsign : ∀ x y, H x y = 1 ∨ H x y = -1)
    (hrow : ∀ x y, x ≠ y → ∑ z, H x z * H y z = 0)
    (hcol : ∀ u v, u ≠ v → ∑ x, H x u * H x v = 0)
    (hd : ∀ i j x, p i x ≠ 0 → p j x ≠ 0 → i = j)
    (he : ∀ i j y, q i y ≠ 0 → q j y ≠ 0 → i = j)
    (hp : ∀ i j, ∑ x, ∑ y, p i x * H x y * q j y = 1) : False := by
  have hne (j : Fin 5) : ∃ y, q j y ≠ 0 := by
    by_contra h
    have hz (y : Fin 8) : q j y = 0 := by
      by_contra hy
      exact h ⟨y, hy⟩
    have ht := hp 0 j
    simp [hz] at ht
  obtain ⟨i, j, u, v, hij, hu, hv⟩ := two_singles he hne
  have huv : u ≠ v := by
    intro h
    subst v
    exact hij (he i j u hu.1 hv.1)
  obtain ⟨A, hA, hA'⟩ := common_scalar (p := p) (H := H) hu (fun k => hp k i)
  obtain ⟨B, _, hB'⟩ := common_scalar (p := p) (H := H) hv (fun k => hp k j)
  have ha : sign8 (fun x => H x u) := fun x => hsign x u
  have hb : sign8 (fun x => H x v) := fun x => hsign x v
  have ho := hcol u v huv
  have hboth (s : ℚ) (hs : s = 1 ∨ s = -1) : A + s * B ≠ 0 := by
    intro hz
    obtain ⟨k, l, x, y, hkl, hx, hy⟩ := two_row_singles ha hb ho hd hA' hB' hA hs hz
    exact no_row_singles hsign hrow hd he hp hkl hx hy
  exact third_column hcol he hp hu hv
    (row_total ha hb ho hd hA' hB' (hboth 1 (Or.inl rfl)) (hboth (-1) (Or.inr rfl)))

#print axioms walsh_no
end CZ
