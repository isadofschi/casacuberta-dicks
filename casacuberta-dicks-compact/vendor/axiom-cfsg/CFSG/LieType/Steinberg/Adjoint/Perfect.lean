/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/Perfect.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Family
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Perfect
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Borel
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Comm
public import CFSG.LieType.Steinberg.Adjoint.Datum
public import CFSG.LieType.Steinberg.Adjoint.ExtraPairs
public import CFSG.LieType.Steinberg.Adjoint.Family
public import CFSG.LieType.Steinberg.Adjoint.Group
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Presentation
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.RootData
public import CFSG.Open.Defs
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
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Powerset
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
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import Mathlib.Tactic.IntervalCases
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

public section

namespace CFSG.LieType.Steinberg.Adjoint

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Universal
  CFSG.LieType.TitsSimplicity
open scoped commutatorElement

variable {τ : Tag} {F : RootOperatorFamily τ} {K : Type} [Field K] {D : AdjData τ}

theorem rootGroup_single_le_commutator (hD : D.Valid) (hτ : NoG2 τ) {i l : Fin τ.rank}
    (hil : τ.cartan i l = -1) (hli : τ.cartan l i = -1) :
    rootGroup F K (Pi.single i 1) ≤ commutator ↥(adjointGroup τ K) := by
  intro g hg
  obtain ⟨c, rfl⟩ := (mem_rootGroup_iff (isRoot_single τ i) g).1 hg
  have hli' : l ≠ i := ne_of_cartan_eq_neg_one hil
  have hδ : IsRoot τ (Pi.single l 1 + Pi.single i 1) := isRoot_single_add_single hil
  have hγ : IsRoot τ (-Pi.single l 1) := isRoot_neg_single τ l
  have hsum : Pi.single l 1 + Pi.single i 1 + -Pi.single l 1 = (Pi.single i 1 : Fin τ.rank → ℤ) :=
    by abel
  have hne : (Pi.single l 1 + Pi.single i 1 : Fin τ.rank → ℤ) ≠ -Pi.single l 1 := fun h => by
    have := congrFun h i
    simp [hli'.symm] at this
  have hne' : (Pi.single l 1 + Pi.single i 1 : Fin τ.rank → ℤ) ≠ -(-Pi.single l 1) := fun h => by
    have := congrFun h i
    simp [hli'.symm] at this
  have h12 : ¬IsRoot τ (Pi.single l 1 + Pi.single i 1 + 2 • -Pi.single l 1) := by
    rw [show (Pi.single l 1 + Pi.single i 1 + 2 • -Pi.single l 1 : Fin τ.rank → ℤ) =
      Pi.single i 1 - Pi.single l 1 by rw [two_nsmul]; abel]
    exact not_isRoot_single_sub_single hli'.symm
  have h21 : ¬IsRoot τ (2 • (Pi.single l 1 + Pi.single i 1) + -Pi.single l 1) := by
    rw [show (2 • (Pi.single l 1 + Pi.single i 1) + -Pi.single l 1 : Fin τ.rank → ℤ) =
      Pi.single l 1 + (2 : ℤ) • Pi.single i 1 by rw [two_nsmul, two_zsmul]; abel]
    exact not_isRoot_single_add_two hil
  have hN : (RootOperatorFamily'.coeff11 F hD ⟨_, hδ⟩ ⟨_, hγ⟩).natAbs = 1 := by
    rw [RootOperatorFamily'.coeff11,
      RootOperatorFamily'.bracketCoeff_natAbs F hD (β := ⟨_, hδ⟩) (γ := ⟨_, hγ⟩)
        (fun h => hne' (by rw [show -Pi.single l 1 = -(Pi.single l 1 + Pi.single i 1) from h,
          neg_neg]))
        (show IsRoot τ (Pi.single l 1 + Pi.single i 1 + -Pi.single l 1) by
          rw [hsum]; exact isRoot_single τ i)]
    refine stringNorm_of_not_isRoot fun hr => not_isRoot_single_add_two hli ?_
    rw [show (Pi.single i 1 + (2 : ℤ) • Pi.single l 1 : Fin τ.rank → ℤ) =
      -(-Pi.single l 1 - (Pi.single l 1 + Pi.single i 1)) by rw [two_zsmul]; abel]
    exact isRoot_neg_iff.2 hr
  set N := RootOperatorFamily'.coeff11 F hD ⟨_, hδ⟩ ⟨_, hγ⟩
  have hNN : (N : K) * N = 1 := by
    rcases Int.natAbs_eq_iff.1 hN with h | h <;> rw [h] <;> push_cast <;> ring
  have h := commutator_xPar (F := F) hD hτ hδ hγ hne hne' ((N : K) * c) 1
  rw [xPar_of_not_isRoot h12, xPar_of_not_isRoot h21, mul_one, mul_one, hsum, mul_one,
    ← mul_assoc, hNN, one_mul] at h
  rw [← h]
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)

