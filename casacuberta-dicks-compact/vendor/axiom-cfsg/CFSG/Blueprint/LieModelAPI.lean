/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Blueprint/LieModelAPI.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Foundations.KCore
public import CFSG.Models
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

namespace CFSG.Blueprint

open Assembly.LowTwoRank

variable {G : Type} [Group G] {t : StatedLieTag} {n p f : ℕ}

theorem LieModel.classical_iff (ht : t ∈ classicalTags) :
    LieModel G t n p f ↔ StatedClassicalModel G t n p f :=
  ⟨fun h => h.statedClassicalModel ht, fun h => .inl ⟨ht, h⟩⟩

theorem LieModel.chevalleyExceptional_iff (ht : t ∈ chevalleyExceptionalTags) :
    LieModel G t n p f ↔ n = 0 ∧ ChevalleyExceptionalModel G t p f := by
  refine ⟨fun h => ⟨?_, h.chevalleyExceptionalModel ht⟩, fun ⟨hn, h⟩ => .inr (.inl ⟨hn, ht, h⟩)⟩
  rcases h with ⟨h, -⟩ | ⟨hn, -⟩ | ⟨hn, -⟩ | ⟨hn, -⟩
  · exact absurd h (by revert ht; cases t <;> decide)
  all_goals exact hn

theorem LieModel.reeTits_iff (ht : t ∈ reeTitsTags) :
    LieModel G t n p f ↔ n = 0 ∧ ReeTitsModel G t p f :=
  ⟨fun h => h.reeTitsModel ht, fun ⟨hn, h⟩ => .inr (.inr (.inl ⟨hn, ht, h⟩))⟩

theorem LieModel.twistedB2_iff : LieModel G .twistedB2 n p f ↔ n = 0 ∧ SuzukiModel G p f := by
  refine ⟨fun h => ?_, fun ⟨hn, h⟩ => .inr (.inr (.inr ⟨hn, rfl, h⟩))⟩
  rcases h with ⟨h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨hn, -, h⟩
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact ⟨hn, h⟩

theorem LieModel.suzukiModel (h : LieModel G .twistedB2 n p f) : n = 0 ∧ SuzukiModel G p f :=
  LieModel.twistedB2_iff.1 h

theorem LieModel.of_quotient_center (hZ : Subgroup.center G = ⊥)
    (h : LieModel (G ⧸ Subgroup.center G) t n p f) : LieModel G t n p f :=
  h.of_mulEquiv ((QuotientGroup.quotientMulEquivOfEq hZ).trans QuotientGroup.quotientBot)

theorem LieModel.quotient_center (hZ : Subgroup.center G = ⊥) (h : LieModel G t n p f) :
    LieModel (G ⧸ Subgroup.center G) t n p f :=
  h.of_mulEquiv ((QuotientGroup.quotientMulEquivOfEq hZ).trans QuotientGroup.quotientBot).symm

theorem LieModel.quotient_center_of_mulEquiv {G' : Type} [Group G'] (e : G ≃* G')
    (h : LieModel (G ⧸ Subgroup.center G) t n p f) :
    LieModel (G' ⧸ Subgroup.center G') t n p f :=
  h.of_mulEquiv (QuotientGroup.congr _ _ e (Subgroup.map_center_eq e))

end CFSG.Blueprint
