/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedRootNormal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedBruhatDecomposition
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRankOneScalar
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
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
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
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
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley
open scoped Pointwise commutatorElement

variable {t : TwistTag} {K : Type} [Field K] {σ : K →+* K}

variable (σ) in
theorem orbitXProd_one_eq_orbitX
    (a : Fin t.foldedTag.rank) :
    orbitXProd t a (fun _ => (1 : K)) = (orbitX t K σ a 1 : ModGL t.tag K) := by
  rw [coe_orbitX_eq_orbitXProd]
  refine orbitXProd_congr t fun j hj => ?_
  obtain ⟨k, hk, rfl⟩ := t.exists_eq_perm_pow_orbitMin hj
  rw [orbitParam_pow t σ _ hk, Subfield.coe_one, map_one]

variable (σ) in
theorem orbitYProd_neg_one_eq_orbitY
    (a : Fin t.foldedTag.rank) :
    orbitYProd t a (fun _ => (-1 : K)) = (orbitY t K σ a (-1) : ModGL t.tag K) := by
  rw [coe_orbitY_eq_orbitYProd]
  refine congrArg List.prod (List.map_congr_left fun j hj => ?_)
  obtain ⟨k, hk, rfl⟩ := t.exists_eq_perm_pow_orbitMin ((t.mem_orbitWord).1 hj)
  rw [orbitParam_pow t σ _ hk, Subfield.coe_neg, Subfield.coe_one, map_neg, map_one]

theorem orbitXProd_one_mem_graphFixedPosUnipotent
    (a : Fin t.foldedTag.rank) :
    orbitXProd t a (fun _ => (1 : K)) ∈ graphFixedPosUnipotent t K σ := by
  rw [orbitXProd_one_eq_orbitX σ]
  exact orbitX_mem_graphFixedPosUnipotent t σ a 1

theorem orbitYProd_neg_one_mem_graphFixedNegUnipotent
    (a : Fin t.foldedTag.rank) :
    orbitYProd t a (fun _ => (-1 : K)) ∈ graphFixedNegUnipotent t K σ := by
  rw [orbitYProd_neg_one_eq_orbitY σ]
  exact orbitY_mem_graphFixedNegUnipotent t σ a (-1)

theorem canonicalRep_orbitReflection_eq_mul
    (a : Fin t.foldedTag.rank) :
    canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) =
      orbitXProd t a (fun _ => (1 : K)) * orbitYProd t a (fun _ => (-1 : K)) *
        orbitXProd t a (fun _ => (1 : K)) := by
  rw [canonicalRep_orbitReflection_eq_orbitN t (RingHom.id K) a, orbitN, Subgroup.coe_mul,
    Subgroup.coe_mul, orbitXProd_one_eq_orbitX (RingHom.id K),
    orbitYProd_neg_one_eq_orbitY (RingHom.id K)]
  simp only [inv_one, Units.val_one]

theorem canonicalRep_orbitReflection_mem_graphFixedRootGroup
    (a : Fin t.foldedTag.rank) :
    canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) ∈ graphFixedRootGroup t K σ := by
  rw [canonicalRep_orbitReflection_eq_orbitN t σ a]
  exact orbitN_mem_graphFixedRootGroup t σ a 1

theorem conj_mem_graphFixedRootGroup_of_mem_graphFixedTorus
    {g : ModGL t.tag K}
    (hg : g ∈ graphFixedTorus t K σ) {c : ModGL t.tag K} (hc : c ∈ graphFixedRootGroup t K σ) :
    g * c * g⁻¹ ∈ graphFixedRootGroup t K σ := by
  obtain ⟨hgH, hgΓ⟩ := Subgroup.mem_inf.1 hg
  have hle : graphFixedRootGroup t K σ ≤
      (graphFixedRootGroup t K σ).comap (MulAut.conj g).toMonoidHom := by
    refine sup_le (fun u hu => ?_) (fun u hu => ?_)
    · obtain ⟨huU, huΓ⟩ := Subgroup.mem_inf.1 hu
      refine graphFixedPosUnipotent_le_graphFixedRootGroup t K σ (Subgroup.mem_inf.2 ⟨?_, ?_⟩)
      · exact (Subgroup.mem_normalizer_iff.1 (torusGroup_le_normalizer_posUnipotent hgH) u).1 huU
      · exact mul_mem (mul_mem hgΓ huΓ) (inv_mem hgΓ)
    · obtain ⟨huU, huΓ⟩ := Subgroup.mem_inf.1 hu
      refine graphFixedNegUnipotent_le_graphFixedRootGroup t K σ (Subgroup.mem_inf.2 ⟨?_, ?_⟩)
      · exact (Subgroup.mem_normalizer_iff.1 (torusGroup_le_normalizer_negUnipotent hgH) u).1 huU
      · exact mul_mem (mul_mem hgΓ huΓ) (inv_mem hgΓ)
  exact hle hc

