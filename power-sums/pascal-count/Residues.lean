import Magnitudes

/-! Reduction to prime counts in one family of rectangles. -/
namespace PascalCount
open Nat

def primeHit (Z t d ℓ p : ℕ) : Prop :=
  p.Prime ∧ 10*d ≤ p ∧ p ≤ 2000*d ∧ Z%p < ℓ ∧ 2*(t%p) ≤ p

/-- A distributional assertion about primes alone. The window has width ℓ.
The factor log₂(d)+1 is used only at integer arguments. -/
def PrimeRectangles : Prop :=
  ∀ w : ℕ, 0 < w → ∃ C L d₀ : ℕ, 0 < L ∧
    ∀ Z t d ℓ : ℕ, d₀ ≤ d → C*(t+d) ≤ Z → Z ≤ d^w →
    d ≤ ℓ*(Nat.log 2 d+1)^2 → ℓ ≤ d →
    ∃ s : Finset ℕ, ℓ ≤ L*(Nat.log 2 d+1)*s.card ∧ ∀ p ∈ s, primeHit Z t d ℓ p

private lemma in_block {p Z h : ℕ} (hp : p.Prime) :
    p ∣ Z.descFactorial h ↔ ∃ i < h, p ∣ Z-i := by
  induction h with
  | zero => simp [hp.not_dvd_one]
  | succ h ih =>
    rw [descFactorial_succ,hp.dvd_mul,ih]
    constructor
    · rintro (hh|⟨i,hi,hd⟩)
      · exact ⟨h,by omega,hh⟩
      · exact ⟨i,by omega,hd⟩
    · rintro ⟨i,hi,hd⟩
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with he|he
      · exact Or.inl (he ▸ hd)
      · exact Or.inr ⟨i,he,hd⟩

private lemma divides {Z t d ℓ p : ℕ} (h : primeHit Z t d ℓ p) :
    p ∣ Z.descFactorial ℓ := (in_block h.1).mpr ⟨Z%p,h.2.2.2.1,Nat.dvd_sub_mod _⟩

private lemma disjoint {j t d p : ℕ} (hj : d ≤ j) (hp : p.Prime) (hd : 10*d ≤ p)
    (ht : 2*(t%p) ≤ p) (hx : p ∣ j.descFactorial d) (hy : p ∣ (j+t+d).descFactorial d) :
    False := by
  obtain ⟨i,hi,hxi⟩ := (in_block hp).mp hx
  obtain ⟨r,hr,hyr⟩ := (in_block hp).mp hy
  have h := Nat.dvd_sub hyr hxi
  rw [show j+t+d-r-(j-i) = t+(d+i-r) by omega,Nat.dvd_iff_mod_eq_zero,Nat.add_mod,
    Nat.mod_eq_of_lt (show d+i-r < p by omega),
    Nat.mod_eq_of_lt (show t%p+(d+i-r)<p by omega)] at h
  omega

