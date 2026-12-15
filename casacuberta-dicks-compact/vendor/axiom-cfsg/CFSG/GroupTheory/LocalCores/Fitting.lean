/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/LocalCores/Fitting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.GroupTheory.LocalCores.PrimeSetCore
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

public section

namespace CFSG.LocalCores

open Subgroup
open scoped commutatorElement

variable {G : Type*} [Group G]

theorem fitting_characteristic :
    (fittingSubgroup G).Characteristic ∧ (fittingSubgroup G).Normal ∧
      ∀ N : Subgroup G, N.Normal → Group.IsNilpotent N → N ≤ fittingSubgroup G :=
  ⟨fittingSubgroup_characteristic, fittingSubgroup_normal, fun _ hN hnil => le_sSup ⟨hN, hnil⟩⟩

theorem pCore_commute_of_mem_primeFactors :
    Pairwise fun p q : (Nat.card G).primeFactors =>
      ∀ x y : G, x ∈ pCore (p : ℕ) G → y ∈ pCore (q : ℕ) G → Commute x y := by
  intro p q hpq x y hx hy
  have hne : (p : ℕ) ≠ q := fun h => hpq (Subtype.ext h)
  have hcomm := (distinct_prime_cores_commute (G := G) (Nat.prime_of_mem_primeFactors p.2)
    (Nat.prime_of_mem_primeFactors q.2) hne).2
  have hmem : ⁅x, y⁆ ∈ ⁅pCore (p : ℕ) G, pCore (q : ℕ) G⁆ :=
    Subgroup.commutator_mem_commutator hx hy
  rw [hcomm, Subgroup.mem_bot, commutatorElement_eq_one_iff_mul_comm] at hmem
  exact hmem

theorem fittingSubgroup_eq_iSup_pCore [Finite G] :
    fittingSubgroup G = ⨆ p : (Nat.card G).primeFactors, pCore (p : ℕ) G := by
  rw [fitting_eq_sup_pCore]
  apply le_antisymm
  · exact iSup_le fun p => le_iSup_of_le p.1 le_rfl
  · exact iSup_le fun p => le_iSup_of_le ⟨p, Finset.mem_attach _ _⟩ le_rfl

theorem fitting_product_prime_cores [Finite G] :
    ∃ e : ((p : (Nat.card G).primeFactors) → pCore (p : ℕ) G) ≃* fittingSubgroup G,
      ∀ (p : (Nat.card G).primeFactors) (x : (q : (Nat.card G).primeFactors) → pCore (q : ℕ) G),
        (∀ q, q ≠ p → x q = 1) → (e x : G) = x p := by
  classical
  let H : (Nat.card G).primeFactors → Subgroup G := fun p => pCore (p : ℕ) G
  have hcomm : Pairwise fun p q => ∀ x y : G, x ∈ H p → y ∈ H q → Commute x y :=
    pCore_commute_of_mem_primeFactors
  have : ∀ p, Fintype (H p) := fun p => Fintype.ofFinite _
  have hcoprime : Pairwise fun p q => Nat.Coprime (Fintype.card (H p)) (Fintype.card (H q)) := by
    intro p q hpq
    have : Fact (p : ℕ).Prime := ⟨Nat.prime_of_mem_primeFactors p.2⟩
    have : Fact (q : ℕ).Prime := ⟨Nat.prime_of_mem_primeFactors q.2⟩
    rw [Fintype.card_eq_nat_card, Fintype.card_eq_nat_card]
    exact IsPGroup.coprime_card_of_ne _ _ (fun h => hpq (Subtype.ext h)) _ _ pCore_isPGroup
      pCore_isPGroup
  have hind : iSupIndep H := Subgroup.independent_of_coprime_order hcomm hcoprime
  let ϕ := Subgroup.noncommPiCoprod hcomm
  have hrange : ϕ.range = fittingSubgroup G := by
    rw [Subgroup.noncommPiCoprod_range, fittingSubgroup_eq_iSup_pCore]
  have hmem : ∀ x, ϕ x ∈ fittingSubgroup G := fun x => hrange ▸ ⟨x, rfl⟩
  let ϕ' := ϕ.codRestrict (fittingSubgroup G) hmem
  have hinj : Function.Injective ϕ' := fun x y h =>
    Subgroup.injective_noncommPiCoprod_of_iSupIndep hind (congrArg Subtype.val h)
  have hsurj : Function.Surjective ϕ' := by
    rintro ⟨y, hy⟩
    rw [← hrange] at hy
    obtain ⟨x, rfl⟩ := hy
    exact ⟨x, rfl⟩
  refine ⟨MulEquiv.ofBijective ϕ' ⟨hinj, hsurj⟩, fun p x hx => ?_⟩
  have hx' : x = Pi.mulSingle p (x p) := by
    funext q
    by_cases hq : q = p
    · subst hq
      simp
    · rw [hx q hq, Pi.mulSingle_eq_of_ne hq]
  change ϕ x = x p
  rw [hx']
  simp only [ϕ, Subgroup.noncommPiCoprod_mulSingle, Pi.mulSingle_eq_same]

theorem fitting_nilpotent [Finite G] :
    Group.IsNilpotent (fittingSubgroup G) ∧ (fittingSubgroup G).Normal ∧
      (∀ N : Subgroup G, N.Normal → Group.IsNilpotent N → N ≤ fittingSubgroup G) ∧
      ∀ M : Subgroup G, M.Normal → Group.IsNilpotent M →
        (∀ N : Subgroup G, N.Normal → Group.IsNilpotent N → N ≤ M) → M = fittingSubgroup G :=
  ⟨fittingSubgroup_nilpotent, fittingSubgroup_normal, fitting_characteristic.2.2,
    fun _ hM hMnil hmax => le_antisymm (fitting_characteristic.2.2 _ hM hMnil)
      (hmax _ fittingSubgroup_normal fittingSubgroup_nilpotent)⟩

end CFSG.LocalCores
