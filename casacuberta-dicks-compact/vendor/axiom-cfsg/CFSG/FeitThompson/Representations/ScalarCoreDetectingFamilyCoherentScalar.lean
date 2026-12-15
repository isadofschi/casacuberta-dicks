/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/ScalarCoreDetectingFamilyCoherentScalar.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
public import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
public import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
public import CFSG.FeitThompson.Local.CoprimeActionNonnilpotentFixedSection
public import CFSG.FeitThompson.Local.FixedOrderMultiplicativityNormal
public import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
public import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
public import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
public import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
public import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
public import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
public import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
public import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.InvariantDetectingCharsQuotientDegree
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegree
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeCount
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeSupport
public import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentLines
public import CFSG.FeitThompson.Representations.ScalarEqualityPermutationTest
public import CFSG.FeitThompson.Representations.TwoCoordinateWeightKernelIntersections
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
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
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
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
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Sheaves.Init

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace ScalarLineModel

open SemidirectProduct _root_.Subgroup Module ChiefLineDictionary ChiefFactorLinearAction
  ChiefFactorFaithfulImage ScalarAxis

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

universe u

def shiftPerm (q : ℕ) [NeZero q] : Equiv.Perm (Fin q) :=
  (ZMod.finEquiv q).toEquiv.symm.permCongr (Equiv.addRight 1)

theorem finEquiv_shiftPerm (q : ℕ) [NeZero q] (i : Fin q) :
    (ZMod.finEquiv q) (shiftPerm q i) = (ZMod.finEquiv q) i + 1 := by
  simp [shiftPerm, Equiv.permCongr_apply]

theorem shiftPerm_eq_finRotate (q : ℕ) [NeZero q] : shiftPerm q = finRotate q := by
  refine Equiv.ext fun i => (ZMod.finEquiv q).injective ?_
  rw [finEquiv_shiftPerm, finRotate_apply, map_add, map_one]

theorem isCycle_shiftPerm (q : ℕ) (hq : 2 ≤ q) [NeZero q] : (shiftPerm q).IsCycle := by
  obtain ⟨n, rfl⟩ : ∃ n, q = n + 2 := ⟨q - 2, by omega⟩
  rw [shiftPerm_eq_finRotate]
  exact isCycle_finRotate

theorem support_shiftPerm (q : ℕ) (hq : 2 ≤ q) [NeZero q] :
    (shiftPerm q).support = Finset.univ := by
  obtain ⟨n, rfl⟩ : ∃ n, q = n + 2 := ⟨q - 2, by omega⟩
  rw [shiftPerm_eq_finRotate]
  exact support_finRotate

noncomputable def factorLinearActOn {L : Type u} [Group L] {W : Type u} [AddCommGroup W]
    (p : ℕ) [Module (ZMod p) W] (B : Subgroup L)
    (H H0 : Subgroup L) [H.Normal] [H0.Normal]
    (e : (↥H ⧸ H0.subgroupOf H) ≃* Multiplicative W) : ↥B →* (W ≃ₗ[ZMod p] W) :=
  (factorLinearAut p H H0 e).comp B.subtype

theorem factorLinearActOn_apply {L : Type u} [Group L] {p : ℕ} {H B H0 : Subgroup L}
    [H.Normal] [H0.Normal] {W : Type u} [AddCommGroup W] [Module (ZMod p) W]
    (e : (↥H ⧸ H0.subgroupOf H) ≃* Multiplicative W) (g : ↥B) :
    factorLinearActOn p B H H0 e g = factorLinearAut p H H0 e (g : L) := (rfl)

variable {L : Type u} [Group L] {p q : ℕ} [Fact p.Prime] {H U B H0 : Subgroup L}
  [H.Normal] [H0.Normal] {Eline : ZMod q → Subgroup (↥H ⧸ H0.subgroupOf H)}
  {W : Type u} [AddCommGroup W] [Module (ZMod p) W]

noncomputable def autBOfNormalizer (U : Subgroup L) {B : Subgroup L}
    (hB : B ≤ Subgroup.normalizer (U : Set L)) : ↥B →* MulAut ↥U :=
  (U.normalizerMonoidHom).comp (Subgroup.inclusion hB)

theorem coe_autBOfNormalizer_apply {hB : B ≤ Subgroup.normalizer (U : Set L)} (g : ↥B) (u : ↥U) :
    ((autBOfNormalizer U hB g u : ↥U) : L) = (g : L) * (u : L) * (g : L)⁻¹ :=
  Subgroup.normalizerMonoidHom_apply_apply_coe U _ u