theorem graphFixedTorus_le_normalizer :
    graphFixedTorus t K σ ≤
      Subgroup.normalizer (graphFixedRootGroup t K σ : Set (ModGL t.tag K)) := by
  intro g hg
  rw [Subgroup.mem_normalizer_iff]
  intro c
  refine ⟨fun hc => conj_mem_graphFixedRootGroup_of_mem_graphFixedTorus hg hc, fun hc => ?_⟩
  have h := conj_mem_graphFixedRootGroup_of_mem_graphFixedTorus (inv_mem hg) hc
  rwa [show g⁻¹ * (g * c * g⁻¹) * g⁻¹⁻¹ = c by group] at h

variable (hσ : Function.Surjective σ)
include hσ

theorem twistedFixedGroup_eq_sup_graphFixedTorus :
    twistedFixedGroup t K σ = graphFixedTorus t K σ ⊔ graphFixedRootGroup t K σ := by
  refine le_antisymm ?_ (sup_le (graphFixedTorus_le t K σ) (graphFixedRootGroup_le t K σ))
  rw [twistedFixedGroup_eq_sup_closure hσ]
  refine sup_le (fun b hb => ?_) ((Subgroup.closure_le _).2 ?_)
  · have hb' : b ∈ (graphFixedBorel t K σ : Set (ModGL t.tag K)) := hb
    rw [graphFixedBorel_eq_mul hσ] at hb'
    obtain ⟨h, hh, u, hu, rfl⟩ := hb'
    exact mul_mem (Subgroup.mem_sup_left hh)
      (Subgroup.mem_sup_right (graphFixedPosUnipotent_le_graphFixedRootGroup t K σ hu))
  · rintro _ ⟨a, rfl⟩
    exact Subgroup.mem_sup_right (canonicalRep_orbitReflection_mem_graphFixedRootGroup a)

theorem coe_twistedFixedGroup_eq_mul :
    (twistedFixedGroup t K σ : Set (ModGL t.tag K)) =
      (graphFixedTorus t K σ : Set (ModGL t.tag K)) *
        (graphFixedRootGroup t K σ : Set (ModGL t.tag K)) := by
  rw [twistedFixedGroup_eq_sup_graphFixedTorus hσ]
  exact Subgroup.coe_mul_of_left_le_normalizer_right _ _ graphFixedTorus_le_normalizer

theorem twistedFixedGroup_le_normalizer :
    twistedFixedGroup t K σ ≤
      Subgroup.normalizer (graphFixedRootGroup t K σ : Set (ModGL t.tag K)) := by
  rw [twistedFixedGroup_eq_sup_graphFixedTorus hσ]
  exact sup_le graphFixedTorus_le_normalizer Subgroup.le_normalizer

theorem graphFixedRootGroup_subgroupOf_normal :
    ((graphFixedRootGroup t K σ).subgroupOf (twistedFixedGroup t K σ)).Normal :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer (graphFixedRootGroup_le t K σ)).2
    (twistedFixedGroup_le_normalizer hσ)

