/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
import Mathlib.GroupTheory.GroupAction.Embedding
import Mathlib.GroupTheory.Index
import Mathlib.Data.Fintype.CardEmbedding
import Mathlib.Algebra.Group.End

/-!
# Multiple transitivity and stabilizer isomorphisms from finite checks

* `CDCompact.Mathieu.isMultiplyPretransitive_of_coverCheck`: if, for each `i < k`, a list `T i` of
  elements of a permutation group `G ≤ Perm (Fin n)` fixes `b 0, …, b (i - 1)` and sends `b i` to
  every point outside `{b 0, …, b (i - 1)}`, then `G` is `k`-transitive. The hypothesis on the
  lists is the Boolean `coverCheck`, which `decide` runs.
* `CDCompact.Mathieu.nonempty_mulEquiv_of_extendDomain`: if `H = ⟨a, b⟩ ≤ Perm (Fin m)` and the
  extensions of `a`, `b` along `f : Fin m ≃ {x // p x}` lie in `G`, then `extendDomain` embeds `H`
  into every subgroup `S ≤ G` that contains the elements of `G` fixing the points outside `p`; if
  moreover `|S| ≤ |H|`, it is an isomorphism.
-/

namespace CDCompact.Mathieu

open Equiv MulAction

/-- The finite check behind `isMultiplyPretransitive_of_coverCheck`: for each `i < k`, every
element of `T i` fixes `b 0, …, b (i - 1)`, and every point of `Fin n` is one of
`b 0, …, b (i - 1)` or the image of `b i` under an element of `T i`. -/
def coverCheck {n : ℕ} (b : ℕ → Fin n) (T : ℕ → List (Perm (Fin n))) (k : ℕ) : Bool :=
  (List.range k).all fun i ↦
    ((T i).all fun r ↦ (List.range i).all fun j ↦ decide (r (b j) = b j)) &&
    ((List.finRange n).all fun x ↦
      (List.range i).any (fun j ↦ decide (x = b j)) || (T i).any fun r ↦ decide (r (b i) = x))

/-- **`k`-transitivity from transversal lists.** -/
theorem isMultiplyPretransitive_of_coverCheck {n k : ℕ} (G : Subgroup (Perm (Fin n)))
    (b : ℕ → Fin n) (T : ℕ → List (Perm (Fin n)))
    (hb : ∀ i < k, ∀ j < k, b i = b j → i = j)
    (hT : ∀ i < k, ∀ r ∈ T i, r ∈ G) (hc : coverCheck b T k = true) :
    IsMultiplyPretransitive G (Fin n) k := by
  simp only [coverCheck, List.all_eq_true, List.mem_range, Bool.and_eq_true, Bool.or_eq_true,
    List.any_eq_true, decide_eq_true_eq, List.mem_finRange, forall_const] at hc
  have key : ∀ m ≤ k, ∀ f : Fin k ↪ Fin n, ∃ g ∈ G, ∀ i : Fin k, (i : ℕ) < m → g (b i) = f i := by
    intro m
    induction m with
    | zero => exact fun _ f ↦ ⟨1, one_mem _, fun i hi ↦ absurd hi (Nat.not_lt_zero _)⟩
    | succ m ih =>
      intro hm f
      obtain ⟨g, hg, hgf⟩ := ih (by omega) f
      have hmk : m < k := by omega
      rcases (hc m hmk).2 (g⁻¹ (f ⟨m, hmk⟩)) with ⟨j, hj, hjeq⟩ | ⟨r, hr, hrb⟩
      · exfalso
        have hjk : j < k := by omega
        have h1 : f ⟨j, hjk⟩ = f ⟨m, hmk⟩ := by
          rw [← hgf ⟨j, hjk⟩ hj]
          change g (b j) = _
          rw [← hjeq]
          simp
        have h2 := congrArg Fin.val (f.injective h1)
        simp only at h2
        omega
      · refine ⟨g * r, mul_mem hg (hT m hmk r hr), fun i hi ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | hi
        · rw [Perm.mul_apply, (hc m hmk).1 r hr i hi, hgf i hi]
        · obtain rfl : i = ⟨m, hmk⟩ := Fin.ext hi
          rw [Perm.mul_apply]
          change g (r (b m)) = _
          rw [hrb]
          simp
  let e0 : Fin k ↪ Fin n := ⟨fun i ↦ b i, fun i j h ↦ Fin.ext (hb i i.2 j j.2 h)⟩
  have reach : ∀ f : Fin k ↪ Fin n, ∃ g : G, g • e0 = f := by
    intro f
    obtain ⟨g, hg, hgf⟩ := key k le_rfl f
    exact ⟨⟨g, hg⟩, Function.Embedding.ext fun i ↦ hgf i i.2⟩
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨gx, hx⟩ := reach x
  obtain ⟨gy, hy⟩ := reach y
  refine ⟨gy * gx⁻¹, ?_⟩
  rw [← hx, ← hy]
  refine Function.Embedding.ext fun i ↦ ?_
  change ((gy * gx⁻¹ : G) : Perm (Fin n)) ((gx : Perm (Fin n)) (e0 i)) = (gy : Perm (Fin n)) (e0 i)
  simp

