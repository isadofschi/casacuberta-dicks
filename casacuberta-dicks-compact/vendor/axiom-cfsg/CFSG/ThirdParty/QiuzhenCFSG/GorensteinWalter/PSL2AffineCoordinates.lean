/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PSL2AffineCoordinates.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.MatrixGroups.PSL2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.Reconstruction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Affine coordinates on the projective line of `PSL₂`

The complement of infinity in the projective line is canonically identified
with the coefficient field by `x ↦ ⟨(x,1)⟩`.  In these coordinates the
standard upper-unipotent root group acts by translations.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open Matrix Projectivization
open scoped LinearAlgebra.Projectivization MatrixGroups

universe u

public theorem psl2AffineVector_ne_zero
    {K : Type u} [Field K] (x : K) :
    (![x, 1] : Fin 2 → K) ≠ 0 := by
  intro h
  have := congrFun h 1
  simp at this

/-- The affine projective point with coordinate `x`. -/
@[expose]
public def psl2AffinePoint
    (K : Type u) [Field K] (x : K) : PSL2ProjectiveLine K :=
  Projectivization.mk K ![x, 1] (psl2AffineVector_ne_zero x)

public theorem psl2AffinePoint_injective
    {K : Type u} [Field K] :
    Function.Injective (psl2AffinePoint K) := by
  intro x y hxy
  rw [psl2AffinePoint, psl2AffinePoint,
    Projectivization.mk_eq_mk_iff] at hxy
  obtain ⟨a, ha⟩ := hxy
  have ha1 : (a : K) = 1 := by
    simpa [Units.smul_def] using congrFun ha 1
  have h0 := congrFun ha 0
  simpa [Units.smul_def, ha1] using h0.symm

public theorem psl2AffinePoint_ne_infinity
    {K : Type u} [Field K] (x : K) :
    psl2AffinePoint K x ≠ psl2ProjectiveInfinity K := by
  intro h
  rw [psl2AffinePoint, psl2ProjectiveInfinity,
    Projectivization.mk_eq_mk_iff] at h
  obtain ⟨a, ha⟩ := h
  have h1 := congrFun ha 1
  simpa [Units.smul_def] using h1.symm

@[simp]
public theorem psl2AffinePoint_zero
    {K : Type u} [Field K] :
    psl2AffinePoint K 0 = psl2ProjectiveZero K := by
  rw [psl2AffinePoint, psl2ProjectiveZero]

