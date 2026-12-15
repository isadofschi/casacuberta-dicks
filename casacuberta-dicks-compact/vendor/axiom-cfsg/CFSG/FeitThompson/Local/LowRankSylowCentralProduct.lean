/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/LowRankSylowCentralProduct.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.BlackburnCoprimeCentralProduct
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.SylowNormalizerComplementGeneration
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson
open scoped commutatorElement

universe u

variable {G : Type*} [Group G]

private def conjHom (R : Subgroup G) {V : Subgroup G} (hVn : V ≤ normalizer (R : Set G)) :
    ↥V →* MulAut ↥R :=
  R.normalizerMonoidHom.comp (Subgroup.inclusion hVn)

private theorem coe_conjHom_apply (R : Subgroup G) {V : Subgroup G}
    (hVn : V ≤ normalizer (R : Set G)) (a : ↥V) (x : ↥R) :
    ((conjHom R hVn a x : ↥R) : G) = (a : G) * (x : G) * (a : G)⁻¹ := (rfl)

private theorem map_closure_displacement (R : Subgroup G) {V : Subgroup G}
    (hVn : V ≤ normalizer (R : Set G)) :
    Subgroup.map R.subtype
        (closure {y : ↥R | ∃ (x : ↥R) (a : ↥V), x⁻¹ * conjHom R hVn a x = y}) = ⁅R, V⁆ := by
  rw [MonoidHom.map_closure, Subgroup.commutator_def]
  congr 1
  ext g
  constructor
  · rintro ⟨y, ⟨x, a, rfl⟩, rfl⟩
    refine ⟨(x : G)⁻¹, R.inv_mem x.2, (a : G), a.2, ?_⟩
    simp only [coe_subtype, Subgroup.coe_mul, Subgroup.coe_inv, coe_conjHom_apply,
      commutatorElement_def]
    group
  · rintro ⟨g₁, hg₁, g₂, hg₂, rfl⟩
    refine ⟨(⟨g₁⁻¹, R.inv_mem hg₁⟩ : ↥R)⁻¹ * conjHom R hVn ⟨g₂, hg₂⟩ ⟨g₁⁻¹, R.inv_mem hg₁⟩,
      ⟨_, _, rfl⟩, ?_⟩
    simp only [coe_subtype, Subgroup.coe_mul, Subgroup.coe_inv, coe_conjHom_apply,
      commutatorElement_def]
    group

private theorem map_center_eq_range_inf_centralizer {H : Type*} [Group H]
    (f : H →* G) (hf : Function.Injective f) :
    Subgroup.map f (center H) = f.range ⊓ centralizer (f.range : Set G) := by
  apply le_antisymm
  · rintro x ⟨y, hy, rfl⟩
    refine ⟨⟨y, rfl⟩, mem_centralizer_iff.2 ?_⟩
    rintro z ⟨w, rfl⟩
    rw [← map_mul, ← map_mul, mem_center_iff.1 hy w]
  · rintro x ⟨⟨y, rfl⟩, hcent⟩
    refine ⟨y, mem_center_iff.2 fun w => hf ?_, rfl⟩
    rw [map_mul, map_mul]
    exact mem_centralizer_iff.1 hcent (f w) ⟨w, rfl⟩

