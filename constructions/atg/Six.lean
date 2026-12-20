import CZFour
import Cube
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Choose

/-! At least four of six disjoint nonempty column supports are singletons.
Multiplying by the sign of the first of those columns translates it to
frequency zero. A change of coordinates then gives exactly one of the
two sign patterns excluded by Cube.lean. The finite checks below concern
only the three-bit encoding and leave the rational weights arbitrary. -/

namespace CZ
open Finset
set_option autoImplicit false

private def diff8 (a b : Fin 8) : Fin 8 := Fin.ofNat' 8 (a.val ^^^ b.val)

/-- Parity of the dot product with the complemented input word. -/
private def bit (x a : Fin 8) : Bool :=
  let z := (7 - x.val) &&& a.val
  xor (z.testBit 0) (xor (z.testBit 1) (z.testBit 2))

private theorem signs : ∀ x u v, sign3 x u * sign3 x v =
    if bit x (diff8 u v) then -1 else 1 := by decide

private theorem sq_sign : ∀ x u, sign3 x u * sign3 x u = 1 := by decide

private theorem diffs : ∀ u v w : Fin 8, diff8 u v = diff8 u w → v = w := by decide
private theorem zero_diff : ∀ u : Fin 8, diff8 u u = 0 := by decide

private def pack (i j k : Bool) : Fin 8 :=
  Fin.ofNat' 8 (i.toNat + 2 * j.toNat + 4 * k.toNat)

/-- In the plane case extend the first two frequencies to a basis. -/
private def third (a b c : Fin 8) : Fin 8 :=
  if diff8 a b ≠ c then c else
  if a ≠ 1 ∧ b ≠ 1 ∧ c ≠ 1 then 1 else
  if a ≠ 2 ∧ b ≠ 2 ∧ c ≠ 2 then 2 else 4

private def rowCode (a b c x : Fin 8) : Fin 8 :=
  pack (bit x a) (bit x b) (bit x (third a b c))

private theorem pack_bits : ∀ i j k, (pack i j k).val.testBit 0 = i ∧
    (pack i j k).val.testBit 1 = j ∧ (pack i j k).val.testBit 2 = k := by decide

private theorem bit_add : ∀ x a b, bit x (diff8 a b) = xor (bit x a) (bit x b) := by decide

private def subWord (x y : Fin 8) : Fin 8 := Fin.ofNat' 8 (7 - (x.val ^^^ y.val))

private theorem sub_bit : ∀ x y a, bit x a = bit y a → bit (subWord x y) a = false := by decide

private theorem sub_eq : ∀ x y, subWord x y = 7 → x = y := by decide

/-- A basis of three frequencies has trivial common kernel. The word
number 7 represents the zero vector after taking complements. -/
private theorem kernel : ∀ a b c : Fin 8,
    a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → b ≠ c →
    ∀ x, bit x a = false → bit x b = false → bit x (third a b c) = false → x = 7 := by
  decide

private theorem permutes (a b c : Fin 8)
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    Function.Bijective (rowCode a b c) := by
  have inj : Function.Injective (rowCode a b c) := by
    intro x y h
    obtain ⟨fx, gx, hx⟩ := pack_bits (bit x a) (bit x b) (bit x (third a b c))
    obtain ⟨fy, gy, hy⟩ := pack_bits (bit y a) (bit y b) (bit y (third a b c))
    unfold rowCode at h
    rw [h] at fx gx hx
    exact sub_eq x y (kernel a b c ha hb hc hab hac hbc _
      (sub_bit x y a (fx.symm.trans fy))
      (sub_bit x y b (gx.symm.trans gy))
      (sub_bit x y _ (hx.symm.trans hy)))
  exact ⟨inj, Finite.injective_iff_surjective.mp inj⟩

private def model (a b c : Fin 8) := if diff8 a b = c then plane else cube

