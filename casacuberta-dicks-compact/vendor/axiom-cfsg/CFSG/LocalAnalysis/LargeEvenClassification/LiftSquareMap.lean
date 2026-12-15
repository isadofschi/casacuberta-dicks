/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/LiftSquareMap.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.MaximalAbelian
public import CFSG.LocalAnalysis.LargeEvenClassification.NormalPowers
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LargeEvenClassification.Helpers

universe sourceUniverse quotientUniverse targetUniverse

noncomputable def descendGroupHom {Source : Type sourceUniverse} [Group Source]
    {Quotient : Type quotientUniverse} [Group Quotient] {Target : Type targetUniverse} [Group Target]
    (quotient : Source →* Quotient) (hsurjective : Function.Surjective quotient)
    (homomorphism : Source →* Target) (hkernel : quotient.ker ≤ homomorphism.ker) :
    Quotient →* Target :=
  (QuotientGroup.lift quotient.ker homomorphism hkernel).comp
    (QuotientGroup.quotientKerEquivOfSurjective quotient hsurjective).symm.toMonoidHom

theorem descendGroupHom_apply {Source : Type sourceUniverse} [Group Source]
    {Quotient : Type quotientUniverse} [Group Quotient] {Target : Type targetUniverse} [Group Target]
    (quotient : Source →* Quotient) (hsurjective : Function.Surjective quotient)
    (homomorphism : Source →* Target) (hkernel : quotient.ker ≤ homomorphism.ker) (element : Source) :
    descendGroupHom quotient hsurjective homomorphism hkernel (quotient element) =
      homomorphism element := by
  let equivalence := QuotientGroup.quotientKerEquivOfSurjective quotient hsurjective
  have hequivalence : equivalence (element : Source ⧸ quotient.ker) = quotient element :=
    QuotientGroup.kerLift_mk quotient element
  change (QuotientGroup.lift quotient.ker homomorphism hkernel)
    (equivalence.symm (quotient element)) = homomorphism element
  rw [← hequivalence, equivalence.symm_apply_apply, QuotientGroup.lift_mk]

def commutative_image_square {Source : Type sourceUniverse} [Group Source]
    {Target : Type targetUniverse} [Group Target] (projection : Source →* Target)
    (hcommutative : ∀ first second : Source, Commute (projection first) (projection second)) :
    Source →* Target := {
  toFun := fun element => projection element ^ 2
  map_one' := by rw [map_one, one_pow]
  map_mul' := by intro first second; rw [map_mul, (hcommutative first second).mul_pow] }

theorem exists_conjugation_lift_square {Ambient : Type sourceUniverse} [Group Ambient]
    (Normal : Subgroup Ambient) [Normal.Normal] (hcommutative : IsMulCommutative Normal)
    (hselfCentralizing : Subgroup.centralizer (Normal : Set Ambient) = Normal)
    (Involutions : Subgroup (MulAut Normal))
    (hlifts : ∀ automorphism : Involutions, ∃ lift : Ambient,
      MulAut.conjNormal (H := Normal) lift = (automorphism : MulAut Normal))
    (hquotientCommute :
      let _ := normalPowerSubgroup_normal Normal hcommutative 2
      ∀ first second : Ambient,
        MulAut.conjNormal (H := Normal) first ∈ Involutions →
        MulAut.conjNormal (H := Normal) second ∈ Involutions →
        Commute ((QuotientGroup.mk' (normalPowerSubgroup Normal hcommutative 2)) first)
          ((QuotientGroup.mk' (normalPowerSubgroup Normal hcommutative 2)) second)) :
    let _ := normalPowerSubgroup_normal Normal hcommutative 2
    ∃ squareMap : Involutions →* (Ambient ⧸ normalPowerSubgroup Normal hcommutative 2),
      ∀ lift : Ambient, ∀ automorphism : Involutions,
        MulAut.conjNormal (H := Normal) lift = (automorphism : MulAut Normal) →
        squareMap automorphism =
          (QuotientGroup.mk' (normalPowerSubgroup Normal hcommutative 2)) (lift ^ 2) := by
  dsimp only at hquotientCommute ⊢
  let Power := normalPowerSubgroup Normal hcommutative 2
  let : Power.Normal := normalPowerSubgroup_normal Normal hcommutative 2
  let action : Ambient →* MulAut Normal := MulAut.conjNormal
  let Preimage := Involutions.comap action
  let quotient := action.subgroupComap Involutions
  have hsurjective : Function.Surjective quotient := by
    intro automorphism
    obtain ⟨lift, hlift⟩ := hlifts automorphism
    refine ⟨⟨lift, ?_⟩, Subtype.ext hlift⟩
    change MulAut.conjNormal (H := Normal) lift ∈ Involutions
    rw [hlift]
    exact automorphism.property
  let projection := (QuotientGroup.mk' Power).comp Preimage.subtype
  have hcommute : ∀ first second : Preimage, Commute (projection first) (projection second) := by
    intro first second
    exact hquotientCommute first second first.property second.property
  let squareHom := commutative_image_square projection hcommute
  have hkernel : quotient.ker ≤ squareHom.ker := by
    intro element helement
    have hactionZero : action element = 1 :=
      congrArg (fun automorphism : Involutions => (automorphism : MulAut Normal)) helement
    have hnormalElement : (element : Ambient) ∈ Normal := by
      have hkernelEq : action.ker = Normal :=
        (conjNormal_ker_eq_centralizer Normal).trans hselfCentralizing
      exact hkernelEq.le hactionZero
    have hsquarePower : (element : Ambient) ^ 2 ∈ Power :=
      (normalPowerSubgroup_mem Normal hcommutative 2 _).mpr ⟨⟨element, hnormalElement⟩, rfl⟩
    change ((QuotientGroup.mk' Power) (element : Ambient)) ^ 2 = 1
    rw [← map_pow]
    exact (QuotientGroup.eq_one_iff _).mpr hsquarePower
  refine ⟨descendGroupHom quotient hsurjective squareHom hkernel, ?_⟩
  intro lift automorphism hlift
  let lifted : Preimage := ⟨lift, by
    change MulAut.conjNormal (H := Normal) lift ∈ Involutions
    rw [hlift]
    exact automorphism.property⟩
  have hlifted : quotient lifted = automorphism := Subtype.ext hlift
  rw [← hlifted, descendGroupHom_apply]
  change ((QuotientGroup.mk' Power) lift) ^ 2 = (QuotientGroup.mk' Power) (lift ^ 2)
  exact (map_pow _ _ _).symm

end CFSG.LargeEvenClassification.Helpers
