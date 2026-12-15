/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/QuasithinUnique/Constrained/Setting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.QuasithinUnique.Defs
public import CFSG.LocalAnalysis.QuasithinUnique.PushingUp.Blocks
public import CFSG.LocalAnalysis.QuasithinUnique.Reduction
public import CFSG.Open.FusionDefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.Quasithin.Background.Basic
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

variable {G : Type*} [Group G]

@[expose] def conjJoin (S L : Subgroup G) : Subgroup G :=
  ⨆ s : S, L.map (MulAut.conj (s : G)).toMonoidHom

@[expose] def IsMinimalParabolic (S H : Subgroup G) : Prop :=
  IsSylowTwoOf S H ∧ ¬ H ≤ Subgroup.normalizer (S : Set G) ∧
    ∃ K : Subgroup G, S ≤ K ∧ K < H ∧ ∀ X : Subgroup G, S ≤ X → X < H → X ≤ K

structure ConstrainedSetting (G : Type) [Group G] [Finite G] (T M H S L : Subgroup G) :
    Prop where
  setting : UniqueSetting G T M
  notBender : ¬ fusionIsBenderGroup G
  notSmall : ¬ UniqueSmallModel G
  gamma0 : IsGamma0 M H
  charTwo : CharTwo H
  sylow : IsSylowTwoOf S H
  sylow_inf : IsSylowTwoOf S (H ⊓ M)
  le_T : S ≤ T
  center_le : T ⊓ Subgroup.centralizer (T : Set G) ≤ S
  ne_T : S ≠ T
  witness : IsWitnessPair M S H
  block : IsChi0Block H L
  not_le : ¬ L ≤ M
  thompson : ⁅L, CFSG.Quasithin.thompsonJ S⁆ = L
  eq_join : H = conjJoin S L ⊔ S
  blocks : conjJoin S L = L ∨
    ∃ t ∈ S, L.map (MulAut.conj t).toMonoidHom ≠ L ∧
      conjJoin S L = L ⊔ L.map (MulAut.conj t).toMonoidHom ∧
      ⁅L, L.map (MulAut.conj t).toMonoidHom⁆ = ⊥
  minParabolic : IsMinimalParabolic S H
  maxInf : ∀ X : Subgroup G, S ≤ X → X < H → X ≤ M

@[expose] def ConstrainedSetup : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (T M H : Subgroup G), UniqueSetting G T M →
    ¬ fusionIsBenderGroup G → ¬ UniqueSmallModel G → IsGamma0 M H → CharTwo H →
    ∃ T' H' S L : Subgroup G, ConstrainedSetting G T' M H' S L

@[expose] def Lin2BlockExcluded : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (T M H S L : Subgroup G), ConstrainedSetting G T M H S L →
    ∀ n : ℕ, 1 < n → ¬ IsLin2Type L n

@[expose] def A5BlockExcluded : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (T M H S L : Subgroup G), ConstrainedSetting G T M H S L →
    ¬ IsAltType L 5

@[expose] def SingleA3Excluded : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (T M H S L : Subgroup G), ConstrainedSetting G T M H S L →
    IsAltType L 3 → conjJoin S L = L → False

@[expose] def DoubleA3Excluded : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (T M H S L : Subgroup G), ConstrainedSetting G T M H S L →
    IsAltType L 3 → conjJoin S L ≠ L → False

theorem constrainedBranch_of_parts (hsetup : ConstrainedSetup) (hlin : Lin2BlockExcluded)
    (ha5 : A5BlockExcluded) (ha3 : SingleA3Excluded) (ha33 : DoubleA3Excluded) :
    ConstrainedBranch := by
  intro G _ _ T M hset hnb H hH hc
  by_contra hns
  obtain ⟨T', H', S, L, hcs⟩ := hsetup G T M H hset hnb hns hH hc
  rcases hcs.block.2 with ⟨n, hn, hlin2⟩ | h3 | h5
  · exact hlin G T' M H' S L hcs n hn hlin2
  · by_cases hj : conjJoin S L = L
    · exact ha3 G T' M H' S L hcs h3 hj
    · exact ha33 G T' M H' S L hcs h3 hj
  · exact ha5 G T' M H' S L hcs h5

end CFSG.QuasithinUnique
