/-
Adapted from OpenAI's math repository, Apache-2.0. See LICENSE-OpenAI.
The six source links below pin the original files. Adaptation by mikec-ai/Codex.
Combined modules for Mathlib v4.19, narrowed imports, used an equivalent
Cauchy-Schwarz lemma, dropped an unused counting identity, and adjusted
natural-number divisibility, coprimality and simplification proofs.
The conclusion and hypotheses of reduced_common_center_from_lift_moments
are unchanged. This file does not prove the required moment hypothesis.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Int.GCD
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

-- Source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter/IncidenceBase.lean

namespace OAI

namespace Ostmann.QuadraticCenter
open Finset

variable {ι α : Type*} [Fintype ι] [Fintype α] [DecidableEq α]

def totalIncidences (A : ι → Finset α) : ℝ := ∑ i, (A i).card

def columnDegree (A : ι → Finset α) (p : α) : ℝ :=
  ∑ i, if p ∈ A i then 1 else 0

omit [Fintype ι] in
theorem row_eq_indicator_sum (A : ι → Finset α) (i : ι) :
    ((A i).card : ℝ) = ∑ p : α, if p ∈ A i then 1 else 0 := by
  simp

theorem totalIncidences_eq_sum_columns (A : ι → Finset α) :
    totalIncidences A = ∑ p, columnDegree A p := by
  simp only [totalIncidences, row_eq_indicator_sum, columnDegree]
  exact Finset.sum_comm

theorem sum_columns_sq (A : ι → Finset α) :
    ∑ p, columnDegree A p ^ 2 = ∑ i, ∑ j, ((A i ∩ A j).card : ℝ) := by
  simp only [columnDegree, pow_two, Finset.sum_mul, Finset.mul_sum]
  calc
    (∑ p : α, ∑ i : ι, ∑ j : ι,
      (if p ∈ A j then (1 : ℝ) else 0) * (if p ∈ A i then 1 else 0)) =
        ∑ i : ι, ∑ j : ι, ∑ p : α,
          (if p ∈ A j then (1 : ℝ) else 0) * (if p ∈ A i then 1 else 0) := by
      rw [Finset.sum_comm]
      congr 1
      ext i
      exact Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro i hi
      apply Finset.sum_congr rfl
      intro j hj
      calc
        (∑ p : α, (if p ∈ A j then (1 : ℝ) else 0) *
          (if p ∈ A i then 1 else 0)) =
            ∑ p : α, if p ∈ A i ∩ A j then (1 : ℝ) else 0 := by
          apply Finset.sum_congr rfl
          intro p hp
          by_cases hi : p ∈ A i <;> by_cases hj : p ∈ A j <;> simp [hi, hj]
        _ = _ := (row_eq_indicator_sum (fun _ : Unit => A i ∩ A j) ()).symm

theorem incidence_second_moment_bound (A : ι → Finset α) (k : ℝ)
    (hk : 0 ≤ k)
    (hinter : ∀ i j, i ≠ j → ((A i ∩ A j).card : ℝ) ≤ k) :
    ∑ p, columnDegree A p ^ 2 ≤
      totalIncidences A + k * (Fintype.card ι : ℝ) ^ 2 := by
  classical
  rw [sum_columns_sq]
  calc
    (∑ i, ∑ j, ((A i ∩ A j).card : ℝ)) ≤
        ∑ i, ∑ j, ((if i = j then ((A i).card : ℝ) else 0) + k) := by
      apply Finset.sum_le_sum
      intro i hi
      apply Finset.sum_le_sum
      intro j hj
      by_cases h : i = j
      · subst j
        simp only [Finset.inter_self, ite_true]
        linarith
      · simpa [h] using hinter i j h
    _ = totalIncidences A + k * (Fintype.card ι : ℝ) ^ 2 := by
      simp [Finset.sum_add_distrib, totalIncidences, pow_two]
      ring

theorem incidence_cauchy_bound (A : ι → Finset α) (k : ℝ)
    (hk : 0 ≤ k)
    (hinter : ∀ i j, i ≠ j → ((A i ∩ A j).card : ℝ) ≤ k) :
    totalIncidences A ^ 2 ≤ (Fintype.card α : ℝ) *
      (totalIncidences A + k * (Fintype.card ι : ℝ) ^ 2) := by
  calc
    totalIncidences A ^ 2 = (∑ p, columnDegree A p) ^ 2 := by
      rw [totalIncidences_eq_sum_columns]
    _ ≤ (Fintype.card α : ℝ) * ∑ p, columnDegree A p ^ 2 := by
      simpa using (Finset.sum_mul_sq_le_sq_mul_sq Finset.univ
        (fun _ : α => (1 : ℝ)) (columnDegree A))
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (incidence_second_moment_bound A k hk hinter) (by positivity)

