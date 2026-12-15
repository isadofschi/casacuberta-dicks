/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueBLinearSemilinearNormalization.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearFieldAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBLinearSemilinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBLinearTwoDescentField
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.ComponentClassification.CatalogueBLinearSemilinear

noncomputable section

open Matrix CatalogueBHigherLinearAction CatalogueBHigherLinearField

universe u

theorem cocycle_scalar_fixed (n : ℕ) {K : Type u} [Field K]
    (hn : 1 ≤ n) (A : GL (Fin n) K) (sigma : K ≃+* K)
    (hsigma : sigma ^ 2 = 1) (c : Kˣ)
    (hc : GeneralLinearGroup.scalar (Fin n) c = A * glFieldAut (Fin n) K sigma A) :
    sigma (c : K) = c := by
  have hdouble : glFieldAut (Fin n) K sigma (glFieldAut (Fin n) K sigma A) = A := by
    have h := DFunLike.congr_fun (congrArg (glFieldAut (Fin n) K) hsigma) A
    simpa [map_pow, pow_two] using h
  have hreverse : glFieldAut (Fin n) K sigma A * A = GeneralLinearGroup.scalar (Fin n) c := by
    calc
      glFieldAut (Fin n) K sigma A * A =
          A⁻¹ * (A * glFieldAut (Fin n) K sigma A) * A := by group
      _ = A⁻¹ * GeneralLinearGroup.scalar (Fin n) c * A := by rw [← hc]
      _ = GeneralLinearGroup.scalar (Fin n) c := by
        rw [mul_assoc, GeneralLinearGroup.scalar_commute]
        group
  have hmapped : glFieldAut (Fin n) K sigma A * A =
      GeneralLinearGroup.scalar (Fin n) (Units.map sigma.toMonoidHom c) := by
    calc
      glFieldAut (Fin n) K sigma A * A =
          glFieldAut (Fin n) K sigma (A * glFieldAut (Fin n) K sigma A) := by
        rw [map_mul, hdouble]
      _ = glFieldAut (Fin n) K sigma (GeneralLinearGroup.scalar (Fin n) c) := by rw [← hc]
      _ = GeneralLinearGroup.scalar (Fin n) (Units.map sigma.toMonoidHom c) :=
        glFieldEquiv_scalar (Fin n) sigma c
  let i : Fin n := ⟨0, by omega⟩
  have hentry := congrArg (fun M : GL (Fin n) K => M i i) (hmapped.symm.trans hreverse)
  simpa [GeneralLinearGroup.coe_scalar, Matrix.scalar_apply] using hentry

theorem exists_normalized_cocycle (n : ℕ) {K : Type u} [Field K] [Finite K]
    (hn : 1 ≤ n) (A : GL (Fin n) K) (sigma : K ≃+* K)
    (hsigma : sigma ^ 2 = 1) (hne : sigma ≠ 1) (c : Kˣ)
    (hc : GeneralLinearGroup.scalar (Fin n) c = A * glFieldAut (Fin n) K sigma A) :
    ∃ b : Kˣ,
      (GeneralLinearGroup.scalar (Fin n) b * A) *
          glFieldAut (Fin n) K sigma (GeneralLinearGroup.scalar (Fin n) b * A) = 1 ∧
        semilinearAction n K (GeneralLinearGroup.scalar (Fin n) b * A) sigma =
          semilinearAction n K A sigma := by
  have hfixed : sigma (c⁻¹ : Kˣ) = (c⁻¹ : Kˣ) := by
    simp only [Units.val_inv_eq_inv_val, map_inv₀,
      cocycle_scalar_fixed n hn A sigma hsigma c hc]
  obtain ⟨b, hb⟩ := CatalogueBLinearTwoDescent.exists_norm_unit K sigma hsigma hne c⁻¹ hfixed
  have hunit : b * Units.map sigma.toMonoidHom b * c = 1 := by
    apply Units.ext
    change (b : K) * sigma (b : K) * (c : K) = 1
    rw [hb, Units.val_inv_eq_inv_val]
    exact inv_mul_cancel₀ (Units.ne_zero c)
  refine ⟨b, ?_, ?_⟩
  · have hscalar : glFieldAut (Fin n) K sigma (GeneralLinearGroup.scalar (Fin n) b) =
        GeneralLinearGroup.scalar (Fin n) (Units.map sigma.toMonoidHom b) :=
      glFieldEquiv_scalar (Fin n) sigma b
    rw [map_mul, hscalar]
    calc
      (GeneralLinearGroup.scalar (Fin n) b * A) *
          (GeneralLinearGroup.scalar (Fin n) (Units.map sigma.toMonoidHom b) *
            glFieldAut (Fin n) K sigma A) =
          (GeneralLinearGroup.scalar (Fin n) b *
            GeneralLinearGroup.scalar (Fin n) (Units.map sigma.toMonoidHom b)) *
              (A * glFieldAut (Fin n) K sigma A) := by
        rw [mul_assoc (GeneralLinearGroup.scalar (Fin n) b) A,
          ← mul_assoc A, ← GeneralLinearGroup.scalar_commute]
        group
      _ = (GeneralLinearGroup.scalar (Fin n) b *
            GeneralLinearGroup.scalar (Fin n) (Units.map sigma.toMonoidHom b)) *
              GeneralLinearGroup.scalar (Fin n) c := by rw [← hc]
      _ = 1 := by rw [← map_mul, ← map_mul, hunit, map_one]
  · simp [semilinearAction, map_mul, innerDiagonalAction_scalar]

end

end CFSG.ComponentClassification.CatalogueBLinearSemilinear
