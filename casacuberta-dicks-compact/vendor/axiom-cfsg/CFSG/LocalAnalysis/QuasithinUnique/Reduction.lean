/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/QuasithinUnique/Reduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.QuasithinDefs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.QuasithinUnique.Defs
public import CFSG.Open.FusionDefs
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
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

namespace CFSG.QuasithinUnique

open CFSG.Open

@[expose] def LocalSQTK (G : Type) [Group G] : Prop :=
  ∀ P : Subgroup G, pCoreOf 2 P ≠ ⊥ → CFSG.SectionRank.IsSQTKCat P

@[expose] def QTKECore (G : Type) [Group G] [Finite G] : Prop :=
  LocalSQTK G ∧ CFSG.Assembly.Quasithin.quasithinEvenCharacteristic G ∧ CFSG.Assembly.evenRank G ≤ 2

structure UniqueSetting (G : Type) [Group G] [Finite G] (T M : Subgroup G) : Prop where
  simple : IsSimpleGroup G
  nonabelian : ∃ a b : G, a * b ≠ b * a
  qtke : QTKECore G
  sylow : IsSylowTwoOf T ⊤
  maxLocal : CFSG.Assembly.Quasithin.quasithinIsMaxTwoLocal M
  le : T ≤ M
  unique : ∀ M' : Subgroup G, CFSG.Assembly.Quasithin.quasithinIsMaxTwoLocal M' → T ≤ M' → M' = M

@[expose] def BenderBranch : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (T M : Subgroup G), UniqueSetting G T M →
    (∀ D : Subgroup G, ¬ IsEscaping M D) → fusionIsBenderGroup G

@[expose] def ConstrainedBranch : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (T M : Subgroup G), UniqueSetting G T M →
    ¬ fusionIsBenderGroup G → ∀ H : Subgroup G, IsGamma0 M H → CharTwo H → UniqueSmallModel G

@[expose] def UnconstrainedBranch : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (T M : Subgroup G), UniqueSetting G T M →
    ¬ fusionIsBenderGroup G → ¬ UniqueSmallModel G →
    (∃ D : Subgroup G, IsEscaping M D) → (∀ H : Subgroup G, IsGamma0 M H → ¬ CharTwo H) → False

theorem theorem_2_1_1_of_branches (hB : BenderBranch) (hC : ConstrainedBranch)
    (hU : UnconstrainedBranch) {G : Type} [Group G] [Finite G] {T M : Subgroup G}
    (h : UniqueSetting G T M) : fusionIsBenderGroup G ∨ UniqueSmallModel G := by
  by_cases hbender : fusionIsBenderGroup G
  · exact Or.inl hbender
  by_cases hsmall : UniqueSmallModel G
  · exact Or.inr hsmall
  by_cases hδ : ∃ D : Subgroup G, IsEscaping M D
  · by_cases hΓ : ∃ H : Subgroup G, IsGamma0 M H ∧ CharTwo H
    · obtain ⟨H, hH, hc⟩ := hΓ
      exact Or.inr (hC G T M h hbender H hH hc)
    · exact (hU G T M h hbender hsmall hδ fun H hH hc => hΓ ⟨H, hH, hc⟩).elim
  · exact Or.inl (hB G T M h fun D hD => hδ ⟨D, hD⟩)

end CFSG.QuasithinUnique
