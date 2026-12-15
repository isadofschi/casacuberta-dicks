/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/TwoComponentJoins.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.Components
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OddCore
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelTwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.Quasisimple
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponentSubnormal
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.TwoResidual
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

namespace CFSG.ComponentClassification.TwoComponentJoins

theorem exists_le_of_le_sSup {G : Type*} [Group G] [Finite G]
    (component : Subgroup G) (hcomponent : TwoComponents.IsTwoComponent component)
    (subgroups : Set (Subgroup G))
    (hsubnormal : ∀ subgroup ∈ subgroups, IsSubnormal subgroup ⊤)
    (hle : component ≤ sSup subgroups) : ∃ subgroup ∈ subgroups, component ≤ subgroup := by
  classical
  by_contra hnone
  let quotient := QuotientGroup.mk' (componentClassificationOddCore G)
  let image := component.map quotient
  have hkernel : quotient.ker = componentClassificationOddCore G := QuotientGroup.ker_mk' _
  have hoddKernel : Odd (Nat.card quotient.ker) := by
    rw [hkernel]
    exact OddCore.odd_card G
  have hcentralizes : sSup subgroups ≤ (Subgroup.centralizer (image : Set _)).comap quotient := by
    apply sSup_le
    intro subgroup hmem
    have hnotLe : ¬ component ≤ subgroup := fun hcontained => hnone ⟨subgroup, hmem, hcontained⟩
    have hnotImageLe : ¬ image ≤ subgroup.map quotient := by
      intro himages
      exact hnotLe (TwoComponentSubnormal.le_of_odd_kernel_map_le quotient
        (QuotientGroup.mk'_surjective _) hoddKernel component subgroup hcomponent
          (hsubnormal subgroup hmem) himages)
    have himageSubnormal : IsSubnormal (subgroup.map quotient) ⊤ := by
      have hchain := Components.chain_map quotient (hsubnormal subgroup hmem)
      rwa [Subgroup.map_top_of_surjective quotient (QuotientGroup.mk'_surjective _)] at hchain
    have hcommutes := (LocalComponents.subnormal_contains_or_commutes image (subgroup.map quotient)
      hcomponent.2.1 himageSubnormal).resolve_left hnotImageLe
    rw [Subgroup.commutator_comm] at hcommutes
    exact Subgroup.map_le_iff_le_comap.mp
      (Subgroup.commutator_eq_bot_iff_le_centralizer.mp hcommutes)
  have himageCentralizes : image ≤ Subgroup.centralizer (image : Set _) :=
    Subgroup.map_le_iff_le_comap.mpr (hle.trans hcentralizes)
  have himageCommutator : ⁅image, image⁆ = ⊥ :=
    Subgroup.commutator_eq_bot_iff_le_centralizer.mpr himageCentralizes
  let : Group.IsPerfect image := ⟨hcomponent.2.1.2.2.1⟩
  have himageBot : image = ⊥ := by
    rwa [Subgroup.commutator_eq_self] at himageCommutator
  let : Nontrivial image := Quasisimple.nontrivial hcomponent.2.1.2.2
  exact (image.nontrivial_iff_ne_bot.mp inferInstance) himageBot

theorem component_sets_eq_of_sSup_eq {G : Type*} [Group G] [Finite G]
    (first second : Set (Subgroup G))
    (hfirst : ∀ component ∈ first, TwoComponents.IsTwoComponent component)
    (hsecond : ∀ component ∈ second, TwoComponents.IsTwoComponent component)
    (hjoins : sSup first = sSup second) : first = second := by
  apply Set.Subset.antisymm
  · intro component hmem
    have hle : component ≤ sSup second := by rw [← hjoins]; exact le_sSup hmem
    obtain ⟨containing, hcontaining, hcontained⟩ := exists_le_of_le_sSup component
      (hfirst component hmem) second (fun subgroup hmember => (hsecond subgroup hmember).1) hle
    have heq := TwoComponentSubnormal.eq_of_le component containing
      (hfirst component hmem) (hsecond containing hcontaining) hcontained
    exact heq ▸ hcontaining
  · intro component hmem
    have hle : component ≤ sSup first := by rw [hjoins]; exact le_sSup hmem
    obtain ⟨containing, hcontaining, hcontained⟩ := exists_le_of_le_sSup component
      (hsecond component hmem) first (fun subgroup hmember => (hfirst subgroup hmember).1) hle
    have heq := TwoComponentSubnormal.eq_of_le component containing
      (hsecond component hmem) (hfirst containing hcontaining) hcontained
    exact heq ▸ hcontaining

end CFSG.ComponentClassification.TwoComponentJoins
