/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/HyperplaneOrbitCountContradiction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.PGroupFixedPointCongruence
public import CFSG.FeitThompson.Local.AbelianPlaneCentralizerNoncentralOrbit
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.FittingModuleHyperplaneDecomposition
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeCentralizerComplementNoncentral
public import CFSG.FeitThompson.Local.PrimeCentralizerTransitiveHyperplanes
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SinglePrimeOrbitFixedLine
public import CFSG.FeitThompson.Local.TwoQuadraticElementsPrimePowerAutomorphisms
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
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
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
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
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise MulAction

universe u

variable {G : Type u} [Group G] {p q : ℕ}

def conjInvariantSubMulAction {A' : Subgroup (ConjAct G)} {S : Set (Subgroup G)}
    (h : ∀ a ∈ A', ∀ W ∈ S, a • W ∈ S) : SubMulAction ↥A' (Subgroup G) where
  carrier := S
  smul_mem' c _ hW := h c c.2 _ hW

@[simp] theorem mem_conjInvariantSubMulAction {A' : Subgroup (ConjAct G)} {S : Set (Subgroup G)}
    (h : ∀ a ∈ A', ∀ W ∈ S, a • W ∈ S) {W : Subgroup G} :
    W ∈ conjInvariantSubMulAction h ↔ W ∈ S := Iff.rfl

theorem natCard_conjInvariantSubMulAction {A' : Subgroup (ConjAct G)} {S : Set (Subgroup G)}
    (h : ∀ a ∈ A', ∀ W ∈ S, a • W ∈ S) :
    Nat.card ↥(conjInvariantSubMulAction h) = S.ncard := Nat.card_coe_set_eq S

namespace IsTransitiveHyperplaneSetup

variable [Finite G] {d : ℕ} {H R R0 V K U N P : Subgroup G}
  (hc : IsTransitiveHyperplaneSetup p q d H R R0 V K U N P)

include hc

theorem ncard_eq_natCard_R0 : (hyperplaneFixedSubgroups q V K).ncard = Nat.card ↥R0 := by
  rcases hc.ncard_eq_or with h | h
  · exact h
  · exfalso
    obtain ⟨k, hk⟩ := hc.reduced.admissible.odd_card_subgroup R0
    obtain ⟨m, hm⟩ := h ▸ hc.odd_ncard
    omega

theorem not_dvd_natCard_R0 : ¬ p ∣ Nat.card ↥R0 := by
  have hPH : P ≤ H := hc.reduced.P_le_N.trans (hc.reduced.N_eq ▸ inf_le_right)
  have hcardP := hc.reduced.card_P
  have ha : (Nat.card ↥N).factorization p ≠ 0 := by
    intro h0
    rw [h0, pow_zero] at hcardP
    exact hc.reduced.P_ne_bot (Subgroup.card_eq_one.1 hcardP)
  have hpH : p ∣ Nat.card ↥H := (hcardP ▸ dvd_pow_self p ha).trans (Subgroup.card_dvd_of_le hPH)
  intro hd
  have hd' : p ∣ Nat.card ↥R := hc.natCard_R ▸ hd
  have h1 : p ∣ 1 := hc.reduced.admissible.coprime ▸ Nat.dvd_gcd hpH hd'
  exact hc.prime_p.one_lt.ne' (Nat.dvd_one.1 h1)

theorem exists_mem_fixed_of_P : ∃ W ∈ hyperplaneFixedSubgroups q V K,
    ∀ g ∈ P, ConjAct.toConjAct g • W = W := by
  have := Fact.mk hc.prime_p
  set A' : Subgroup (ConjAct G) := P.map (ConjAct.toConjAct : G ≃* ConjAct G).toMonoidHom with hA'
  have hstable : ∀ a ∈ A', ∀ W ∈ hyperplaneFixedSubgroups q V K,
      a • W ∈ hyperplaneFixedSubgroups q V K := by
    rintro a ⟨g, hg, rfl⟩ W hW
    exact hc.smul_mem_hyperplaneFixedSubgroups (Subgroup.mem_sup_left hg) hW
  have hA'card : Nat.card ↥A' = p ^ (Nat.card ↥N).factorization p := by
    rw [hA', ← hc.reduced.card_P]
    exact (Nat.card_congr
      (P.equivMapOfInjective _ (ConjAct.toConjAct (G := G)).injective).toEquiv).symm
  obtain ⟨W, hWfix⟩ := nonempty_fixedPoints_of_not_dvd_natCard (P := ↥A')
    (X := ↥(conjInvariantSubMulAction hstable)) hA'card
    (by rw [natCard_conjInvariantSubMulAction, hc.ncard_eq_natCard_R0]; exact hc.not_dvd_natCard_R0)
  exact ⟨W, W.2, fun g hg =>
    congrArg Subtype.val (hWfix (⟨ConjAct.toConjAct g, ⟨g, hg, rfl⟩⟩ : ↥A'))⟩

end IsTransitiveHyperplaneSetup

theorem not_isTransitiveHyperplaneSetup [Finite G] {d : ℕ} {H R R0 V K U N P : Subgroup G} :
    ¬ IsTransitiveHyperplaneSetup p q d H R R0 V K U N P := by
  intro hc
  obtain ⟨W, hWmem, hWP⟩ := hc.exists_mem_fixed_of_P
  have : IsCyclic ↥W := hc.isCyclic_of_mem_hyperplaneFixedSubgroups hWmem
  have hKW : K ≤ normalizer (W : Set G) := hc.K_le_normalizer_of_mem hWmem
  have hPW : P ≤ normalizer (W : Set G) := fun g hg =>
    Subgroup.conjAct_pointwise_smul_iff.1 (hWP g hg)
  have hKcent : K ≤ centralizer (W : Set G) := by
    rw [hc.reduced.K_eq_commutator, Subgroup.commutator_le]
    intro k hk g hg
    exact commutatorElement_mem_centralizer_of_isCyclic (hKW hk) (hPW hg)
  refine ne_bot_of_mem_hyperplaneFixedSubgroups hWmem (le_bot_iff.1 ?_)
  rw [← hc.reduced.inf_V_centralizer_K]
  refine le_inf (le_of_mem_hyperplaneFixedSubgroups hWmem) fun x hx => ?_
  rw [mem_centralizer_iff]
  exact fun k hk => ((mem_centralizer_iff.1 (hKcent hk)) x hx).symm

end

end CFSG.FeitThompson
