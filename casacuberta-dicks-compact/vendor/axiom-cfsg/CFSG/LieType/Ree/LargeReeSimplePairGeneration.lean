/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeSimplePairGeneration.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicDegreeIntersection
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.ParabolicWeylStabilizer
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedBruhatDecomposition
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.FixedWeylData
public import CFSG.LieType.Ree.FixedWeylStructure
public import CFSG.LieType.Ree.LargeReeBlockCollection
public import CFSG.LieType.Ree.LargeReeBlockData
public import CFSG.LieType.Ree.LocalBlockSylowAction
public import CFSG.LieType.Ree.NormalPositiveGeneration
public import CFSG.LieType.Ree.RelWeylRee
public import CFSG.LieType.Ree.RootBruhatEquivariance
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.Perm.Cycle.Type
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
open CFSG.LocalAnalysis.ComponentInitial
open scoped Pointwise

section Levi

variable {τ : Tag} {K : Type} [Field K]

theorem single_mem_parabolicRoots {J : Set (Fin τ.rank)} {i : Fin τ.rank} (hi : i ∈ J) :
    (Pi.single i 1 : Fin τ.rank → ℤ) ∈ parabolicRoots τ J :=
  ⟨isRoot_single τ i, fun k hk => Pi.single_eq_of_ne (fun h : k = i => hk (h ▸ hi)) 1⟩

theorem neg_single_mem_parabolicRoots
    {J : Set (Fin τ.rank)} {i : Fin τ.rank} (hi : i ∈ J) :
    (-Pi.single i 1 : Fin τ.rank → ℤ) ∈ parabolicRoots τ J :=
  ⟨IsRoot.neg (isRoot_single τ i), fun k hk => by
    rw [Pi.neg_apply, Pi.single_eq_of_ne (fun h : k = i => hk (h ▸ hi)) 1, neg_zero]⟩

theorem weylElt_mem_rootLevi
    {J : Set (Fin τ.rank)} {i : Fin τ.rank} (hi : i ∈ J) :
    weylElt τ K i 1 ∈ rootLevi τ K J := by
  rw [CFSG.Blueprint.Chevalley.weylElt_eq_xUnit_mul, ← pinnedX_single, ← pinnedX_neg_single]
  exact mul_mem (mul_mem (pinnedX_mem_rootSpan (single_mem_parabolicRoots hi) _)
    (pinnedX_mem_rootSpan (neg_single_mem_parabolicRoots hi) _))
    (pinnedX_mem_rootSpan (single_mem_parabolicRoots hi) _)

theorem canonicalRep_mem_rootLevi
    {J : Set (Fin τ.rank)} {w : WeylGroup τ}
    (hw : w ∈ parabolicWeylGroup τ J) :
    canonicalRep (coxeterSystem τ) K w ∈ rootLevi τ K J := by
  obtain ⟨ω, hω, rfl, hletters⟩ := (parabolic_Weyl_coordinate_stabilizer τ J).2.1 w hw
  rw [canonicalRep_wordProd hω]
  refine Subgroup.list_prod_mem _ fun x hx => ?_
  obtain ⟨i, hi, rfl⟩ := List.mem_map.1 hx
  exact weylElt_mem_rootLevi (hletters i hi)

end Levi

namespace ReeTag

variable {t : ReeTag} {K : Type} [Field K] [Finite K] [CharP K t.prime] {a : ℕ}

