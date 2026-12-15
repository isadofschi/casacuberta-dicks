/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Dihedral/GorensteinWalter/ExternalSimpleAdapter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Dihedral.GorensteinWalter.FieldTransport
public import CFSG.Dihedral.GorensteinWalter.Helpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2CharacteristicSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2PerfectSubnormal
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Jordan
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Subgroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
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
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG

open scoped MatrixGroups

namespace GorensteinWalter.ExternalSimpleAdapter

open GorensteinWalter

theorem conclusion_of_isDGroup
    (G : Type) [Group G] [Finite G] [IsSimpleGroup G]
    (hnonab : ∃ a b : G, a * b ≠ b * a)
    (P : Sylow 2 G)
    (hdih : ∃ n : ℕ, Nonempty ((P : Subgroup G) ≃* DihedralGroup n))
    (hD : IsDGroup G) :
    Nonempty (G ≃* alternatingGroup (Fin 7)) ∨
      ∃ p k : ℕ, ∃ _hp : Fact p.Prime, Odd p ∧ 5 ≤ p ^ k ∧
        Nonempty (G ≃* PSL(2, GaloisField p k)) := by
  classical
  obtain ⟨n, ⟨eP⟩⟩ := hdih
  have hPcard : Nat.card P = 2 * n :=
    (Nat.card_congr eP.toEquiv).trans DihedralGroup.nat_card
  have hEven : 2 ∣ Nat.card G := by
    have hTwo : 2 ∣ Nat.card P := by rw [hPcard]; exact dvd_mul_right 2 n
    exact hTwo.trans (Subgroup.card_subgroup_dvd_card (P : Subgroup G))
  have hCore : pPrimeCore 2 G = ⊥ := pPrimeCore_eq_bot_of_simple_of_even hEven
  let eQ : (G ⧸ pPrimeCore 2 G) ≃* G :=
    (QuotientGroup.quotientMulEquivOfEq (G := G) hCore).trans
      (QuotientGroup.quotientBot (G := G))
  let : IsSimpleGroup (G ⧸ pPrimeCore 2 G) := eQ.isSimpleGroup
  let : Group.IsPerfect G :=
    Group.isPerfect_def.mpr (Helpers.commutator_eq_top_of_noncommutative hnonab)
  rcases hD with ⟨_, hTwo⟩ | ⟨_, hSeven⟩ | ⟨_, K, hK, L, hLnormal, hLindex, hLmodel⟩
  · have hGTwo : IsPGroup 2 G := hTwo.of_equiv eQ
    let : Nontrivial (Subgroup.center G) := hGTwo.center_nontrivial
    have hCenter := Helpers.center_eq_bot_of_noncommutative hnonab
    have hCard := Finite.one_lt_card (α := Subgroup.center G)
    simp [hCenter] at hCard
  · exact Or.inl ⟨eQ.symm.trans hSeven.some⟩
  · have hLtop : L = ⊤ := by
      rcases hLnormal.eq_bot_or_eq_top with hbot | htop
      · have hOddG : Odd (Nat.card G) := by
          rw [hbot, Subgroup.index_bot] at hLindex
          simpa only [Nat.card_congr eQ.toEquiv] using hLindex
        exact (hOddG.not_two_dvd_nat hEven).elim
      · exact htop
    let eGL : G ≃* L := eQ.symm.trans
      ((Subgroup.topEquiv : (⊤ : Subgroup (G ⧸ pPrimeCore 2 G)) ≃*
        (G ⧸ pPrimeCore 2 G)).symm.trans (MulEquiv.subgroupCongr hLtop.symm))
    have hOdd : Odd (Nat.card K) := by
      obtain ⟨p, k, _, hp, _, hcard⟩ := hK
      rw [hcard]
      exact hp.pow
    rcases hLmodel with hPSL | hPGL
    · let eG : G ≃* PSL2 K := eGL.trans hPSL.some
      let : Group.IsPerfect (PSL2 K) :=
        Group.IsPerfect.ofSurjective (f := eG.toMonoidHom) eG.surjective
      let : Nontrivial (PSL2 K) := eG.symm.toEquiv.nontrivial
      have hGt : 3 < Nat.card K :=
        (psl2_perfect_subnormal_eq_top K hK ⊤ top_ne_bot inferInstance
          Subgroup.IsSubnormal.top).1
      have hFive : 5 ≤ Nat.card K := by obtain ⟨k, hk⟩ := hOdd; omega
      let : Fintype K := Fintype.ofFinite K
      exact Or.inr (FieldTransport.conclusion_of_psl_over_finite_field eG
        (by simpa only [Fintype.card_eq_nat_card] using hOdd)
        (by simpa only [Fintype.card_eq_nat_card] using hFive))
    · let eG : G ≃* PGL2 K := eGL.trans hPGL.some
      let : Group.IsPerfect (PGL2 K) :=
        Group.IsPerfect.ofSurjective (f := eG.toMonoidHom) eG.surjective
      exact ((pgl2_commutator_ne_bot_ne_top K hK).2
        (Group.isPerfect_def.mp inferInstance)).elim

theorem hasDihedralSylowTwo
    (G : Type) [Group G] [Finite G] [IsSimpleGroup G]
    (hnonab : ∃ a b : G, a * b ≠ b * a) (P : Sylow 2 G)
    (hdih : ∃ n : ℕ, Nonempty ((P : Subgroup G) ≃* DihedralGroup n)) :
    HasDihedralSylowTwo G := by
  obtain ⟨n, hdih⟩ := hdih
  obtain ⟨m, hm, hn⟩ := Helpers.dihedralIndex_eq_two_pow_pos hnonab P hdih
  subst n
  intro Q
  exact ⟨m, hm, ⟨(P.equiv Q).symm.trans hdih.some⟩⟩

end GorensteinWalter.ExternalSimpleAdapter

#print axioms GorensteinWalter.ExternalSimpleAdapter.conclusion_of_isDGroup
#print axioms GorensteinWalter.ExternalSimpleAdapter.hasDihedralSylowTwo

end CFSG