theorem totalIncidences_le_twice_card (A : ι → Finset α) (k s : ℝ)
    (hk : 0 ≤ k) (hs : 0 ≤ s)
    (hrow : ∀ i, s ≤ ((A i).card : ℝ))
    (hinter : ∀ i j, i ≠ j → ((A i ∩ A j).card : ℝ) ≤ k)
    (hgap : 2 * k * (Fintype.card α : ℝ) ≤ s ^ 2) :
    totalIncidences A ≤ 2 * (Fintype.card α : ℝ) := by
  have hR : 0 ≤ totalIncidences A := Finset.sum_nonneg (by intros; positivity)
  have hb : (Fintype.card ι : ℝ) * s ≤ totalIncidences A := by
    simpa [totalIncidences] using
      (Finset.sum_le_sum (s := Finset.univ) (fun i _ => hrow i))
  have hsq : ((Fintype.card ι : ℝ) * s) ^ 2 ≤ totalIncidences A ^ 2 :=
    sq_le_sq₀ (by positivity) hR |>.mpr hb
  have hscaled := mul_le_mul_of_nonneg_right hgap
    (sq_nonneg (Fintype.card ι : ℝ))
  have hcs := incidence_cauchy_bound A k hk hinter
  nlinarith

end Ostmann.QuadraticCenter

end OAI

-- Source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter/IncidenceFactorial.lean

namespace OAI

namespace Ostmann.QuadraticCenter
open Finset

theorem descFactorial_le_pow_mul (r lo hi : ℕ) (h : lo ≤ hi) :
    r.descFactorial hi ≤ r ^ (hi - lo) * r.descFactorial lo := by
  rw [← Nat.descFactorial_mul_descFactorial h]
  exact Nat.mul_le_mul_right _ ((Nat.descFactorial_le_pow _ _).trans
    (Nat.pow_le_pow_left (Nat.sub_le _ _) _))

variable {ι α : Type*} [Fintype ι]

theorem small_rows_moment_bound (r : ι → ℕ) (lo hi t : ℕ) (h : lo ≤ hi) :
    (∑ i ∈ Finset.univ.filter (fun i => r i < t), (r i).descFactorial hi) ≤
      t ^ (hi - lo) * ∑ i, (r i).descFactorial lo := by
  classical
  calc
    (∑ i ∈ Finset.univ.filter (fun i => r i < t), (r i).descFactorial hi) ≤
        ∑ i ∈ Finset.univ.filter (fun i => r i < t),
          t ^ (hi - lo) * (r i).descFactorial lo := by
      apply Finset.sum_le_sum
      intro i hi'
      have hir : r i ≤ t := Nat.le_of_lt (Finset.mem_filter.mp hi').2
      exact (descFactorial_le_pow_mul (r i) lo hi h).trans
        (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hir _))
    _ = t ^ (hi - lo) *
        ∑ i ∈ Finset.univ.filter (fun i => r i < t), (r i).descFactorial lo := by
      rw [Finset.mul_sum]
    _ ≤ _ := Nat.mul_le_mul_left _ (Finset.sum_le_sum_of_subset (by simp))

theorem high_rows_moment_lower (r : ι → ℕ) (lo hi t mass : ℕ)
    (h : lo ≤ hi)
    (hmass : mass + t ^ (hi - lo) * ∑ i, (r i).descFactorial lo ≤
      ∑ i, (r i).descFactorial hi) :
    mass ≤ ∑ i ∈ Finset.univ.filter (fun i => t ≤ r i), (r i).descFactorial hi := by
  classical
  have hsmall := small_rows_moment_bound r lo hi t h
  have hsplit := Finset.sum_filter_add_sum_filter_not
    (s := Finset.univ) (p := fun i => r i < t) (f := fun i => (r i).descFactorial hi)
  simp only [not_lt] at hsplit
  omega

variable [Fintype α] [DecidableEq α]