theorem exists_mul_of_mem_rootLevi_of_mem_reeFixedBorel
    {j : Fin t.fixedOrbitCount}
    {g : ModGL t.tag K} (hgL : g ∈ rootLevi t.tag K (t.fixedOrbitSet j))
    (hgB : g ∈ t.reeFixedBorel K a) :
    ∃ h ∈ t.reeFixedTorus K a, ∃ x ∈ t.reeFixedOrbitUnipotent K a j, g = h * x := by
  obtain ⟨hgB', hgΓ⟩ := Subgroup.mem_inf.1 hgB
  obtain ⟨h, hh, v, hv, rfl⟩ :=
    (large_Ree_parabolic_degree_intersection t.tag K (t.fixedOrbitSet j)).2.1 g
      (Subgroup.mem_inf.2 ⟨hgL, hgB'⟩)
  have hv' : v ∈ rootSpan t.tag K (t.fixedOrbitRoots j) := hv
  have hvU : v ∈ posUnipotent t.tag K := rootSpan_le_posUnipotent (fixedOrbitRoots_subset j) hv'
  have hha := torusGroup_le_adjointGroup t K hh
  have hva := rootSpan_le_adjointGroup _ hv'
  have hF := finiteReeAut_eq_of_mem_reeGamma hgΓ (mul_mem hha hva)
  have e : (⟨h * v, mul_mem hha hva⟩ : adjointGroup t.tag K) = ⟨h, hha⟩ * ⟨v, hva⟩ := rfl
  rw [e, map_mul, Subgroup.coe_mul] at hF
  have hFh := finiteReeAut_mem_torusGroup (a := a) hh hha
  have hFv := finiteReeAut_mem_of_map_le (a := a) (map_finiteReeAut_rootSpan_le fun α hα =>
    ⟨(mem_fixedOrbitRoots_iff.1 hα).1, dualRoot_mem_fixedOrbitRoots hα⟩) hv' hva
  obtain ⟨h1, h2⟩ := (triangular_borel_structure.{0, 0} t.tag K).2.2.2.2.2.2.1 _ hFh _ hh _
    (rootSpan_le_posUnipotent (fixedOrbitRoots_subset j) hFv) _ hvU hF
  exact ⟨h, Subgroup.mem_inf.2 ⟨hh, mem_reeGamma_of_fixed hha h1⟩, v,
    Subgroup.mem_inf.2 ⟨hv', mem_reeGamma_of_fixed hva h2⟩, rfl⟩

theorem reeFixedTorus_le_normalizer_reeFixedOrbitNegUnipotent
    (j : Fin t.fixedOrbitCount) :
    t.reeFixedTorus K a ≤
      Subgroup.normalizer (t.reeFixedOrbitNegUnipotent K a j : Set (ModGL t.tag K)) :=
  fun _ hh => Subgroup.inf_normalizer_le_normalizer_inf (Subgroup.mem_inf.2
    ⟨torusGroup_le_normalizer_rootSpan (fun _ hα => isRoot_of_mem_neg_fixedOrbitRoots hα)
      (Subgroup.mem_inf.1 hh).1, Subgroup.le_normalizer (Subgroup.mem_inf.1 hh).2⟩)

theorem reeFixedTorus_le_normalizer_reeLocalBlock
    (j : Fin t.fixedOrbitCount) :
    t.reeFixedTorus K a ≤
      Subgroup.normalizer (t.reeLocalBlock K a j : Set (ModGL t.tag K)) :=
  fun _ hh => Subgroup.inf_normalizer_le_normalizer_sup (t.reeFixedOrbitUnipotent K a j)
    (t.reeFixedOrbitNegUnipotent K a j) (Subgroup.mem_inf.2
    ⟨reeFixedTorus_le_normalizer_reeFixedOrbitUnipotent j hh,
      reeFixedTorus_le_normalizer_reeFixedOrbitNegUnipotent j hh⟩)

theorem reeFixedTorus_le_normalizer_iSup_reeLocalBlock :
    t.reeFixedTorus K a ≤ Subgroup.normalizer
      ((⨆ j, t.reeLocalBlock K a j : Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) :=
  fun _ hh => Subgroup.iInf_normalizer_le_normalizer_iSup _
    (Subgroup.mem_iInf.2 fun j => reeFixedTorus_le_normalizer_reeLocalBlock j hh)

theorem le_normalizer_iSup_reeLocalBlock :
    (⨆ j, t.reeLocalBlock K a j : Subgroup (ModGL t.tag K)) ≤ Subgroup.normalizer
      ((⨆ j, t.reeLocalBlock K a j : Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) :=
  Subgroup.le_normalizer

theorem canonicalRep_mem_normalizer_iSup_reeLocalBlock
    (j : Fin t.fixedOrbitCount) :
    canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) ∈ Subgroup.normalizer
      ((⨆ i, t.reeLocalBlock K a i : Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) := by
  obtain ⟨m, hm, hmn⟩ := exists_mem_reeLocalBlock_mk_eq (K := K) (a := a) j
  have hb : m⁻¹ * canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) ∈
      t.reeFixedBorel K a := QuotientGroup.eq.1 hmn
  have hbL : m⁻¹ * canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) ∈
      rootLevi t.tag K (t.fixedOrbitSet j) :=
    mul_mem (inv_mem (reeLocalBlock_le_rootLevi j hm))
      (canonicalRep_mem_rootLevi (fixedOrbitElement_mem_fixedOrbitWeyl j))
  obtain ⟨h, hh, x, hx, hhx⟩ := exists_mul_of_mem_rootLevi_of_mem_reeFixedBorel hbL hb
  have hMD := le_iSup (fun i => t.reeLocalBlock K a i) j
  have e : canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) = m * (h * x) := by
    rw [← hhx, mul_inv_cancel_left]
  rw [e]
  exact mul_mem (le_normalizer_iSup_reeLocalBlock (hMD hm))
    (mul_mem (reeFixedTorus_le_normalizer_iSup_reeLocalBlock hh)
      (le_normalizer_iSup_reeLocalBlock (hMD (reeFixedOrbitUnipotent_le_reeLocalBlock j hx))))