/-- The order of a point stabilizer of a transitive action. -/
theorem natCard_stabilizer_mul {G X : Type*} [Group G] [MulAction G X] [IsPretransitive G X]
    (x : X) : Nat.card (stabilizer G x) * Nat.card X = Nat.card G := by
  rw [← index_stabilizer_of_transitive G x, mul_comm, Subgroup.index_mul_card]

/-- The order of a two-point stabilizer of a `2`-transitive action on a finite set. -/
theorem natCard_stabilizer_inf_mul {G X : Type*} [Group G] [MulAction G X] [Fintype X]
    [DecidableEq X] [IsMultiplyPretransitive G X 2] {x y : X} (hxy : x ≠ y) :
    Nat.card (stabilizer G x ⊓ stabilizer G y : Subgroup G) * (Fintype.card X * (Fintype.card X - 1))
      = Nat.card G := by
  let e : Fin 2 ↪ X := ⟨![x, y], by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [eq_comm]⟩
  have hS : stabilizer G e = stabilizer G x ⊓ stabilizer G y := by
    ext g
    simp only [mem_stabilizer_iff, Subgroup.mem_inf]
    constructor
    · intro h
      exact ⟨congrArg (fun f : Fin 2 ↪ X ↦ f 0) h, congrArg (fun f : Fin 2 ↪ X ↦ f 1) h⟩
    · rintro ⟨h0, h1⟩
      refine Function.Embedding.ext fun i ↦ ?_
      fin_cases i
      · exact h0
      · exact h1
  have hcard : Nat.card (Fin 2 ↪ X) = Fintype.card X * (Fintype.card X - 1) := by
    rw [Nat.card_eq_fintype_card, Fintype.card_embedding_eq, Fintype.card_fin]
    rcases Nat.lt_or_ge (Fintype.card X) 1 with h | h
    · interval_cases (Fintype.card X); simp
    · obtain ⟨c, hc⟩ := Nat.exists_eq_add_of_le h
      rw [hc]; simp [Nat.descFactorial, mul_comm]
  rw [← hS, ← hcard]
  exact natCard_stabilizer_mul e

/-- **Embedding a two-generator permutation group into a stabilizer by `extendDomain`.** -/
theorem nonempty_mulEquiv_of_extendDomain {m n : ℕ} {H : Subgroup (Perm (Fin m))}
    {a b : Perm (Fin m)} (hH : H = Subgroup.closure {a, b}) {G : Subgroup (Perm (Fin n))}
    {p : Fin n → Prop} [DecidablePred p] (f : Fin m ≃ Subtype p)
    (ha : a.extendDomain f ∈ G) (hb : b.extendDomain f ∈ G) (S : Subgroup G)
    (hS : ∀ g : G, (∀ x, ¬ p x → (g : Perm (Fin n)) x = x) → g ∈ S)
    (hcard : Nat.card S ≤ Nat.card H) : Nonempty (S ≃* H) := by
  let φ : Perm (Fin m) →* Perm (Fin n) := Perm.extendDomainHom f
  have hmem : ∀ h ∈ H, φ h ∈ G := by
    have : H ≤ G.comap φ := by
      rw [hH, Subgroup.closure_le]
      rintro x (rfl | rfl)
      exacts [ha, hb]
    exact fun h hh ↦ this hh
  let ψ : H →* S :=
    { toFun := fun h ↦ ⟨⟨φ h, hmem h h.2⟩, hS _ fun x hx ↦
          Perm.extendDomain_apply_not_subtype (h : Perm (Fin m)) f hx⟩
      map_one' := by ext; simp [φ]
      map_mul' := fun x y ↦ by ext; simp [φ] }
  have hinj : Function.Injective ψ := by
    intro x y hxy
    have := congrArg (fun s : S ↦ ((s : G) : Perm (Fin n))) hxy
    exact Subtype.ext (Perm.extendDomainHom_injective f this)
  exact ⟨(MulEquiv.ofBijective ψ (hinj.bijective_of_nat_card_le hcard)).symm⟩

end CDCompact.Mathieu
