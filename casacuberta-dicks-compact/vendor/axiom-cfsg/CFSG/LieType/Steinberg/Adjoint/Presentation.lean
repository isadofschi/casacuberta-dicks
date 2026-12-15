/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Adjoint/Presentation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.ChevExtras
public import CFSG.LieType.Steinberg.Adjoint.Datum
public import CFSG.LieType.Steinberg.Adjoint.ExtraPairs
public import CFSG.LieType.Steinberg.Adjoint.Group
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Conclusion
public import CFSG.LieType.Steinberg.Extras
public import CFSG.LieType.Steinberg.OfCartan
public import CFSG.LieType.Steinberg.PartB
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.Statement
public import CFSG.LieType.Universal.RootData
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

public noncomputable section

namespace CFSG.LieType.Steinberg.Adjoint

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Universal

universe w

theorem neighbour_F4 :
    ∀ i : Fin (Tag.rank .F4), ∃ l, Tag.cartan .F4 i l = -1 ∧ Tag.cartan .F4 l i = -1 := by
  intro i
  fin_cases i <;> decide

theorem neighbour_E8 :
    ∀ i : Fin (Tag.rank .E8), ∃ l, Tag.cartan .E8 i l = -1 ∧ Tag.cartan .E8 l i = -1 := by
  intro i
  fin_cases i <;> decide

@[expose] def cartanInvF4 : Matrix (Fin (Tag.rank .F4)) (Fin (Tag.rank .F4)) ℤ :=
  !![2, 3, 2, 1; 3, 6, 4, 2; 4, 8, 6, 3; 2, 4, 3, 2]

theorem cartan_mul_cartanInvF4 : Tag.cartan .F4 * cartanInvF4 = 1 := by
  decide +kernel

@[expose] def cartanInvE8 : Matrix (Fin (Tag.rank .E8)) (Fin (Tag.rank .E8)) ℤ :=
  !![4, 5, 7, 10, 8, 6, 4, 2; 5, 8, 10, 15, 12, 9, 6, 3; 7, 10, 14, 20, 16, 12, 8, 4;
    10, 15, 20, 30, 24, 18, 12, 6; 8, 12, 16, 24, 20, 15, 10, 5; 6, 9, 12, 18, 15, 12, 8, 4;
    4, 6, 8, 12, 10, 8, 6, 3; 2, 3, 4, 6, 5, 4, 3, 2]

theorem cartan_mul_cartanInvE8 : Tag.cartan .E8 * cartanInvE8 = 1 := by
  decide +kernel

variable (K : Type) [Field K]

abbrev f4Datum : UniversalRootDatum ↥(adjointGroup .F4 K) :=
  adjDatum (rootOperatorFamily .F4) K

abbrev f4Par : (Fin (Tag.rank .F4) → ℤ) → K → ↥(adjointGroup .F4 K) :=
  xPar (rootOperatorFamily .F4)

theorem f4_isCTGroupDatum :
    CurtisTits.IsCTGroupDatum
      (CFSG.LieType.RootSystem.coxeterMatrix (f4Datum K).isFiniteType).toCoxeterSystem
      (CFSG.LieType.RootSystem.weylAction (f4Datum K).isFiniteType) (f4Datum K).roots
      (f4Datum K).rootGroup (CFSG.LieType.Chevalley.weylElement .F4 K) (torus (τ := .F4) K) :=
  adjDatum_isCTGroupDatum _ K

theorem f4_steinbergExtras :
    SteinbergExtras (f4Datum K) (CFSG.LieType.Chevalley.weylElement .F4 K) (torus (τ := .F4) K) :=
  adjDatum_steinbergExtras f4Data_valid noG2_F4 (fun i => (neighbour_F4 i).imp fun _ h => h.1)
    cartan_mul_cartanInvF4

theorem f4_isParametrization :
    IsParametrization (Φ := RootSystem.ofCartan (f4Datum K).isFiniteType (f4Datum K).divisible)
      (f4Datum K).rootGroup (f4Par K) :=
  adjDatum_isParametrization (F := rootOperatorFamily .F4) (K := K) _ (adjDatum_roots _ K)

theorem f4_commutatorFormula
    (O : CommOrder (RootSystem.ofCartan (f4Datum K).isFiniteType (f4Datum K).divisible)) :
    ∃ C : (Fin (Tag.rank .F4) → ℤ) → (Fin (Tag.rank .F4) → ℤ) → ℕ × ℕ → ℤ,
      (∀ α ∈ (RootSystem.ofCartan (f4Datum K).isFiniteType (f4Datum K).divisible).roots,
        ∀ β ∈ (RootSystem.ofCartan (f4Datum K).isFiniteType (f4Datum K).divisible).roots,
          ∀ p ∈ expPairs (RootSystem.ofCartan (f4Datum K).isFiniteType (f4Datum K).divisible)
            α β, (C α β p).natAbs ∈ ({1, 2, 3} : Set ℕ)) ∧
        CommutatorFormula (f4Par K) O C :=
  ⟨commC (rootOperatorFamily .F4) f4Data_valid,
    fun _ hα _ hβ _ hp => commC_natAbs noG2_F4 (adjDatum_roots _ K) hα hβ hp,
    commutatorFormula_commC f4Data_valid noG2_F4 _ (adjDatum_roots _ K) O⟩

