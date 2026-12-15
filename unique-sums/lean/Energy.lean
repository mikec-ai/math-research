import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith

/-!
Ordered triple energy and the set of nonzero differences in Erdős 241.
All differences and signed excesses are in ℤ. Entries of B may repeat
within any ordered tuple.
-/

namespace SidonEnergy

open Finset

variable {B : Finset ℕ}

/-- The Sidon condition in terms of uniquely represented nonzero differences. -/
def Sidon (B : Finset ℕ) : Prop :=
  Set.InjOn (fun p : ℕ × ℕ => (p.1 : ℤ) - p.2) ↑B.offDiag

/-- The nonzero shifts from the difference set of this particular B. -/
def shifts (B : Finset ℕ) : Finset ℤ :=
  ((B.image Nat.cast ×ˢ B.image Nat.cast).image (fun p : ℤ × ℤ => p.1 - p.2)).erase 0

def rows (B : Finset ℕ) (t : ℤ) : Finset (ℕ × ℕ × ℕ × ℕ) :=
  (B ×ˢ B ×ˢ B ×ˢ B).filter
    (fun q => (q.1 : ℤ) + q.2.1 - q.2.2.1 - q.2.2.2 = t)

def Q (B : Finset ℕ) (t : ℤ) : ℕ := (rows B t).card

def total (p : ℕ × ℕ × ℕ) := p.1 + p.2.1 + p.2.2

def sums (B : Finset ℕ) : Finset ℕ := (B ×ˢ B ×ˢ B).image total

def T (B : Finset ℕ) (s : ℕ) : ℕ :=
  ((B ×ˢ B ×ˢ B).filter (fun p => total p = s)).card

theorem shifts_eq (B : Finset ℕ) :
    shifts B = B.offDiag.image (fun p => (p.1 : ℤ) - p.2) := by
  ext t
  simp only [shifts, mem_erase, mem_image, Prod.exists, mem_product, mem_offDiag]
  constructor
  · rintro ⟨ht, a, b, ⟨⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩⟩, he⟩
    exact ⟨x, y, ⟨hx, hy, by omega⟩, he⟩
  · rintro ⟨a, b, ⟨ha, hb, hn⟩, he⟩
    exact ⟨by omega, a, b, ⟨⟨a, ha, rfl⟩, ⟨b, hb, rfl⟩⟩, he⟩

/-- Counting a fiber once for each member squares its cardinality. -/
private theorem square_sum {α : Type*} (A : Finset α) (f : α → ℕ) :
    (∑ s ∈ A.image f, ((A.filter fun x => f x = s).card) ^ 2) =
      ((A ×ˢ A).filter (fun p => f p.2 = f p.1)).card := by
  have h := sum_fiberwise_of_maps_to' (s := A) (t := A.image f)
    (fun _ hx => mem_image_of_mem f hx) (fun s => (A.filter fun x => f x = s).card)
  simp only [sum_const, nsmul_eq_mul, Nat.cast_id, ← sq] at h
  rw [h, card_filter, sum_product]
  exact sum_congr rfl (fun a _ => card_filter (fun x => f x = f a) A)

