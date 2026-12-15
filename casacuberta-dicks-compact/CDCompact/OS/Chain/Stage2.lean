/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Freeness
import CDCompact.OS.Chain.StepD2Main
import CDCompact.OS.S1.Prop17Kunneth
import CDCompact.Shared.GroupTheory.Subgroup.ConjAction

/-!
# A full `d = 2` stage of [OS02, Prop. 1.8]

`stage2`: let `K` be a finite combinatorial `(G, F)`-complex (`F` separating, `H ∈ F`) such that:
* the fixed parts `K^L` are exact for all `L ∈ F` with `L > H`;
* there is an `H`-fixed vertex `v₀`;
* `K^H` has no `2`-cycles and torsion-free `H_1`.

Then, given [OS02, Prop. 1.7] (`osProp17Chain`), attaching connecting edges, loops and `2`-cells,
all of type `G/H`, gives a complex whose `H`-fixed part is exact.

Auxiliary lemmas:
* `connect_fixExact_of_lt`, `connect_isFCx`: the connecting step keeps the exact fixed parts above
  `H` and the isotropy in `F`;
* `stablyFree_connect`: [OS02, Prop. 1.7] applied to the Weyl complex of the connected complex.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

variable (K : CombComplex G) (H : Subgroup G) (v₀ : K.V) (hv : ∀ h ∈ H, h • v₀ = v₀)

instance [Finite K.V] : Finite (FixVert K H) := Subtype.finite

lemma connect_fixExact_of_lt {L : Subgroup G} (hHL : H < L) :
    (attachConnect K H v₀ hv).perm.FixExact (L : Set G) ↔ K.perm.FixExact (L : Set G) :=
  attachEdges_fixExact_iff_of_not_le K H (FixVert K H) _ _ _ _ L
    (Subgroup.not_le_conjugateBy_of_lt hHL)

lemma connect_isFCx {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hH : H ∈ F)
    (hK : K.perm.IsFCx F) : (attachConnect K H v₀ hv).perm.IsFCx F := by
  intro n s
  rcases n with _ | _ | n
  · exact hK 0 s
  · rcases s with e | x
    · have heq : stabilizer G (Sum.inl e : (attachConnect K H v₀ hv).perm.S (0 + 1 + 2)) =
          stabilizer G e := by
        ext g; rw [mem_stabilizer_iff, mem_stabilizer_iff]
        exact ⟨fun h => Sum.inl_injective h, fun h => congrArg Sum.inl h⟩
      rw [heq]; exact hK 1 e
    · have heq : stabilizer G (Sum.inr x : (attachConnect K H v₀ hv).perm.S (0 + 1 + 2)) =
          H.map (MulAut.conj x.1.out).toMonoidHom := by
        ext g; rw [mem_stabilizer_iff]
        exact ⟨fun h => (cosetCell_smul_eq_iff x g).mp (Sum.inr_injective h),
          fun h => congrArg Sum.inr ((cosetCell_smul_eq_iff x g).mpr h)⟩
      rw [heq]; exact hF.conj_mem H hH _
  · rcases n with _ | n
    · exact hK 2 s
    · exact PEmpty.elim s

/-- **[OS02, Prop. 1.7] for the connected complex.** -/
theorem stablyFree_connect [Finite K.V] [Finite K.E] [Finite K.F]
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hH : H ∈ F) (hK : K.perm.IsFCx F)
    (hex : ∀ L ∈ F, H < L → K.perm.FixExact (L : Set G))
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    (htf : TorsionFreeFix K.perm H) :
    Module.IsStablyFree (MonoidAlgebra ℤ (WH H))
      (HomC ((attachConnect K H v₀ hv).perm.weyl H).dG 3) := by
  set K' := attachConnect K H v₀ hv
  haveI : Finite K'.E := finite_attachEdges_E K H (FixVert K H) _ _ _ _
  have hfin : K'.perm.IsFin := CombComplex.perm_isFin K'
  have hK' : K'.perm.IsFCx F := connect_isFCx K H v₀ hv hF hH hK
  have hex' : ∀ L ∈ F, H < L → K'.perm.FixExact (L : Set G) := fun L hL hHL =>
    (connect_fixExact_of_lt K H v₀ hv hHL).mpr (hex L hL hHL)
  have hconc : ∀ j, j ≠ 1 + 1 →
      ExactAt (C := fun n => (K'.perm.weyl H).S n →₀ ℤ) (K'.perm.weyl H).d (fun _ => ⊤) j := by
    intro j hj
    rw [weyl_exactAt_iff]
    rcases j with _ | _ | _ | j
    · exact exactAt0_of_fixedVertex K' H hv
    · exact exactAt1_of_paths (paths_connect K H v₀ hv)
    · exact absurd rfl hj
    · rcases j with _ | j
      · exact exactAt3_edges K H (FixVert K H) _ _ _ _ h3
      · exact exactAt_of_ge_four K' _ (by omega)
  have hfree : Module.Free ℤ (HomC (K'.perm.weyl H).dG (1 + 2)) :=
    free_homC_of_torsionFreeFix hfin
      (torsionFreeFix_edges K H (FixVert K H) _ _ _ _ htf)
  exact osProp17Chain (WH H) (K'.perm.weyl H) (weyl_isAug (CombComplex.perm_isAug K') H)
    (weyl_isFin hfin H) 5 (weyl_bounded (CombComplex.perm_bounded K') H)
    (fun P hP => weyl_fix_exact_or_empty hF hK' hex' P hP)
    (fun p _ P hp hP => weyl_fix_pGroup hF hH hex' p P hp hP) 1 le_rfl hconc hfree

/-- **A full `d = 2` stage.** -/
theorem stage2 [Finite K.V] [Finite K.E] [Finite K.F]
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hH : H ∈ F) (hK : K.perm.IsFCx F)
    (hex : ∀ L ∈ F, H < L → K.perm.FixExact (L : Set G))
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    (htf : TorsionFreeFix K.perm H) :
    ∃ (a : ℕ) (κ : Type) (_ : Finite κ)
      (γ : κ → List ((attachLoops (attachConnect K H v₀ hv) H a v₀ hv).E × Bool))
      (hγ : ∀ t, ∀ p ∈ γ t, ∀ h ∈ H, h • p.1 = p.1)
      (hw : ∀ t, IsWalk (attachLoops (attachConnect K H v₀ hv) H a v₀ hv).src
        (attachLoops (attachConnect K H v₀ hv) H a v₀ hv).tgt v₀ (γ t))
      (hcl : ∀ t, walkEnd (attachLoops (attachConnect K H v₀ hv) H a v₀ hv).src
        (attachLoops (attachConnect K H v₀ hv) H a v₀ hv).tgt v₀ (γ t) = v₀),
      (attachCells (attachLoops (attachConnect K H v₀ hv) H a v₀ hv) H κ (fun _ => v₀) γ
        (fun _ => hv) hγ hw hcl).perm.FixExact (H : Set G) := by
  set K' := attachConnect K H v₀ hv
  haveI : Finite K'.E := finite_attachEdges_E K H (FixVert K H) _ _ _ _
  haveI := stablyFree_connect K H v₀ hv hF hH hK hex h3 htf
  haveI := finite_weyl_homC (CombComplex.perm_isFin K') H 3
  exact step2_fixExact K' H v₀ hv (connPath K H v₀ hv) (paths_connect K H v₀ hv)
    (exactAt3_edges K H (FixVert K H) _ _ _ _ h3)

end CDCompact.OSChain
