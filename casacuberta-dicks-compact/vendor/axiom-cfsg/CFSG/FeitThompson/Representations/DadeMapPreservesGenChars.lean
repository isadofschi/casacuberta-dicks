/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/DadeMapPreservesGenChars.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.DadeMapInductionExpansion
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.DadeSubsetSemidirectProduct
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
import CFSG.FeitThompson.Representations.InductionMulRestrictedClassFun
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.NormalInducedCharactersOrthogonal
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
import CFSG.FeitThompson.Representations.ProjectedRestrictionGenChars
import CFSG.FeitThompson.Representations.VirtualCharacterIntegerCoefficients
import CFSG.FeitThompson.Representations.VirtualCharacterNormCyclicGenerators
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {G : Type*} [Group G] {L : Subgroup G} {A : Set G} {H : G → Subgroup G}

theorem mem_dadeDomain_of_mem_span_Irr {f : ↥L → ℂ} (hf : f ∈ Submodule.span ℤ (Irr ↥L))
    (hf0 : ∀ x : ↥L, (x : G) ∉ A → f x = 0) : f ∈ dadeDomain L A :=
  mem_dadeDomain.2 ⟨mem_classFun_of_mem_span_Irr hf, hf0⟩

theorem dadeExpansionTerm_mem_span_Irr [Fintype G] (hD : IsDadeData L A H) {f : ↥L → ℂ}
    (hf : f ∈ Submodule.span ℤ (Irr ↥L)) {B : Set G} (hB : B.Nonempty) (hBA : B ⊆ A) :
    dadeExpansionTerm hD f B ∈ Submodule.span ℤ (Irr G) := by
  have hterm : dadeExpansionTerm hD f B
      = ((-1 : ℤ) ^ (B.ncard + 1)) •
        InducedCharacterConstruction.indClassFun (dadeSubsetGroup H L B)
          (dadePullback (hD.dadeProj hBA hB) f) := by
    funext g
    rw [dadeExpansionTerm_of_mem hD f hB hBA,
      NormalInducedFamily.indClassFun_inducedCharacterConstruction_eq]
    simp [zsmul_eq_mul]
  rw [hterm]
  exact Submodule.smul_mem _ _
    (InducedCharacterConstruction.indClassFun_mem_span_Irr
      (hD.dadePullback_mem_span_Irr hBA hB hf))

theorem IsDadeData.dadeMap_mem_span_Irr [Finite G] (hD : IsDadeData L A H) {f : ↥L → ℂ}
    (hfD : f ∈ dadeDomain L A) (hf : f ∈ Submodule.span ℤ (Irr ↥L)) :
    ((dadeMap hD ⟨f, hfD⟩ : classFun G) : G → ℂ) ∈ Submodule.span ℤ (Irr G) := by
  classical
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨T, hT⟩ := exists_isDadeSubsetTransversal hD
  have hTfin : T.Finite := Set.toFinite _
  have hsum : (fun g => ∑ᶠ B ∈ T, dadeExpansionTerm hD f B g)
      = ∑ B ∈ hTfin.toFinset, dadeExpansionTerm hD f B := by
    funext g
    rw [finsum_mem_eq_finite_toFinset_sum _ hTfin, Finset.sum_apply]
  rw [hD.dadeMap_apply_eq_finsum_dadeExpansionTerm hT ⟨f, hfD⟩, hsum]
  refine Submodule.sum_mem _ fun B hB => ?_
  obtain ⟨hB1, hB2⟩ := mem_dadeNonemptySubsets_iff.1 (hT.subset (hTfin.mem_toFinset.1 hB))
  exact dadeExpansionTerm_mem_span_Irr hD hf hB1 hB2

theorem IsDadeData.dadeMap_mem_virtualChars [Finite G] (hD : IsDadeData L A H) {f : ↥L → ℂ}
    (hfD : f ∈ dadeDomain L A) (hf : f ∈ Submodule.span ℤ (Irr ↥L)) :
    ((dadeMap hD ⟨f, hfD⟩ : classFun G) : G → ℂ) ∈ virtualChars G :=
  span_Irr_le_virtualChars (hD.dadeMap_mem_span_Irr hfD hf)

theorem IsDadeData.dadeMap_mem_span_Irr_of_eq_zero [Finite G] (hD : IsDadeData L A H) {f : ↥L → ℂ}
    (hf : f ∈ Submodule.span ℤ (Irr ↥L)) (hf0 : ∀ x : ↥L, (x : G) ∉ A → f x = 0) :
    ((dadeMap hD ⟨f, mem_dadeDomain_of_mem_span_Irr hf hf0⟩ : classFun G) : G → ℂ)
      ∈ Submodule.span ℤ (Irr G) :=
  hD.dadeMap_mem_span_Irr _ hf

end CFSG.FeitThompson