/-- Group equal sums by the two distinguished entries. -/
theorem count_six (B : Finset ℕ) :
    (∑ p ∈ B ×ˢ B, Q B ((p.1 : ℤ) - p.2)) = ∑ s ∈ sums B, T B s ^ 2 := by
  unfold sums T
  rw [square_sum]
  let U := B ×ˢ B ×ˢ B ×ˢ B
  let F (p : ℕ × ℕ) (q : ℕ × ℕ × ℕ × ℕ) :=
    (q.1 : ℤ) + q.2.1 - q.2.2.1 - q.2.2.2 = (p.1 : ℤ) - p.2
  have left : (∑ p ∈ B ×ˢ B, Q B ((p.1 : ℤ) - p.2)) =
      (((B ×ˢ B) ×ˢ U).filter (fun z => F z.1 z.2)).card := by
    rw [card_filter, sum_product (B ×ˢ B) U]
    exact sum_congr rfl (fun p _ => card_filter (F p) U)
  rw [left]
  refine card_bij'
    (fun ⟨⟨x,y⟩,a,b,c,d⟩ _ => ((c,d,x),(a,b,y)))
    (fun ⟨⟨c,d,x⟩,a,b,y⟩ _ => ((x,y),(a,b,c,d))) ?_ ?_ ?_ ?_
  · rintro ⟨⟨x,y⟩,a,b,c,d⟩ h
    apply mem_filter.mpr
    replace h := mem_filter.mp h
    simp only [U, F, total, mem_product] at h ⊢
    obtain ⟨⟨⟨hx, hy⟩, ha, hb, hc, hd⟩, he⟩ := h
    exact ⟨⟨⟨hc, hd, hx⟩, ha, hb, hy⟩, by omega⟩
  · rintro ⟨⟨c,d,x⟩,a,b,y⟩ h
    apply mem_filter.mpr
    replace h := mem_filter.mp h
    simp only [U, F, total, mem_product] at h ⊢
    obtain ⟨⟨⟨hc, hd, hx⟩, ha, hb, hy⟩, he⟩ := h
    exact ⟨⟨⟨hx, hy⟩, ha, hb, hc, hd⟩, by omega⟩
  · intros; rfl
  · intros; rfl

/-- Split by diagonal and off-diagonal distinguished pairs. -/
theorem difference_energy (h : Sidon B) :
    (∑ t ∈ shifts B, Q B t) + B.card * Q B 0 = ∑ s ∈ sums B, T B s ^ 2 := by
  rw [← count_six, ← diag_union_offDiag, sum_union (disjoint_diag_offDiag B), shifts_eq,
    sum_image (fun _ hp _ hq he => h hp hq he), add_comm]
  congr 1
  rw [← diag_card B]
  symm
  apply sum_const_nat
  intro p hp
  rw [(mem_diag.mp hp).2, sub_self]