/-- Every non-infinity point has a unique affine coordinate. -/
public theorem existsUnique_psl2AffinePoint_eq
    {K : Type u} [Field K]
    (p : PSL2ProjectiveLine K)
    (hp : p ≠ psl2ProjectiveInfinity K) :
    ∃! x : K, psl2AffinePoint K x = p := by
  induction p using Projectivization.ind with
  | h v hv =>
      have hv1 : v 1 ≠ 0 := by
        intro hv1
        apply hp
        rw [psl2ProjectiveInfinity,
          Projectivization.mk_eq_mk_iff']
        refine ⟨v 0, ?_⟩
        ext i
        fin_cases i <;> simp [hv1]
      have hx : psl2AffinePoint K (v 0 / v 1) =
          Projectivization.mk K v hv := by
        rw [psl2AffinePoint, Projectivization.mk_eq_mk_iff']
        refine ⟨(v 1)⁻¹, ?_⟩
        ext i
        fin_cases i <;>
          simp [div_eq_mul_inv, hv1, mul_comm]
      refine ⟨v 0 / v 1, hx, ?_⟩
      intro y hy
      exact psl2AffinePoint_injective (hy.trans hx.symm)

/-- The affine coordinate equivalence from the field to the complement of
infinity. -/
@[expose]
public noncomputable def psl2AffineEquiv
    (K : Type u) [Field K] :
    K ≃ {p : PSL2ProjectiveLine K // p ≠ psl2ProjectiveInfinity K} :=
  Equiv.ofBijective
    (fun x => ⟨psl2AffinePoint K x, psl2AffinePoint_ne_infinity x⟩)
    ⟨fun x y h => psl2AffinePoint_injective (congrArg Subtype.val h),
      fun p => by
        obtain ⟨x, hx, _⟩ :=
          existsUnique_psl2AffinePoint_eq
            (p : PSL2ProjectiveLine K) p.property
        exact ⟨x, Subtype.ext hx⟩⟩

@[simp]
public theorem psl2AffineEquiv_apply
    (K : Type u) [Field K] (x : K) :
    (psl2AffineEquiv K x : PSL2ProjectiveLine K) =
      psl2AffinePoint K x := rfl

/-- Upper-unipotent matrices act by translations in the affine coordinate
chart. -/
@[simp]
public theorem psl2UpperUnipotent_smul_affine
    {K : Type u} [Field K] (a x : K) :
  psl2QuotientMap K (sl2UpperUnipotent a) • psl2AffinePoint K x =
      psl2AffinePoint K (x + a) := by
  rw [psl2QuotientMap_smul, psl2AffinePoint,
    Projectivization.smul_mk]
  change Projectivization.mk K
      ((sl2UpperUnipotent a).val *ᵥ ![x, 1]) _ =
    Projectivization.mk K ![x + a, 1] _
  rw [Projectivization.mk_eq_mk_iff']
  refine ⟨1, ?_⟩
  change (1 : K) • (![x + a, 1] : Fin 2 → K) =
    (sl2UpperUnipotent a).val *ᵥ ![x, 1]
  ext i
  fin_cases i <;>
    simp [sl2UpperUnipotent, Matrix.mulVec, Matrix.vecHead,
      Matrix.vecTail, add_comm]

/-- A determinant-one diagonal matrix acts on affine coordinates by
multiplication by the square of its upper-left entry. -/
public theorem psl2Diag2_smul_affine
    {K : Type u} [Field K] (t : K) (ht : t ≠ 0) (x : K) :
    psl2QuotientMap K (Matrix.SpecialLinearGroup.diag2 t ht) •
        psl2AffinePoint K x =
      psl2AffinePoint K (t ^ 2 * x) := by
  rw [psl2QuotientMap_smul, psl2AffinePoint,
    Projectivization.smul_mk]
  change Projectivization.mk K
      ((Matrix.SpecialLinearGroup.diag2 t ht).val *ᵥ ![x, 1]) _ =
    Projectivization.mk K ![t ^ 2 * x, 1] _
  rw [Projectivization.mk_eq_mk_iff']
  refine ⟨Units.mk0 t⁻¹ (inv_ne_zero ht), ?_⟩
  change (t⁻¹ : K) • (![t ^ 2 * x, 1] : Fin 2 → K) =
    (Matrix.SpecialLinearGroup.diag2 t ht).val *ᵥ ![x, 1]
  ext i
  fin_cases i <;>
    simp [Matrix.SpecialLinearGroup.diag2_coe', Matrix.mulVec,
      Matrix.vecHead, Matrix.vecTail, sq, ht,
      mul_assoc]

/-- An element of `PSL₂(K)` fixing both infinity and zero acts on the affine
chart by multiplication by a field scalar. -/
public theorem exists_psl2_smul_affine_eq_mul_of_fixes_infinity_zero
    {K : Type u} [Field K]
    (g : PSL2 K)
    (hInfinity : g • psl2ProjectiveInfinity K =
      psl2ProjectiveInfinity K)
    (hZero : g • psl2ProjectiveZero K = psl2ProjectiveZero K) :
    ∃ c : K, ∀ x : K,
      g • psl2AffinePoint K x = psl2AffinePoint K (c * x) := by
  obtain ⟨A, rfl⟩ := psl2QuotientMap_surjective (K := K) g
  have hAInfinity : A ∈
      MulAction.stabilizer (SL(2, K)) (psl2ProjectiveInfinity K) := by
    rw [MulAction.mem_stabilizer_iff]
    exact hInfinity
  have hAZero : A ∈
      MulAction.stabilizer (SL(2, K)) (psl2ProjectiveZero K) := by
    rw [MulAction.mem_stabilizer_iff]
    exact hZero
  have h10 : A.val 1 0 = 0 :=
    (sl2_mem_stabilizer_infinity_iff A).1 hAInfinity
  have h01 : A.val 0 1 = 0 :=
    (sl2_mem_stabilizer_zero_iff A).1 hAZero
  have hdet : A.val 0 0 * A.val 1 1 = 1 := by
    have h := A.property
    rw [Matrix.det_fin_two, h10, h01] at h
    simpa using h
  have h00 : A.val 0 0 ≠ 0 := left_ne_zero_of_mul_eq_one hdet
  have h11 : A.val 1 1 = (A.val 0 0)⁻¹ :=
    eq_inv_of_mul_eq_one_left (by rw [mul_comm]; exact hdet)
  refine ⟨A.val 0 0 ^ 2, fun x => ?_⟩
  rw [psl2QuotientMap_smul, psl2AffinePoint,
    Projectivization.smul_mk]
  change Projectivization.mk K (A.val *ᵥ ![x, 1]) _ =
    Projectivization.mk K ![A.val 0 0 ^ 2 * x, 1] _
  rw [Projectivization.mk_eq_mk_iff']
  refine ⟨Units.mk0 (A.val 0 0)⁻¹ (inv_ne_zero h00), ?_⟩
  change (A.val 0 0)⁻¹ •
      (![A.val 0 0 ^ 2 * x, 1] : Fin 2 → K) =
    A.val *ᵥ ![x, 1]
  ext i
  fin_cases i <;>
    simp [Matrix.mulVec, Matrix.vecHead, Matrix.vecTail,
      h10, h01, h11, sq, h00, mul_assoc]

end CFSG.GorensteinWalter
