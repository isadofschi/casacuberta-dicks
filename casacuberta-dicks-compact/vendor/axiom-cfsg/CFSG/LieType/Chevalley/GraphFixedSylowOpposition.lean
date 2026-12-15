/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedSylowOpposition.lean`.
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
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.FoldedLengthSigns
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedBorelCoreCenter
public import CFSG.LieType.Chevalley.GraphFixedBorelSelfNormalizer
public import CFSG.LieType.Chevalley.GraphFixedBruhatEquivariance
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRankOneScalar
public import CFSG.LieType.Chevalley.GraphFixedRootBruhat
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSimpleComplement
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RelativeWeylTwist
public import CFSG.LieType.Chevalley.RootOps.Check
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SylowOpposition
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

theorem exists_mul_pow_eq_mul_pow {G : Type*} [Group G] {U : Subgroup G} {u h : G} (hu : u ∈ U)
    (hh : h ∈ Subgroup.normalizer (U : Set G)) (n : ℕ) : ∃ u' ∈ U, (u * h) ^ n = u' * h ^ n := by
  induction n with
  | zero => exact ⟨1, one_mem _, by rw [pow_zero, pow_zero, one_mul]⟩
  | succ n ih =>
    obtain ⟨u', hu', e⟩ := ih
    refine ⟨u' * (h ^ n * u * (h ^ n)⁻¹), mul_mem hu'
      ((Subgroup.mem_normalizer_iff.1 (pow_mem hh n) u).1 hu), ?_⟩
    rw [pow_succ (u * h) n, e]
    group

theorem mem_normalizer_of_mem_normalizer_subgroupOf {G : Type*} [Group G] {U C : Subgroup G}
    (hUC : U ≤ C) {x : C} (hx : x ∈ Subgroup.normalizer ((U.subgroupOf C : Subgroup C) : Set C)) :
    (x : G) ∈ Subgroup.normalizer (U : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro m
  by_cases hm : m ∈ C
  · exact (Subgroup.mem_normalizer_iff.1 hx) ⟨m, hm⟩
  · refine iff_of_false (fun h => hm (hUC h)) fun h => hm ?_
    have e : m = (x : G)⁻¹ * ((x : G) * m * (x : G)⁻¹) * (x : G) := by group
    rw [e]
    exact mul_mem (mul_mem (inv_mem x.2) (hUC h)) x.2

theorem not_dvd_index_of_forall_pow_mem {G : Type*} [Group G] [Finite G] {p : ℕ} [Fact p.Prime]
    {P : Subgroup G} (hP : IsPGroup p P) {m : ℕ} (hm : ¬ p ∣ m)
    (h : ∀ x ∈ Subgroup.normalizer (P : Set G), x ^ m ∈ P) : ¬ p ∣ P.index := by
  obtain ⟨n, hn⟩ := IsPGroup.iff_card.1 hP
  have hmod := Sylow.card_quotient_normalizer_modEq_card_quotient hn
  intro hdvd
  have h1 : p ∣ Nat.card (Subgroup.normalizer (P : Set G) ⧸
      P.subgroupOf (Subgroup.normalizer (P : Set G))) :=
    (Nat.ModEq.dvd_iff hmod dvd_rfl).2 hdvd
  obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' p h1
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective y
  have hx : (x : Subgroup.normalizer (P : Set G) ⧸
      P.subgroupOf (Subgroup.normalizer (P : Set G))) ^ m = 1 := by
    rw [← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf]
    exact h _ x.2
  exact hm (hy ▸ orderOf_dvd_of_pow_eq_one hx)

section Finite

variable {K : Type} [Field K] [Finite K] (p : ℕ) [Fact p.Prime] [CharP K p]

theorem not_dvd_natCard_sub_one : ¬ p ∣ Nat.card K - 1 := fun h => by
  have h3 := Nat.dvd_sub (prime_dvd_card (K := K) p) h
  rw [Nat.sub_sub_self Nat.card_pos] at h3
  exact (Fact.out : p.Prime).one_lt.ne' (Nat.dvd_one.1 h3)

omit [Fact p.Prime] in
theorem isPGroup_posUnipotent
    (τ : Tag) : IsPGroup p (posUnipotent τ K) := by
  have : Fintype K := Fintype.ofFinite K
  obtain ⟨n, -, hcard⟩ := FiniteField.card K p
  refine IsPGroup.of_card
    (n := (n : ℕ) * {α : Fin τ.rank → ℤ | IsRoot τ α ∧ 0 < height α}.ncard) ?_
  rw [card_posUnipotent, Nat.card_eq_fintype_card, hcard, ← pow_mul]

variable {t : TwistTag} {σ : K →+* K}

omit [Fact p.Prime] in
theorem isPGroup_graphFixedPosUnipotent_subgroupOf :
    IsPGroup p ((graphFixedPosUnipotent t K σ).subgroupOf (graphFixedRootGroup t K σ)) :=
  ((isPGroup_posUnipotent p t.tag).to_le
    (inf_le_left : graphFixedPosUnipotent t K σ ≤ _)).of_equiv
      (Subgroup.subgroupOfEquivOfLe (graphFixedPosUnipotent_le_graphFixedRootGroup t K σ)).symm

omit [CharP K p] in
theorem pow_card_sub_one_mem_graphFixedPosUnipotent
    (hσ : Function.Surjective σ)
    {b : ModGL t.tag K} (hb : b ∈ graphFixedRootBorel t K σ) :
    b ^ (Nat.card K - 1) ∈ graphFixedPosUnipotent t K σ := by
  have hb' : b ∈ (graphFixedRootBorel t K σ : Set (ModGL t.tag K)) := hb
  rw [graphFixedRootBorel_eq_mul' hσ] at hb'
  obtain ⟨u, hu, h, hh, rfl⟩ := hb'
  obtain ⟨u', hu', e⟩ := exists_mul_pow_eq_mul_pow hu
    (graphFixedRootTorus_le_normalizer_graphFixedPosUnipotent hh) (Nat.card K - 1)
  have hhT : h ∈ torusGroup t.tag K := (Subgroup.mem_inf.1 (Subgroup.mem_inf.1 hh).1).1
  rw [e, pow_card_sub_one_eq_one_of_mem_diagonalGroup (torusGroup_le_diagonalGroup hhT), mul_one]
  exact hu'

theorem not_dvd_index_graphFixedPosUnipotent
    (hσ : Function.Surjective σ) :
    ¬ p ∣ ((graphFixedPosUnipotent t K σ).subgroupOf (graphFixedRootGroup t K σ)).index := by
  have := finite_modGL (τ := t.tag) (K := K)
  have hUC := graphFixedPosUnipotent_le_graphFixedRootGroup t K σ
  refine not_dvd_index_of_forall_pow_mem (isPGroup_graphFixedPosUnipotent_subgroupOf p)
    (not_dvd_natCard_sub_one (K := K) p) fun x hx => ?_
  rw [Subgroup.mem_subgroupOf]
  have hxB : (x : ModGL t.tag K) ∈ graphFixedRootBorel t K σ := by
    rw [← graphFixedRootGroup_inf_normalizer_graphFixedPosUnipotent hσ]
    exact Subgroup.mem_inf.2 ⟨x.2, mem_normalizer_of_mem_normalizer_subgroupOf hUC hx⟩
  exact pow_card_sub_one_mem_graphFixedPosUnipotent hσ hxB

end Finite

variable {t : TwistTag} {K : Type} [Field K] {σ : K →+* K}

theorem graphFixedRootBorel_le_normalizer_graphFixedPosUnipotent :
    graphFixedRootBorel t K σ ≤
      Subgroup.normalizer (graphFixedPosUnipotent t K σ : Set (ModGL t.tag K)) :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer graphFixedPosUnipotent_le_graphFixedRootBorel).1
    graphFixedPosUnipotent_subgroupOf_graphFixedRootBorel_normal

theorem graphFixedPosUnipotent_inf_graphFixedNegUnipotent :
    graphFixedPosUnipotent t K σ ⊓ graphFixedNegUnipotent t K σ = ⊥ :=
  eq_bot_iff.2 ((inf_le_inf_right _ graphFixedPosUnipotent_le_graphFixedRootBorel).trans
    graphFixedRootBorel_inf_graphFixedNegUnipotent.le)

theorem orbitX_one_ne_one
    (a : Fin t.foldedTag.rank) : (orbitX t K σ a 1 : ModGL t.tag K) ≠ 1 :=
  fun h => one_ne_zero (orbitX_injective σ a ((Subtype.ext h).trans (orbitX_zero t σ a).symm))

theorem graphFixedPosUnipotent_inf_map_conj_eq_bot_iff
    {w₀ : WeylGroup t.tag}
    (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀)
    {w : WeylGroup t.tag} (hw : w ∈ relWeylTwist t) {g : ModGL t.tag K}
    (hg : g ∈ graphFixedRootBruhatCell t K σ w) :
    graphFixedPosUnipotent t K σ ⊓
        (graphFixedPosUnipotent t K σ).map (MulAut.conj g).toMonoidHom = ⊥ ↔ w = w₀ := by
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_graphFixedRootBruhatCell.1 hg
  have hBN := graphFixedRootBorel_le_normalizer_graphFixedPosUnipotent (t := t) (K := K) (σ := σ)
  have hred : graphFixedPosUnipotent t K σ ⊓ (graphFixedPosUnipotent t K σ).map
      (MulAut.conj (b * canonicalRep (coxeterSystem t.tag) K w * b')).toMonoidHom =
      (graphFixedPosUnipotent t K σ ⊓ (graphFixedPosUnipotent t K σ).map
        (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom).map
          (MulAut.conj b).toMonoidHom := by
    rw [map_conj_mul, map_conj_mul, map_conj_eq_of_mem_normalizer (hBN hb'),
      Subgroup.map_inf_eq _ _ _ (MulAut.conj b).injective, map_conj_eq_of_mem_normalizer (hBN hb)]
  rw [hred, Subgroup.map_eq_bot_iff_of_injective _ (MulAut.conj b).injective]
  have h₀ := reversesSigns_of_forall_length_le hw₀
  constructor
  · intro hbot
    by_contra hne
    have hv : w₀ * w⁻¹ ∈ relWeylTwist t :=
      mul_mem (mem_relWeylTwist_of_forall_length_le hw₀) (inv_mem hw)
    have hv1 : w₀ * w⁻¹ ≠ 1 := fun h => hne (mul_inv_eq_one.1 h).symm
    obtain ⟨a, ha⟩ := exists_forall_height_smul_single_neg t hv hv1
    have hpos : ∀ i ∈ t.orbit a, 0 < height (w⁻¹ • (Pi.single i 1 : Fin t.tag.rank → ℤ)) :=
      fun i hi => by
        have h1 := ha i hi
        rw [mul_smul] at h1
        rcases IsRoot.height_pos_or_neg (IsRoot.smul (isRoot_single _ i) w⁻¹) with h | h
        · exact h
        · have := h₀.height_smul_pos (IsRoot.smul (isRoot_single _ i) w⁻¹) h
          omega
    have hn : canonicalRep (coxeterSystem t.tag) K w ∈ twistedFixedGroup t K σ :=
      canonicalRep_mem_twistedFixedGroup t K σ ((mem_relWeylTwist t).1 hw)
    have htrans : (rootSpan t.tag K ((fun α => w⁻¹ • α) '' simpleOrbitRoots t a) ⊓
        twistedFixedGroup t K σ).map
          (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom =
        rootSpan t.tag K (simpleOrbitRoots t a) ⊓ twistedFixedGroup t K σ := by
      rw [Subgroup.map_inf_eq _ _ _ (MulAut.conj _).injective,
        (canonical_weyl_root_transport t.tag K).1 w _ ?_, Set.image_image,
        map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer hn)]
      · simp only [smul_inv_smul, Set.image_id']
      · rintro _ ⟨_, ⟨i, -, rfl⟩, rfl⟩
        exact IsRoot.smul (isRoot_single _ i) _
    have hle : rootSpan t.tag K ((fun α => w⁻¹ • α) '' simpleOrbitRoots t a) ⊓
        twistedFixedGroup t K σ ≤ graphFixedPosUnipotent t K σ :=
      inf_le_inf_right _ (rootSpan_mono (by
        rintro _ ⟨_, ⟨i, hi, rfl⟩, rfl⟩
        exact ⟨IsRoot.smul (isRoot_single _ i) _, hpos i hi⟩))
    have hx : (orbitX t K σ a 1 : ModGL t.tag K) ∈ graphFixedPosUnipotent t K σ ⊓
        (graphFixedPosUnipotent t K σ).map
          (MulAut.conj (canonicalRep (coxeterSystem t.tag) K w)).toMonoidHom := by
      refine Subgroup.mem_inf.2 ⟨orbitX_mem_graphFixedPosUnipotent t σ a 1,
        Subgroup.map_mono hle ?_⟩
      rw [htrans]
      exact orbitX_mem t σ a 1
    rw [hbot, Subgroup.mem_bot] at hx
    exact orbitX_one_ne_one a hx
  · rintro rfl
    rw [map_conj_graphFixedPosUnipotent hw₀]
    exact graphFixedPosUnipotent_inf_graphFixedNegUnipotent

theorem exceptional_fixed_Sylow_opposition
    (t : TwistTag) (K : Type) [Field K] [Finite K]
    (p : ℕ) [Fact p.Prime] [CharP K p] (σ : K ≃+* K) (w₀ : WeylGroup t.tag)
    (hw₀ : ∀ w, (coxeterSystem t.tag).length w ≤ (coxeterSystem t.tag).length w₀) :
    (∃ P : Sylow p (graphFixedRootGroup t K σ.toRingHom),
      (P : Subgroup (graphFixedRootGroup t K σ.toRingHom)) =
        (graphFixedPosUnipotent t K σ.toRingHom).subgroupOf
          (graphFixedRootGroup t K σ.toRingHom)) ∧
    (∃ P : Sylow p (graphFixedRootGroup t K σ.toRingHom),
      (P : Subgroup (graphFixedRootGroup t K σ.toRingHom)) =
        (graphFixedNegUnipotent t K σ.toRingHom).subgroupOf
          (graphFixedRootGroup t K σ.toRingHom)) ∧
    graphFixedPosUnipotent t K σ.toRingHom ⊓ graphFixedNegUnipotent t K σ.toRingHom = ⊥ ∧
    (∀ S : Sylow p (graphFixedRootGroup t K σ.toRingHom),
      (graphFixedPosUnipotent t K σ.toRingHom).subgroupOf
          (graphFixedRootGroup t K σ.toRingHom) ⊓ S = ⊥ ↔
        ∃ u ∈ (graphFixedPosUnipotent t K σ.toRingHom).subgroupOf
            (graphFixedRootGroup t K σ.toRingHom),
          (S : Subgroup (graphFixedRootGroup t K σ.toRingHom)) =
            ((graphFixedNegUnipotent t K σ.toRingHom).subgroupOf
              (graphFixedRootGroup t K σ.toRingHom)).map (MulAut.conj u).toMonoidHom) ∧
    (∀ w ∈ relWeylTwist t, ∀ g ∈ graphFixedRootBruhatCell t K σ.toRingHom w,
      graphFixedPosUnipotent t K σ.toRingHom ⊓
          (graphFixedPosUnipotent t K σ.toRingHom).map (MulAut.conj g).toMonoidHom = ⊥ ↔
        w = w₀) ∧
    ∀ α : MulAut (graphFixedRootGroup t K σ.toRingHom),
      ∃ (c : graphFixedRootGroup t K σ.toRingHom)
        (β : MulAut (graphFixedRootGroup t K σ.toRingHom)),
        ((graphFixedPosUnipotent t K σ.toRingHom).subgroupOf
            (graphFixedRootGroup t K σ.toRingHom)).map β.toMonoidHom =
          (graphFixedPosUnipotent t K σ.toRingHom).subgroupOf
            (graphFixedRootGroup t K σ.toRingHom) ∧
        ((graphFixedNegUnipotent t K σ.toRingHom).subgroupOf
            (graphFixedRootGroup t K σ.toRingHom)).map β.toMonoidHom =
          (graphFixedNegUnipotent t K σ.toRingHom).subgroupOf
            (graphFixedRootGroup t K σ.toRingHom) ∧
        α = MulAut.conj c * β := by
  have hσ : Function.Surjective σ.toRingHom := σ.surjective
  have := finite_modGL (τ := t.tag) (K := K)
  have hUC := graphFixedPosUnipotent_le_graphFixedRootGroup t K σ.toRingHom
  have hVC := graphFixedNegUnipotent_le_graphFixedRootGroup t K σ.toRingHom
  have hn₀ : canonicalRep (coxeterSystem t.tag) K w₀ ∈ graphFixedRootGroup t K σ.toRingHom :=
    canonicalRep_mem_graphFixedRootGroup (mem_relWeylTwist_of_forall_length_le hw₀)
  have hUp := isPGroup_graphFixedPosUnipotent_subgroupOf p (t := t) (σ := σ.toRingHom)
  have hUi := not_dvd_index_graphFixedPosUnipotent p (t := t) hσ
  have hPU := IsPGroup.toSylow_coe hUp hUi
  set PU : Sylow p (graphFixedRootGroup t K σ.toRingHom) := hUp.toSylow hUi
  set n₀ : graphFixedRootGroup t K σ.toRingHom := ⟨_, hn₀⟩ with hn₀def
  have hPV : ((n₀ • PU : Sylow p (graphFixedRootGroup t K σ.toRingHom)) :
      Subgroup (graphFixedRootGroup t K σ.toRingHom)) =
        (graphFixedNegUnipotent t K σ.toRingHom).subgroupOf
          (graphFixedRootGroup t K σ.toRingHom) := by
    rw [coe_smul_sylow_eq_map, hPU, map_conj_subgroupOf hUC, hn₀def,
      map_conj_graphFixedPosUnipotent hw₀]
  set PV : Sylow p (graphFixedRootGroup t K σ.toRingHom) := n₀ • PU
  set UC := (graphFixedPosUnipotent t K σ.toRingHom).subgroupOf
    (graphFixedRootGroup t K σ.toRingHom) with hUCdef
  set VC := (graphFixedNegUnipotent t K σ.toRingHom).subgroupOf
    (graphFixedRootGroup t K σ.toRingHom) with hVCdef
  have hUV : UC ⊓ VC = ⊥ := by
    refine eq_bot_iff.2 fun x hx => ?_
    have h : (x : ModGL t.tag K) ∈
        graphFixedPosUnipotent t K σ.toRingHom ⊓ graphFixedNegUnipotent t K σ.toRingHom :=
      Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 hx).1, (Subgroup.mem_inf.1 hx).2⟩
    rw [graphFixedPosUnipotent_inf_graphFixedNegUnipotent, Subgroup.mem_bot] at h
    exact Subgroup.mem_bot.2 (Subtype.ext h)
  have hkey : ∀ S : Sylow p (graphFixedRootGroup t K σ.toRingHom), UC ⊓ S = ⊥ →
      ∃ u ∈ UC, (S : Subgroup (graphFixedRootGroup t K σ.toRingHom)) =
        VC.map (MulAut.conj u).toMonoidHom := by
    intro S hS
    obtain ⟨c, hc⟩ := MulAction.exists_smul_eq (graphFixedRootGroup t K σ.toRingHom) PU S
    have hSc : (S : Subgroup (graphFixedRootGroup t K σ.toRingHom)) =
        UC.map (MulAut.conj c).toMonoidHom := by
      rw [← hc, coe_smul_sylow_eq_map, hPU]
    rw [hSc, map_conj_subgroupOf hUC] at hS ⊢
    have hamb : graphFixedPosUnipotent t K σ.toRingHom ⊓
        (graphFixedPosUnipotent t K σ.toRingHom).map
          (MulAut.conj (c : ModGL t.tag K)).toMonoidHom = ⊥ := by
      refine eq_bot_iff.2 fun x hx => ?_
      have hxC : x ∈ graphFixedRootGroup t K σ.toRingHom := hUC (Subgroup.mem_inf.1 hx).1
      have h : (⟨x, hxC⟩ : graphFixedRootGroup t K σ.toRingHom) ∈
          UC ⊓ ((graphFixedPosUnipotent t K σ.toRingHom).map
            (MulAut.conj (c : ModGL t.tag K)).toMonoidHom).subgroupOf
              (graphFixedRootGroup t K σ.toRingHom) :=
        Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 hx).1, (Subgroup.mem_inf.1 hx).2⟩
      rw [hS, Subgroup.mem_bot] at h
      exact Subgroup.mem_bot.2 (congrArg Subtype.val h)
    have hcell : (c : ModGL t.tag K) ∈
        ⋃ w : relWeylTwist t, graphFixedRootBruhatCell t K σ.toRingHom w := by
      rw [← graphFixedRootGroup_eq_iUnion hσ]
      exact c.2
    obtain ⟨⟨w, hw⟩, hcw⟩ := Set.mem_iUnion.1 hcell
    obtain rfl := (graphFixedPosUnipotent_inf_map_conj_eq_bot_iff hw₀ hw hcw).1 hamb
    obtain ⟨b, hb, b', hb', hbb⟩ := mem_graphFixedRootBruhatCell.1 hcw
    have hb'' : b ∈ (graphFixedPosUnipotent t K σ.toRingHom : Set (ModGL t.tag K)) *
        (graphFixedRootTorus t K σ.toRingHom : Set (ModGL t.tag K)) := by
      rw [← graphFixedRootBorel_eq_mul' hσ]
      exact hb
    obtain ⟨u, hu, h, hh, rfl⟩ := hb''
    have hmapc : (graphFixedPosUnipotent t K σ.toRingHom).map
        (MulAut.conj (c : ModGL t.tag K)).toMonoidHom =
          (graphFixedNegUnipotent t K σ.toRingHom).map (MulAut.conj u).toMonoidHom := by
      rw [← hbb, map_conj_mul, map_conj_mul, map_conj_eq_of_mem_normalizer
        (graphFixedRootBorel_le_normalizer_graphFixedPosUnipotent hb'),
        map_conj_graphFixedPosUnipotent hw₀, map_conj_mul, map_conj_eq_of_mem_normalizer
        (graphFixedRootTorus_le_normalizer_graphFixedNegUnipotent hh)]
    refine ⟨⟨u, hUC hu⟩, hu, ?_⟩
    rw [hmapc, map_conj_subgroupOf hVC]
  have hkey' : ∀ S : Sylow p (graphFixedRootGroup t K σ.toRingHom),
      (∃ u ∈ UC, (S : Subgroup (graphFixedRootGroup t K σ.toRingHom)) =
        VC.map (MulAut.conj u).toMonoidHom) → UC ⊓ S = ⊥ := by
    rintro S ⟨u, hu, hS⟩
    rw [hS, ← map_conj_self hu, ← Subgroup.map_inf_eq _ _ _ (MulAut.conj u).injective, hUV,
      Subgroup.map_bot]
  have hAut : ∀ α : MulAut (graphFixedRootGroup t K σ.toRingHom),
      ∃ (c : graphFixedRootGroup t K σ.toRingHom)
        (β : MulAut (graphFixedRootGroup t K σ.toRingHom)),
        UC.map β.toMonoidHom = UC ∧ VC.map β.toMonoidHom = VC ∧ α = MulAut.conj c * β := by
    intro α
    obtain ⟨c, hc⟩ := MulAction.exists_smul_eq (graphFixedRootGroup t K σ.toRingHom) PU (α • PU)
    have hαU : UC.map α.toMonoidHom = UC.map (MulAut.conj c).toMonoidHom := by
      rw [← hPU, ← coe_mulAut_smul_sylow, ← coe_smul_sylow_eq_map, hc]
    set α₁ := (MulAut.conj c)⁻¹ * α with hα₁
    have hα₁U : UC.map α₁.toMonoidHom = UC := by
      rw [map_mulAut_mul, hαU, ← map_mulAut_mul, inv_mul_cancel, map_mulAut_one]
    have hS : UC ⊓ ((α₁ • PV : Sylow p (graphFixedRootGroup t K σ.toRingHom)) :
        Subgroup (graphFixedRootGroup t K σ.toRingHom)) = ⊥ := by
      rw [coe_mulAut_smul_sylow, hPV, ← hα₁U, ← Subgroup.map_inf_eq _ _ _ α₁.injective, hUV,
        Subgroup.map_bot]
    obtain ⟨u, hu, hu'⟩ := hkey _ hS
    rw [coe_mulAut_smul_sylow, hPV] at hu'
    refine ⟨c * u, (MulAut.conj u)⁻¹ * α₁, ?_, ?_, ?_⟩
    · rw [map_mulAut_mul, hα₁U, ← map_inv, map_conj_self (inv_mem hu)]
    · rw [map_mulAut_mul, hu', ← map_mulAut_mul, inv_mul_cancel, map_mulAut_one]
    · rw [hα₁, map_mul]
      group
  exact ⟨⟨PU, hPU⟩, ⟨PV, hPV⟩, graphFixedPosUnipotent_inf_graphFixedNegUnipotent,
    fun S => ⟨hkey S, hkey' S⟩,
    fun w hw g hg => graphFixedPosUnipotent_inf_map_conj_eq_bot_iff hw₀ hw hg, hAut⟩

end CFSG.LieType.Chevalley
