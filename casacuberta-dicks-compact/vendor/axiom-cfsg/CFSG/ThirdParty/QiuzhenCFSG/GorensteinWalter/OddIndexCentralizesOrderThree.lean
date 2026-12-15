/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/OddIndexCentralizesOrderThree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-! # Odd-index centralizers of normal order-three subgroups -/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- If `F` is a normal subgroup of order three in `D`, and an odd-index
subgroup `V ≤ D` centralizes `F`, then all of `D` centralizes `F`. -/
public theorem le_centralizer_of_card_three_normal_and_odd_centralizing_index
    {G : Type u} [Group G] [Finite G]
    (D V F : Subgroup G)
    (hFcard : Nat.card F = 3) (hFnormalD : IsNormalIn F D)
    (_hVleD : V ≤ D)
    (hVcentF : V ≤ Subgroup.centralizer (F : Set G))
    (hVindexOdd : Odd ((V.subgroupOf D).index)) :
    D ≤ Subgroup.centralizer (F : Set G) := by
  classical
  have hDnormF : D ≤ Subgroup.normalizer (F : Set G) := by
    rw [Subgroup.le_normalizer_iff]
    intro d hd f hf
    exact hFnormalD.2 d hd f hf
  let i : D →* Subgroup.normalizer (F : Set G) :=
    Subgroup.inclusion hDnormF
  let rho : D →* MulAut F := F.normalizerMonoidHom.comp i
  have hFcyc : IsCyclic F := isCyclic_of_prime_card hFcard
  let : IsCyclic F := hFcyc
  have hAutcard : Nat.card (MulAut F) = 2 := by
    rw [IsCyclic.card_mulAut, hFcard, Nat.totient_prime Nat.prime_three]
  let VD : Subgroup D := V.subgroupOf D
  have hVDleKer : VD ≤ rho.ker := by
    intro v hv
    have hvV : (v : G) ∈ V := Subgroup.mem_subgroupOf.mp hv
    let vN : Subgroup.normalizer (F : Set G) := ⟨v, hDnormF v.2⟩
    have hvker : vN ∈ F.normalizerMonoidHom.ker := by
      rw [Subgroup.normalizerMonoidHom_ker]
      exact Subgroup.mem_subgroupOf.mpr (hVcentF hvV)
    rw [MonoidHom.mem_ker]
    exact hvker
  have hrange_dvd_index : Nat.card rho.range ∣ VD.index := by
    rw [← Subgroup.index_ker rho]
    exact Subgroup.index_dvd_of_le hVDleKer
  have hrangeOdd : Odd (Nat.card rho.range) :=
    Odd.of_dvd_nat hVindexOdd hrange_dvd_index
  have hrangeDvdAut : Nat.card rho.range ∣ Nat.card (MulAut F) :=
    Subgroup.card_subgroup_dvd_card rho.range
  have hrangeCard : Nat.card rho.range = 1 := by
    rw [hAutcard] at hrangeDvdAut
    rcases (Nat.dvd_prime Nat.prime_two).mp hrangeDvdAut with h1 | h2
    · exact h1
    · rw [h2] at hrangeOdd
      norm_num at hrangeOdd
  have hrangeBot : rho.range = ⊥ :=
    (Subgroup.eq_bot_iff_card (H := rho.range)).mpr hrangeCard
  intro d hd
  let dD : D := ⟨d, hd⟩
  let dN : Subgroup.normalizer (F : Set G) := ⟨d, hDnormF hd⟩
  have hrho : rho dD = 1 := by
    have hmem : rho dD ∈ rho.range := ⟨dD, rfl⟩
    rw [hrangeBot] at hmem
    exact Subgroup.mem_bot.mp hmem
  have hdker : dN ∈ F.normalizerMonoidHom.ker := by
    rw [MonoidHom.mem_ker]
    exact hrho
  rw [Subgroup.normalizerMonoidHom_ker] at hdker
  exact hdker

end CFSG.GorensteinWalter
