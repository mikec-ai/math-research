import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Linarith

/-! The finite covering certificate and strict cost comparison. A three-bit
word is its subset mask. Tensor monotonicity is used separately in SQUARE.md. -/
namespace Seven
open Real
set_option autoImplicit false

def block (x y a b c d : Fin 8) : ℕ :=
  if (x = a ∨ x = b) ∧ (y = c ∨ y = d) then 1 else 0

def forward (x y : Fin 8) : ℕ :=
  block x y 1 3 0 4 + block x y 2 6 0 1 + block x y 4 5 0 2

def count (x y : Fin 8) : ℕ :=
  forward x y + forward y x + block x y 0 7 0 7

set_option maxRecDepth 8000 in
set_option maxHeartbeats 1000000 in
/-- Multiplicity one on the disjointness matrix plus one extraneous corner. -/
theorem certificate : ∀ x y : Fin 8, count x y =
    if x.val &&& y.val = 0 ∨ (x = 7 ∧ y = 7) then 1 else 0 := by
  decide

/-- Strictness in nats, before division by the three copies. -/
theorem strict_cost : 2 * √2 * log 7 + 4 * log 2 < 3 * (4 * log 2) := by
  have h : (7:ℝ)^16 < 2^45 := by norm_num
  have l := log_lt_log (by norm_num) h
  rw [log_pow, log_pow] at l
  norm_num at l
  have hl : log 2 > 0 := log_pos (by norm_num)
  have hr : 0 < √2 := sqrt_pos.mpr (by norm_num)
  have hs : 45 * √2 < 64 := by nlinarith [sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  nlinarith [mul_lt_mul_of_pos_left l hr, mul_lt_mul_of_pos_right hs hl]

#print axioms certificate
#print axioms strict_cost
end Seven
