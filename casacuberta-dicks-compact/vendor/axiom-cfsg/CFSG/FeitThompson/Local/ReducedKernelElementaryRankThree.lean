/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/ReducedKernelElementaryRankThree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalInFittingCenter
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.FixedOrderElementaryAbelianCover
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.OddRankTwoAutomorphismDerivedPrimePower
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeCentralizerAbelianCommutatorConjugates
import CFSG.FeitThompson.Local.RankTwoAutomorphismLinearQuotient
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TwoPrimeComplementFaithfulAction
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
import CFSG.FeitThompson.Representations.OddLinearGroupsDimTwoPrimeField
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.ZMod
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
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Finite.Defs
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
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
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

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup Matrix Pointwise

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

universe u

theorem isMulCommutative_GL_of_le_one {q e : ℕ} (he : e ≤ 1) :
    IsMulCommutative (GL (Fin e) (ZMod q)) := by
  interval_cases e
  · exact ⟨⟨fun a b => Units.ext (Subsingleton.elim _ _)⟩⟩
  · exact isMulCommutative_generalLinearGroup_one (ZMod q)

theorem isMulCommutative_subgroup_GL_of_le_two {q e : ℕ} (hq : q.Prime) (he : e ≤ 2)
    {S : Subgroup (GL (Fin e) (ZMod q))} (hodd : Odd (Nat.card S)) (hnd : ¬ q ∣ Nat.card S) :
    IsMulCommutative S := by
  rcases Nat.lt_or_ge e 2 with h | h
  · have := isMulCommutative_GL_of_le_one (q := q) (Nat.lt_succ_iff.1 h)
    infer_instance
  · have : e = 2 := le_antisymm he h
    subst this
    exact isMulCommutative_of_odd_of_not_dvd_prime_field hq hodd hnd

variable {G : Type u} [Group G] [Finite G]

namespace IsReducedPrimeCentralizerKernel

variable {p q : ℕ} {H R R0 V K U N P : Subgroup G}
  (hc : IsReducedPrimeCentralizerKernel p q H R R0 V K U N P)

include hc

theorem false_of_injective_of_mulEquiv_pi {W : Type*} [Group W]
    (σ : ↥(P ⊔ R) →* MulAut W) (hσ : Function.Injective σ)
    {e : ℕ} (he : e ≤ 2) (φ : W ≃* (Fin e → Multiplicative (ZMod q))) : False := by
  classical
  let ψ : W ≃* Multiplicative (Fin e → ZMod q) :=
    φ.trans (MulEquiv.piMultiplicative (fun _ : Fin e => ZMod q)).symm
  let ρ : ↥(P ⊔ R) →* GL (Fin e) (ZMod q) := (mulAutMulEquivGL W ψ).toMonoidHom.comp σ
  have hρ : Function.Injective ρ := (mulAutMulEquivGL W ψ).injective.comp hσ
  have hcard : Nat.card ρ.range = Nat.card ↥(P ⊔ R) :=
    (Nat.card_congr (MonoidHom.ofInjective hρ).toEquiv).symm
  have hcomm : IsMulCommutative ρ.range :=
    isMulCommutative_subgroup_GL_of_le_two hc.prime_q he
      (hcard ▸ hc.admissible.odd_card_subgroup (P ⊔ R))
      (hcard ▸ hc.not_dvd_natCard_sup)
  have hab : ∀ a b : ↥(P ⊔ R), (a : G) * b = (b : G) * a := by
    intro a b
    have h := hcomm.is_comm.comm (MonoidHom.ofInjective hρ a) (MonoidHom.ofInjective hρ b)
    have h2 : a * b = b * a := (MonoidHom.ofInjective hρ).injective (by rw [map_mul, map_mul, h])
    exact congrArg Subtype.val h2
  refine hc.P_ne_bot ?_
  rw [hc.P_eq_commutator, Subgroup.commutator_eq_bot_iff_le_centralizer]
  intro x hx
  exact Subgroup.mem_centralizer_iff.2 fun y hy =>
    hab ⟨y, (le_sup_right : R ≤ P ⊔ R) hy⟩ ⟨x, (le_sup_left : P ≤ P ⊔ R) hx⟩

