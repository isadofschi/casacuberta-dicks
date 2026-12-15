/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/NormalPQuotientNilpotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPGroupSimpleModule
public import CFSG.CharacterTheory.TwoRankLowerBound.PGroupAugmentationNilpotent
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Sheaves.Init

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

attribute [local instance] RestrictScalars.module

theorem field_ofModule_isIrreducible {field group vector : Type*}
    [Field field] [Group group] [AddCommGroup vector]
    [Module (MonoidAlgebra field group) vector]
    [IsSimpleModule (MonoidAlgebra field group) vector] :
    @Representation.IsIrreducible group field (RestrictScalars field (MonoidAlgebra field group) vector)
      _ _ _ (RestrictScalars.module field (MonoidAlgebra field group) vector)
      (Representation.ofModule (k := field) (G := group) vector) := by
  exact (Subrepresentation.submoduleSubrepresentationOrderIso
    (A := field) (G := group) (M := vector)).isSimpleOrder_iff.mp inferInstance

theorem representation_quotient_group_algebra_factor {field group vector : Type*}
    [Field field] [Group group] [AddCommGroup vector] [Module field vector]
    (representation : Representation field group vector)
    (subgroup : Subgroup group) [subgroup.Normal] (hkernel : subgroup ≤ representation.ker) :
    representation.asAlgebraHom =
      (show Representation field (group ⧸ subgroup) vector from
        QuotientGroup.lift subgroup representation hkernel).asAlgebraHom.comp
        (MonoidAlgebra.mapDomainAlgHom field field (QuotientGroup.mk' subgroup)) := by
  apply AlgHom.ext
  intro value
  induction value using MonoidAlgebra.induction_on with
  | of element =>
    change representation.asAlgebraHom (MonoidAlgebra.single element 1) =
      (show Representation field (group ⧸ subgroup) vector from
        QuotientGroup.lift subgroup representation hkernel).asAlgebraHom
        (MonoidAlgebra.mapDomainRingHom field (QuotientGroup.mk' subgroup)
          (MonoidAlgebra.single element 1))
    rw [MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_single,
      Representation.asAlgebraHom_single_one, Representation.asAlgebraHom_single_one]
    exact (QuotientGroup.lift_mk subgroup hkernel element).symm
  | add left right hleft hright =>
    rw [map_add, map_add, hleft, hright]
  | smul scalar value hvalue =>
    rw [map_smul, map_smul, hvalue]

set_option backward.isDefEq.respectTransparency false in
theorem normal_p_quotient_kernel_le_jacobson {field group : Type*}
    [Field field] [Group group] [Finite group] (prime : ℕ) [Fact prime.Prime] [CharP field prime]
    (subgroup : Subgroup group) [subgroup.Normal] (hgroup : IsPGroup prime subgroup) :
    RingHom.ker (MonoidAlgebra.mapDomainRingHom field (QuotientGroup.mk' subgroup)) ≤
      Ring.jacobson (MonoidAlgebra field group) := by
  rw [Ring.jacobson_eq_sInf_isMaximal]
  apply le_sInf
  intro ideal hmaximal
  let : IsSimpleModule (MonoidAlgebra field group) (MonoidAlgebra field group ⧸ ideal) :=
    isSimpleModule_iff_isCoatom.mpr (show ideal.IsMaximal from hmaximal).out
  let : Module field (RestrictScalars field (MonoidAlgebra field group)
      (MonoidAlgebra field group ⧸ ideal)) :=
    RestrictScalars.module field (MonoidAlgebra field group) (MonoidAlgebra field group ⧸ ideal)
  let representation := Representation.ofModule (k := field) (G := group)
    (MonoidAlgebra field group ⧸ ideal)
  let : representation.IsIrreducible := field_ofModule_isIrreducible
  have hkernel : subgroup ≤ representation.ker := by
    intro element hmember
    exact normal_p_subgroup_irreducible_action_trivial prime representation subgroup hgroup
      ⟨element, hmember⟩
  intro value hvalue
  have haction : representation.asAlgebraHom value = 0 := by
    rw [representation_quotient_group_algebra_factor representation subgroup hkernel,
      AlgHom.comp_apply]
    change (show Representation field (group ⧸ subgroup) _ from
      QuotientGroup.lift subgroup representation hkernel).asAlgebraHom
      (MonoidAlgebra.mapDomainRingHom field (QuotientGroup.mk' subgroup) value) = 0
    rw [hvalue, map_zero]
  have hzero := congrArg (fun operator => operator
    ((RestrictScalars.addEquiv field (MonoidAlgebra field group)
      (MonoidAlgebra field group ⧸ ideal)).symm (Submodule.Quotient.mk (1 : MonoidAlgebra field group))))
    haction
  rw [Representation.ofModule_asAlgebraHom_apply_apply, LinearMap.zero_apply] at hzero
  have hquotient := congrArg
    (RestrictScalars.addEquiv field (MonoidAlgebra field group) (MonoidAlgebra field group ⧸ ideal)) hzero
  simp only [AddEquiv.apply_symm_apply, map_zero] at hquotient
  rw [← Submodule.Quotient.mk_smul, smul_eq_mul, mul_one,
    Submodule.Quotient.mk_eq_zero] at hquotient
  exact hquotient

theorem normal_p_quotient_kernel_nilpotent {field group : Type*}
    [Field field] [Group group] [Finite group] (prime : ℕ) [Fact prime.Prime] [CharP field prime]
    (subgroup : Subgroup group) [subgroup.Normal] (hgroup : IsPGroup prime subgroup) :
    IsNilpotent (RingHom.ker (MonoidAlgebra.mapDomainRingHom field (QuotientGroup.mk' subgroup))) := by
  let : IsArtinianRing (MonoidAlgebra field group) := IsArtinianRing.of_finite field _
  obtain ⟨exponent, hpower⟩ := IsSemiprimaryRing.isNilpotent (R := MonoidAlgebra field group)
  refine ⟨exponent, ?_⟩
  apply le_antisymm _ bot_le
  exact (ideal_pow_mono _ _
    (normal_p_quotient_kernel_le_jacobson (field := field) prime subgroup hgroup) exponent).trans
    (by simpa only [hpower, Ideal.zero_eq_bot] using (le_refl (⊥ : Ideal (MonoidAlgebra field group))))

theorem normal_p_quotient_zero_element_nilpotent {field group : Type*}
    [Field field] [Group group] [Finite group] (prime : ℕ) [Fact prime.Prime] [CharP field prime]
    (subgroup : Subgroup group) [subgroup.Normal] (hgroup : IsPGroup prime subgroup)
    (value : MonoidAlgebra field group)
    (hzero : MonoidAlgebra.mapDomainRingHom field (QuotientGroup.mk' subgroup) value = 0) :
    IsNilpotent value := by
  obtain ⟨exponent, hpower⟩ := normal_p_quotient_kernel_nilpotent (field := field) prime subgroup hgroup
  refine ⟨exponent, ?_⟩
  have hmember := Ideal.pow_mem_pow
    (I := RingHom.ker (MonoidAlgebra.mapDomainRingHom field (QuotientGroup.mk' subgroup))) hzero exponent
  rw [hpower, Ideal.zero_eq_bot, Ideal.mem_bot] at hmember
  exact hmember

end CFSG.TwoRankLowerBound.Helpers
