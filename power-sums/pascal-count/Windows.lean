import Total
import Primes

/-! A finite arithmetic interface to the prime distribution argument.
Neither eligibility nor separation refers to an equality of pair sums. -/
namespace PascalCount
open Nat

def eligible (n j d : ℕ) : Prop :=
  0 < d ∧ d ≤ j ∧ 2*j ≤ n ∧ ∃ b, 0 < b ∧ b < d ∧
    n.choose j < n.choose (j-b) + n.choose (j-1) ∧
    (n-j+d).descFactorial d ≤ j.descFactorial d * n^b

def separated (n j d : ℕ) : Prop :=
  ∃ k P : ℕ, ∃ s : Finset ℕ,
    2*k ≤ d ∧
    ¬ j.descFactorial k ∣ (n-j+d).descFactorial d ∧
    ¬ (n-j+d).descFactorial k ∣ j.descFactorial d ∧
    n^k < P^s.card ∧
    ∀ p ∈ s, p.Prime ∧ P ≤ p ∧ p ∣ j.descFactorial (d/2) ∧
      ¬ p ∣ (n-j+d).descFactorial d

def WindowBound (N D : ℕ) : Prop :=
  ∀ n ≤ N, ∀ j d, D < d → eligible n j d → separated n j d

lemma df_dvd (n : ℕ) {k m : ℕ} (h : k ≤ m) :
    n.descFactorial k ∣ n.descFactorial m := by
  rw [← descFactorial_mul_descFactorial h]
  exact dvd_mul_left _ _

private lemma splitDF {k m : ℕ} (h : k ≤ m) (n : ℕ) :
    n.descFactorial k * (n-k).descFactorial (m-k) = n.descFactorial m := by
  rw [mul_comm,descFactorial_mul_descFactorial h]

private lemma splitY {k m : ℕ} (h : k ≤ m) (x : ℕ) :
    (x+k).descFactorial k * (x+m).descFactorial (m-k) = (x+m).descFactorial m := by
  have he := descFactorial_mul_descFactorial (n:=x+m) (show m-k ≤ m by omega)
  rw [show x+m-(m-k) = x+k by omega, show m-(m-k)=k by omega] at he
  exact he