private theorem model_values (a b c x : Fin 8) :
    model a b c (rowCode a b c x) 0 = 1 ∧
    model a b c (rowCode a b c x) 1 = signBit (bit x a) ∧
    model a b c (rowCode a b c x) 2 = signBit (bit x b) ∧
    model a b c (rowCode a b c x) 3 = signBit (bit x c) := by
  obtain ⟨hx, hy, hz⟩ := pack_bits (bit x a) (bit x b) (bit x (third a b c))
  unfold model
  split
  · rename_i h
    subst c
    refine ⟨rfl, congrArg signBit hx, congrArg signBit hy, ?_⟩
    rw [bit_add]
    exact congrArg signBit (congrArg₂ xor hx hy)
  · rename_i h
    have ht : third a b c = c := by simp [third, h]
    refine ⟨rfl, congrArg signBit hx, congrArg signBit hy, ?_⟩
    exact congrArg signBit (hz.trans (congrArg (bit x) ht))

private theorem sign_change (x u v : Fin 8) :
    (sign3 x u : ℚ) * (sign3 x v : ℚ) = signBit (bit x (diff8 u v)) := by
  rw [← Int.cast_mul, signs]
  simp [signBit]

/-- Normalize four distinct columns by the sign of the first column.
The other three either give a basis or sum to zero. -/
private theorem normalize (y : Fin 4 → Fin 8) (hy : Function.Injective y) :
    ∃ (H : Fin 8 → Fin 4 → ℚ) (e : Fin 8 ≃ Fin 8), (H = plane ∨ H = cube) ∧
      ∀ x j, H (e x) j = (sign3 x (y 0) : ℚ) * (sign3 x (y j) : ℚ) := by
  let a := diff8 (y 0) (y 1)
  let b := diff8 (y 0) (y 2)
  let c := diff8 (y 0) (y 3)
  have hinj : Function.Injective (fun j => diff8 (y 0) (y j)) :=
    fun _ _ h => hy (diffs _ _ _ h)
  have hn (j : Fin 4) (hj : j ≠ 0) : diff8 (y 0) (y j) ≠ 0 := by
    rw [← zero_diff (y 0)]
    exact hinj.ne hj
  have hb := permutes a b c (hn 1 (by decide)) (hn 2 (by decide)) (hn 3 (by decide))
    (hinj.ne (show (1 : Fin 4) ≠ 2 by decide)) (hinj.ne (show (1 : Fin 4) ≠ 3 by decide))
    (hinj.ne (show (2 : Fin 4) ≠ 3 by decide))
  refine ⟨model a b c, Equiv.ofBijective (rowCode a b c) hb, ?_, ?_⟩
  · unfold model
    split
    · exact Or.inl rfl
    · exact Or.inr rfl
  · intro x j
    obtain ⟨h0, h1, h2, h3⟩ := model_values a b c x
    fin_cases j
    · have hz : (sign3 x (y 0) : ℚ) * (sign3 x (y 0) : ℚ) = 1 := by
        rw [← Int.cast_mul, sq_sign, Int.cast_one]
      exact h0.trans hz.symm
    · rw [sign_change]
      exact h1
    · rw [sign_change]
      exact h2
    · rw [sign_change]
      exact h3

