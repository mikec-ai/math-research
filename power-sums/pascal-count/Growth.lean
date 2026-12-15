import Windows

/-! The qualitative error estimate needs only prime separation in polynomial ranges. -/
namespace PascalCount

def PrimeWindows : Prop :=
  ∀ w : ℕ, 0 < w → ∃ d₀ : ℕ, ∀ n j d : ℕ, d₀ ≤ d → n ≤ d^w →
    eligible n j d → separated n j d

private lemma budget {N D : ℕ} (hD : 1000000 ≤ D) (hl : Nat.log 2 N ≤ D^2) :
    limit N D + 9 ≤ D^19 := by
  have hd : 0 < D := by omega
  have one (i : ℕ) : 1 ≤ D^i := Nat.one_le_pow i D hd
  have h₁ : (D+1)^3 ≤ 8*D^3 := by
    calc
      _ ≤ (2*D)^3 := Nat.pow_le_pow_left (by omega) _
      _ = _ := by ring
  have h₂ : 40000*D^14+1 ≤ 40001*D^14 := by have := one 14; omega
  have h₃ : Nat.log 2 N + 1 ≤ 2*D^2 := by have := one 2; omega
  have h₄ : 512*D^8+1 ≤ 513*D^8 := by have := one 8; omega
  calc
    _ ≤ 8*D^3 * (40001*D^14*D + 2*D^2*(40001*D^13)) +
        8*D^3 * (513*D^8) * (D*2) + 9 :=
      Nat.add_le_add_right (Nat.add_le_add (Nat.mul_le_mul h₁
        (Nat.add_le_add (Nat.mul_le_mul_right _ h₂) (Nat.mul_le_mul_right _ h₃)))
        (Nat.mul_le_mul_right _ (Nat.mul_le_mul h₁ h₄))) _
    _ = 960024*D^18 + 8208*D^12 + 9 := by ring
    _ ≤ 1000000*D^18 := by
      have := Nat.pow_le_pow_right hd (show 12 ≤ 18 by decide)
      have := one 18
      omega
    _ ≤ D*D^18 := Nat.mul_le_mul_right _ hD
    _ = _ := by ring

private lemma threshold {N M w : ℕ} (hw : 0 < w) (hwm : w ≤ M)
    (hN : M^w ≤ N) :
    ∃ D, M ≤ D ∧ D^w ≤ N ∧ N < (D+1)^w ∧ Nat.log 2 N ≤ D^2 := by
  have hx : ∃ i : ℕ, N < (i+1)^w := ⟨N,Nat.le_self_pow hw.ne' (N+1)⟩
  let D := Nat.find hx
  have hu : N < (D+1)^w := Nat.find_spec hx
  have hmd : M ≤ D := by
    by_contra! hd
    exact not_le_of_gt hu ((Nat.pow_le_pow_left hd w).trans hN)
  have hd : 0 < D := by omega
  have hlow : D^w ≤ N := by
    have hh : ¬ N < (D-1+1)^w := Nat.find_min hx (m := D-1) (by change D-1 < D; omega)
    rw [Nat.sub_add_cancel hd] at hh
    exact le_of_not_gt hh
  refine ⟨D,hmd,hlow,hu,?_⟩
  have hp : N < 2^(D*w) := by
    rw [pow_mul]
    exact hu.trans_le (Nat.pow_le_pow_left Nat.lt_two_pow_self w)
  have hn := (Nat.le_self_pow hw.ne' M).trans hN
  rw [sq]
  exact (Nat.log_lt_of_lt_pow (by omega) hp).le.trans (Nat.mul_le_mul_left D (hwm.trans hmd))

theorem eventual_span (hp : PrimeWindows) (k : ℕ) (hk : 0 < k) :
    ∃ N₀ : ℕ, ∀ N ≥ N₀, ∃ D, 0 < D ∧ SpanBound N D ∧ (limit N D+9)^k ≤ N := by
  let w := 19*k
  have hw : 0 < w := Nat.mul_pos (by decide) hk
  obtain ⟨d₀,h⟩ := hp w hw
  let M := max 1000000 (max w d₀)
  have hm : 1000000 ≤ M := le_max_left _ _
  have hm' : max w d₀ ≤ M := le_max_right _ _
  refine ⟨M^w,fun N hN => ?_⟩
  obtain ⟨D,hmd,hl,hu,hd⟩ := threshold hw ((le_max_left _ _).trans hm') hN
  have hd' : 1000000 ≤ D := hm.trans hmd
  have hwnd : WindowBound N D := by
    intro n hn j d hgt he
    apply h n j d (by omega) _ he
    exact hn.trans (hu.le.trans (Nat.pow_le_pow_left hgt w))
  refine ⟨D,by omega,span_of_windows hwnd,?_⟩
  change D^(19*k) ≤ N at hl
  rw [pow_mul] at hl
  exact (Nat.pow_le_pow_left (budget hd' hd) k).trans hl

/-- For each positive integer k the absolute error raised to k is eventually
at most N. The remaining hypothesis contains no additive collision predicate. -/
theorem sparse_error (hp : PrimeWindows) (k : ℕ) (hk : 0 < k) :
    ∃ N₀ : ℕ, ∀ N ≥ N₀, ((↑(rowsThrough N).card - ↑(3*N.sqrt) : ℤ).natAbs)^k ≤ N := by
  obtain ⟨N₀,h⟩ := eventual_span hp k hk
  refine ⟨N₀,fun N hN => ?_⟩
  obtain ⟨D,hd,hspan,hlim⟩ := h N hN
  obtain ⟨lo,hi⟩ := total hd hspan
  exact (Nat.pow_le_pow_left (by omega) k).trans hlim

#print axioms sparse_error
end PascalCount