theorem rootGroupCommutators_adjDatum :
    RootGroupCommutators (adjDatum F K) := by
  refine .of_divisible_eq_empty rfl fun γ hγ x hx y hy => ?_
  have hγ' : IsRoot τ γ := mem_adjDatum_roots.1 hγ
  obtain ⟨a, rfl⟩ := (mem_rootGroup_iff hγ' x).1 hx
  obtain ⟨b, rfl⟩ := (mem_rootGroup_iff hγ' y).1 hy
  rw [Commute, SemiconjBy, ← xPar_add, ← xPar_add, add_comm]

variable (K)

theorem isPerfect_f4 : Group.IsPerfect ↥(adjointGroup .F4 K) :=
  CurtisTits.isPerfect_of_rootGroup_single_le_commutator (f4_isCTGroupDatum K)
    (f4_steinbergExtras K).two_smul_le fun i => by
      obtain ⟨l, hil, hli⟩ := neighbour_F4 i
      exact rootGroup_single_le_commutator f4Data_valid noG2_F4 hil hli

theorem rootGroupCommutators_f4 : RootGroupCommutators (f4Datum K) :=
  rootGroupCommutators_adjDatum

theorem nontrivial_f4 : Nontrivial ↥(adjointGroup .F4 K) := by
  have hr : (f4Datum K).rank = 4 := rfl
  have hmem : Pi.single (⟨0, by rw [hr]; norm_num⟩ : Fin (f4Datum K).rank) 1 ∈ (f4Datum K).roots :=
    Or.inl ⟨1, ⟨0, by rw [hr]; norm_num⟩, by simp⟩
  obtain ⟨x, hx⟩ := (Subgroup.ne_bot_iff_exists_ne_one).1
    ((f4_steinbergExtras K).ne_bot _ hmem)
  exact nontrivial_of_ne (x : ↥(adjointGroup .F4 K)) 1 fun h => hx (Subtype.ext h)

theorem isQuasisimple_f4 : IsQuasisimple ↥(adjointGroup .F4 K) := by
  have := nontrivial_f4 K
  exact TitsSimplicity.isQuasisimple (f4_isCTGroupDatum K) (f4_steinbergExtras K)
    (f4_bruhatExtras K) (rootGroupCommutators_f4 K)
    (by change IsIndecomposable (Tag.cartan .F4); decide +kernel) (isPerfect_f4 K)

theorem isPerfect_e8 : Group.IsPerfect ↥(adjointGroup .E8 K) :=
  CurtisTits.isPerfect_of_rootGroup_single_le_commutator (e8_isCTGroupDatum K)
    (e8_steinbergExtras K).two_smul_le fun i => by
      obtain ⟨l, hil, hli⟩ := neighbour_E8 i
      exact rootGroup_single_le_commutator e8Data_valid noG2_E8 hil hli

theorem rootGroupCommutators_e8 : RootGroupCommutators (e8Datum K) :=
  rootGroupCommutators_adjDatum

theorem nontrivial_e8 : Nontrivial ↥(adjointGroup .E8 K) := by
  have hr : (e8Datum K).rank = 8 := rfl
  have hmem : Pi.single (⟨0, by rw [hr]; norm_num⟩ : Fin (e8Datum K).rank) 1 ∈ (e8Datum K).roots :=
    Or.inl ⟨1, ⟨0, by rw [hr]; norm_num⟩, by simp⟩
  obtain ⟨x, hx⟩ := (Subgroup.ne_bot_iff_exists_ne_one).1
    ((e8_steinbergExtras K).ne_bot _ hmem)
  exact nontrivial_of_ne (x : ↥(adjointGroup .E8 K)) 1 fun h => hx (Subtype.ext h)

theorem isQuasisimple_e8 : IsQuasisimple ↥(adjointGroup .E8 K) := by
  have := nontrivial_e8 K
  exact TitsSimplicity.isQuasisimple (e8_isCTGroupDatum K) (e8_steinbergExtras K)
    (e8_bruhatExtras K) (rootGroupCommutators_e8 K)
    (by change IsIndecomposable (Tag.cartan .E8); decide +kernel) (isPerfect_e8 K)

end CFSG.LieType.Steinberg.Adjoint
