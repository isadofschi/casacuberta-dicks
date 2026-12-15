/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/Comm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Cert.D4Comm
public import CFSG.LieType.Chevalley.RootOps.Cert.E6Comm
public import CFSG.LieType.Chevalley.RootOps.Cert.E7Comm
public import CFSG.LieType.Chevalley.RootOps.Cert.E8Comm
public import CFSG.LieType.Chevalley.RootOps.Cert.F4Comm
public import CFSG.LieType.Chevalley.RootOps.Cert.G2Comm
public import CFSG.LieType.Chevalley.RootOps.Cover
public import CFSG.LieType.Chevalley.RootOps.Data.D4Comm
public import CFSG.LieType.Chevalley.RootOps.Data.E6Comm
public import CFSG.LieType.Chevalley.RootOps.Data.E7Comm
public import CFSG.LieType.Chevalley.RootOps.Data.E8Comm
public import CFSG.LieType.Chevalley.RootOps.Data.F4Comm
public import CFSG.LieType.Chevalley.RootOps.Data.G2Comm
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Poly
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Certificates.Certificate45
public import Certificates.Certificate49
public import Certificates.Certificate53
public import Certificates.Certificate59
public import Certificates.Certificate68
public import Certificates.Certificate72
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.BorelTits RootOps

@[expose] def RootOps.repsOf : Tag → List (ℕ × ℕ × List Factor)
  | .G2 => g2Reps
  | .F4 => f4Reps
  | .D4 => d4Reps
  | .E6 => e6Reps
  | .E7 => e7Reps
  | .E8 => e8Reps

@[expose] def RootOps.coverOf : Tag → List ℕ
  | .G2 => g2Cover
  | .F4 => f4Cover
  | .D4 => d4Cover
  | .E6 => e6Cover
  | .E7 => e7Cover
  | .E8 => e8Cover

theorem RootOps.repsCheck_repsOf : ∀ τ : Tag, repsCheck τ (repsOf τ) = true
  | .G2 => g2_repsCheck
  | .F4 => f4_repsCheck
  | .D4 => d4_repsCheck
  | .E6 => e6_repsCheck
  | .E7 => e7_repsCheck
  | .E8 => e8_repsCheck

theorem RootOps.coverCheck_coverOf : ∀ τ : Tag, coverCheck τ (repsOf τ) (coverOf τ) = true
  | .G2 => g2_coverCheck
  | .F4 => f4_coverCheck
  | .D4 => d4_coverCheck
  | .E6 => e6_coverCheck
  | .E7 => e7_coverCheck
  | .E8 => e8_coverCheck

theorem commContained_simpleRoot (τ : Tag) (K : Type) [Field K] (i : Fin τ.rank) (β : Root τ)
    (hβ : 0 < height β.1) (hne : β ≠ simpleRoot τ i) :
    (rootOperatorFamily τ).CommContained K (simpleRoot τ i) β :=
  commContained_of_checks K (RootOps.dataChecks τ).valid (RootOps.dataChecks τ).tab
    (repsCheck_repsOf τ) (coverCheck_coverOf τ) i β hβ hne

theorem holds_adjointGroup_tag (τ : Tag) (K : Type) [Field K] [Finite K] (p : ℕ) [Fact p.Prime]
    [CharP K p] : Holds (adjointGroup τ K) p :=
  (rootOperatorFamily τ).holds_adjointGroup_of_family K
    (fun i β hβ hne => commContained_simpleRoot τ K i β hβ hne) p

end CFSG.LieType.Chevalley
