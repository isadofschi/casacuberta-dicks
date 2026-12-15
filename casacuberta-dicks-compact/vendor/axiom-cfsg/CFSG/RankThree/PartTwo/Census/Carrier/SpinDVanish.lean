/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartTwo/Census/Carrier/SpinDVanish.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.FrameworkClosure
public import CFSG.Adapters.TauCetiExceptional.FrameworkHopf
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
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
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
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
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.TensorProduct.Separation
public import TauCeti.Algebra.Lie.Orthogonal.TypeD.SpinCarrier.Generation

public noncomputable section

namespace CFSG.RankThree.PartTwo.Census.Carrier.SpinD

open TauCeti TauCeti.TypeDSpinCarrier TauCeti.UniversalEnvelopingAlgebra WithConv
open CFSG.TauCetiBridge CFSG.TauCetiBridge.BigCell

variable (n : ℕ) (hn : 4 ≤ n)

@[expose] def ratRootGroup : Subgroup (Matrix.GeneralLinearGroup (Fin (dimension n)) ℚ) :=
  Subgroup.closure {g | ∃ (k : Fin n ⊕ Fin n) (t : ℚ), g =
    (rootSubgroupPoints n hn k ℚ (Multiplicative.ofAdd t) :
      Matrix.GeneralLinearGroup (Fin (dimension n)) ℚ)}

theorem rootPoint_mem_ratRootGroup (k : Fin n ⊕ Fin n) (t : ℚ) :
    (rootSubgroupPoints n hn k ℚ (Multiplicative.ofAdd t) :
      Matrix.GeneralLinearGroup (Fin (dimension n)) ℚ) ∈ ratRootGroup n hn :=
  Subgroup.subset_closure ⟨k, t, rfl⟩

@[expose] def ratRootPoints :
    Subgroup (WithConv (GeneralLinear.coordinateHopfAlgebra ℤ (dimension n) →ₐ[ℤ] ℚ)) :=
  (ratRootGroup n hn).map
    (GeneralLinear.pointsMulEquiv (R := ℤ) (A := ℚ) (dimension n)).symm.toMonoidHom

@[expose] def ratVanishingIdeal :
    HopfIdeal ℤ (GeneralLinear.coordinateHopfAlgebra ℤ (dimension n)) :=
  fracVanishingIdeal (R := ℤ) (K := ℚ) (ratRootPoints n hn)

theorem ratVanishingIdeal_le_definingIdeal : ratVanishingIdeal n hn ≤ definingIdeal n hn := by
  rw [definingIdeal_eq_kostantGeneratedDefiningIdeal, le_kostantGeneratedDefiningIdeal_iff]
  intro k x hx
  rw [RingHom.mem_ker]
  apply symmetricAlgebra_eq_zero_of_forall_rat
  intro c
  have hmem : (GeneralLinear.pointsMulEquiv (R := ℤ) (A := ℚ) (dimension n)).symm
      (rootSubgroupPoints n hn k ℚ (Multiplicative.ofAdd c) :
        Matrix.GeneralLinearGroup (Fin (dimension n)) ℚ) ∈ ratRootPoints n hn :=
    ⟨_, rootPoint_mem_ratRootGroup n hn k c, rfl⟩
  have hv := (mem_fracVanishingIdeal _ x).mp hx ⟨_, hmem⟩
  simp only [coe_rootSubgroupPoints] at hv
  have hpt := pointsMulEquiv_kostantRootSubgroupCoordinateMap
    (TauCeti.serreRootGenerator (CartanMatrix.D n)) (TauCeti.serreH ℚ (CartanMatrix.D n))
    (rep n hn) (lattice n).toAddSubgroup (rep_kostantForm_mem_lattice n hn) k
    (isNilpotent_rep_rootGenerator n hn k) (latticeBasis n) ℚ
    ((AdditiveGroup.gaPointsMulEquiv (R := ℤ) (A := ℚ)).symm (Multiplicative.ofAdd c))
  rw [← hpt, GeneralLinear.pointsMulEquiv_symm_apply,
    GeneralLinear.generalLinearToPoint_pointToGeneralLinear] at hv
  exact hv

omit hn in
theorem evalMat_eq_aeval {A : Type*} [CommRing A]
    (M : Matrix (Fin (dimension n)) (Fin (dimension n)) A)
    (P : MvPolynomial (Fin (dimension n) × Fin (dimension n)) ℤ) :
    evalMat M P = MvPolynomial.aeval (fun ij : Fin (dimension n) × Fin (dimension n) =>
      M ij.1 ij.2) P := by
  rw [evalMat, MvPolynomial.aeval_def, algebraMap_int_eq]
  rfl

theorem evalMat_eq_zero_of_mem_points (P : MvPolynomial (Fin (dimension n) × Fin (dimension n)) ℤ)
    (hP : ∀ s ∈ ratRootGroup n hn,
      evalMat (s : Matrix (Fin (dimension n)) (Fin (dimension n)) ℚ) P = 0)
    {A : Type} [CommRing A] {g : Matrix.GeneralLinearGroup (Fin (dimension n)) A}
    (hg : g ∈ points n hn A) :
    evalMat (g : Matrix (Fin (dimension n)) (Fin (dimension n)) A) P = 0 := by
  have hy : GeneralLinear.coordinateHopfAlgebraAlgEquiv ℤ (dimension n)
      (GeneralLinear.coordinateRingMap ℤ (dimension n) P) ∈ ratVanishingIdeal n hn := by
    refine (mem_fracVanishingIdeal _ _).mpr ?_
    rintro ⟨_, ⟨s, hs, rfl⟩⟩
    change ((GeneralLinear.pointsMulEquiv (R := ℤ) (dimension n)).symm s).ofConv _ = 0
    rw [GeneralLinear.pointsMulEquiv_symm_apply,
      GeneralLinear.generalLinearToPoint_coordinateRingMap, ← evalMat_eq_aeval]
    exact hP s hs
  have h0 := (mem_points_iff n hn A g).1 hg _ (ratVanishingIdeal_le_definingIdeal n hn hy)
  rw [GeneralLinear.pointsMulEquiv_symm_apply,
    GeneralLinear.generalLinearToPoint_coordinateRingMap] at h0
  rw [evalMat_eq_aeval]
  exact h0

end CFSG.RankThree.PartTwo.Census.Carrier.SpinD
