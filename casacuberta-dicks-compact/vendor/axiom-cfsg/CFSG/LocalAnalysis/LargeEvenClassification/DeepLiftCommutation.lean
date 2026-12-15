/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/DeepLiftCommutation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Subgroup.Normal.conj_mem h …` → `CFSG.VendorCompat.normal_conj_mem h …` (Normal is a class).
-- VENDOR: `CFSG.VendorCompat.normal_conj_mem h …` → `CFSG.VendorCompat.normal_conj_mem h …` (Normal is a class).
public import CFSG.VendorCompat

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

universe groupUniverse

theorem deep_lifts_commute_mod_squares {Ambient : Type groupUniverse} [Group Ambient]
    (Normal : Subgroup Ambient) [Normal.Normal] (hcommutative : IsMulCommutative Normal)
    (hselfCentralizing : Subgroup.centralizer (Normal : Set Ambient) = Normal)
    (first second : Ambient)
    (hfirstSquare : (MulAut.conjNormal (H := Normal) first) ^ 2 = 1)
    (hactions : Commute (MulAut.conjNormal (H := Normal) first)
      (MulAut.conjNormal (H := Normal) second))
    (hfirstDeep : ∀ element : Normal,
      first * (element : Ambient) * first⁻¹ * (element : Ambient)⁻¹ ∈
        normalPowerSubgroup Normal hcommutative 4)
    (hsecondDeep : ∀ element : Normal,
      second * (element : Ambient) * second⁻¹ * (element : Ambient)⁻¹ ∈
        normalPowerSubgroup Normal hcommutative 4)
    (hroot : ∀ element : Normal,
      (element : Ambient) ^ 2 ∈ normalPowerSubgroup Normal hcommutative 4 →
        (element : Ambient) ∈ normalPowerSubgroup Normal hcommutative 2) :
    let _ := normalPowerSubgroup_normal Normal hcommutative 2
    Commute ((QuotientGroup.mk' (normalPowerSubgroup Normal hcommutative 2)) first)
      ((QuotientGroup.mk' (normalPowerSubgroup Normal hcommutative 2)) second) := by
  dsimp only
  let Power := normalPowerSubgroup Normal hcommutative 2
  let Fourth := normalPowerSubgroup Normal hcommutative 4
  let : Power.Normal := normalPowerSubgroup_normal Normal hcommutative 2
  let action : Ambient →* MulAut Normal := MulAut.conjNormal
  have hkernel : action.ker = Normal :=
    (conjNormal_ker_eq_centralizer Normal).trans hselfCentralizing
  let commutator := first * second * first⁻¹ * second⁻¹
  have hcommutatorNormal : commutator ∈ Normal := by
    apply hkernel.le
    change action commutator = 1
    dsimp only [commutator]
    rw [map_mul, map_mul, map_mul, map_inv, map_inv]
    change Commute (action first) (action second) at hactions
    rw [hactions.eq]
    group
  have hfirstSquareNormal : first ^ 2 ∈ Normal := by
    apply hkernel.le
    change action (first ^ 2) = 1
    rw [map_pow]
    exact hfirstSquare
  have hsquareCommFourth : first ^ 2 * second * (first ^ 2)⁻¹ * second⁻¹ ∈ Fourth := by
    have hdeep := hsecondDeep ⟨first ^ 2, hfirstSquareNormal⟩
    have hinverse := Fourth.inv_mem hdeep
    convert hinverse using 1
    group
  have hconjugateFourth : first * commutator * first⁻¹ * commutator⁻¹ ∈ Fourth :=
    hfirstDeep ⟨commutator, hcommutatorNormal⟩
  have hconjugateNormal : first * commutator * first⁻¹ ∈ Normal :=
    CFSG.VendorCompat.normal_conj_mem inferInstance commutator hcommutatorNormal first
  have hcommute : Commute (first * commutator * first⁻¹) commutator := by
    exact congrArg (fun entry : Normal => (entry : Ambient))
      (@mul_comm' Normal _ hcommutative ⟨_, hconjugateNormal⟩ ⟨_, hcommutatorNormal⟩)
  have hcommutatorSquareFourth : commutator ^ 2 ∈ Fourth := by
    have hproduct := Fourth.mul_mem hsquareCommFourth (Fourth.inv_mem hconjugateFourth)
    have hformula : first ^ 2 * second * (first ^ 2)⁻¹ * second⁻¹ =
        (first * commutator * first⁻¹) * commutator := by
      dsimp only [commutator]
      simp only [pow_two]
      group
    rw [hformula] at hproduct
    have hidentity : ∀ leftEntry rightEntry : Ambient, Commute leftEntry rightEntry →
        (leftEntry * rightEntry) * (leftEntry * rightEntry⁻¹)⁻¹ = rightEntry ^ 2 := by
      intro leftEntry rightEntry hentries
      rw [mul_inv_rev, inv_inv]
      calc
        _ = (leftEntry * rightEntry ^ 2) * leftEntry⁻¹ := by simp only [pow_two]; group
        _ = (rightEntry ^ 2 * leftEntry) * leftEntry⁻¹ := by rw [(hentries.pow_right 2).eq]
        _ = rightEntry ^ 2 := by group
    exact (hidentity _ _ hcommute) ▸ hproduct
  have hcommutatorPower : commutator ∈ Power :=
    hroot ⟨commutator, hcommutatorNormal⟩ hcommutatorSquareFourth
  let projection := QuotientGroup.mk' Power
  have hzero : projection commutator = 1 := (QuotientGroup.eq_one_iff _).mpr hcommutatorPower
  dsimp only [commutator] at hzero
  rw [map_mul, map_mul, map_mul, map_inv, map_inv] at hzero
  have heq : projection first * projection second = projection second * projection first := by
    have := mul_inv_eq_iff_eq_mul.mp hzero
    have := mul_inv_eq_iff_eq_mul.mp (by simpa using this)
    simpa using this
  exact heq

end CFSG.LargeEvenClassification.Helpers
