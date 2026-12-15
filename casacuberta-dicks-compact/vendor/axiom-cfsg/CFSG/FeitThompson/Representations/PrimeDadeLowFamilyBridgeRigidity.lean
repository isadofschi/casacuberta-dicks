/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/PrimeDadeLowFamilyBridgeRigidity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.WeightedSubcoherenceBlockData
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoherenceDeterminesUniformBridgeImage
public import CFSG.FeitThompson.Representations.CoreCoherentIrreducibleArrayOrthogonality
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
public import CFSG.FeitThompson.Representations.CyclicTITwoColumnHalfSelection
public import CFSG.FeitThompson.Representations.DadeIntegerIsometry
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.DegreeZeroIsometryDisjointConjPairs
public import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
public import CFSG.FeitThompson.Representations.InducedFamilyIrreducibleRowOrthogonal
public import CFSG.FeitThompson.Representations.IrreducibleCharacterOrthogonality
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
public import CFSG.FeitThompson.Representations.LocalCharacterRowsRestrictIrreducibly
public import CFSG.FeitThompson.Representations.LowFamilyBridgesRealCorrection
public import CFSG.FeitThompson.Representations.NormalCoreCharacterVanishing
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddBridgeProjectionRigidity
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeDadePrincipalRowSmallComplement
public import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
import CFSG.FeitThompson.Representations.PrincipalColumnProjectionNormalizedPivot
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
public import CFSG.FeitThompson.Representations.UniformLocalBridgePuncturedSupportNorm
public import CFSG.FeitThompson.Representations.VirtualCharacterIntegerCoefficients
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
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
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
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
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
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
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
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
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace PrimeDadeLowFamily

variable {G : Type*} [Group G] [Fintype G] {L : Subgroup G} [Fintype ↥L]
  {K W₁ W₂ : Subgroup ↥L} [K.Normal] [Fintype ↥(W₁ ⊔ W₂)]
  [Fintype ↥((W₁ ⊔ W₂).map L.subtype)]
  {h : IsPrimeCyclicTIHyp K W₁ W₂} {σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun ↥L}
  {ζ : ↥L → ℂ} {d n : ℤ} {A₀ : Set G} {T : G → Subgroup G}
  {ω : classFun ↥((W₁ ⊔ W₂).map L.subtype) →ₗ[ℂ] classFun G}
  {S₁ : Set (↥L → ℂ)} {ν₁ : Submodule.span ℤ S₁ →+ virtualChars G}
  {τ₁ : charSpanZero S₁ →+ virtualChars G}

omit [Fintype G] [Fintype ↥L] [Fintype ↥(W₁ ⊔ W₂)] [Fintype ↥((W₁ ⊔ W₂).map L.subtype)]
  [K.Normal] in
theorem mixedSet_subset_param
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀) :
    cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype) ⊆ A₀ := by
  intro g hg
  rw [← image_cyclicTIset_eq] at hg
  obtain ⟨x, hx, rfl⟩ := hg
  exact hA ⟨x, mem_primeTIbridgeSupport_of_isConj hx (IsConj.refl _), rfl⟩

noncomputable def tauBridge (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T) (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) : G → ℂ :=
  ((dadeZMap hD ⟨h.primeTIbridge σ ζ 1 n i j,
    primeTIbridge_mem_dadeZDomain hB hA i hj⟩ : charSpanZero (Irr G)) : G → ℂ)

