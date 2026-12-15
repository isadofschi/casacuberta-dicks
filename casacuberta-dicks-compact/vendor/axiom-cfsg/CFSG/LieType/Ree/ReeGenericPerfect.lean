/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/ReeGenericPerfect.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSylowOpposition
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.BorelSelfNormalizers
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedBruhatDecomposition
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.LargeReeSylowOpposition
public import CFSG.LieType.Ree.NormalPositiveGeneration
public import CFSG.LieType.Ree.PositiveTorusCentralizer
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentInitial.CoprimeCommutatorFactorization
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
public import Mathlib.Algebra.Group.PUnit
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
open CFSG.LocalAnalysis.ComponentInitial
open scoped commutatorElement

namespace ReeTag

variable {t : ReeTag} {K : Type} [Field K] [Finite K] [CharP K t.prime] {a : ℕ}

theorem reeFixedTorus_le_normalizer_reeFixedPosUnipotent :
    t.reeFixedTorus K a ≤
      Subgroup.normalizer (t.reeFixedPosUnipotent K a : Set (ModGL t.tag K)) :=
  fun _ hh => reeFixedBorel_le_normalizer_reeFixedPosUnipotent (reeFixedTorus_le_reeFixedBorel hh)

variable (t K a) in
@[expose, instance_reducible] def reeFixedConjAction :
    MulDistribMulAction (t.reeFixedTorus K a) (t.reeFixedPosUnipotent K a) where
  smul h s := ⟨(h : ModGL t.tag K) * s * (h : ModGL t.tag K)⁻¹,
    (Subgroup.mem_normalizer_iff.1 (reeFixedTorus_le_normalizer_reeFixedPosUnipotent h.2) s).1
      s.2⟩
  one_smul s := Subtype.ext (by
    change ((1 : t.reeFixedTorus K a) : ModGL t.tag K) * s *
      ((1 : t.reeFixedTorus K a) : ModGL t.tag K)⁻¹ = s
    simp)
  mul_smul h h' s := Subtype.ext (by
    change ((h * h' : t.reeFixedTorus K a) : ModGL t.tag K) * s *
        ((h * h' : t.reeFixedTorus K a) : ModGL t.tag K)⁻¹ =
      (h : ModGL t.tag K) * ((h' : ModGL t.tag K) * s * (h' : ModGL t.tag K)⁻¹) *
        (h : ModGL t.tag K)⁻¹
    simp only [Subgroup.coe_mul]
    group)
  smul_mul h s s' := Subtype.ext (by
    change (h : ModGL t.tag K) * ((s * s' : t.reeFixedPosUnipotent K a) : ModGL t.tag K) *
        (h : ModGL t.tag K)⁻¹ =
      ((h : ModGL t.tag K) * s * (h : ModGL t.tag K)⁻¹) *
        ((h : ModGL t.tag K) * s' * (h : ModGL t.tag K)⁻¹)
    simp only [Subgroup.coe_mul]
    group)
  smul_one h := Subtype.ext (by
    change (h : ModGL t.tag K) * ((1 : t.reeFixedPosUnipotent K a) : ModGL t.tag K) *
      (h : ModGL t.tag K)⁻¹ = 1
    simp)

attribute [local instance] reeFixedConjAction

theorem fixedPointSubgroup_reeFixedConjAction_eq_bot
    (ha : 1 ≤ a)
    (hK : Nat.card K = t.prime ^ (2 * a + 1)) :
    CFSG.fixedPointSubgroup (t.reeFixedTorus K a) (t.reeFixedPosUnipotent K a) = ⊥ := by
  rw [eq_bot_iff]
  intro s hs
  have hC : (s : ModGL t.tag K) ∈ t.reeFixedPosUnipotent K a ⊓
      Subgroup.centralizer (t.reeFixedTorus K a : Set (ModGL t.tag K)) := by
    refine Subgroup.mem_inf.2 ⟨s.2, Subgroup.mem_centralizer_iff.2 fun h hh => ?_⟩
    have h1 : h * (s : ModGL t.tag K) * h⁻¹ = s := congrArg Subtype.val (hs ⟨h, hh⟩)
    calc h * (s : ModGL t.tag K) = (h * (s : ModGL t.tag K) * h⁻¹) * h := by group
      _ = s * h := by rw [h1]
  rw [(ree_positive_fixed_torus_centralizer t a ha K hK).2, Subgroup.mem_bot] at hC
  exact Subgroup.mem_bot.2 (Subtype.ext hC)

theorem not_dvd_card_reeFixedTorus
    [Fact t.prime.Prime] :
    ¬ t.prime ∣ Nat.card (t.reeFixedTorus K a) := by
  have := finite_modGL (τ := t.tag) (K := K)
  intro hdvd
  obtain ⟨g, hg⟩ := exists_prime_orderOf_dvd_card' t.prime hdvd
  have h1 : g ^ (Nat.card K - 1) = 1 := Subtype.ext (by
    rw [Subgroup.coe_pow, Subgroup.coe_one]
    exact pow_card_sub_one_eq_one_of_mem_diagonalGroup
      (torusGroup_le_diagonalGroup (Subgroup.mem_inf.1 g.2).1))
  have h2 := orderOf_dvd_of_pow_eq_one h1
  rw [hg] at h2
  exact not_dvd_natCard_sub_one (K := K) t.prime h2

theorem commutator_reeFixedPosUnipotent_reeFixedTorus
    (ha : 1 ≤ a)
    (hK : Nat.card K = t.prime ^ (2 * a + 1)) :
    ⁅t.reeFixedPosUnipotent K a, t.reeFixedTorus K a⁆ = t.reeFixedPosUnipotent K a := by
  have : Fact t.prime.Prime := ⟨by cases t <;> decide⟩
  have := finite_modGL (τ := t.tag) (K := K)
  refine le_antisymm ((Subgroup.commutator_le).2 fun u hu h hh => ?_) fun u hu => ?_
  · have h' := (Subgroup.mem_normalizer_iff.1
      (reeFixedTorus_le_normalizer_reeFixedPosUnipotent hh) u⁻¹).1 (inv_mem hu)
    rw [commutatorElement_def, mul_assoc, mul_assoc, ← mul_assoc h]
    exact mul_mem hu h'
  · have hQ : IsPGroup t.prime (t.reeFixedPosUnipotent K a) :=
      (isPGroup_posUnipotent t.prime t.tag).to_le inf_le_left
    obtain ⟨hfac, -⟩ := coprime_pgroup_commutator_factorization (A := t.reeFixedTorus K a)
      Fact.out hQ not_dvd_card_reeFixedTorus
    obtain ⟨d, hd, c, hc, hdc⟩ := hfac ⟨u, hu⟩
    rw [fixedPointSubgroup_reeFixedConjAction_eq_bot ha hK, Subgroup.mem_bot] at hc
    rw [hc, mul_one] at hdc
    have hle : actionCommutator (t.reeFixedTorus K a) (⊤ : Subgroup (t.reeFixedPosUnipotent K a)) ≤
        (⁅t.reeFixedPosUnipotent K a, t.reeFixedTorus K a⁆).comap
          (t.reeFixedPosUnipotent K a).subtype := by
      refine (Subgroup.closure_le _).2 ?_
      rintro _ ⟨q, -, h, rfl⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap]
      have e : (t.reeFixedPosUnipotent K a).subtype (q⁻¹ * (h • q)) =
          ⁅(q : ModGL t.tag K)⁻¹, (h : ModGL t.tag K)⁆ := by
        change (q : ModGL t.tag K)⁻¹ * ((h : ModGL t.tag K) * q * (h : ModGL t.tag K)⁻¹) = _
        rw [commutatorElement_def, inv_inv]
        group
      rw [e]
      exact Subgroup.commutator_mem_commutator (inv_mem q.2) h.2
    rw [← hdc] at hd
    exact hle hd

theorem commutator_reeGamma_eq_top
    (ha : 1 ≤ a) (hK : Nat.card K = t.prime ^ (2 * a + 1)) :
    _root_.commutator (t.reeGamma K a) = ⊤ := by
  have hUD : ∀ u ∈ t.reeFixedPosUnipotent K a,
      u ∈ (_root_.commutator (t.reeGamma K a)).map (t.reeGamma K a).subtype := by
    intro u hu
    rw [Subgroup.map_subtype_commutator]
    rw [← commutator_reeFixedPosUnipotent_reeFixedTorus ha hK] at hu
    exact Subgroup.commutator_mono reeFixedPosUnipotent_le_reeGamma
      (reeFixedTorus_le_reeFixedBorel.trans reeFixedBorel_le_reeGamma) hu
  have hle : Subgroup.closure {x | ∃ g ∈ t.reeGamma K a, ∃ u ∈ t.reeFixedPosUnipotent K a,
      g * u * g⁻¹ = x} ≤ (_root_.commutator (t.reeGamma K a)).map (t.reeGamma K a).subtype := by
    rw [Subgroup.closure_le]
    rintro _ ⟨g, hg, u, hu, rfl⟩
    obtain ⟨d, hd, hdu⟩ := hUD u hu
    refine ⟨⟨g, hg⟩ * d * ⟨g, hg⟩⁻¹,
      (inferInstance : (_root_.commutator (t.reeGamma K a)).Normal).conj_mem d hd _, ?_⟩
    rw [map_mul, map_mul, map_inv, hdu]
    rfl
  rw [ree_normal_positive_generation t a K hK] at hle
  refine eq_top_iff.2 fun x _ => ?_
  obtain ⟨d, hd, hdx⟩ := hle x.2
  rwa [show d = x from Subtype.ext hdx] at hd

theorem nontrivial_reeGamma :
    Nontrivial (t.reeGamma K a) := by
  obtain ⟨u, hu, hu1⟩ := exists_ne_one_mem_reeFixedOrbitUnipotent (K := K) (a := a) (t := t)
    ⟨0, by cases t <;> decide⟩
  exact ⟨⟨⟨u, (Subgroup.mem_inf.1 hu).2⟩, 1, fun h => hu1 (congrArg Subtype.val h)⟩⟩

theorem ree_generic_fixed_group_perfect
    (t : ReeTag) (a : ℕ) (ha : 1 ≤ a) (K : Type) [Field K]
    [Finite K] [CharP K t.prime] (hK : Nat.card K = t.prime ^ (2 * a + 1)) :
    ⁅t.reeFixedPosUnipotent K a, t.reeFixedTorus K a⁆ = t.reeFixedPosUnipotent K a ∧
    _root_.commutator (t.reeGamma K a) = ⊤ ∧
    Nontrivial (t.reeGamma K a ⧸ Subgroup.center (t.reeGamma K a)) ∧
    _root_.commutator (t.reeGamma K a ⧸ Subgroup.center (t.reeGamma K a)) = ⊤ := by
  have hcomm := commutator_reeGamma_eq_top ha hK
  refine ⟨commutator_reeFixedPosUnipotent_reeFixedTorus ha hK, hcomm, ?_, ?_⟩
  · obtain ⟨x, y, hxy⟩ := (nontrivial_reeGamma (t := t) (K := K) (a := a)).exists_pair_ne
    by_contra hnt
    rw [not_nontrivial_iff_subsingleton] at hnt
    have hZ : ∀ g : t.reeGamma K a, g ∈ Subgroup.center (t.reeGamma K a) := fun g => by
      rw [← QuotientGroup.eq_one_iff]
      exact Subsingleton.elim _ _
    have hbot : _root_.commutator (t.reeGamma K a) = ⊥ := by
      rw [_root_.commutator_def, Subgroup.commutator_eq_bot_iff_le_centralizer]
      exact fun g _ => Subgroup.mem_centralizer_iff.2 fun h _ =>
        (Subgroup.mem_center_iff.1 (hZ g) h)
    have hx : x ∈ _root_.commutator (t.reeGamma K a) := by
      rw [hcomm]
      exact Subgroup.mem_top x
    have hy : y ∈ _root_.commutator (t.reeGamma K a) := by
      rw [hcomm]
      exact Subgroup.mem_top y
    rw [hbot, Subgroup.mem_bot] at hx hy
    exact hxy (hx.trans hy.symm)
  · rw [← Subgroup.derivedSeries_one, ← Subgroup.map_derivedSeries_eq
      (QuotientGroup.mk'_surjective (Subgroup.center (t.reeGamma K a))) 1, Subgroup.derivedSeries_one,
      hcomm, Subgroup.map_top_of_surjective _ (QuotientGroup.mk'_surjective _)]

end ReeTag

end CFSG.LieType.Ree
