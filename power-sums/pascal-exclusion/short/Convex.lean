import Pascal
import Mathlib.Tactic.Linarith

/-! The inflection cutoff for balanced collisions in Pascal's triangle. -/
namespace PascalShort
open PascalCount Nat

/-- Strictly increasing first differences imply a strict comparison for
every translated pair of intervals of equal positive length. -/
private lemma translate {f : ℕ → ℕ} {j : ℕ}
    (hc : ∀ k : ℕ, k+2 ≤ j → 2*f (k+1) < f k + f (k+2))
    {i a b : ℕ} (ha : 0 < a) (hb : 0 < b) (hj : i+a+b ≤ j) :
    f (i+a)+f (i+b) < f i+f (i+a+b) := by
  have step (k p : ℕ) (hp : 0 < p) (hk : k+p+1 ≤ j) :
      f (k+p)+f (k+1) < f k + f (k+p+1) := by
    induction p, hp using Nat.le_induction with
    | base =>
      have := hc k (by omega)
      change f (k+1) + f (k+1) < f k + f (k+2)
      omega
    | succ l _ ih =>
      have h₁ := ih (by omega)
      have h₂ := hc (k+l) (by omega)
      change f (k+l+1) + f (k+1) < f k + f (k+l+2)
      omega
  induction b, hb using Nat.le_induction with
  | base => exact step i a ha hj
  | succ l _ ih =>
    have h₁ := ih (by omega)
    have h₂ := step (i+l) a ha (by omega)
    rw [show i+l+a=i+a+l by omega] at h₂
    change f (i+a)+f (i+l+1) < f i + f (i+a+l+1)
    omega

/-- Clearing the two consecutive binomial ratios leaves the signed factor
(n − 2k − 2)² − (n+2). -/
private lemma convex {n j : ℕ} (hj : 2*j ≤ n) (ht : n+2 < (n-2*j+2)^2)
    (k : ℕ) (hk : k+2 ≤ j) :
    2*n.choose (k+1) < n.choose k + n.choose (k+2) := by
  let x := n-k-1
  have hx : n-k=x+1 := by unfold x; omega
  have hx' : n-(k+1)=x := by unfold x; omega
  have hsq : n+2 < (n-2*k-2)^2 := ht.trans_le (Nat.pow_le_pow_left (by omega) _)
  have hsq' : (2*(x+1))*(k+2) < (k+1)*(k+2)+(x+1)*x := by
    have he : x = n-2*k-2+(k+1) := by unfold x; omega
    have hn : n = n-2*k-2+2*k+2 := by omega
    rw [he]
    nlinarith only [hsq,hn]
  apply lt_of_mul_lt_mul_right _ (Nat.zero_le ((k+1)*(k+2)))
  have h₁ := choose_succ_right_eq n k
  have h₂ := choose_succ_right_eq n (k+1)
  rw [hx] at h₁
  rw [hx'] at h₂
  calc
    _ = 2*(n.choose (k+1)*(k+1))*(k+2) := by ring
    _ = n.choose k*((2*(x+1))*(k+2)) := by rw [h₁]; ring
    _ < n.choose k*((k+1)*(k+2)+(x+1)*x) :=
      Nat.mul_lt_mul_of_pos_left hsq' (choose_pos (by omega))
    _ = n.choose k*((k+1)*(k+2)) + (n.choose k*(x+1))*x := by ring
    _ = n.choose k*((k+1)*(k+2)) + (n.choose (k+2)*(k+2))*(k+1) := by
      rw [← h₁,h₂]
      ring
    _ = _ := by ring

theorem balanced_inflection {n j d b c : ℕ} (hbc : b+c=d) (hcpos : 0<c) (hcb : c≤b)
    (h : Collision d b c (n,j)) : (n-2*j+2)^2 ≤ n+2 := by
  obtain ⟨hd,hj,he⟩ := h
  dsimp only at hd hj he
  by_contra! hgt
  have hh := translate (convex hj hgt) (i:=j-d) hcpos (hcpos.trans_le hcb) (by omega)
  rw [show j-d+c+b=j by omega,show j-d+c=j-b by omega,show j-d+b=j-c by omega] at hh
  exact (Nat.ne_of_gt hh) he

theorem balanced_central {n j d b c : ℕ} (hbc : b+c=d) (hcpos : 0<c) (hcb : c≤b)
    (h : Collision d b c (n,j)) : (n-2*j)^2 ≤ n+2 :=
  (Nat.pow_le_pow_left (by omega) _).trans (balanced_inflection hbc hcpos hcb h)

#print axioms balanced_inflection
#print axioms balanced_central
end PascalShort
