/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedBorelSelfNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.FoldedLengthSigns
public import CFSG.LieType.Chevalley.GraphFixedBruhatEquivariance
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRankOneScalar
public import CFSG.LieType.Chevalley.GraphFixedRootBruhat
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RelativeWeylTwist
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.TwistMap
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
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
open scoped Pointwise

variable {t : TwistTag} {K : Type} [Field K] {σ : K →+* K}

theorem mem_relWeylTwist_of_forall_length_le
    {w₀ : WeylGroup t.tag}
    (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀) :
    w₀ ∈ relWeylTwist t := by
  have h₀ := reversesSigns_of_forall_length_le hw₀
  have h₁ : ReversesSigns (weylTwist t w₀) := reversesSigns_of_forall_length_le fun u => by
    rw [length_weylTwist]
    exact hw₀ u
  exact (mem_relWeylTwist t).2 (h₁.eq h₀)

theorem graphFixedRootTorus_le_normalizer_graphFixedNegUnipotent :
    graphFixedRootTorus t K σ ≤
      Subgroup.normalizer (graphFixedNegUnipotent t K σ : Set (ModGL t.tag K)) := by
  intro h hh
  obtain ⟨⟨hhH, hhΓ⟩, -⟩ := Subgroup.mem_inf.1 hh
  rw [Subgroup.mem_normalizer_iff]
  intro g
  have hN := Subgroup.mem_normalizer_iff.1 (torusGroup_le_normalizer_negUnipotent hhH) g
  constructor
  · intro hg
    obtain ⟨hgU, hgΓ⟩ := Subgroup.mem_inf.1 hg
    exact Subgroup.mem_inf.2 ⟨hN.1 hgU, mul_mem (mul_mem hhΓ hgΓ) (inv_mem hhΓ)⟩
  · intro hg
    obtain ⟨hgU, hgΓ⟩ := Subgroup.mem_inf.1 hg
    refine Subgroup.mem_inf.2 ⟨hN.2 hgU, ?_⟩
    have e : g = h⁻¹ * (h * g * h⁻¹) * h := by group
    rw [e]
    exact mul_mem (mul_mem (inv_mem hhΓ) hgΓ) hhΓ

theorem graphFixedRootBorel_eq_sup
    (hσ : Function.Surjective σ) :
    graphFixedRootBorel t K σ = graphFixedRootTorus t K σ ⊔ graphFixedPosUnipotent t K σ := by
  refine le_antisymm (fun b hb => ?_) (sup_le graphFixedRootTorus_le_graphFixedRootBorel
    graphFixedPosUnipotent_le_graphFixedRootBorel)
  have hb' : b ∈ (graphFixedRootBorel t K σ : Set (ModGL t.tag K)) := hb
  rw [graphFixedRootBorel_eq_mul hσ] at hb'
  obtain ⟨h, hh, u, hu, rfl⟩ := hb'
  exact mul_mem (Subgroup.mem_sup_left hh) (Subgroup.mem_sup_right hu)

variable {w₀ : WeylGroup t.tag}
  (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀)
include hw₀

theorem map_conj_graphFixedPosUnipotent :
    (graphFixedPosUnipotent t K σ).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      graphFixedNegUnipotent t K σ := by
  have hn : canonicalRep (coxeterSystem t.tag) K w₀ ∈ twistedFixedGroup t K σ :=
    canonicalRep_mem_twistedFixedGroup t K σ
      ((mem_relWeylTwist t).1 (mem_relWeylTwist_of_forall_length_le hw₀))
  have hU := (canonical_weyl_root_transport t.tag K).1 w₀ {α | IsRoot t.tag α ∧ 0 < height α}
    fun α hα => hα.1
  rw [image_smul_posRoots_of_reversesSigns (reversesSigns_of_forall_length_le hw₀)] at hU
  rw [graphFixedPosUnipotent, Subgroup.map_inf_eq _ _ _ (MulAut.conj _).injective]
  change (posUnipotent t.tag K).map _ ⊓ _ = negUnipotent t.tag K ⊓ _
  rw [posUnipotent, hU, map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer hn)]
  rfl

