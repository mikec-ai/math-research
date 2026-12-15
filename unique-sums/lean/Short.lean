import Excess

namespace SidonEnergy
open Finset
variable {B : Finset ℕ} {N : ℕ}

def Near (N x y : ℕ) : Prop := 3*x ≤ 3*y + N ∧ 3*y ≤ 3*x + N

def LocalTest (B : Finset ℕ) (N : ℕ) : Prop :=
  ∀ x ∈ B, ∀ y ∈ B, x ≠ y → Near N x y →
    (Q B ((x : ℤ) - y) : ℤ) ≤ 4 * B.card - 4

private def Isolated (B : Finset ℕ) (N x : ℕ) :=
  ∀ y ∈ B, x ≠ y → ¬ Near N x y

private theorem isolated_of_repeat (h : LocalTest B N) {x a b c : ℕ}
    (hx : x ∈ B) (ha : a ∈ B) (hb : b ∈ B) (hc : c ∈ B)
    (he : x+a = b+c) (hxb : x ≠ b) (hxc : x ≠ c) : Isolated B N x := by
  intro y hy hn hs
  have := local_cancel hb hc hy ha hy hx (by omega) hn (h x hx y hy hn hs)
  omega

private theorem no_three (bound : ∀ u ∈ B, u ≤ N) (size : 4 ≤ B.card)
    {x y z : ℕ} (hx : x ∈ B) (hy : y ∈ B) (hz : z ∈ B)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (ix : Isolated B N x) (iy : Isolated B N y) (iz : Isolated B N z) : False := by
  have small : ({x,y,z} : Finset ℕ).card < B.card := by
    simp [hxy,hxz,hyz]
    omega
  have ex : ∃ w ∈ B, w ∉ ({x,y,z} : Finset ℕ) := by
    by_contra! h
    exact (not_lt_of_ge (card_le_card h)) small
  obtain ⟨w, hw, hw'⟩ := ex
  simp at hw'
  have s₁ := ix y hy hxy
  have s₂ := ix z hz hxz
  have s₃ := iy z hz hyz
  have s₄ := ix w hw (by omega)
  have s₅ := iy w hw (by omega)
  have s₆ := iz w hw (by omega)
  have := bound x hx
  have := bound y hy
  have := bound z hz
  have := bound w hw
  unfold Near at *
  omega

theorem local_sidon (bound : ∀ u ∈ B, u ≤ N) (size : 4 ≤ B.card)
    (h : LocalTest B N) : Sidon B := by
  rintro ⟨a,b⟩ hab ⟨c,d⟩ hcd he
  obtain ⟨ha,hb,hn⟩ := mem_offDiag.mp hab
  obtain ⟨hc,hd,hm⟩ := mem_offDiag.mp hcd
  dsimp only at he hn hm
  simp only [Prod.mk.injEq]
  by_contra bad
  have ia := isolated_of_repeat h ha hd hb hc (by omega) hn (by omega)
  have ib := isolated_of_repeat h hb hc ha hd (by omega) (by omega) (by omega)
  by_cases hac : a = d
  · have ic := isolated_of_repeat h hc hb ha hd (by omega) (by omega) hm
    exact no_three bound size ha hb hc hn (by omega) (by omega) ia ib ic
  · have idd := isolated_of_repeat h hd ha hb hc (by omega) (by omega) (by omega)
    exact no_three bound size ha hb hd hn hac (by omega) ia ib idd

theorem short_match {a b c x y z : ℕ} (hc : c ≤ N) (hz : z ≤ N)
    (hab : a ≤ b) (hbc : b ≤ c) (hxy : x ≤ y) (hyz : y ≤ z)
    (he : a+b+c = x+y+z) : Near N a x ∨ Near N b y ∨ Near N c z := by
  unfold Near
  omega

private theorem hits (h : LocalTest B N) {a b c x y z : ℕ}
    (ha : a ∈ B) (hb : b ∈ B) (hc : c ∈ B)
    (hx : x ∈ B) (hy : y ∈ B) (hz : z ∈ B)
    (he : a+b+c = x+y+z) (hs : Near N a x) : a = x ∨ a = y ∨ a = z := by
  by_cases hn : a = x
  · exact Or.inl hn
  have := local_cancel hy hz hx hb hc ha (by omega) hn (h a ha x hx hn hs)
  omega