theorem commutator_twistedFixedGroup_le :
    ⁅twistedFixedGroup t K σ, twistedFixedGroup t K σ⁆ ≤ graphFixedRootGroup t K σ := by
  have hN : ∀ g ∈ twistedFixedGroup t K σ, ∀ c ∈ graphFixedRootGroup t K σ,
      g * c * g⁻¹ ∈ graphFixedRootGroup t K σ := fun g hg c hc =>
    (Subgroup.mem_normalizer_iff.1 (twistedFixedGroup_le_normalizer hσ hg) c).1 hc
  rw [Subgroup.commutator_le]
  intro g hg g' hg'
  have hg₁ : g ∈ (graphFixedTorus t K σ : Set (ModGL t.tag K)) *
      (graphFixedRootGroup t K σ : Set (ModGL t.tag K)) := by
    rw [← coe_twistedFixedGroup_eq_mul hσ]
    exact hg
  have hg'₁ : g' ∈ (graphFixedTorus t K σ : Set (ModGL t.tag K)) *
      (graphFixedRootGroup t K σ : Set (ModGL t.tag K)) := by
    rw [← coe_twistedFixedGroup_eq_mul hσ]
    exact hg'
  obtain ⟨h, hh, c, hc, rfl⟩ := hg₁
  obtain ⟨h', hh', c', hc', rfl⟩ := hg'₁
  have hhΓ := graphFixedTorus_le t K σ hh
  have hh'Γ := graphFixedTorus_le t K σ hh'
  have hcΓ := graphFixedRootGroup_le t K σ hc
  have hc'Γ := graphFixedRootGroup_le t K σ hc'
  have hcomm : ⁅h, h'⁆ = 1 := commutatorElement_eq_one_iff_mul_comm.2
    (graphFixedTorus_mul_comm hh hh')
  have e₁ : ⁅h * c, h' * c'⁆ = h * ⁅c, h' * c'⁆ * h⁻¹ * ⁅h, h' * c'⁆ := by
    simp only [commutatorElement_def]
    group
  have e₂ : ⁅h, h' * c'⁆ = ⁅h, h'⁆ * (h' * ⁅h, c'⁆ * h'⁻¹) := by
    simp only [commutatorElement_def]
    group
  have hx : h' * c' ∈ twistedFixedGroup t K σ := mul_mem hh'Γ hc'Γ
  have h₁ : ⁅c, h' * c'⁆ ∈ graphFixedRootGroup t K σ := by
    rw [show ⁅c, h' * c'⁆ = c * ((h' * c') * c⁻¹ * (h' * c')⁻¹) by
      rw [commutatorElement_def]; group]
    exact mul_mem hc (hN _ hx _ (inv_mem hc))
  have h₂ : ⁅h, c'⁆ ∈ graphFixedRootGroup t K σ := by
    rw [commutatorElement_def]
    exact mul_mem (hN _ hhΓ _ hc') (inv_mem hc')
  rw [e₁, e₂, hcomm, one_mul]
  exact mul_mem (hN _ hhΓ _ h₁) (hN _ hh'Γ _ h₂)

omit hσ

theorem fixed_root_generated_normal_subgroup
    (t : TwistTag) (K : Type) [Field K]
    (σ : K ≃+* K) :
    ((graphFixedRootGroup t K σ.toRingHom).subgroupOf (twistedFixedGroup t K σ.toRingHom)).Normal ∧
    (twistedFixedGroup t K σ.toRingHom : Set (ModGL t.tag K)) =
      (graphFixedTorus t K σ.toRingHom : Set (ModGL t.tag K)) *
        (graphFixedRootGroup t K σ.toRingHom : Set (ModGL t.tag K)) ∧
    ⁅twistedFixedGroup t K σ.toRingHom, twistedFixedGroup t K σ.toRingHom⁆ ≤
      graphFixedRootGroup t K σ.toRingHom ∧
    (∀ a : Fin t.foldedTag.rank,
      orbitXProd t a (fun _ => (1 : K)) ∈ graphFixedPosUnipotent t K σ.toRingHom ∧
      orbitYProd t a (fun _ => (-1 : K)) ∈ graphFixedNegUnipotent t K σ.toRingHom ∧
      canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) =
        orbitXProd t a (fun _ => (1 : K)) * orbitYProd t a (fun _ => (-1 : K)) *
          orbitXProd t a (fun _ => (1 : K)) ∧
      canonicalRep (coxeterSystem t.tag) K (t.orbitReflection a) ∈
        graphFixedRootGroup t K σ.toRingHom) ∧
    (⁅graphFixedRootGroup t K σ.toRingHom, graphFixedRootGroup t K σ.toRingHom⁆ =
        graphFixedRootGroup t K σ.toRingHom →
      ⁅twistedFixedGroup t K σ.toRingHom, twistedFixedGroup t K σ.toRingHom⁆ =
        graphFixedRootGroup t K σ.toRingHom) := by
  refine ⟨graphFixedRootGroup_subgroupOf_normal σ.surjective,
    coe_twistedFixedGroup_eq_mul σ.surjective, commutator_twistedFixedGroup_le σ.surjective,
    fun a => ⟨orbitXProd_one_mem_graphFixedPosUnipotent a,
      orbitYProd_neg_one_mem_graphFixedNegUnipotent a,
      canonicalRep_orbitReflection_eq_mul a,
      canonicalRep_orbitReflection_mem_graphFixedRootGroup a⟩, fun hperf => ?_⟩
  refine le_antisymm (commutator_twistedFixedGroup_le σ.surjective) ?_
  calc graphFixedRootGroup t K σ.toRingHom =
        ⁅graphFixedRootGroup t K σ.toRingHom, graphFixedRootGroup t K σ.toRingHom⁆ :=
        hperf.symm
    _ ≤ ⁅twistedFixedGroup t K σ.toRingHom, twistedFixedGroup t K σ.toRingHom⁆ :=
        Subgroup.commutator_mono (graphFixedRootGroup_le t K _) (graphFixedRootGroup_le t K _)

end CFSG.LieType.Chevalley