omit [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem tauBridge_def (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T) (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    tauBridge hB hA hD i hj
      = ((dadeZMap hD ⟨h.primeTIbridge σ ζ 1 n i j,
          primeTIbridge_mem_dadeZDomain hB hA i hj⟩ : charSpanZero (Irr G)) : G → ℂ) := (rfl)

omit [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem tauBridge_eq_dadeMap (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T) (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    tauBridge hB hA hD i hj
      = ((dadeMap hD ⟨h.primeTIbridge σ ζ 1 n i j,
          PrimeDadeCommonError.primeTIbridge_mem_dadeDomain hB hA i hj⟩ :
            classFun G) : G → ℂ) := by
  rw [tauBridge_def, coe_dadeZMap]

omit [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem tauBridge_mem_virtualChars (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T) (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    tauBridge hB hA hD i hj ∈ virtualChars G :=
  dadeZMap_mem_virtualChars hD _

omit [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem cfInner_self_tauBridge (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T) (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    cfInner (tauBridge hB hA hD i hj) (tauBridge hB hA hD i hj) = 2 + (n : ℂ) ^ 2 := by
  rw [tauBridge_def, cfInner_dadeZMap]
  exact h.cfInner_self_primeTIbridge hB i hj

variable [Fintype ↑(Irr ↥W₁)]

noncomputable def tauPrincipalRowSub (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T) : G → ℂ :=
  ((dadeZMap hD ⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ,
    mem_dadeZDomain.2 ⟨mem_virtualChars_of_mem_span_Irr
      (h.primeTIrow_sub_mem_span_Irr hB.isometry hB.mem_indFam), fun x hx =>
        h.primeTIrow_sub_apply_eq_zero hB.isometry hB.mem_indFam hB.apply_one fun hmem =>
          hx (hA ⟨x, mem_primeTIbridgeSupport_of_mem_of_ne_one hmem.1
            (by simpa using hmem.2), rfl⟩)⟩⟩ : charSpanZero (Irr G)) : G → ℂ)

omit [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem tauPrincipalRowSub_def (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T)
    (hmem : h.primeTIrow σ (principalIrr ↥W₂) - ζ ∈ dadeZDomain L A₀) :
    tauPrincipalRowSub hB hA hD
      = ((dadeZMap hD ⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ, hmem⟩ :
          charSpanZero (Irr G)) : G → ℂ) := (rfl)

omit [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem tauPrincipalRowSub_eq_dadeMap (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T) (F : dadeDomain L A₀)
    (hF : (F : ↥L → ℂ) = h.primeTIrow σ (principalIrr ↥W₂) - ζ) :
    tauPrincipalRowSub hB hA hD = ((dadeMap hD F : classFun G) : G → ℂ) := by
  rw [tauPrincipalRowSub, coe_dadeZMap,
    show (⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ, mem_dadeDomain_of_mem_dadeZDomain
      (mem_dadeZDomain.2 ⟨mem_virtualChars_of_mem_span_Irr
        (h.primeTIrow_sub_mem_span_Irr hB.isometry hB.mem_indFam), fun x hx =>
          h.primeTIrow_sub_apply_eq_zero hB.isometry hB.mem_indFam hB.apply_one fun hmem =>
            hx (hA ⟨x, mem_primeTIbridgeSupport_of_mem_of_ne_one hmem.1
              (by simpa using hmem.2), rfl⟩)⟩)⟩ : dadeDomain L A₀) = F from Subtype.ext hF.symm]

omit [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem cfInner_tauPrincipalRowSub_tauBridge (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T) (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    cfInner (tauPrincipalRowSub hB hA hD) (tauBridge hB hA hD i hj) = (n : ℂ) - 1 := by
  classical
  have hrow : cfInner (h.primeTIbridge σ ζ 1 n i j) (h.primeTIrow σ (principalIrr ↥W₂)) = -1 := by
    rw [h.cfInner_primeTIbridge_primeTIrow hB i j (principalIrr ↥W₂), ite_eq_right hj, ite_eq_left rfl]
    ring
  have hrow' : cfInner (h.primeTIrow σ (principalIrr ↥W₂)) (h.primeTIbridge σ ζ 1 n i j) = -1 := by
    rw [← conj_cfInner, hrow]; simp
  rw [tauPrincipalRowSub, tauBridge_def, cfInner_dadeZMap]
  change cfInner (h.primeTIrow σ (principalIrr ↥W₂) - ζ) (h.primeTIbridge σ ζ 1 n i j)
    = (n : ℂ) - 1
  rw [cfInner_sub_left, hrow', h.cfInner_zeta_primeTIbridge hB i j]
  ring

omit [Fintype ↑(Irr ↥W₁)] [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem tauBridge_apply_of_mem_mixedSet (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T)
    (hW : IsCyclicTIPair ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype))
    (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂)
    (v : ↥((W₁ ⊔ W₂).map L.subtype))
    (hv : (v : G) ∈ cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype)
      (W₂.map L.subtype)) :
    tauBridge hB hA hD i hj (v : G)
      = (1 : ℂ) * (hW.prodChar ((irrMapSubtype L W₁ i : Irr ↥(W₁.map L.subtype)) : _ → ℂ)
            ((irrMapSubtype L W₂ j : Irr ↥(W₂.map L.subtype)) : _ → ℂ) v
        - hW.prodChar ((irrMapSubtype L W₁ i : Irr ↥(W₁.map L.subtype)) : _ → ℂ)
            ((principalIrr ↥(W₂.map L.subtype) : Irr ↥(W₂.map L.subtype)) : _ → ℂ) v) := by
  have hvL : (v : G) ∈ L := Subgroup.map_subtype_le _ v.2
  have humem : (⟨(v : G), hvL⟩ : ↥L) ∈ W₁ ⊔ W₂ := by
    obtain ⟨x, hx, hxv⟩ := v.2
    have hxe : (⟨(v : G), hvL⟩ : ↥L) = x := Subtype.ext hxv.symm
    rw [hxe]; exact hx
  set u : ↥(W₁ ⊔ W₂) := ⟨⟨(v : G), hvL⟩, humem⟩ with hu
  have hveq : mapSubtypeEquiv L (W₁ ⊔ W₂) u = v := Subtype.ext (by rw [coe_mapSubtypeEquiv])
  have huV : ((u : ↥L)) ∈ cyclicTIset W₁ W₂ := by
    rw [mem_cyclicTIset]
    obtain ⟨hvW, hv1, hv2⟩ := mem_cyclicTIDiff.1 hv
    exact ⟨u.2, fun hc => hv1 ⟨(u : ↥L), hc, rfl⟩, fun hc => hv2 ⟨(u : ↥L), hc, rfl⟩⟩
  have e1 := prodChar_irrMapSubtype (L := L) h.isCyclicTIPair hW i j u
  rw [hveq] at e1
  have e2 := prodChar_irrMapSubtype (L := L) h.isCyclicTIPair hW i (principalIrr ↥W₂) u
  rw [hveq, irrMapSubtype_principal] at e2
  have hval : tauBridge hB hA hD i hj (v : G)
      = h.primeTIbridge σ ζ 1 n i j ⟨(v : G), hD.mem_of_mem (mixedSet_subset_param hA hv)⟩ := by
    rw [tauBridge_def]
    exact dadeZMap_apply_mem hD _ (mixedSet_subset_param hA hv)
  rw [hval,
    show (⟨(v : G), hD.mem_of_mem (mixedSet_subset_param hA hv)⟩ : ↥L) = ((u : ↥L)) from rfl,
    h.primeTIbridge_apply_of_mem_cyclicTIset hB i hj (v := u) huV, e1, e2, Int.cast_one]

omit [Fintype G] [Fintype ↑(Irr ↥W₁)] [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem cfInner_primeTIbridge_mem (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hS₁ : S₁ ⊆ indFam K (Irr ↥K \ {1}) ∩ Irr ↥L) {ξ : ↥L → ℂ} (hξ : ξ ∈ S₁)
    (i : Irr ↥W₁) (j : Irr ↥W₂) [Decidable (ξ = ζ)] :
    cfInner (h.primeTIbridge σ ζ 1 n i j) ξ = -(if ξ = ζ then (n : ℂ) else 0) := by
  classical
  have hξind : ξ ∈ indFam K (Irr ↥K) := indFam_mono K Set.sdiff_subset (hS₁ hξ).1
  have hξIrr : ξ ∈ Irr ↥L := (hS₁ hξ).2
  have h0 : ∀ m : Irr ↥W₂, cfInner (h.primeTIirr σ i m) ξ = 0 := fun m => by
    have hz := h.cfInner_primeTIirr_eq_zero_of_mem_indFam hB.isometry hξind hξIrr i m
    rw [← conj_cfInner, hz, map_zero]
  rw [h.cfInner_primeTIbridge_left, h0 j, h0 (principalIrr ↥W₂),
    cfInner_eq_ite_of_mem_Irr hB.mem_Irr hξIrr]
  by_cases hc : ξ = ζ
  · rw [ite_eq_left hc, ite_eq_left hc.symm]; ring
  · rw [ite_eq_right hc, ite_eq_right (fun hcc => hc hcc.symm)]; ring

omit [Fintype G] [Fintype ↑(Irr ↥W₁)] [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [Fintype ↥(W₁ ⊔ W₂)]
  [K.Normal] in
include h in
theorem mem_dadeZDomain_of_mem_charSpanZero
    (hS₁ : S₁ ⊆ indFam K (Irr ↥K \ {1}) ∩ Irr ↥L)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    {f : ↥L → ℂ} (hf : f ∈ charSpanZero S₁) : f ∈ dadeZDomain L A₀ :=
  mem_dadeZDomain.2
    ⟨Submodule.span_le.2 (fun _ hx => Irr_subset_virtualChars (hS₁ hx).2) (charSpanZero_le _ hf),
      fun x hx => PrimeDadeCommonError.eq_zero_of_mem_charSpanZero_of_notMem (h := h)
        (fun _ hx => (hS₁ hx).1) hA ⟨f, hf⟩ x hx⟩

omit [Fintype ↑(Irr ↥W₁)] [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] in
omit [K.Normal] in
theorem cfInner_tauBridge_nu (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hS₁ : S₁ ⊆ indFam K (Irr ↥K \ {1}) ∩ Irr ↥L)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T)
    (hτ₁ : ∀ (f : Submodule.span ℤ S₁) (F : dadeDomain L A₀), (f : ↥L → ℂ) = (F : ↥L → ℂ) →
      (ν₁ f : G → ℂ) = ((dadeMap hD F : classFun G) : G → ℂ))
    (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂)
    {f : ↥L → ℂ} (hf : f ∈ charSpanZero S₁) :
    cfInner (tauBridge hB hA hD i hj) (ν₁ ⟨f, charSpanZero_le _ hf⟩ : G → ℂ)
      = cfInner (h.primeTIbridge σ ζ 1 n i j) f := by
  have hfZ : f ∈ dadeZDomain L A₀ := mem_dadeZDomain_of_mem_charSpanZero (h := h) hS₁ hA hf
  have hnu : (ν₁ ⟨f, charSpanZero_le _ hf⟩ : G → ℂ)
      = ((dadeZMap hD ⟨f, hfZ⟩ : charSpanZero (Irr G)) : G → ℂ) := by
    rw [coe_dadeZMap]
    exact hτ₁ _ ⟨f, mem_dadeDomain_of_mem_dadeZDomain hfZ⟩ rfl
  rw [tauBridge_def, hnu, cfInner_dadeZMap]

omit [Fintype ↑(Irr ↥W₁)] [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem cfInner_tauBridge_nu_mem (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hS₁ : S₁ ⊆ indFam K (Irr ↥K \ {1}) ∩ Irr ↥L)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T)
    (hτ₁ : ∀ (f : Submodule.span ℤ S₁) (F : dadeDomain L A₀), (f : ↥L → ℂ) = (F : ↥L → ℂ) →
      (ν₁ f : G → ℂ) = ((dadeMap hD F : classFun G) : G → ℂ))
    (hdeg : ∀ χ ∈ S₁, χ 1 = (Nat.card ↥W₁ : ℂ)) (hζS₁ : ζ ∈ S₁)
    {ξ : ↥L → ℂ} (hξ : ξ ∈ S₁) (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂)
    [Decidable (ξ = ζ)] :
    cfInner (tauBridge hB hA hD i hj) (ν₁ ⟨ξ, Submodule.subset_span hξ⟩ : G → ℂ)
      = cfInner (tauBridge hB hA hD i hj) (ν₁ ⟨ζ, Submodule.subset_span hζS₁⟩ : G → ℂ)
        + (n : ℂ) - (if ξ = ζ then (n : ℂ) else 0) := by
  classical
  have hz : ζ - ξ ∈ charSpanZero S₁ :=
    mem_charSpanZero.2 ⟨sub_mem (Submodule.subset_span hζS₁) (Submodule.subset_span hξ), by
      simp [hdeg ζ hζS₁, hdeg ξ hξ]⟩
  have hsplit : (⟨ζ - ξ, charSpanZero_le _ hz⟩ : Submodule.span ℤ S₁)
      = ⟨ζ, Submodule.subset_span hζS₁⟩ - ⟨ξ, Submodule.subset_span hξ⟩ := Subtype.ext rfl
  have hadd : (ν₁ ⟨ζ - ξ, charSpanZero_le _ hz⟩ : G → ℂ)
      = (ν₁ ⟨ζ, Submodule.subset_span hζS₁⟩ : G → ℂ)
        - (ν₁ ⟨ξ, Submodule.subset_span hξ⟩ : G → ℂ) := by
    rw [hsplit, map_sub, Submodule.coe_sub]
  have hkey := cfInner_tauBridge_nu (ν₁ := ν₁) hB hS₁ hA hD hτ₁ i hj hz
  rw [hadd, cfInner_sub_right, cfInner_sub_right, h.cfInner_primeTIbridge_zeta hB i j,
    cfInner_primeTIbridge_mem hB hS₁ hξ i j] at hkey
  linear_combination -hkey

omit [Fintype ↑(Irr ↥W₁)] [Fintype ↥(W₁ ⊔ W₂)] in
include h in
theorem isOrthogonal_nu_prodCharEta (hodd : Odd (Nat.card G))
    (hS₁ : S₁ ⊆ indFam K (Irr ↥K \ {1}) ∩ Irr ↥L)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T)
    (hW : IsCyclicTIPair ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype))
    (hω : IsCyclicTIIsometry ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype) ω)
    (hS₁star : ∀ χ ∈ S₁, star χ ∈ S₁)
    (hνiso : ∀ f g : Submodule.span ℤ S₁,
      cfInner (ν₁ f : G → ℂ) (ν₁ g : G → ℂ) = cfInner (f : ↥L → ℂ) (g : ↥L → ℂ))
    (hτ₁ : ∀ (f : Submodule.span ℤ S₁) (F : dadeDomain L A₀), (f : ↥L → ℂ) = (F : ↥L → ℂ) →
      (ν₁ f : G → ℂ) = ((dadeMap hD F : classFun G) : G → ℂ))
    {ξ : ↥L → ℂ} (hξS : ξ ∈ S₁)
    (k : Irr ↥(W₁.map L.subtype)) (l : Irr ↥(W₂.map L.subtype)) :
    IsOrthogonal (ν₁ ⟨ξ, Submodule.subset_span hξS⟩ : G → ℂ) (hW.prodCharEta ω k l) :=
  CoherentCore.isOrthogonal_nu_prodCharEta hodd hW (Subgroup.map_mono h.right_le)
    (by rw [← Subgroup.map_inf_eq W₁ K L.subtype L.subtype_injective, inf_comm, h.inf_eq_bot,
      Subgroup.map_bot]) hω hD (mixedSet_subset_param hA)
    (fun _ hx => PrimeDadePivot.indFam_sdiff_subset_indFamDetect_top K (hS₁ hx).1)
    hS₁star hνiso
    (fun f x hx => PrimeDadeCommonError.eq_zero_of_mem_charSpanZero_of_notMem (h := h)
      (fun _ hx => (hS₁ hx).1) hA f x hx) hτ₁ hξS (hS₁ hξS).2 k l

omit [Fintype ↑(Irr ↥W₁)] [Fintype ↥(W₁ ⊔ W₂)] in
include h in
theorem nu_apply_eq_zero_of_mem_mixedSet (hodd : Odd (Nat.card G))
    (hS₁ : S₁ ⊆ indFam K (Irr ↥K \ {1}) ∩ Irr ↥L)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T)
    (hW : IsCyclicTIPair ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype))
    (hω : IsCyclicTIIsometry ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype) ω)
    (hS₁star : ∀ χ ∈ S₁, star χ ∈ S₁)
    (hνiso : ∀ f g : Submodule.span ℤ S₁,
      cfInner (ν₁ f : G → ℂ) (ν₁ g : G → ℂ) = cfInner (f : ↥L → ℂ) (g : ↥L → ℂ))
    (hτ₁ : ∀ (f : Submodule.span ℤ S₁) (F : dadeDomain L A₀), (f : ↥L → ℂ) = (F : ↥L → ℂ) →
      (ν₁ f : G → ℂ) = ((dadeMap hD F : classFun G) : G → ℂ))
    {ξ : ↥L → ℂ} (hξS : ξ ∈ S₁) {v : G}
    (hv : v ∈ cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype)) :
    (ν₁ ⟨ξ, Submodule.subset_span hξS⟩ : G → ℂ) v = 0 :=
  CoherentCore.nu_apply_eq_zero_of_mem_cyclicTIDiff hodd hW (Subgroup.map_mono h.right_le)
    (by rw [← Subgroup.map_inf_eq W₁ K L.subtype L.subtype_injective, inf_comm, h.inf_eq_bot,
      Subgroup.map_bot]) hω hD (mixedSet_subset_param hA)
    (fun _ hx => PrimeDadePivot.indFam_sdiff_subset_indFamDetect_top K (hS₁ hx).1)
    hS₁star hνiso
    (fun f x hx => PrimeDadeCommonError.eq_zero_of_mem_charSpanZero_of_notMem (h := h)
      (fun _ hx => (hS₁ hx).1) hA f x hx) hτ₁ hξS (hS₁ hξS).2 hv

theorem exists_bijective_fin_apply_zero_eq {α : Type*} {S : Set α} (hS : S.Finite)
    {x : α} (hx : x ∈ S) {N : ℕ} (hcard : S.ncard = N) (hN : 0 < N) :
    ∃ f : Fin N → ↥S, Function.Bijective f ∧ f ⟨0, hN⟩ = ⟨x, hx⟩ := by
  have hfin : Finite ↥S := hS
  have hc : Nat.card ↥S = N := by rw [Nat.card_coe_set_eq, hcard]
  let g : ↥S ≃ Fin N := (Finite.equivFin ↥S).trans (finCongr hc)
  refine ⟨fun r => g.symm (Equiv.swap (g ⟨x, hx⟩) ⟨0, hN⟩ r), ?_, ?_⟩
  · exact (g.symm.bijective).comp (Equiv.swap _ _).bijective
  · simp

omit [Fintype ↑(Irr ↥W₁)] [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem isOrthonormalFamily_nu (hS₁ : S₁ ⊆ indFam K (Irr ↥K \ {1}) ∩ Irr ↥L)
    (hν₁ : IsCoherentWith S₁ τ₁ ν₁) {N : ℕ} {f : Fin N → ↥S₁} (hf : Function.Injective f) :
    IsOrthonormalFamily (fun r => (ν₁ ⟨(f r : ↥L → ℂ),
      Submodule.subset_span (f r).2⟩ : G → ℂ)) := by
  classical
  rw [isOrthonormalFamily_iff]
  intro r s
  rw [hν₁.inner_eq]
  have hrIrr : ((f r : ↥L → ℂ)) ∈ Irr ↥L := (hS₁ (f r).2).2
  have hsIrr : ((f s : ↥L → ℂ)) ∈ Irr ↥L := (hS₁ (f s).2).2
  rw [show ((⟨(f r : ↥L → ℂ), Submodule.subset_span (f r).2⟩ :
      Submodule.span ℤ S₁) : ↥L → ℂ) = (f r : ↥L → ℂ) from rfl,
    show ((⟨(f s : ↥L → ℂ), Submodule.subset_span (f s).2⟩ :
      Submodule.span ℤ S₁) : ↥L → ℂ) = (f s : ↥L → ℂ) from rfl,
    cfInner_eq_ite_of_mem_Irr hrIrr hsIrr]
  by_cases hrs : r = s
  · rw [ite_eq_left hrs, ite_eq_left (by rw [hrs])]
  · rw [ite_eq_right hrs, ite_eq_right fun hc => hrs (hf (Subtype.ext hc))]

omit [Group G] [Fintype ↥L] [Fintype ↥(W₁ ⊔ W₂)] [Fintype ↑(Irr ↥W₁)]
  [Fintype ↥((W₁ ⊔ W₂).map L.subtype)] [K.Normal] in
theorem sum_smul_eq_of_cfInner_eq {N : ℕ} {e : Fin N → G → ℂ} {f : G → ℂ} {r₁ : Fin N} {a : ℤ}
    (hcoeff : ∀ r, cfInner f (e r) = (a : ℂ) - (if r = r₁ then (N : ℂ) else 0)) :
    ∑ r, cfInner f (e r) • e r = (a : ℂ) • (∑ r, e r) - (N : ℂ) • e r₁ := by
  classical
  rw [Finset.sum_congr rfl fun r _ => by rw [hcoeff r], Finset.smul_sum]
  rw [Finset.sum_congr rfl fun r (_ : r ∈ Finset.univ) =>
    sub_smul (a : ℂ) (if r = r₁ then (N : ℂ) else 0) (e r), Finset.sum_sub_distrib]
  congr 1
  rw [Finset.sum_eq_single_of_mem r₁ (Finset.mem_univ r₁)]
  · rw [ite_eq_left rfl]
  · intro s _ hs
    rw [ite_eq_right hs, zero_smul]

theorem tauBridge_eq_prodCharEta_sub (hodd : Odd (Nat.card G))
    (hB : h.IsUniformBridgeData σ ζ d n 1)
    (hA : (fun x : ↥L => (x : G)) '' primeTIbridgeSupport K W₁ W₂ ⊆ A₀)
    (hD : IsDadeData L A₀ T)
    (hstab : {g : G | (fun x => g⁻¹ * x * g) ''
        cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype)
      = cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype)}
      = (((W₁ ⊔ W₂).map L.subtype : Subgroup G) : Set G))
    (hdisj : ∀ g ∉ (W₁ ⊔ W₂).map L.subtype,
      (fun x => g⁻¹ * x * g) ''
          cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype)
        ∩ cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype) = ∅)
    (hω : IsCyclicTIIsometry ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype) ω)
    (hprime₁ : (Nat.card ↥W₁).Prime) (hprime₂ : (Nat.card ↥W₂).Prime)
    (hS₁ : S₁ ⊆ indFam K (Irr ↥K \ {1}) ∩ Irr ↥L)
    (hS₁star : ∀ χ ∈ S₁, star χ ∈ S₁) (hζS₁ : ζ ∈ S₁)
    (hncard : (S₁.ncard : ℤ) = n)
    (hdeg : ∀ χ ∈ S₁, χ 1 = (Nat.card ↥W₁ : ℂ))
    (hν₁ : IsCoherentWith S₁ τ₁ ν₁)
    (hτ₁ : ∀ (f : Submodule.span ℤ S₁) (F : dadeDomain L A₀), (f : ↥L → ℂ) = (F : ↥L → ℂ) →
      (ν₁ f : G → ℂ) = ((dadeMap hD F : classFun G) : G → ℂ))
    (hpsi : tauPrincipalRowSub hB hA hD
      = (h.isCyclicTIPair_map_subtype hstab hdisj).prodCharEtaColSum ω
          (principalIrr ↥(W₂.map L.subtype)) - (ν₁ ⟨ζ, Submodule.subset_span hζS₁⟩ : G → ℂ))
    (i : Irr ↥W₁) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    tauBridge hB hA hD i hj
      = (h.isCyclicTIPair_map_subtype hstab hdisj).prodCharEta ω (irrMapSubtype L W₁ i)
            (irrMapSubtype L W₂ j)
        - (h.isCyclicTIPair_map_subtype hstab hdisj).prodCharEta ω (irrMapSubtype L W₁ i)
            (principalIrr ↥(W₂.map L.subtype))
        - (n : ℂ) • (ν₁ ⟨ζ, Submodule.subset_span hζS₁⟩ : G → ℂ) := by
  classical
  set hW := h.isCyclicTIPair_map_subtype hstab hdisj with hWdef
  set φ : G → ℂ := tauBridge hB hA hD i hj with hφdef
  set N : ℕ := S₁.ncard with hN
  have hn2 : 2 ≤ n := hB.two_le
  have hNn : (N : ℤ) = n := hncard
  have hN2 : 2 ≤ N := by omega
  have hNpos : 0 < N := by omega
  have hNC : (N : ℂ) = (n : ℂ) := by exact_mod_cast congrArg (fun z : ℤ => (z : ℂ)) hNn
  have hS₁fin : S₁.Finite := Set.finite_of_ncard_ne_zero (by omega)
  obtain ⟨fe, hfebij, hfe0⟩ :=
    exists_bijective_fin_apply_zero_eq hS₁fin hζS₁ (N := N) rfl hNpos
  set r₁ : Fin N := ⟨0, hNpos⟩ with hr₁
  set e : Fin N → G → ℂ :=
    fun r => (ν₁ ⟨(fe r : ↥L → ℂ), Submodule.subset_span (fe r).2⟩ : G → ℂ) with hedef
  have her₁ : e r₁ = (ν₁ ⟨ζ, Submodule.subset_span hζS₁⟩ : G → ℂ) := by
    rw [hedef]; simp only [hfe0]
  have he : IsOrthonormalFamily e := isOrthonormalFamily_nu hS₁ hν₁ hfebij.1
  have hemem : ∀ r, e r ∈ Submodule.span ℤ (Irr G) := fun r =>
    virtualChars_le_span_Irr (ν₁ _).2
  have heη : ∀ (r : Fin N) (k : Irr ↥(W₁.map L.subtype)) (l : Irr ↥(W₂.map L.subtype)),
      IsOrthogonal (e r) (hW.prodCharEta ω k l) := fun r k l =>
    isOrthogonal_nu_prodCharEta (h := h) hodd hS₁ hA hD hW hω hS₁star hν₁.inner_eq hτ₁
      (fe r).2 k l
  have heV : ∀ r, ∀ x ∈ cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype)
      (W₂.map L.subtype), e r x = 0 := fun r x hx =>
    nu_apply_eq_zero_of_mem_mixedSet (h := h) hodd hS₁ hA hD hW hω hS₁star hν₁.inner_eq hτ₁
      (fe r).2 hx
  obtain ⟨c, hc⟩ := exists_int_cfInner_of_mem_span_Irr
    (mem_span_Irr_of_mem_virtualChars (tauBridge_mem_virtualChars hB hA hD i hj))
    (hemem r₁)
  set a : ℤ := c + (N : ℤ) with ha
  have hindex : ∀ r : Fin N, ((fe r : ↥L → ℂ) = ζ) ↔ r = r₁ := by
    intro r
    refine ⟨fun hr => hfebij.1 (by rw [hfe0]; exact Subtype.ext hr), fun hr => ?_⟩
    rw [hr, hfe0]
  have hcoeff : ∀ r, cfInner φ (e r) = (a : ℂ) - (if r = r₁ then (N : ℂ) else 0) := by
    intro r
    have hkey := cfInner_tauBridge_nu_mem (ν₁ := ν₁) hB hS₁ hA hD hτ₁ hdeg hζS₁ (fe r).2 i hj
    rw [← her₁, ← hφdef] at hkey
    rw [hedef, hkey, hc, ha]
    by_cases hr : r = r₁
    · rw [ite_eq_left hr, ite_eq_left ((hindex r).2 hr)]
      push_cast
      rw [hNC]
    · rw [ite_eq_right hr, ite_eq_right (fun hcc => hr ((hindex r).1 hcc))]
      push_cast
      rw [hNC]
  have hproj : ∑ r, cfInner φ (e r) • e r = (a : ℂ) • (∑ r, e r) - (N : ℂ) • e r₁ :=
    sum_smul_eq_of_cfInner_eq hcoeff
  obtain ⟨β, hβeq, -, hβreal, hβ1⟩ := PrimeDadeCommonError.exists_common_bridgeError
    hodd hB hA hD hstab hdisj hω hprime₁ hprime₂ hS₁ hS₁star hζS₁ hncard hdeg hν₁ hτ₁
  have hβval : β = φ - hW.prodCharEta ω (irrMapSubtype L W₁ i) (irrMapSubtype L W₂ j)
      + hW.prodCharEta ω (irrMapSubtype L W₁ i) (principalIrr ↥(W₂.map L.subtype))
      + (N : ℂ) • e r₁ := by
    rw [← hβeq i j hj, PrimeDadeCommonError.bridgeError_apply, hφdef,
      tauBridge_eq_dadeMap, her₁, hNC]
  have hjmap : irrMapSubtype L W₂ j ≠ principalIrr ↥(W₂.map L.subtype) := by
    intro hcc
    exact hj (irrMapSubtype_injective L W₂ (hcc.trans (irrMapSubtype_principal L W₂).symm))
  have hφmem : φ ∈ Submodule.span ℤ (Irr G) :=
    mem_span_Irr_of_mem_virtualChars (tauBridge_mem_virtualChars hB hA hD i hj)
  have hφnorm : cfInner φ φ = 2 + (N : ℂ) ^ 2 := by
    rw [hφdef, cfInner_self_tauBridge, hNC]
  have hψ : cfInner (hW.prodCharEtaColSum ω (principalIrr ↥(W₂.map L.subtype)) - e r₁) φ
      = (N : ℂ) - 1 := by
    rw [her₁, ← hpsi, hφdef, cfInner_tauPrincipalRowSub_tauBridge, hNC]
  have hφV : ∀ v : ↥((W₁ ⊔ W₂).map L.subtype),
      (v : G) ∈ cyclicTIDiff ((W₁ ⊔ W₂).map L.subtype) (W₁.map L.subtype) (W₂.map L.subtype) →
      φ (v : G)
        = hW.prodChar ((irrMapSubtype L W₁ i : Irr ↥(W₁.map L.subtype)) : _ → ℂ)
              ((irrMapSubtype L W₂ j : Irr ↥(W₂.map L.subtype)) : _ → ℂ) v
          - hW.prodChar ((irrMapSubtype L W₁ i : Irr ↥(W₁.map L.subtype)) : _ → ℂ)
              ((principalIrr ↥(W₂.map L.subtype) : Irr ↥(W₂.map L.subtype)) : _ → ℂ) v := by
    intro v hv
    rw [hφdef, tauBridge_apply_of_mem_mixedSet hB hA hD hW i hj v hv, one_mul]
  have hkey := hW.eq_prodCharEta_sub_of_isOrthonormal_of_odd hω hodd hN2 he hemem heη heV
    hjmap (φ := φ) (β := β) (a := a) hφmem hφnorm hproj hψ hφV hβval
    (fun x => Complex.conj_eq_iff_im.1 (hβreal x)) (isOrthogonal_iff.1 hβ1)
  rw [hkey.2, her₁, hNC]

end PrimeDadeLowFamily

end CFSG.FeitThompson

end
