/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.SubModel
import CDCompact.Shared.AlgebraicTopology.CombComplex.Connectivity

/-!
# models of (non-invariant) subcomplexes with the trivial group

* `EqCW.trivial C : EqCW PUnit C`: the trivial action (Mathlib's global `MulAction PUnit _`).
* `walkChain_sub`: for **any** subcomplex `E ⊆ C` (not necessarily invariant), any equivariant
  structure `QE` on `E` (e.g. `EqCW.trivial E`) and any `Q : EqCW G C`, the attaching walk chains of
  the model of `E` push forward to those of the model of `C`. Both are `chainΨ` of the attaching
  loop (`walkChain_sec`), and `chainΨ` is natural for subcomplexes (`chainΨ_incl`). This
  generalizes `walkChain_ME`.
* `d3_sub`: `∂₂` of the model of `C` restricted to chains supported in `E` is `∂₂` of the model
  of `E`, pushed forward.
* `d3_injOn_sub`: if `H₂(M QE) = 0` then `(M Q).d 3` is injective on chains supported in `E`.
-/

open Set Topology Topology.RelCWComplex CategoryTheory Finsupp
open CDCompact.Bridge CDCompact.Bridge.Graph CDCompact.Bridge.Model CDCompact.Comb.CombComplex

noncomputable section

namespace CDCompact.Bridge

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- **The trivial equivariant structure** on a CW complex. -/
def EqCW.trivial (C : Set X) [CWComplex C] : EqCW PUnit C where
  act _ := inferInstance
  cont _ := continuous_id
  smul_map _ _ _ _ _ := rfl

variable {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C] (Q : EqCW G C)
  (E : CWComplex.Subcomplex C) {H : Type} [Group H] [MulAction H (E : Set X)]
  (QE : EqCW H (E : Set X))

/-- **Attaching walks of the model of a subcomplex**: same chains as in the model of `C`. The
subcomplex need not be invariant, and the groups are unrelated. -/
theorem walkChain_sub (f : (M QE).F) :
    mapDomain Subtype.val (CDCompact.Comb.walkChain ((M QE).walk f)) =
      CDCompact.Comb.walkChain ((M Q).walk f.1) := by
  have hE' := walkChain_sec QE f
  have hC := walkChain_sec Q f.1
  change mapDomain Subtype.val (CDCompact.Comb.walkChain (sec QE f).2) =
    CDCompact.Comb.walkChain (sec Q f.1).2
  rw [hE', hC]
  have hsq := Functor.congr_hom (chainΨ_incl E)
    (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))
  rw [Functor.comp_map, Functor.comp_map] at hsq
  have hpt := map_eq_of_pointwise' (chainΨ C)
    ((αpath f).map (incY E).continuous) (αpath f.1) (fun _ => rfl)
  have e1 : (FundamentalGroupoid.map (incY E)).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f))) =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk ((αpath f).map (incY E).continuous)) :=
    rfl
  have A1 : ((chainΨ C).map ((FundamentalGroupoid.map (incY E)).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))) :
        Multiplicative (cell C 1 →₀ ℤ)) =
      ((pushF E).map ((chainΨ (E : Set X)).map
        (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (αpath f)))) :
          Multiplicative (cell C 1 →₀ ℤ)) := hsq.trans (single_conj _ _ _)
  have A2 := hpt.trans (single_conj _ _ _)
  rw [e1] at A1
  exact congrArg Multiplicative.toAdd (A1.symm.trans A2)

/-- **`∂₂` commutes with the inclusion of a subcomplex.** -/
theorem d3_sub (x : (M QE).F →₀ ℤ) :
    (M Q).d 3 (mapDomain (Subtype.val : (M QE).F → (M Q).F) x) =
      mapDomain (Subtype.val : (M QE).E → (M Q).E) ((M QE).d 3 x) := by
  have key : (M Q).d 3 ∘ₗ Finsupp.lmapDomain ℤ ℤ (Subtype.val : (M QE).F → (M Q).F) =
      Finsupp.lmapDomain ℤ ℤ (Subtype.val : (M QE).E → (M Q).E) ∘ₗ (M QE).d 3 := by
    refine Finsupp.lhom_ext fun σ c => ?_
    change (M Q).d 3 (mapDomain Subtype.val (single σ c)) =
      mapDomain Subtype.val ((M QE).d 3 (single σ c))
    erw [mapDomain_single]
    refine (d_three_single (M Q) σ.1 c).trans ?_
    erw [d_three_single, mapDomain_smul, walkChain_sub Q E QE]
    rfl
  exact LinearMap.congr_fun key x

/-- If the model of the subcomplex `E` has `H₂ = 0`, then `∂₂` of the model of `C` is
injective on `2`-chains supported in `E`. -/
theorem d3_injOn_sub (h2 : CDCompact.Comb.H2Zero (M QE)) :
    Set.InjOn ((M Q).d 3) (supported ℤ ℤ (E.I 2 : Set (cell C 2)) : Set (cell C 2 →₀ ℤ)) := by
  have hsupp : ∀ z ∈ supported ℤ ℤ (E.I 2 : Set (cell C 2)),
      ∃ z' : (M QE).F →₀ ℤ, mapDomain (Subtype.val : (M QE).F → (M Q).F) z' = z := by
    intro z hz
    obtain ⟨z', hz'⟩ := (mem_range_mapDomain_iff (M := ℤ)
      (f := (Subtype.val : (M QE).F → (M Q).F)) Subtype.val_injective z).mpr (fun b hb => by
        rw [mem_supported'] at hz
        exact hz b fun hb' => hb ⟨⟨b, hb'⟩, rfl⟩)
    exact ⟨z', hz'⟩
  intro z₁ hz₁ z₂ hz₂ heq
  obtain ⟨z₁', rfl⟩ := hsupp z₁ hz₁
  obtain ⟨z₂', rfl⟩ := hsupp z₂ hz₂
  have heq' := (d3_sub Q E QE z₁').symm.trans (heq.trans (d3_sub Q E QE z₂'))
  have := h2 (mapDomain_injective Subtype.val_injective heq')
  rw [this]

/-- The model of a subcomplex with the trivial group. -/
abbrev MSub (E : CWComplex.Subcomplex C) : CDCompact.Comb.CombComplex PUnit :=
  M (EqCW.trivial (E : Set X))

/-- The trivial-group form. -/
theorem d3_injOn_sub_trivial (h2 : CDCompact.Comb.H2Zero (MSub E)) :
    Set.InjOn ((M Q).d 3) (supported ℤ ℤ (E.I 2 : Set (cell C 2)) : Set (cell C 2 →₀ ℤ)) :=
  d3_injOn_sub Q E (EqCW.trivial (E : Set X)) h2

end CDCompact.Bridge
