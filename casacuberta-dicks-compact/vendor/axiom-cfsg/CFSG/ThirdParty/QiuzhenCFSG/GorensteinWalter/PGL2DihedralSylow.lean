/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGL2DihedralSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module


public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2Cardinality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2NonsplitTorus
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2SplitTorus
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2TwoPartArithmetic
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ReflectedCyclicSylow
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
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

namespace CFSG
end CFSG
open CFSG

/-!
# Dihedral Sylow 2-subgroups of odd `PGL₂`

According to the parity of `(q - 1) / 2`, the full `2`-part lies in the
normalizer of either the split torus of order `q - 1` or the nonsplit torus
of order `q + 1`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- Every odd-prime-power finite field has a dihedral Sylow `2`-subgroup in
its projective general linear group. -/
public theorem pgl2_odd_hasDihedralSylowTwo_model
    (K : Type u) [Field K] [Finite K]
    (hodd : IsOddPrimePower (Nat.card K)) :
    HasDihedralSylowTwo (PGL2 K) := by
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  rcases hodd with ⟨p, f, hp, hpOdd, hf, hcard⟩
  let : Fact p.Prime := ⟨hp⟩
  have hPGLcard : Nat.card (PGL2 K) =
      Nat.card K * (Nat.card K ^ 2 - 1) :=
    pgl2_card_formula K
  have hqOdd : Odd (Nat.card K) := by
    rw [hcard]
    exact hpOdd.pow
  have hqOne : 1 < Nat.card K := Finite.one_lt_card
  have h2sub : 2 ∣ Nat.card K - 1 := by
    rcases hqOdd with ⟨k, hk⟩
    use k
    omega
  have h2plus : 2 ∣ Nat.card K + 1 := by
    rcases hqOdd with ⟨k, hk⟩
    use k + 1
    omega
  rcases Nat.even_or_odd ((Nat.card K - 1) / 2) with hsplit | hnonsplit
  · obtain ⟨U, w, hUc, hUcard, hwU, hwsq, hwinv, _hcross⟩ :=
      pgl2_split_torus_reflection_data K
    have hUeven : 2 ∣ Nat.card U := by
      rw [hUcard]
      exact h2sub
    obtain ⟨D, hm, hdih⟩ :=
      exists_dihedral_two_subgroup_of_cyclic_reflection
        U w hUc hUeven hwU hwsq hwinv
    have hDcard : Nat.card D =
        2 ^ (Nat.card (PGL2 K)).factorization 2 := by
      rcases hdih with ⟨eD⟩
      calc
        Nat.card D = Nat.card (DihedralGroup
            (2 ^ (Nat.card U).factorization 2)) :=
          Nat.card_congr eD.toEquiv
        _ = 2 * 2 ^ (Nat.card U).factorization 2 :=
          DihedralGroup.nat_card
        _ = 2 ^ ((Nat.card U).factorization 2 + 1) := by
          rw [pow_succ, mul_comm]
        _ = 2 ^ (Nat.card (PGL2 K)).factorization 2 := by
          rw [hUcard, hPGLcard,
            pgl2_order_two_factorization_split hqOdd hqOne hsplit]
    let S : Sylow 2 (PGL2 K) := Sylow.ofCard D hDcard
    intro T
    refine ⟨(Nat.card U).factorization 2, hm, ?_⟩
    rcases hdih with ⟨eD⟩
    have eS : (S : Type u) ≃* DihedralGroup
        (2 ^ (Nat.card U).factorization 2) := by
      have hSD : (S : Subgroup (PGL2 K)) = D := by simp [S]
      rw [hSD]
      exact eD
    exact ⟨(Sylow.equiv S T).symm.trans eS⟩
  · obtain ⟨U, w, hUc, hUcard, hwU, hwsq, hwinv, _hcross⟩ :=
      pgl2_nonsplit_torus_reflection_data (F := K) hcard
    have hUeven : 2 ∣ Nat.card U := by
      rw [hUcard]
      exact h2plus
    obtain ⟨D, hm, hdih⟩ :=
      exists_dihedral_two_subgroup_of_cyclic_reflection
        U w hUc hUeven hwU hwsq hwinv
    have hDcard : Nat.card D =
        2 ^ (Nat.card (PGL2 K)).factorization 2 := by
      rcases hdih with ⟨eD⟩
      calc
        Nat.card D = Nat.card (DihedralGroup
            (2 ^ (Nat.card U).factorization 2)) :=
          Nat.card_congr eD.toEquiv
        _ = 2 * 2 ^ (Nat.card U).factorization 2 :=
          DihedralGroup.nat_card
        _ = 2 ^ ((Nat.card U).factorization 2 + 1) := by
          rw [pow_succ, mul_comm]
        _ = 2 ^ (Nat.card (PGL2 K)).factorization 2 := by
          rw [hUcard, hPGLcard,
            pgl2_order_two_factorization_nonsplit hqOdd hqOne hnonsplit]
    let S : Sylow 2 (PGL2 K) := Sylow.ofCard D hDcard
    intro T
    refine ⟨(Nat.card U).factorization 2, hm, ?_⟩
    rcases hdih with ⟨eD⟩
    have eS : (S : Type u) ≃* DihedralGroup
        (2 ^ (Nat.card U).factorization 2) := by
      have hSD : (S : Subgroup (PGL2 K)) = D := by simp [S]
      rw [hSD]
      exact eD
    exact ⟨(Sylow.equiv S T).symm.trans eS⟩

end CFSG.GorensteinWalter
