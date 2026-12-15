/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.M11
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

/-!
# `A₆` is an index-`2` subgroup of the point stabilizer `M₁₀` of `M₁₁`

`S₆` acts on the ten partitions of `Fin 6` into two triples; we model a partition by its triple
containing `0` (`Tri`), and `g` sends `s` to `norm (g s)`, where `norm t` is `t` or its complement,
whichever contains `0`. A bijection `Tri ≃ Fin 11 ∖ {0}` found offline turns this into a
homomorphism `Ψ : Perm (Fin 6) →* Perm (Fin 11)` fixing `0`, which sends the generators
`x = (0 1 2)` and `y = (1 2 3 4 5)` of `A₆` to explicit elements of `Stab_{M11}(0)` (checked by
`decide` as words in the ATLAS generators). `x` and `y` generate `A₆`: the subgroup they generate
has `6 · 5 · 4 · 3 = 360` elements by TauCeti's sifting criterion. As `A₆` is simple and
`Ψ x ≠ 1`, `Ψ` embeds `A₆` into `Stab_{M11}(0)`, which has `7920 / 11 = 720` elements; the image has
index `2`.
-/

namespace CDCompact.Mathieu

open TauCeti.Sporadic Equiv MulAction

namespace A6

/-- The triple of a partition of `Fin 6` into two triples that contains `0`. -/
def Tri : Type := {s : Finset (Fin 6) // s.card = 3 ∧ (0 : Fin 6) ∈ s}

instance : Fintype Tri := inferInstanceAs (Fintype {s : Finset (Fin 6) // s.card = 3 ∧ (0 : Fin 6) ∈ s})

instance : DecidableEq Tri :=
  inferInstanceAs (DecidableEq {s : Finset (Fin 6) // s.card = 3 ∧ (0 : Fin 6) ∈ s})

/-- `t` or its complement, whichever contains `0`. -/
def norm (t : Finset (Fin 6)) : Finset (Fin 6) := if (0 : Fin 6) ∈ t then t else tᶜ

theorem norm_compl (t : Finset (Fin 6)) : norm tᶜ = norm t := by
  unfold norm
  by_cases h : (0 : Fin 6) ∈ t <;> simp [h]

theorem card_norm {t : Finset (Fin 6)} (h : t.card = 3) : (norm t).card = 3 := by
  unfold norm
  split_ifs
  · exact h
  · rw [Finset.card_compl, h]; rfl

theorem zero_mem_norm (t : Finset (Fin 6)) : (0 : Fin 6) ∈ norm t := by
  unfold norm
  split_ifs with h
  · exact h
  · simpa using h

theorem map_compl (g : Perm (Fin 6)) (t : Finset (Fin 6)) :
    tᶜ.map g.toEmbedding = (t.map g.toEmbedding)ᶜ := by
  ext x
  simp [Finset.mem_map_equiv]

instance : MulAction (Perm (Fin 6)) Tri where
  smul g s := ⟨norm (s.1.map g.toEmbedding), card_norm (by simp [s.2.1]), zero_mem_norm _⟩
  one_smul s := Subtype.ext <| by
    change norm (s.1.map (Equiv.refl _).toEmbedding) = s.1
    simp [norm, s.2.2]
  mul_smul g h s := Subtype.ext <| by
    change norm (s.1.map (h.trans g).toEmbedding) = norm ((norm (s.1.map h.toEmbedding)).map g.toEmbedding)
    rw [Equiv.trans_toEmbedding, ← Finset.map_map]
    generalize s.1.map h.toEmbedding = t
    by_cases h0 : (0 : Fin 6) ∈ t
    · simp only [norm, h0, ite_true]
    · rw [show norm t = tᶜ by simp [norm, h0], map_compl, norm_compl]

theorem smul_val (g : Perm (Fin 6)) (s : Tri) : (g • s).1 = norm (s.1.map g.toEmbedding) := rfl

/-- The ten triples containing `0`, in lexicographic order. -/
def triples : List (Finset (Fin 6)) :=
  [{0, 1, 2}, {0, 1, 3}, {0, 1, 4}, {0, 1, 5}, {0, 2, 3}, {0, 2, 4}, {0, 2, 5}, {0, 3, 4},
    {0, 3, 5}, {0, 4, 5}]

/-- The labels in `Fin 11 ∖ {0}` of the ten triples. -/
def labels : List (Fin 11) := [1, 8, 9, 4, 5, 6, 3, 2, 7, 10]

/-- The label of a triple (`0` if it is not one of `triples`). -/
def label (t : Finset (Fin 6)) : Fin 11 :=
  ((triples.zip labels).find? (·.1 = t)).elim 0 (·.2)

theorem label_ne_zero : ∀ s : Tri, label s.1 ≠ 0 := by decide +kernel

/-- The triple with a given label (junk at `0`). -/
def ofLabel : Fin 11 → Tri :=
  ![⟨{0, 1, 2}, by decide⟩, ⟨{0, 1, 2}, by decide⟩, ⟨{0, 3, 4}, by decide⟩,
    ⟨{0, 2, 5}, by decide⟩, ⟨{0, 1, 5}, by decide⟩, ⟨{0, 2, 3}, by decide⟩,
    ⟨{0, 2, 4}, by decide⟩, ⟨{0, 3, 5}, by decide⟩, ⟨{0, 1, 3}, by decide⟩,
    ⟨{0, 1, 4}, by decide⟩, ⟨{0, 4, 5}, by decide⟩]

/-- The labelling of the ten partitions by `Fin 11 ∖ {0}`. -/
def fTri : Tri ≃ {x : Fin 11 // x ≠ 0} where
  toFun s := ⟨label s.1, label_ne_zero s⟩
  invFun x := ofLabel x.1
  left_inv := by intro s; revert s; decide +kernel
  right_inv := by intro x; revert x; decide +kernel

/-- The action of `S₆` on the partitions, as permutations of `Fin 11` fixing `0`. -/
def Ψ : Perm (Fin 6) →* Perm (Fin 11) :=
  (Perm.extendDomainHom fTri).comp (MulAction.toPermHom (Perm (Fin 6)) Tri)

/-- The `3`-cycle `(0 1 2)`. -/
def x : Perm (Fin 6) where
  toFun := ![1, 2, 0, 3, 4, 5]
  invFun := ![2, 0, 1, 3, 4, 5]
  left_inv := by decide
  right_inv := by decide

/-- The `5`-cycle `(1 2 3 4 5)`. -/
def y : Perm (Fin 6) where
  toFun := ![0, 2, 3, 4, 5, 1]
  invFun := ![0, 5, 1, 2, 3, 4]
  left_inv := by decide
  right_inv := by decide

theorem Ψ_x : Ψ x =
    D11.bTable * D11.bTable * D11.aTable * D11.bTable * D11.aTable * D11.bTable⁻¹ * D11.aTable *
    D11.bTable * D11.bTable⁻¹ * D11.aTable * D11.bTable⁻¹ * D11.aTable * D11.bTable⁻¹ *
    D11.aTable * D11.bTable * D11.aTable * D11.bTable * D11.aTable * D11.bTable⁻¹ * D11.aTable *
    D11.bTable * D11.aTable * D11.bTable⁻¹ * D11.aTable * D11.bTable
    := by
  decide +kernel

theorem Ψ_y : Ψ y =
    D11.bTable * D11.bTable * D11.aTable * D11.bTable * D11.bTable * D11.aTable * D11.bTable *
    D11.bTable * D11.aTable * D11.bTable * D11.aTable * D11.bTable * D11.bTable * D11.aTable *
    D11.bTable * D11.bTable * D11.aTable * D11.bTable * D11.aTable * D11.bTable * D11.aTable *
    D11.bTable⁻¹ * D11.aTable * D11.bTable * D11.bTable * D11.aTable * D11.bTable⁻¹
    := by
  decide +kernel

theorem Ψ_x_mem : Ψ x ∈ M11 := by
  have ha : D11.aTable ∈ M11 := D11.aTable_eq ▸ M11.a_mem
  have hb : D11.bTable ∈ M11 := D11.bTable_eq ▸ M11.b_mem
  rw [Ψ_x]
  simp only [mul_mem_cancel_right ha, mul_mem_cancel_right hb, mul_mem_cancel_right (inv_mem hb),
    hb]

theorem Ψ_y_mem : Ψ y ∈ M11 := by
  have ha : D11.aTable ∈ M11 := D11.aTable_eq ▸ M11.a_mem
  have hb : D11.bTable ∈ M11 := D11.bTable_eq ▸ M11.b_mem
  rw [Ψ_y]
  simp only [mul_mem_cancel_right ha, mul_mem_cancel_right hb, mul_mem_cancel_right (inv_mem hb),
    hb]

theorem Ψ_x_ne_one : Ψ x ≠ 1 := by
  rw [Ψ_x]
  decide +kernel

/-! ### `x` and `y` generate `A₆` -/

/-- Transversal lists along the base `0, 1, 2, 3` of `⟨x, y⟩`, as words in `x` and `y`. -/
def transversal : ℕ → List (Perm (Fin 6))
  | 0 => [1, x, x⁻¹, y * x⁻¹, y⁻¹ * y⁻¹ * x, y⁻¹ * x]
  | 1 => [1, y, y * y, y⁻¹ * y⁻¹, y⁻¹]
  | 2 => [1, x⁻¹ * y⁻¹ * x⁻¹ * y * y, x * y * x * y, x⁻¹ * y * x * y⁻¹ * y⁻¹ * x⁻¹]
  | 3 => [1, y * x⁻¹ * y⁻¹ * x⁻¹ * y, y⁻¹ * x * y * x * y⁻¹]
  | _ => []

theorem mem_transversal :
    ∀ i < 4, ∀ r ∈ transversal i, r ∈ Subgroup.closure {x, y} := by
  have hx : x ∈ Subgroup.closure {x, y} := Subgroup.subset_closure (by simp)
  have hy : y ∈ Subgroup.closure {x, y} := Subgroup.subset_closure (by simp)
  intro i hi
  interval_cases i <;>
  simp only [transversal, List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff,
    implies_true, and_true, mul_mem_cancel_right hx, mul_mem_cancel_right hy,
    mul_mem_cancel_right (inv_mem hx), mul_mem_cancel_right (inv_mem hy), inv_mem_iff, hx, hy,
    one_mem]

theorem card_closure : Nat.card (Subgroup.closure {x, y}) = 360 := by
  rw [Subgroup.natCard_eq_prod_length_of_siftCheck (b := Fin.ofNat 6) (T := transversal)
    (gens := [x, y]) mem_transversal
    (Subgroup.closure_mono fun g hg ↦ by rcases hg with rfl | rfl <;> simp) (by decide +kernel) (by decide +kernel)
    (by intro i hi; interval_cases i <;> decide +kernel)]
  rfl

theorem x_mem : x ∈ alternatingGroup (Fin 6) := by
  rw [Equiv.Perm.mem_alternatingGroup]; decide +kernel

theorem y_mem : y ∈ alternatingGroup (Fin 6) := by
  rw [Equiv.Perm.mem_alternatingGroup]; decide +kernel

theorem closure_eq : Subgroup.closure {x, y} = alternatingGroup (Fin 6) := by
  have hle : Subgroup.closure {x, y} ≤ alternatingGroup (Fin 6) := by
    rw [Subgroup.closure_le]
    rintro g (rfl | rfl)
    exacts [x_mem, y_mem]
  refine Subgroup.eq_of_le_of_card_ge hle ?_
  rw [card_closure, nat_card_alternatingGroup]
  simp [Nat.factorial]

theorem Ψ_mem {g : Perm (Fin 6)} (hg : g ∈ alternatingGroup (Fin 6)) : Ψ g ∈ M11 := by
  have : Subgroup.closure {x, y} ≤ M11.comap Ψ := by
    rw [Subgroup.closure_le]
    rintro g (rfl | rfl)
    exacts [Ψ_x_mem, Ψ_y_mem]
  rw [← closure_eq] at hg
  exact this hg

theorem Ψ_apply_zero (g : Perm (Fin 6)) : Ψ g 0 = 0 :=
  Perm.extendDomain_apply_not_subtype _ fTri (by simp)

/-- `A₆` in the point stabilizer of `M₁₁`. -/
def ψ : alternatingGroup (Fin 6) →* stabilizer M11 (0 : Fin 11) where
  toFun g := ⟨⟨Ψ g, Ψ_mem g.2⟩, mem_stabilizer_iff.2 (Ψ_apply_zero g)⟩
  map_one' := by ext; simp
  map_mul' g h := by ext; simp

theorem ψ_injective : Function.Injective ψ := by
  have := alternatingGroup.isSimpleGroup (α := Fin 6) (by simp)
  rw [← MonoidHom.ker_eq_bot_iff]
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal ψ.ker with h | h
  · exact h
  · exfalso
    have hx : (⟨x, x_mem⟩ : alternatingGroup (Fin 6)) ∈ ψ.ker := h ▸ Subgroup.mem_top _
    rw [MonoidHom.mem_ker] at hx
    exact Ψ_x_ne_one (congrArg (fun s : stabilizer M11 (0 : Fin 11) ↦ ((s : M11) : Perm (Fin 11))) hx)

end A6

/-- **`M₁₀ = Stab_{M11}(0)` has an index-`2` subgroup isomorphic to `A₆`.** -/
theorem exists_index_two_alternating :
    ∃ K : Subgroup (stabilizer M11 (0 : Fin 11)),
      K.index = 2 ∧ Nonempty (K ≃* alternatingGroup (Fin 6)) := by
  refine ⟨A6.ψ.range, ?_, ⟨(MonoidHom.ofInjective A6.ψ_injective).symm⟩⟩
  have hK : Nat.card A6.ψ.range = 360 := by
    rw [← Nat.card_congr (MonoidHom.ofInjective A6.ψ_injective).toEquiv, nat_card_alternatingGroup]
    simp [Nat.factorial]
  have hS := natCard_stabilizer_mul (G := M11) (0 : Fin 11)
  rw [card_M11, Nat.card_eq_fintype_card (α := Fin 11), Fintype.card_fin] at hS
  have h := A6.ψ.range.index_mul_card
  rw [hK] at h
  have h2 : A6.ψ.range.index * 3960 = 2 * 3960 := by
    rw [show A6.ψ.range.index * 3960 = A6.ψ.range.index * 360 * 11 by ring, h, hS]
  exact Nat.eq_of_mul_eq_mul_right (by norm_num) h2

end CDCompact.Mathieu
