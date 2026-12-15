/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Defs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.Walter.Defs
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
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
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Walter.W67

open scoped MatrixGroups

structure Hyp (G : Type) [Group G] [Finite G] where
  p : ℕ
  f : ℕ
  [fact_prime : Fact p.Prime]
  p_ne_two : p ≠ 2
  f_pos : 0 < f
  abelian_sylow : HasAbelianSylowTwo G
  card_sylow : ∀ P : Sylow 2 G, Nat.card P = 8
  J : G
  orderOf_J : orderOf J = 2
  K : Subgroup G
  le_centralizer : K ≤ Subgroup.centralizer ({J} : Set G)
  normal : (K.subgroupOf (Subgroup.centralizer ({J} : Set G))).Normal
  iso : K ≃* PSL(2, GaloisField p f)

attribute [instance] Hyp.fact_prime

variable {G : Type} [Group G] [Finite G]

@[expose] def Hyp.q (h : Hyp G) : ℕ := h.p ^ h.f

@[expose] def IsAlmostPSL2 {X : Type} [Group X] (M : Subgroup X) (p f : ℕ) [Fact p.Prime] :
    Prop :=
  ∃ K : Subgroup X, K ≤ M ∧ (K.subgroupOf M).Normal ∧ M ⊓ Subgroup.centralizer (K : Set X) = ⊥ ∧
    Nonempty (K ≃* PSL(2, GaloisField p f))

@[expose] def Case1 (h : Hyp G) : Prop :=
  Subgroup.centralizer ({h.J} : Set G) ⊔ CFSG.pPrimeCore 2 G = ⊤ ∧
    (∃ M : Subgroup (G ⧸ CFSG.pPrimeCore 2 G), M.Normal ∧
      (QuotientGroup.mk h.J : G ⧸ CFSG.pPrimeCore 2 G) ∉ M ∧
      M ≤ Subgroup.centralizer ({(QuotientGroup.mk h.J : G ⧸ CFSG.pPrimeCore 2 G)} : Set _) ∧
      Subgroup.zpowers (QuotientGroup.mk h.J : G ⧸ CFSG.pPrimeCore 2 G) ⊔ M = ⊤ ∧
      IsAlmostPSL2 M h.p h.f) ∧
    (h.q % 8 = 3 ∨ h.q % 8 = 5)

@[expose] def Case2 (h : Hyp G) : Prop :=
  ∃ L : Subgroup G, L.Normal ∧ Odd L.index ∧
    (∃ g : G, Subgroup.zpowers g ⊔ (L ⊔ Subgroup.centralizer (L : Set G)) = ⊤) ∧
    (∃ K' : Subgroup G, K' ≤ L ⊓ Subgroup.centralizer ({h.J} : Set G) ∧ h.J ∉ K' ∧
      L ⊓ Subgroup.centralizer ({h.J} : Set G) = Subgroup.zpowers h.J ⊔ K' ∧
      Nonempty (K' ≃* PSL(2, GaloisField h.p h.f))) ∧
    (h.q % 8 = 3 ∨ h.q % 8 = 5)

@[expose] def Theorem : Prop := ∀ (G : Type) [Group G] [Finite G] (h : Hyp G), Case1 h ∨ Case2 h

end CFSG.Walter.W67
