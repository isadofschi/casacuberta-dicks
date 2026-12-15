/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeSylowOpposition.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSylowOpposition
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Check
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.BorelSelfNormalizers
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedBruhatDecomposition
public import CFSG.LieType.Ree.FixedMonomialQuotient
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
public import CFSG.LieType.Steinberg.Collection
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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
open scoped Pointwise

namespace ReeTag

variable {t : ReeTag} {K : Type} [Field K] [Finite K] [CharP K t.prime] {a : ℕ}

theorem reeFixedPosUnipotent_le_reeGamma :
    t.reeFixedPosUnipotent K a ≤ t.reeGamma K a :=
  inf_le_right

theorem reeFixedNegUnipotent_le_reeGamma :
    t.reeFixedNegUnipotent K a ≤ t.reeGamma K a :=
  inf_le_right

theorem reeFixedBorel_le_normalizer_reeFixedPosUnipotent :
    t.reeFixedBorel K a ≤
      Subgroup.normalizer (t.reeFixedPosUnipotent K a : Set (ModGL t.tag K)) :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer reeFixedPosUnipotent_le_reeFixedBorel).1
    reeFixedPosUnipotent_subgroupOf_normal

theorem reeFixedPosUnipotent_inf_reeFixedNegUnipotent :
    t.reeFixedPosUnipotent K a ⊓ t.reeFixedNegUnipotent K a = ⊥ :=
  eq_bot_iff.2 ((inf_le_inf_right _ reeFixedPosUnipotent_le_reeFixedBorel).trans
    reeFixedBorel_inf_reeFixedNegUnipotent.le)

section Sylow

theorem isPGroup_reeFixedPosUnipotent_subgroupOf :
    IsPGroup t.prime ((t.reeFixedPosUnipotent K a).subgroupOf (t.reeGamma K a)) :=
  ((isPGroup_posUnipotent t.prime t.tag).to_le
    (inf_le_left : t.reeFixedPosUnipotent K a ≤ _)).of_equiv
      (Subgroup.subgroupOfEquivOfLe reeFixedPosUnipotent_le_reeGamma).symm

