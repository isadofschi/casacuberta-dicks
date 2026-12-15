/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/FieldNineSymmetricSix.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinates
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.BasicFacts
public import CFSG.LocalAnalysis.ComponentInitial.FieldNineSymmetricSixModel
public import CFSG.LocalAnalysis.ComponentInitial.FieldNineSymmetricSixTransport
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Cardinality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Action.Pointwise.Finset
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Concrete
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

public noncomputable section

namespace CFSG.LocalAnalysis.ComponentInitial

namespace FieldNine

open Equiv Subgroup CFSG.ComponentClassification.CatalogueSchreierLinearTwo
open scoped Pointwise

section Normalizer

variable {K : Type*} [Field K]

theorem fieldExtension_mul_translation (σ : K ≃+* K) (b : K) :
    fieldExtension K σ * translation K b = translation K (σ b) * fieldExtension K σ := by
  refine Equiv.ext fun x => ?_
  cases x with
  | none => rfl
  | some y =>
    simp only [Perm.mul_apply, translation_some, fieldExtension_some, map_add]

theorem fieldExtension_mul_inversion (σ : K ≃+* K) :
    fieldExtension K σ * inversion K = inversion K * fieldExtension K σ := by
  refine Equiv.ext fun x => ?_
  cases x with
  | none =>
    simp only [Perm.mul_apply, inversion_none, fieldExtension_none, fieldExtension_some, map_zero]
  | some y =>
    by_cases hy : y = 0
    · subst hy
      simp only [Perm.mul_apply, inversion_zero, fieldExtension_none, fieldExtension_some,
        map_zero]
    · have hσy : σ y ≠ 0 := (map_ne_zero σ).2 hy
      simp only [Perm.mul_apply, inversion_nonzero K y hy, inversion_nonzero K (σ y) hσy,
        fieldExtension_some, map_neg, map_inv₀]

theorem fieldExtension_mul_self {σ : K ≃+* K} (hσ : ∀ x, σ (σ x) = x) :
    fieldExtension K σ * fieldExtension K σ = 1 := by
  refine Equiv.ext fun x => ?_
  cases x with
  | none => rfl
  | some y => simp only [Perm.mul_apply, fieldExtension_some, hσ, Perm.one_apply]

