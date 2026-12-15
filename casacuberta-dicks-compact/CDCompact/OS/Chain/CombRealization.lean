/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Main
import CDCompact.OS.Chain.Realize

/-!
# Realization of combinatorial complexes is proved

For a combinatorial `G`-2-complex `K` of any cardinality, the realization `|K.tri|` of its
equivariant triangulation (`Shared/AlgebraicTopology/CombComplex/Realization/`) realizes `K` in the
sense of `OSChain.RealizesGen`, and in the sense of `OSChain.Realizes` when `K` is finite:
* `isFCx_of_perm`: isotropy of `|K.tri|` is isotropy of `K`;
* `hUniv_cellC`: fixed parts are exact iff those of `K.perm` are (`fixExact_iff_TT`,
  `exactOn_TT_iff_KK`, `fixExact_iff_KK`);
* `realizesGen` (any `K`), `realizes` (finite `K`).

**`OSChain.combRealizationGen`**, **`OSChain.combRealization`**, hence `OSChain.osCor110Chain`
([OS02, Cor. 1.10]) and its converse direction `inU_of_nerve`.
-/

open Set Finsupp TauCeti Topology.RelCWComplex CDCompact.Comb.Realization CDCompact.Smith

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G}

open TV

/-! ### Isotropy -/

/-- **Isotropy of `|K.tri|` is isotropy of `K`.** -/
theorem isFCx_of_perm {F : Set (Subgroup G)} (h : K.perm.IsFCx F) : (cellC (K := K)).IsFCx F := by
  intro n s
  obtain ⟨κ, hκ⟩ := exists_carrier
    (s : AbstractSimplicialComplex.RealizationCell K.tri n).1.2
  letI := (cellC (K := K)).mulAction (n + 2)
  have key : ∀ g : G, g ∈ MulAction.stabilizer G s ↔ FixK K g κ := fun g => by
    rw [MulAction.mem_stabilizer_iff, ← hκ]
    exact cell_fixed_iff g s
  rcases κ with x | e | σ
  · convert h 0 x using 1
    ext g; rw [key]; exact (MulAction.mem_stabilizer_iff).symm
  · convert h 1 e using 1
    ext g; rw [key]; exact (MulAction.mem_stabilizer_iff).symm
  · convert h 2 σ using 1
    ext g; rw [key]; exact (MulAction.mem_stabilizer_iff).symm

/-! ### The realization -/

/-- **H-universality transfers from `K.perm` to `|K.tri|`** (any cardinality). -/
theorem hUniv_cellC {F : Set (Subgroup G)} (hU : K.perm.HUniv F) : (cellC (K := K)).HUniv F :=
  ⟨isFCx_of_perm hU.1, fun H hH => (fixExact_iff_TT (H : Set G)).mpr
    ((exactOn_TT_iff_KK _).mpr ((fixExact_iff_KK K (H : Set G)).mp (hU.2 H hH)))⟩

/-- **Every combinatorial `G`-2-complex is realized**, any cardinality. -/
theorem realizesGen : OSChain.RealizesGen K :=
  ⟨K.RX, inferInstance, inferInstance, K.RC, K.instCW, inferInstance, isAdmissible,
    charEquivariant, dimLE_RC, fun _ hU => hUniv_cellC hU⟩

/-- **Every finite combinatorial `G`-2-complex is realized.** -/
theorem realizes [Finite K.V] [Finite K.E] [Finite K.F] : OSChain.Realizes K :=
  ⟨K.RX, inferInstance, inferInstance, K.RC, K.instCW, inferInstance, isAdmissible,
    charEquivariant, dimLE_RC, fun _ => inferInstance, fun _ hU => hUniv_cellC hU⟩

end CDCompact.Comb.CombComplex

namespace CDCompact.OSChain

/-- **Realization of combinatorial `G`-complexes, any cardinality** (`RealizesGen`): realize
the equivariant triangulation. -/
theorem combRealizationGen :
    ∀ (G : Type) [Group G] (K : Comb.CombComplex G), RealizesGen K :=
  fun _ _ K => Comb.CombComplex.realizesGen (K := K)

/-- **Realization of combinatorial `G`-complexes**.
Every finite combinatorial `G`-`2`-complex `K` is realized (`Realizes`): by a finite
`2`-dimensional admissible `G`-CW complex with equivariant characteristic maps whose cellular chain
complex inherits H-universality from `K.perm`. Proved: realize the equivariant
triangulation. -/
theorem combRealization :
    ∀ (G : Type) [Group G] (K : Comb.CombComplex G), Finite K.V → Finite K.E → Finite K.F →
      Realizes K := by
  intro G _ K hV hE hF
  exact Comb.CombComplex.realizes (K := K)

/-- **[OS02, Cor. 1.10], chain-level form**: homological dimension of
nerves is measured on order chains (`NerveHomDimLE`) instead of `posetRealization`.

**[OS02, Cor. 1.10] (chain-level nerve form), both directions**: the forward direction is
`osCor110Chain_forward`; the backward direction builds a combinatorial model
(`osCor110Comb_backward`, from [OS02, Prop. 1.8]; [OS02, Prop. 1.7] is `OSChain.osProp17Chain`) and
realizes it (`combRealization`). -/
theorem osCor110Chain :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      (InU G F ↔ ∀ H ∈ F, NerveHomDimLE (famAbove F H) 1) ∧
      (InU G F ↔ ∀ 𝓗 : Set (Subgroup G), NerveHomDimLE (famGe F 𝓗) 1) := by
  intro G _ _ F hF
  have hb : (∀ H ∈ F, NerveHomDimLE (famAbove F H) 1) → InU G F := fun hN => by
    obtain ⟨K, hV, hE, hFc, hU⟩ := osCor110Comb_backward hF fun H hH _ => hN H hH
    obtain ⟨X, _, _, C, _, _, hadm, hc, hdim, -, hH⟩ := combRealization G K hV hE hFc
    exact ⟨X, inferInstance, inferInstance, C, inferInstance, inferInstance, hadm, hdim,
      isHUniversal_of_cellPerm hc (hH F hU)⟩
  refine ⟨⟨fun hU => (osCor110Chain_forward hF hU).1, hb⟩,
    ⟨fun hU => (osCor110Chain_forward hF hU).2, fun h => hb fun H _ => ?_⟩⟩
  rw [famAbove_eq_famGe]
  exact h _

/-- **The converse of [OS02, Cor. 1.10], topological form**: if every `famAbove F H` has nerve
homology dimension `≤ 1`, then `F` is realized by an `H`-universal complex (`osCor110Chain`). -/
theorem inU_of_nerve {G : Type} [Group G] [Finite G] {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (hN : ∀ H ∈ F, NerveHomDimLE (famAbove F H) 1) : InU G F :=
  (osCor110Chain G F hF).1.2 hN

end CDCompact.OSChain
