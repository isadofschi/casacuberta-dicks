/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/GraphFixedF4GroupTorus.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.FoldedWeylIdentification
public import CFSG.LieType.Chevalley.GraphFixedCompatibleDiagonal
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootNormal
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.TorusCoordinates
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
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
open CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

theorem prod_zpow_prod_zpow_of_mul_eq_one {G : Type*} [CommGroup G] {n : ℕ}
    {A B : Matrix (Fin n) (Fin n) ℤ} (hAB : A * B = 1) (e : Fin n → G) (a : Fin n) :
    ∏ b, (∏ c, e c ^ B b c) ^ A a b = e a := by
  simp only [← Finset.prod_zpow, ← zpow_mul]
  rw [Finset.prod_comm]
  simp only [prod_zpow_eq_zpow_sum]
  have h : ∀ c, ∑ b, B b c * A a b = (A * B) a c := fun c => by
    rw [Matrix.mul_apply]
    exact Finset.sum_congr rfl fun b _ => mul_comm _ _
  simp only [h, hAB, Matrix.one_apply]
  rw [Finset.prod_eq_single a (fun c _ hc => by
    rw [ite_eq_right_iff.2 (fun h => absurd h.symm hc), zpow_zero])
    (fun ha => absurd (Finset.mem_univ a) ha)]
  simp

theorem e6_cartan_orbit_sum (a b : Fin TwistTag.E6.foldedTag.rank) :
    ∑ j ∈ Finset.univ.filter (fun j => TwistTag.E6.orbitIndex j = b),
      TwistTag.E6.tag.cartan j (TwistTag.E6.orbitMin a) = Tag.F4.cartan a b := by
  fin_cases a <;> fin_cases b <;> decide

variable {K : Type} [Field K]

@[expose] def e6TorusParam (e : Fin TwistTag.E6.foldedTag.rank → Kˣ) :
    Fin TwistTag.E6.foldedTag.rank → Kˣ :=
  fun b => ∏ c, e c ^ cartanInvF4 b c

theorem cartanChar_e6TorusParam (e : Fin TwistTag.E6.foldedTag.rank → Kˣ)
    (a : Fin TwistTag.E6.foldedTag.rank) :
    cartanChar (fun i => e6TorusParam e (TwistTag.E6.orbitIndex i)) (TwistTag.E6.orbitMin a) =
      e a := by
  unfold cartanChar
  rw [← Finset.prod_fiberwise Finset.univ TwistTag.E6.orbitIndex]
  have h : ∀ c : Fin TwistTag.E6.foldedTag.rank,
      ∏ j ∈ Finset.univ.filter (fun j => TwistTag.E6.orbitIndex j = c),
        e6TorusParam e (TwistTag.E6.orbitIndex j) ^
          TwistTag.E6.tag.cartan j (TwistTag.E6.orbitMin a) =
      e6TorusParam e c ^ Tag.F4.cartan a c := fun c => by
    rw [← e6_cartan_orbit_sum a c, ← prod_zpow_eq_zpow_sum]
    refine Finset.prod_congr rfl fun j hj => ?_
    rw [(Finset.mem_filter.1 hj).2]
  rw [Finset.prod_congr rfl fun c _ => h c]
  exact prod_zpow_prod_zpow_of_mul_eq_one cartan_mul_cartanInv_F4 e a

variable (K)

theorem e6_graphFixedTorus_le_graphFixedRootGroup :
    graphFixedTorus TwistTag.E6 K (RingHom.id K) ≤
      graphFixedRootGroup TwistTag.E6 K (RingHom.id K) := by
  intro h hh
  obtain ⟨hhT, hhΓ⟩ := Subgroup.mem_inf.1 hh
  obtain ⟨l, rfl⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup hhT
  have hl := compat_of_twistHom_rootDiagUnit
    ((mem_twistedFixedGroup_iff_twistHom TwistTag.E6 K (RingHom.id K)).1 hhΓ).2
  set W := e6TorusParam (fun c => l (TwistTag.E6.orbitMin c))
  have hb : ∀ i, (fun i => W (TwistTag.E6.orbitIndex i)) (TwistTag.E6.perm i) =
      Units.map (RingHom.id K).toMonoidHom ((fun i => W (TwistTag.E6.orbitIndex i)) i) :=
    fun i => by
      simp only [TwistTag.orbitIndex_perm]
      rfl
  obtain ⟨w, hw⟩ := exists_compatDiag_eq (t := TwistTag.E6) (σ := RingHom.id K)
    (b := fun i => W (TwistTag.E6.orbitIndex i)) hb
  have key : cartanChar (compatDiag TwistTag.E6 (RingHom.id K) w) = l := by
    rw [hw]
    exact eq_of_compat_of_orbitMin (cartanChar_perm hb) hl fun a => cartanChar_e6TorusParam _ a
  rw [← key, ← list_prod_orbitH_eq_rootDiagUnit]
  exact Subgroup.list_prod_mem _ fun x hx => by
    obtain ⟨a, -, rfl⟩ := List.mem_map.1 hx
    exact orbitH_mem_graphFixedRootGroup _ _ _ _

theorem e6_twistedFixedGroup_id_eq_graphFixedRootGroup :
    twistedFixedGroup TwistTag.E6 K (RingHom.id K) =
      graphFixedRootGroup TwistTag.E6 K (RingHom.id K) := by
  refine le_antisymm (fun g hg => ?_) (graphFixedRootGroup_le _ _ _)
  have hg' : g ∈ (twistedFixedGroup TwistTag.E6 K (RingHom.id K) :
      Set (ModGL TwistTag.E6.tag K)) := hg
  rw [coe_twistedFixedGroup_eq_mul (fun x => ⟨x, rfl⟩)] at hg'
  obtain ⟨h, hh, c, hc, rfl⟩ := hg'
  exact mul_mem (e6_graphFixedTorus_le_graphFixedRootGroup K hh) hc

end CFSG.LieType.Chevalley
