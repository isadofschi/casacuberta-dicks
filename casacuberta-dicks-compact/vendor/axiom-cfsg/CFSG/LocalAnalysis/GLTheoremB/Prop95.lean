/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/GLTheoremB/Prop95.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.GL83LieDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.GLTheoremB.BlockDefs
public import CFSG.LocalAnalysis.GLTheoremB.Defs
public import CFSG.LocalAnalysis.GLTheoremB.GammaStarConj
public import CFSG.LocalAnalysis.GLTheoremB.UniqDefs
public import CFSG.LocalAnalysis.GLTheoremB.UniqStatements
public import CFSG.Open.GLADefs
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LocalAnalysis.GLTheoremB

open CFSG.Open

variable {G : Type*} [Group G]

structure Prop95Hyp (p : ℕ) (M D : Subgroup G) : Prop where
  twoLocal : IsTwoLocal M
  le : D ≤ M
  plane : IsPPlane p D
  clause_a : ∀ d ∈ D, d ≠ 1 → pCoreOf 2 (Subgroup.centralizer ({d} : Set G)) ≤ M
  clause_b : ∀ d ∈ D, d ≠ 1 →
    pCoreOf 2 (alphaOf p M ⊓ Subgroup.centralizer ({d} : Set G)) ≤
      pCoreOf 2 (Subgroup.centralizer ({d} : Set G))
  clause_c : pCoreOf 2 M ≤ gammaD D

@[expose] def Prop95Alpha (p : ℕ) (M D L : Subgroup G) : Prop :=
  ∃ k : ℕ, 0 < k ∧ ∃ (hLM : L ≤ M)
    (e : ↥(barX p M L) ≃* ↥(alternatingGroup (Fin (k * p + 2))))
    (τ : Equiv.Perm (Fin (k * p + 2))), τ.IsSwap ∧
      Nat.card (inducedAutGroup (barX p M (gammaD D)) (barX p M L)) = 2 ∧
      ActsLike (barX p M (gammaD D)) (barX p M L) e
        (Subgroup.zpowers (MulAut.conjNormal (H := alternatingGroup (Fin (k * p + 2))) τ)) ∧
      ∀ V U : Subgroup G, IsNoncentralChiefFactor L (pCoreOf 2 L) V U →
        ChiefFactorIso L U V (e.toMonoidHom.comp (barMap p hLM))
          (fun σ x => altHeartAct (k * p + 2) (σ : Equiv.Perm (Fin (k * p + 2))) x)

@[expose] def Prop95BetaWith {ι : Type} [Fintype ι] [DecidableEq ι] (Q : (ι → ZMod 2) → ZMod 2)
    (p : ℕ) (M D L : Subgroup G) : Prop :=
  ∃ (hLM : L ≤ M) (e : ↥(barX p M L) ≃* ↥(StatedOmega Q)),
    Nat.card (inducedAutGroup (barX p M (gammaD D)) (barX p M L)) = 2 ∧
    ActsLikeTransvection Q (barX p M (gammaD D)) (barX p M L) e ∧
    ∀ V U : Subgroup G, IsNoncentralChiefFactor L (pCoreOf 2 L) V U →
      ChiefFactorIso L U V (e.toMonoidHom.comp (barMap p hLM))
        (fun g v => Matrix.mulVec ((g : GL ι (ZMod 2)) : Matrix ι ι (ZMod 2)) v)

@[expose] def Prop95Beta (p : ℕ) (M D L : Subgroup G) : Prop :=
  ∃ n : ℕ, 1 ≤ n ∧
    ((HasFixedPointFreeOrder true n p ∧
        Prop95BetaWith (StatedQuadPlus (n + 1) (ZMod 2)) p M D L) ∨
      (HasFixedPointFreeOrder false n p ∧
        Prop95BetaWith (StatedQuadMinus (n + 1) (ZMod 2) 1 1) p M D L))

@[expose] def Prop95Gamma (p : ℕ) (M D L : Subgroup G) : Prop :=
  p = 3 ∧ ∃ e : ↥(barX p M L) ≃* ↥(alternatingGroup (Fin 7)),
    Nat.card (inducedAutGroup (barX p M (gammaD D)) (barX p M L)) = 4 ∧
    ActsLikeRootFourGroup (barX p M (gammaD D)) (barX p M L) e ∧
    ∀ V U : Subgroup G, IsNoncentralChiefFactor L (pCoreOf 2 L) V U → Nat.card U = 16 * Nat.card V

@[expose] def Prop95Core : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (m p : ℕ), GLStanding G m p →
    ∀ M D : Subgroup G, Prop95Hyp p M D →
      gammaD D ⊓ GLAPPrimeCoreOf p M = pCoreOf 2 M ∧
        barX p M (gammaD D) ≤
          Subgroup.centralizer
            ((CFSG.Open.pCore p (↥M ⧸ GLAPPrimeCore p ↥M) : Subgroup (↥M ⧸ GLAPPrimeCore p ↥M)) :
              Set (↥M ⧸ GLAPPrimeCore p ↥M)) ∧
        ∀ L : Subgroup G, GLAPComponent p M L →
          barX p M (gammaD D) ≤
            Subgroup.normalizer ((barX p M L : Subgroup (↥M ⧸ GLAPPrimeCore p ↥M)) :
              Set (↥M ⧸ GLAPPrimeCore p ↥M))

@[expose] def Prop95 : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (m p : ℕ), GLStanding G m p →
    ∀ M D : Subgroup G, Prop95Hyp p M D →
      gammaD D ⊓ GLAPPrimeCoreOf p M = pCoreOf 2 M ∧
        barX p M (gammaD D) ≤
          Subgroup.centralizer
            ((CFSG.Open.pCore p (↥M ⧸ GLAPPrimeCore p ↥M) : Subgroup (↥M ⧸ GLAPPrimeCore p ↥M)) :
              Set (↥M ⧸ GLAPPrimeCore p ↥M)) ∧
        ∀ L : Subgroup G, GLAPComponent p M L →
          barX p M (gammaD D) ≤
              Subgroup.normalizer ((barX p M L : Subgroup (↥M ⧸ GLAPPrimeCore p ↥M)) :
                Set (↥M ⧸ GLAPPrimeCore p ↥M)) ∧
            (barX p M (gammaD D) ≤
                Subgroup.centralizer ((barX p M L : Subgroup (↥M ⧸ GLAPPrimeCore p ↥M)) :
                  Set (↥M ⧸ GLAPPrimeCore p ↥M)) ∨
              (IsGLBlock M L ∧
                (Prop95Alpha p M D L ∨ Prop95Beta p M D L ∨ Prop95Gamma p M D L)))

theorem prop95Core_of_prop95 (h : Prop95) : Prop95Core := by
  intro G _ _ m p hS M D hD
  obtain ⟨h1, h2, h3⟩ := h G m p hS M D hD
  exact ⟨h1, h2, fun L hL => (h3 L hL).1⟩

end CFSG.LocalAnalysis.GLTheoremB
