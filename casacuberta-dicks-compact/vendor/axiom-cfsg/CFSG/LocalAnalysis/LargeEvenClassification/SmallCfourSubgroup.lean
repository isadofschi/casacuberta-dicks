/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/SmallCfourSubgroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianGeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.CongruenceLeadingResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.EvenActionGeneratorBound
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoBinaryEndResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.ResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourAction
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
public import Mathlib.RingTheory.PiTensorProduct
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

@[expose] noncomputable def smallCfourEvenCoordinateEquiv :
    smallCfourEvenSubgroup ≃* Multiplicative (RankTwoBinaryResidue 1) :=
  (MonoidHom.ofInjective smallCfourEvenHom_injective).symm

theorem smallCfourEvenCoordinateEquiv_spec (u : smallCfourEvenSubgroup) :
    smallCfourEvenUnit (smallCfourEvenCoordinateEquiv u).toAdd = u.val :=
  congrArg Subtype.val ((MonoidHom.ofInjective smallCfourEvenHom_injective).apply_symm_apply u)

@[expose] noncomputable def smallCfourEvenCoordinateHom
    (Q : Subgroup (ResidualRing 1)ˣ) (hle : Q ≤ smallCfourEvenSubgroup) :
    Q →* Multiplicative (RankTwoBinaryResidue 1) :=
  smallCfourEvenCoordinateEquiv.toMonoidHom.comp (Q.inclusion hle)

theorem smallCfourEvenCoordinateHom_injective
    (Q : Subgroup (ResidualRing 1)ˣ) (hle : Q ≤ smallCfourEvenSubgroup) :
    Function.Injective (smallCfourEvenCoordinateHom Q hle) := by
  intro u v h
  have h' := smallCfourEvenCoordinateEquiv.injective h
  have hval := congrArg Subtype.val h'
  apply Subtype.ext
  exact hval

theorem smallCfourEvenCoordinateHom_spec
    (Q : Subgroup (ResidualRing 1)ˣ) (hle : Q ≤ smallCfourEvenSubgroup) (u : Q) :
    smallCfourEvenUnit (smallCfourEvenCoordinateHom Q hle u).toAdd = u.val :=
  smallCfourEvenCoordinateEquiv_spec (Q.inclusion hle u)

theorem binaryHom_injective_generator_rank {G F : Type*} [Group G] [Finite G]
    [AddCommGroup F] [Module (ZMod 2) F] (hpgroup : IsPGroup 2 G)
    (f : G →* Multiplicative F) (hinjective : Function.Injective f) :
    pGeneratorRank 2 G = Module.finrank (ZMod 2) (binaryHomRange f) := by
  have h := binaryHom_quotient_generator_rank hpgroup (⊥ : Subgroup G) f
    (MonoidHom.ker_eq_bot f hinjective)
  rw [pGeneratorRank_mulEquiv Nat.prime_two (hpgroup.to_quotient ⊥)
    (QuotientGroup.quotientBot (G := G))] at h
  exact h

theorem smallCfourEvenCoordinateHom_generator_rank
    (Q : Subgroup (ResidualRing 1)ˣ) (hle : Q ≤ smallCfourEvenSubgroup)
    (hpgroup : IsPGroup 2 Q) :
    pGeneratorRank 2 Q = Module.finrank (ZMod 2) (binaryHomRange (smallCfourEvenCoordinateHom Q hle)) :=
  binaryHom_injective_generator_rank hpgroup _ (smallCfourEvenCoordinateHom_injective Q hle)

theorem smallCfour_proper_even_generator_rank
    (Q : Subgroup (ResidualRing 1)ˣ) (hle : Q ≤ smallCfourEvenSubgroup)
    (hne : Q ≠ smallCfourEvenSubgroup) (hpgroup : IsPGroup 2 Q) :
    pGeneratorRank 2 Q ≤ 3 := by
  let coordinates := smallCfourEvenCoordinateHom Q hle
  let W := binaryHomRange coordinates
  have hproper : W ≠ ⊤ := by
    intro htop
    apply hne
    apply le_antisymm hle
    intro u hu
    let x := smallCfourEvenCoordinateEquiv ⟨u, hu⟩
    have hx : x.toAdd ∈ W := htop ▸ Submodule.mem_top
    obtain ⟨q, hq⟩ := (binaryHomRange_mem coordinates _).mp hx
    have heq : q.val = u := by
      have h := congrArg (fun z : Multiplicative (RankTwoBinaryResidue 1) => smallCfourEvenUnit z.toAdd) hq
      exact (smallCfourEvenCoordinateHom_spec Q hle q).symm.trans
        (h.trans (smallCfourEvenCoordinateEquiv_spec ⟨u, hu⟩))
    exact heq ▸ q.property
  have hsmall := Submodule.finrank_lt_finrank_of_lt (lt_top_iff_ne_top.mpr hproper)
  rw [finrank_top, rankTwoBinaryResidue_finrank] at hsmall
  rw [smallCfourEvenCoordinateHom_generator_rank Q hle hpgroup]
  exact Nat.le_of_lt_succ hsmall

theorem smallCfour_even_units_commute
    (u v : (ResidualRing 1)ˣ) (hu : u ∈ smallCfourEvenSubgroup) (hv : v ∈ smallCfourEvenSubgroup) :
    Commute u v := by
  obtain ⟨x, rfl⟩ := hu
  obtain ⟨y, rfl⟩ := hv
  rw [Commute, SemiconjBy, ← map_mul, ← map_mul, mul_comm]

end CFSG.LargeEvenClassification.Helpers
