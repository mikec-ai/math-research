import Expansion

/-! The normalized equation itself forces proximity to the limiting line. -/
namespace PascalCount
noncomputable section

/-- Test the linear coefficient by moving a small distance to the left.
This uses the global separation lemma and no differentiability assumption. -/
lemma Direction.coeff {d b c : ℕ} {r : ℝ} (H : Direction d b c r)
    (hc : 0 < c) (hcb : c ≤ b) (hb : b ≤ d) :
    1 ≤ 2 * (d:ℝ)^2 * |derivX d b c r| := by
  have hd : (0:ℝ) < d := by exact_mod_cast (show 0 < d by omega)
  let t := min r ((1-r)/(4*(d:ℝ)^2))
  have ht : 0 < t := lt_min H.pos (div_pos (sub_pos.mpr H.lt) (by positivity))
  have ht' : t ≤ r := min_le_left _ _
  have ht'' : t * (4*(d:ℝ)^2) ≤ 1-r :=
    (le_div_iff₀ (by positivity : (0:ℝ) < 4*(d:ℝ)^2)).mp (min_le_right _ _)
  have hx : 0 ≤ r-t := sub_nonneg.mpr ht'
  have hu : r-t ≤ 1 := by linarith [H.lt]
  have hin : Inside d (r-t) 0 := ⟨le_rfl,by simpa using hx,by simpa using hu⟩
  have hi : |r-t-r| = t := by rw [sub_right_comm,sub_self,zero_sub,abs_neg,abs_of_pos ht]
  have hl := H.separation hc hcb hb hx hu
  rw [hi] at hl
  have he := (expansion hb (hcb.trans hb) hin H.pos.le H.lt.le
    (show |r-t-r| + (d:ℝ)*0 ≤ t by rw [hi]; simp)).2
  rw [G_zero hb (hcb.trans hb), H.zero hb,sub_zero,mul_zero,sub_zero] at he
  have ha := abs_sub_le (leading d b c (r-t)) (derivX d b c r * (r-t-r)) 0
  rw [sub_zero,sub_zero,abs_mul,hi] at ha
  have hlow : 1-r ≤ 2*|derivX d b c r| := by
    apply le_of_mul_le_mul_right _ ht
    linarith [mul_le_mul_of_nonneg_right ht'' ht.le, sq_nonneg t]
  linarith [H.right, mul_le_mul_of_nonneg_right hlow (sq_nonneg (d:ℝ))]

lemma Direction.coarse {d b c : ℕ} {x q r : ℝ} (D : Direction d b c r)
    (hc : 0 < c) (hcb : c ≤ b) (ha : b+c < d)
    (H : Inside d x q) (hx : x < 1) (he : G d b c x q = 0) :
    |x-r| ≤ 32*(d:ℝ)^4*q := by
  have hb : b ≤ d := by omega
  have h := (expansion hb (hcb.trans hb) H H.xlo hx.le
    (show |x-x|+(d:ℝ)*q ≤ (d:ℝ)*q by simp)).1
  rw [he,zero_sub,abs_neg] at h
  have sep := (D.separation hc hcb hb H.xlo hx.le).trans h
  have hd : 0 ≤ 8*(d:ℝ)^2 := by positivity
  have hw := mul_le_mul_of_nonneg_right (away ha H hx he) (abs_nonneg (x-r))
  linarith [mul_le_mul_of_nonneg_left sep hd]

def intercept (d b c : ℕ) (r : ℝ) := derivQ d b c r / derivX d b c r

theorem line_error {d b c : ℕ} {x q r : ℝ} (D : Direction d b c r)
    (hc : 0 < c) (hcb : c ≤ b) (ha : b+c < d)
    (H : Inside d x q) (hx : x < 1) (he : G d b c x q = 0) :
    |x-r-intercept d b c r*q| ≤ 4356*(d:ℝ)^12*q^2 := by
  have hb : b ≤ d := by omega
  have hd : (1:ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
  have hpow : (d:ℝ) ≤ (d:ℝ)^4 := by
    simpa using pow_le_pow_right₀ hd (show 1 ≤ (4:ℕ) by decide)
  have hR : |x-r|+(d:ℝ)*q ≤ 33*(d:ℝ)^4*q := by
    linarith [D.coarse hc hcb ha H hx he, mul_le_mul_of_nonneg_right hpow H.nonneg]
  have hr := (expansion hb (hcb.trans hb) H D.pos.le D.lt.le hR).2
  rw [he,D.zero hb,sub_self,zero_sub,abs_neg] at hr
  have hL := D.coeff hc hcb hb
  have hn : derivX d b c r ≠ 0 := by
    intro hz
    rw [hz,abs_zero,mul_zero] at hL
    norm_num at hL
  have hlin : derivX d b c r * (x-r) - derivQ d b c r*q =
      derivX d b c r * (x-r-intercept d b c r*q) := by
    unfold intercept
    field_simp
    ring
  rw [hlin,abs_mul] at hr
  have h₁ := mul_le_mul_of_nonneg_right hL (abs_nonneg (x-r-intercept d b c r*q))
  have h₂ := mul_le_mul_of_nonneg_left hr (by positivity : (0:ℝ) ≤ 2*(d:ℝ)^2)
  linarith

#print axioms line_error
end
end PascalCount
