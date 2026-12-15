/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/HardMathSupport/Foote/Proving/ModelFinite.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.HardMathSupport.Foote.Proving

open CFSG.Blueprint CFSG.Blueprint.Chevalley Assembly.LowTwoRank

theorem finite_of_mulEquiv {G H : Type} [Group G] [Group H] (e : G ≃* H) [Finite H] :
    Finite G :=
  Finite.of_equiv H e.symm.toEquiv

instance finite_generalLinearGroup (ι : Type) [Fintype ι] [DecidableEq ι] (K : Type) [Field K]
    [Finite K] : Finite (Matrix.GeneralLinearGroup ι K) :=
  Finite.of_injective (fun u : Matrix.GeneralLinearGroup ι K => (u : Matrix ι ι K))
    fun _ _ h => Units.ext h

theorem finite_statedProj {ι : Type} [Fintype ι] [DecidableEq ι] {K : Type} [Field K] [Finite K]
    (H : Subgroup (Matrix.GeneralLinearGroup ι K)) : Finite (StatedProj H) :=
  inferInstance

theorem finite_of_statedClassicalModel (G : Type) [Group G] (t : StatedLieTag) (n p f : ℕ)
    (h : StatedClassicalModel G t n p f) : Finite G := by
  obtain ⟨-, h⟩ := h
  cases t with
  | PSL =>
    obtain ⟨K, _, _, -, ⟨e⟩⟩ := h
    exact finite_of_mulEquiv e
  | PSU =>
    obtain ⟨K, _, _, -, ⟨e⟩⟩ := h
    exact finite_of_mulEquiv e
  | PSp =>
    obtain ⟨K, _, _, -, ⟨e⟩⟩ := h
    exact finite_of_mulEquiv e
  | POmegaOdd =>
    obtain ⟨K, _, _, -, ⟨e⟩⟩ := h
    exact finite_of_mulEquiv e
  | POmegaPlus =>
    obtain ⟨K, _, _, -, ⟨e⟩⟩ := h
    exact finite_of_mulEquiv e
  | POmegaMinus =>
    obtain ⟨K, _, _, -, b, c, -, ⟨e⟩⟩ := h
    exact finite_of_mulEquiv e
  | _ => exact h.elim

theorem finite_of_suzukiModel' (G : Type) [Group G] (p f : ℕ) (h : SuzukiModel G p f) :
    Finite G := by
  obtain ⟨-, a, -, K, _, _, -, -, ⟨e⟩⟩ := h
  exact finite_of_mulEquiv e

end CFSG.HardMathSupport.Foote.Proving
