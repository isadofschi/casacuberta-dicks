/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/BorelSelfNormalizers.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedBruhatDecomposition
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedPositiveBlocks
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.FixedWeylData
public import CFSG.LieType.Ree.FixedWeylStructure
public import CFSG.LieType.Ree.RelWeylRee
public import CFSG.LieType.Ree.ShortModule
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
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.GroupTheory.QuotientGroup.Defs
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

namespace CFSG.LieType.Ree

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
open scoped Pointwise

namespace ReeTag

variable {t : ReeTag} {K : Type} [Field K] [Finite K] [CharP K t.prime] {a : ℕ}

theorem reeFixedTorus_le_normalizer_reeFixedNegUnipotent :
    t.reeFixedTorus K a ≤
      Subgroup.normalizer (t.reeFixedNegUnipotent K a : Set (ModGL t.tag K)) := fun _ hh =>
  Subgroup.inf_normalizer_le_normalizer_inf (Subgroup.mem_inf.2
    ⟨torusGroup_le_normalizer_negUnipotent (Subgroup.mem_inf.1 hh).1,
      Subgroup.le_normalizer (Subgroup.mem_inf.1 hh).2⟩)

theorem reeFixedBorel_eq_sup :
    t.reeFixedBorel K a = t.reeFixedTorus K a ⊔ t.reeFixedPosUnipotent K a := by
  refine le_antisymm (fun b hb => ?_)
    (sup_le reeFixedTorus_le_reeFixedBorel reeFixedPosUnipotent_le_reeFixedBorel)
  have hb' : b ∈ (t.reeFixedBorel K a : Set (ModGL t.tag K)) := hb
  rw [reeFixedBorel_eq_mul] at hb'
  obtain ⟨h, hh, u, hu, rfl⟩ := hb'
  exact mul_mem (Subgroup.mem_sup_left hh) (Subgroup.mem_sup_right hu)

theorem reeFixedOrbitUnipotent_le_reeFixedPosUnipotent
    (j : Fin t.fixedOrbitCount) :
    t.reeFixedOrbitUnipotent K a j ≤ t.reeFixedPosUnipotent K a :=
  inf_le_inf_right _ (rootSpan_le_posUnipotent fun _ h => fixedOrbitRoots_subset j h)

theorem reeFixedBorel_inf_reeFixedNegUnipotent :
    t.reeFixedBorel K a ⊓ t.reeFixedNegUnipotent K a = ⊥ := by
  obtain ⟨w₀, hmax⟩ := Finite.exists_max (coxeterSystem t.tag).length
  obtain ⟨-, -, -, hinf⟩ := opposite_Borel_intersection t.tag K w₀ hmax
  refine eq_bot_iff.2 fun x hx => ?_
  obtain ⟨hxB, hxU⟩ := Subgroup.mem_inf.1 hx
  rw [← hinf]
  exact Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 hxB).1, (Subgroup.mem_inf.1 hxU).1⟩

section Longest

variable {w₀ : WeylGroup t.tag}
  (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀)
include hw₀

theorem canonicalRep_longest_mem_reeFixedMonomial :
    canonicalRep (coxeterSystem t.tag) K w₀ ∈ t.reeFixedMonomial K a :=
  canonicalRep_mem_reeFixedMonomial t K a (longest_mem_relWeylRee hw₀)

theorem map_conj_reeFixedPosUnipotent :
    (t.reeFixedPosUnipotent K a).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      t.reeFixedNegUnipotent K a := by
  have hn := (canonicalRep_longest_mem_reeFixedMonomial (K := K) (a := a) hw₀).2
  have hU := (canonical_weyl_root_transport t.tag K).1 w₀ {α | IsRoot t.tag α ∧ 0 < height α}
    fun α hα => hα.1
  rw [image_smul_posRoots_of_reversesSigns (reversesSigns_of_forall_length_le hw₀)] at hU
  rw [reeFixedPosUnipotent, Subgroup.map_inf_eq _ _ _ (MulAut.conj _).injective]
  change (posUnipotent t.tag K).map _ ⊓ _ = negUnipotent t.tag K ⊓ _
  rw [posUnipotent, hU, map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer hn)]
  rfl