omit [Fintype α] [DecidableEq α] in
theorem moment_le_pow_mul_total [Fintype α] [DecidableEq α] (A : ι → Finset α) (n M : ℕ)
    (hmax : ∀ i, (A i).card ≤ M) :
    (∑ i, ((A i).card.descFactorial (n + 1) : ℝ)) ≤
      (M : ℝ) ^ n * totalIncidences A := by
  calc
    (∑ i, ((A i).card.descFactorial (n + 1) : ℝ)) ≤
        ∑ i, (M : ℝ) ^ n * ((A i).card : ℝ) := by
      apply Finset.sum_le_sum
      intro i hi
      have hnat : (A i).card.descFactorial (n + 1) ≤ M ^ n * (A i).card := by
        calc
          (A i).card.descFactorial (n + 1) ≤ (A i).card ^ (n + 1) :=
            Nat.descFactorial_le_pow _ _
          _ = (A i).card ^ n * (A i).card := Nat.pow_succ _ _
          _ ≤ _ := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (hmax i) _)
      exact_mod_cast hnat
    _ = _ := by rw [← Finset.mul_sum]; rfl

theorem exists_large_row [Nonempty ι] (A : ι → Finset α)
    (n : ℕ) (k s mass : ℝ) (hk : 0 ≤ k) (hs : 0 ≤ s)
    (hrow : ∀ i, s ≤ ((A i).card : ℝ))
    (hinter : ∀ i j, i ≠ j → ((A i ∩ A j).card : ℝ) ≤ k)
    (hgap : 2 * k * (Fintype.card α : ℝ) ≤ s ^ 2)
    (hmass : mass ≤ ∑ i, ((A i).card.descFactorial (n + 1) : ℝ)) :
    ∃ i, mass ≤ 2 * (Fintype.card α : ℝ) * ((A i).card : ℝ) ^ n := by
  classical
  obtain ⟨i, hi, hmax⟩ := Finset.exists_max_image Finset.univ
    (fun i => (A i).card) Finset.univ_nonempty
  refine ⟨i, ?_⟩
  have htotal := totalIncidences_le_twice_card A k s hk hs hrow hinter hgap
  calc
    mass ≤ ∑ i, ((A i).card.descFactorial (n + 1) : ℝ) := hmass
    _ ≤ ((A i).card : ℝ) ^ n * totalIncidences A :=
      moment_le_pow_mul_total A n (A i).card (fun j => hmax j (Finset.mem_univ _))
    _ ≤ ((A i).card : ℝ) ^ n * (2 * (Fintype.card α : ℝ)) :=
      mul_le_mul_of_nonneg_left htotal (by positivity)
    _ = _ := by ring

end Ostmann.QuadraticCenter

end OAI

-- Source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter/Incidence.lean

namespace OAI

namespace Ostmann.QuadraticCenter
open Finset

