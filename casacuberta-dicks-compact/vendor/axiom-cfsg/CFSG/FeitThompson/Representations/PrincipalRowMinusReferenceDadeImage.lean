/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/PrincipalRowMinusReferenceDadeImage.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoherenceDeterminesUniformBridgeImage
public import CFSG.FeitThompson.Representations.CoherentLocalRowImagesColumnSum
public import CFSG.FeitThompson.Representations.DadeIntegerIsometry
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LocalCharacterRowsRestrictIrreducibly
import CFSG.FeitThompson.Representations.PrimeDadePrincipalRowSmallComplement
public import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
public import CFSG.FeitThompson.Representations.UniformLocalBridgePuncturedSupportNorm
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

section Rows

variable {L : Type*} [Group L] [Fintype L] {K W₁ W₂ : Subgroup L} [Fintype ↥(W₁ ⊔ W₂)]
  [Fintype ↑(Irr ↥W₁)] {σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L} {ζ : L → ℂ} {d n δ : ℤ}
  {h : IsPrimeCyclicTIHyp K W₁ W₂}

theorem sum_primeTIbridge_eq (hB : h.IsUniformBridgeData σ ζ d n δ) (j : Irr ↥W₂) :
    ∑ i : Irr ↥W₁, h.primeTIbridge σ ζ δ n i j
      = h.primeTIrow σ j - (d : ℂ) • ζ
        - (δ : ℂ) • (h.primeTIrow σ (principalIrr ↥W₂) - ζ) := by
  have hcard : (Fintype.card ↑(Irr ↥W₁) : ℂ) = (Nat.card ↥W₁ : ℂ) := by
    rw [← Nat.card_eq_fintype_card, h.isCyclicTIPair.card_Irr_left]
  funext x
  simp only [Finset.sum_apply, h.primeTIbridge_apply, h.primeTIrow_def, Pi.sub_apply,
    Pi.smul_apply, smul_eq_mul, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul, hcard]
  linear_combination (ζ x) * hB.sub_eq_complex

end Rows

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
theorem primeTIrow_principal_sub_mem_dadeZDomain :
    h.primeTIrow σ (principalIrr ↥W₂) - ζ ∈ dadeZDomain L A := by
  refine mem_dadeZDomain.2 ⟨mem_virtualChars_of_mem_span_Irr
    (h.primeTIrow_sub_mem_span_Irr hC.local_data.isometry hC.local_data.mem_indFam),
    fun x hx => ?_⟩
  refine h.primeTIrow_sub_apply_eq_zero hC.local_data.isometry hC.local_data.mem_indFam
    hC.local_data.apply_one (fun hmem => hx ?_)
  exact hC.image_puncturedCore_subset ⟨x, hmem, rfl⟩

noncomputable def tauPrincipalRowSub
    (hC : IsUniformBridgeCoherenceData h σ ζ d n δ A T ω ν) : G → ℂ :=
  ((dadeZMap hC.isDadeData ⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ,
    hC.primeTIrow_principal_sub_mem_dadeZDomain⟩ : charSpanZero (Irr G)) : G → ℂ)

omit [K.Normal] in
theorem tauPrincipalRowSub_def : hC.tauPrincipalRowSub
    = ((dadeZMap hC.isDadeData ⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ,
      hC.primeTIrow_principal_sub_mem_dadeZDomain⟩ : charSpanZero (Irr G)) : G → ℂ) := (rfl)

omit [K.Normal] in
include hC in
theorem tauPrincipalRowSub_mem_virtualChars : hC.tauPrincipalRowSub ∈ virtualChars G :=
  dadeZMap_mem_virtualChars hC.isDadeData _

omit [K.Normal] in
include hC in
theorem cfInner_self_tauPrincipalRowSub :
    cfInner hC.tauPrincipalRowSub hC.tauPrincipalRowSub = (Nat.card ↥W₁ : ℂ) + 1 := by
  rw [tauPrincipalRowSub, cfInner_dadeZMap]
  exact h.cfInner_self_primeTIrow_sub hC.local_data.isometry hC.local_data.mem_indFam
    hC.local_data.mem_Irr

omit [Fintype ↑(Irr ↥W₁)] in
include hC in
theorem coe_nu_eq_dadeZMap {f : ↥L → ℂ} (hf : f ∈ charSpanZero (indFam K (Irr ↥K \ {1}))) :
    (ν ⟨f, charSpanZero_le _ hf⟩ : G → ℂ)
      = ((dadeZMap hC.isDadeData ⟨f, hC.mem_dadeZDomain_of_mem_charSpanZero hf⟩ :
          charSpanZero (Irr G)) : G → ℂ) := by
  rw [coe_dadeZMap]
  exact hC.nu_eq_tau _ ⟨f, mem_dadeDomain_of_mem_dadeZDomain
    (hC.mem_dadeZDomain_of_mem_charSpanZero hf)⟩ rfl