/-- Unique off-diagonal differences recover the unordered pair, including doubles. -/
theorem pair_unique (h : Sidon B) {a b c d : ℕ}
    (ha : a ∈ B) (hb : b ∈ B) (hc : c ∈ B) (hd : d ∈ B)
    (he : a + b = c + d) : (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  by_cases hac : a = c
  · exact Or.inl ⟨hac, by omega⟩
  have hij : (a,c) = (d,b) := h (mem_offDiag.mpr ⟨ha, hc, hac⟩)
    (mem_offDiag.mpr ⟨hd, hb, by omega⟩) (by dsimp; omega)
  exact Or.inr ⟨congrArg Prod.fst hij, (congrArg Prod.snd hij).symm⟩

private def pairCount (B : Finset ℕ) (s : ℤ) : ℕ :=
  ((B ×ˢ B).filter (fun p => (p.1 : ℤ) + p.2 = s)).card

private theorem swap_pair_card (a b : ℕ) :
    (({(a,b),(b,a)} : Finset (ℕ × ℕ)).card : ℤ) = 2 - if a = b then 1 else 0 := by
  by_cases he : a = b
  · subst b
    simp
  · simp [he]

private theorem swap_pair_subset {a b : ℕ} (ha : a ∈ B) (hb : b ∈ B) :
    {(a,b),(b,a)} ⊆ ((B ×ˢ B).filter fun p => (p.1 : ℤ) + p.2 = (a : ℤ) + b) := by
  intro p hp
  simp only [mem_insert, mem_singleton] at hp
  rcases hp with rfl | rfl
  · exact mem_filter.mpr ⟨mem_product.mpr ⟨ha,hb⟩, rfl⟩
  · exact mem_filter.mpr ⟨mem_product.mpr ⟨hb,ha⟩, add_comm _ _⟩

private theorem pair_count (h : Sidon B) {a b : ℕ} (ha : a ∈ B) (hb : b ∈ B) :
    (pairCount B ((a : ℤ) + b) : ℤ) = 2 - if a = b then 1 else 0 := by
  have eq : ((B ×ˢ B).filter fun p => (p.1 : ℤ) + p.2 = (a : ℤ) + b) =
      {(a,b), (b,a)} := by
    refine Subset.antisymm ?_ (swap_pair_subset ha hb)
    rintro ⟨c,d⟩ he
    simp only [mem_filter, mem_product, mem_insert, mem_singleton, Prod.mk.injEq] at he ⊢
    exact pair_unique h he.1.1 he.1.2 ha hb (by omega)
  unfold pairCount
  rw [eq, swap_pair_card]

private theorem count_rows (B : Finset ℕ) (t : ℤ) (P : ℕ → ℕ → Prop) [∀ a b, Decidable (P a b)] :
    (((rows B t).filter (fun q => P q.1 q.2.1)).card : ℤ) =
      ∑ a ∈ B, ∑ b ∈ B, if P a b then (pairCount B ((a : ℤ) + b - t) : ℤ) else 0 := by
  unfold rows
  rw [filter_filter, card_filter, sum_product, Nat.cast_sum]
  apply sum_congr rfl
  intro a _
  rw [sum_product, Nat.cast_sum]
  apply sum_congr rfl
  intro b _
  by_cases hp : P a b
  · rw [if_pos hp]
    unfold pairCount
    rw [card_filter]
    congr 1
    apply sum_congr rfl
    rintro ⟨c,d⟩ _
    simp only [hp, and_true]
    split <;> split <;> omega
  · simp [hp]

private theorem zero_test (B : Finset ℕ) :
    (Q B 0 : ℤ) = 2 * (B.card : ℤ) ^ 2 - B.card ↔
    ∀ a ∈ B, ∀ b ∈ B, (pairCount B ((a : ℤ) + b) : ℤ) = 2 - if a = b then 1 else 0 := by
  have lower (a : ℕ) (ha : a ∈ B) (b : ℕ) (hb : b ∈ B) :
      (2 - if a = b then 1 else 0 : ℤ) ≤ pairCount B ((a : ℤ) + b) := by
    rw [← swap_pair_card]
    exact Int.ofNat_le.mpr (card_le_card (swap_pair_subset ha hb))
  have base : (∑ a ∈ B, ∑ b ∈ B, (2 - if a = b then 1 else 0 : ℤ)) =
      2 * (B.card : ℤ) ^ 2 - B.card := by
    calc
      _ = ∑ _a ∈ B, ((B.card : ℤ) * 2 - 1) := by
        apply sum_congr rfl
        intro a ha
        simp [sum_sub_distrib, ha]
      _ = _ := by rw [sum_const, nsmul_eq_mul]; ring
  have eq := count_rows B 0 (fun _ _ => True)
  simp at eq
  unfold Q
  rw [eq, ← base, eq_comm, sum_eq_sum_iff_of_le (fun a ha => sum_le_sum (lower a ha))]
  exact forall_congr' (fun a => forall_congr' (fun ha =>
    (sum_eq_sum_iff_of_le (lower a ha)).trans
      (forall_congr' (fun _ => forall_congr' (fun _ => eq_comm)))))

theorem zero_count (h : Sidon B) :
    (Q B 0 : ℤ) = 2 * (B.card : ℤ) ^ 2 - B.card :=
  (zero_test B).mpr (fun _ ha _ hb => pair_count h ha hb)

