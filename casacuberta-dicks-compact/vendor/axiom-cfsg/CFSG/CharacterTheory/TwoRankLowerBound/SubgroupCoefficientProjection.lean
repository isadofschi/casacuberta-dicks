/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/SubgroupCoefficientProjection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.PGroupInvariantSum
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Std.Tactic.BVDecide.Normalize.Prop

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def subgroupCoefficientProjection {ring group : Type*}
    [CommRing ring] [Group group] [Fintype group] (subgroup : Subgroup group) :
    MonoidAlgebra ring group →ₗ[ring] MonoidAlgebra ring subgroup where
  toFun := fun value => ∑ element : subgroup, MonoidAlgebra.single element (value.coeff element.val)
  map_add' := by
    intro left right
    simp only [MonoidAlgebra.coeff_add, Finsupp.add_apply, MonoidAlgebra.single_add, Finset.sum_add_distrib]
  map_smul' := by
    intro scalar value
    simp only [MonoidAlgebra.coeff_smul_apply, ← MonoidAlgebra.smul_single, Finset.smul_sum,
      RingHom.id_apply]

theorem subgroupCoefficientProjection_coeff {ring group : Type*}
    [CommRing ring] [Group group] [Fintype group] (subgroup : Subgroup group)
    (value : MonoidAlgebra ring group) (element : subgroup) :
    (subgroupCoefficientProjection subgroup value).coeff element = value.coeff element.val := by
  simp only [subgroupCoefficientProjection, LinearMap.coe_mk, AddHom.coe_mk, MonoidAlgebra.coeff_sum,
    Finsupp.finsetSum_apply, MonoidAlgebra.coeff_single, Finsupp.single_apply,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true]

theorem subgroupCoefficientProjection_one {ring group : Type*}
    [CommRing ring] [Group group] [Fintype group] (subgroup : Subgroup group) :
    subgroupCoefficientProjection subgroup (1 : MonoidAlgebra ring group) = 1 := by
  ext element
  rw [subgroupCoefficientProjection_coeff]
  have hequal : (1 : group) = element.val ↔ (1 : subgroup) = element :=
    ⟨fun hequal => Subtype.ext hequal, fun hequal => congrArg Subtype.val hequal⟩
  simp only [MonoidAlgebra.one_def, MonoidAlgebra.coeff_single, Finsupp.single_apply, hequal]

theorem groupAlgebra_coeff_mul_fintype {ring group : Type*}
    [Semiring ring] [Group group] [Fintype group] (left right : MonoidAlgebra ring group) (element : group) :
    (left * right).coeff element = ∑ member : group, left.coeff member * right.coeff (member⁻¹ * element) := by
  rw [MonoidAlgebra.coeff_mul_apply_left]
  exact Finsupp.sum_fintype _ _ (fun _ => zero_mul _)

@[expose] def subgroupConjugationInvariant {ring group : Type*} [CommRing ring] [Group group]
    (subgroup : Subgroup group) (value : MonoidAlgebra ring group) : Prop :=
  ∀ (conjugator : subgroup) (element : group),
    value.coeff (conjugator.val * element * conjugator.val⁻¹) = value.coeff element

theorem prime_centralizer_coefficientProjection_mul {ring group : Type*}
    [CommRing ring] [Group group] [Fintype group]
    (prime : ℕ) [Fact prime.Prime] [CharP ring prime] (subgroup : Subgroup group)
    (hgroup : IsPGroup prime subgroup) (left right : MonoidAlgebra ring group)
    (hleft : subgroupConjugationInvariant subgroup left)
    (hright : subgroupConjugationInvariant subgroup right) :
    subgroupCoefficientProjection (Subgroup.centralizer (subgroup : Set group)) (left * right) =
      subgroupCoefficientProjection (Subgroup.centralizer (subgroup : Set group)) left *
        subgroupCoefficientProjection (Subgroup.centralizer (subgroup : Set group)) right := by
  let : MulAction subgroup group := MulAction.compHom group (MulAut.conj.comp subgroup.subtype)
  have haction : ∀ (conjugator : subgroup) (element : group),
      conjugator • element = conjugator.val * element * conjugator.val⁻¹ := fun _ _ => rfl
  have hfixed : ∀ element : group, element ∈ MulAction.fixedPoints subgroup group ↔
      element ∈ Subgroup.centralizer (subgroup : Set group) := by
    intro element
    rw [MulAction.mem_fixedPoints, Subgroup.mem_centralizer_iff]
    constructor
    · intro hfix member hmember
      have hequal := hfix (⟨member, hmember⟩ : subgroup)
      rw [haction] at hequal
      calc
        _ = (member * element * member⁻¹) * member := by group
        _ = _ := by rw [hequal]
    · intro hcommute member
      rw [haction, hcommute member.val member.property]
      group
  ext element
  rw [subgroupCoefficientProjection_coeff, groupAlgebra_coeff_mul_fintype,
    groupAlgebra_coeff_mul_fintype]
  simp only [subgroupCoefficientProjection_coeff, Subgroup.coe_mul, Subgroup.coe_inv]
  have hinvariant : ∀ (conjugator : subgroup) (member : group),
      left.coeff (conjugator • member) * right.coeff ((conjugator • member)⁻¹ * element.val) =
        left.coeff member * right.coeff (member⁻¹ * element.val) := by
    intro conjugator member
    rw [haction, hleft]
    have hcommute := Subgroup.mem_centralizer_iff.mp element.property conjugator.val conjugator.property
    have hequal : (conjugator.val * member * conjugator.val⁻¹)⁻¹ * element.val =
        conjugator.val * (member⁻¹ * element.val) * conjugator.val⁻¹ := by
      calc
        _ = conjugator.val * member⁻¹ * (conjugator.val⁻¹ * element.val) := by group
        _ = conjugator.val * member⁻¹ * (element.val * conjugator.val⁻¹) := by
          rw [(show Commute conjugator.val element.val from hcommute).inv_left.eq]
        _ = _ := by group
    rw [hequal, hright]
  rw [p_group_invariant_sum_fixedPoints prime hgroup _ hinvariant]
  simp only [hfixed]
  rw [← Finset.sum_filter]
  apply Finset.sum_subtype
  intro member
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]

end CFSG.TwoRankLowerBound.Helpers
