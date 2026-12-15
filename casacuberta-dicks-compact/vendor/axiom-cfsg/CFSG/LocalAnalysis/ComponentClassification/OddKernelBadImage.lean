/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/OddKernelBadImage.lean`.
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
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelTwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.Quasisimple
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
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

namespace CFSG.ComponentClassification.OddKernelBadImage

theorem lower_image {G H : Type*} [Group G] [Finite G] [Group H] [Finite H]
    (quotient : G →* H) (hsurjective : Function.Surjective quotient)
    (hoddKernel : Odd (Nat.card quotient.ker)) :
    TwoComponents.badSubgroup H ≤ (TwoComponents.badSubgroup G).map quotient := by
  apply sSup_le
  intro component hbad
  obtain ⟨lift, hlift, hmap⟩ := OddKernelTwoComponents.exists_lift quotient hsurjective
    hoddKernel component hbad.1
  have hnotQuasisimple : ¬ IsQuasisimple lift := by
    intro hquasisimple
    have hnotKilled : ¬ lift ≤ quotient.ker := by
      intro hcontained
      have hbot : lift.map quotient = ⊥ := (Subgroup.map_eq_bot_iff _).mpr hcontained
      rw [hmap] at hbot
      let : Nontrivial component := TwoComponents.nontrivial hbad.1
      exact (component.nontrivial_iff_ne_bot.mp inferInstance) hbot
    have himage := LocalComponents.image ⟨le_top, hlift.1, hquasisimple⟩
      quotient hsurjective hnotKilled
    rw [hmap] at himage
    exact hbad.2 himage.2.2
  rw [← hmap]
  exact Subgroup.map_mono (le_sSup ⟨hlift, hnotQuasisimple⟩)

end CFSG.ComponentClassification.OddKernelBadImage
