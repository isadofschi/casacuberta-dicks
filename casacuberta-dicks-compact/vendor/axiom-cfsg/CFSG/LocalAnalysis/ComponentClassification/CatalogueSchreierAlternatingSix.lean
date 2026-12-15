/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierAlternatingSix.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixCount
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixGenerators
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSmallOrders
public import CFSG.LocalAnalysis.ComponentClassification.FixedNormalCentralizer
public import CFSG.LocalAnalysis.ComponentClassification.Helpers
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.PerfectCentralQuotient
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.ComponentClassification.CatalogueSchreierAlternating.DegreeSix

open OuterAutomorphisms

theorem center_eq_bot : Subgroup.center (alternatingGroup (Fin 6)) = ⊥ :=
  alternatingGroup.center_eq_bot (by simp)

theorem inner_conjugation_injective :
    Function.Injective (MulAut.conj : alternatingGroup (Fin 6) →*
      MulAut (alternatingGroup (Fin 6))) := by
  apply (MonoidHom.ker_eq_bot_iff _).mp
  apply le_antisymm _ bot_le
  intro element helement
  have hcentral : element ∈ Subgroup.center (alternatingGroup (Fin 6)) := by
    apply Subgroup.mem_center_iff.mpr
    intro other
    have hconjugate := congrArg (fun automorphism : MulAut (alternatingGroup (Fin 6)) =>
      automorphism other) helement
    change element * other * element⁻¹ = other at hconjugate
    have heq := congrArg (fun a : alternatingGroup (Fin 6) => a * element) hconjugate
    simpa only [mul_assoc, inv_mul_cancel, mul_one] using heq.symm
  rwa [center_eq_bot] at hcentral

theorem inner_card : Nat.card (inner (alternatingGroup (Fin 6))) = 360 := by
  change Nat.card (MulAut.conj : alternatingGroup (Fin 6) →*
    MulAut (alternatingGroup (Fin 6))).range = 360
  rw [← Nat.card_congr (MonoidHom.ofInjective inner_conjugation_injective).toEquiv]
  exact card_alternating_six

set_option maxRecDepth 10000 in
theorem outer_card_le_four : Nat.card (Outer (alternatingGroup (Fin 6))) ≤ 4 := by
  change Nat.card (MulAut (alternatingGroup (Fin 6)) ⧸ inner (alternatingGroup (Fin 6))) ≤ 4
  have hquotient := (inner (alternatingGroup (Fin 6))).card_eq_card_quotient_mul_card_subgroup
  rw [inner_card] at hquotient
  have hbound := automorphism_card_le
  rw [hquotient] at hbound
  omega

theorem outer_commutative : IsMulCommutative (Outer (alternatingGroup (Fin 6))) :=
  commutative_of_card_le_four outer_card_le_four

theorem outer_solvable : Group.IsSolvable (Outer (alternatingGroup (Fin 6))) :=
  solvable_of_card_le_four outer_card_le_four

theorem outer_card_le_four_of_equiv {G : Type*} [Group G]
    (equivalence : G ≃* alternatingGroup (Fin 6)) : Nat.card (Outer G) ≤ 4 := by
  rw [Nat.card_congr (OuterAutomorphisms.equivalence equivalence).toEquiv]
  exact outer_card_le_four

theorem outer_solvable_of_equiv {G : Type*} [Group G]
    (equivalence : G ≃* alternatingGroup (Fin 6)) : Group.IsSolvable (Outer G) := by
  let := outer_solvable
  exact OuterAutomorphisms.solvable_of_equiv equivalence.symm

theorem outer_solvable_of_nonempty_equiv {G : Type*} [Group G]
    (hequivalence : Nonempty (G ≃* alternatingGroup (Fin 6))) : Group.IsSolvable (Outer G) := by
  obtain ⟨equivalence⟩ := hequivalence
  exact outer_solvable_of_equiv equivalence

end CFSG.ComponentClassification.CatalogueSchreierAlternating.DegreeSix