/-- Six nonempty pairwise disjoint supports on eight letters include
at least four singletons. Their four coordinates are distinct. -/
private theorem choose_four (q : Fin 6 → Fin 8 → ℚ)
    (he : ∀ i j y, q i y ≠ 0 → q j y ≠ 0 → i = j)
    (hne : ∀ i, ∃ x, q i x ≠ 0) :
    ∃ (g : Fin 4 → Fin 6) (y : Fin 4 → Fin 8), Function.Injective y ∧
      (∀ k, q (g k) (y k) ≠ 0) ∧ (∀ k z, z ≠ y k → q (g k) z = 0) := by
  let S (j : Fin 6) := univ.filter fun x => q j x ≠ 0
  have hm (j : Fin 6) (x : Fin 8) : x ∈ S j ↔ q j x ≠ 0 := by simp [S]
  have ht : (univ.biUnion S).card = ∑ j, (S j).card := by
    apply card_biUnion
    intro i _ j _ hij
    apply disjoint_left.mpr
    intro x hx hy
    exact hij (he i j x ((hm i x).mp hx) ((hm j x).mp hy))
  have hb : ∑ j, (S j).card ≤ 8 := by
    rw [← ht]
    exact (card_le_univ _).trans_eq (Fintype.card_fin 8)
  have each (j : Fin 6) (_ : j ∈ univ) :
      2 ≤ (S j).card + (if (S j).card = 1 then 1 else 0) := by
    obtain ⟨x, hx⟩ := hne j
    have hpos := card_pos.mpr (show (S j).Nonempty from ⟨x, (hm j x).mpr hx⟩)
    split <;> omega
  have hsum := sum_le_sum each
  rw [sum_add_distrib, ← card_filter] at hsum
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_id] at hsum
  let J := univ.filter fun j => (S j).card = 1
  have hc : 4 ≤ J.card := by unfold J; omega
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin 4) ≤ Fintype.card {j // j ∈ J} by
      rw [Fintype.card_fin, Fintype.card_coe]
      exact hc)
  let g : Fin 4 → Fin 6 := fun k => (e k).val
  have hg : Function.Injective g := fun _ _ h => e.injective (Subtype.ext h)
  have hs (k : Fin 4) : (S (g k)).card = 1 := (mem_filter.mp (e k).property).2
  choose y hy using fun k => card_eq_one.mp (hs k)
  have hq (k : Fin 4) : q (g k) (y k) ≠ 0 := by
    rw [← hm, hy]
    exact mem_singleton_self _
  refine ⟨g, y, ?_, hq, ?_⟩
  · intro k l h
    exact hg (he (g k) (g l) (y k) (hq k) (by rw [h]; exact hq l))
  · intro k z h
    by_contra hn
    have hx := (hm _ _).mpr hn
    rw [hy, mem_singleton] at hx
    exact h hx

/-- The six-column obstruction for Eto's original three-copy signs.
Zeros in unused letters are allowed on both sides. -/
theorem six_no (p : Fin 3 → Fin 8 → ℚ) (q : Fin 6 → Fin 8 → ℚ)
    (hd : ∀ i j x, p i x ≠ 0 → p j x ≠ 0 → i = j)
    (he : ∀ i j y, q i y ≠ 0 → q j y ≠ 0 → i = j)
    (hp : ∀ i j, ∑ x, ∑ y, p i x * (sign3 x y : ℚ) * q j y = 1) : False := by
  have hne (j : Fin 6) : ∃ x, q j x ≠ 0 := by
    by_contra h
    have hz (x : Fin 8) : q j x = 0 := by
      by_contra hn
      exact h ⟨x, hn⟩
    have hw := hp 0 j
    simp [hz] at hw
  obtain ⟨g, y, hy, hq, hzero⟩ := choose_four q he hne
  have heval (i : Fin 3) (k : Fin 4) :
      (∑ x, p i x * (sign3 x (y k) : ℚ)) * q (g k) (y k) = 1 := by
    rw [sum_mul, ← hp i (g k)]
    apply sum_congr rfl
    intro x _
    symm
    apply sum_eq_single_of_mem _ (mem_univ _)
    intro z _ hz
    rw [hzero k z hz, mul_zero]
  let u (k : Fin 4) := ∑ x, p 0 x * (sign3 x (y k) : ℚ)
  have hu (k : Fin 4) : u k ≠ 0 := left_ne_zero_of_mul ((heval 0 k).trans_ne one_ne_zero)
  have hs (i : Fin 3) (k : Fin 4) : ∑ x, p i x * (sign3 x (y k) : ℚ) = u k :=
    mul_right_cancel₀ (hq k) ((heval i k).trans (heval 0 k).symm)
  obtain ⟨H, e, hmat, hrel⟩ := normalize y hy
  let v (i : Fin 3) (z : Fin 8) := p i (e.symm z) * (sign3 (e.symm z) (y 0) : ℚ)
  apply cube_no H v u hmat _ hu
  · intro i k
    rw [← e.sum_comp (fun z => v i z * H z k), ← hs i k]
    apply sum_congr rfl
    intro x _
    simp only [v, Equiv.symm_apply_apply, hrel]
    rw [← mul_assoc, mul_assoc (p i x), ← Int.cast_mul, sq_sign, Int.cast_one, mul_one]
  · intro i j z hi hj
    exact hd i j (e.symm z) (left_ne_zero_of_mul hi) (left_ne_zero_of_mul hj)

#print axioms six_no
end CZ
