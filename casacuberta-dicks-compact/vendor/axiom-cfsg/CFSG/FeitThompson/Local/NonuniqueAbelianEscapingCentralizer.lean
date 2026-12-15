/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonuniqueAbelianEscapingCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Local.CentralizerControlUniqueMaximalOvergroup
import CFSG.FeitThompson.Local.OutsideSigmaSylowCentralPrimeElement
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.GroupTheory.Solvable

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {p : ℕ} {A B M : Subgroup G}

theorem exists_escaping_centralizer_of_isMulCommutative [Finite G] [IsSimpleGroup G] (hp : p.Prime)
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hAcomm : IsMulCommutative ↥A) {M₁ M₂ : Subgroup G} (hM₁ : IsCoatom M₁) (hM₂ : IsCoatom M₂)
    (hM₁₂ : M₁ ≠ M₂) (hAM₁ : A ≤ M₁) (hAM₂ : A ≤ M₂) (hBA : B ≤ A)
    (hBiso : Nonempty (↥B ≃* (Fin 2 → Multiplicative (ZMod p)))) (hM : IsCoatom M)
    (hCM : centralizer (A : Set G) ≤ M) :
    ∃ b ∈ B, b ≠ 1 ∧ ∃ L : Subgroup G, IsCoatom L ∧ L ≠ M ∧
      centralizer ({b} : Set G) ≤ L ∧ centralizer (A : Set G) ≤ L := by
  have := Fact.mk hp
  have hAC : A ≤ centralizer (A : Set G) := have := hAcomm; Subgroup.le_centralizer A
  have hBM : B ≤ M := hBA.trans (hAC.trans hCM)
  by_cases hcent : ∀ b ∈ B, b ≠ 1 → centralizer ({b} : Set G) ≤ M
  ·
    exfalso
    have hu : IsUniqueMaximalOvergroup B M :=
      isUniqueMaximalOvergroup_of_centralizer_le_pi hp hna hodd hsolv hM hBiso le_rfl hBM hcent
    have hAtop : A ≠ ⊤ := fun h => hM₁.1 (top_le_iff.1 (h ▸ hAM₁))
    have hu' : IsUniqueMaximalOvergroup A M := hu.mono hBA hAtop
    exact hM₁₂ ((hu'.eq_of_isCoatom hM₁ hAM₁).trans (hu'.eq_of_isCoatom hM₂ hAM₂).symm)
  ·
    simp only [not_forall] at hcent
    obtain ⟨b, hbB, hb1, hbM⟩ := hcent
    obtain ⟨L, hL, hCL⟩ :=
      exists_isCoatom_ge_of_ne_top (centralizer_singleton_lt_top hna hb1).ne
    exact ⟨b, hbB, hb1, L, hL, fun h => hbM (h ▸ hCL), hCL,
      (centralizer_le (Set.singleton_subset_iff.2 (hBA hbB))).trans hCL⟩

theorem exists_escaping_centralizer [Finite G] [IsSimpleGroup G] (hp : p.Prime)
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hAcomm : IsMulCommutative ↥A) (_hAp : IsPGroup p ↥A) {M₁ M₂ : Subgroup G}
    (hM₁ : IsCoatom M₁) (hM₂ : IsCoatom M₂) (hM₁₂ : M₁ ≠ M₂) (hAM₁ : A ≤ M₁) (hAM₂ : A ≤ M₂)
    (hBA : B ≤ A) (hBiso : Nonempty (↥B ≃* (Fin 2 → Multiplicative (ZMod p)))) (hM : IsCoatom M)
    (hCM : centralizer (A : Set G) ≤ M) :
    ∃ b ∈ B, b ≠ 1 ∧ ∃ L : Subgroup G, IsCoatom L ∧ L ≠ M ∧
      centralizer ({b} : Set G) ≤ L ∧ centralizer (A : Set G) ≤ L :=
  exists_escaping_centralizer_of_isMulCommutative hp hna hodd hsolv hAcomm hM₁ hM₂ hM₁₂ hAM₁ hAM₂
    hBA hBiso hM hCM

theorem exists_escaping_centralizer_of_isElementaryAbelian [Finite G] [IsSimpleGroup G]
    (hp : p.Prime) (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hAcomm : IsMulCommutative ↥A) {M₁ M₂ : Subgroup G} (hM₁ : IsCoatom M₁) (hM₂ : IsCoatom M₂)
    (hM₁₂ : M₁ ≠ M₂) (hAM₁ : A ≤ M₁) (hAM₂ : A ≤ M₂) (hBA : B ≤ A)
    (hBe : IsElementaryAbelian p B) (hBcard : Nat.card ↥B = p ^ 2) (hM : IsCoatom M)
    (hCM : centralizer (A : Set G) ≤ M) :
    ∃ b ∈ B, b ≠ 1 ∧ ∃ L : Subgroup G, IsCoatom L ∧ L ≠ M ∧
      centralizer ({b} : Set G) ≤ L ∧ centralizer (A : Set G) ≤ L :=
  exists_escaping_centralizer_of_isMulCommutative hp hna hodd hsolv hAcomm hM₁ hM₂ hM₁₂ hAM₁ hAM₂
    hBA (nonempty_mulEquiv_pi_of_isElementaryAbelian hp hBe hBcard) hM hCM

end

end CFSG.FeitThompson
