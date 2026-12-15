/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/Ward/Special.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.SmallDefect.Exceptional
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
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
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.Walter.Ward

open CFSG.SmallDefect CFSG.BlockSectionOrthogonality.Helpers

theorem mem_zpowers_of_orderOf_eq' {α : Type*} [Group α] [Fintype α] [IsCyclic α] {x y : α}
    (h : orderOf x = orderOf y) : y ∈ Subgroup.zpowers x := by
  by_contra hy
  have hd0 : 0 < orderOf x := orderOf_pos x
  have hle := IsCyclic.card_pow_eq_one_le (α := α) hd0
  have hsub : insert y (Subgroup.zpowers x : Set α).toFinset ⊆
      Finset.univ.filter (fun a : α => a ^ orderOf x = 1) := by
    intro a ha
    simp only [Finset.mem_insert, Set.mem_toFinset, SetLike.mem_coe] at ha
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    rcases ha with rfl | ⟨k, rfl⟩
    · rw [h]; exact pow_orderOf_eq_one a
    · simp only
      rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, pow_orderOf_eq_one,
        one_zpow]
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem (by simpa using hy), Set.toFinset_card] at hcard
  have : Fintype.card (Subgroup.zpowers x) = orderOf x := Fintype.card_zpowers
  have h2 : Fintype.card ↑(Subgroup.zpowers x : Set α) = Fintype.card (Subgroup.zpowers x) := rfl
  omega

namespace WardSetup

variable {G : Type} [Group G] [Fintype G] {L : Type} [Group L] [Fintype L] {q : ℕ} {e : ℤ}
  {IV : Bool} (S : WardSetup G L q e IV)

theorem Ro_odd : Odd (Nat.card S.W.Ro) := by
  have h1 := S.W.Ro_card
  have h2 := S.W.q_mod
  rcases S.W.e_eq with rfl | rfl
  · have : (Nat.card S.W.Ro : ℤ) % 2 = 1 := by omega
    exact Nat.odd_iff.mpr (by exact_mod_cast this)
  · have : (Nat.card S.W.Ro : ℤ) % 2 = 1 := by omega
    exact Nat.odd_iff.mpr (by exact_mod_cast this)

theorem orderOf_Ro_odd {r : L} (hr : r ∈ S.W.Ro) : Odd (orderOf r) := by
  have hdvd : orderOf r ∣ Nat.card S.W.Ro := by
    rw [← Subgroup.orderOf_mk r hr]
    exact orderOf_dvd_natCard _
  exact Odd.of_dvd_nat S.Ro_odd hdvd

@[expose] def Kset : Set G :=
  {x | ∃ y : L, (∃ g : L, g⁻¹ * y * g ∈ S.W.Ro ∧ g⁻¹ * y * g ≠ 1) ∧
    (x = S.κ y ∨ x = S.J * S.κ y)}

theorem one_not_Kset : (1 : G) ∉ S.Kset := by
  rintro ⟨y, ⟨g, -, hg1⟩, h | h⟩
  · have hy : y = 1 := S.κ_inj (by rw [← h, map_one])
    exact hg1 (by rw [hy]; group)
  · exact S.J_mul_ne y 1 (by rw [← h, map_one])

theorem κ_eq_pow {x : G} {y : L} (hy : Odd (orderOf y)) (hx : x = S.κ y ∨ x = S.J * S.κ y) :
    x ^ (orderOf y + 1) = S.κ y := by
  rcases hx with rfl | rfl
  · rw [← map_pow, pow_succ, pow_orderOf_eq_one, one_mul]
  · exact S.pow_J_mul' hy