noncomputable def scalarCoordinateSystemOfLines [NeZero q] (U : Subgroup L) (hq : 2 ≤ q)
    (e : (↥H ⧸ H0.subgroupOf H) ≃* Multiplicative W)
    (hcard : ∀ i, Nat.card (Eline i) = p) (hindep : iSupIndep Eline)
    (hsup : ⨆ i, Eline i = ⊤)
    (hinv : ∀ u ∈ U, ∀ i, Subgroup.map (conjQuotientAut H H0 u) (Eline i) = Eline i)
    (hcop : Nat.Coprime p (Nat.card ↥U)) :
    ScalarCoordinateSystem p q W ↥U where
  two_le_q := hq
  line i := subgroupOrderIsoSubmodule p e (Eline ((ZMod.finEquiv q) i))
  finrank_line i := finrank_subgroupOrderIsoSubmodule Fact.out e (hcard _)
  indep_line := iSupIndep_subgroupOrderIsoSubmodule e (hindep.comp (ZMod.finEquiv q).injective)
  iSup_line := by
    refine iSup_subgroupOrderIsoSubmodule_eq_top e ?_
    rw [← hsup]
    exact (ZMod.finEquiv q).toEquiv.iSup_comp (g := Eline)
  act := (factorLinearAut p H H0 e).comp U.subtype
  map_line u i v hv := by
    have hinv' : Subgroup.map (factorConjAut H H0 (u : L)) (Eline ((ZMod.finEquiv q) i))
        = Eline ((ZMod.finEquiv q) i) := by
      rw [← conjQuotientAut_eq_factorConjAut' H H0]
      exact hinv (u : L) u.2 _
    rw [← map_subgroupOrderIsoSubmodule_of_map_eq (p := p) e hinv']
    exact Submodule.mem_map_of_mem hv
  coprime_card := hcop

section System

variable [NeZero q] (U : Subgroup L) (hq : 2 ≤ q)
  (e : (↥H ⧸ H0.subgroupOf H) ≃* Multiplicative W)
  (hcard : ∀ i, Nat.card (Eline i) = p) (hindep : iSupIndep Eline)
  (hsup : ⨆ i, Eline i = ⊤)
  (hinv : ∀ u ∈ U, ∀ i, Subgroup.map (conjQuotientAut H H0 u) (Eline i) = Eline i)
  (hcop : Nat.Coprime p (Nat.card ↥U))

theorem scalarCoordinateSystemOfLines_line (i : Fin q) :
    (scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop).line i
      = subgroupOrderIsoSubmodule p e (Eline ((ZMod.finEquiv q) i)) := (rfl)

theorem scalarCoordinateSystemOfLines_act (u : ↥U) :
    (scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop).act u
      = factorLinearAut p H H0 e (u : L) := (rfl)

theorem lineCentralizer_scalarCoordinateSystemOfLines (i : Fin q) :
    (scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop).lineCentralizer i
      = (lineFixer H H0 U (Eline ((ZMod.finEquiv q) i))).subgroupOf U := by
  have hconj : ∀ g : L, ∀ v, conjQuotientAut H H0 g v = factorConjAut H H0 g v := fun g v => by
    rw [conjQuotientAut_eq_factorConjAut' H H0]
  ext u
  rw [ScalarCoordinateSystem.mem_lineCentralizer, Subgroup.mem_subgroupOf, mem_lineFixer]
  refine ⟨fun h => ⟨u.2, fun v hv => ?_⟩, fun h v hv => ?_⟩
  · have hmem : Multiplicative.toAdd (e v)
        ∈ (scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop).line i := by
      rw [scalarCoordinateSystemOfLines_line, mem_subgroupOrderIsoSubmodule]
      simpa using hv
    have hfix := h _ hmem
    rw [scalarCoordinateSystemOfLines_act, factorLinearAut_apply p e (u : L) v] at hfix
    exact e.injective (Multiplicative.toAdd.injective (by rw [hconj, hfix]))
  · rw [scalarCoordinateSystemOfLines_line, mem_subgroupOrderIsoSubmodule] at hv
    rw [scalarCoordinateSystemOfLines_act, factorLinearAut_apply' p e (u : L) v]
    have hfix : factorConjAut H H0 (u : L) (e.symm (Multiplicative.ofAdd v))
        = e.symm (Multiplicative.ofAdd v) := by
      rw [← hconj]; exact h.2 _ hv
    rw [hfix]
    simp

theorem index_lineCentralizer_scalarCoordinateSystemOfLines
    (hrel : ∀ i, (lineFixer H H0 U (Eline i)).relIndex U
      = (lineFixer H H0 U (Eline 0)).relIndex U) (i : Fin q) :
    ((scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop).lineCentralizer i).index
      = (lineFixer H H0 U (Eline 0)).relIndex U := by
  rw [lineCentralizer_scalarCoordinateSystemOfLines, ← Subgroup.relIndex,
    hrel ((ZMod.finEquiv q) i)]

theorem compat_actB {hB : B ≤ Subgroup.normalizer (U : Set L)} (g : ↥B) (u : ↥U) (v : W) :
    factorLinearActOn p B H H0 e g
        ((scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop).act u v)
      = (scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop).act
        (autBOfNormalizer U hB g u) (factorLinearActOn p B H H0 e g v) := by
  have h1 : (factorLinearAut p H H0 e (g : L)) * (factorLinearAut p H H0 e (u : L))
      = (factorLinearAut p H H0 e ((autBOfNormalizer U hB g u : ↥U) : L)) *
        (factorLinearAut p H H0 e (g : L)) := by
    rw [coe_autBOfNormalizer_apply, ← map_mul, ← map_mul]
    congr 1
    group
  have h2 := congrArg (fun σ : W ≃ₗ[ZMod p] W => σ v) h1
  simpa [factorLinearActOn_apply, scalarCoordinateSystemOfLines_act] using h2

end System

noncomputable def axisSystemOfLines [NeZero q] (U : Subgroup L) (hq : 2 ≤ q)
    (e : (↥H ⧸ H0.subgroupOf H) ≃* Multiplicative W)
    (hcard : ∀ i, Nat.card (Eline i) = p) (hindep : iSupIndep Eline)
    (hsup : ⨆ i, Eline i = ⊤)
    (hinv : ∀ u ∈ U, ∀ i, Subgroup.map (conjQuotientAut H H0 u) (Eline i) = Eline i)
    (hcop : Nat.Coprime p (Nat.card ↥U))
    (hrel : ∀ i, (lineFixer H H0 U (Eline i)).relIndex U
      = (lineFixer H H0 U (Eline 0)).relIndex U)
    (hlt : 1 < (lineFixer H H0 U (Eline 0)).relIndex U)
    (hB : B ≤ Subgroup.normalizer (U : Set L)) (hcardB : Nat.card ↥B = q)
    {b : L} (hbB : b ∈ B) (hbgen : B = Subgroup.zpowers b)
    (hb : ∀ i, Subgroup.map (conjQuotientAut H H0 b) (Eline i) = Eline (i + 1)) :
    AxisSystem p q W ↥U ↥B where
  scalar := scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop
  a := (lineFixer H H0 U (Eline 0)).relIndex U
  one_lt_a := hlt
  index_lineCentralizer i :=
    index_lineCentralizer_scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop hrel i
  actB := factorLinearActOn p B H H0 e
  autB := autBOfNormalizer U hB
  compat g u v := compat_actB U hq e hcard hindep hsup hinv hcop g u v
  gen := ⟨b, hbB⟩
  card_B := hcardB
  mem_zpowers_gen x := by
    obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.1 (hbgen ▸ x.2 : (x : L) ∈ Subgroup.zpowers b)
    exact Subgroup.mem_zpowers_iff.2 ⟨n, Subtype.ext (by simpa using hn)⟩
  perm := shiftPerm q
  isCycle_perm := isCycle_shiftPerm q hq
  support_perm := support_shiftPerm q hq
  map_line_gen i := by
    rw [scalarCoordinateSystemOfLines_line, scalarCoordinateSystemOfLines_line,
      factorLinearActOn_apply, map_subgroupOrderIsoSubmodule,
      ← conjQuotientAut_eq_factorConjAut' H H0, hb, finEquiv_shiftPerm]

section AxisAPI

variable [NeZero q] (U : Subgroup L) (hq : 2 ≤ q)
  (e : (↥H ⧸ H0.subgroupOf H) ≃* Multiplicative W)
  (hcard : ∀ i, Nat.card (Eline i) = p) (hindep : iSupIndep Eline)
  (hsup : ⨆ i, Eline i = ⊤)
  (hinv : ∀ u ∈ U, ∀ i, Subgroup.map (conjQuotientAut H H0 u) (Eline i) = Eline i)
  (hcop : Nat.Coprime p (Nat.card ↥U))
  (hrel : ∀ i, (lineFixer H H0 U (Eline i)).relIndex U
    = (lineFixer H H0 U (Eline 0)).relIndex U)
  (hlt : 1 < (lineFixer H H0 U (Eline 0)).relIndex U)
  (hB : B ≤ Subgroup.normalizer (U : Set L)) (hcardB : Nat.card ↥B = q)
  {b : L} (hbB : b ∈ B) (hbgen : B = Subgroup.zpowers b)
  (hb : ∀ i, Subgroup.map (conjQuotientAut H H0 b) (Eline i) = Eline (i + 1))

@[simp] theorem axisSystemOfLines_a :
    (axisSystemOfLines U hq e hcard hindep hsup hinv hcop hrel hlt hB hcardB hbB hbgen hb).a
      = (lineFixer H H0 U (Eline 0)).relIndex U := (rfl)

theorem axisSystemOfLines_scalar :
    (axisSystemOfLines U hq e hcard hindep hsup hinv hcop hrel hlt hB hcardB hbB hbgen hb).scalar
      = scalarCoordinateSystemOfLines U hq e hcard hindep hsup hinv hcop := (rfl)

theorem axisSystemOfLines_actB :
    (axisSystemOfLines U hq e hcard hindep hsup hinv hcop hrel hlt hB hcardB hbB hbgen hb).actB
      = factorLinearActOn p B H H0 e := (rfl)

theorem axisSystemOfLines_autB :
    (axisSystemOfLines U hq e hcard hindep hsup hinv hcop hrel hlt hB hcardB hbB hbgen hb).autB
      = autBOfNormalizer U hB := (rfl)

end AxisAPI

end ScalarLineModel

end CFSG.FeitThompson
