/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/SignKernelWitnessDataF4.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.SignCharacterCertificates
public import CFSG.LieType.Chevalley.SignCharacterMasks
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SignKernelWitnessCert
public import CFSG.LieType.Chevalley.SignStabilizerDataF4
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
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
public import Certificates.Certificate113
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley

@[expose] def f4WitCert0 : WitCert where
  mask := [false, false, false, false]
  rho := 47
  sigma := 26
  wits :=
    [⟨0, 1, 1, []⟩, ⟨1, 1, 0, []⟩, ⟨2, 1, 1, []⟩, ⟨3, 1, 2, []⟩, ⟨4, 1, 1, []⟩, ⟨5, 1, 0, []⟩, ⟨6,
      1, 0, []⟩, ⟨7, 1, 0, []⟩, ⟨8, 1, 0, []⟩, ⟨9, 1, 1, []⟩, ⟨10, 1, 1, []⟩, ⟨11, 1, 2, []⟩, ⟨12,
      1, 0, []⟩, ⟨13, 1, 0, []⟩, ⟨14, 1, 0, []⟩, ⟨15, 1, 0, []⟩, ⟨16, 1, 0, []⟩, ⟨17, 1, 0, []⟩,
      ⟨18, 1, 0, []⟩, ⟨19, 1, 1, []⟩, ⟨20, 1, 0, []⟩, ⟨21, 1, 1, []⟩, ⟨22, 1, 0, []⟩, ⟨23, 1, 0,
      []⟩, ⟨24, 1, 0, []⟩, ⟨25, 1, 0, []⟩, ⟨26, 1, 0, []⟩, ⟨27, 1, 0, []⟩, ⟨28, 1, 1, []⟩, ⟨29, 1,
      0, []⟩, ⟨30, 1, 1, []⟩, ⟨31, 1, 0, []⟩, ⟨32, 1, 0, []⟩, ⟨33, 1, 0, []⟩, ⟨34, 1, 1, []⟩, ⟨35,
      1, 1, []⟩, ⟨36, 1, 1, []⟩, ⟨37, 1, 0, []⟩, ⟨38, 1, 1, []⟩, ⟨39, 1, 0, []⟩, ⟨40, 1, 2, []⟩,
      ⟨41, 1, 1, []⟩, ⟨42, 1, 0, []⟩, ⟨43, 1, 0, []⟩, ⟨44, 1, 3, []⟩, ⟨45, 1, 2, []⟩, ⟨46, 1, 0,
      []⟩, ⟨47, 1, 3, []⟩]

theorem f4WitCert0_check : f4WitCert0.check f4Certificate = true := by
  decide +kernel

@[expose] def f4WitCert1 : WitCert where
  mask := [true, false, false, false]
  rho := 47
  sigma := 26
  wits :=
    [⟨1, 2, 0, [1, 2, 0, 1, 2, 3, 2, 1, 0]⟩, ⟨2, 1, 1, []⟩, ⟨3, 1, 2, []⟩, ⟨6, 2, 0, [2, 0, 1, 2, 3,
      2, 1, 0]⟩, ⟨7, 2, 0, [2, 1, 2, 0, 1, 2, 3, 2, 1, 0]⟩, ⟨8, 1, 1, []⟩, ⟨9, 1, 1, []⟩, ⟨10, 1, 1,
      []⟩, ⟨11, 1, 2, []⟩, ⟨14, 2, 0, [0, 1, 2, 3, 2, 1, 0]⟩, ⟨15, 2, 0, [3, 2, 1, 2, 0, 1, 2, 3, 2,
      1, 0]⟩, ⟨17, 1, 1, []⟩, ⟨18, 1, 1, []⟩, ⟨19, 1, 1, []⟩, ⟨23, 2, 0, [0, 1, 2, 3, 1, 0]⟩, ⟨25,
      1, 2, []⟩, ⟨27, 1, 1, []⟩, ⟨33, 1, 2, []⟩, ⟨43, 0, 0, []⟩, ⟨46, 0, 0, []⟩]

theorem f4WitCert1_check : f4WitCert1.check f4Certificate = true := by
  decide +kernel

@[expose] def f4WitCert2 : WitCert where
  mask := [false, false, true, false]
  rho := 47
  sigma := 26
  wits :=
    [⟨0, 1, 1, []⟩, ⟨1, 1, 0, []⟩, ⟨3, 1, 7, []⟩, ⟨4, 1, 1, []⟩, ⟨5, 1, 0, []⟩, ⟨6, 1, 0, []⟩, ⟨7,
      1, 0, []⟩, ⟨11, 1, 7, []⟩, ⟨12, 1, 0, []⟩, ⟨13, 1, 0, []⟩, ⟨14, 1, 0, []⟩, ⟨15, 1, 0, []⟩,
      ⟨20, 1, 0, []⟩, ⟨21, 1, 1, []⟩, ⟨22, 1, 0, []⟩, ⟨23, 1, 0, []⟩, ⟨25, 1, 0, []⟩, ⟨28, 1, 1,
      []⟩, ⟨29, 1, 0, []⟩, ⟨30, 1, 1, []⟩, ⟨31, 1, 0, []⟩, ⟨33, 1, 0, []⟩, ⟨34, 1, 1, []⟩, ⟨35, 1,
      1, []⟩, ⟨36, 1, 1, []⟩, ⟨37, 1, 0, []⟩, ⟨38, 1, 1, []⟩, ⟨39, 1, 0, []⟩, ⟨41, 1, 1, []⟩, ⟨42,
      1, 0, []⟩, ⟨43, 1, 0, []⟩, ⟨46, 1, 0, []⟩]

theorem f4WitCert2_check : f4WitCert2.check f4Certificate = true := by
  decide +kernel

theorem f4Certificate_root_rho : f4Certificate.root 47 = f4Rho := by
  funext j
  fin_cases j <;> decide +kernel

theorem f4Certificate_root_sigma : f4Certificate.root 26 = f4Sigma := by
  funext j
  fin_cases j <;> decide +kernel

theorem kernelRootWitness_F4
    : ∀ ρ < f4SignReps.length, ∀ α : Fin Tag.F4.rank → ℤ,
    α ∈ kernelRoots (maskChar (listMask (f4SignReps.getD ρ []))) →
      KernelRootWitness (maskChar (listMask (f4SignReps.getD ρ []))) α := by
  intro ρ hρ α hα
  have hlen : f4SignReps.length = 3 := rfl
  rw [hlen] at hρ
  interval_cases ρ
  · exact WitCert.kernelRootWitness_of_check f4Certificate_check f4WitCert0_check
      (fun _ => f4Certificate_root_rho) (fun _ => f4Certificate_root_sigma) hα
  · exact WitCert.kernelRootWitness_of_check f4Certificate_check f4WitCert1_check
      (fun _ => f4Certificate_root_rho) (fun _ => f4Certificate_root_sigma) hα
  · exact WitCert.kernelRootWitness_of_check f4Certificate_check f4WitCert2_check
      (fun _ => f4Certificate_root_rho) (fun _ => f4Certificate_root_sigma) hα

end CFSG.LieType.Chevalley
