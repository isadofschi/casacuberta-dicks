/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/CoherentReferenceImageOddNonzeroOffCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.TotalDadeSupport
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoherenceDeterminesUniformBridgeImage
import CFSG.FeitThompson.Representations.CoherentInducedImageVanishesMixedTI
public import CFSG.FeitThompson.Representations.CoherentLocalRowImagesColumnSum
public import CFSG.FeitThompson.Representations.CyclicTITwoColumnHalfSelection
public import CFSG.FeitThompson.Representations.DadeIntegerIsometry
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LocalCharacterRowsRestrictIrreducibly
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeDadePrincipalRowSmallComplement
public import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
import CFSG.FeitThompson.Representations.PrincipalCyclicTIAxisOddSum
public import CFSG.FeitThompson.Representations.PrincipalRowMinusReferenceDadeImage
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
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
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Ring.RingNF

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

section Transport

variable {G : Type*} [Group G]

theorem irrMapSubtype_surjective (L : Subgroup G) (W : Subgroup ↥L) :
    Function.Surjective (irrMapSubtype L W) := by
  intro j
  refine ⟨⟨(j : ↥(W.map L.subtype) → ℂ) ∘ (mapSubtypeEquiv L W),
    FrobeniusInduction.mem_Irr_comp_mulEquiv j.2 (mapSubtypeEquiv L W)⟩, ?_⟩
  refine Subtype.ext ?_
  rw [coe_irrMapSubtype]
  funext x
  simp

theorem irrMapSubtype_bijective (L : Subgroup G) (W : Subgroup ↥L) :
    Function.Bijective (irrMapSubtype L W) :=
  ⟨irrMapSubtype_injective L W, irrMapSubtype_surjective L W⟩

end Transport

namespace IsUniformBridgeCoherenceData

variable {G : Type*} [Group G] [Fintype G] {L : Subgroup G} [Fintype ↥L]
  {K W₁ W₂ : Subgroup ↥L} [K.Normal] [Fintype ↥(W₁ ⊔ W₂)] [Fintype ↑(Irr ↥W₁)]
  [Fintype ↥((W₁ ⊔ W₂).map L.subtype)]
  {h : IsPrimeCyclicTIHyp K W₁ W₂} {σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun ↥L}
  {ζ : ↥L → ℂ} {d n δ : ℤ} {A : Set G} {T : G → Subgroup G}
  {ω : classFun ↥((W₁ ⊔ W₂).map L.subtype) →ₗ[ℂ] classFun G}
  {ν : Submodule.span ℤ (indFam K (Irr ↥K \ {1})) →+ virtualChars G}
  (hC : IsUniformBridgeCoherenceData h σ ζ d n δ A T ω ν)

omit [K.Normal] in
include hC in
theorem primeTIrow_principal_sub_mem_dadeZDomain_puncturedCore :
    h.primeTIrow σ (principalIrr ↥W₂) - ζ
      ∈ dadeZDomain L ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) := by
  refine mem_dadeZDomain.2 ⟨mem_virtualChars_of_mem_span_Irr
    (h.primeTIrow_sub_mem_span_Irr hC.local_data.isometry hC.local_data.mem_indFam),
    fun x hx => ?_⟩
  exact h.primeTIrow_sub_apply_eq_zero hC.local_data.isometry hC.local_data.mem_indFam
    hC.local_data.apply_one (fun hmem => hx ⟨x, hmem, rfl⟩)

include hC in
theorem tauPrincipalRowSub_apply_eq_zero_of_notMem {g : G}
    (hg : g ∉ totalDadeSupport ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) T) :
    hC.tauPrincipalRowSub g = 0 := by
  have hDB := isDadeData_puncturedCore hC.isDadeData hC.image_puncturedCore_subset
  have hfB : h.primeTIrow σ (principalIrr ↥W₂) - ζ
      ∈ dadeDomain L ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) :=
    mem_dadeDomain_of_mem_dadeZDomain hC.primeTIrow_principal_sub_mem_dadeZDomain_puncturedCore
  have key : hC.tauPrincipalRowSub
      = ((dadeMap hDB ⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ, hfB⟩ : classFun G) : G → ℂ) := by
    rw [hC.tauPrincipalRowSub_def, coe_dadeZMap]
    exact dadeMap_eq_dadeMap_of_subset hC.isDadeData hDB hC.image_puncturedCore_subset hfB _
  rw [key]
  exact dadeMap_eq_zero_of_notMem hDB _ hg