theorem zero_iff_sidon (B : Finset ℕ) :
    Q B 0 = 2 * B.card ^ 2 - B.card ↔ Sidon B := by
  have hn : B.card ≤ 2 * B.card ^ 2 := by
    have := Nat.le_mul_self B.card
    rw [sq]
    omega
  rw [← Int.ofNat_inj, Nat.cast_sub hn, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  refine ⟨?_, zero_count⟩
  intro h
  rintro ⟨a,b⟩ hab ⟨c,d⟩ hcd he
  obtain ⟨ha,hb,hn⟩ := mem_offDiag.mp hab
  obtain ⟨hc,hd,_⟩ := mem_offDiag.mp hcd
  dsimp only at he hn
  have e := (zero_test B).mp h a ha d hd
  rw [← swap_pair_card] at e
  have eq := eq_of_subset_of_card_le (swap_pair_subset ha hd) (Int.ofNat_le.mp e.le)
  have hm : (c,b) ∈ ({(a,d),(d,a)} : Finset (ℕ × ℕ)) := by
    rw [eq]
    exact mem_filter.mpr ⟨mem_product.mpr ⟨hc,hb⟩, by dsimp; omega⟩
  simp only [mem_insert, mem_singleton, Prod.mk.injEq] at hm ⊢
  omega

private theorem shift_count (h : Sidon B) :
    ((shifts B).card : ℤ) = (B.card : ℤ) ^ 2 - B.card := by
  rw [shifts_eq, card_image_of_injOn h]
  have hc : B.diag.card + B.offDiag.card = (B ×ˢ B).card := by
    rw [← card_union_of_disjoint (disjoint_diag_offDiag B), diag_union_offDiag]
  rw [diag_card, card_product] at hc
  have h' := congrArg (fun n : ℕ => (n : ℤ)) hc
  push_cast at h'
  rw [sq]
  omega

/-- The signed excess over the bound on the nonzero differences of B is
exactly the ordered energy above the polynomial for trivial collisions. -/
theorem excess_identity (h : Sidon B) :
    (∑ t ∈ shifts B, ((Q B t : ℤ) - (4 * B.card - 4))) =
      (∑ s ∈ sums B, (T B s : ℤ) ^ 2) -
        (6 * (B.card : ℤ) ^ 3 - 9 * (B.card : ℤ) ^ 2 + 4 * B.card) := by
  have he := congrArg (fun n : ℕ => (n : ℤ)) (difference_energy h)
  push_cast at he
  rw [zero_count h] at he
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, shift_count h, ← he]
  ring

/-- For t = x − y, mark each row where x already occurs on the positive side.
Cancelling x leaves at least the pair and its swap. For Sidon sets these exhaust the choices. -/
private def marked (B : Finset ℕ) (x y : ℕ) :=
  (rows B ((x : ℤ) - y)).filter (fun q => q.1 = x ∨ q.2.1 = x)

private theorem marked_count {x y : ℕ}
    (hx : x ∈ B) (hy : y ∈ B) (hne : x ≠ y) :
    4 * (B.card : ℤ) - 4 ≤ (marked B x y).card ∧
      (Sidon B → ((marked B x y).card : ℤ) = 4 * (B.card : ℤ) - 4) := by
  let count (a : ℕ) := (pairCount B ((a : ℤ) + y) : ℤ)
  let weighted (f : ℕ → ℤ) := ∑ a ∈ B, (f a + if a = x then 0 else f a)
  let base (a : ℕ) : ℤ := 2 - if a = y then 1 else 0
  have hbase : weighted base = 4 * (B.card : ℤ) - 4 := by
    have sub (a : ℕ) : (if a = x then 0 else base a) =
        base a - if a = x then 2 else 0 := by
      by_cases ha : a = x <;> simp [ha, base, hne]
    unfold weighted
    simp_rw [sub]
    simp [sum_add_distrib, sum_sub_distrib, base, hx, hy]
    ring
  have hcount : ((marked B x y).card : ℤ) = weighted count := by
    unfold marked weighted
    rw [count_rows B ((x : ℤ) - y) (fun a b => a = x ∨ b = x)]
    have move (a b : ℕ) :
        (if a = x ∨ b = x then (pairCount B ((a : ℤ) + b - (x - y)) : ℤ) else 0) =
        (if a = x then count b else 0) + (if b = x then (if a = x then 0 else count a) else 0) := by
      unfold count
      by_cases ha : a = x
      · subst a
        simp [show (x : ℤ) + b - (x - y) = b + (y : ℤ) by omega]
      · by_cases hb : b = x
        · subst b
          simp [ha, show (a : ℤ) + x - (x - y) = a + (y : ℤ) by omega]
        · simp [ha, hb]
    simp_rw [move, sum_add_distrib]
    rw [sum_comm]
    simp [hx]
  rw [hcount, ← hbase]
  constructor
  · have lower (a : ℕ) (ha : a ∈ B) : base a ≤ count a := by
      unfold base count
      rw [← swap_pair_card]
      exact Int.ofNat_le.mpr (card_le_card (swap_pair_subset ha hy))
    apply sum_le_sum
    intro a ha
    exact add_le_add (lower a ha) (by split; exact le_rfl; exact lower a ha)
  · intro h
    apply sum_congr rfl
    intro a ha
    unfold count base
    rw [pair_count h ha hy]

