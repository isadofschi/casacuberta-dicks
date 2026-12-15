/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/LiftSquareInjection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianNormalRank
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.InvariantKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.NormObstruction
public import CFSG.LocalAnalysis.LargeEvenClassification.NormalPowers
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.Open.LocalVocabulary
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

open CFSG.Open

namespace CFSG.LargeEvenClassification.Helpers

universe groupUniverse

theorem conjugation_lift_square_injective {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] (hpgroup : IsPGroup 2 Ambient)
    (Normal : Subgroup Ambient) [Normal.Normal] (hcommutative : IsMulCommutative Normal)
    (hselfCentralizing : Subgroup.centralizer (Normal : Set Ambient) = Normal)
    (hnoEight : ∀ Eight : Subgroup Ambient, Eight.Normal → IsElemAbelian 2 Eight → Nat.card Eight ≠ 8)
    (hcard : Nat.card (normalElementarySquareKernel Normal hcommutative) = 4)
    (Involutions : Subgroup (MulAut Normal))
    (hstable : ∀ conjugator : Ambient, ∀ automorphism : MulAut Normal,
      automorphism ∈ Involutions →
        MulAut.conjNormal (H := Normal) conjugator * automorphism *
          (MulAut.conjNormal (H := Normal) conjugator)⁻¹ ∈ Involutions)
    (helementary : IsElemAbelian 2 Involutions)
    (hlifts : ∀ automorphism : Involutions, ∃ lift : Ambient,
      MulAut.conjNormal (H := Normal) lift = (automorphism : MulAut Normal))
    (hnormKernel : ∀ automorphism : Involutions, ∀ entry : Normal,
      (automorphism : MulAut Normal) entry * entry = 1 ↔ entry ^ 2 = 1)
    (hnormImage : ∀ automorphism : Involutions, ∀ entry : Normal, ∃ source : Normal,
      (automorphism : MulAut Normal) source * source = entry ^ 2) :
    let _ := normalPowerSubgroup_normal Normal hcommutative 2
    ∀ squareMap : Involutions →* (Ambient ⧸ normalPowerSubgroup Normal hcommutative 2),
      (∀ lift : Ambient, ∀ automorphism : Involutions,
        MulAut.conjNormal (H := Normal) lift = (automorphism : MulAut Normal) →
          squareMap automorphism =
            (QuotientGroup.mk' (normalPowerSubgroup Normal hcommutative 2)) (lift ^ 2)) →
      Function.Injective squareMap := by
  dsimp only
  let Power := normalPowerSubgroup Normal hcommutative 2
  let : Power.Normal := normalPowerSubgroup_normal Normal hcommutative 2
  intro squareMap hsquares
  let action : Ambient →* MulAut Normal := MulAut.conjNormal
  let conjugation : Ambient →* MulAut Involutions :=
    invariantSubgroupConjugation action Involutions hstable
  have hpInvolutions : IsPGroup 2 Involutions := by
    intro automorphism
    exact ⟨1, by
      apply Subtype.ext
      exact helementary.2 automorphism automorphism.property⟩
  apply pGroup_invariant_kernel_injective Nat.prime_two hpgroup hpInvolutions
    conjugation squareMap
  · intro conjugator automorphism hkilled
    obtain ⟨lift, hlift⟩ := hlifts automorphism
    have hconjugateLift : action (conjugator * lift * conjugator⁻¹) =
        (conjugation conjugator automorphism : MulAut Normal) := by
      rw [map_mul, map_mul, map_inv, hlift]
      rfl
    rw [hsquares _ _ hconjugateLift]
    have hconjugateSquare : (conjugator * lift * conjugator⁻¹) ^ 2 =
        conjugator * lift ^ 2 * conjugator⁻¹ := by simp only [pow_two]; group
    rw [hconjugateSquare, map_mul, map_mul, map_inv, ← hsquares lift automorphism hlift, hkilled]
    simp
  · intro automorphism hkilled hfixed
    by_contra hnontrivial
    obtain ⟨lift, hlift⟩ := hlifts automorphism
    have hcentral : ∀ element : Ambient, Commute (automorphism : MulAut Normal) (action element) := by
      intro element
      have hfix := congrArg (fun entry : Involutions => (entry : MulAut Normal)) (hfixed element)
      change action element * (automorphism : MulAut Normal) * (action element)⁻¹ =
        (automorphism : MulAut Normal) at hfix
      exact (mul_inv_eq_iff_eq_mul.mp hfix).symm
    have hnontrivialAut : (automorphism : MulAut Normal) ≠ 1 := by
      intro hone
      exact hnontrivial (Subtype.ext hone)
    have hsquare : (automorphism : MulAut Normal) ^ 2 = 1 :=
      helementary.2 automorphism automorphism.property
    have hobstruction := central_action_involution_norm_obstruction Normal hcommutative
      hselfCentralizing hnoEight automorphism hsquare hnontrivialAut hcentral
      (hnormKernel automorphism) hcard lift hlift
    have hliftPower : lift ^ 2 ∈ Power := by
      apply (QuotientGroup.eq_one_iff _).mp
      exact (hsquares lift automorphism hlift).symm.trans hkilled
    obtain ⟨entry, hentry⟩ := (normalPowerSubgroup_mem Normal hcommutative 2 _).mp hliftPower
    obtain ⟨source, hsource⟩ := hnormImage automorphism entry
    apply hobstruction.2 source
    exact hentry.symm.trans (congrArg (fun entry : Normal => (entry : Ambient)) hsource).symm

end CFSG.LargeEvenClassification.Helpers
