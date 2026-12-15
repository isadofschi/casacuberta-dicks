/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/LargeReeFixedGroupOddCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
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
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.LargeReeA1Pair
public import CFSG.LieType.Ree.LargeReeCenterTrivial
public import CFSG.LieType.Ree.ReeHolds
public import CFSG.LieType.Ree.ReePerfect
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Simplicity.ReeLarge
public import CFSG.LieType.Simplicity.ReeLargeModel
public import CFSG.LieType.Simplicity.ReeSmall
public import CFSG.LieType.Simplicity.TitsModel
public import CFSG.LieType.Simplicity.TitsSimple
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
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
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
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

namespace CFSG.LieType.Ree.ReeTag

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Simplicity

variable {K : Type} [Field K] [Finite K] [CharP K F4.prime]

variable (K) in
@[expose] def reeFixedEquivReeGamma
    (m : ℕ) : reeFixed F4 K m ≃* F4.reeGamma K m :=
  ((reeFixed F4 K m).equivMapOfInjective (adjointGroup F4.tag K).subtype
    Subtype.val_injective).trans
    (MulEquiv.subgroupCongr (by rw [reeGamma_eq_reeFixedGroup, reeFixedGroup_eq_map_reeFixed]))

theorem coe_reeFixedEquivReeGamma
    (m : ℕ) (x : reeFixed F4 K m) :
    (reeFixedEquivReeGamma K m x : ModGL F4.tag K) = ((x : adjointGroup F4.tag K) :
      ModGL F4.tag K) :=
  rfl

