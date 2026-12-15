/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/SignalizerSize.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.HallTransport
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeCompatibility
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeFunctor
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeValues
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerSpectrum
public import CFSG.Open.Catalog
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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
public import Mathlib.Algebra.Ring.Subring.Basic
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

open CFSG.Open

namespace CFSG.RankThreeEvenClassification.Helpers

universe u v

theorem signalizerSpectrum_finite {G : Type u} [Group G] [Finite G]
    (actor : Subgroup G) (signalizer : G → Subgroup G) :
    (signalizerSpectrum actor signalizer).Finite := by
  apply (Set.finite_Iic (Nat.card G)).subset
  rintro prime ⟨_, element, _, _, hdiv⟩
  exact Nat.le_of_dvd Nat.card_pos (hdiv.trans (Subgroup.card_subgroup_dvd_card (signalizer element)))

theorem subgroup_card_map_of_injOn {G : Type u} {H : Type v} [Group G] [Group H]
    (subgroup : Subgroup G) (homomorphism : G →* H)
    (hinjective : Set.InjOn homomorphism (subgroup : Set G)) :
    Nat.card (subgroup.map homomorphism) = Nat.card subgroup := by
  let restricted : subgroup → subgroup.map homomorphism :=
    fun element => ⟨homomorphism element, Subgroup.mem_map_of_mem homomorphism element.property⟩
  have hbijective : Function.Bijective restricted := by
    constructor
    · intro first second heq
      apply Subtype.ext
      exact hinjective first.property second.property (congrArg Subtype.val heq)
    · intro element
      obtain ⟨preimage, hpreimage, heq⟩ := Subgroup.mem_map.mp element.property
      exact ⟨⟨preimage, hpreimage⟩, Subtype.ext heq⟩
  exact (Nat.card_congr (Equiv.ofBijective restricted hbijective)).symm

theorem subgroup_map_commutative {G : Type u} {H : Type v} [Group G] [Group H]
    (subgroup : Subgroup G) (homomorphism : G →* H) (hcomm : IsMulCommutative subgroup) :
    IsMulCommutative (subgroup.map homomorphism) := by
  apply isMulCommutative_iff.mpr
  intro first second
  obtain ⟨firstPreimage, hfirstPreimage, hfirstEq⟩ := Subgroup.mem_map.mp first.property
  obtain ⟨secondPreimage, hsecondPreimage, hsecondEq⟩ := Subgroup.mem_map.mp second.property
  apply Subtype.ext
  change (first : H) * second = (second : H) * first
  rw [← hfirstEq, ← hsecondEq, ← map_mul, ← map_mul]
  apply congrArg homomorphism
  exact congrArg (fun element : subgroup => (element : G))
    (isMulCommutative_iff.mp hcomm ⟨firstPreimage, hfirstPreimage⟩ ⟨secondPreimage, hsecondPreimage⟩)

theorem subgroup_map_prime_power {G : Type u} {H : Type v} [Group G] [Group H]
    (subgroup : Subgroup G) (homomorphism : G →* H) (prime : ℕ)
    (hpower : ∀ member : subgroup, member ^ prime = 1) :
    ∀ member : subgroup.map homomorphism, member ^ prime = 1 := by
  intro member
  obtain ⟨preimage, hpreimage, heq⟩ := Subgroup.mem_map.mp member.property
  apply Subtype.ext
  change (member : H) ^ prime = 1
  rw [← heq, ← map_pow]
  have hone : preimage ^ prime = 1 := congrArg (fun element : subgroup => (element : G))
    (hpower ⟨preimage, hpreimage⟩)
  rw [hone, map_one]

theorem prime_deleted_signalizerSpectrum_ncard_lt {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor : Subgroup G) (signalizer : G → Subgroup G)
    (hpgroup : IsPGroup prime actor) (hsignalizer : IsSolvableSignalizerFunctor prime actor signalizer)
    (deleted : ℕ) (hdeleted : deleted ∈ signalizerSpectrum actor signalizer) :
    (signalizerSpectrum actor
      (primeSetSignalizer (signalizerSpectrum actor signalizer \ {deleted}) actor signalizer)).ncard <
      (signalizerSpectrum actor signalizer).ncard := by
  apply Set.ncard_lt_ncard _ (signalizerSpectrum_finite actor signalizer)
  apply Set.ssubset_iff_subset_ne.mpr
  have hsubset := signalizerSpectrum_primeSetSignalizer_subset prime hprime
    (signalizerSpectrum actor signalizer \ {deleted}) actor signalizer hpgroup hsignalizer
  refine ⟨hsubset.trans Set.inter_subset_right, ?_⟩
  intro heq
  have hmem := heq.symm ▸ hdeleted
  exact (hsubset hmem).1.2 rfl

end CFSG.RankThreeEvenClassification.Helpers
