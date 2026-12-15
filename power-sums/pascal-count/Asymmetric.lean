import Line
import Fit

/-! Connect the real estimates to genuine Pascal collisions. -/
namespace PascalCount
noncomputable section
open Finset

lemma in_triangle {n j d b c : ℕ} (hb : b < d) (h : Collision d b c (n,j)) :
    let y := ((n-j+d : ℕ) : ℝ)
    0 < y ∧ Inside d (j/y) (1/y) ∧ j/y < 1 := by
  obtain ⟨hj,hn,_⟩ := h
  dsimp only at hj hn
  let y := ((n-j+d : ℕ) : ℝ)
  have hy : 0 < y := by
    unfold y
    exact_mod_cast (show 0 < n-j+d by omega)
  have hlo : (d:ℝ) ≤ j := by exact_mod_cast hj
  have hhi : (j:ℝ)+d ≤ y := by unfold y; exact_mod_cast (show j+d ≤ n-j+d by omega)
  have hlt : (j:ℝ) < y := by unfold y; exact_mod_cast (show j < n-j+d by omega)
  refine ⟨hy,⟨by positivity,?_,?_⟩,(div_lt_one hy).mpr hlt⟩
  · rw [← mul_div_assoc,mul_one]
    exact div_le_div_of_nonneg_right hlo hy.le
  · rw [← mul_div_assoc,mul_one,← add_div]
    exact (div_le_one hy).mpr hhi

theorem line_from_pascal {n j d b c : ℕ} {r : ℝ} (D : Direction d b c r)
    (hc : 0 < c) (hcb : c ≤ b) (ha : b+c < d) (h : Collision d b c (n,j)) :
    let y := ((n-j+d : ℕ) : ℝ)
    |(j:ℝ)-r*y-intercept d b c r| * y ≤ 4356*(d:ℝ)^12 := by
  let y := ((n-j+d : ℕ) : ℝ)
  have hb : b < d := by omega
  obtain ⟨hy,H,hx⟩ := in_triangle hb h
  have he := line_error D hc hcb ha H hx (normalized hb (by omega) h)
  change |(j:ℝ)/y-r-intercept d b c r*(1/y)| ≤ 4356*(d:ℝ)^12*(1/y)^2 at he
  have hi : (j:ℝ)/y-r-intercept d b c r*(1/y) =
      ((j:ℝ)-r*y-intercept d b c r)/y := by
    have hn : 0 < y := hy
    field_simp
    ring
  have hy' : 0 < y := hy
  rw [hi,abs_div,abs_of_pos hy',div_pow,one_pow,← mul_div_assoc,mul_one,
    div_le_div_iff₀ hy' (pow_pos hy' 2)] at he
  change |(j:ℝ)-r*y-intercept d b c r| * y ≤ _
  apply le_of_mul_le_mul_right _ hy'
  linarith

theorem fit_of_large {S : Finset Hit} {N D : ℕ}
    (hv : ∀ p ∈ S, Valid N D p.1 p.2)
    (ha : ∀ p ∈ S, p.1.2.1+p.1.2.2 < p.1.1)
    (hy : ∀ p ∈ S, 40000*p.1.1^14 < height p.1 p.2) : Fit S := by
  intro a
  by_cases hex : ∃ z, (a,z) ∈ S
  · obtain ⟨z,hz⟩ := hex
    obtain ⟨hc,hcb,_,_,_,_⟩ := hv _ hz
    have hs : a.2.1+a.2.2 < a.1 := ha _ hz
    obtain ⟨r,H⟩ := direction hc hcb hs
    refine ⟨r,intercept a.1 a.2.1 a.2.2 r,?_⟩
    rintro ⟨n,j⟩ hp
    refine ⟨H.left,H.right,?_,?_⟩
    · exact_mod_cast hy _ hp
    · have hh : Collision a.1 a.2.1 a.2.2 (n,j) := (hv _ hp).2.2.2.2.2
      exact (line_from_pascal H hc hcb hs hh).trans
        (mul_le_mul_of_nonneg_right (by norm_num) (by positivity))
  · exact ⟨0,0,fun z hz => (hex ⟨z,hz⟩).elim⟩

theorem count_large {S : Finset Hit} {N D : ℕ} (hD : 0 < D)
    (hv : ∀ p ∈ S, Valid N D p.1 p.2)
    (ha : ∀ p ∈ S, p.1.2.1+p.1.2.2 < p.1.1)
    (hy : ∀ p ∈ S, 40000*p.1.1^14 < height p.1 p.2) :
    S.card ≤ (D+1)^3 * (Nat.log 2 N + 1) * (40001*D^13) :=
  count_of_fit hD hv (fit_of_large hv ha hy)

/-- If b+c>d then the low powers have at least one extra term, and this
term can be chosen to be the constant 1. -/
lemma lower_excess {d b c : ℕ} (hcb : c ≤ b) (hb : b < d) (ha : d < b+c)
    {x : ℝ} (hx : 0 ≤ x) (hu : x ≤ 1) :
    1 ≤ headSum c x - tailSum (d-b) b x := by
  have hc : c = 1+(c-1) := by omega
  have hsum : headSum c x = 1 + ∑ i ∈ range (c-1), x^(1+i) := by
    unfold headSum
    conv_lhs => rw [hc, sum_range_add]
    simp
  have htail : tailSum (d-b) b x ≤ ∑ i ∈ range (c-1), x^(1+i) := by
    apply le_trans _ (sum_le_sum_of_subset_of_nonneg (s := range (d-b))
      (range_mono (by omega)) (fun i _ _ => pow_nonneg hx _))
    exact sum_le_sum fun i _ => pow_le_pow_of_le_one hx hu (by omega)
  linarith

theorem near_diagonal {n j d b c : ℕ} (hcb : c ≤ b) (hb : b < d) (ha : d < b+c)
    (h : Collision d b c (n,j)) : n-j+d-j ≤ 4*d^2 := by
  let y := ((n-j+d : ℕ) : ℝ)
  obtain ⟨hy,H,_⟩ := in_triangle hb h
  have hx := H.xlo
  have hu := H.xhi
  let x := (j:ℝ)/y
  have hm := lower_excess hcb hb ha hx hu
  have he := (expansion hb.le (hcb.trans hb.le) H hx hu
    (show |x-x| + (d:ℝ)*(1/y) ≤ d*(1/y) by simp)).1
  rw [normalized hb (by omega) h,zero_sub,abs_neg,split_leading hb.le] at he
  have hw := (mul_le_mul_of_nonneg_left hm (sub_nonneg.mpr hu)).trans
    ((le_abs_self _).trans he)
  change (1-(j:ℝ)/y)*1 ≤ 4*d*(d*(1/y)) at hw
  have hy' : 0 < y := hy
  field_simp at hw
  rw [div_le_div_iff_of_pos_right hy'] at hw
  have hh : y ≤ (j:ℝ)+4*d^2 := by linarith
  unfold y at hh
  have hnat : n-j+d ≤ j+4*d^2 := by exact_mod_cast hh
  omega

#print axioms count_large
#print axioms near_diagonal
end
end PascalCount