theorem involution_mem_reeGamma
    {m : ℕ} (hK : Nat.card K = 2 ^ (2 * m + 1)) :
    ∃ y ∈ F4.reeGamma K m, orderOf y = 2 := by
  have : CharP K 2 := ‹CharP K F4.prime›
  have hmem : xUnit F4.tag K largeReeI1 1 * xUnit F4.tag K largeReeI4 1 ∈
      (F4.reeFixedOrbitUnipotent K m ⟨0, by decide⟩ : Set (ModGL F4.tag K)) := by
    rw [coe_reeFixedOrbitUnipotent_zero hK]
    exact ⟨1, by simp⟩
  refine ⟨_, (Subgroup.mem_inf.1 hmem).2, orderOf_eq_prime ?_ ?_⟩
  · have hc := (largeRee_commute_xx (K := K) 1 1).eq
    calc (xUnit F4.tag K largeReeI1 1 * xUnit F4.tag K largeReeI4 1) ^ 2 =
        xUnit F4.tag K largeReeI1 1 *
          (xUnit F4.tag K largeReeI4 1 * xUnit F4.tag K largeReeI1 1) *
            xUnit F4.tag K largeReeI4 1 := by rw [sq]; group
      _ = xUnit F4.tag K largeReeI1 1 *
          (xUnit F4.tag K largeReeI1 1 * xUnit F4.tag K largeReeI4 1) *
            xUnit F4.tag K largeReeI4 1 := by rw [hc]
      _ = xUnit F4.tag K largeReeI1 (1 + 1) * xUnit F4.tag K largeReeI4 (1 + 1) := by
          rw [xUnit_add, xUnit_add]; group
      _ = 1 := by rw [CharTwo.add_self_eq_zero, xUnit_zero, xUnit_zero, mul_one]
  · intro h
    have h' : xUnit F4.tag K largeReeI1 1 * xUnit F4.tag K largeReeI4 1 =
        xUnit F4.tag K largeReeI1 0 * xUnit F4.tag K largeReeI4 0 := by
      rw [h, xUnit_zero, xUnit_zero, mul_one]
    exact one_ne_zero (largeRee_x_inj h').1

theorem not_two_dvd_of_odd {G : Type*} [Group G] {M : Subgroup G} (hodd : Odd (Nat.card M))
    {y : G} (hy : y ∈ M) (hy2 : orderOf y = 2) : False := by
  have h := orderOf_dvd_natCard (⟨y, hy⟩ : M)
  rw [Subgroup.orderOf_mk, hy2] at h
  exact (Nat.not_even_iff_odd.2 hodd) (even_iff_two_dvd.2 h)

theorem eq_bot_of_normal_of_odd
    {m : ℕ} (hK : Nat.card K = 2 ^ (2 * m + 1))
    (M : Subgroup (F4.reeGamma K m)) (hM : M.Normal) (hodd : Odd (Nat.card M)) : M = ⊥ := by
  set e := reeFixedEquivReeGamma K m with he
  set M' := M.comap e.toMonoidHom with hM'
  have hMn : M'.Normal := hM.comap _
  have hmap : M'.map e.toMonoidHom = M := Subgroup.map_comap_eq_self_of_surjective e.surjective M
  have hodd' : Odd (Nat.card M') := by
    rwa [← Subgroup.card_map_of_injective (f := e.toMonoidHom) e.injective, hmap]
  have hinv : ∀ x ∈ M', orderOf x = 2 → False := fun x hx hx2 =>
    not_two_dvd_of_odd hodd' hx hx2
  rcases Nat.eq_zero_or_pos m with rfl | hm
  ·
    have hK2 : Nat.card K = 2 := by simpa using hK
    set T := titsData K hK2
    rcases T.le_of_normal hK2 M' with h | h
    · rw [← hmap, h, Subgroup.map_bot]
    · exfalso
      exact hinv T.g₀ (h T.g₀_mem) (orderOf_eq_prime (by rw [sq, T.g₀_mul_self]) T.g₀_ne_one)
  ·
    have hperf : Group.IsPerfect (reeFixed F4 K m) := ⟨commutator_reeFixed_F4 m hm hK⟩
    have hB := isSolvable_reeBorelPart (t := F4) (K := K) m
    have hgen : Subgroup.normalClosure (reeUnipPart F4 K m : Set (reeFixed F4 K m)) = ⊤ :=
      CFSG.LieType.TitsSimplicity.eq_top_of_sup_eq_top hperf hB
        (sup_reeBorelPart_eq_top_F4 _ (not_normalClosure_le_reeBorelPart m))
    by_cases hMB : M' ≤ reeBorelPart F4 K m
    ·
      have hcen := le_center_of_le_reeBorelPart hgen M' hMB
      rw [eq_bot_iff, ← large_Ree_fixed_group_center_trivial m K hK, ← hmap]
      rintro _ ⟨x, hx, rfl⟩
      refine Subgroup.mem_center_iff.2 fun z => ?_
      obtain ⟨w, rfl⟩ := e.surjective z
      change e w * e x = e x * e w
      rw [← map_mul, ← map_mul, (Subgroup.mem_center_iff.1 (hcen hx)) w]
    ·
      exfalso
      have htop := CFSG.LieType.TitsSimplicity.eq_top_of_sup_eq_top hperf hB
        (sup_reeBorelPart_eq_top_F4 M' hMB)
      obtain ⟨y, hy, hy2⟩ := involution_mem_reeGamma (m := m) hK
      refine hinv (e.symm ⟨y, hy⟩) (htop ▸ Subgroup.mem_top _) ?_
      rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk, hy2]

theorem F4_Ree_fixed_group_odd_core_including_field_two
    (m : ℕ) (K : Type) [Field K] [Finite K]
    [CharP K F4.prime] (hK : Nat.card K = 2 ^ (2 * m + 1)) :
    CFSG.oddCore (F4.reeGamma K m) = ⊥ ∧
      CFSG.piCore {p : Nat.Primes | p.val ≠ 2} (F4.reeGamma K m) = ⊥ := by
  have h : CFSG.oddCore (F4.reeGamma K m) = ⊥ :=
    sSup_eq_bot.2 fun M hM => eq_bot_of_normal_of_odd hK M hM.1 hM.2
  exact ⟨h, by rw [← CFSG.oddCore_eq_piCore, h]⟩

end CFSG.LieType.Ree.ReeTag
