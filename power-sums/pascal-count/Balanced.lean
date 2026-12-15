import Centered

namespace PascalCount
noncomputable section

private lemma balanced_coarse {d b c : ℕ} (hbc : b+c=d) (hc : 0 < c) (hcb : c ≤ b)
    {x q : ℝ} (H : Inside d x q) (he : G d b c x q = 0) :
    (1-x)^2 ≤ 4*d^2*q := by
  have hb : b ≤ d := by omega
  have h := (expansion hb (hcb.trans hb) H H.xlo H.xhi
    (show |x-x|+(d:ℝ)*q ≤ (d:ℝ)*q by simp)).1
  have hg : leading d b c x = (1-x^b)*(1-x^c) := by
    rw [leading,← hbc,pow_add]
    ring
  rw [he,zero_sub,abs_neg,hg] at h
  have hx : 1-x ≤ 1-x^b := sub_le_sub_left
    (by simpa using pow_le_pow_of_le_one H.xlo H.xhi (show 1 ≤ b by omega)) _
  have hy : 1-x ≤ 1-x^c := sub_le_sub_left
    (by simpa using pow_le_pow_of_le_one H.xlo H.xhi (show 1 ≤ c by omega)) _
  have hn := sub_nonneg.mpr H.xhi
  linarith only [mul_le_mul hx hy hn (hn.trans hx),(le_abs_self _).trans h]

private lemma rescale {D X Y : ℝ} (hx : 0 ≤ X) (hy : 0 < Y)
    (he : (1-X/Y)^2 ≤ 4*D^2*(1/Y)) : (Y-X)^2 ≤ 4*D^2*(X+Y) := by
  have hmul := mul_le_mul_of_nonneg_left he (sq_nonneg Y)
  have h₁ : Y^2 * (1-X/Y)^2 = (Y-X)^2 := by field_simp
  have h₂ : Y^2 * (4*D^2*(1/Y)) = 4*D^2*Y := by field_simp; ring
  rw [h₁,h₂] at hmul
  exact hmul.trans (mul_le_mul_of_nonneg_left (by linarith) (by positivity))

private lemma centered_bound {d b c X Y : ℕ} (hbc : b+c=d) (hc : 0 < c) (hcb : c ≤ b)
    (hy : 0 < (Y:ℝ)) (hxy : (X:ℝ) ≤ Y)
    (he : equation d b c X Y)
    (hg : ((Y:ℝ)-X)^2 ≤ 4*(d:ℝ)^2*((X:ℝ)+Y)) :
    |((Y:ℝ)-X)^2-((X:ℝ)+Y)| ≤ 256*(d:ℝ)^8 := by
  let m : ℝ := X + (Y:ℝ)
  let z : ℝ := (Y:ℝ) - X
  change |z^2-m| ≤ _
  change z^2 ≤ 4*(d:ℝ)^2*m at hg
  have hm : 0 < m := by unfold m; positivity
  have hz : 0 ≤ z := sub_nonneg.mpr hxy
  have hdm : (1:ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
  by_cases hcut : 16*(d:ℝ)^4 ≤ m
  · have h₁ : 1-z/m = X*(2/m) := by
      field_simp
      unfold m z
      ring
    have h₂ : 1+z/m = Y*(2/m) := by
      field_simp
      unfold m z
      ring
    have hit := Pair.averages_equal hbc h₁ h₂ he
    let R := 4*(d:ℝ)^2/m
    have h₃ : (z/m)^2 ≤ R := by
      unfold R
      rw [div_pow, div_le_div_iff₀ (pow_pos hm 2) hm]
      linarith only [mul_le_mul_of_nonneg_right hg hm.le]
    have h₄ : (d:ℝ)*(2/m) ≤ R := by
      unfold R
      rw [← mul_div_assoc,div_le_div_iff_of_pos_right hm]
      nlinarith
    have h₅ : 4*(d:ℝ)^2*R ≤ 1 := by
      unfold R
      rw [← mul_div_assoc,div_le_one hm]
      linarith
    have h₆ : R ≤ 1 := by
      unfold R
      rw [div_le_one hm]
      have hp := pow_le_pow_right₀ hdm (show 2 ≤ (4:ℕ) by decide)
      linarith only [hp,hcut,show 0 ≤ (d:ℝ)^2 by positivity]
    have hres := Pair.residual hbc (by omega) hc (by positivity) (by positivity)
      h₃ h₄ h₅ h₆ hit
    have hfact : 2*(z/m)^2-2/m = 2*(z^2-m)/m^2 := by field_simp; ring
    unfold R at hres
    rw [hfact,abs_div,abs_of_pos (by positivity : 0 < m^2),abs_mul,
      abs_of_pos (by norm_num : (0:ℝ) < 2),div_pow,← mul_div_assoc,
      div_le_div_iff_of_pos_right (pow_pos hm 2)] at hres
    linarith only [hres,show 0 ≤ (d:ℝ)^8 by positivity]
  · have hzm : z ≤ m := by unfold z m; linarith [Nat.cast_nonneg (α:=ℝ) X]
    have hpow := pow_le_pow_left₀ hz (hzm.trans (le_of_not_ge hcut)) 2
    have hpow' := pow_le_pow_right₀ hdm (show 4 ≤ (8:ℕ) by decide)
    apply abs_le.mpr
    constructor <;> linarith only [sq_nonneg z,hcut,hpow,hpow',hm,
      show 0 ≤ (d:ℝ)^8 by positivity]

def deviation (X Y : ℕ) : ℤ := ((Y:ℤ)-X)^2-((X:ℤ)+Y)

theorem balanced_bound {d b c n j : ℕ} (hbc : b+c=d) (hc : 0 < c) (hcb : c ≤ b)
    (h : Collision d b c (n,j)) :
    |deviation j (n-j+d)| ≤ 256*(d:ℤ)^8 := by
  have hb : b < d := by omega
  obtain ⟨hy,H,_⟩ := in_triangle hb h
  have he := to_equation hb (hcb.trans_lt hb) h
  simp only [point,Int.cast_natCast] at he
  have h₁ := rescale (D := (d:ℝ))
    (Nat.cast_nonneg j) hy (balanced_coarse hbc hc hcb H (normalized hb (hcb.trans_lt hb) h))
  have hn := h.2.1
  dsimp only at hn
  have hxy : (j:ℝ) ≤ ((n-j+d:ℕ):ℝ) := by exact_mod_cast (show j ≤ n-j+d by omega)
  unfold deviation
  exact_mod_cast centered_bound hbc hc hcb hy hxy he h₁

#print axioms balanced_bound
end
end PascalCount