omit [K.Normal] in
include hC in
theorem sum_etaLocal_principal_eq_prodCharEtaColSum :
    ∑ i : Irr ↥W₁, hC.etaLocal i (principalIrr ↥W₂)
      = hC.isCyclicTIPair.prodCharEtaColSum ω (principalIrr ↥(W₂.map L.subtype)) := by
  have : Fintype ↑(Irr ↥(W₁.map L.subtype)) := Fintype.ofFinite _
  rw [hC.isCyclicTIPair.prodCharEtaColSum_eq_sum]
  refine Fintype.sum_bijective (irrMapSubtype L W₁) (irrMapSubtype_bijective L W₁)
    (fun i => hC.etaLocal i (principalIrr ↥W₂))
    (fun i' => hC.isCyclicTIPair.prodCharEta ω i' (principalIrr ↥(W₂.map L.subtype)))
    fun i => ?_
  rw [hC.etaLocal_def, irrMapSubtype_principal]

include hC in
theorem nuZeta_apply_eq_sum_etaLocal {g : G}
    (hg : g ∉ totalDadeSupport ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) T) :
    hC.nuZeta g = ∑ i : Irr ↥W₁, hC.etaLocal i (principalIrr ↥W₂) g := by
  have hkey := congrFun hC.tauPrincipalRowSub_eq g
  rw [hC.tauPrincipalRowSub_apply_eq_zero_of_notMem hg] at hkey
  simp only [Pi.sub_apply, Finset.sum_apply] at hkey
  linear_combination hkey

omit [Fintype ↑(Irr ↥W₁)] in
include hC in
theorem exists_odd_int_nuZeta_apply {g : G}
    (hg : g ∉ totalDadeSupport ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) T)
    (hgc : (orderOf g).Coprime (Nat.card ↥W₁)) :
    ∃ m : ℤ, Odd m ∧ hC.nuZeta g = (m : ℂ) := by
  have := h.isCyclicTIPair.finite_left
  have : Fintype ↑(Irr ↥W₁) := Fintype.ofFinite _
  have hcard : Nat.card ↥(W₁.map L.subtype) = Nat.card ↥W₁ :=
    Subgroup.card_map_of_injective (K := W₁) L.subtype_injective
  obtain ⟨m, hodd, hm⟩ := hC.isCyclicTIPair.exists_odd_int_prodCharEtaColSum hC.omega_isometry
    (g := g) (by rwa [hcard])
  refine ⟨m, hodd, ?_⟩
  rw [hC.nuZeta_apply_eq_sum_etaLocal hg, ← Finset.sum_apply,
    hC.sum_etaLocal_principal_eq_prodCharEtaColSum, hm]

omit [Fintype ↑(Irr ↥W₁)] in
include hC in
theorem one_le_norm_nuZeta_apply {g : G}
    (hg : g ∉ totalDadeSupport ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) T)
    (hgc : (orderOf g).Coprime (Nat.card ↥W₁)) : 1 ≤ ‖hC.nuZeta g‖ := by
  obtain ⟨m, hodd, hm⟩ := hC.exists_odd_int_nuZeta_apply hg hgc
  have hm0 : m ≠ 0 := by rintro rfl; simp at hodd
  rw [hm, Complex.norm_intCast]
  exact_mod_cast Int.one_le_abs hm0

omit [Fintype ↑(Irr ↥W₁)] in
include hC in
theorem nuZeta_apply_ne_zero {g : G}
    (hg : g ∉ totalDadeSupport ((fun x : ↥L => (x : G)) '' ((K : Set ↥L) \ {1})) T)
    (hgc : (orderOf g).Coprime (Nat.card ↥W₁)) : hC.nuZeta g ≠ 0 := by
  intro he
  have hle := hC.one_le_norm_nuZeta_apply hg hgc
  rw [he, norm_zero] at hle
  exact absurd hle (by norm_num)

end IsUniformBridgeCoherenceData

end CFSG.FeitThompson

end