/-- Sorted-triple condition of the Erdős 241 step, with repetitions. -/
def UniqueTriples (B : Finset ℕ) : Prop :=
  ∀ a b c x y z : ℕ, a ∈ B → b ∈ B → c ∈ B → x ∈ B → y ∈ B → z ∈ B →
    a ≤ b → b ≤ c → x ≤ y → y ≤ z →
    a + b + c = x + y + z → a = x ∧ b = y ∧ c = z

def Covers (B : Finset ℕ) : Prop :=
  ∀ a b y c d x : ℕ, a ∈ B → b ∈ B → y ∈ B → c ∈ B → d ∈ B → x ∈ B →
    a + b + y = c + d + x → a = x ∨ b = x ∨ y = x

private theorem arrange {a b c : ℕ} (ha : a ∈ B) (hb : b ∈ B) (hc : c ∈ B) :
    ∃ i ∈ B, ∃ j ∈ B, ∃ k ∈ B, i ≤ j ∧ j ≤ k ∧ a + b + c = i + j + k ∧
      ∀ u, (a = u ∨ b = u ∨ c = u) ↔ (i = u ∨ j = u ∨ k = u) := by
  rcases le_total a b with hab | hba
  · rcases le_total b c with hbc | hcb
    · exact ⟨a, ha, b, hb, c, hc, hab, hbc, rfl, fun _ => Iff.rfl⟩
    rcases le_total a c with hac | hca
    · exact ⟨a, ha, c, hc, b, hb, hac, hcb, by omega, fun _ => by omega⟩
    · exact ⟨c, hc, a, ha, b, hb, hca, hab, by omega, fun _ => by omega⟩
  · rcases le_total a c with hac | hca
    · exact ⟨b, hb, a, ha, c, hc, hba, hac, by omega, fun _ => by omega⟩
    rcases le_total b c with hbc | hcb
    · exact ⟨b, hb, c, hc, a, ha, hbc, hca, by omega, fun _ => by omega⟩
    · exact ⟨c, hc, b, hb, a, ha, hcb, hba, by omega, fun _ => by omega⟩

theorem covers_iff (B : Finset ℕ) : Covers B ↔ UniqueTriples B := by
  constructor
  · intro cover a b c x y z ha hb hc hx hy hz hab hbc hxy hyz he
    have h₁ := cover a b c x y z ha hb hc hx hy hz he
    have h₂ := cover x y z a b c hx hy hz ha hb hc he.symm
    have h₃ := cover a b c y z x ha hb hc hy hz hx (by omega)
    have h₄ := cover x y z b c a hx hy hz hb hc ha (by omega)
    omega
  · intro uniq a b y c d x ha hb hy hc hd hx he
    obtain ⟨i, hi, j, hj, k, hk, hij, hjk, hs, hu⟩ := arrange ha hb hy
    obtain ⟨l, hl, m, hm, n, hn, hlm, hmn, ht, hv⟩ := arrange hc hd hx
    obtain ⟨rfl,rfl,rfl⟩ := uniq i j k l m n hi hj hk hl hm hn hij hjk hlm hmn (by omega)
    exact (hu x).mpr ((hv x).mp (Or.inr (Or.inr rfl)))

