/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/LinearHigherAutomorphismData.lean`.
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
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGraphAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearFieldAction
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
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

public noncomputable section

namespace CFSG.LocalAnalysis.ComponentInitial

namespace LinearFlag

open Matrix Subgroup CFSG.ComponentClassification

variable (n : ℕ) (K : Type*) [Field K]

theorem map_scalars_eq (e : MulAut (SpecialLinearGroup (Fin n) K)) :
    (scalars n K).map (e : SpecialLinearGroup (Fin n) K →* SpecialLinearGroup (Fin n) K) =
      scalars n K := by
  rw [scalars_eq_center]
  exact map_center_eq e

@[expose] def descendAut :
    MulAut (SpecialLinearGroup (Fin n) K) →* MulAut (projectiveSL n K) where
  toFun e := QuotientGroup.congr (scalars n K) (scalars n K) e (map_scalars_eq n K e)
  map_one' := by
    ext x
    obtain ⟨g, rfl⟩ := proj_surjective n K x
    rfl
  map_mul' e₁ e₂ := by
    ext x
    obtain ⟨g, rfl⟩ := proj_surjective n K x
    rfl

theorem descendAut_proj (e : MulAut (SpecialLinearGroup (Fin n) K))
    (g : SpecialLinearGroup (Fin n) K) : descendAut n K e (proj n K g) = proj n K (e g) :=
  QuotientGroup.congr_mk' _ _ _ (map_scalars_eq n K e) g

@[expose] def conjAut : GL (Fin n) K →* MulAut (projectiveSL n K) :=
  (descendAut n K).comp (CatalogueBHigherLinearAction.slConjugation n K)

@[expose] def fieldAut : (K ≃+* K) →* MulAut (projectiveSL n K) :=
  (descendAut n K).comp (CatalogueBHigherLinearField.slFieldAut (Fin n) K)

@[expose] def dualAut : MulAut (projectiveSL n K) :=
  descendAut n K (CatalogueBGraphForm.slGraphAut n K)

@[expose] def linearAutGroup : Subgroup (MulAut (projectiveSL n K)) :=
  closure (Set.range (conjAut n K))

@[expose] def semilinearAutGroup : Subgroup (MulAut (projectiveSL n K)) :=
  closure ((linearAutGroup n K : Set (MulAut (projectiveSL n K))) ∪ Set.range (fieldAut n K))

@[expose] def standardAutGroup : Subgroup (MulAut (projectiveSL n K)) :=
  closure ((semilinearAutGroup n K : Set (MulAut (projectiveSL n K))) ∪ {dualAut n K})

variable {n K}

theorem conjAut_proj (A : GL (Fin n) K) (g : SpecialLinearGroup (Fin n) K) :
    conjAut n K A (proj n K g) =
      proj n K (CatalogueBHigherLinearAction.slConjugation n K A g) :=
  descendAut_proj n K _ g

theorem coe_slConjugation (A : GL (Fin n) K) (g : SpecialLinearGroup (Fin n) K) :
    ((CatalogueBHigherLinearAction.slConjugation n K A g : SpecialLinearGroup (Fin n) K) :
        Matrix (Fin n) (Fin n) K) =
      (A : Matrix (Fin n) (Fin n) K) * (g : Matrix (Fin n) (Fin n) K) *
        ((A⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K) :=
  CatalogueBHigherLinearAction.slConjugation_matrix n K A g

theorem fieldAut_proj (σ : K ≃+* K) (g : SpecialLinearGroup (Fin n) K) :
    fieldAut n K σ (proj n K g) = proj n K (SpecialLinearGroup.map σ.toRingHom g) :=
  descendAut_proj n K _ g

theorem dualAut_proj (g : SpecialLinearGroup (Fin n) K) :
    dualAut n K (proj n K g) = proj n K (g⁻¹).transpose :=
  descendAut_proj n K _ g

theorem conjAut_mem_linearAutGroup (A : GL (Fin n) K) : conjAut n K A ∈ linearAutGroup n K :=
  subset_closure ⟨A, rfl⟩

theorem linearAutGroup_le_semilinearAutGroup : linearAutGroup n K ≤ semilinearAutGroup n K :=
  fun _ h => subset_closure (Or.inl h)

theorem fieldAut_mem_semilinearAutGroup (σ : K ≃+* K) :
    fieldAut n K σ ∈ semilinearAutGroup n K :=
  subset_closure (Or.inr ⟨σ, rfl⟩)

theorem semilinearAutGroup_le_standardAutGroup :
    semilinearAutGroup n K ≤ standardAutGroup n K :=
  fun _ h => subset_closure (Or.inl h)

theorem dualAut_mem_standardAutGroup : dualAut n K ∈ standardAutGroup n K :=
  subset_closure (Or.inr rfl)

end LinearFlag

end CFSG.LocalAnalysis.ComponentInitial