theorem reeFixedMonomial_le_normalizer_iSup_reeLocalBlock :
    t.reeFixedMonomial K a ≤ Subgroup.normalizer
      ((⨆ j, t.reeLocalBlock K a j : Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) := by
  rw [reeFixedMonomial_eq_sup]
  refine sup_le reeFixedTorus_le_normalizer_iSup_reeLocalBlock ((Subgroup.closure_le _).2 ?_)
  rintro _ ⟨j, rfl⟩
  exact canonicalRep_mem_normalizer_iSup_reeLocalBlock j

theorem map_conj_reeFixedOrbitUnipotent_le_iSup
    {w : WeylGroup t.tag} (hw : w ∈ t.relWeylRee)
    (j : Fin t.fixedOrbitCount) :
    (t.reeFixedOrbitUnipotent K a j).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom ≤
      ⨆ i, t.reeLocalBlock K a i := by
  rintro _ ⟨x, hx, rfl⟩
  have hN := reeFixedMonomial_le_normalizer_iSup_reeLocalBlock (K := K) (a := a)
    (canonicalRep_mem_reeFixedMonomial t K a hw)
  exact (Subgroup.mem_normalizer_iff.1 hN x).1
    (le_iSup (fun i => t.reeLocalBlock K a i) j (reeFixedOrbitUnipotent_le_reeLocalBlock j hx))

theorem reeGamma_le_normalizer_iSup_reeLocalBlock
    (hU : t.reeFixedPosUnipotent K a ≤ ⨆ j, t.reeLocalBlock K a j) :
    t.reeGamma K a ≤ Subgroup.normalizer
      ((⨆ j, t.reeLocalBlock K a j : Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) := by
  rw [reeGamma_eq_sup_closure]
  refine sup_le (fun b hb => ?_) ((Subgroup.closure_le _).2 ?_)
  · have hb' : b ∈ (t.reeFixedBorel K a : Set (ModGL t.tag K)) := hb
    rw [reeFixedBorel_eq_mul'] at hb'
    obtain ⟨u, hu, h, hh, rfl⟩ := hb'
    exact mul_mem (le_normalizer_iSup_reeLocalBlock (hU hu))
      (reeFixedTorus_le_normalizer_iSup_reeLocalBlock hh)
  · rintro _ ⟨j, rfl⟩
    exact canonicalRep_mem_normalizer_iSup_reeLocalBlock j

theorem reeLocalBlock_le_reeGamma
    (j : Fin t.fixedOrbitCount) :
    t.reeLocalBlock K a j ≤ t.reeGamma K a :=
  sup_le inf_le_right inf_le_right

theorem reeGamma_eq_iSup_reeLocalBlock
    (hK : Nat.card K = t.prime ^ (2 * a + 1))
    (hU : t.reeFixedPosUnipotent K a ≤ ⨆ j, t.reeLocalBlock K a j) :
    t.reeGamma K a = ⨆ j, t.reeLocalBlock K a j := by
  refine le_antisymm ?_ (iSup_le reeLocalBlock_le_reeGamma)
  rw [← ree_normal_positive_generation t a K hK, Subgroup.closure_le]
  rintro _ ⟨g, hg, u, hu, rfl⟩
  exact (Subgroup.mem_normalizer_iff.1 (reeGamma_le_normalizer_iSup_reeLocalBlock hU hg) u).1
    (hU hu)

@[expose] def largeReePosIndex : Fin 8 → Fin 16 :=
  ![0, 1, 3, 4, 6, 9, 11, 12]

@[expose] def largeReePosOrder (k : Fin 8) : Set (Fin F4.tag.rank → ℤ) :=
  {x | x ∈ largeReeBlockTable (largeReePosIndex k)}

theorem largeReePosIndex_check :
    (∀ k, ∀ x ∈ largeReeBlockTable (largeReePosIndex k), 0 < height x) ∧
      ∀ i : Fin 16, (∀ x ∈ largeReeBlockTable i, 0 < height x) → ∃ k, largeReePosIndex k = i := by
  decide +kernel

theorem largeReePosIndex_injective : Function.Injective largeReePosIndex := by
  decide

theorem largeReePosOrder_injective : Function.Injective largeReePosOrder :=
  largeReeBlockSet_injective.comp largeReePosIndex_injective

theorem range_largeReePosOrder :
    Set.range largeReePosOrder = largeReePosBlocks := by
  ext Q
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨largeReeBlockSet_mem (largeReePosIndex k),
      (largeReeBlockSet_subset_iff _).2 (largeReePosIndex_check.1 k)⟩
  · rintro ⟨hQ, hpos⟩
    rw [largeReeBlocks_eq_range] at hQ
    obtain ⟨i, rfl⟩ := hQ
    obtain ⟨k, rfl⟩ := largeReePosIndex_check.2 i ((largeReeBlockSet_subset_iff i).1 hpos)
    exact ⟨k, rfl⟩

theorem reeFixedPosUnipotent_le_iSup_reeLocalBlock_F4
    [CharP K F4.prime] :
    F4.reeFixedPosUnipotent K a ≤ ⨆ j, F4.reeLocalBlock K a j := by
  intro u hu
  obtain ⟨x, hx, rfl⟩ := (bijOn_list_prod_largeReeBlockGroup K a largeReePosOrder
    largeReePosOrder_injective range_largeReePosOrder).2.2 hu
  refine Subgroup.list_prod_mem _ fun y hy => ?_
  obtain ⟨k, rfl⟩ := List.mem_ofFn.1 hy
  have hQ : largeReePosOrder k ∈ largeReeBlocks := by
    have h := Set.mem_range_self (f := largeReePosOrder) k
    rw [range_largeReePosOrder] at h
    exact h.1
  obtain ⟨w, hw, j, hwj⟩ := hQ
  have hxk : x k ∈ largeReeBlockGroup K a (largeReePosOrder k) := hx k (Set.mem_univ k)
  rw [hwj, largeReeBlockGroup_eq_map K a hw j] at hxk
  exact map_conj_reeFixedOrbitUnipotent_le_iSup hw j hxk

theorem large_Ree_simple_pair_generation
    (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K F4.prime] (hK : Nat.card K = 2 ^ (2 * a + 1)) :
    F4.reeGamma K a =
      F4.reeLocalBlock K a ⟨0, by decide⟩ ⊔ F4.reeLocalBlock K a ⟨1, by decide⟩ := by
  rw [reeGamma_eq_iSup_reeLocalBlock (t := F4) hK reeFixedPosUnipotent_le_iSup_reeLocalBlock_F4]
  refine le_antisymm (iSup_le fun j => ?_)
    (sup_le (le_iSup (fun j => F4.reeLocalBlock K a j) ⟨0, by decide⟩)
      (le_iSup (fun j => F4.reeLocalBlock K a j) ⟨1, by decide⟩))
  obtain ⟨j, hj⟩ := j
  change j < 2 at hj
  interval_cases j
  · exact le_sup_left
  · exact le_sup_right

end ReeTag

end CFSG.LieType.Ree