theorem common_center_from_moments
    {ι α : Type*} [Fintype ι] [Fintype α] [DecidableEq α]
    (A : ι → Finset α) (n lo t k mass : ℕ)
    (hlo : lo ≤ n + 1) (hpos : 0 < mass)
    (hmoment : mass + t ^ (n + 1 - lo) * ∑ i, (A i).card.descFactorial lo ≤
      ∑ i, (A i).card.descFactorial (n + 1))
    (hinter : ∀ i j, i ≠ j → (A i ∩ A j).card ≤ k)
    (hgap : 2 * k * Fintype.card α ≤ t ^ 2) :
    ∃ i, t ≤ (A i).card ∧
      (mass : ℝ) ≤ 2 * (Fintype.card α : ℝ) * ((A i).card : ℝ) ^ n := by
  classical
  have hhigh := high_rows_moment_lower (fun i => (A i).card) lo (n + 1) t mass
    hlo hmoment
  let H := {i : ι // t ≤ (A i).card}
  have hne : Nonempty H := by
    by_contra h
    have hzero : (∑ i ∈ Finset.univ.filter (fun i => t ≤ (A i).card),
        (A i).card.descFactorial (n + 1)) = 0 := by
      apply Finset.sum_eq_zero
      intro i hi
      exact False.elim (h ⟨⟨i, (Finset.mem_filter.mp hi).2⟩⟩)
    exact (not_le_of_gt hpos) (hhigh.trans_eq hzero)
  have : Nonempty H := hne
  have hmass : (mass : ℝ) ≤ ∑ i : H, ((A i.val).card.descFactorial (n + 1) : ℝ) := by
    have heq : (∑ i : H, (A i.val).card.descFactorial (n + 1)) =
        ∑ i ∈ Finset.univ.filter (fun i => t ≤ (A i).card),
          (A i).card.descFactorial (n + 1) := by
      simpa [H] using (Finset.sum_subtype_eq_sum_filter (s := Finset.univ)
        (p := fun i => t ≤ (A i).card) (fun i => (A i).card.descFactorial (n + 1)))
    have hnat : mass ≤ ∑ i : H, (A i.val).card.descFactorial (n + 1) := by
      rw [heq]
      exact hhigh
    exact_mod_cast hnat
  obtain ⟨i, hi⟩ := exists_large_row (fun i : H => A i.val) n k t mass
    (by positivity) (by positivity) (fun i => by exact_mod_cast i.property)
    (fun i j hij => by
      exact_mod_cast hinter i.val j.val (fun h => hij (Subtype.ext h)))
    (by exact_mod_cast hgap) hmass
  exact ⟨i.val, i.property, hi⟩

end Ostmann.QuadraticCenter

end OAI

-- Source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter/PrimeIncidence.lean

namespace OAI

namespace Ostmann.QuadraticCenter
open scoped BigOperators

def matchingPrimes (P : Finset ℕ) (a n : ℤ) (t : ℕ → ℤ) : Finset ℕ :=
  P.filter (fun p => (p : ℤ) ∣ n - a * t p)

@[simp] theorem mem_matchingPrimes {P : Finset ℕ} {a n : ℤ} {t : ℕ → ℤ} {p : ℕ} :
    p ∈ matchingPrimes P a n t ↔ p ∈ P ∧ (p : ℤ) ∣ n - a * t p := by
  simp [matchingPrimes]

theorem matchingPrimes_inter_dvd {P : Finset ℕ} {a n m : ℤ} {t : ℕ → ℤ}
    {p : ℕ} (hp : p ∈ matchingPrimes P a n t ∩ matchingPrimes P a m t) :
    p ∣ (n - m).natAbs := by
  rcases Finset.mem_inter.mp hp with ⟨hn, hm⟩
  have hd := dvd_sub (mem_matchingPrimes.mp hn).2 (mem_matchingPrimes.mp hm).2
  rw [sub_sub_sub_cancel_right] at hd
  exact Int.natCast_dvd.mp hd

theorem matchingPrimes_inter_prod_dvd {P : Finset ℕ}
    (hP : ∀ p ∈ P, Nat.Prime p) (a n m : ℤ) (t : ℕ → ℤ) :
    (∏ p ∈ matchingPrimes P a n t ∩ matchingPrimes P a m t, p) ∣
      (n - m).natAbs := by
  apply Int.natCast_dvd.mp
  rw [Nat.cast_prod]
  apply Finset.prod_dvd_of_coprime
  · intro p hp q hq hpq
    have hpP := (mem_matchingPrimes.mp (Finset.mem_inter.mp hp).1).1
    have hqP := (mem_matchingPrimes.mp (Finset.mem_inter.mp hq).1).1
    exact ((Nat.coprime_primes (hP p hpP) (hP q hqP)).mpr hpq).isCoprime
  · intro p hp
    exact Int.natCast_dvd.mpr (matchingPrimes_inter_dvd hp)

theorem matchingPrimes_inter_card_le {P : Finset ℕ}
    (hP : ∀ p ∈ P, Nat.Prime p) (a n m : ℤ) (t : ℕ → ℤ)
    {Z k : ℕ} (hZ : 1 ≤ Z) (hlarge : ∀ p ∈ P, Z ≤ p) (hne : n ≠ m)
    (hbound : (n - m).natAbs < Z ^ (k + 1)) :
    (matchingPrimes P a n t ∩ matchingPrimes P a m t).card ≤ k := by
  let S := matchingPrimes P a n t ∩ matchingPrimes P a m t
  have hprod : Z ^ S.card ≤ ∏ p ∈ S, p := by
    rw [← Finset.prod_const]
    apply Finset.prod_le_prod (fun _ _ => Nat.zero_le _)
    intro p hp
    exact hlarge p (mem_matchingPrimes.mp (Finset.mem_inter.mp hp).1).1
  have hd : (∏ p ∈ S, p) ∣ (n - m).natAbs :=
    matchingPrimes_inter_prod_dvd hP a n m t
  have hpos : 0 < (n - m).natAbs := Int.natAbs_pos.mpr (sub_ne_zero.mpr hne)
  have hsmall : Z ^ S.card < Z ^ (k + 1) :=
    (hprod.trans (Nat.le_of_dvd hpos hd)).trans_lt hbound
  by_contra hh
  have hc : k + 1 ≤ S.card := by dsimp [S]; omega
  exact (not_le_of_gt hsmall) (Nat.pow_le_pow_right hZ hc)

def primeMatchingRow (P : Finset ℕ) (a n : ℤ) (t : ℕ → ℤ) : Finset P :=
  (matchingPrimes P a n t).subtype (fun p => p ∈ P)

@[simp] theorem card_primeMatchingRow (P : Finset ℕ) (a n : ℤ) (t : ℕ → ℤ) :
    (primeMatchingRow P a n t).card = (matchingPrimes P a n t).card := by
  rw [primeMatchingRow, Finset.card_subtype]
  congr 1
  exact Finset.filter_eq_self.mpr (fun p hp => (mem_matchingPrimes.mp hp).1)

@[simp] theorem card_primeMatchingRow_inter (P : Finset ℕ) (a n m : ℤ)
    (t : ℕ → ℤ) :
    (primeMatchingRow P a n t ∩ primeMatchingRow P a m t).card =
      (matchingPrimes P a n t ∩ matchingPrimes P a m t).card := by
  have he : primeMatchingRow P a n t ∩ primeMatchingRow P a m t =
      (matchingPrimes P a n t ∩ matchingPrimes P a m t).subtype (fun p => p ∈ P) := by
    ext p
    simp [primeMatchingRow]
  rw [he, Finset.card_subtype]
  congr 1
  exact Finset.filter_eq_self.mpr
    (fun p hp => (mem_matchingPrimes.mp (Finset.mem_inter.mp hp).1).1)

theorem common_integer_lift_from_moments {ι : Type*} [Fintype ι]
    (P : Finset ℕ) (hP : ∀ p ∈ P, Nat.Prime p) (a : ℤ) (t : ℕ → ℤ)
    (lift : ι → ℤ) (hinj : Function.Injective lift)
    (n lo cutoff k mass Z : ℕ) (hZ : 1 ≤ Z) (hlarge : ∀ p ∈ P, Z ≤ p)
    (hlo : lo ≤ n + 1) (hpos : 0 < mass)
    (hmoment : mass + cutoff ^ (n + 1 - lo) *
        ∑ i, (matchingPrimes P a (lift i) t).card.descFactorial lo ≤
        ∑ i, (matchingPrimes P a (lift i) t).card.descFactorial (n + 1))
    (hbound : ∀ i j, i ≠ j → (lift i - lift j).natAbs < Z ^ (k + 1))
    (hgap : 2 * k * P.card ≤ cutoff ^ 2) :
    ∃ i, cutoff ≤ (matchingPrimes P a (lift i) t).card ∧
      (mass : ℝ) ≤ 2 * (P.card : ℝ) *
        ((matchingPrimes P a (lift i) t).card : ℝ) ^ n := by
  have h := common_center_from_moments
    (fun i => primeMatchingRow P a (lift i) t) n lo cutoff k mass hlo hpos
    (by simpa only [card_primeMatchingRow] using hmoment)
    (fun i j hij => by
      rw [card_primeMatchingRow_inter]
      exact matchingPrimes_inter_card_le hP a (lift i) (lift j) t hZ hlarge
        (fun he => hij (hinj he)) (hbound i j hij))
    (by simpa using hgap)
  simpa only [card_primeMatchingRow, Fintype.card_coe] using h

end Ostmann.QuadraticCenter

end OAI

-- Source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter/RationalReduction.lean

namespace OAI

namespace Ostmann.QuadraticCenter

theorem reduced_fraction_preserves_matching {a : ℕ} (ha : 0 < a) (n : ℤ) :
    ∃ h : ℤ, ∃ m : ℕ,
      0 < m ∧ m ≤ a ∧ IsCoprime h (m : ℤ) ∧ h.natAbs ≤ n.natAbs ∧
      ∀ p : ℕ, Nat.Prime p → ¬ p ∣ a → ∀ t : ℤ,
        (p : ℤ) ∣ n - (a : ℤ) * t → (p : ℤ) ∣ h - (m : ℤ) * t := by
  let q : ℚ := Rat.divInt n (a : ℤ)
  have han : (a : ℤ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt ha)
  obtain ⟨c, hnum, hden⟩ := Rat.num_den_mk (q := q) han rfl
  have hcp : 0 < c := by
    have hmp : (0 : ℤ) < q.den := by exact_mod_cast q.pos
    have hap : (0 : ℤ) < a := by exact_mod_cast ha
    rw [hden] at hap
    exact (mul_pos_iff_of_pos_right hmp).mp hap
  have hcabs : 1 ≤ c.natAbs := Int.natAbs_pos.mpr (ne_of_gt hcp)
  have hmdiv : q.den ∣ a := Int.natCast_dvd_natCast.mp (Rat.den_dvd n a)
  refine ⟨q.num, q.den, q.pos, Nat.le_of_dvd ha hmdiv, q.reduced.isCoprime.of_isCoprime_of_dvd_left (by simp), ?_, ?_⟩
  · rw [hnum, Int.natAbs_mul]
    exact Nat.le_mul_of_pos_left _ hcabs
  · intro p hp hpa t ht
    have hpc : IsCoprime (p : ℤ) c := by
      have hpa' : IsCoprime (p : ℤ) (a : ℤ) :=
        ((hp.coprime_iff_not_dvd).mpr hpa).isCoprime
      exact hpa'.of_isCoprime_of_dvd_right ⟨(q.den : ℤ), hden⟩
    have hfactor : n - (a : ℤ) * t = c * (q.num - (q.den : ℤ) * t) := by
      rw [hnum, hden]
      ring
    rw [hfactor] at ht
    exact hpc.dvd_of_dvd_mul_left ht

end Ostmann.QuadraticCenter

end OAI

-- Source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter/CommonCenter.lean

namespace OAI

namespace Ostmann.QuadraticCenter
open scoped BigOperators

theorem reduced_common_center_from_lift_moments {ι : Type*} [Fintype ι]
    (P : Finset ℕ) (hP : ∀ p ∈ P, Nat.Prime p) (a : ℕ) (ha : 0 < a)
    (t : ℕ → ℤ) (lift : ι → ℤ) (hinj : Function.Injective lift)
    (n lo cutoff k mass Z H : ℕ) (haZ : a < Z) (hlarge : ∀ p ∈ P, Z ≤ p)
    (hlifts : ∀ i, (lift i).natAbs ≤ H)
    (hlo : lo ≤ n + 1) (hpos : 0 < mass)
    (hmoment : mass + cutoff ^ (n + 1 - lo) *
        ∑ i, (matchingPrimes P a (lift i) t).card.descFactorial lo ≤
        ∑ i, (matchingPrimes P a (lift i) t).card.descFactorial (n + 1))
    (hbound : ∀ i j, i ≠ j → (lift i - lift j).natAbs < Z ^ (k + 1))
    (hgap : 2 * k * P.card ≤ cutoff ^ 2) :
    ∃ h : ℤ, ∃ m : ℕ, ∃ P₀ : Finset ℕ,
      0 < m ∧ m ≤ a ∧ IsCoprime h (m : ℤ) ∧ h.natAbs ≤ H ∧
      P₀ ⊆ P ∧ cutoff ≤ P₀.card ∧
      (mass : ℝ) ≤ 2 * (P.card : ℝ) * (P₀.card : ℝ) ^ n ∧
      ∀ p ∈ P₀, (p : ℤ) ∣ h - (m : ℤ) * t p := by
  obtain ⟨i, hsize, hmass⟩ := common_integer_lift_from_moments P hP a t lift hinj
    n lo cutoff k mass Z (by omega) hlarge hlo hpos hmoment hbound hgap
  obtain ⟨h, m, hmpos, hma, hcop, hnum, hmatch⟩ :=
    reduced_fraction_preserves_matching ha (lift i)
  refine ⟨h, m, matchingPrimes P a (lift i) t, hmpos, hma, hcop,
    hnum.trans (hlifts i), ?_, hsize, hmass, ?_⟩
  · intro p hp
    exact (mem_matchingPrimes.mp hp).1
  · intro p hp
    rcases mem_matchingPrimes.mp hp with ⟨hpP, hpd⟩
    have hpa : ¬ p ∣ a := Nat.not_dvd_of_pos_of_lt ha (haZ.trans_le (hlarge p hpP))
    exact hmatch p (hP p hpP) hpa (t p) hpd

end Ostmann.QuadraticCenter

end OAI

#print axioms OAI.Ostmann.QuadraticCenter.reduced_common_center_from_lift_moments
