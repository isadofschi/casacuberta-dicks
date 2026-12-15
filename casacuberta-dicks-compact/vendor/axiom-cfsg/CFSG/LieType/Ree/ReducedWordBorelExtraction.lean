/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/ReducedWordBorelExtraction.lean`.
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
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Check
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.StandardParabolic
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
public import CFSG.LieType.Ree.FixedTwoCellParabolics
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

omit [Finite K] [CharP K t.prime] in
theorem list_prod_map_fixedOrbitElement_mem
    (ω : List (Fin t.fixedOrbitCount)) :
    (ω.map t.fixedOrbitElement).prod ∈ t.relWeylRee :=
  Subgroup.list_prod_mem _ fun x hx => by
    obtain ⟨j, -, rfl⟩ := List.mem_map.1 hx
    exact fixedOrbitElement_mem j

theorem exists_canonicalRep_inv_mul_eq
    {x y : WeylGroup t.tag} (hx : x ∈ t.relWeylRee)
    (hy : y ∈ t.relWeylRee) :
    ∃ h ∈ t.reeFixedTorus K a, (canonicalRep (coxeterSystem t.tag) K x)⁻¹ *
      canonicalRep (coxeterSystem t.tag) K y =
        canonicalRep (coxeterSystem t.tag) K (x⁻¹ * y) * h := by
  have hxy : x⁻¹ * y ∈ t.relWeylRee := mul_mem (inv_mem hx) hy
  let m : t.reeFixedMonomial K a :=
    (⟨_, canonicalRep_mem_reeFixedMonomial t K a hxy⟩ : t.reeFixedMonomial K a)⁻¹ *
      ((⟨_, canonicalRep_mem_reeFixedMonomial t K a hx⟩ : t.reeFixedMonomial K a)⁻¹ *
        ⟨_, canonicalRep_mem_reeFixedMonomial t K a hy⟩)
  have hm : m ∈ (t.reeFixedWeylHom K a).ker := by
    rw [MonoidHom.mem_ker]
    simp only [m, map_mul, map_inv, reeFixedWeylHom_canonicalRep t K a hx,
      reeFixedWeylHom_canonicalRep t K a hy, reeFixedWeylHom_canonicalRep t K a hxy]
    group
  rw [reeFixedWeylHom_ker] at hm
  refine ⟨(m : ModGL t.tag K), Subgroup.mem_subgroupOf.1 hm, ?_⟩
  simp only [m, Subgroup.coe_mul, Subgroup.coe_inv]
  group

theorem canonicalRep_fixedOrbitElement_mem_of_neg
    {A : Subgroup (ModGL t.tag K)}
    (hBA : t.reeFixedBorel K a ≤ A) {w : WeylGroup t.tag} (hw : w ∈ t.relWeylRee)
    (hwA : (t.reeFixedBorel K a).map
      (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom ≤ A)
    {j : Fin t.fixedOrbitCount} (hneg : ∀ α ∈ t.fixedOrbitRoots j, height (w⁻¹ • α) < 0) :
    canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) ∈ A := by
  obtain ⟨u, hu, hu1⟩ := exists_ne_one_mem_reeFixedOrbitUnipotent (K := K) (a := a) j
  have hnΓ : canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) ∈ t.reeGamma K a :=
    (canonicalRep_mem_reeFixedMonomial t K a (fixedOrbitElement_mem j)).2
  have hnwΓ : canonicalRep (coxeterSystem t.tag) K w ∈ t.reeGamma K a :=
    (canonicalRep_mem_reeFixedMonomial t K a hw).2
  have huB : u ∈ t.reeFixedBorel K a :=
    reeFixedPosUnipotent_le_reeFixedBorel (reeFixedOrbitUnipotent_le_reeFixedPosUnipotent j hu)
  have hyΓ : canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) * u *
      (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j))⁻¹ ∈ t.reeGamma K a :=
    mul_mem (mul_mem hnΓ (Subgroup.mem_inf.1 hu).2) (inv_mem hnΓ)
  have hyS : canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) * u *
      (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j))⁻¹ ∈
        rootSpan t.tag K (Neg.neg '' t.fixedOrbitRoots j) := by
    have hmap := (canonical_weyl_root_transport t.tag K).1 (t.fixedOrbitElement j)
      (t.fixedOrbitRoots j) fun α hα => (mem_fixedOrbitRoots_iff.1 hα).1
    rw [image_fixedOrbitRoots] at hmap
    rw [← hmap]
    exact ⟨u, (Subgroup.mem_inf.1 hu).1, rfl⟩
  have hyA : canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) * u *
      (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j))⁻¹ ∈ A := by
    apply hwA
    have hS : ∀ α ∈ (fun α => -(w⁻¹ • α)) '' t.fixedOrbitRoots j, IsRoot t.tag α := by
      rintro _ ⟨β, hβ, rfl⟩
      exact IsRoot.neg (IsRoot.smul (mem_fixedOrbitRoots_iff.1 hβ).1 w⁻¹)
    have hwS : (fun α => w • α) '' ((fun α => -(w⁻¹ • α)) '' t.fixedOrbitRoots j) =
        Neg.neg '' t.fixedOrbitRoots j := by
      rw [Set.image_image]
      exact Set.image_congr fun x _ => by rw [smul_neg, smul_inv_smul]
    have hmap := (canonical_weyl_root_transport t.tag K).1 w _ hS
    rw [hwS] at hmap
    rw [← hmap] at hyS
    obtain ⟨x, hxS, hx⟩ := hyS
    have hx' : canonicalRep (coxeterSystem t.tag) K w * x *
        (canonicalRep (coxeterSystem t.tag) K w)⁻¹ =
          canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) * u *
            (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j))⁻¹ := hx
    have hxΓ : x ∈ t.reeGamma K a := by
      have e : x = (canonicalRep (coxeterSystem t.tag) K w)⁻¹ *
          (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) * u *
            (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j))⁻¹) *
          canonicalRep (coxeterSystem t.tag) K w := by
        rw [← hx']
        group
      rw [e]
      exact mul_mem (mul_mem (inv_mem hnwΓ) hyΓ) hnwΓ
    have hxU : x ∈ posUnipotent t.tag K := by
      refine rootSpan_le_posUnipotent (fun α hα => ⟨hS α hα, ?_⟩) hxS
      obtain ⟨β, hβ, rfl⟩ := hα
      rw [height_neg]
      have := hneg β hβ
      omega
    exact ⟨x, reeFixedPosUnipotent_le_reeFixedBorel (Subgroup.mem_inf.2 ⟨hxU, hxΓ⟩), hx⟩
  have hyP : canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) * u *
      (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j))⁻¹ ∈
        ((t.reeGamma K a ⊓ parabolicSubgroup t.tag K (t.fixedOrbitSet j) :
          Subgroup (ModGL t.tag K)) : Set (ModGL t.tag K)) := by
    have hnP := canonicalRep_fixedOrbitElement_mem_reeGamma_inf (K := K) (a := a) j
    exact mul_mem (mul_mem hnP (reeFixedBorel_le_reeGamma_inf_parabolicSubgroup j huB))
      (inv_mem hnP)
  rw [coe_reeGamma_inf_parabolicSubgroup] at hyP
  rcases hyP with hyB | hyD
  · have hU := canonicalRep_conj_mem_reeFixedNegUnipotent (fixedOrbitElement_mem j)
      (fun _ hα => height_fixedOrbitElement_smul_neg hα) hu
    have h₁ : canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) * u *
        (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j))⁻¹ ∈
          t.reeFixedBorel K a ⊓ t.reeFixedNegUnipotent K a := Subgroup.mem_inf.2 ⟨hyB, hU⟩
    rw [reeFixedBorel_inf_reeFixedNegUnipotent, Subgroup.mem_bot, mul_inv_eq_one,
      mul_eq_left] at h₁
    exact absurd h₁ hu1
  · obtain ⟨b, hb, b', hb', hbb⟩ := mem_reeFixedBruhatCell.1 hyD
    have e : canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) =
        b⁻¹ * (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) * u *
          (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j))⁻¹) * b'⁻¹ := by
      rw [← hbb]
      group
    rw [e]
    exact mul_mem (mul_mem (inv_mem (hBA hb)) hyA) (inv_mem (hBA hb'))

theorem canonicalRep_mem_of_reduced
    {A : Subgroup (ModGL t.tag K)}
    (hBA : t.reeFixedBorel K a ≤ A) :
    ∀ (ω : List (Fin t.fixedOrbitCount)) {w : WeylGroup t.tag},
      (ω.map t.fixedOrbitElement).prod = w → ω.length = t.fixedRelLength w →
      (t.reeFixedBorel K a).map
          (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom ≤ A →
      ∀ j ∈ ω, canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) ∈ A
  | [], _, _, _, _, j, hj => absurd hj List.not_mem_nil
  | i :: ω, w, hω, hred, hwA, j, hj => by
    have hw : w ∈ t.relWeylRee := hω ▸ list_prod_map_fixedOrbitElement_mem (i :: ω)
    have hwv : w = t.fixedOrbitElement i * (ω.map t.fixedOrbitElement).prod := by
      rw [← hω, List.map_cons, List.prod_cons]
    have hzw : t.fixedOrbitElement i * w = (ω.map t.fixedOrbitElement).prod := by
      rw [hwv, ← mul_assoc, fixedOrbitElement_mul_self, one_mul]
    rw [List.length_cons] at hred
    have hneg : ∀ α ∈ t.fixedOrbitRoots i, height (w⁻¹ • α) < 0 := by
      rcases fixedOrbitRoots_sign (inv_mem hw) i with h | h
      · have h1 := (lengths_fixedOrbitElement_mul_of_pos hw h).1
        rw [hzw] at h1
        have h2 := fixedRelLength_le (t := t) (ω := ω) rfl
        omega
      · exact h
    have hi := canonicalRep_fixedOrbitElement_mem_of_neg hBA hw hwA hneg
    have hvred : ω.length = t.fixedRelLength (ω.map t.fixedOrbitElement).prod := by
      have h1 := (lengths_fixedOrbitElement_mul_of_neg hw hneg).1
      rw [hzw] at h1
      omega
    have hvA : (t.reeFixedBorel K a).map (MulAut.conj (canonicalRep (coxeterSystem t.tag) K
        (ω.map t.fixedOrbitElement).prod)).toMonoidHom ≤ A := by
      obtain ⟨h, hh, hm⟩ := exists_canonicalRep_inv_mul_eq (K := K) (a := a)
        (fixedOrbitElement_mem i) hw
      rw [fixedOrbitElement_inv, hzw] at hm
      have hv : canonicalRep (coxeterSystem t.tag) K (ω.map t.fixedOrbitElement).prod =
          (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement i))⁻¹ *
            canonicalRep (coxeterSystem t.tag) K w * h⁻¹ :=
        eq_mul_inv_of_mul_eq hm.symm
      rintro _ ⟨b, hb, rfl⟩
      have hhB := reeFixedTorus_le_reeFixedBorel hh
      have hb' : h⁻¹ * b * h ∈ t.reeFixedBorel K a := mul_mem (mul_mem (inv_mem hhB) hb) hhB
      have hc : canonicalRep (coxeterSystem t.tag) K w * (h⁻¹ * b * h) *
          (canonicalRep (coxeterSystem t.tag) K w)⁻¹ ∈ A := hwA ⟨_, hb', rfl⟩
      have e : (MulAut.conj (canonicalRep (coxeterSystem t.tag) K
          (ω.map t.fixedOrbitElement).prod)).toMonoidHom b =
            (canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement i))⁻¹ *
              (canonicalRep (coxeterSystem t.tag) K w * (h⁻¹ * b * h) *
                (canonicalRep (coxeterSystem t.tag) K w)⁻¹) *
              canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement i) := by
        change canonicalRep (coxeterSystem t.tag) K (ω.map t.fixedOrbitElement).prod * b *
            (canonicalRep (coxeterSystem t.tag) K (ω.map t.fixedOrbitElement).prod)⁻¹ = _
        rw [hv]
        group
      rw [e]
      exact mul_mem (mul_mem (inv_mem hi) hc) hi
    rcases List.mem_cons.1 hj with rfl | hj
    · exact hi
    · exact canonicalRep_mem_of_reduced hBA ω rfl hvred hvA j hj

theorem ree_reduced_word_Borel_extraction
    (t : ReeTag) (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K t.prime] (A : Subgroup (ModGL t.tag K)) (hBA : t.reeFixedBorel K a ≤ A)
    {w : WeylGroup t.tag}
    (hwA : (t.reeFixedBorel K a).map
      (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom ≤ A)
    (ω : List (Fin t.fixedOrbitCount)) (hω : (ω.map t.fixedOrbitElement).prod = w)
    (hred : ω.length = t.fixedRelLength w) :
    ∀ j ∈ ω, canonicalRep (coxeterSystem t.tag) K (t.fixedOrbitElement j) ∈ A :=
  canonicalRep_mem_of_reduced hBA ω hω hred hwA

end ReeTag

end CFSG.LieType.Ree
