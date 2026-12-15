import Asymmetric

/-! The complementary region can be counted on diagonals X=Y-u.
Their slope is one, so the leading-coefficient argument in Section does
not apply. Instead evaluate the polynomial at the endpoint X=0. -/
namespace PascalCount
open Finset Polynomial

def distance (p : Hit) : ℕ := height p.1 p.2 - p.2.2

private lemma distance_bounds {p : Hit} {D N : ℕ} (hv : Valid N D p.1 p.2) :
    p.1.1 ≤ distance p ∧ height p.1 p.2 = p.2.2 + distance p ∧
    height p.1 p.2 + p.2.2 = p.2.1 + p.1.1 := by
  have h := hv.2.2.2.2.2.2.1
  unfold distance height
  omega

private lemma falling_zero {k : ℕ} (hk : 0 < k) : falling 0 k = 0 := by
  exact prod_eq_zero (mem_range.mpr hk) (by simp)

lemma diagonal_ne {d b c u : ℕ} (hc : 0 < c) (hcb : c ≤ b) (hb : b < d)
    (hu : d ≤ u) : secant 1 (-(u:ℚ)) d b c ≠ 0 := by
  have hf : falling u d ≠ 0 := by
    rw [falling_nat hu]
    exact_mod_cast (show u.descFactorial d ≠ 0 from
      mt Nat.descFactorial_eq_zero_iff_lt.mp (not_lt_of_ge hu))
  intro he
  have h := congrArg (Polynomial.eval (u:ℚ)) he
  have h₁ : 0 < d := by omega
  have h₂ : 0 < b := by omega
  simp [secant, mixed, along_eval, falling_zero h₁, falling_zero h₂, falling_zero hc] at h
  exact hf h

private lemma one_diagonal {S : Finset Hit} {N D : ℕ}
    (hv : ∀ p ∈ S, Valid N D p.1 p.2) (a : Shape) (u : ℕ) :
    (S.filter (fun p => (p.1,distance p) = (a,u))).card ≤ D := by
  let U := S.filter (fun p => (p.1,distance p) = (a,u))
  change U.card ≤ D
  rcases U.eq_empty_or_nonempty with hempty|⟨p₀,h₀⟩
  · simp [hempty]
  have hu : ∀ p ∈ U, Valid N D a p.2 ∧ a.1 ≤ u ∧
      height a p.2 = p.2.2 + u ∧ height a p.2 + p.2.2 = p.2.1 + a.1 := by
    intro p hp
    obtain ⟨hs,he⟩ := mem_filter.mp hp
    obtain ⟨h₁,h₂⟩ := Prod.mk.inj he
    rw [← h₁,← h₂]
    exact ⟨hv p hs,distance_bounds (hv p hs)⟩
  obtain ⟨⟨hc,hcb,hb,hd,_,_⟩,hh,_⟩ := hu p₀ h₀
  have hn := diagonal_ne hc hcb hb hh
  let P := secant 1 (-(u:ℚ)) a.1 a.2.1 a.2.2
  refine le_trans ?_ (P.roots.toFinset_card_le.trans
    ((card_roots' _).trans ((secant_deg _ _ hb (hcb.trans_lt hb)).trans hd)))
  apply card_le_card_of_injOn (fun p : Hit => (height a p.2 : ℚ))
  · intro p hp
    rw [Multiset.mem_toFinset, mem_roots hn, IsRoot.def]
    obtain ⟨h,_,hx,_⟩ := hu p hp
    have he := to_equation hb (hcb.trans_lt hb) (n := p.2.1) (j := p.2.2) h.2.2.2.2.2
    simp only [point,Int.cast_natCast] at he
    have hi : (height a p.2 : ℚ) + -(u:ℚ) = p.2.2 := by rw [hx]; push_cast; ring
    simp only [secant, mixed, eval_sub, eval_add, eval_mul, along_eval, one_mul, hi,
      add_zero, sub_eq_zero]
    exact he
  · intro p hp q hq he
    have hp₁ := (Prod.mk.inj (mem_filter.mp hp).2).1
    have hq₁ := (Prod.mk.inj (mem_filter.mp hq).2).1
    obtain ⟨_,_,hp₂,hp₃⟩ := hu p hp
    obtain ⟨_,_,hq₂,hq₃⟩ := hu q hq
    have he' : height a p.2 = height a q.2 := Nat.cast_injective he
    exact Prod.ext (hp₁.trans hq₁.symm) (Prod.ext (by omega) (by omega))

theorem count_diagonals {S : Finset Hit} {N D M : ℕ}
    (hv : ∀ p ∈ S, Valid N D p.1 p.2) (hm : ∀ p ∈ S, distance p ≤ M) :
    S.card ≤ (D+1)^3 * (M+1) * D := by
  let r := range (D+1)
  let tags := (r ×ˢ r ×ˢ r) ×ˢ range (M+1)
  have hg : S.toSet.MapsTo (fun p => (p.1,distance p)) tags := by
    intro p hp
    obtain ⟨_,hcb,hb,hd,_⟩ := hv p hp
    have h := hm p hp
    simp only [tags,r,mem_coe,mem_product,mem_range]
    exact ⟨⟨by omega,by omega,by omega⟩,by omega⟩
  rw [card_eq_sum_card_fiberwise hg]
  calc
    _ ≤ ∑ _i ∈ tags, D := sum_le_sum fun i _ => one_diagonal hv i.1 i.2
    _ = _ := by simp only [sum_const, smul_eq_mul, tags, r, card_product, card_range]; ring

#print axioms count_diagonals
end PascalCount
