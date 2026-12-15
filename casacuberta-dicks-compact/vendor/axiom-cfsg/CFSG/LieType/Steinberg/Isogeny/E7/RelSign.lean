/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Isogeny/E7/RelSign.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Check
public import CFSG.LieType.Chevalley.RootOps.Family
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Instance
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertE7
public import CFSG.LieType.Steinberg.Adjoint.CertE7Data
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Family
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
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
public import Mathlib.Tactic.IntervalCases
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps

variable {τ : Tag}

namespace RootOperatorFamily'

variable (F : RootOperatorFamily τ) {D : AdjData τ} (hD : D.Valid)
include hD

theorem D_one_eq_of_signs (δ : Root τ → ℤ) (hδs : ∀ j, δ (simpleRoot τ j) = 1)
    (hδr : ∀ i α, δ (simple τ i • α) = F.sign i α * D.rootSign α i * δ α) (α : Root τ)
    (R : Type) [CommRing R] : F.D R α 1 = (δ α : R) • D.rootOp R α := by
  obtain ⟨v, hv⟩ := α
  induction hv with
  | basis j =>
    rw [show (⟨Pi.single j 1, IsRoot.basis j⟩ : Root τ) = simpleRoot τ j from rfl, hδs,
      Int.cast_one, one_smul, F.D_simple, xCoeff_one]
    exact (AdjData.rootOp_simple hD j).symm
  | @reflect i v hv ih =>
    have hs : (⟨reflect τ i v, IsRoot.reflect i hv⟩ : Root τ) = simple τ i • ⟨v, hv⟩ :=
      (simple_smul_eq_sRoot i ⟨v, hv⟩).symm
    rw [hs, hδr, F.D_simple_smul, pow_one, ih, mul_smul_comm, smul_mul_assoc, ← weylElt_inv,
      AdjData.rootOp_weyl hD, smul_smul, smul_smul, simple_smul_eq_sRoot]
    push_cast
    ring_nf

theorem relSign_eq_of_signs (δ : Root τ → ℤ) (hδs : ∀ j, δ (simpleRoot τ j) = 1)
    (hδr : ∀ i α, δ (simple τ i • α) = F.sign i α * D.rootSign α i * δ α) (α : Root τ) :
    relSign F hD α = δ α := by
  obtain ⟨a, b, hab⟩ := exists_D_one_apply_ne_zero F (R := ℤ) α
  have h1 := congrArg (fun f : Module.End ℤ (RootModule τ ℤ) => f (Finsupp.single b 1) a)
    (D_one_eq F hD α ℤ)
  have h2 := congrArg (fun f : Module.End ℤ (RootModule τ ℤ) => f (Finsupp.single b 1) a)
    (D_one_eq_of_signs F hD δ hδs hδr α ℤ)
  simp only [LinearMap.smul_apply, Finsupp.smul_apply, smul_eq_mul, Int.cast_id] at h1 h2
  have hne : D.rootOp ℤ α (Finsupp.single b 1) a ≠ 0 := fun h => hab (by rw [h1, h, mul_zero])
  exact mul_right_cancel₀ hne (h1.symm.trans h2)

end RootOperatorFamily'

@[expose] def e7RelSignBits : ℕ := 0x2ab338f1d1d8e63ce3a33a99aa500000

@[expose] def e7RelSign (a : ℕ) : ℤ := if e7RelSignBits / 2 ^ a % 2 = 1 then -1 else 1

@[expose] def e7RelSignCheck : Bool :=
  ((List.finRange (Tag.rank .E7)).all fun j => e7RelSign j == 1) &&
    (List.range 126).all fun a => (List.finRange (Tag.rank .E7)).all fun i =>
      e7RelSign ((Tag.E7).rootCertificate.image a i) ==
        signOf .E7 a i * e7AdjData.weylSign a i * e7RelSign a

theorem e7RelSignCheck_eq : e7RelSignCheck = true := by decide +kernel

theorem pos_eq_rootPos (α : Root τ) : pos α = rootPos α :=
  (pos_eq_iff (rootPos_lt α)).2 (root_rootPos α)

theorem relSign_e7 (α : Root .E7) :
    RootOperatorFamily'.relSign (rootOperatorFamily .E7) e7AdjData_valid α =
      e7RelSign (rootPos α) := by
  have h := e7RelSignCheck_eq
  simp only [e7RelSignCheck, Bool.and_eq_true, List.all_eq_true, List.mem_finRange,
    List.mem_range, beq_iff_eq, true_implies] at h
  refine RootOperatorFamily'.relSign_eq_of_signs _ e7AdjData_valid
    (fun α => e7RelSign (rootPos α)) (fun j => ?_) (fun i β => ?_) α
  · rw [rootPos_simpleRoot]
    exact h.1 j
  · have hβ : rootPos β < 126 := by
      have := rootPos_lt β
      rwa [Tag.rootCertificate_length] at this
    rw [rootPos_smul, h.2 _ hβ i, AdjData.rootSign, pos_eq_rootPos]
    rfl

end CFSG.LieType.Steinberg.Adjoint
