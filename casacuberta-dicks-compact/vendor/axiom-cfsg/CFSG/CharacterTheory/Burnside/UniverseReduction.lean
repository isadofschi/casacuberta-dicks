/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Burnside/UniverseReduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Burnside.GroupEndgame
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG

namespace Burnside.UniverseReduction

universe u

theorem isSolvable_of_small_simple_case
    {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    (small_simple_case :
      ∀ (H : Type) [Group H] [Fintype H] (c e : ℕ),
        Nat.card H = p ^ c * q ^ e →
        IsSimpleGroup H → Group.IsSolvable H) :
    ∀ (G : Type u) [Group G] [Fintype G] (a b : ℕ),
      Nat.card G = p ^ a * q ^ b → Group.IsSolvable G := by
  apply
    Burnside.GroupEndgame.isSolvable_of_card_eq_prime_pow_mul_prime_pow_of_simple_case
      hp hq
  intro H _ _ c e hcard hsimple
  obtain ⟨H', groupH', fintypeH', ⟨equivH⟩⟩ :=
    Finite.exists_type_univ_nonempty_mulEquiv.{u, 0} H
  let : Group H' := groupH'
  let : Fintype H' := fintypeH'
  have hcard' : Nat.card H' = p ^ c * q ^ e :=
    (Nat.card_congr equivH.toEquiv).symm.trans hcard
  have hsimple' : IsSimpleGroup H' :=
    equivH.isSimpleGroup_congr.mp hsimple
  have hsolvable' : Group.IsSolvable H' :=
    small_simple_case H' c e hcard' hsimple'
  let : Group.IsSolvable H' := hsolvable'
  exact Group.isSolvable_of_surjective
    (f := equivH.symm.toMonoidHom) equivH.symm.surjective

end Burnside.UniverseReduction

end CFSG