theorem Kset_special (S : WardSetup G L q e) :
    IsSpecialSet (Subgroup.centralizer ({S.J} : Set G)) S.Kset := by
  refine ⟨?_, ?_, ?_⟩
  · rintro x ⟨y, -, rfl | rfl⟩
    · exact S.κ_mem_centralizer y
    · exact Subgroup.mul_mem _ S.J_mem_centralizer (S.κ_mem_centralizer y)
  · rintro x ⟨y, ⟨g, hg, hg1⟩, hx⟩ h hh
    obtain ⟨w, rfl | rfl⟩ := (S.mem_centralizer_iff h).mp hh
    · refine ⟨w⁻¹ * y * w, ⟨w⁻¹ * g, ?_, ?_⟩, ?_⟩
      · rw [show (w⁻¹ * g)⁻¹ * (w⁻¹ * y * w) * (w⁻¹ * g) = g⁻¹ * y * g by group]
        exact hg
      · rw [show (w⁻¹ * g)⁻¹ * (w⁻¹ * y * w) * (w⁻¹ * g) = g⁻¹ * y * g by group]
        exact hg1
      · rcases hx with rfl | rfl
        · left
          rw [map_mul, map_mul, map_inv]
        · right
          rw [map_mul, map_mul, map_inv]
          calc (S.κ w)⁻¹ * (S.J * S.κ y) * S.κ w = S.J * ((S.κ w)⁻¹ * S.κ y * S.κ w) := by
                rw [← map_inv]
                calc S.κ w⁻¹ * (S.J * S.κ y) * S.κ w = (S.κ w⁻¹ * S.J) * S.κ y * S.κ w := by
                      group
                  _ = (S.J * S.κ w⁻¹) * S.κ y * S.κ w := by rw [S.κ_comm]
                  _ = S.J * (S.κ w⁻¹ * S.κ y * S.κ w) := by group
            _ = S.J * ((S.κ w)⁻¹ * S.κ y * S.κ w) := rfl
    · refine ⟨w⁻¹ * y * w, ⟨w⁻¹ * g, ?_, ?_⟩, ?_⟩
      · rw [show (w⁻¹ * g)⁻¹ * (w⁻¹ * y * w) * (w⁻¹ * g) = g⁻¹ * y * g by group]
        exact hg
      · rw [show (w⁻¹ * g)⁻¹ * (w⁻¹ * y * w) * (w⁻¹ * g) = g⁻¹ * y * g by group]
        exact hg1
      · have hconj : ∀ z : G, (S.J * S.κ w)⁻¹ * z * (S.J * S.κ w) =
            (S.κ w)⁻¹ * (S.J * z * S.J) * S.κ w := by
          intro z
          rw [mul_inv_rev, S.J_inv]
          group
        have hJ : ∀ y' : L, S.J * S.κ y' * S.J = S.κ y' := by
          intro y'
          rw [mul_assoc, S.κ_comm y', ← mul_assoc, S.J_mul, one_mul]
        rcases hx with rfl | rfl
        · left
          rw [hconj, hJ, map_mul, map_mul, map_inv]
        · right
          rw [hconj, show S.J * (S.J * S.κ y) * S.J = S.J * S.κ y by
            rw [← mul_assoc, S.J_mul, one_mul, S.κ_comm]]
          rw [map_mul, map_mul, map_inv]
          calc (S.κ w)⁻¹ * (S.J * S.κ y) * S.κ w = (S.κ w)⁻¹ * S.J * S.κ y * S.κ w := by group
            _ = S.J * (S.κ w)⁻¹ * S.κ y * S.κ w := by
                rw [← map_inv, S.κ_comm]
            _ = S.J * ((S.κ w)⁻¹ * S.κ y * S.κ w) := by group
  · rintro x ⟨y, ⟨g, hg, hg1⟩, hx⟩ a ha
    set r : L := g⁻¹ * y * g with hr
    have hodd : Odd (orderOf y) := by
      have h := S.orderOf_Ro_odd hg
      rwa [show orderOf (g⁻¹ * y * g) = orderOf y by
        rw [show g⁻¹ * y * g = g⁻¹ * y * g⁻¹⁻¹ by rw [inv_inv]]
        rw [← MulAut.conj_apply, MulEquiv.orderOf_eq]] at h
    have hpow := S.κ_eq_pow hodd hx
    have hconjpow : ∀ n : ℕ, (a⁻¹ * x * a) ^ n = a⁻¹ * x ^ n * a := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [pow_succ, ih, pow_succ]; group
    have hC : a⁻¹ * S.κ y * a ∈ Subgroup.centralizer ({S.J} : Set G) := by
      rw [← hpow, ← hconjpow]
      exact Subgroup.pow_mem _ ha _
    have hCc : a⁻¹ * S.κ y * a * S.J = S.J * (a⁻¹ * S.κ y * a) := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hC
      exact hC
    have hord : orderOf (a⁻¹ * S.κ y * a) = orderOf y := by
      rw [show a⁻¹ * S.κ y * a = a⁻¹ * S.κ y * a⁻¹⁻¹ by rw [inv_inv],
        ← MulAut.conj_apply, MulEquiv.orderOf_eq, S.orderOf_κ]
    obtain ⟨y', hy'⟩ := S.odd_mem_κ hCc (by rw [hord]; exact hodd)
    have hy'ord : orderOf y' = orderOf y := by rw [← S.orderOf_κ, ← hy', hord]
    have hdvd : orderOf y' ∣ Nat.card S.W.Ro := by
      rw [hy'ord]
      have : orderOf y = orderOf r := by
        rw [hr, show g⁻¹ * y * g = g⁻¹ * y * g⁻¹⁻¹ by rw [inv_inv], ← MulAut.conj_apply,
          MulEquiv.orderOf_eq]
      rw [this, ← Subgroup.orderOf_mk r hg]
      exact orderOf_dvd_natCard _
    obtain ⟨g', hg'⟩ := S.W.Ro_conj y' hdvd
    set r' : L := g'⁻¹ * y' * g' with hr'
    have hrr' : orderOf (⟨r, hg⟩ : S.W.Ro) = orderOf (⟨r', hg'⟩ : S.W.Ro) := by
      rw [Subgroup.orderOf_mk, Subgroup.orderOf_mk, hr, hr',
        show g⁻¹ * y * g = g⁻¹ * y * g⁻¹⁻¹ by rw [inv_inv],
        show g'⁻¹ * y' * g' = g'⁻¹ * y' * g'⁻¹⁻¹ by rw [inv_inv], ← MulAut.conj_apply,
        MulEquiv.orderOf_eq, ← MulAut.conj_apply, MulEquiv.orderOf_eq, hy'ord]
    have hcyc : IsCyclic S.W.Ro := S.W.Ro_cyclic
    have hmem : (⟨r', hg'⟩ : S.W.Ro) ∈ Subgroup.zpowers (⟨r, hg⟩ : S.W.Ro) :=
      mem_zpowers_of_orderOf_eq' hrr'
    obtain ⟨k, hk⟩ := hmem
    have hk' : r ^ k = r' := by
      have := congrArg Subtype.val hk
      simpa using this
    set B : G := (S.κ g)⁻¹ * a * S.κ g' with hB
    have hBr : B⁻¹ * S.κ r * B = S.κ r' := by
      have h1 : B⁻¹ * S.κ r * B = (S.κ g')⁻¹ * (a⁻¹ * S.κ y * a) * S.κ g' := by
        rw [hB, hr, map_mul, map_mul, map_inv]
        group
      rw [h1, hy', hr', map_mul, map_mul, map_inv]
    have hBmem : B⁻¹ * S.κ r * B ∈ Subgroup.zpowers (S.κ r) := by
      rw [hBr, ← hk', map_zpow]
      exact Subgroup.zpow_mem_zpowers _ _
    have hBC := S.normalizer rfl r hg hg1 B hBmem
    have haeq : a = S.κ g * B * (S.κ g')⁻¹ := by rw [hB]; group
    rw [haeq]
    refine Subgroup.mul_mem _ (Subgroup.mul_mem _ (S.κ_mem_centralizer g) ?_)
      (Subgroup.inv_mem _ (S.κ_mem_centralizer g'))
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact hBC

end WardSetup

end CFSG.Walter.Ward
