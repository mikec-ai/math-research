import Pascal
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination

/-! An exact congruence for collisions in rows n with p ∣ n+2. -/
namespace PascalShort

/-- A binomial coefficient is a signed linear residue if n ≡ −2 and j < p. -/
theorem row_residue_of_dvd {p n j : ℕ} (hp : p.Prime) (hn : p ∣ n+2) (hj : j < p)
    (hj' : j ≤ n) :
    ((n.choose j : ℕ) : ZMod p) = (-1)^j * ((j : ZMod p)+1) := by
  have hn' : (n : ZMod p) = -2 := by
    have he := (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).mpr hn
    push_cast at he
    exact eq_neg_of_add_eq_zero_left he
  induction j with
  | zero => simp
  | succ i ih =>
    have hunit : IsUnit ((i.succ : ℕ) : ZMod p) :=
      (ZMod.isUnit_iff_coprime _ _).mpr
        (hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt (by omega) hj)).symm
    apply hunit.mul_right_cancel
    have he := congrArg (fun m : ℕ => (m : ZMod p)) (Nat.choose_succ_right_eq n i)
    dsimp only at he
    rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_sub (by omega : i ≤ n),hn',
      ih (by omega) (by omega)] at he
    rw [he,pow_succ,Nat.cast_succ]
    ring

private lemma two_dvd {p : ℕ} (hp : p.Prime) : p ∣ 2*p-2+2 := by
  rw [Nat.sub_add_cancel (by have := hp.two_le; omega)]
  exact dvd_mul_left _ _

/-- Includes j = p − 1 where the residue vanishes. -/
theorem row_residue {p j : ℕ} (hp : p.Prime) (hj : j < p) :
    (((2*p-2).choose j : ℕ) : ZMod p) = (-1)^j * ((j : ZMod p)+1) :=
  row_residue_of_dvd hp (two_dvd hp) hj (by have := hp.two_le; omega)

private lemma signed_term {p n j : ℕ} (hp : p.Prime) (hn : p ∣ n+2)
    (hj : j < p) (hj' : j ≤ n) {a : ℕ} (ha : a ≤ j) :
    (-1:ZMod p)^j * ((n.choose (j-a) : ℕ) : ZMod p) =
      (-1)^a * ((j:ZMod p) + 1 - a) := by
  rw [row_residue_of_dvd hp hn (by omega) (by omega),← mul_assoc,← pow_add,Nat.cast_sub ha,
    show j+(j-a)=a+(j-a)*2 by omega, pow_add, mul_comm (j-a), pow_mul,
    show (-1:ZMod p)^2 = 1 by ring, one_pow]
  ring

/-- Subtracting signed offsets in a collision gives an integer multiple of p. -/
theorem signed_residue_of_dvd {p n d b c j : ℕ} (hp : p.Prime) (hn : p ∣ n+2)
    (hlt : j < p) (_hc : 0 < c) (hcb : c ≤ b)
    (hb : b < d) (h : PascalCount.Collision d b c (n,j)) :
    (p : ℤ) ∣ ((1 + (-1:ℤ)^d - (-1:ℤ)^b - (-1:ℤ)^c) * ((j:ℤ)+1) -
      ((d:ℤ)*(-1:ℤ)^d - (b:ℤ)*(-1:ℤ)^b - (c:ℤ)*(-1:ℤ)^c)) := by
  obtain ⟨hd,hj,he⟩ := h
  dsimp only at hd hj he
  have hle : j ≤ n := by omega
  have h₀ := signed_term hp hn hlt hle (Nat.zero_le j)
  simp only [Nat.sub_zero, pow_zero, Nat.cast_zero, sub_zero, one_mul] at h₀
  have hs := congrArg (fun m : ℕ => (-1:ZMod p)^j * m) he
  simp only [Nat.cast_add,mul_add] at hs
  rw [signed_term hp hn hlt hle hd,h₀,signed_term hp hn hlt hle (hb.le.trans hd),
    signed_term hp hn hlt hle (hcb.trans (hb.le.trans hd))] at hs
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
  push_cast
  linear_combination hs

theorem signed_residue {p d b c j : ℕ} (hp : p.Prime) (hc : 0 < c) (hcb : c ≤ b)
    (hb : b < d) (h : PascalCount.Collision d b c (2*p-2,j)) :
    (p : ℤ) ∣ ((1 + (-1:ℤ)^d - (-1:ℤ)^b - (-1:ℤ)^c) * ((j:ℤ)+1) -
      ((d:ℤ)*(-1:ℤ)^d - (b:ℤ)*(-1:ℤ)^b - (c:ℤ)*(-1:ℤ)^c)) :=
  signed_residue_of_dvd hp (two_dvd hp)
    (by have h' : 2*j ≤ 2*p-2 := h.2.1; have := hp.two_le; omega) hc hcb hb h

theorem signed_residue_one {p d b c j : ℕ} (hp : p.Prime) (hc : 0 < c) (hcb : c ≤ b)
    (hb : b < d) (h : PascalCount.Collision d b c (p-2,j)) :
    (p : ℤ) ∣ ((1 + (-1:ℤ)^d - (-1:ℤ)^b - (-1:ℤ)^c) * ((j:ℤ)+1) -
      ((d:ℤ)*(-1:ℤ)^d - (b:ℤ)*(-1:ℤ)^b - (c:ℤ)*(-1:ℤ)^c)) := by
  have h' : 2*j ≤ p-2 := h.2.1
  have := hp.two_le
  exact signed_residue_of_dvd hp (by rw [Nat.sub_add_cancel hp.two_le])
    (by omega) hc hcb hb h

#print axioms row_residue
#print axioms signed_residue
#print axioms signed_residue_one
end PascalShort