theorem index_center_dvd_sq : (Subgroup.center ↥K).index ∣ q ^ 2 := by
  obtain ⟨x, hxP, hne⟩ := hc.exists_conj_ne
  have hle : ((⁅K, R⁆ : Subgroup G) ⊓ (MulAut.conj x⁻¹ • (⁅K, R⁆ : Subgroup G) : Subgroup G)
      : Subgroup G).subgroupOf K ≤ Subgroup.center ↥K := by
    have h := hc.inf_conj_le_center hxP hne
    intro y hy
    have hy' : (y : G) ∈ K ⊓ centralizer (K : Set G) := h (Subgroup.mem_subgroupOf.1 hy)
    rw [← map_center_subtype_eq_inf_centralizer K] at hy'
    obtain ⟨z, hz, hzy⟩ := hy'
    exact (Subtype.ext hzy : z = y) ▸ hz
  exact (Subgroup.index_dvd_of_le hle).trans (dvd_of_eq (hc.index_inf_conj hxP hne))

theorem isMulCommutative_K : IsMulCommutative ↥K := by
  by_contra hnc
  rcases hc.elementaryAbelian_or_special with ⟨d, -, ⟨f⟩⟩ | ⟨hZ, hC⟩
  · exact hnc (IsMulCommutative.of_comm fun a b =>
      f.injective (by simpa using mul_comm (f a) (f b)))
  · have hZΦ : (frattini ↥K).index ∣ q ^ 2 := by
      rw [← hZ.trans hC]; exact hc.index_center_dvd_sq
    obtain ⟨e, hecard, ⟨φ⟩⟩ := hc.exists_mulEquiv_quotient_frattini
    have hdvd : q ^ e ∣ q ^ 2 := by
      rw [← hecard, ← Subgroup.index_eq_card]; exact hZΦ
    exact hc.false_of_injective_of_mulEquiv_pi (frattiniQuotientAction hc.action)
      hc.injective_frattiniQuotientAction
      ((Nat.pow_dvd_pow_iff_le_right hc.prime_q.one_lt).1 hdvd) φ

theorem isElementaryAbelian_K : IsElementaryAbelian q K :=
  isElementaryAbelian_iff.2 ⟨hc.isMulCommutative_K, fun _ hx => hc.pow_eq_one hx⟩

theorem exists_natCard_eq_pow_mulEquiv_pi : ∃ d, Nat.card ↥K = q ^ d ∧
    Nonempty (↥K ≃* (Fin d → Multiplicative (ZMod q))) := by
  have := Fact.mk hc.prime_q
  obtain ⟨d, hd⟩ := hc.isPGroup_K.exists_card_eq
  have := hc.isMulCommutative_K
  let _ : CommGroup ↥K := IsMulCommutative.instCommGroup
  exact ⟨d, hd, nonempty_mulEquiv_pi_of_exponent hc.prime_q
    (fun x => Subtype.ext (by simpa using hc.pow_eq_one x.2)) hd⟩

theorem three_le_of_natCard_eq_pow {d : ℕ} (hd : Nat.card ↥K = q ^ d) : 3 ≤ d := by
  by_contra hlt
  obtain ⟨d', hd', ⟨φ⟩⟩ := hc.exists_natCard_eq_pow_mulEquiv_pi
  have : d' = d := Nat.pow_right_injective hc.prime_q.two_le (hd'.symm.trans hd)
  subst this
  exact hc.false_of_injective_of_mulEquiv_pi hc.action hc.injective_action (by omega) φ

theorem three_le_elementaryAbelianPRank_K : 3 ≤ elementaryAbelianPRank q ↥K := by
  obtain ⟨d, hd, -⟩ := hc.exists_natCard_eq_pow_mulEquiv_pi
  exact le_trans (hc.three_le_of_natCard_eq_pow hd)
    (hc.isElementaryAbelian_K.le_elementaryAbelianPRank hc.prime_q hd le_rfl)

theorem primeCentralizerElementaryKernel :
    IsElementaryAbelian q K ∧ ∃ d, 3 ≤ d ∧ Nat.card ↥K = q ^ d ∧
      Nonempty (↥K ≃* (Fin d → Multiplicative (ZMod q))) := by
  obtain ⟨d, hd, hφ⟩ := hc.exists_natCard_eq_pow_mulEquiv_pi
  exact ⟨hc.isElementaryAbelian_K, d, hc.three_le_of_natCard_eq_pow hd, hd, hφ⟩

end IsReducedPrimeCentralizerKernel

end CFSG.FeitThompson

end
