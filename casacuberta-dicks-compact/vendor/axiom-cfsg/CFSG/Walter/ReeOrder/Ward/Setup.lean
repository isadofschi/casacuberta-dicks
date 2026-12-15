/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/Ward/Setup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.Walter.ReeOrder.Ward.LTable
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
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
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.Walter.Ward

structure WardSetup (G : Type) [Group G] [Fintype G] (L : Type) [Group L] [Fintype L] (q : ℕ)
    (e : ℤ) (IV : Bool := true) where
  W : WardL L q e
  q_ge : 27 ≤ q
  q_pow : ∃ p f : ℕ, p.Prime ∧ q = p ^ f
  J : G
  J_mul : J * J = 1
  J_ne : J ≠ 1
  κ : L →* G
  κ_inj : Function.Injective κ
  κ_comm : ∀ y, κ y * J = J * κ y
  J_not_mem : ∀ y, κ y ≠ J
  centralizer : ∀ g : G, g * J = J * g → ∃ y, g = κ y ∨ g = J * κ y
  involution_conj : ∀ x : G, orderOf x = 2 → IsConj x J
  normalizer : IV = true → ∀ r ∈ W.Ro, r ≠ 1 → ∀ b : G,
    b⁻¹ * κ r * b ∈ Subgroup.zpowers (κ r) → b * J = J * b
  A : G
  orderOf_A : orderOf A = 3
  A_J : A⁻¹ * J * A = κ W.J'
  A_J' : A⁻¹ * κ W.J' * A = J * κ W.J'
  A_So : ∀ ρ ∈ W.So, ∃ ρ' ∈ W.So, A⁻¹ * κ ρ * A = κ ρ'
  A_not_comm : ∃ ρ ∈ W.So, A * κ ρ ≠ κ ρ * A

namespace WardSetup

variable {G : Type} [Group G] [Fintype G] {L : Type} [Group L] [Fintype L] {q : ℕ} {e : ℤ}
  {IV : Bool} (S : WardSetup G L q e IV)

theorem J_inv : S.J⁻¹ = S.J := inv_eq_of_mul_eq_one_right S.J_mul

theorem orderOf_J : orderOf S.J = 2 :=
  orderOf_eq_prime (by rw [sq, S.J_mul]) S.J_ne

theorem κ_comm' (y : L) : S.J * S.κ y = S.κ y * S.J := (S.κ_comm y).symm

theorem J_mul_ne (y z : L) : S.J * S.κ y ≠ S.κ z := by
  intro h
  apply S.J_not_mem (z * y⁻¹)
  rw [map_mul, map_inv, ← h, mul_assoc, mul_inv_cancel, mul_one]

theorem κ_eq_iff (y z : L) : S.κ y = S.κ z ↔ y = z := S.κ_inj.eq_iff

theorem J_κ_eq_iff (y z : L) : S.J * S.κ y = S.J * S.κ z ↔ y = z := by
  rw [mul_right_inj, S.κ_eq_iff]

theorem κ_mem_centralizer (y : L) : S.κ y ∈ Subgroup.centralizer ({S.J} : Set G) := by
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  exact S.κ_comm y

theorem J_mem_centralizer : S.J ∈ Subgroup.centralizer ({S.J} : Set G) := by
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]

theorem mem_centralizer_iff (g : G) :
    g ∈ Subgroup.centralizer ({S.J} : Set G) ↔ ∃ y, g = S.κ y ∨ g = S.J * S.κ y := by
  constructor
  · intro hg
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hg
    exact S.centralizer g hg
  · rintro ⟨y, rfl | rfl⟩
    · exact S.κ_mem_centralizer y
    · exact Subgroup.mul_mem _ S.J_mem_centralizer (S.κ_mem_centralizer y)

theorem odd_mem_κ {g : G} (hg : g * S.J = S.J * g) (hodd : Odd (orderOf g)) :
    ∃ y, g = S.κ y := by
  obtain ⟨y, rfl | rfl⟩ := S.centralizer g hg
  · exact ⟨y, rfl⟩
  · exfalso
    obtain ⟨k, hk⟩ := hodd
    have hpow : (S.J * S.κ y) ^ (2 * k + 1) = 1 := by rw [← hk, pow_orderOf_eq_one]
    have hcomm : Commute S.J (S.κ y) := S.κ_comm' y
    rw [hcomm.mul_pow, pow_succ, pow_mul, sq, S.J_mul, one_pow, one_mul] at hpow
    have h2 : S.J * S.κ (y ^ (2 * k + 1)) = 1 := by
      rw [map_pow]
      exact hpow
    apply S.J_mul_ne (y ^ (2 * k + 1)) 1
    rw [h2, map_one]

end WardSetup

end CFSG.Walter.Ward
