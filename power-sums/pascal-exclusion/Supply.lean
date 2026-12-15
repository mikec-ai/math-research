import Exclusion

/-! The infinitude argument. The external input is kept as a separate
hypothesis, weaker than Theorem 2 of Baker and Harman (1998). -/
namespace PascalWidth

/-- Apply the published result with a = -s and 27/40 < 0.677. -/
def ShiftSupply (s : ℕ) : Prop :=
  ∀ X : ℕ, ∃ p q : ℕ, X < p ∧ p.Prime ∧ q.Prime ∧ q ∣ p+s ∧ p^27 < q^40

private lemma log_small {n p : ℕ} (hn : 25601 ≤ Nat.log 2 n) (hp : n ≤ 2*p) :
    (216*(Nat.log 2 n+1)^2)^40 ≤ p := by
  let r := (Nat.log 2 n - 1)/40
  have hr : 640 ≤ r := by unfold r; omega
  have hm : Nat.log 2 n+1 ≤ 41*(r+1) := by unfold r; omega
  have hs : 216*41^2 ≤ (r+1)^2 := by
    have := Nat.pow_le_pow_left (show 641 ≤ r+1 by omega) 2
    omega
  have hb : 216*(Nat.log 2 n+1)^2 ≤ 2^r := by
    calc
      _ ≤ 216*(41*(r+1))^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hm _)
      _ = 216*41^2*(r+1)^2 := by ring
      _ ≤ (r+1)^2*(r+1)^2 := Nat.mul_le_mul_right _ hs
      _ = (r+1)^4 := by ring
      _ ≤ _ := PascalCount.log_control _ (by omega)
  have he : n ≠ 0 := by intro h; subst n; simp at hn
  apply Nat.le_of_mul_le_mul_left _ (by decide : 0 < 2)
  calc
    _ ≤ 2*(2^r)^40 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hb _)
    _ = 2^(r*40+1) := by rw [pow_succ 2 (r*40),pow_mul,mul_comm]
    _ ≤ 2^Nat.log 2 n := Nat.pow_le_pow_right (by decide) (by unfold r; omega)
    _ ≤ n := Nat.pow_log_le_self 2 he
    _ ≤ _ := hp

private lemma growth {n p q : ℕ} (hn : 25601 ≤ Nat.log 2 n) (hp : n ≤ 2*p)
    (hpos : 0 < p) (hpow : p^27 < q^40) :
    25*scale n < q^2 ∧ 54*(scale n)^2 < q^3 := by
  let g := Nat.log 2 n + 1
  let K := 216*g^2
  have hh : K^40 ≤ p := log_small hn hp
  have hb : scale n ≤ 2*p*g := Nat.mul_le_mul_right _ hp
  constructor
  · have hl : 25*scale n ≤ K*p := by
      have hg : 50*g ≤ K := by
        have := Nat.le_self_pow (by decide : 2 ≠ 0) g
        unfold K
        omega
      exact (Nat.mul_le_mul_left 25 hb).trans (by
        rw [show 25*(2*p*g) = 50*g*p by ring]; exact Nat.mul_le_mul_right _ hg)
    apply hl.trans_lt
    by_contra! he
    apply (not_le_of_gt (Nat.pow_lt_pow_left hpow (by decide : 2 ≠ 0)))
    calc
      _ = (q^2)^40 := by rw [← pow_mul,← pow_mul]
      _ ≤ (K*p)^40 := Nat.pow_le_pow_left he _
      _ ≤ p*p^40 := by rw [mul_pow]; exact Nat.mul_le_mul_right _ hh
      _ = p^41 := by rw [pow_succ p 40,mul_comm]
      _ ≤ (p^27)^2 := by rw [← pow_mul]; exact Nat.pow_le_pow_right hpos (by decide)
  · have hl : 54*(scale n)^2 ≤ K*p^2 := by
      exact (Nat.mul_le_mul_left 54 (Nat.pow_le_pow_left hb 2)).trans_eq (by unfold K; ring)
    apply hl.trans_lt
    by_contra! he
    apply (not_le_of_gt (Nat.pow_lt_pow_left hpow (by decide : 3 ≠ 0)))
    calc
      _ = (q^3)^40 := by rw [← pow_mul,← pow_mul]
      _ ≤ (K*p^2)^40 := Nat.pow_le_pow_left he _
      _ ≤ p*(p^2)^40 := by rw [mul_pow]; exact Nat.mul_le_mul_right _ hh
      _ = (p^27)^3 := by rw [← pow_mul,← pow_mul,show 27*3=2*40+1 by decide,pow_succ p (2*40),mul_comm]

open PascalCount

theorem unbounded_below (s : ShiftSupply 2) (X : ℕ) :
    ∃ n p q : ℕ, X < n ∧ p.Prime ∧ n=p-2 ∧ q.Prime ∧ q ∣ n+4 ∧
      25*scale n < q^2 ∧ 54*(scale n)^2 < q^3 ∧
      (sumset n).card = (n/2+2).choose 2 := by
  obtain ⟨p,q,hh,hp,hq,hdiv,hpow⟩ := s (X + 2^25601 + 2)
  have hlog : 25601 ≤ Nat.log 2 (p-2) :=
    Nat.le_log_of_pow_le (by decide : 1 < 2) (by omega)
  have hdvd : q ∣ (p-2)+4 := by rw [show p-2+4=p+2 by omega]; exact hdiv
  have hb := growth hlog (by omega) hp.pos hpow
  exact ⟨p-2,p,q,by omega,hp,rfl,hq,hdvd,hb.1,hb.2,below_prime hp rfl hq hdvd (.inr hb)⟩

theorem unbounded_twice (s : ShiftSupply 1) (X : ℕ) :
    ∃ n p q : ℕ, X < n ∧ p.Prime ∧ n=2*p-2 ∧ 65536 ≤ n ∧ q.Prime ∧ q ∣ n+4 ∧
      25*scale n < q^2 ∧ (sumset n).card = (n/2+2).choose 2 := by
  obtain ⟨p,q,hh,hp,hq,hdiv,hpow⟩ := s (X + 2^25601 + 65536)
  have hlog : 25601 ≤ Nat.log 2 (2*p-2) :=
    Nat.le_log_of_pow_le (by decide : 1 < 2) (by omega)
  have hdvd : q ∣ (2*p-2)+4 := by
    rw [show 2*p-2+4=2*(p+1) by omega]
    exact dvd_mul_of_dvd_right hdiv _
  have hb := growth hlog (by omega) hp.pos hpow
  exact ⟨2*p-2,p,q,by omega,hp,rfl,by omega,hq,hdvd,hb.1,
    twice_prime hp rfl (by omega) hq (.inr hdvd) hb.1⟩

#print axioms unbounded_below
#print axioms unbounded_twice
end PascalWidth
