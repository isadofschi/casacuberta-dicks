/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/ReeBorelCoreCenter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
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
public import CFSG.LieType.Ree.ShortModule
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

namespace ReeTag

variable {t : ReeTag} {K : Type} [Field K] [Finite K] [CharP K t.prime] {a : ℕ}

theorem mem_reeFixedTorus_of_mem_normalCore
    {x : t.reeGamma K a}
    (hx : x ∈ ((t.reeFixedBorel K a).subgroupOf (t.reeGamma K a)).normalCore) :
    (x : ModGL t.tag K) ∈ t.reeFixedTorus K a := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element t.tag
  have hn : canonicalRep (coxeterSystem t.tag) K w₀ ∈ t.reeGamma K a :=
    (canonicalRep_longest_mem_reeFixedMonomial (K := K) (a := a) hw₀).2
  rw [← reeFixedBorel_inf_map_conj (K := K) (a := a) hw₀]
  refine Subgroup.mem_inf.2 ⟨?_, ?_⟩
  · have h := hx 1
    rw [one_mul, inv_one, mul_one, Subgroup.mem_subgroupOf] at h
    exact h
  · have h := hx ⟨_, inv_mem hn⟩
    rw [Subgroup.mem_subgroupOf] at h
    refine ⟨(canonicalRep (coxeterSystem t.tag) K w₀)⁻¹ * x *
      canonicalRep (coxeterSystem t.tag) K w₀, by simpa using h, ?_⟩
    simp [MulAut.conj_apply, mul_assoc]

theorem commute_of_mem_normalCore_reeFixedBorel
    {x : t.reeGamma K a}
    (hx : x ∈ ((t.reeFixedBorel K a).subgroupOf (t.reeGamma K a)).normalCore)
    {u : t.reeGamma K a} (hu : (u : ModGL t.tag K) ∈ t.reeFixedPosUnipotent K a) :
    u * x = x * u := by
  set L := ((t.reeFixedBorel K a).subgroupOf (t.reeGamma K a)).normalCore
  have hk : x * u * x⁻¹ * u⁻¹ ∈ L := by
    have h' : u * x⁻¹ * u⁻¹ ∈ L := (Subgroup.normalCore_normal _).conj_mem _ (inv_mem hx) u
    have := mul_mem hx h'
    simpa [mul_assoc] using this
  have hkH := mem_reeFixedTorus_of_mem_normalCore hk
  have hxH := mem_reeFixedTorus_of_mem_normalCore hx
  have hconj : (x : ModGL t.tag K) * u * (x : ModGL t.tag K)⁻¹ ∈ t.reeFixedPosUnipotent K a :=
    (Subgroup.mem_normalizer_iff.1 (reeFixedBorel_le_normalizer_reeFixedPosUnipotent
      (reeFixedTorus_le_reeFixedBorel hxH)) u).1 hu
  have hkU : ((x * u * x⁻¹ * u⁻¹ : t.reeGamma K a) : ModGL t.tag K) ∈
      t.reeFixedPosUnipotent K a := by
    simp only [Subgroup.coe_mul, Subgroup.coe_inv]
    exact mul_mem hconj (inv_mem hu)
  have hbot := (triangular_borel_structure.{0, 0} t.tag K).2.2.2.1
  have hk1 : ((x * u * x⁻¹ * u⁻¹ : t.reeGamma K a) : ModGL t.tag K) ∈
      torusGroup t.tag K ⊓ posUnipotent t.tag K :=
    Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 hkH).1, (Subgroup.mem_inf.1 hkU).1⟩
  rw [hbot, Subgroup.mem_bot] at hk1
  have hk1' : x * u * x⁻¹ * u⁻¹ = 1 := Subtype.ext hk1
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at hk1'
  exact hk1'.symm

