/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/TwoActionInvariantSylow.lean`.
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
public import CFSG.LocalAnalysis.ComponentClassification.CommutingComponentFamily
public import CFSG.LocalAnalysis.ComponentClassification.CoprimeInvariantSylow
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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

namespace CFSG.ComponentClassification.TwoActionInvariantSylow

theorem exists_invariant {Acting Ambient : Type*} [Group Acting] [Group Ambient] [Finite Ambient]
    (htwo : IsPGroup 2 Acting) (homomorphism : Acting →* MulAut Ambient) :
    ∃ sylow : Sylow 2 Ambient, ∀ actor : Acting,
      (sylow : Subgroup Ambient).map (homomorphism actor).toMonoidHom = sylow := by
  let := CoprimeInvariantSylow.action 2 homomorphism
  have hnot : ¬ 2 ∣ Nat.card (Sylow 2 Ambient) := by
    have hmod := card_sylow_modEq_one 2 Ambient
    intro hdivides
    have hzero := Nat.mod_eq_zero_of_dvd hdivides
    change Nat.card (Sylow 2 Ambient) % 2 = 1 % 2 at hmod
    omega
  obtain ⟨fixed, hfixed⟩ := htwo.nonempty_fixed_point_of_prime_not_dvd_card (Sylow 2 Ambient) hnot
  refine ⟨fixed, fun actor => ?_⟩
  have heq := MulAction.mem_fixedPoints.mp hfixed actor
  have hsubgroup := congrArg (fun sylow : Sylow 2 Ambient => (sylow : Subgroup Ambient)) heq
  exact (CoprimeInvariantSylow.image_subgroup 2 (homomorphism actor) fixed).symm.trans hsubgroup

theorem subgroup {G : Type*} [Group G] [Finite G] (ambient acting : Subgroup G)
    (htwo : IsPGroup 2 acting) (hnormalizes : acting ≤ Subgroup.normalizer (ambient : Set G)) :
    ∃ sylow : Sylow 2 ambient,
      acting ≤ Subgroup.normalizer ((((sylow : Subgroup ambient).map ambient.subtype : Subgroup G) : Set G)) := by
  let action := ambient.normalizerMonoidHom.comp (Subgroup.inclusion hnormalizes)
  obtain ⟨sylow, hinvariant⟩ := exists_invariant htwo action
  refine ⟨sylow, ?_⟩
  intro actor hactor
  apply (CommutingComponentFamily.normalizer_iff_conjugate_eq _ actor).mpr
  have hmap := congrArg (Subgroup.map ambient.subtype) (hinvariant (⟨actor, hactor⟩ : acting))
  rw [Subgroup.map_map]
  rw [Subgroup.map_map] at hmap
  convert hmap using 1
  congr 1

end CFSG.ComponentClassification.TwoActionInvariantSylow