include hC in
theorem smul_tauPrincipalRowSub {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    (δ : ℂ) • hC.tauPrincipalRowSub
      = hC.nuRow hj - (d : ℂ) • hC.nuZeta - ∑ i : Irr ↥W₁, hC.tauBridge i hj := by
  have hf := primeTIrow_sub_smul_zeta_mem_charSpanZero hC.local_data hj
  have key : δ • (⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ,
        hC.primeTIrow_principal_sub_mem_dadeZDomain⟩ : dadeZDomain L A)
      = ⟨h.primeTIrow σ j - (d : ℂ) • ζ, hC.mem_dadeZDomain_of_mem_charSpanZero hf⟩
        - ∑ i : Irr ↥W₁, (⟨h.primeTIbridge σ ζ δ n i j,
            primeTIbridge_mem_dadeZDomain hC.local_data hC.image_subset i hj⟩ :
              dadeZDomain L A) := by
    refine Subtype.ext ?_
    push_cast
    rw [sum_primeTIbridge_eq hC.local_data j,
      show (δ : ℂ) • (h.primeTIrow σ (principalIrr ↥W₂) - ζ)
        = δ • (h.primeTIrow σ (principalIrr ↥W₂) - ζ) from Int.cast_smul_eq_zsmul _ _ _]
    abel
  have hmap := congrArg (fun z : charSpanZero (Irr G) => (z : G → ℂ))
    (congrArg (dadeZMap hC.isDadeData) key)
  simp only [map_zsmul, map_sub, map_sum] at hmap
  push_cast at hmap
  rw [tauPrincipalRowSub, hC.nuRow_sub_smul_nuZeta hj, hC.coe_nu_eq_dadeZMap hf]
  simp only [hC.tauBridge_def]
  rw [show (δ : ℂ) • ((dadeZMap hC.isDadeData ⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ,
      hC.primeTIrow_principal_sub_mem_dadeZDomain⟩ : charSpanZero (Irr G)) : G → ℂ)
    = δ • ((dadeZMap hC.isDadeData ⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ,
      hC.primeTIrow_principal_sub_mem_dadeZDomain⟩ : charSpanZero (Irr G)) : G → ℂ) from
      Int.cast_smul_eq_zsmul _ _ _]
  exact hmap

include hC in
theorem sum_tauBridge_eq {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    ∑ i : Irr ↥W₁, hC.tauBridge i hj
      = (δ : ℂ) • (∑ i : Irr ↥W₁, hC.etaLocal i j
          - ∑ i : Irr ↥W₁, hC.etaLocal i (principalIrr ↥W₂))
        - ((Nat.card ↥W₁ : ℂ) * (n : ℂ)) • hC.nuZeta := by
  have hcard : (Fintype.card ↑(Irr ↥W₁) : ℂ) = (Nat.card ↥W₁ : ℂ) := by
    rw [← Nat.card_eq_fintype_card, h.isCyclicTIPair.card_Irr_left]
  rw [Finset.sum_congr rfl fun i _ => hC.tauBridge_eq_etaLocal i hj]
  funext x
  simp only [Finset.sum_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, hcard]
  ring

include hC in
theorem tauPrincipalRowSub_eq :
    hC.tauPrincipalRowSub = ∑ i : Irr ↥W₁, hC.etaLocal i (principalIrr ↥W₂) - hC.nuZeta := by
  classical
  have : Fintype ↑(Irr ↥W₂) := Fintype.ofFinite _
  obtain ⟨j, -, hj⟩ := exists_ne_ne_of_isPrimeCyclicTIHyp h (principalIrr ↥W₂)
  have hkey := hC.smul_tauPrincipalRowSub hj
  rw [hC.sum_tauBridge_eq hj, hC.nuRow_eq_smul_sum_etaLocal hj] at hkey
  have hδ : (δ : ℂ) * (δ : ℂ) = 1 := hC.local_data.sign_sq
  have hd := hC.local_data.sub_eq_complex
  funext x
  have hx := congrFun hkey x
  simp only [Pi.sub_apply, Pi.smul_apply, Finset.sum_apply, smul_eq_mul] at hx ⊢
  linear_combination (δ : ℂ) * hx
    - (hC.tauPrincipalRowSub x - (∑ i : Irr ↥W₁, hC.etaLocal i (principalIrr ↥W₂) x)
        + hC.nuZeta x) * hδ
    - (δ : ℂ) * hC.nuZeta x * hd

include hC in
theorem dadeZMap_primeTIrow_principal_sub_eq :
    ((dadeZMap hC.isDadeData ⟨h.primeTIrow σ (principalIrr ↥W₂) - ζ,
        hC.primeTIrow_principal_sub_mem_dadeZDomain⟩ : charSpanZero (Irr G)) : G → ℂ)
      = ∑ i : Irr ↥W₁, hC.isCyclicTIPair.prodCharEta ω (irrMapSubtype L W₁ i)
            (principalIrr ↥(W₂.map L.subtype))
        - (ν ⟨ζ, Submodule.subset_span hC.local_data.mem_indFam⟩ : G → ℂ) := by
  rw [← hC.tauPrincipalRowSub_def, hC.tauPrincipalRowSub_eq, hC.nuZeta_def]
  simp only [hC.etaLocal_def, irrMapSubtype_principal]

end IsUniformBridgeCoherenceData

end CFSG.FeitThompson

end
