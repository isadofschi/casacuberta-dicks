/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/GeckE8.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.GeckAssembly
public import CFSG.Adapters.TauCetiExceptional.GeckEntries
public import CFSG.Adapters.TauCetiExceptional.GeckRoots
public import CFSG.Adapters.TauCetiExceptional.Interface
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Certificates.Certificate113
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.RootSubgroup.Scheme.ClosedImmersion
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.GeckLattice.GroupScheme
public import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.LieAlgebra.Basic

public noncomputable section

namespace CFSG.TauCetiBridge

open TauCeti CFSG.Blueprint.Chevalley Matrix

namespace GeckE8

@[expose] def normCheck : Bool :=
  (List.range e8Certificate.roots.length).all fun k =>
    (e8Certificate.root k ᵥ* CartanMatrix.E 8) ⬝ᵥ e8Certificate.root k == 2

theorem normCheck_eq_true : normCheck = true := by
  decide +kernel

theorem norm_eq_two {v : Fin 8 → ℤ} (hv : IsRoot .E8 v) :
    (v ᵥ* CartanMatrix.E 8) ⬝ᵥ v = 2 := by
  obtain ⟨k, hk, rfl⟩ := RootCertificate.exists_root_eq e8Certificate_check hv
  have h := normCheck_eq_true
  simp only [normCheck, List.all_eq_true, List.mem_range, beq_iff_eq] at h
  exact h k hk

theorem isRoot_e8Coroot
    (j : Fin 240) : IsRoot .E8 (DynkinType.e8Coroot j) := by
  let ψ : {v : Fin Tag.E8.rank → ℤ // IsRoot .E8 v} → Fin 240 := fun v =>
    (DynkinType.exists_e8Coroot_eq (norm_eq_two v.2)).choose
  have hψ : ∀ v, DynkinType.e8Coroot (ψ v) = v.1 := fun v =>
    (DynkinType.exists_e8Coroot_eq (norm_eq_two v.2)).choose_spec
  have hbij : Function.Bijective ψ := by
    rw [Fintype.bijective_iff_injective_and_card]
    refine ⟨fun v w h => Subtype.ext (by rw [← hψ v, ← hψ w, h]), ?_⟩
    rw [card_isRoot, Fintype.card_fin]
    rfl
  obtain ⟨v, rfl⟩ := hbij.2 j
  rw [hψ]
  exact v.2

theorem root_eq (j : Fin 240) (l : Fin 8) :
    (DynkinType.E8.simplyConnectedRootDatum DynkinType.valid_E8).root j l =
      ∑ k, DynkinType.e8Coroot j k * DynkinType.E8.cartanMatrix k l := by
  rw [DynkinType.simplyConnectedRootDatum_E8, DynkinType.e8SimplyConnectedRootDatum_root,
    DynkinType.cartanMatrix_E8]
  exact congrFun (DynkinType.e8Root_apply j) l

theorem cartan_eq (i j : Fin 8) : Tag.E8.cartan j i = DynkinType.E8.cartanMatrix i j := by
  rw [DynkinType.cartanMatrix_E8]
  fin_cases i <;> fin_cases j <;> rfl

@[expose] def rootData :
    GeckRoots.RootData .E8 .E8 DynkinType.valid_E8 where
  node := Equiv.refl _
  coord j := DynkinType.e8Coroot j
  root_eq := root_eq
  isRoot := isRoot_e8Coroot
  card := rfl
  cartan := cartan_eq

end GeckE8

def geckMatchE8
    : GeckMatch .E8 .E8 DynkinType.valid_E8 :=
  GeckE8.rootData.toGeckMatch

end CFSG.TauCetiBridge
