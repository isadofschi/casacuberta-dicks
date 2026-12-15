/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/Extras.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Universal.RootData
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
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
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic

public section

namespace CFSG.LieType.Steinberg

open CFSG.LieType.Universal CFSG.LieType.CurtisTits
open scoped commutatorElement

variable {K : Type*} [Group K]

@[expose] def ProdInjectiveFor {ι : Type*} (X : (ι → ℤ) → Subgroup K) (L : List (ι → ℤ)) :
    Prop :=
  ∀ f g : (ι → ℤ) → K, (∀ γ ∈ L, f γ ∈ X γ) → (∀ γ ∈ L, g γ ∈ X γ) →
    (L.map f).prod = (L.map g).prod → ∀ γ ∈ L, f γ = g γ

structure SteinbergExtras (D : UniversalRootDatum K) (n : Fin D.rank → K)
    (H : Fin D.rank → Subgroup K) : Prop where
  ne_bot : ∀ γ ∈ D.roots, D.rootGroup γ ≠ ⊥
  two_smul_le : ∀ γ ∈ D.roots, 2 • γ ∈ D.roots → D.rootGroup (2 • γ) ≤ D.rootGroup γ
  commutator_mem : ∀ γ ∈ D.roots, ∀ δ ∈ D.roots, LinIndepPair γ δ →
    ∀ x ∈ D.rootGroup γ, ∀ y ∈ D.rootGroup δ,
      ⁅x, y⁆ ∈ ⨆ ε ∈ openCone D.roots γ δ, D.rootGroup ε
  prodInjective_pos : ∀ L : List (Fin D.rank → ℤ), L.Nodup →
    (∀ γ, γ ∈ L ↔ γ ∈ D.roots ∧ 0 < ht γ ∧ ∀ δ ∈ D.roots, γ ≠ 2 • δ) →
    L.Pairwise (fun γ δ => ht γ ≤ ht δ) → ProdInjectiveFor D.rootGroup L
  prodInjective_neg : ∀ L : List (Fin D.rank → ℤ), L.Nodup →
    (∀ γ, γ ∈ L ↔ γ ∈ D.roots ∧ ht γ < 0 ∧ ∀ δ ∈ D.roots, γ ≠ 2 • δ) →
    L.Pairwise (fun γ δ => ht δ ≤ ht γ) → ProdInjectiveFor D.rootGroup L
  posPart_inf_negPart : (⨆ γ ∈ {γ | γ ∈ D.roots ∧ 0 < ht γ}, D.rootGroup γ) ⊓
    (⨆ γ ∈ {γ | γ ∈ D.roots ∧ ht γ < 0}, D.rootGroup γ) = ⊥
  rankOne_bruhat : ∀ i, ∀ g ∈ rankOne D.rootGroup i,
    (∃ h ∈ H i, ∃ u ∈ D.rootGroup (Pi.single i 1), g = h * u) ∨
      ∃ u ∈ D.rootGroup (Pi.single i 1), ∃ h ∈ H i, ∃ v ∈ D.rootGroup (Pi.single i 1),
        g = u * n i * h * v
  eq_one_of_mem_normalizer : ∀ i, ∀ u ∈ D.rootGroup (Pi.single i 1),
    u ∈ Subgroup.normalizer (D.rootGroup (-Pi.single i 1) : Set K) → u = 1
  torus_commute : ∀ i j, ∀ h ∈ H i, ∀ h' ∈ H j, Commute h h'
  torus_iSupIndep : iSupIndep H
  torus_inf_posPart : (⨆ i, H i) ⊓ (⨆ γ ∈ {γ | γ ∈ D.roots ∧ 0 < ht γ}, D.rootGroup γ) = ⊥

end CFSG.LieType.Steinberg
