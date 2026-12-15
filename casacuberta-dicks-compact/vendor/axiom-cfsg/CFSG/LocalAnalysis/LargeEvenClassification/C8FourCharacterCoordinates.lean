/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourCharacterCoordinates.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init

public section

namespace CFSG.LargeEvenClassification.Helpers

@[expose] def c8FourPairing (v q : Fin 32) : ZMod 2 :=
  ((List.range 5).map (fun i => if v.val.testBit i && q.val.testBit i then (1 : ZMod 2) else 0)).sum

@[expose] def c8FourEncodeBits (f : Fin 5 → ZMod 2) : Fin 32 :=
  Fin.ofNat 32 (((List.finRange 5).map (fun i => if f i = 1 then 2 ^ i.val else 0)).sum)

theorem c8FourPairing_bit_xor : ∀ a b c : Bool,
    (if (a ^^ b) && c then (1 : ZMod 2) else 0) =
      (if a && c then 1 else 0) + (if b && c then 1 else 0) := by
  decide

theorem c8FourPairing_xor (v w q : Fin 32) :
    c8FourPairing (Fin.ofNat 32 (v.val ^^^ w.val)) q =
      c8FourPairing v q + c8FourPairing w q := by
  have hlt : v.val ^^^ w.val < 2 ^ 5 := Nat.xor_lt_two_pow v.isLt w.isLt
  have hval : (Fin.ofNat 32 (v.val ^^^ w.val)).val = v.val ^^^ w.val := by
    rw [Fin.val_ofNat]
    exact Nat.mod_eq_of_lt hlt
  unfold c8FourPairing
  rw [hval, ← List.sum_map_add]
  congr 1
  apply List.map_congr_left
  intro i _
  rw [Nat.testBit_xor]
  exact c8FourPairing_bit_xor _ _ _

theorem c8FourPairing_zero (q : Fin 32) : c8FourPairing 0 q = 0 := by
  have h : ∀ q : Fin 32, c8FourPairing 0 q = 0 := by decide +kernel
  exact h q

set_option maxHeartbeats 8000000 in
theorem c8FourPairing_encode (f : Fin 5 → ZMod 2) (i : Fin 5) :
    c8FourPairing (Fin.ofNat 32 (2 ^ i.val)) (c8FourEncodeBits f) = f i := by
  have h : ∀ (f : Fin 5 → ZMod 2) (i : Fin 5),
      c8FourPairing (Fin.ofNat 32 (2 ^ i.val)) (c8FourEncodeBits f) = f i := by
    decide +kernel
  exact h f i

end CFSG.LargeEvenClassification.Helpers