theorem normalCore_reeFixedBorel_le_center
    (hK : Nat.card K = t.prime ^ (2 * a + 1)) :
    ((t.reeFixedBorel K a).subgroupOf (t.reeGamma K a)).normalCore ≤
      Subgroup.center (t.reeGamma K a) := by
  intro x hx
  refine Subgroup.mem_center_iff.2 fun g => ?_
  have hle : Subgroup.closure {y | ∃ c ∈ t.reeGamma K a, ∃ u ∈ t.reeFixedPosUnipotent K a,
      c * u * c⁻¹ = y} ≤ Subgroup.centralizer {(x : ModGL t.tag K)} := by
    rw [Subgroup.closure_le]
    rintro _ ⟨c, hc, u, hu, rfl⟩
    have hcx : (⟨c, hc⟩ : t.reeGamma K a)⁻¹ * x * ⟨c, hc⟩ ∈
        ((t.reeFixedBorel K a).subgroupOf (t.reeGamma K a)).normalCore := by
      have := (Subgroup.normalCore_normal _).conj_mem _ hx (⟨c, hc⟩ : t.reeGamma K a)⁻¹
      rwa [inv_inv] at this
    have huΓ : u ∈ t.reeGamma K a := reeFixedPosUnipotent_le_reeGamma hu
    have h := commute_of_mem_normalCore_reeFixedBorel hcx (u := ⟨u, huΓ⟩) hu
    have h' : u * (c⁻¹ * x * c) = (c⁻¹ * x * c) * u := congrArg Subtype.val h
    intro y hy
    rw [Set.mem_singleton_iff] at hy
    subst hy
    have e : c * u * c⁻¹ * (x : ModGL t.tag K) = c * (u * (c⁻¹ * x * c)) * c⁻¹ := by group
    rw [e, h']
    group
  rw [ree_normal_positive_generation t a K hK] at hle
  have hg := hle g.2 (x : ModGL t.tag K) rfl
  exact Subtype.ext hg.symm

theorem center_le_normalCore_reeFixedBorel :
    Subgroup.center (t.reeGamma K a) ≤
      ((t.reeFixedBorel K a).subgroupOf (t.reeGamma K a)).normalCore := by
  refine Subgroup.normal_le_normalCore.2 fun z hz => ?_
  rw [Subgroup.mem_subgroupOf, ← reeGamma_inf_normalizer_reeFixedPosUnipotent]
  refine Subgroup.mem_inf.2 ⟨z.2, Subgroup.mem_normalizer_iff.2 fun u => ?_⟩
  constructor
  · intro hu
    have huΓ : u ∈ t.reeGamma K a := reeFixedPosUnipotent_le_reeGamma hu
    have h : ((⟨u, huΓ⟩ : t.reeGamma K a) * z : t.reeGamma K a) = z * ⟨u, huΓ⟩ :=
      Subgroup.mem_center_iff.1 hz _
    have h' : u * (z : ModGL t.tag K) = z * u := congrArg Subtype.val h
    rw [← h', mul_inv_cancel_right]
    exact hu
  · intro hu
    have hΓ : (z : ModGL t.tag K) * u * (z : ModGL t.tag K)⁻¹ ∈ t.reeGamma K a :=
      reeFixedPosUnipotent_le_reeGamma hu
    have huΓ : u ∈ t.reeGamma K a := by
      have e : u = (z : ModGL t.tag K)⁻¹ * ((z : ModGL t.tag K) * u * (z : ModGL t.tag K)⁻¹) *
          z := by group
      rw [e]
      exact mul_mem (mul_mem (inv_mem z.2) hΓ) z.2
    have h : ((⟨u, huΓ⟩ : t.reeGamma K a) * z : t.reeGamma K a) = z * ⟨u, huΓ⟩ :=
      Subgroup.mem_center_iff.1 hz _
    have h' : u * (z : ModGL t.tag K) = z * u := congrArg Subtype.val h
    rwa [← h', mul_inv_cancel_right] at hu

theorem ree_Borel_core_center
    (t : ReeTag) (a : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K t.prime] (hK : Nat.card K = t.prime ^ (2 * a + 1)) :
    ((t.reeFixedBorel K a).subgroupOf (t.reeGamma K a)).normalCore =
      Subgroup.center (t.reeGamma K a) ∧
    (MulAction.toPermHom (t.reeGamma K a)
        (t.reeGamma K a ⧸ (t.reeFixedBorel K a).subgroupOf (t.reeGamma K a))).ker =
      Subgroup.center (t.reeGamma K a) := by
  have hcore := le_antisymm (normalCore_reeFixedBorel_le_center hK)
    center_le_normalCore_reeFixedBorel
  exact ⟨hcore, by rw [← Subgroup.normalCore_eq_ker, hcore]⟩

end ReeTag

end CFSG.LieType.Ree
