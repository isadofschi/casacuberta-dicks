/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/PositiveTorusCentralizer.lean`.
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
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.Native
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.PinnedBridge
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.ReeHolds
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.RootBruhatEquivariance
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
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
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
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

omit [CharP K t.prime] in
theorem mem_nativeData_U_of_mem_posUnipotent
    {x : ModGL t.tag K}
    (hx : x ∈ posUnipotent t.tag K) :
    (⟨x, posUnipotent_le_adjointGroup hx⟩ : adjointGroup t.tag K) ∈ (nativeData t.tag K).U := by
  have h : (posUnipotent t.tag K).subgroupOf (adjointGroup t.tag K) ≤ (nativeData t.tag K).U := by
    rw [posUnipotent, subgroupOf_rootSpan]
    refine iSup₂_le fun α hα => ?_
    exact ((rootOperatorFamily t.tag).subgroupOf_rootSubgroup_eq K ⟨α, hα.1⟩).le.trans
      (RootGroupData.X_le_U (D := nativeData t.tag K) (α := ⟨α, hα.1⟩) hα.2)
  exact h (Subgroup.mem_subgroupOf.2 hx)

omit [Finite K] [CharP K t.prime] in
theorem coe_reeTorus_mem_torusGroup
    (j : Fin t.tag.rank) (u : Kˣ) :
    ((t.reeTorus a j u : adjointGroup t.tag K) : ModGL t.tag K) ∈ torusGroup t.tag K := by
  rw [reeTorus, Subgroup.coe_mul]
  exact mul_mem (torusElt_mem_torusGroup _ _) (torusElt_mem_torusGroup _ _)

theorem coe_reeTorus_mem_reeFixedTorus
    (hK : Nat.card K = t.prime ^ (2 * a + 1))
    {j : Fin t.tag.rank} (hj : j ∈ t.longSet) (u : Kˣ) :
    ((t.reeTorus a j u : adjointGroup t.tag K) : ModGL t.tag K) ∈ t.reeFixedTorus K a := by
  refine Subgroup.mem_inf.2 ⟨coe_reeTorus_mem_torusGroup j u,
    mem_reeGamma.2 ⟨(t.reeTorus a j u).2, ?_⟩⟩
  rw [finiteReeAut_eq_reeAut]
  exact (mem_reeFixed t K a).1 (t.reeTorus_mem_reeFixed a hK hj u)

theorem eq_one_of_mem_posUnipotent_of_commute
    (ha : 1 ≤ a)
    (hK : Nat.card K = t.prime ^ (2 * a + 1)) {x : ModGL t.tag K}
    (hx : x ∈ posUnipotent t.tag K) (hc : ∀ h ∈ t.reeFixedTorus K a, h * x = x * h) :
    x = 1 := by
  obtain ⟨u₀, hu₀⟩ := exists_orderOf_eq_card_sub_one (K := K)
  have h1 := t.eq_one_of_mem_U_of_forall_reeTorus a ha hK hu₀
    (mem_nativeData_U_of_mem_posUnipotent hx) fun j hj => by
      refine Subtype.ext ?_
      rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv,
        hc _ (coe_reeTorus_mem_reeFixedTorus hK hj u₀), mul_inv_cancel_right]
  exact congrArg Subtype.val h1

theorem ree_positive_fixed_torus_centralizer
    (t : ReeTag) (a : ℕ) (ha : 1 ≤ a) (K : Type)
    [Field K] [Finite K] [CharP K t.prime] (hK : Nat.card K = t.prime ^ (2 * a + 1)) :
    posUnipotent t.tag K ⊓
        Subgroup.centralizer (t.reeFixedTorus K a : Set (ModGL t.tag K)) = ⊥ ∧
      t.reeFixedPosUnipotent K a ⊓
        Subgroup.centralizer (t.reeFixedTorus K a : Set (ModGL t.tag K)) = ⊥ := by
  have h : posUnipotent t.tag K ⊓
      Subgroup.centralizer (t.reeFixedTorus K a : Set (ModGL t.tag K)) = ⊥ := by
    refine eq_bot_iff.2 fun x hx => ?_
    obtain ⟨hxU, hxC⟩ := Subgroup.mem_inf.1 hx
    exact Subgroup.mem_bot.2 (eq_one_of_mem_posUnipotent_of_commute ha hK hxU
      fun h hh => Subgroup.mem_centralizer_iff.1 hxC h hh)
  exact ⟨h, eq_bot_iff.2 ((inf_le_inf_right _ inf_le_left).trans h.le)⟩

end ReeTag

end CFSG.LieType.Ree
