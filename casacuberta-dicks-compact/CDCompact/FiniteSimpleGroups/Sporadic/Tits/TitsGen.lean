/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.LieType.Simplicity.TitsModel

/-!
# Four generators of `²F₄(2)`

AxiomMath/CFSG realizes `²F₄(2)` as `F = reeFixed ReeTag.F4 K 0` (`|K| = 2`), the fixed points of
the exceptional automorphism in the adjoint group of type `F₄`, and names four elements of `F`:
`g₀ = titsG0`, `g₁ = titsG1` (fixed points of the two rank-one blocks of `U`) and
`z₁ = titsZ1`, `z₂ = titsZ2` (the canonical representatives of the two block reflections).
We prove `F = ⟨g₀, g₁, z₁, z₂⟩` (`closure_titsGens_eq_top`).

Route: AxiomMath's `fixed_mem_of_reduced_blocks` writes every fixed point of `U` as a product of
fixed points of the blocks of a reduced block word for the longest element; it asks the target
subgroup `Q` to be stable under conjugation by *every* fixed point, but uses this only for the
canonical representatives of the suffixes of the block word. Those are products of `z₁, z₂`
(`nrep_wordProd_flatten_mem`), so the proof goes through for `Q = ⟨g₀, g₁, z₁, z₂⟩`
(`fixed_mem_of_reduced_blocks_of_nrep_mem`, copied from AxiomMath/CFSG @965a077 with that one
change). Then `F ∩ B ≤ U ≤ Q` for `|K| = 2`, and `F = ⟨F ∩ B, z₁, z₂⟩` (`mem_closure_of_mem_reeFixed`).
-/

noncomputable section

namespace CDCompact.Tits

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree CFSG.LieType.Ree.ReeTag
  CFSG.LieType.Simplicity

/-! ### The block-collection lemma with representatives in `Q` -/

section Variant

variable {τ : Tag} {K : Type} [Field K]

/-- The canonical representative of a reduced block word is the product of those of its blocks. -/
theorem nrep_wordProd_flatten_mem {L : List (List (Fin τ.rank))}
    (hred : (coxeterSystem τ).IsReduced L.flatten) (Q : Subgroup (adjointGroup τ K))
    (hQn : ∀ ω ∈ L, nrep τ K ((coxeterSystem τ).wordProd ω) ∈ Q) :
    nrep τ K ((coxeterSystem τ).wordProd L.flatten) ∈ Q := by
  induction L with
  | nil =>
    rw [List.flatten_nil, CoxeterSystem.wordProd_nil, nrep_one]
    exact one_mem Q
  | cons ω L ih =>
    rw [List.flatten_cons] at hred ⊢
    rw [CoxeterSystem.wordProd_append, nrep_mul K (length_mul_of_isReduced_append hred)]
    exact mul_mem (hQn ω List.mem_cons_self)
      (ih (isReduced_left_right_of_append hred).2 fun ω' hω' =>
        hQn ω' (List.mem_cons_of_mem _ hω'))

variable [Finite K]