theorem short_test_iff (bound : ∀ u ∈ B, u ≤ N) (size : 4 ≤ B.card) :
    LocalTest B N ↔ UniqueTriples B := by
  constructor
  · intro h a b c x y z ha hb hc hx hy hz hab hbc hxy hyz he
    have sid := local_sidon bound size h
    have same : a = x ∨ a = y ∨ a = z ∨ b = x ∨ b = y ∨ b = z ∨
        c = x ∨ c = y ∨ c = z := by
      rcases short_match (bound c hc) (bound z hz) hab hbc hxy hyz he with e|e|e
      · have := hits h ha hb hc hx hy hz he e
        omega
      · have := hits h hb ha hc hy hx hz (by omega) e
        omega
      · have := hits h hc ha hb hz hx hy (by omega) e
        omega
    rcases same with e|e|e|e|e|e|e|e|e
    · have := pair_unique sid hb hc hy hz (by omega)
      omega
    · have := pair_unique sid hb hc hx hz (by omega)
      omega
    · have := pair_unique sid hb hc hx hy (by omega)
      omega
    · have := pair_unique sid ha hc hy hz (by omega)
      omega
    · have := pair_unique sid ha hc hx hz (by omega)
      omega
    · have := pair_unique sid ha hc hx hy (by omega)
      omega
    · have := pair_unique sid ha hb hy hz (by omega)
      omega
    · have := pair_unique sid ha hb hx hz (by omega)
      omega
    · have := pair_unique sid ha hb hx hy (by omega)
      omega
  · intro h x hx y hy hn _
    have ht : (x : ℤ) - y ∈ shifts B := by
      rw [shifts_eq]
      exact mem_image.mpr ⟨(x,y), mem_offDiag.mpr ⟨hx,hy,hn⟩, rfl⟩
    exact ((shift_exact_iff B).mpr ((covers_iff B).mpr h) _ ht).le

end SidonEnergy

#print axioms SidonEnergy.local_sidon
#print axioms SidonEnergy.short_match
#print axioms SidonEnergy.short_test_iff

namespace OMA.R_Erdos241_erdos_241_R3_H4_R1

open Filter Finset SidonEnergy
open scoped Asymptotics

def ShortExcess : Prop :=
  H1 →
  ∃ ε : ℕ → ℝ, ε =o[Filter.atTop] (fun _ ↦ (1 : ℝ)) ∧ (∀ p, 0 ≤ ε p) ∧
    ∀ᶠ p : ℕ in Filter.atTop, p.Prime →
      ∀ B : Finset ℕ, 0 ∈ B → B ⊆ Finset.Icc 0 (p ^ 3) →
        (∃ d ∈ B, p ^ 3 / 24 < d) →
        2 * (∑ x ∈ B, x) ≤ B.card * p ^ 3 →
        (1 + ε p) * (p : ℝ) < (B.card : ℝ) →
        ¬ LocalTest B (p ^ 3)

theorem h2_iff_shortExcess : H2 ↔ ShortExcess := by
  constructor
  · intro h h₁
    obtain ⟨ε, hs, hn, hlarge⟩ := h h₁
    refine ⟨ε, hs, hn, (hlarge.and (eventually_ge_atTop 3)).mono ?_⟩
    rintro p ⟨hp,hp3⟩ hprime B hz hi hw hsum hbig ht
    have hpn : (p : ℝ) < B.card := by
      nlinarith [mul_nonneg (hn p) (Nat.cast_nonneg (α := ℝ) p)]
    have hn' : p < B.card := by exact_mod_cast hpn
    have hu := (short_test_iff (fun u h => (mem_Icc.mp (hi h)).2) (by omega)).mp ht
    have cap := (triple_cap_iff (sidon_of_unique hu)).mpr hu
    exact (not_lt_of_ge (hp hprime B hz hi hw hsum hu cap)) hbig
  · intro h h₁
    obtain ⟨ε, hs, hn, hlarge⟩ := h h₁
    refine ⟨ε, hs, hn, hlarge.mono ?_⟩
    intro p hp hprime B hz hi hw hsum hu _
    apply le_of_not_gt
    intro hbig
    apply hp hprime B hz hi hw hsum hbig
    intro x hx y hy hn' _
    have ht : (x : ℤ) - y ∈ shifts B := by
      rw [shifts_eq]
      exact mem_image.mpr ⟨(x,y), mem_offDiag.mpr ⟨hx,hy,hn'⟩, rfl⟩
    exact ((shift_exact_iff B).mpr ((covers_iff B).mpr hu) _ ht).le

#print axioms h2_iff_shortExcess

end OMA.R_Erdos241_erdos_241_R3_H4_R1
