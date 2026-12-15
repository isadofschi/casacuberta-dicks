/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/OrbitModuleEquiv.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.OrbitCoefficientEquiv
public import CFSG.CharacterTheory.TwoRankLowerBound.QuotientOrbitScalarTrace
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
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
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
public import Std.Tactic.BVDecide.Normalize.Prop

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

noncomputable def orbitPermutationModuleEquiv {ring group points : Type*} [CommRing ring]
    [CommGroup group] [MulAction group points] [Fintype (MulAction.orbitRel.Quotient group points)] :
    letI : ∀ orbit : MulAction.orbitRel.Quotient group points,
        Module (MonoidAlgebra ring group) (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out)) :=
      fun orbit => Module.compHom (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out))
        (MonoidAlgebra.mapDomainRingHom ring (QuotientGroup.mk' (MulAction.stabilizer group orbit.out)))
    letI : ∀ orbit : MulAction.orbitRel.Quotient group points,
        IsScalarTower ring (MonoidAlgebra ring group)
          (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out)) :=
      fun orbit => groupAlgebra_quotient_scalarTower (QuotientGroup.mk' (MulAction.stabilizer group orbit.out))
    (Representation.ofMulAction ring group points).asModule ≃ₗ[MonoidAlgebra ring group]
      (∀ orbit : MulAction.orbitRel.Quotient group points,
        MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out)) := by
  let : ∀ orbit : MulAction.orbitRel.Quotient group points,
      Module (MonoidAlgebra ring group) (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out)) :=
    fun orbit => Module.compHom (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out))
      (MonoidAlgebra.mapDomainRingHom ring (QuotientGroup.mk' (MulAction.stabilizer group orbit.out)))
  let : ∀ orbit : MulAction.orbitRel.Quotient group points,
      IsScalarTower ring (MonoidAlgebra ring group)
        (MonoidAlgebra ring (group ⧸ MulAction.stabilizer group orbit.out)) :=
    fun orbit => groupAlgebra_quotient_scalarTower (QuotientGroup.mk' (MulAction.stabilizer group orbit.out))
  let equivalence := (Representation.ofMulAction ring group points).asModuleEquiv.trans
    (orbitCoefficientEquiv (ring := ring) (group := group) (points := points))
  have hcommute : ∀ (element : group)
      (value : (Representation.ofMulAction ring group points).asModule),
      equivalence ((MonoidAlgebra.single element 1 : MonoidAlgebra ring group) • value) =
        (MonoidAlgebra.single element 1 : MonoidAlgebra ring group) • equivalence value := by
    intro element value
    funext orbit
    change orbitCoefficientEquiv
      ((Representation.ofMulAction ring group points).asModuleEquiv
        (MonoidAlgebra.single element 1 • value)) orbit = _
    rw [Representation.asModuleEquiv_map_smul, Representation.asAlgebraHom_single_one,
      orbitCoefficientEquiv_translation]
    change _ = MonoidAlgebra.mapDomainRingHom ring
      (QuotientGroup.mk' (MulAction.stabilizer group orbit.out))
      (MonoidAlgebra.single element 1) * _
    simp only [MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_single]
    rfl
  exact LinearEquiv.ofBijective (MonoidAlgebra.equivariantOfLinearOfComm equivalence.toLinearMap hcommute)
    equivalence.bijective

end CFSG.TwoRankLowerBound.Helpers