theorem sidon_of_unique (h : UniqueTriples B) : Sidon B := by
  rintro ⟨a,b⟩ hab ⟨c,d⟩ hcd he
  obtain ⟨ha,hb,hn⟩ := mem_offDiag.mp hab
  obtain ⟨hc,hd,_⟩ := mem_offDiag.mp hcd
  dsimp only at he hn
  have := (covers_iff B).mpr h a d a c a b ha hd ha hc ha hb (by omega)
  simp only [Prod.mk.injEq]
  omega

/-- Each nonzero difference has at least the rows obtained by cancellation. -/
theorem shift_lower {t : ℤ} (ht : t ∈ shifts B) :
    4 * (B.card : ℤ) - 4 ≤ Q B t := by
  rw [shifts_eq] at ht
  obtain ⟨⟨x,y⟩, hp, rfl⟩ := mem_image.mp ht
  obtain ⟨hx, hy, hn⟩ := mem_offDiag.mp hp
  apply (marked_count hx hy hn).1.trans
  exact Int.ofNat_le.mpr (card_le_card (filter_subset _ _))

/-- Saturation at a single difference forces cancellation at that pair. -/
theorem local_cancel {a b y c d x : ℕ}
    (ha : a ∈ B) (hb : b ∈ B) (hy : y ∈ B) (hc : c ∈ B) (hd : d ∈ B) (hx : x ∈ B)
    (heq : a + b + y = c + d + x) (hn : x ≠ y)
    (he : (Q B ((x : ℤ) - y) : ℤ) ≤ 4 * B.card - 4) :
    a = x ∨ b = x ∨ y = x := by
  have hcard : (marked B x y).card = (rows B ((x : ℤ) - y)).card :=
    Nat.le_antisymm (card_le_card (filter_subset _ _))
      (Int.ofNat_le.mp (he.trans (marked_count hx hy hn).1))
  have hrow : (a,b,c,d) ∈ rows B ((x : ℤ) - y) := by
    apply mem_filter.mpr
    simp only [mem_product]
    exact ⟨⟨ha, hb, hc, hd⟩, by omega⟩
  exact Or.elim (card_filter_eq_iff.mp hcard _ hrow) Or.inl (fun hb' => Or.inr (Or.inl hb'))

theorem shift_exact_iff (B : Finset ℕ) :
    (∀ t ∈ shifts B, (Q B t : ℤ) = 4 * B.card - 4) ↔ Covers B := by
  constructor
  · intro he a b y c d x ha hb hy hc hd hx heq
    by_cases hn : x = y
    · exact Or.inr (Or.inr hn.symm)
    have hm : (x : ℤ) - y ∈ shifts B := by
      rw [shifts_eq]
      exact mem_image.mpr ⟨(x,y), mem_offDiag.mpr ⟨hx,hy,hn⟩, rfl⟩
    exact local_cancel ha hb hy hc hd hx heq hn (he _ hm).le
  · intro cover t ht
    rw [shifts_eq] at ht
    obtain ⟨⟨x,y⟩, hp, rfl⟩ := mem_image.mp ht
    obtain ⟨hx,hy,hn⟩ := mem_offDiag.mp hp
    have h := sidon_of_unique ((covers_iff B).mp cover)
    rw [← (marked_count hx hy hn).2 h]
    have hcard : (marked B x y).card = (rows B ((x : ℤ) - y)).card := by
      apply card_filter_eq_iff.mpr
      rintro ⟨a,b,c,d⟩ hm
      replace hm := mem_filter.mp hm
      simp only [mem_product] at hm
      obtain ⟨⟨ha,hb,hc,hd⟩, heq⟩ := hm
      exact (cover a b y c d x ha hb hy hc hd hx (by omega)).imp_right
        (fun hh => hh.resolve_right (Ne.symm hn))
    exact congrArg (fun n : ℕ => (n : ℤ)) hcard.symm