/-- `fixed_mem_of_reduced_blocks` (AxiomMath/CFSG @965a077, `Chevalley/FixedCollection.lean`)
with the stability hypothesis `hQ` replaced by `hQn`: the canonical representatives of the blocks
lie in `Q`. The proof is the upstream one; only the step `y ∈ Q` changes. -/
theorem fixed_mem_of_reduced_blocks_of_nrep_mem (F : adjointGroup τ K ≃* adjointGroup τ K)
    (δ : WeylGroup τ ≃* WeylGroup τ)
    (hFU0 : ∀ u ∈ (nativeData τ K).U, F u ∈ (nativeData τ K).U)
    (hFU : ∀ w, ∀ u ∈ Uminus τ K w, F u ∈ Uminus τ K (δ w))
    (hFn : ∀ w, δ w = w → F (nrep τ K w) = nrep τ K w)
    (L : List (List (Fin τ.rank)))
    (hδL : ∀ ω ∈ L, δ ((coxeterSystem τ).wordProd ω) = (coxeterSystem τ).wordProd ω)
    (hred : (coxeterSystem τ).IsReduced L.flatten) (Q : Subgroup (adjointGroup τ K))
    (hQn : ∀ ω ∈ L, nrep τ K ((coxeterSystem τ).wordProd ω) ∈ Q)
    (hQL : ∀ ω ∈ L, ∀ y ∈ Uminus τ K ((coxeterSystem τ).wordProd ω), F y = y → y ∈ Q) :
    ∀ u ∈ Uminus τ K ((coxeterSystem τ).wordProd L.flatten), F u = u → u ∈ Q := by
  induction L with
  | nil =>
    intro u hu _
    rw [List.flatten_nil, CoxeterSystem.wordProd_nil, Uminus_one, Subgroup.mem_bot] at hu
    rw [hu]
    exact one_mem Q
  | cons ω L ih =>
    intro u hu hFu
    rw [List.flatten_cons] at hred hu
    have hlen := length_mul_of_isReduced_append hred
    rw [CoxeterSystem.wordProd_append] at hu
    obtain ⟨z, hz, y, hy, hy', rfl⟩ := exists_mem_Uminus_mul_conj_mem_Uminus hlen hu
    have hδ' := map_wordProd_flatten δ fun ω' hω' => hδL ω' (List.mem_cons_of_mem _ hω')
    have hFn' := hFn _ hδ'
    have hFz : F z ∈ Uminus τ K ((coxeterSystem τ).wordProd L.flatten) := by
      have := hFU _ z hz
      rwa [hδ'] at this
    have hconj : ∀ x, F (nrep τ K ((coxeterSystem τ).wordProd L.flatten) * x *
        (nrep τ K ((coxeterSystem τ).wordProd L.flatten))⁻¹) =
        nrep τ K ((coxeterSystem τ).wordProd L.flatten) * F x *
          (nrep τ K ((coxeterSystem τ).wordProd L.flatten))⁻¹ := fun x => by
      rw [map_mul, map_mul, map_inv, hFn']
    have hFy : nrep τ K ((coxeterSystem τ).wordProd L.flatten) * F y *
        (nrep τ K ((coxeterSystem τ).wordProd L.flatten))⁻¹ ∈ (nativeData τ K).U := by
      rw [← hconj]
      exact hFU0 _ (nrep_conj_mem_U hy)
    obtain ⟨hz1, hy1⟩ := eq_of_mul_eq_of_mem_Uminus hFz hz hFy (nrep_conj_mem_U hy)
      (by rw [← map_mul, hFu])
    have hzQ : z ∈ Q :=
      ih (fun ω' hω' => hδL ω' (List.mem_cons_of_mem _ hω'))
        (isReduced_left_right_of_append hred).2
        (fun ω' hω' => hQn ω' (List.mem_cons_of_mem _ hω'))
        (fun ω' hω' => hQL ω' (List.mem_cons_of_mem _ hω')) z hz hz1
    have hy'Q := hQL ω List.mem_cons_self _ hy' (by rw [hconj, hy1])
    have hnQ := nrep_wordProd_flatten_mem (isReduced_left_right_of_append hred).2 Q
      (fun ω' hω' => hQn ω' (List.mem_cons_of_mem _ hω'))
    have hyQ : y ∈ Q := by
      set n := nrep τ K ((coxeterSystem τ).wordProd L.flatten)
      have e : y = n⁻¹ * (n * y * n⁻¹) * n := by group
      rw [e]
      exact mul_mem (mul_mem (inv_mem hnQ) hy'Q) hnQ
    exact mul_mem hzQ hyQ

/-- `fixed_mem_U_of_reduced_blocks` with `hQn` in place of the stability hypothesis. -/
theorem fixed_mem_U_of_reduced_blocks_of_nrep_mem (F : adjointGroup τ K ≃* adjointGroup τ K)
    (δ : WeylGroup τ ≃* WeylGroup τ)
    (hFU0 : ∀ u ∈ (nativeData τ K).U, F u ∈ (nativeData τ K).U)
    (hFU : ∀ w, ∀ u ∈ Uminus τ K w, F u ∈ Uminus τ K (δ w))
    (hFn : ∀ w, δ w = w → F (nrep τ K w) = nrep τ K w)
    (L : List (List (Fin τ.rank)))
    (hδL : ∀ ω ∈ L, δ ((coxeterSystem τ).wordProd ω) = (coxeterSystem τ).wordProd ω)
    (hred : (coxeterSystem τ).IsReduced L.flatten)
    (hneg : ∀ α : Root τ, 0 < height α.1 →
      height ((coxeterSystem τ).wordProd L.flatten • α).1 < 0)
    (Q : Subgroup (adjointGroup τ K))
    (hQn : ∀ ω ∈ L, nrep τ K ((coxeterSystem τ).wordProd ω) ∈ Q)
    (hQL : ∀ ω ∈ L, ∀ y ∈ Uminus τ K ((coxeterSystem τ).wordProd ω), F y = y → y ∈ Q) :
    ∀ u ∈ (nativeData τ K).U, F u = u → u ∈ Q := by
  rw [← Uminus_eq_U_of_forall hneg]
  exact fixed_mem_of_reduced_blocks_of_nrep_mem F δ hFU0 hFU hFn L hδL hred Q hQn hQL

end Variant

/-! ### `²F₄(2) = ⟨g₀, g₁, z₁, z₂⟩` -/

section Tits

variable (K : Type) [Field K] [Finite K] [CharP K ReeTag.F4.prime]

/-- `g₀ = titsG0` as an element of `F = ²F₄(2)`. -/
abbrev g0 : reeFixed ReeTag.F4 K 0 := ⟨titsG0 K, titsG0_mem_reeFixed⟩

/-- `g₁ = titsG1` as an element of `F`. -/
abbrev g1 : reeFixed ReeTag.F4 K 0 := ⟨titsG1 K, titsG1_mem_reeFixed⟩

/-- `z₁ = titsZ1` (representative of the block reflection of `{α₀, α₃}`) as an element of `F`. -/
abbrev z1 : reeFixed ReeTag.F4 K 0 := ⟨titsZ1 K, titsZ1_mem_reeFixed⟩

/-- `z₂ = titsZ2` (representative of the block reflection of `{α₁, α₂}`) as an element of `F`. -/
abbrev z2 : reeFixed ReeTag.F4 K 0 := ⟨titsZ2 K, titsZ2_mem_reeFixed⟩

/-- The four generators `{g₀, g₁, z₁, z₂}` of `F`. -/
def titsGens : Set (reeFixed ReeTag.F4 K 0) := {g0 K, g1 K, z1 K, z2 K}

variable {K}

/-- **`²F₄(2) = ⟨g₀, g₁, z₁, z₂⟩`.** -/
theorem closure_titsGens_eq_top (hK : Nat.card K = 2) :
    Subgroup.closure (titsGens K) = ⊤ := by
  set H := Subgroup.closure (titsGens K)
  set Q := H.map (reeFixed ReeTag.F4 K 0).subtype
  have hmemQ : ∀ x ∈ titsGens K, (x : adjointGroup ReeTag.F4.tag K) ∈ Q :=
    fun x hx => ⟨x, Subgroup.subset_closure hx, rfl⟩
  have hg0 : titsG0 K ∈ Q := hmemQ (g0 K) (by simp [titsGens])
  have hg1 : titsG1 K ∈ Q := hmemQ (g1 K) (by simp [titsGens])
  have hz1 : titsZ1 K ∈ Q := hmemQ (z1 K) (by simp [titsGens])
  have hz2 : titsZ2 K ∈ Q := hmemQ (z2 K) (by simp [titsGens])
  set r₀ := ReeTag.F4.reeOrbitWord (0 : Fin 4)
  set r₁ := ReeTag.F4.reeOrbitWord (1 : Fin 4)
  have hL : [r₀, r₁, r₀, r₁, r₀, r₁, r₀, r₁].flatten = ReeTag.F4.longWord := by decide
  have h01 : ∀ ω ∈ [r₀, r₁, r₀, r₁, r₀, r₁, r₀, r₁], ω = r₀ ∨ ω = r₁ := by
    intro ω hω
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hω
    rcases hω with h | h | h | h | h | h | h | h <;> simp [h]
  have hU : ∀ u ∈ (nativeData ReeTag.F4.tag K).U, ReeTag.F4.reeAut K 0 u = u → u ∈ Q :=
    fixed_mem_U_of_reduced_blocks_of_nrep_mem (ReeTag.F4.reeAut K 0) ReeTag.F4.weylPerm
      (fun u hu => reeAut_mem_U 0 hu) (fun w u hu => reeAut_mem_Uminus 0 w hu)
      (fun w hw => by rw [reeAut_nrep, hw]) [r₀, r₁, r₀, r₁, r₀, r₁, r₀, r₁]
      (by
        intro ω hω
        rcases h01 ω hω with rfl | rfl
        · exact (mem_relWeylRee _).1 (reeOrbitWord_mem ReeTag.F4 (0 : Fin 4))
        · exact (mem_relWeylRee _).1 (reeOrbitWord_mem ReeTag.F4 (1 : Fin 4)))
      (by rw [hL]; exact ReeTag.F4.isReduced_longWord)
      (by rw [hL]; exact height_wordProd_smul_neg_of_negCheck ReeTag.F4.negCheck_longWord)
      Q
      (by
        intro ω hω
        rcases h01 ω hω with rfl | rfl
        · exact hz1
        · exact hz2)
      (by
        intro ω hω y hy hF
        rcases h01 ω hω with rfl | rfl
        · rcases eq_one_or_eq_titsG0 hK hy hF with rfl | rfl
          · exact one_mem _
          · exact hg0
        · exact (Subgroup.zpowers_le.2 hg1) (mem_zpowers_titsG1 hK hy hF))
  have hcl : Subgroup.closure ({b | b ∈ (nativeData ReeTag.F4.tag K).B ∧
      b ∈ reeFixed ReeTag.F4 K 0} ∪
      Set.range fun i => nrep ReeTag.F4.tag K (ReeTag.F4.blockElt i)) ≤ Q := by
    rw [Subgroup.closure_le]
    rintro x (⟨hxB, hxF⟩ | ⟨i, rfl⟩)
    · have hxU : (x : adjointGroup ReeTag.F4.tag K) ∈ (nativeData ReeTag.F4.tag K).U :=
        reeBorelPart_le_reeUnipPart_of_card_eq_two hK
          (show (⟨x, hxF⟩ : reeFixed ReeTag.F4 K 0) ∈ reeBorelPart ReeTag.F4 K 0 from hxB)
      exact hU x hxU hxF
    · fin_cases i
      · exact hz1
      · exact hz2
      · exact hz2
      · exact hz1
  rw [eq_top_iff]
  intro g _
  obtain ⟨h, hh, he⟩ := hcl (mem_closure_of_mem_reeFixed g.2)
  rwa [Subtype.ext he] at hh

/-- The ambient form: `⟨g₀, g₁, z₁, z₂⟩ = reeFixed ReeTag.F4 K 0` in the adjoint group. -/
theorem closure_titsElements_eq_reeFixed (hK : Nat.card K = 2) :
    Subgroup.closure ({titsG0 K, titsG1 K, titsZ1 K, titsZ2 K} :
      Set (adjointGroup ReeTag.F4.tag K)) = reeFixed ReeTag.F4 K 0 := by
  have h := congrArg (Subgroup.map (reeFixed ReeTag.F4 K 0).subtype) (closure_titsGens_eq_top hK)
  rw [MonoidHom.map_closure, ← MonoidHom.range_eq_map, Subgroup.range_subtype] at h
  rw [← h]
  congr 1
  simp [titsGens, Set.image_insert_eq, Set.image_singleton]

end Tits

end CDCompact.Tits