theorem collision_controls {n j d b c : ℕ} (hc : 0 < c) (hcb : c ≤ b)
    (hb : b < d) (h : Collision d b c (n,j)) :
    (n.choose j < n.choose (j-b) + n.choose (j-1) ∧
      (n-j+d).descFactorial d ≤ j.descFactorial d * n^b) ∧ ¬ separated n j d := by
  have hj : d ≤ j := h.1
  have hn : 2*j ≤ n := h.2.1
  have hin : 0 < n := by omega
  let A := j.descFactorial c
  let B := (j-c).descFactorial (b-c)
  let C := (j-b).descFactorial (d-b)
  let U := (n-j+c).descFactorial c
  let V := (n-j+b).descFactorial (b-c)
  let W := (n-j+d).descFactorial (d-b)
  have hab : A*B = j.descFactorial b := splitDF hcb _
  have huv : U*V = (n-j+b).descFactorial b := splitY hcb _
  have hx : A*B*C = j.descFactorial d := by rw [hab]; exact splitDF hb.le _
  have hy : U*V*W = (n-j+d).descFactorial d := by rw [huv]; exact splitY hb.le _
  have hvw : V*W = (n-j+d).descFactorial (d-c) := by
    have het := splitDF (n:=n-j+d) (show d-b ≤ d-c by omega)
    rw [show n-j+d-(d-b)=n-j+b by omega,show d-c-(d-b)=b-c by omega] at het
    exact (mul_comm V W).trans het
  have hs : U*V*W + A*B*C = A*V*W + A*B*W := by
    rw [hy,hx, mul_assoc A V W,hvw,hab,add_comm,add_comm (A*_)]
    have he := to_equation hb (hcb.trans_lt hb) h
    simp only [point, equation, Int.cast_natCast] at he
    rw [falling_nat hj,falling_nat (show d ≤ n-j+d by omega),
      falling_nat (hb.le.trans hj),falling_nat (show d-b ≤ n-j+d by omega),
      falling_nat (hcb.trans (hb.le.trans hj)),falling_nat (show d-c ≤ n-j+d by omega)] at he
    unfold A W
    exact_mod_cast he
  have hA : A ∣ (n-j+d).descFactorial d := by
    rw [← hy, Nat.dvd_add_iff_left (show A ∣ A*B*C by exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _),hs]
    exact dvd_add (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
      (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
  have hW : W ∣ j.descFactorial d := by
    rw [← hx, Nat.dvd_add_iff_right (show W ∣ U*V*W by exact dvd_mul_left _ _),hs]
    exact dvd_add (dvd_mul_left _ _) (dvd_mul_left _ _)
  constructor
  · constructor
    · have he := h.2.2
      dsimp only at he
      have hl : n.choose (j-c) ≤ n.choose (j-1) := by
        rcases (show j-c ≤ j-1 by omega).eq_or_lt with heq|hlt
        · rw [heq]
        · exact (strict_half n hlt (by omega)).le
      have hp := Nat.choose_pos (show j-d ≤ n by omega)
      omega
    · have hp : 0 < j.descFactorial d :=
        Nat.pos_of_ne_zero (mt descFactorial_eq_zero_iff_lt.mp (not_lt_of_ge hj))
      rw [← hy,huv,mul_comm]
      exact Nat.mul_le_mul (Nat.le_of_dvd hp hW)
        ((descFactorial_le_pow _ _).trans (Nat.pow_le_pow_left (by omega) _))
  · rintro ⟨k,P,s,hk,hk₁,hk₂,hsz,hsieve⟩
    have hkc : c < k := by
      by_contra! hle
      exact hk₁ ((df_dvd j hle).trans hA)
    have hkb : d-b < k := by
      by_contra! hle
      exact hk₂ ((df_dvd (n-j+d) hle).trans hW)
    have hpos : A < U := by
      apply lt_of_le_of_lt (descFactorial_le_pow j c)
      apply lt_of_lt_of_le _ (pow_sub_le_descFactorial (n-j+c) c)
      exact Nat.pow_lt_pow_left (by omega) hc.ne'
    have hp : P^s.card ≤ U-A := by
      apply unmatched hs hpos
      intro p hmem
      obtain ⟨hp,hle,hdiv,hnot⟩ := hsieve p hmem
      rw [hab,hy]
      exact ⟨hp,hle,hdiv.trans (df_dvd j (by omega)),hnot⟩
    have hub : U ≤ n^k := (descFactorial_le_pow _ _).trans
      ((Nat.pow_le_pow_left (by omega : n-j+c ≤ n) _).trans (Nat.pow_le_pow_right hin hkc.le))
    omega

theorem collision_window {n j d b c : ℕ} (hc : 0 < c) (hcb : c ≤ b)
    (hb : b < d) (h : Collision d b c (n,j)) :
    eligible n j d ∧ ¬ separated n j d := by
  obtain ⟨h₁,h₂⟩ := collision_controls hc hcb hb h
  exact ⟨⟨by omega,h.1,h.2.1,b,by omega,hb,h₁⟩,h₂⟩

theorem span_of_windows {N D : ℕ} (hw : WindowBound N D) : SpanBound N D := by
  intro n hn _ d b c j hc hcb hb h
  by_contra! hgt
  obtain ⟨helig,hno⟩ := collision_window hc hcb hb h
  exact hno (hw n hn j d hgt helig)

theorem total_of_windows {N D : ℕ} (hD : 0 < D) (hw : WindowBound N D) :
    3*N.sqrt ≤ (rowsThrough N).card+9 ∧
    (rowsThrough N).card ≤ 3*N.sqrt+2+limit N D :=
  total hD (span_of_windows hw)

#print axioms total_of_windows
end PascalCount