theorem map_conj_graphFixedRootTorus :
    (graphFixedRootTorus t K σ).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      graphFixedRootTorus t K σ := by
  have hw := mem_relWeylTwist_of_forall_length_le hw₀
  have hn := canonicalRep_mem_graphFixedRootMonomial t K σ hw
  have hNt := graphFixedRootTorus_subgroupOf_normal t K σ
  have hHN : graphFixedRootTorus t K σ ≤ graphFixedRootMonomial t K σ :=
    inf_le_inf_right _ (graphFixedTorus_le_graphFixedMonomial t K σ)
  refine map_conj_eq_of_mem_normalizer ((Subgroup.mem_normalizer_iff).2 fun h => ⟨fun hh => ?_,
    fun hh => ?_⟩)
  · exact Subgroup.mem_subgroupOf.1 (hNt.conj_mem ⟨h, hHN hh⟩ (Subgroup.mem_subgroupOf.2 hh)
      ⟨_, hn⟩)
  · set n := canonicalRep (coxeterSystem t.tag) K w₀
    have h' : n⁻¹ * (n * h * n⁻¹) * n⁻¹⁻¹ ∈ graphFixedRootTorus t K σ :=
      Subgroup.mem_subgroupOf.1 (hNt.conj_mem ⟨_, hHN hh⟩ (Subgroup.mem_subgroupOf.2 hh)
        ⟨_, inv_mem hn⟩)
    rwa [show n⁻¹ * (n * h * n⁻¹) * n⁻¹⁻¹ = h by group] at h'

theorem map_conj_graphFixedRootBorel
    (hσ : Function.Surjective σ) :
    (graphFixedRootBorel t K σ).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      graphFixedRootTorus t K σ ⊔ graphFixedNegUnipotent t K σ := by
  rw [graphFixedRootBorel_eq_sup hσ, Subgroup.map_sup, map_conj_graphFixedRootTorus hw₀,
    map_conj_graphFixedPosUnipotent hw₀]

omit hw₀

theorem coe_graphFixedRootTorus_sup_graphFixedNegUnipotent :
    ((graphFixedRootTorus t K σ ⊔ graphFixedNegUnipotent t K σ : Subgroup (ModGL t.tag K)) :
        Set (ModGL t.tag K)) =
      (graphFixedRootTorus t K σ : Set (ModGL t.tag K)) *
        (graphFixedNegUnipotent t K σ : Set (ModGL t.tag K)) :=
  Subgroup.coe_mul_of_left_le_normalizer_right _ _
    graphFixedRootTorus_le_normalizer_graphFixedNegUnipotent

include hw₀

