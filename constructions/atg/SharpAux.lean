import Auxiliary

/-! The sharp common output size at modulus two for the two edge pairings
on three letters, tensored with the two identity wires on `R`. -/

namespace PowerSlice
set_option autoImplicit false

/-- Two independent identity wires in leg order a, a', b, b'. -/
def auxIdentity (R : Type) [DecidableEq R] (a b x y : R) : ℚ :=
  if a = b ∧ x = y then 1 else 0

/-- An integral lift of two identity wires on `I`, by independent maps on
the four grouped legs of the three-letter pairing tensor tensored with `S`. -/
def AuxLift {R : Type} [Fintype R] (S : R → R → R → R → ℚ)
    (I : Type) [DecidableEq I] (d : ℕ) : Prop :=
  ∃ (A B C D : Matrix I (Fin 3 × R) ℚ) (U : I → I → I → I → ℤ),
    (∀ a b x y, auxOutput W S A B C D a b x y = (U a b x y : ℚ)) ∧
    (∀ a b x y, (U a b x y : ZMod d) = if a = b ∧ x = y then 1 else 0)

variable {R I : Type} [Fintype R] [DecidableEq I]

/-- The upper bound does not require a particular auxiliary tensor or modulus. -/
theorem auxiliary_upper [Fintype I] {S : R → R → R → R → ℚ} {d : ℕ} (hd : 1 < d)
    (h : AuxLift S I d) : Fintype.card I ≤ 2 * Fintype.card R := by
  obtain ⟨A, B, C, D, U, hU, hu⟩ := h
  by_contra! hsize
  apply auxiliary_of_support W S A B C D 0 _ _ hsize hd U hU hu
  · intro j x y hx hy
    simp [W, Ne.symm hx, Ne.symm hy]
  · omega

private def flip (a : Fin 2) : Fin 2 := Equiv.swap 0 1 a

/-- Keep two letters, complementing the letter on each primed leg. -/
private def cell (a b x y : Fin 2) : ℤ :=
  (if a = x ∧ flip b = flip y then 1 else 0) +
  (if a = flip y ∧ flip b = x then 1 else 0)

private theorem cell_rat : ∀ a b x y : Fin 2,
    W a.castSucc (flip b).castSucc x.castSucc (flip y).castSucc = (cell a b x y : ℚ) := by
  intros
  simp [W, cell]

private theorem cell_mod : ∀ a b x y : Fin 2,
    (cell a b x y : ZMod 2) = if a = b ∧ x = y then 1 else 0 :=
  by decide

variable [DecidableEq R]

/-- One nonzero coefficient in each row. -/
def selectPair (p : I → Fin 3 × R) : Matrix I (Fin 3 × R) ℚ :=
  Matrix.of fun i j => if j = p i then 1 else 0

omit [DecidableEq I] in
private theorem selected (p q : I → Fin 3 × R) (a b x y : I) :
    auxOutput W (auxIdentity R) (selectPair p) (selectPair q) (selectPair p) (selectPair q)
        a b x y =
      W (p a).1 (q b).1 (p x).1 (q y).1 *
        auxIdentity R (p a).2 (q b).2 (p x).2 (q y).2 := by
  simp [auxOutput, Matrix.mul_apply, Matrix.transpose_apply, auxSlice, selectPair,
    ite_mul, mul_ite]

/-- Restrict the output alphabet to any subset of the two selected letters
times the auxiliary alphabet. The auxiliary coordinates remain unchanged. -/
theorem auxiliary_selection (e : I ↪ Fin 2 × R) : AuxLift (auxIdentity R) I 2 := by
  let p : I → Fin 3 × R := fun i => ((e i).1.castSucc, (e i).2)
  let q : I → Fin 3 × R := fun i => ((flip (e i).1).castSucc, (e i).2)
  let U (a b x y : I) := if (e a).2 = (e b).2 ∧ (e x).2 = (e y).2
    then cell (e a).1 (e b).1 (e x).1 (e y).1 else 0
  refine ⟨selectPair p, selectPair q, selectPair p, selectPair q, U, ?_, ?_⟩
  · intro a b x y
    rw [selected]
    simp only [p, q, U, cell_rat, auxIdentity, mul_ite, mul_one, mul_zero,
      Int.cast_ite, Int.cast_zero]
  · intro a b x y
    have eq (i j : I) : i = j ↔ (e i).1 = (e j).1 ∧ (e i).2 = (e j).2 :=
      e.injective.eq_iff.symm.trans Prod.ext_iff
    simp only [U, Int.cast_ite, Int.cast_zero, cell_mod, eq a b, eq x y]
    by_cases h : (e a).2 = (e b).2 <;> by_cases k : (e x).2 = (e y).2 <;> simp [h, k]

/-- Equality is attained on the alphabet `Fin 2 × R`. -/
theorem auxiliary_twice (R : Type) [Fintype R] [DecidableEq R] :
    AuxLift (auxIdentity R) (Fin 2 × R) 2 :=
  auxiliary_selection (Function.Embedding.refl _)

/-- For every finite output alphabet, the common size bound is necessary and
sufficient at modulus two when the auxiliary consists of two identity wires. -/
theorem auxiliary_sharp (R I : Type) [Fintype R] [DecidableEq R] [Fintype I]
    [DecidableEq I] :
    AuxLift (auxIdentity R) I 2 ↔ Fintype.card I ≤ 2 * Fintype.card R := by
  refine ⟨auxiliary_upper (by decide), fun h => ?_⟩
  have hc : Fintype.card I ≤ Fintype.card (Fin 2 × R) := by
    rwa [Fintype.card_prod, Fintype.card_fin]
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le hc
  exact auxiliary_selection e

end PowerSlice

#print axioms PowerSlice.auxiliary_selection
#print axioms PowerSlice.auxiliary_twice
#print axioms PowerSlice.auxiliary_upper
#print axioms PowerSlice.auxiliary_sharp
