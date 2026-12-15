import Parabola

namespace PascalCount
open Finset Polynomial

def curveTag (p : Hit) : Shape × ℤ := (p.1, deviation p.2.2 (height p.1 p.2))

private lemma one_curve {S : Finset Hit} {N D : ℕ}
    (hv : ∀ p ∈ S, Valid N D p.1 p.2)
    (hbal : ∀ p ∈ S, p.1.2.1 + p.1.2.2 = p.1.1 ∧ 3 ≤ p.1.2.1)
    (a : Shape) (u : ℤ) :
    (S.filter (fun p => curveTag p = (a,u))).card ≤ D*2 := by
  let U := S.filter (fun p => curveTag p = (a,u))
  change U.card ≤ _
  rcases U.eq_empty_or_nonempty with he|⟨p₀,h₀⟩
  · simp [he]
  have hu : ∀ p ∈ U, Valid N D a p.2 ∧ p.1 = a ∧
      deviation p.2.2 (height a p.2) = u := by
    intro p hp
    obtain ⟨hs,he⟩ := mem_filter.mp hp
    obtain ⟨h₁,h₂⟩ := Prod.mk.inj he
    rw [← h₁]
    exact ⟨hv p hs,rfl,h₂⟩
  obtain ⟨⟨hc,hcb,hb,hd,_,_⟩,ha,_⟩ := hu p₀ h₀
  obtain ⟨hbc,h₃⟩ := hbal p₀ (mem_filter.mp h₀).1
  rw [ha] at hbc h₃
  let P := Curve.restricted u a.2.1 a.2.2
  have hp : P ≠ 0 := Curve.nonzero h₃ hc u
  have hdeg : P.natDegree ≤ D*2 := by
    refine (Curve.degree_bound _ _ _).trans ?_
    rw [hbc]
    exact Nat.mul_le_mul_right _ hd
  refine le_trans ?_ (P.roots.toFinset_card_le.trans ((card_roots' _).trans hdeg))
  apply card_le_card_of_injOn (fun p : Hit => (height a p.2:ℂ) - p.2.2)
  · intro p h
    rw [Multiset.mem_toFinset, mem_roots hp]
    obtain ⟨hvalid,_,ht⟩ := hu p h
    unfold P
    rw [← ht]
    exact Curve.root_of_hit hbc hc hcb (n := p.2.1) (j := p.2.2) hvalid.2.2.2.2.2
  · intro p h q h' he
    obtain ⟨h₁,hp₁,hp₂⟩ := hu p h
    obtain ⟨h₂,hq₁,hq₂⟩ := hu q h'
    have he' : (height a p.2:ℤ)-p.2.2 = (height a q.2:ℤ)-q.2.2 := by
      apply Int.cast_injective (α := ℂ)
      push_cast
      exact he
    unfold deviation at hp₂ hq₂
    rw [he'] at hp₂
    have hn := h₁.2.2.2.2.2.2.1
    have hn' := h₂.2.2.2.2.2.2.1
    unfold height at hp₂ hq₂ he'
    exact Prod.ext (hp₁.trans hq₁.symm) (Prod.ext (by omega) (by omega))

theorem count_balanced {S : Finset Hit} {N D : ℕ}
    (hv : ∀ p ∈ S, Valid N D p.1 p.2)
    (hbal : ∀ p ∈ S, p.1.2.1 + p.1.2.2 = p.1.1 ∧ 3 ≤ p.1.2.1) :
    S.card ≤ (D+1)^3 * (512*D^8+1) * (D*2) := by
  let r := range (D+1)
  let m : ℤ := 256*(D:ℤ)^8
  let tags := (r ×ˢ r ×ˢ r) ×ˢ Icc (-m) m
  have hg : S.toSet.MapsTo curveTag tags := by
    intro p hp
    obtain ⟨hc,hcb,hb,hd,_,h⟩ := hv p hp
    have he := balanced_bound (hbal p hp).1 hc hcb (n:=p.2.1) (j:=p.2.2) h
    have hw : |deviation p.2.2 (height p.1 p.2)| ≤ m := he.trans
      (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) (by exact_mod_cast hd) 8)
        (by norm_num))
    simp only [tags,r,curveTag,mem_coe,mem_product,mem_range,mem_Icc]
    exact ⟨⟨by omega,by omega,by omega⟩,abs_le.mp hw⟩
  have hcard : (Icc (-m) m).card = 512*D^8+1 := by
    rw [Int.card_Icc]
    have e : m+1- -m = ((512*D^8+1:ℕ):ℤ) := by unfold m; push_cast; ring
    rw [e, Int.toNat_natCast]
  rw [card_eq_sum_card_fiberwise hg]
  calc
    _ ≤ ∑ _i ∈ tags, D*2 := sum_le_sum fun i _ => one_curve hv hbal i.1 i.2
    _ = _ := by simp only [sum_const, smul_eq_mul, tags, r, card_product, card_range,hcard]; ring

#print axioms count_balanced
end PascalCount