theorem f4_chevalleyExtras
    (O : CommOrder (RootSystem.ofCartan (f4Datum K).isFiniteType (f4Datum K).divisible))
    (C : (Fin (Tag.rank .F4) → ℤ) → (Fin (Tag.rank .F4) → ℤ) → ℕ × ℕ → ℤ)
    (hC : CommutatorFormula (f4Par K) O C) : ChevalleyExtras (f4Datum K) K (f4Par K) C O :=
  adjDatum_chevalleyExtras _ K f4Data_valid noG2_F4 neighbour_F4 O C hC

theorem f4_conclusionA : ConclusionA.{0, w} (f4Datum K) :=
  conclusionA_of (f4_isCTGroupDatum K) (f4_steinbergExtras K)

theorem f4_conclusionB [Finite K] : ConclusionB (f4Datum K) K (f4Par K) :=
  conclusionB_of rfl (f4_isCTGroupDatum K) (f4_steinbergExtras K)
    (f4_isParametrization K) (f4_commutatorFormula K)
    (f4_chevalleyExtras K)

abbrev e8Datum : UniversalRootDatum ↥(adjointGroup .E8 K) :=
  adjDatum (rootOperatorFamily .E8) K

abbrev e8Par : (Fin (Tag.rank .E8) → ℤ) → K → ↥(adjointGroup .E8 K) :=
  xPar (rootOperatorFamily .E8)

theorem e8_isCTGroupDatum :
    CurtisTits.IsCTGroupDatum
      (CFSG.LieType.RootSystem.coxeterMatrix (e8Datum K).isFiniteType).toCoxeterSystem
      (CFSG.LieType.RootSystem.weylAction (e8Datum K).isFiniteType) (e8Datum K).roots
      (e8Datum K).rootGroup (CFSG.LieType.Chevalley.weylElement .E8 K) (torus (τ := .E8) K) :=
  adjDatum_isCTGroupDatum _ K

theorem e8_steinbergExtras :
    SteinbergExtras (e8Datum K) (CFSG.LieType.Chevalley.weylElement .E8 K) (torus (τ := .E8) K) :=
  adjDatum_steinbergExtras e8Data_valid noG2_E8 (fun i => (neighbour_E8 i).imp fun _ h => h.1)
    cartan_mul_cartanInvE8

theorem e8_isParametrization :
    IsParametrization (Φ := RootSystem.ofCartan (e8Datum K).isFiniteType (e8Datum K).divisible)
      (e8Datum K).rootGroup (e8Par K) :=
  adjDatum_isParametrization (F := rootOperatorFamily .E8) (K := K) _ (adjDatum_roots _ K)

theorem e8_commutatorFormula
    (O : CommOrder (RootSystem.ofCartan (e8Datum K).isFiniteType (e8Datum K).divisible)) :
    ∃ C : (Fin (Tag.rank .E8) → ℤ) → (Fin (Tag.rank .E8) → ℤ) → ℕ × ℕ → ℤ,
      (∀ α ∈ (RootSystem.ofCartan (e8Datum K).isFiniteType (e8Datum K).divisible).roots,
        ∀ β ∈ (RootSystem.ofCartan (e8Datum K).isFiniteType (e8Datum K).divisible).roots,
          ∀ p ∈ expPairs (RootSystem.ofCartan (e8Datum K).isFiniteType (e8Datum K).divisible)
            α β, (C α β p).natAbs ∈ ({1, 2, 3} : Set ℕ)) ∧
        CommutatorFormula (e8Par K) O C :=
  ⟨commC (rootOperatorFamily .E8) e8Data_valid,
    fun _ hα _ hβ _ hp => commC_natAbs noG2_E8 (adjDatum_roots _ K) hα hβ hp,
    commutatorFormula_commC e8Data_valid noG2_E8 _ (adjDatum_roots _ K) O⟩

theorem e8_chevalleyExtras
    (O : CommOrder (RootSystem.ofCartan (e8Datum K).isFiniteType (e8Datum K).divisible))
    (C : (Fin (Tag.rank .E8) → ℤ) → (Fin (Tag.rank .E8) → ℤ) → ℕ × ℕ → ℤ)
    (hC : CommutatorFormula (e8Par K) O C) : ChevalleyExtras (e8Datum K) K (e8Par K) C O :=
  adjDatum_chevalleyExtras _ K e8Data_valid noG2_E8 neighbour_E8 O C hC

theorem e8_conclusionA : ConclusionA.{0, w} (e8Datum K) :=
  conclusionA_of (e8_isCTGroupDatum K) (e8_steinbergExtras K)

theorem e8_conclusionB [Finite K] : ConclusionB (e8Datum K) K (e8Par K) :=
  conclusionB_of rfl (e8_isCTGroupDatum K) (e8_steinbergExtras K)
    (e8_isParametrization K) (e8_commutatorFormula K)
    (e8_chevalleyExtras K)

end CFSG.LieType.Steinberg.Adjoint