theorem FPL_low_rank_sylow_central_product
    (h₁ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FPL_low_rank_sylow_central_product.{u} := by
  intro G _ _ hG p hp hpodd R hRsyl hrank hRnab
  have := Fact.mk hp
  have : Finite G := Finite.of_fintype G
  have hRne : R ≠ ⊥ := by
    rintro rfl
    exact hRnab (IsMulCommutative.of_comm fun a b => Subsingleton.elim _ _)
  obtain ⟨-, hRcard⟩ := hRsyl
  rw [Subgroup.card_top] at hRcard
  have hRp : IsPGroup p ↥R := IsPGroup.of_card hRcard
  obtain ⟨⟨V, hVL, hVp, hVidx⟩, hall⟩ :=
    FPL_global_sylow_complement_generation h₁ G hG p hp R hRne ⟨le_top, by
      rw [Subgroup.card_top]; exact hRcard⟩ (normalizer (R : Set G)) rfl
  obtain ⟨-, -, hcomm, -⟩ := hall V hVL hVp hVidx
  have hVn : V ≤ normalizer (R : Set G) := hVL
  have hgen : closure {y : ↥R | ∃ (x : ↥R) (a : ↥V), x⁻¹ * conjHom R hVn a x = y} = ⊤ :=
    Subgroup.map_injective R.subtype_injective (by
      rw [map_closure_displacement, hcomm, ← MonoidHom.range_eq_map, range_subtype])
  have hVodd : Odd (Nat.card ↥V) := Odd.of_dvd_nat hG.odd (Subgroup.card_subgroup_dvd_card V)
  have hVcop : (Nat.card ↥V).Coprime p := ((Nat.Prime.coprime_iff_not_dvd hp).2 hVp).symm
  have h3 : 3 ∉ elementaryAbelianRanks p ↥R :=
    (elementaryAbelianPRank_le_two_iff hp.one_lt).1 hrank
  obtain ⟨-, B₀, C₀, hsup, hB₀nab, hB₀card, hB₀exp, hC₀nt, hC₀cyc, hC₀Z,
    hinf, hZtors, hZcard⟩ :=
    three_lt_and_exists_central_product hp hpodd hRp hRnab h3 hVodd hVcop (conjHom R hVn) hgen
  have hcompinj : Function.Injective (R.subtype.comp B₀.subtype) := by
    rw [MonoidHom.coe_comp]
    exact R.subtype_injective.comp B₀.subtype_injective
  have hrangecomp : (R.subtype.comp B₀.subtype).range = Subgroup.map R.subtype B₀ := by
    rw [MonoidHom.range_comp, range_subtype]
  have hZmap : Subgroup.map R.subtype (Subgroup.map B₀.subtype (center ↥B₀))
      = Subgroup.map R.subtype B₀
        ⊓ centralizer ((Subgroup.map R.subtype B₀ : Subgroup G) : Set G) := by
    rw [Subgroup.map_map, map_center_eq_range_inf_centralizer _ hcompinj, hrangecomp]
  refine ⟨Subgroup.map R.subtype B₀, Subgroup.map R.subtype C₀,
    Subgroup.map_subtype_le _, Subgroup.map_subtype_le _, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    rw [← Subgroup.map_sup, hsup, ← MonoidHom.range_eq_map, range_subtype]
  ·
    rw [← hB₀card]
    exact (Nat.card_congr (Subgroup.equivMapOfInjective B₀ _ R.subtype_injective).toEquiv).symm
  ·
    intro hc
    have e := Subgroup.equivMapOfInjective B₀ R.subtype R.subtype_injective
    exact hB₀nab (IsMulCommutative.of_comm fun a b => e.injective (by
      rw [map_mul, map_mul]; exact isMulCommutative_iff.1 hc _ _))
  ·
    rintro b ⟨y, hy, rfl⟩
    rw [coe_subtype, ← Subgroup.coe_pow, hB₀exp y hy, Subgroup.coe_one]
  ·
    rw [Ne, Subgroup.map_eq_bot_iff_of_injective _ R.subtype_injective]
    exact (Subgroup.nontrivial_iff_ne_bot C₀).1 hC₀nt
  ·
    exact (Subgroup.equivMapOfInjective C₀ R.subtype R.subtype_injective).isCyclic.1 hC₀cyc
  ·
    calc Subgroup.map R.subtype C₀ ≤ Subgroup.map R.subtype (center ↥R) :=
          Subgroup.map_mono hC₀Z
    _ = R ⊓ centralizer (R : Set G) := by
          rw [map_center_eq_range_inf_centralizer _ R.subtype_injective, range_subtype]
  ·
    rw [← Subgroup.map_inf _ _ _ R.subtype_injective, hinf, hZmap]
  ·
    rw [← Subgroup.map_inf _ _ _ R.subtype_injective, hinf, Subgroup.coe_map]
    ext g
    simp only [Set.mem_image, coe_subtype, Set.mem_ofPred_eq, hZtors, Subgroup.mem_map]
    constructor
    · rintro ⟨x, ⟨hxC, hxp⟩, rfl⟩
      exact ⟨⟨x, hxC, rfl⟩, by rw [← Subgroup.coe_pow, hxp, Subgroup.coe_one]⟩
    · rintro ⟨⟨x, hxC, rfl⟩, hgp⟩
      refine ⟨x, ⟨hxC, ?_⟩, rfl⟩
      exact R.subtype_injective (by
        rw [coe_subtype, Subgroup.coe_pow, Subgroup.coe_one]
        simpa using hgp)
  ·
    rw [← Subgroup.map_inf _ _ _ R.subtype_injective, hinf, ← hZcard]
    exact (Nat.card_congr (Subgroup.equivMapOfInjective _ _ R.subtype_injective).toEquiv).symm

end

end CFSG.FeitThompson.Proofs