theorem conj_mem_coordinateG (σ : K ≃+* K) {x : Perm (Omega K)} (hx : x ∈ coordinateG K) :
    fieldExtension K σ * x * (fieldExtension K σ)⁻¹ ∈ coordinateG K := by
  have hle : coordinateG K ≤
      (coordinateG K).comap (MulAut.conj (fieldExtension K σ)).toMonoidHom := by
    refine (closure_le _).2 fun y hy => ?_
    rw [SetLike.mem_coe, mem_comap, MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    rcases hy with ⟨b, rfl⟩ | hy
    · rw [fieldExtension_mul_translation, mul_inv_cancel_right]
      exact subset_closure (Or.inl ⟨σ b, rfl⟩)
    · rw [Set.mem_singleton_iff] at hy
      subst hy
      rw [fieldExtension_mul_inversion, mul_inv_cancel_right]
      exact subset_closure (Or.inr rfl)
  exact hle hx

theorem fieldExtension_mem_normalizer {σ : K ≃+* K} (hσ : ∀ x, σ (σ x) = x) :
    fieldExtension K σ ∈ normalizer (coordinateG K : Set (Perm (Omega K))) := by
  have hs := fieldExtension_mul_self hσ
  have hinv : (fieldExtension K σ)⁻¹ = fieldExtension K σ := inv_eq_of_mul_eq_one_right hs
  rw [mem_normalizer_iff]
  intro h
  refine ⟨conj_mem_coordinateG σ, fun hh => ?_⟩
  have h1 := conj_mem_coordinateG σ hh
  rwa [hinv, ← mul_assoc, ← mul_assoc, hs, one_mul, mul_assoc, hs, mul_one] at h1

theorem card_closure_le [Finite K] {σ : K ≃+* K} (hσ : ∀ x, σ (σ x) = x) :
    Nat.card (closure ((coordinateG K : Set (Perm (Omega K))) ∪ {fieldExtension K σ})) ≤
      2 * Nat.card (coordinateG K) := by
  have hclos : closure ((coordinateG K : Set (Perm (Omega K))) ∪ {fieldExtension K σ}) =
      coordinateG K ⊔ zpowers (fieldExtension K σ) := by
    rw [Subgroup.closure_union, closure_eq, zpowers_eq_closure]
  have hle : zpowers (fieldExtension K σ) ≤ normalizer (coordinateG K : Set (Perm (Omega K))) :=
    zpowers_le.2 (fieldExtension_mem_normalizer hσ)
  have hcoe := coe_mul_of_right_le_normalizer_left (coordinateG K) _ hle
  have hzp : Nat.card (zpowers (fieldExtension K σ)) ≤ 2 := by
    rw [Nat.card_zpowers]
    exact orderOf_le_of_pow_eq_one two_pos (by rw [sq, fieldExtension_mul_self hσ])
  rw [hclos]
  calc Nat.card (coordinateG K ⊔ zpowers (fieldExtension K σ) : Subgroup (Perm (Omega K)))
      = Nat.card ((coordinateG K : Set (Perm (Omega K))) *
          (zpowers (fieldExtension K σ) : Set (Perm (Omega K)))) := by
        rw [← hcoe]
        rfl
    _ ≤ Nat.card (coordinateG K) * Nat.card (zpowers (fieldExtension K σ)) := Set.natCard_mul_le
    _ ≤ Nat.card (coordinateG K) * 2 := Nat.mul_le_mul_left _ hzp
    _ = 2 * Nat.card (coordinateG K) := mul_comm _ _

end Normalizer

theorem card_coordinateG_of_card_eq_nine {K : Type*} [Field K] [Finite K] (hK : Nat.card K = 9) :
    Nat.card (coordinateG K) = 360 := by
  rw [← Nat.card_congr (pslEquivCoordinateG K).toEquiv,
    CFSG.GorensteinWalter.psl2_card_formula K
      ⟨3, 2, Nat.prime_three, by decide, by norm_num, by rw [hK]; norm_num⟩, hK]
  norm_num

end FieldNine

open FieldNine Equiv Subgroup CFSG.ComponentClassification.CatalogueSchreierLinearTwo
open scoped Pointwise

theorem unique_field_nine_semilinear_symmetric_six_isomorphism (K : Type*) [Field K] [Fintype K]
    (hK : Fintype.card K = 9) :
    (∃ σ : K ≃+* K, ∀ x, σ x = x ^ 3) ∧
      ∀ σ : K ≃+* K, (∀ x, σ x = x ^ 3) →
        ∃ Φ : closure ((coordinateG K : Set (Perm (Omega K))) ∪ {fieldExtension K σ}) ≃*
            Perm (Fin 6),
          (Φ ⟨fieldExtension K σ, subset_closure (Or.inr rfl)⟩).IsSwap := by
  have hK' : Nat.card K = 3 ^ 2 := by rw [Nat.card_eq_fintype_card, hK]; norm_num
  have : CharP K 3 := finite_field_prime_power_characteristic Nat.prime_three (by norm_num) hK'
  refine ⟨?_, fun σ hσ => ?_⟩
  ·
    have : ExpChar K 3 := ExpChar.prime Nat.prime_three
    have hinj : Function.Injective (frobenius K 3) := (frobenius K 3).injective
    exact ⟨RingEquiv.ofBijective (frobenius K 3) ⟨hinj, Finite.surjective_of_injective hinj⟩,
      fun x => frobenius_def 3 x⟩
  obtain ⟨i, hi⟩ : ∃ i : K, i * i = -1 := by
    obtain ⟨r, hr⟩ := FiniteField.isSquare_neg_one_iff.2 (by rw [hK]; decide)
    exact ⟨r, hr.symm⟩
  have hσσ : ∀ x, σ (σ x) = x := fun x => by
    rw [hσ, hσ, ← pow_mul, show 3 * 3 = Fintype.card K by rw [hK], FiniteField.pow_card]
  set s := fieldExtension K σ
  set J := closure ((coordinateG K : Set (Perm (Omega K))) ∪ {s})
  set φ := (pointEquiv hi hK).permCongrHom
  have hφτ : ∀ b, φ (translation K b) = translationLabel ((coordEquiv hi hK).symm b) :=
    permCongr_translation hi hK
  have hφι : φ (inversion K) = inversionLabel := permCongr_inversion hi hK
  have hφs : φ s = frobeniusLabel := permCongr_fieldExtension hi hK hσ
  have hG : coordinateG K ≤ blockStabilizer.comap φ.toMonoidHom := by
    rw [coordinateG, closure_le]
    rintro x (⟨b, rfl⟩ | hx)
    · change φ (translation K b) ∈ blockStabilizer
      rw [hφτ]
      exact translationLabel_mem _
    · rw [Set.mem_singleton_iff] at hx
      subst hx
      change φ (inversion K) ∈ blockStabilizer
      rw [hφι]
      exact inversionLabel_mem
  have hJ : J ≤ blockStabilizer.comap φ.toMonoidHom := by
    rw [closure_le]
    rintro x (hx | hx)
    · exact hG hx
    · rw [Set.mem_singleton_iff] at hx
      subst hx
      change φ s ∈ blockStabilizer
      rw [hφs]
      exact frobeniusLabel_mem
  let Φ₀ : J →* Perm (Fin 6) := blockHom.comp
    ((φ.toMonoidHom.comp J.subtype).codRestrict blockStabilizer fun x => hJ x.2)
  have hΦ₀ : ∀ (x : J) (π : Perm (Fin 6)), (∀ j, φ x • block j = block (π j)) → Φ₀ x = π :=
    fun _ _ h => blockHom_eq h
  have hsJ : s ∈ J := subset_closure (Or.inr rfl)
  have hGJ : ∀ x ∈ coordinateG K, x ∈ J := fun x hx => subset_closure (Or.inl hx)
  have hτJ : ∀ b, translation K b ∈ J := fun b => hGJ _ (subset_closure (Or.inl ⟨b, rfl⟩))
  have hιJ : inversion K ∈ J := hGJ _ (subset_closure (Or.inr rfl))
  have hΦs : Φ₀ ⟨s, hsJ⟩ = swap 0 1 := hΦ₀ _ _ fun j => by
    change φ s • block j = _
    rw [hφs]
    exact frobeniusLabel_smul_block j
  have hΦτ : ∀ p : ZMod 3 × ZMod 3, Φ₀ ⟨translation K (coord i p), hτJ _⟩ =
      blockImageOne ^ p.1.val * blockImageI ^ p.2.val := fun p => hΦ₀ _ _ fun j => by
    change φ (translation K (coord i p)) • block j = _
    rw [hφτ, coordEquiv_symm_coord hi hK]
    exact translationLabel_smul_block p j
  have hΦι : Φ₀ ⟨inversion K, hιJ⟩ = blockImageInversion := hΦ₀ _ _ fun j => by
    change φ (inversion K) • block j = _
    rw [hφι]
    exact inversionLabel_smul_block j
  have hsurj : Function.Surjective Φ₀ := MonoidHom.range_eq_top.1
    (closure_blockImages_eq_top ⟨_, (hΦτ (1, 0)).trans (by decide)⟩
      ⟨_, (hΦτ (0, 1)).trans (by decide)⟩ ⟨_, hΦι⟩ ⟨_, hΦs⟩)
  have hcard : Nat.card J ≤ Nat.card (Perm (Fin 6)) := by
    rw [Nat.card_perm, Nat.card_fin]
    calc Nat.card J ≤ 2 * Nat.card (coordinateG K) := card_closure_le hσσ
      _ = Nat.factorial 6 := by
        rw [card_coordinateG_of_card_eq_nine (by rw [Nat.card_eq_fintype_card, hK])]
        rfl
  refine ⟨MulEquiv.ofBijective Φ₀ (hsurj.bijective_of_nat_card_le hcard), ?_⟩
  rw [MulEquiv.ofBijective_apply, hΦs]
  exact ⟨0, 1, by decide, rfl⟩

end CFSG.LocalAnalysis.ComponentInitial