private lemma lengths {d L w g : ℕ} (hd : g^2 ≤ d) (hg : 4 ≤ g) (hw : 6*L*w < g) :
    ∃ k, 0 < k ∧ 2*k ≤ d ∧ d ≤ k*g^2 ∧ d ≤ d/2*g^2 ∧ L*g*(w*k) < d/2 := by
  let k := d/g^2+1
  have hk : 0 < k := Nat.succ_pos _
  have h₁ : d ≤ k*g^2 := by unfold k; exact (Nat.lt_mul_div_succ d (by positivity)).le.trans_eq (mul_comm _ _)
  have h₂ : k*g^2 ≤ 2*d := by
    unfold k
    rw [add_mul,one_mul]
    have := Nat.div_mul_le_self d (g^2)
    omega
  have hg' : 16 ≤ g^2 := Nat.pow_le_pow_left hg 2
  have := Nat.mul_le_mul_left k hg'
  have hk' : k ≤ d/2 := by omega
  refine ⟨k,hk,by omega,h₁,h₁.trans (Nat.mul_le_mul_right _ hk'),?_⟩
  have hh : 6*(L*g*(w*k)) < k*g^2 := by
    rw [show 6*(L*g*(w*k)) = k*g*(6*L*w) by ring,show k*g^2=k*g*g by ring]
    exact Nat.mul_lt_mul_of_pos_left hw (by positivity)
  omega

theorem prime_windows (h : PrimeRectangles) : PrimeWindows := by
  intro w hw
  obtain ⟨C,L,d₀,hL,hs⟩ := h w hw
  obtain ⟨d₁,hc⟩ := polynomial_centers C w hw
  let m := max 32 (6*L*w)
  refine ⟨max (max d₀ d₁) (2^m),?_⟩
  intro n j d hd hn he
  have hd₀ : d₀ ≤ d := (le_max_left _ _).trans ((le_max_left _ _).trans hd)
  have hd₁ : d₁ ≤ d := (le_max_right _ _).trans ((le_max_left _ _).trans hd)
  have hlog : m ≤ Nat.log 2 d := Nat.le_log_of_pow_le (by decide : 1 < 2) ((le_max_right _ _).trans hd)
  have hi : 32 ≤ Nat.log 2 d := (le_max_left _ _).trans hlog
  have hg : (Nat.log 2 d+1)^2 ≤ d :=
    (Nat.pow_le_pow_right (Nat.succ_pos _) (by decide : 2 ≤ 4)).trans
      ((log_control _ hi).trans (Nat.pow_log_le_self 2 he.1.ne'))
  obtain ⟨k,hk,hkd,hkg,hhg,hbig⟩ := lengths hg (by omega)
    (show 6*L*w < Nat.log 2 d+1 from Nat.lt_succ_of_le ((le_max_right _ _).trans hlog))
  let t := n-2*j
  have hj := he.2.1
  have hj' := he.2.2.1
  have hcenter : C*(t+d) ≤ j := hc n j d hd₁ hn he
  have hy : n-j+d = j+t+d := by unfold t; omega
  have hit {Z : ℕ} (h₁ : j ≤ Z) (h₂ : Z ≤ n) :
      ∃ p, primeHit Z t d k p := by
    obtain ⟨s,hcard,hall⟩ := hs Z t d k hd₀ (hcenter.trans h₁) (h₂.trans hn) hkg (by omega)
    have hp : s.Nonempty := Finset.card_pos.mp (by
      by_contra! heq
      rw [show s.card = 0 by omega,mul_zero] at hcard
      omega)
    obtain ⟨p,hp⟩ := hp
    exact ⟨p,hall p hp⟩
  obtain ⟨px,hx⟩ := hit (le_refl j) (by omega)
  obtain ⟨py,hy'⟩ := hit (show j ≤ j+t+d by omega) (by omega)
  obtain ⟨s,hsize,hall⟩ := hs j t d (d/2) hd₀ hcenter (by omega) hhg (by omega)
  have hcard : w*k < s.card := by
    by_contra! hle
    have := Nat.mul_le_mul_left (L*(Nat.log 2 d+1)) hle
    omega
  refine ⟨k,d,s,hkd,?_,?_,?_,?_⟩
  · intro hdiv
    rw [hy] at hdiv
    exact disjoint hj hx.1 hx.2.1 hx.2.2.2.2
      ((divides hx).trans (df_dvd j (by omega))) ((divides hx).trans hdiv)
  · rw [hy]
    intro hdiv
    exact disjoint hj hy'.1 hy'.2.1 hy'.2.2.2.2
      ((divides hy').trans hdiv) ((divides hy').trans (df_dvd _ (by omega)))
  · apply (Nat.pow_le_pow_left hn k).trans_lt
    rw [← pow_mul]
    exact Nat.pow_lt_pow_right (by omega) hcard
  · intro p hp
    have he' := hall p hp
    have hpd := he'.2.1
    refine ⟨he'.1,by omega,divides he',?_⟩
    rw [hy]
    exact disjoint hj he'.1 hpd he'.2.2.2.2 ((divides he').trans (df_dvd _ (by omega)))

theorem error_of_rectangles (h : PrimeRectangles) (k : ℕ) (hk : 0 < k) :
    ∃ N₀ : ℕ, ∀ N ≥ N₀, ((↑(rowsThrough N).card - ↑(3*N.sqrt) : ℤ).natAbs)^k ≤ N :=
  sparse_error (prime_windows h) k hk

#print axioms error_of_rectangles
end PascalCount