/-- Zero total excess is equivalent to unique unordered triple sums. Each
individual summand is nonnegative, even without triple uniqueness. -/
theorem excess_zero_iff (B : Finset ℕ) :
    (∑ t ∈ shifts B, ((Q B t : ℤ) - (4 * B.card - 4))) = 0 ↔ UniqueTriples B := by
  rw [sum_eq_zero_iff_of_nonneg (fun _ ht => sub_nonneg.mpr (shift_lower ht)),
    ← covers_iff B, ← shift_exact_iff B]
  simp only [sub_eq_zero]

theorem energy_iff (h : Sidon B) :
    (∑ s ∈ sums B, (T B s : ℤ) ^ 2) =
      6 * (B.card : ℤ) ^ 3 - 9 * (B.card : ℤ) ^ 2 + 4 * B.card ↔ UniqueTriples B := by
  rw [← excess_zero_iff B, excess_identity h, sub_eq_zero]

/-- The single test on the nonzero differences of B is sufficient.
No separate Sidon or zero-shift condition is required. -/
theorem difference_test_iff (B : Finset ℕ) :
    (∑ t ∈ shifts B, Q B t) ≤ (4 * B.card - 4) * (shifts B).card ↔ UniqueTriples B := by
  by_cases he : B = ∅
  · subst B
    simp [shifts, UniqueTriples]
  have hpos := card_pos.mpr (nonempty_iff_ne_empty.mpr he)
  have lower : 0 ≤ ∑ t ∈ shifts B, ((Q B t : ℤ) - (4 * B.card - 4)) :=
    sum_nonneg (fun _ ht => sub_nonneg.mpr (shift_lower ht))
  rw [← excess_zero_iff B, ← Int.ofNat_le]
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul] at lower ⊢
  rw [Nat.cast_sum, Nat.cast_mul, Nat.cast_sub (by omega)]
  push_cast
  rw [mul_comm (4 * (B.card : ℤ) - 4)]
  omega

/-- Ordered signed triples from the final finite premise of the step. -/
def signedRows (B : Finset ℕ) (u : ℤ) :=
  (B ×ˢ B ×ˢ B).filter (fun p => (p.1 : ℤ) + p.2.1 - p.2.2 = u)

private theorem covers_cap (h : Sidon B) (cov : Covers B)
    (u : ℤ) (hu : ∀ x ∈ B, u ≠ (x : ℤ)) : (signedRows B u).card ≤ 2 := by
  by_cases hn : (signedRows B u).Nonempty
  · obtain ⟨⟨a,b,x⟩, hp⟩ := hn
    replace hp := mem_filter.mp hp
    simp only [mem_product] at hp
    obtain ⟨⟨ha,hb,hx⟩, heq⟩ := hp
    have hs : signedRows B u ⊆ {(a,b,x),(b,a,x)} := by
      rintro ⟨c,d,y⟩ hq
      replace hq := mem_filter.mp hq
      simp only [mem_product] at hq
      obtain ⟨⟨hc,hd,hy⟩, hh⟩ := hq
      have hyx : y = x := by
        have := cov a b y c d x ha hb hy hc hd hx (by omega)
        have h₁ := hu a ha
        have h₂ := hu b hb
        omega
      subst y
      simp only [mem_insert, mem_singleton, Prod.mk.injEq, and_true]
      exact pair_unique h hc hd ha hb (by omega)
    exact (card_le_card hs).trans (by
      have := card_insert_le (a,b,x) ({(b,a,x)} : Finset (ℕ × ℕ × ℕ))
      simpa using this)
  · rw [not_nonempty_iff_eq_empty.mp hn]
    simp