theorem map_conj_reeFixedTorus :
    (t.reeFixedTorus K a).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      t.reeFixedTorus K a :=
  map_conj_eq_of_mem_normalizer (Subgroup.inf_normalizer_le_normalizer_inf (Subgroup.mem_inf.2
    ⟨(canonical_weyl_root_transport t.tag K).2.2 w₀,
      Subgroup.le_normalizer (canonicalRep_longest_mem_reeFixedMonomial (K := K) (a := a) hw₀).2⟩))

theorem map_conj_reeFixedBorel :
    (t.reeFixedBorel K a).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      t.reeFixedTorus K a ⊔ t.reeFixedNegUnipotent K a := by
  rw [reeFixedBorel_eq_sup, Subgroup.map_sup, map_conj_reeFixedTorus hw₀,
    map_conj_reeFixedPosUnipotent hw₀]

theorem reeFixedBorel_inf_map_conj :
    t.reeFixedBorel K a ⊓ (t.reeFixedBorel K a).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      t.reeFixedTorus K a := by
  obtain ⟨-, hmap, hinf, -⟩ := opposite_Borel_intersection t.tag K w₀ hw₀
  have hH : t.reeFixedTorus K a ≤ (t.reeFixedBorel K a).map
      (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom := by
    rw [← map_conj_reeFixedTorus (K := K) (a := a) hw₀]
    exact Subgroup.map_mono reeFixedTorus_le_reeFixedBorel
  refine le_antisymm (fun x hx => ?_) (le_inf reeFixedTorus_le_reeFixedBorel hH)
  obtain ⟨hxB, hxB'⟩ := Subgroup.mem_inf.1 hx
  obtain ⟨hxB₀, hxΓ⟩ := Subgroup.mem_inf.1 hxB
  have hxB'' : x ∈ (borelGroup t.tag K).map
      (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom :=
    Subgroup.map_mono (fun b hb => (Subgroup.mem_inf.1 hb).1) hxB'
  rw [hmap] at hxB''
  have hxH : x ∈ torusGroup t.tag K := by
    rw [← hinf]
    exact Subgroup.mem_inf.2 ⟨hxB₀, hxB''⟩
  exact Subgroup.mem_inf.2 ⟨hxH, hxΓ⟩

end Longest

theorem coe_reeFixedTorus_sup_reeFixedNegUnipotent :
    ((t.reeFixedTorus K a ⊔ t.reeFixedNegUnipotent K a : Subgroup (ModGL t.tag K)) :
        Set (ModGL t.tag K)) =
      (t.reeFixedTorus K a : Set (ModGL t.tag K)) *
        (t.reeFixedNegUnipotent K a : Set (ModGL t.tag K)) :=
  Subgroup.coe_mul_of_left_le_normalizer_right _ _
    reeFixedTorus_le_normalizer_reeFixedNegUnipotent

theorem exists_ne_one_mem_reeFixedOrbitUnipotent
    (j : Fin t.fixedOrbitCount) :
    ∃ u ∈ t.reeFixedOrbitUnipotent K a j, u ≠ 1 := by
  cases t with
  | G2 =>
    fin_cases j
    exact ⟨_, (g2_fixedBlock K a).1, (g2_fixedBlock K a).2⟩
  | F4 =>
    fin_cases j
    · exact ⟨_, (f4_fixedBlock_one K a).1, (f4_fixedBlock_one K a).2⟩
    · exact ⟨_, (f4_fixedBlock_two K a).1, (f4_fixedBlock_two K a).2⟩

theorem eq_one_of_conj_reeFixedOrbitUnipotent_le
    {w : WeylGroup t.tag} (hw : w ∈ t.relWeylRee)
    (h : ∀ j, ∀ u ∈ t.reeFixedOrbitUnipotent K a j,
      canonicalRep (coxeterSystem t.tag) K w * u * (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈
        t.reeFixedBorel K a) : w = 1 := by
  by_contra h1
  obtain ⟨j, hj⟩ := exists_fixedOrbitRoots_neg hw h1
  obtain ⟨u, hu, hu1⟩ := exists_ne_one_mem_reeFixedOrbitUnipotent (K := K) (a := a) j
  obtain ⟨hS, hΓ⟩ := Subgroup.mem_inf.1 hu
  have hmap := (canonical_weyl_root_transport t.tag K).1 w (t.fixedOrbitRoots j)
    fun α hα => (mem_fixedOrbitRoots_iff.1 hα).1
  have hS' : canonicalRep (coxeterSystem t.tag) K w * u *
      (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈
        rootSpan t.tag K ((fun α => w • α) '' t.fixedOrbitRoots j) := by
    rw [← hmap]
    exact ⟨u, hS, rfl⟩
  have hn : canonicalRep (coxeterSystem t.tag) K w ∈ t.reeGamma K a :=
    (canonicalRep_mem_reeFixedMonomial t K a hw).2
  have hU : canonicalRep (coxeterSystem t.tag) K w * u *
      (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ t.reeFixedNegUnipotent K a := by
    refine Subgroup.mem_inf.2 ⟨rootSpan_mono ?_ hS', mul_mem (mul_mem hn hΓ) (inv_mem hn)⟩
    rintro _ ⟨α, hα, rfl⟩
    exact ⟨IsRoot.smul (mem_fixedOrbitRoots_iff.1 hα).1 w, hj α hα⟩
  have h₁ : canonicalRep (coxeterSystem t.tag) K w * u *
      (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈
        t.reeFixedBorel K a ⊓ t.reeFixedNegUnipotent K a := Subgroup.mem_inf.2 ⟨h j u hu, hU⟩
  rw [reeFixedBorel_inf_reeFixedNegUnipotent, Subgroup.mem_bot, mul_inv_eq_one,
    mul_eq_left] at h₁
  exact hu1 h₁

theorem mem_reeFixedBorel_of_conj
    {g : ModGL t.tag K} (hg : g ∈ t.reeGamma K a)
    (H : ∀ b ∈ t.reeFixedBorel K a, ∀ b' ∈ t.reeFixedBorel K a, ∀ w ∈ t.relWeylRee,
      b * canonicalRep (coxeterSystem t.tag) K w * b' = g → ∀ j,
        ∀ u ∈ t.reeFixedOrbitUnipotent K a j,
          canonicalRep (coxeterSystem t.tag) K w * u *
            (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ t.reeFixedBorel K a) :
    g ∈ t.reeFixedBorel K a := by
  have hg' : g ∈ (t.reeGamma K a : Set (ModGL t.tag K)) := hg
  rw [reeGamma_eq_iUnion_reeFixedBruhatCell] at hg'
  obtain ⟨⟨w, hw⟩, hgw⟩ := Set.mem_iUnion.1 hg'
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_reeFixedBruhatCell.1 hgw
  have h1 := eq_one_of_conj_reeFixedOrbitUnipotent_le hw (H b hb b' hb' w hw rfl)
  subst h1
  rw [canonicalRep_one, mul_one]
  exact mul_mem hb hb'

theorem reeGamma_inf_normalizer_reeFixedPosUnipotent :
    t.reeGamma K a ⊓
        Subgroup.normalizer (t.reeFixedPosUnipotent K a : Set (ModGL t.tag K)) =
      t.reeFixedBorel K a := by
  have hBN : t.reeFixedBorel K a ≤
      Subgroup.normalizer (t.reeFixedPosUnipotent K a : Set (ModGL t.tag K)) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer reeFixedPosUnipotent_le_reeFixedBorel).1
      reeFixedPosUnipotent_subgroupOf_normal
  refine le_antisymm (fun g hg => ?_) (le_inf reeFixedBorel_le_reeGamma hBN)
  obtain ⟨hgΓ, hgN⟩ := Subgroup.mem_inf.1 hg
  refine mem_reeFixedBorel_of_conj hgΓ fun b hb b' hb' w _ hgw j u hu => ?_
  have hn : canonicalRep (coxeterSystem t.tag) K w = b⁻¹ * g * b'⁻¹ := by
    rw [← hgw]
    group
  have hnN : canonicalRep (coxeterSystem t.tag) K w ∈
      Subgroup.normalizer (t.reeFixedPosUnipotent K a : Set (ModGL t.tag K)) := by
    rw [hn]
    exact mul_mem (mul_mem (inv_mem (hBN hb)) hgN) (inv_mem (hBN hb'))
  exact reeFixedPosUnipotent_le_reeFixedBorel ((Subgroup.mem_normalizer_iff.1 hnN _).1
    (reeFixedOrbitUnipotent_le_reeFixedPosUnipotent j hu))

theorem reeGamma_inf_normalizer_reeFixedBorel :
    t.reeGamma K a ⊓ Subgroup.normalizer (t.reeFixedBorel K a : Set (ModGL t.tag K)) =
      t.reeFixedBorel K a := by
  refine le_antisymm (fun g hg => ?_) (le_inf reeFixedBorel_le_reeGamma Subgroup.le_normalizer)
  obtain ⟨hgΓ, hgN⟩ := Subgroup.mem_inf.1 hg
  refine mem_reeFixedBorel_of_conj hgΓ fun b hb b' hb' w _ hgw j u hu => ?_
  have hn : canonicalRep (coxeterSystem t.tag) K w = b⁻¹ * g * b'⁻¹ := by
    rw [← hgw]
    group
  have hnN : canonicalRep (coxeterSystem t.tag) K w ∈
      Subgroup.normalizer (t.reeFixedBorel K a : Set (ModGL t.tag K)) := by
    rw [hn]
    exact mul_mem (mul_mem (inv_mem (Subgroup.le_normalizer hb)) hgN)
      (inv_mem (Subgroup.le_normalizer hb'))
  exact (Subgroup.mem_normalizer_iff.1 hnN _).1 (reeFixedPosUnipotent_le_reeFixedBorel
    (reeFixedOrbitUnipotent_le_reeFixedPosUnipotent j hu))

theorem ree_Borel_self_normalizers
    (t : ReeTag) (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K t.prime] (w₀ : WeylGroup t.tag)
    (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀) :
    canonicalRep (coxeterSystem t.tag) K w₀ ∈ t.reeFixedMonomial K a ∧
    (t.reeFixedBorel K a).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      t.reeFixedTorus K a ⊔ t.reeFixedNegUnipotent K a ∧
    ((t.reeFixedTorus K a ⊔ t.reeFixedNegUnipotent K a : Subgroup (ModGL t.tag K)) :
        Set (ModGL t.tag K)) =
      (t.reeFixedTorus K a : Set (ModGL t.tag K)) *
        (t.reeFixedNegUnipotent K a : Set (ModGL t.tag K)) ∧
    t.reeFixedBorel K a ⊓ (t.reeFixedBorel K a).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w₀)).toMonoidHom =
      t.reeFixedTorus K a ∧
    t.reeFixedBorel K a ⊓ t.reeFixedNegUnipotent K a = ⊥ ∧
    t.reeGamma K a ⊓
        Subgroup.normalizer (t.reeFixedPosUnipotent K a : Set (ModGL t.tag K)) =
      t.reeFixedBorel K a ∧
    t.reeGamma K a ⊓ Subgroup.normalizer (t.reeFixedBorel K a : Set (ModGL t.tag K)) =
      t.reeFixedBorel K a :=
  ⟨canonicalRep_longest_mem_reeFixedMonomial hw₀, map_conj_reeFixedBorel hw₀,
    coe_reeFixedTorus_sup_reeFixedNegUnipotent, reeFixedBorel_inf_map_conj hw₀,
    reeFixedBorel_inf_reeFixedNegUnipotent, reeGamma_inf_normalizer_reeFixedPosUnipotent,
    reeGamma_inf_normalizer_reeFixedBorel⟩

end ReeTag

end CFSG.LieType.Ree