theorem graphFixedRootBorel_inf_map_conj :
    graphFixedRootBorel t K σ ⊓ (graphFixedRootBorel t K σ).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      graphFixedRootTorus t K σ := by
  obtain ⟨-, hmap, hinf, -⟩ := opposite_Borel_intersection t.tag K w₀ hw₀
  have hH : graphFixedRootTorus t K σ ≤ (graphFixedRootBorel t K σ).map
      (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom := by
    rw [← map_conj_graphFixedRootTorus (K := K) (σ := σ) hw₀]
    exact Subgroup.map_mono graphFixedRootTorus_le_graphFixedRootBorel
  refine le_antisymm (fun x hx => ?_) (le_inf graphFixedRootTorus_le_graphFixedRootBorel hH)
  obtain ⟨hxB, hxB'⟩ := Subgroup.mem_inf.1 hx
  obtain ⟨⟨hxB₀, hxΓ⟩, hxC⟩ := Subgroup.mem_inf.1 hxB
  have hxB'' : x ∈ (borelGroup t.tag K).map
      (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom :=
    Subgroup.map_mono (fun b hb => (Subgroup.mem_inf.1 (Subgroup.mem_inf.1 hb).1).1) hxB'
  rw [hmap] at hxB''
  have hxH : x ∈ torusGroup t.tag K := by
    rw [← hinf]
    exact Subgroup.mem_inf.2 ⟨hxB₀, hxB''⟩
  exact Subgroup.mem_inf.2 ⟨Subgroup.mem_inf.2 ⟨hxH, hxΓ⟩, hxC⟩

omit hw₀

theorem graphFixedRootBorel_inf_graphFixedNegUnipotent :
    graphFixedRootBorel t K σ ⊓ graphFixedNegUnipotent t K σ = ⊥ := by
  obtain ⟨w₀, hmax⟩ := Finite.exists_max (coxeterSystem t.tag).length
  obtain ⟨-, -, -, hinf⟩ := opposite_Borel_intersection t.tag K w₀ hmax
  refine eq_bot_iff.2 fun x hx => ?_
  obtain ⟨hxB, hxU⟩ := Subgroup.mem_inf.1 hx
  rw [← hinf]
  exact Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 (Subgroup.mem_inf.1 hxB).1).1,
    (Subgroup.mem_inf.1 hxU).1⟩

theorem eq_one_of_conj_orbitX_mem
    {w : WeylGroup t.tag} (hw : w ∈ relWeylTwist t)
    (h : ∀ a, canonicalRep (coxeterSystem t.tag) K w * orbitX t K σ a 1 *
      (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ graphFixedRootBorel t K σ) : w = 1 := by
  by_contra h1
  obtain ⟨a, ha⟩ := exists_forall_height_smul_single_neg t hw h1
  have hmem := canonicalRep_conj_orbitX_mem t σ a hw 1
  obtain ⟨hS, hΓ⟩ := Subgroup.mem_inf.1 hmem
  have hU : canonicalRep (coxeterSystem t.tag) K w * orbitX t K σ a 1 *
      (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ graphFixedNegUnipotent t K σ := by
    refine Subgroup.mem_inf.2 ⟨rootSpan_mono ?_ hS, hΓ⟩
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨IsRoot.smul (isRoot_single _ i) w, ha i hi⟩
  have h₁ : canonicalRep (coxeterSystem t.tag) K w * orbitX t K σ a 1 *
      (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈
        graphFixedRootBorel t K σ ⊓ graphFixedNegUnipotent t K σ := Subgroup.mem_inf.2 ⟨h a, hU⟩
  rw [graphFixedRootBorel_inf_graphFixedNegUnipotent, Subgroup.mem_bot,
    mul_inv_eq_one, mul_eq_left] at h₁
  have h₂ : orbitX t K σ a 1 = orbitX t K σ a 0 := by
    rw [orbitX_zero]
    exact Subtype.ext h₁
  exact one_ne_zero (orbitX_injective σ a h₂)

variable (hσ : Function.Surjective σ)
include hσ

theorem mem_graphFixedRootBorel_of_conj
    {g : ModGL t.tag K} (hg : g ∈ graphFixedRootGroup t K σ)
    (H : ∀ b ∈ graphFixedRootBorel t K σ, ∀ b' ∈ graphFixedRootBorel t K σ, ∀ w ∈ relWeylTwist t,
      b * canonicalRep (coxeterSystem t.tag) K w * b' = g → ∀ a,
        canonicalRep (coxeterSystem t.tag) K w * orbitX t K σ a 1 *
          (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ graphFixedRootBorel t K σ) :
    g ∈ graphFixedRootBorel t K σ := by
  have hg' : g ∈ (graphFixedRootGroup t K σ : Set (ModGL t.tag K)) := hg
  rw [graphFixedRootGroup_eq_iUnion hσ] at hg'
  obtain ⟨⟨w, hw⟩, hgw⟩ := Set.mem_iUnion.1 hg'
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_graphFixedRootBruhatCell.1 hgw
  have h1 := eq_one_of_conj_orbitX_mem hw (H b hb b' hb' w hw rfl)
  subst h1
  rw [canonicalRep_one, mul_one]
  exact mul_mem hb hb'

theorem graphFixedRootGroup_inf_normalizer_graphFixedPosUnipotent :
    graphFixedRootGroup t K σ ⊓
        Subgroup.normalizer (graphFixedPosUnipotent t K σ : Set (ModGL t.tag K)) =
      graphFixedRootBorel t K σ := by
  have hBN : graphFixedRootBorel t K σ ≤
      Subgroup.normalizer (graphFixedPosUnipotent t K σ : Set (ModGL t.tag K)) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer graphFixedPosUnipotent_le_graphFixedRootBorel).1
      graphFixedPosUnipotent_subgroupOf_graphFixedRootBorel_normal
  refine le_antisymm (fun g hg => ?_) (le_inf (graphFixedRootBorel_le t K σ) hBN)
  obtain ⟨hgC, hgN⟩ := Subgroup.mem_inf.1 hg
  refine mem_graphFixedRootBorel_of_conj hσ hgC fun b hb b' hb' w _ hgw a => ?_
  have hn : canonicalRep (coxeterSystem t.tag) K w = b⁻¹ * g * b'⁻¹ := by
    rw [← hgw]
    group
  have hnN : canonicalRep (coxeterSystem t.tag) K w ∈
      Subgroup.normalizer (graphFixedPosUnipotent t K σ : Set (ModGL t.tag K)) := by
    rw [hn]
    exact mul_mem (mul_mem (inv_mem (hBN hb)) hgN) (inv_mem (hBN hb'))
  exact graphFixedPosUnipotent_le_graphFixedRootBorel
    ((Subgroup.mem_normalizer_iff.1 hnN _).1 (orbitX_mem_graphFixedPosUnipotent t σ a 1))

theorem graphFixedRootGroup_inf_normalizer_graphFixedRootBorel :
    graphFixedRootGroup t K σ ⊓
        Subgroup.normalizer (graphFixedRootBorel t K σ : Set (ModGL t.tag K)) =
      graphFixedRootBorel t K σ := by
  refine le_antisymm (fun g hg => ?_)
    (le_inf (graphFixedRootBorel_le t K σ) Subgroup.le_normalizer)
  obtain ⟨hgC, hgN⟩ := Subgroup.mem_inf.1 hg
  refine mem_graphFixedRootBorel_of_conj hσ hgC fun b hb b' hb' w _ hgw a => ?_
  have hn : canonicalRep (coxeterSystem t.tag) K w = b⁻¹ * g * b'⁻¹ := by
    rw [← hgw]
    group
  have hnN : canonicalRep (coxeterSystem t.tag) K w ∈
      Subgroup.normalizer (graphFixedRootBorel t K σ : Set (ModGL t.tag K)) := by
    rw [hn]
    exact mul_mem (mul_mem (inv_mem (Subgroup.le_normalizer hb)) hgN)
      (inv_mem (Subgroup.le_normalizer hb'))
  exact (Subgroup.mem_normalizer_iff.1 hnN _).1 (graphFixedPosUnipotent_le_graphFixedRootBorel
    (orbitX_mem_graphFixedPosUnipotent t σ a 1))

omit hσ

theorem fixed_Borel_self_normalizers
    (t : TwistTag) (K : Type) [Field K] (σ : K ≃+* K)
    (w₀ : WeylGroup t.tag)
    (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀) :
    w₀ ∈ relWeylTwist t ∧
    canonicalRep (coxeterSystem t.tag) K w₀ ∈ graphFixedRootMonomial t K σ.toRingHom ∧
    (graphFixedRootBorel t K σ.toRingHom).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      graphFixedRootTorus t K σ.toRingHom ⊔ graphFixedNegUnipotent t K σ.toRingHom ∧
    ((graphFixedRootTorus t K σ.toRingHom ⊔ graphFixedNegUnipotent t K σ.toRingHom :
        Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) =
      (graphFixedRootTorus t K σ.toRingHom : Set (ModGL t.tag K)) *
        (graphFixedNegUnipotent t K σ.toRingHom : Set (ModGL t.tag K)) ∧
    graphFixedRootBorel t K σ.toRingHom ⊓ (graphFixedRootBorel t K σ.toRingHom).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      graphFixedRootTorus t K σ.toRingHom ∧
    graphFixedRootBorel t K σ.toRingHom ⊓ graphFixedNegUnipotent t K σ.toRingHom = ⊥ ∧
    graphFixedRootGroup t K σ.toRingHom ⊓
        Subgroup.normalizer (graphFixedPosUnipotent t K σ.toRingHom : Set (ModGL t.tag K)) =
      graphFixedRootBorel t K σ.toRingHom ∧
    graphFixedRootGroup t K σ.toRingHom ⊓
        Subgroup.normalizer (graphFixedRootBorel t K σ.toRingHom : Set (ModGL t.tag K)) =
      graphFixedRootBorel t K σ.toRingHom :=
  ⟨mem_relWeylTwist_of_forall_length_le hw₀,
    canonicalRep_mem_graphFixedRootMonomial t K σ.toRingHom
      (mem_relWeylTwist_of_forall_length_le hw₀),
    map_conj_graphFixedRootBorel hw₀ σ.surjective,
    coe_graphFixedRootTorus_sup_graphFixedNegUnipotent,
    graphFixedRootBorel_inf_map_conj hw₀,
    graphFixedRootBorel_inf_graphFixedNegUnipotent,
    graphFixedRootGroup_inf_normalizer_graphFixedPosUnipotent σ.surjective,
    graphFixedRootGroup_inf_normalizer_graphFixedRootBorel σ.surjective⟩

end CFSG.LieType.Chevalley
