/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Stage2
import CDCompact.OS.Chain.NerveStage
import CDCompact.OS.S1.Prop18D1

/-!
# Ingredients of the induction for [OS02, Prop. 1.8]

* `AllStab K Q`: every cell of `K` has a stabilizer satisfying `Q`. It is preserved by attaching
  edges or `2`-cells of type `G/H` when `Q` holds for the conjugates of `H`
  (`allStab_attachEdges`, `allStab_attachCells`).
* `graphLike_perm`: combinatorial complexes have graph-like `1`-skeleta.
* `base`: the complex of maximal members (no edges), with `K^M` exact for maximal `M`, vertex
  stabilizers maximal, and an `H`-fixed vertex for every `H ∈ F` (`exists_base`).
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

namespace CDCompact.OSChain

variable {G : Type} [Group G]

/-- Every cell of `K` has a stabilizer satisfying `Q`. -/
def AllStab (K : CombComplex G) (Q : Subgroup G → Prop) : Prop :=
  ∀ n (s : K.perm.S (n + 2)), Q (@stabilizer G (K.perm.S (n + 2)) _ (K.perm.mulAction (n + 2)) s)

section Attach

variable (K : CombComplex G) (H : Subgroup G) {Q : Subgroup G → Prop}
  (hQ : ∀ g : G, Q (H.map (MulAut.conj g).toMonoidHom))

include hQ in
/-- Attaching edges of type `G/H` preserves `AllStab`. -/
theorem allStab_attachEdges (ι : Type) (a b : ι → K.V) (ha : ∀ i, ∀ h ∈ H, h • a i = a i)
    (hb : ∀ i, ∀ h ∈ H, h • b i = b i) (hK : AllStab K Q) :
    AllStab (attachEdges K H ι a b ha hb) Q := by
  intro n s
  rcases n with _ | _ | n
  · exact hK 0 s
  · rcases s with e | x
    · have := hK 1 e
      rwa [show stabilizer G (Sum.inl e : (attachEdges K H ι a b ha hb).perm.S (0 + 1 + 2)) =
        stabilizer G e from MulAction.stabilizer_inl e]
    · rw [show stabilizer G (Sum.inr x : (attachEdges K H ι a b ha hb).perm.S (0 + 1 + 2)) =
        H.map (MulAut.conj x.1.out).toMonoidHom from attachEdges_stabilizer K H ι x]
      exact hQ _
  · rcases n with _ | n
    · exact hK 2 s
    · exact PEmpty.elim s

include hQ in
/-- Attaching `2`-cells of type `G/H` preserves `AllStab`. -/
theorem allStab_attachCells (κ : Type) (bs : κ → K.V) (γ : κ → List (K.E × Bool))
    (hbs : ∀ j, ∀ h ∈ H, h • bs j = bs j) (hγ : ∀ j, ∀ p ∈ γ j, ∀ h ∈ H, h • p.1 = p.1)
    (hw : ∀ j, IsWalk K.src K.tgt (bs j) (γ j))
    (hcl : ∀ j, walkEnd K.src K.tgt (bs j) (γ j) = bs j) (hK : AllStab K Q) :
    AllStab (attachCells K H κ bs γ hbs hγ hw hcl) Q := by
  intro n s
  rcases n with _ | _ | _ | n
  · exact hK 0 s
  · exact hK 1 s
  · rcases s with σ | x
    · have := hK 2 σ
      rwa [show stabilizer G (Sum.inl σ : (attachCells K H κ bs γ hbs hγ hw hcl).perm.S (0 + 1 + 1 + 2)) =
        stabilizer G σ from MulAction.stabilizer_inl σ]
    · rw [show stabilizer G (Sum.inr x : (attachCells K H κ bs γ hbs hγ hw hcl).perm.S (0 + 1 + 1 + 2)) =
        H.map (MulAut.conj x.1.out).toMonoidHom from attachCells_stabilizer K H κ x]
      exact hQ _
  · exact PEmpty.elim s

end Attach

/-- Combinatorial complexes have graph-like `1`-skeleta. -/
theorem graphLike_perm (K : CombComplex G) : K.perm.GraphLike := fun e =>
  ⟨K.src e, K.tgt e, by
    show Tree.bd K.src K.tgt (single e 1) = _
    rw [Tree.bd_single, one_smul]⟩

/-! ### The base complex -/

section Base

variable [Finite G] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)

/-- The maximal members. -/
def Fmax (F : Set (Subgroup G)) : Set (Subgroup G) := {M | IsMaxIn F M}

include hF in
lemma good_base : P18.Good F F (Fmax F) ∅ where
  inv _ _ h := h.elim
  cl _ h := h.elim
  stab _ h := h.elim
  stab₀ _ h := h.elim
  tree K hK := by
    classical
    have hFix : P18.FixV F K = {K} := by
      ext v
      rw [P18.mem_FixV_iff (hF := hF), mem_singleton_iff]
      constructor
      · rintro ⟨hv, hKv⟩; exact (hK.2 v hv.1 hKv)
      · rintro rfl; exact ⟨hK, le_rfl⟩
    have hFE : Prop18.FixE (∅ : Set (Prop18.Ed G)) K = ∅ :=
      eq_empty_of_forall_notMem fun _ h => h.1
    rw [hFix, hFE]
    refine ⟨singleton_nonempty K, fun c hc _ => ?_, fun z hz hz0 => ?_⟩
    · rw [supported_empty] at hc; exact (Submodule.mem_bot ℤ).mp hc
    · refine ⟨0, zero_mem _, ?_⟩
      have : z = single K (z K) := by
        ext v
        by_cases hv : v = K
        · subst hv; simp
        · rw [Finsupp.single_apply, if_neg (Ne.symm hv)]
          exact Finsupp.notMem_support_iff.mp fun h => hv ((mem_supported ℤ z).mp hz h)
      rw [this, Tree.aug_single] at hz0
      rw [map_zero, this, hz0, single_zero]

/-- **The base complex**: the maximal members, no edges. -/
noncomputable abbrev base : CombComplex G := P18.toComb hF (good_base hF)

theorem exists_base : Finite (base hF).V ∧ Finite (base hF).E ∧ Finite (base hF).F ∧
    (∀ M, IsMaxIn F M → (base hF).perm.FixExact (M : Set G)) ∧
    AllStab (base hF) (fun L => IsMaxIn F L) ∧
    (∀ H ∈ F, ∃ v : (base hF).V, ∀ h ∈ H, h • v = v) := by
  refine ⟨Subtype.finite, Subtype.finite, inferInstanceAs (Finite PEmpty), fun M hM => ?_,
    fun n s => ?_, fun H hH => ?_⟩
  · exact P18.toComb_fixExact hF (good_base hF) ((good_base hF).tree M hM)
  · rcases n with _ | _ | n
    · obtain ⟨v, hv⟩ := s
      show IsMaxIn F (@MulAction.stabilizer G (base hF).V _ (base hF).actV ⟨v, hv⟩)
      rw [P18.stabilizer_toComb_V hF (good_base hF) ⟨v, hv⟩]
      exact hv
    · exact (s.2 : s.1 ∈ (∅ : Set (Prop18.Ed G))).elim
    · rcases n with _ | n
      · exact (s : PEmpty).elim
      · exact (s : PEmpty).elim
  · obtain ⟨M, hM, hHM⟩ := P18.exists_isMaxIn (F := F) hH
    refine ⟨⟨M, hM⟩, fun h hh => Subtype.ext ?_⟩
    exact (P18.smul_eq_iff_mem hF hM).mpr (hHM hh)

end Base

end CDCompact.OSChain
