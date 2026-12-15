/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/ReeVanish.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.FrameworkClosure
public import CFSG.Adapters.TauCetiExceptional.FrameworkHopf
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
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
public import TauCeti.Algebra.Lie.G2.ShortRoot.IntegralToralClosure.Generation
public import TauCeti.Algebra.Lie.G2.ShortRoot.PrimeField.PointsFunctor

public noncomputable section

namespace CFSG.TauCetiBridge.Ree

open TauCeti TauCeti.G2ShortRoot TauCeti.UniversalEnvelopingAlgebra WithConv
open CFSG.TauCetiBridge.BigCell

attribute [local instance 100] LieRing.ofAssociativeRing
attribute [local instance high] Algebra.toModule

local notation "CM" => CartanMatrix.G₂
local notation "rootGen" => TauCeti.serreRootGenerator CM
local notation "cartanGen" => TauCeti.serreH ℚ CM

@[expose] def ratRootGroup : Subgroup (Matrix.GeneralLinearGroup (Fin 7) ℚ) :=
  Subgroup.closure {g | ∃ (k : Fin 2 ⊕ Fin 2) (t : ℚ), g =
    (IntegralToralClosure.rootSubgroupPoints k ℚ (Multiplicative.ofAdd t) :
      Matrix.GeneralLinearGroup (Fin 7) ℚ)}

theorem rootPoint_mem_ratRootGroup (k : Fin 2 ⊕ Fin 2) (t : ℚ) :
    (IntegralToralClosure.rootSubgroupPoints k ℚ (Multiplicative.ofAdd t) :
      Matrix.GeneralLinearGroup (Fin 7) ℚ) ∈ ratRootGroup :=
  Subgroup.subset_closure ⟨k, t, rfl⟩

@[expose] def ratRootPoints :
    Subgroup (WithConv (GeneralLinear.coordinateHopfAlgebra ℤ 7 →ₐ[ℤ] ℚ)) :=
  ratRootGroup.map (GeneralLinear.pointsMulEquiv (R := ℤ) (A := ℚ) 7).symm.toMonoidHom

@[expose] def ratVanishingIdeal : HopfIdeal ℤ (GeneralLinear.coordinateHopfAlgebra ℤ 7) :=
  fracVanishingIdeal (R := ℤ) (K := ℚ) ratRootPoints

theorem ratVanishingIdeal_le_definingIdeal :
    ratVanishingIdeal ≤ IntegralToralClosure.definingIdeal := by
  rw [IntegralToralClosure.definingIdeal_eq_kostantGeneratedDefiningIdeal,
    le_kostantGeneratedDefiningIdeal_iff]
  intro k x hx
  rw [RingHom.mem_ker]
  apply symmetricAlgebra_eq_zero_of_forall_rat
  intro c
  have hmem : (GeneralLinear.pointsMulEquiv (R := ℤ) (A := ℚ) 7).symm
      (IntegralToralClosure.rootSubgroupPoints k ℚ (Multiplicative.ofAdd c) :
        Matrix.GeneralLinearGroup (Fin 7) ℚ) ∈ ratRootPoints :=
    ⟨_, rootPoint_mem_ratRootGroup k c, rfl⟩
  have hv := (mem_fracVanishingIdeal _ x).mp hx ⟨_, hmem⟩
  simp only [IntegralToralClosure.coe_rootSubgroupPoints_eq_kostantRootSubgroupMatrix] at hv
  have hpt := pointsMulEquiv_kostantRootSubgroupCoordinateMap rootGen cartanGen rep
    lattice.toAddSubgroup rep_kostantForm_mem_lattice k (isNilpotent_rep_serreRootGenerator k)
    latticeBasis ℚ ((AdditiveGroup.gaPointsMulEquiv (R := ℤ) (A := ℚ)).symm
      (Multiplicative.ofAdd c))
  rw [← hpt, GeneralLinear.pointsMulEquiv_symm_apply,
    GeneralLinear.generalLinearToPoint_pointToGeneralLinear] at hv
  exact hv

theorem evalMat_eq_aeval {A : Type*} [CommRing A] (M : Matrix (Fin 7) (Fin 7) A)
    (P : MvPolynomial (Fin 7 × Fin 7) ℤ) :
    evalMat M P = MvPolynomial.aeval (fun ij : Fin 7 × Fin 7 => M ij.1 ij.2) P := by
  rw [evalMat, MvPolynomial.aeval_def, algebraMap_int_eq]
  rfl

theorem evalMat_eq_zero_of_mem_points (P : MvPolynomial (Fin 7 × Fin 7) ℤ)
    (hP : ∀ s ∈ ratRootGroup, evalMat (s : Matrix (Fin 7) (Fin 7) ℚ) P = 0)
    {A : Type} [CommRing A] [Algebra (ZMod 3) A] {g : Matrix.GeneralLinearGroup (Fin 7) A}
    (hg : g ∈ PrimeField.points A) : evalMat (g : Matrix (Fin 7) (Fin 7) A) P = 0 := by
  have hy : GeneralLinear.coordinateHopfAlgebraAlgEquiv ℤ 7
      (GeneralLinear.coordinateRingMap ℤ 7 P) ∈ ratVanishingIdeal := by
    refine (mem_fracVanishingIdeal _ _).mpr ?_
    rintro ⟨_, ⟨s, hs, rfl⟩⟩
    change ((GeneralLinear.pointsMulEquiv (R := ℤ) 7).symm s).ofConv _ = 0
    rw [GeneralLinear.pointsMulEquiv_symm_apply,
      GeneralLinear.generalLinearToPoint_coordinateRingMap, ← evalMat_eq_aeval]
    exact hP s hs
  have hy' := ratVanishingIdeal_le_definingIdeal hy
  rw [IntegralToralClosure.definingIdeal_def] at hy'
  have hz := map_tmul_mem_kostantToralBaseChangePresentationIdeal_of_mem rootGen cartanGen rep
    lattice.toAddSubgroup rep_kostantForm_mem_lattice isNilpotent_rep_serreRootGenerator
    latticeBasis weight (ZMod 3) (1 : ZMod 3) hy'
  have hgp := PrimeField.points_le_baseChangePresentationPoints A hg
  rw [GeneralLinear.mem_hopfIdealPointsSubgroup_iff] at hgp
  have h0 := hgp _ hz
  rw [GeneralLinear.coordinateHopfAlgebraBaseChangeIso_hom_apply, one_smul,
    GeneralLinear.pointsMulEquiv_symm_apply,
    GeneralLinear.generalLinearToPoint_coordinateRingMap,
    MvPolynomial.aeval_map_algebraMap] at h0
  rw [evalMat_eq_aeval]
  exact h0

end CFSG.TauCetiBridge.Ree