theorem pow_card_sub_one_mem_reeFixedPosUnipotent
    {b : ModGL t.tag K}
    (hb : b ∈ t.reeFixedBorel K a) : b ^ (Nat.card K - 1) ∈ t.reeFixedPosUnipotent K a := by
  have hb' : b ∈ (t.reeFixedBorel K a : Set (ModGL t.tag K)) := hb
  rw [reeFixedBorel_eq_mul'] at hb'
  obtain ⟨u, hu, h, hh, rfl⟩ := hb'
  obtain ⟨u', hu', e⟩ := exists_mul_pow_eq_mul_pow hu
    (reeFixedBorel_le_normalizer_reeFixedPosUnipotent (reeFixedTorus_le_reeFixedBorel hh))
    (Nat.card K - 1)
  have hhT : h ∈ torusGroup t.tag K := (Subgroup.mem_inf.1 hh).1
  rw [e, pow_card_sub_one_eq_one_of_mem_diagonalGroup (torusGroup_le_diagonalGroup hhT), mul_one]
  exact hu'

theorem not_dvd_index_reeFixedPosUnipotent
    [Fact t.prime.Prime] :
    ¬ t.prime ∣ ((t.reeFixedPosUnipotent K a).subgroupOf (t.reeGamma K a)).index := by
  have := finite_modGL (τ := t.tag) (K := K)
  refine not_dvd_index_of_forall_pow_mem isPGroup_reeFixedPosUnipotent_subgroupOf
    (not_dvd_natCard_sub_one (K := K) t.prime) fun x hx => ?_
  rw [Subgroup.mem_subgroupOf]
  have hxB : (x : ModGL t.tag K) ∈ t.reeFixedBorel K a := by
    rw [← reeGamma_inf_normalizer_reeFixedPosUnipotent]
    exact Subgroup.mem_inf.2 ⟨x.2,
      mem_normalizer_of_mem_normalizer_subgroupOf reeFixedPosUnipotent_le_reeGamma hx⟩
  exact pow_card_sub_one_mem_reeFixedPosUnipotent hxB

end Sylow

theorem reeFixedPosUnipotent_inf_map_conj_eq_bot_iff
    {w₀ : WeylGroup t.tag}
    (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀)
    {w : WeylGroup t.tag} (hw : w ∈ t.relWeylRee) {g : ModGL t.tag K}
    (hg : g ∈ t.reeFixedBruhatCell K a w) :
    t.reeFixedPosUnipotent K a ⊓
        (t.reeFixedPosUnipotent K a).map (MulAut.conj g).toMonoidHom = ⊥ ↔ w = w₀ := by
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_reeFixedBruhatCell.1 hg
  have hBN := reeFixedBorel_le_normalizer_reeFixedPosUnipotent (t := t) (K := K) (a := a)
  have hred : t.reeFixedPosUnipotent K a ⊓ (t.reeFixedPosUnipotent K a).map
      (MulAut.conj (b * canonicalRep (coxeterSystem t.tag) K w * b')).toMonoidHom =
      (t.reeFixedPosUnipotent K a ⊓ (t.reeFixedPosUnipotent K a).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom).map
          (MulAut.conj b).toMonoidHom := by
    rw [map_conj_mul, map_conj_mul, map_conj_eq_of_mem_normalizer (hBN hb'),
      Subgroup.map_inf_eq _ _ _ (MulAut.conj b).injective, map_conj_eq_of_mem_normalizer (hBN hb)]
  rw [hred, Subgroup.map_eq_bot_iff_of_injective _ (MulAut.conj b).injective]
  constructor
  · intro hbot
    by_contra hne
    have hv : w₀ * w⁻¹ ∈ t.relWeylRee := mul_mem (longest_mem_relWeylRee hw₀) (inv_mem hw)
    have hv1 : w₀ * w⁻¹ ≠ 1 := fun h => hne (mul_inv_eq_one.1 h).symm
    obtain ⟨j, hj⟩ := exists_fixedOrbitRoots_neg hv hv1
    have hpos : ∀ α ∈ t.fixedOrbitRoots j, 0 < height (w⁻¹ • α) := fun α hα => by
      have h1 := hj α hα
      rw [mul_smul, smul_longest hw₀, height_neg] at h1
      omega
    have hn : canonicalRep (coxeterSystem t.tag) K w ∈ t.reeGamma K a :=
      (canonicalRep_mem_reeFixedMonomial t K a hw).2
    have hroots : ∀ α ∈ (fun α => w⁻¹ • α) '' t.fixedOrbitRoots j, IsRoot t.tag α := by
      rintro _ ⟨α, hα, rfl⟩
      exact IsRoot.smul (mem_fixedOrbitRoots_iff.1 hα).1 _
    have htrans : (rootSpan t.tag K ((fun α => w⁻¹ • α) '' t.fixedOrbitRoots j) ⊓
        t.reeGamma K a).map (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom =
          t.reeFixedOrbitUnipotent K a j := by
      rw [Subgroup.map_inf_eq _ _ _ (MulAut.conj _).injective,
        (canonical_weyl_root_transport t.tag K).1 w _ hroots, Set.image_image,
        map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer hn)]
      simp only [smul_inv_smul, Set.image_id']
      rfl
    have hle : rootSpan t.tag K ((fun α => w⁻¹ • α) '' t.fixedOrbitRoots j) ⊓
        t.reeGamma K a ≤ t.reeFixedPosUnipotent K a :=
      inf_le_inf_right _ (rootSpan_le_posUnipotent fun α hα => ⟨hroots α hα, by
        obtain ⟨β, hβ, rfl⟩ := hα
        exact hpos β hβ⟩)
    obtain ⟨u, hu, hu1⟩ := exists_ne_one_mem_reeFixedOrbitUnipotent (K := K) (a := a) j
    have hx : u ∈ t.reeFixedPosUnipotent K a ⊓ (t.reeFixedPosUnipotent K a).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom := by
      refine Subgroup.mem_inf.2 ⟨reeFixedOrbitUnipotent_le_reeFixedPosUnipotent j hu,
        Subgroup.map_mono hle ?_⟩
      rw [htrans]
      exact hu
    rw [hbot, Subgroup.mem_bot] at hx
    exact hu1 hx
  · rintro rfl
    rw [map_conj_reeFixedPosUnipotent hw₀]
    exact reeFixedPosUnipotent_inf_reeFixedNegUnipotent

theorem large_Ree_Sylow_opposition
    (t : ReeTag) (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K t.prime] (w₀ : WeylGroup t.tag)
    (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀) :
    (∃ P : Sylow t.prime (t.reeGamma K a), (P : Subgroup (t.reeGamma K a)) =
      (t.reeFixedPosUnipotent K a).subgroupOf (t.reeGamma K a)) ∧
    (∃ P : Sylow t.prime (t.reeGamma K a), (P : Subgroup (t.reeGamma K a)) =
      (t.reeFixedNegUnipotent K a).subgroupOf (t.reeGamma K a)) ∧
    t.reeFixedPosUnipotent K a ⊓ t.reeFixedNegUnipotent K a = ⊥ ∧
    (∀ w ∈ t.relWeylRee, ∀ g ∈ t.reeFixedBruhatCell K a w,
      t.reeFixedPosUnipotent K a ⊓
          (t.reeFixedPosUnipotent K a).map (MulAut.conj g).toMonoidHom = ⊥ ↔ w = w₀) ∧
    (∀ S : Sylow t.prime (t.reeGamma K a),
      (t.reeFixedPosUnipotent K a).subgroupOf (t.reeGamma K a) ⊓ S = ⊥ ↔
        ∃ u ∈ (t.reeFixedPosUnipotent K a).subgroupOf (t.reeGamma K a),
          (S : Subgroup (t.reeGamma K a)) =
            ((t.reeFixedNegUnipotent K a).subgroupOf (t.reeGamma K a)).map
              (MulAut.conj u).toMonoidHom) ∧
    ∀ α : MulAut (t.reeGamma K a), ∃ (c : t.reeGamma K a) (β : MulAut (t.reeGamma K a)),
      ((t.reeFixedPosUnipotent K a).subgroupOf (t.reeGamma K a)).map β.toMonoidHom =
        (t.reeFixedPosUnipotent K a).subgroupOf (t.reeGamma K a) ∧
      ((t.reeFixedNegUnipotent K a).subgroupOf (t.reeGamma K a)).map β.toMonoidHom =
        (t.reeFixedNegUnipotent K a).subgroupOf (t.reeGamma K a) ∧
      α = MulAut.conj c * β := by
  have : Fact t.prime.Prime := ⟨by cases t <;> decide⟩
  have := finite_modGL (τ := t.tag) (K := K)
  have hUC := reeFixedPosUnipotent_le_reeGamma (t := t) (K := K) (a := a)
  have hVC := reeFixedNegUnipotent_le_reeGamma (t := t) (K := K) (a := a)
  have hn₀ : canonicalRep (coxeterSystem t.tag) K w₀ ∈ t.reeGamma K a :=
    (canonicalRep_mem_reeFixedMonomial t K a (longest_mem_relWeylRee hw₀)).2
  have hUp := isPGroup_reeFixedPosUnipotent_subgroupOf (t := t) (K := K) (a := a)
  have hUi := not_dvd_index_reeFixedPosUnipotent (t := t) (K := K) (a := a)
  have hPU := IsPGroup.toSylow_coe hUp hUi
  set PU : Sylow t.prime (t.reeGamma K a) := hUp.toSylow hUi
  set n₀ : t.reeGamma K a := ⟨_, hn₀⟩ with hn₀def
  have hPV : ((n₀ • PU : Sylow t.prime (t.reeGamma K a)) : Subgroup (t.reeGamma K a)) =
      (t.reeFixedNegUnipotent K a).subgroupOf (t.reeGamma K a) := by
    rw [coe_smul_sylow_eq_map, hPU, map_conj_subgroupOf hUC, hn₀def,
      map_conj_reeFixedPosUnipotent hw₀]
  set PV : Sylow t.prime (t.reeGamma K a) := n₀ • PU
  set UC := (t.reeFixedPosUnipotent K a).subgroupOf (t.reeGamma K a) with hUCdef
  set VC := (t.reeFixedNegUnipotent K a).subgroupOf (t.reeGamma K a) with hVCdef
  have hUV : UC ⊓ VC = ⊥ := by
    refine eq_bot_iff.2 fun x hx => ?_
    have h : (x : ModGL t.tag K) ∈ t.reeFixedPosUnipotent K a ⊓ t.reeFixedNegUnipotent K a :=
      Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 hx).1, (Subgroup.mem_inf.1 hx).2⟩
    rw [reeFixedPosUnipotent_inf_reeFixedNegUnipotent, Subgroup.mem_bot] at h
    exact Subgroup.mem_bot.2 (Subtype.ext h)
  have hkey : ∀ S : Sylow t.prime (t.reeGamma K a), UC ⊓ S = ⊥ →
      ∃ u ∈ UC, (S : Subgroup (t.reeGamma K a)) = VC.map (MulAut.conj u).toMonoidHom := by
    intro S hS
    obtain ⟨c, hc⟩ := MulAction.exists_smul_eq (t.reeGamma K a) PU S
    have hSc : (S : Subgroup (t.reeGamma K a)) = UC.map (MulAut.conj c).toMonoidHom := by
      rw [← hc, coe_smul_sylow_eq_map, hPU]
    rw [hSc, map_conj_subgroupOf hUC] at hS ⊢
    have hamb : t.reeFixedPosUnipotent K a ⊓
        (t.reeFixedPosUnipotent K a).map (MulAut.conj (c : ModGL t.tag K)).toMonoidHom = ⊥ := by
      refine eq_bot_iff.2 fun x hx => ?_
      have hxC : x ∈ t.reeGamma K a := hUC (Subgroup.mem_inf.1 hx).1
      have h : (⟨x, hxC⟩ : t.reeGamma K a) ∈ UC ⊓ ((t.reeFixedPosUnipotent K a).map
          (MulAut.conj (c : ModGL t.tag K)).toMonoidHom).subgroupOf (t.reeGamma K a) :=
        Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 hx).1, (Subgroup.mem_inf.1 hx).2⟩
      rw [hS, Subgroup.mem_bot] at h
      exact Subgroup.mem_bot.2 (congrArg Subtype.val h)
    have hcell : (c : ModGL t.tag K) ∈ ⋃ w : t.relWeylRee, t.reeFixedBruhatCell K a w := by
      rw [← reeGamma_eq_iUnion_reeFixedBruhatCell]
      exact c.2
    obtain ⟨⟨w, hw⟩, hcw⟩ := Set.mem_iUnion.1 hcell
    obtain rfl := (reeFixedPosUnipotent_inf_map_conj_eq_bot_iff hw₀ hw hcw).1 hamb
    obtain ⟨b, hb, b', hb', hbb⟩ := mem_reeFixedBruhatCell.1 hcw
    have hb'' : b ∈ (t.reeFixedPosUnipotent K a : Set (ModGL t.tag K)) *
        (t.reeFixedTorus K a : Set (ModGL t.tag K)) := by
      rw [← reeFixedBorel_eq_mul']
      exact hb
    obtain ⟨u, hu, h, hh, rfl⟩ := hb''
    have hmapc : (t.reeFixedPosUnipotent K a).map
        (MulAut.conj (c : ModGL t.tag K)).toMonoidHom =
          (t.reeFixedNegUnipotent K a).map (MulAut.conj u).toMonoidHom := by
      rw [← hbb, map_conj_mul, map_conj_mul, map_conj_eq_of_mem_normalizer
        (reeFixedBorel_le_normalizer_reeFixedPosUnipotent hb'),
        map_conj_reeFixedPosUnipotent hw₀, map_conj_mul, map_conj_eq_of_mem_normalizer
        (reeFixedTorus_le_normalizer_reeFixedNegUnipotent hh)]
    refine ⟨⟨u, hUC hu⟩, hu, ?_⟩
    rw [hmapc, map_conj_subgroupOf hVC]
  have hkey' : ∀ S : Sylow t.prime (t.reeGamma K a),
      (∃ u ∈ UC, (S : Subgroup (t.reeGamma K a)) = VC.map (MulAut.conj u).toMonoidHom) →
        UC ⊓ S = ⊥ := by
    rintro S ⟨u, hu, hS⟩
    rw [hS, ← map_conj_self hu, ← Subgroup.map_inf_eq _ _ _ (MulAut.conj u).injective, hUV,
      Subgroup.map_bot]
  have hAut : ∀ α : MulAut (t.reeGamma K a), ∃ (c : t.reeGamma K a)
      (β : MulAut (t.reeGamma K a)),
        UC.map β.toMonoidHom = UC ∧ VC.map β.toMonoidHom = VC ∧ α = MulAut.conj c * β := by
    intro α
    obtain ⟨c, hc⟩ := MulAction.exists_smul_eq (t.reeGamma K a) PU (α • PU)
    have hαU : UC.map α.toMonoidHom = UC.map (MulAut.conj c).toMonoidHom := by
      rw [← hPU, ← coe_mulAut_smul_sylow, ← coe_smul_sylow_eq_map, hc]
    set α₁ := (MulAut.conj c)⁻¹ * α with hα₁
    have hα₁U : UC.map α₁.toMonoidHom = UC := by
      rw [map_mulAut_mul, hαU, ← map_mulAut_mul, inv_mul_cancel, map_mulAut_one]
    have hS : UC ⊓ ((α₁ • PV : Sylow t.prime (t.reeGamma K a)) : Subgroup (t.reeGamma K a)) =
        ⊥ := by
      rw [coe_mulAut_smul_sylow, hPV, ← hα₁U, ← Subgroup.map_inf_eq _ _ _ α₁.injective, hUV,
        Subgroup.map_bot]
    obtain ⟨u, hu, hu'⟩ := hkey _ hS
    rw [coe_mulAut_smul_sylow, hPV] at hu'
    refine ⟨c * u, (MulAut.conj u)⁻¹ * α₁, ?_, ?_, ?_⟩
    · rw [map_mulAut_mul, hα₁U, ← map_inv, map_conj_self (inv_mem hu)]
    · rw [map_mulAut_mul, hu', ← map_mulAut_mul, inv_mul_cancel, map_mulAut_one]
    · rw [hα₁, map_mul]
      group
  exact ⟨⟨PU, hPU⟩, ⟨PV, hPV⟩, reeFixedPosUnipotent_inf_reeFixedNegUnipotent,
    fun w hw g hg => reeFixedPosUnipotent_inf_map_conj_eq_bot_iff hw₀ hw hg,
    fun S => ⟨hkey S, hkey' S⟩, hAut⟩

end ReeTag

end CFSG.LieType.Ree