/-- With no cancellation, the first two entries must agree. Swapping two
distinct ones would produce a third signed representation off B. -/
private theorem forced_double (h : Sidon B)
    (cap : ∀ u : ℤ, (∀ z ∈ B, u ≠ (z : ℤ)) → (signedRows B u).card ≤ 2)
    {a b y c d x : ℕ} (ha : a ∈ B) (hb : b ∈ B) (hy : y ∈ B)
    (hc : c ∈ B) (hd : d ∈ B) (hx : x ∈ B)
    (he : a + b + y = c + d + x) (ha' : a ≠ x) (hb' : b ≠ x) (hy' : y ≠ x) :
    a = b := by
  by_contra hab
  let u : ℤ := (a : ℤ) + b - x
  have hu (z : ℕ) (hz : z ∈ B) : u ≠ z := by
    unfold u
    intro hh
    have := pair_unique h ha hb hx hz (by omega)
    omega
  let W : Finset (ℕ × ℕ × ℕ) := {(a,b,x), (b,a,x), (c,d,y)}
  have hs : W ⊆ signedRows B u := by
    intro p hp
    simp only [W, mem_insert, mem_singleton] at hp
    rcases hp with rfl | rfl | rfl
    · exact mem_filter.mpr ⟨mem_product.mpr ⟨ha, mem_product.mpr ⟨hb,hx⟩⟩,rfl⟩
    · apply mem_filter.mpr
      simp only [mem_product, u]
      exact ⟨⟨hb,ha,hx⟩, by omega⟩
    · apply mem_filter.mpr
      simp only [mem_product, u]
      exact ⟨⟨hc,hd,hy⟩, by omega⟩
  have hc' : W.card = 3 := by simp [W, hab, Ne.symm hy']
  have := (card_le_card hs).trans (cap u hu)
  omega

/-- The off-support cap detects precisely the same collisions. -/
theorem triple_cap_iff (h : Sidon B) :
    (∀ u : ℤ, (∀ z ∈ B, u ≠ (z : ℤ)) → (signedRows B u).card ≤ 2) ↔ UniqueTriples B := by
  rw [← covers_iff B]
  refine ⟨?_, covers_cap h⟩
  intro cap a b y c d x ha hb hy hc hd hx he
  by_contra! hn
  obtain ⟨ha', hb', hy'⟩ := hn
  have hab := forced_double h cap ha hb hy hc hd hx he ha' hb' hy'
  have hay := forced_double h cap ha hy hb hc hd hx (by omega) ha' hy' hb'
  have hc' : c ≠ y := by
    intro hcy
    have := pair_unique h ha hb hd hx (by omega)
    omega
  have hd' : d ≠ y := by
    intro hdy
    have := pair_unique h ha hb hc hx (by omega)
    omega
  have hcd := forced_double h cap hc hd hx ha hb hy he.symm hc' hd' (Ne.symm hy')
  have hcx := forced_double h cap hc hx hd ha hb hy (by omega) hc' (Ne.symm hy') hd'
  omega

/-- Including the redundant zero-shift test recovers the two-test formulation. -/
theorem two_tests_iff (B : Finset ℕ) :
    Q B 0 = 2 * B.card ^ 2 - B.card ∧
    (∑ t ∈ shifts B, Q B t) ≤ (4 * B.card - 4) * (shifts B).card ↔ UniqueTriples B := by
  rw [zero_iff_sidon]
  rw [difference_test_iff B]
  exact ⟨And.right, fun h => ⟨sidon_of_unique h, h⟩⟩

end SidonEnergy

#print axioms SidonEnergy.shifts_eq
#print axioms SidonEnergy.count_six
#print axioms SidonEnergy.difference_energy
#print axioms SidonEnergy.pair_unique
#print axioms SidonEnergy.zero_count
#print axioms SidonEnergy.zero_iff_sidon
#print axioms SidonEnergy.excess_identity
#print axioms SidonEnergy.shift_lower
#print axioms SidonEnergy.excess_zero_iff
#print axioms SidonEnergy.energy_iff
#print axioms SidonEnergy.difference_test_iff
#print axioms SidonEnergy.triple_cap_iff
#print axioms SidonEnergy.sidon_of_unique
#print axioms SidonEnergy.two_tests_iff
