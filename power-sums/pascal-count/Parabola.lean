import Nonzero
import Balanced

/-! Restrict the collision equation to one integer deviation. -/
namespace PascalCount.Curve
open Finset Polynomial
noncomputable section

def left (u : ℤ) : ℂ[X] := C (1/2) * (X^2-X-C (u:ℂ))
def right (u : ℤ) : ℂ[X] := left u + X
def down (p : ℂ[X]) (h : ℕ) : ℂ[X] := ∏ i ∈ range h, (p-C (i:ℂ))

def restricted (u : ℤ) (b c : ℕ) : ℂ[X] :=
  down (left u) (b+c) + down (right u) (b+c) -
    (down (left u) b * down (right u) c + down (left u) c * down (right u) b)

lemma eval_down (p : ℂ[X]) (h : ℕ) (z : ℂ) :
    (down p h).eval z = ff (p.eval z) h := by simp [down,ff,eval_prod]

lemma restricted_iff (b c : ℕ) {u : ℤ} {x z : ℂ} (h : z^2-z = (u:ℂ)+2*x) :
    (restricted u b c).eval z = 0 ↔ equality b c x (x+z) := by
  have hl : (left u).eval z = x := by
    simp only [left,eval_mul,eval_C,eval_sub,eval_pow,eval_X]
    linear_combination h/2
  have hr : (right u).eval z = x+z := by simp [right,hl]
  simp only [restricted,eval_sub,eval_add,eval_mul,eval_down,hl,hr,sub_eq_zero,equality]

lemma nonzero {b c : ℕ} (hb : 3 ≤ b) (hc : 0 < c) (u : ℤ) :
    restricted u b c ≠ 0 := by
  intro he
  apply obstruction hb hc u
  exact fun x z h => (restricted_iff b c h).mp (by simp [he])

lemma down_deg {p : ℂ[X]} (hp : p.natDegree ≤ 2) (k : ℕ) :
    (down p k).natDegree ≤ k*2 := by
  refine (natDegree_prod_le _ _).trans ?_
  have h (i : ℕ) : (p - C (i:ℂ)).natDegree ≤ 2 :=
    (natDegree_sub_le _ _).trans (max_le hp (by simp))
  simpa using sum_le_sum (s := range k) (fun i _ => h i)

lemma degree_bound (u : ℤ) (b c : ℕ) :
    (restricted u b c).natDegree ≤ (b+c)*2 := by
  have hl : (left u).natDegree ≤ 2 := by
    apply (natDegree_C_mul_le _ _).trans
    exact (natDegree_sub_le _ _).trans (max_le
      ((natDegree_sub_le _ _).trans (by simp)) (by simp))
  have hr : (right u).natDegree ≤ 2 := (natDegree_add_le _ _).trans (max_le hl (by simp))
  have hm (i j : ℕ) :
      (down (left u) i * down (right u) j).natDegree ≤ (i+j)*2 := by
    rw [add_mul]
    exact natDegree_mul_le_of_le (down_deg hl i) (down_deg hr j)
  refine (natDegree_sub_le _ _).trans (max_le
    ((natDegree_add_le _ _).trans (max_le (down_deg hl _) (down_deg hr _)))
    ((natDegree_add_le _ _).trans (max_le (hm b c) ?_)))
  simpa [add_comm c b] using hm c b

private lemma cast_falling (m k : ℕ) :
    ((falling m k : ℚ):ℂ) = ff m k := by
  simp only [falling,ff,Rat.cast_prod,Rat.cast_sub,Rat.cast_natCast]

theorem root_of_hit {n j d b c : ℕ} (hbc : b+c=d)
    (hc : 0 < c) (hcb : c ≤ b) (h : Collision d b c (n,j)) :
    let y := n-j+d
    (restricted (deviation j y) b c).IsRoot ((y:ℂ)-j) := by
  let y := n-j+d
  have he := to_equation (show b < d by omega) (show c < d by omega) h
  simp only [equation, point, Int.cast_natCast] at he
  have he' := congrArg (fun v : ℚ => (v:ℂ)) he
  dsimp only at he'
  rw [show d-b=c by omega,show d-c=b by omega] at he'
  simp only [Rat.cast_add,Rat.cast_mul,cast_falling] at he'
  have hh : ((y:ℂ)-j)^2-((y:ℂ)-j) = ((deviation j y:ℤ):ℂ)+2*j := by
    unfold deviation
    push_cast
    ring
  apply (restricted_iff b c hh).mpr
  rw [show (j:ℂ)+(y-j)=y by ring,equality,hbc]
  exact he'

#print axioms nonzero
#print axioms root_of_hit
end
end PascalCount.Curve
