/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/ElementaryLinear.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniElementary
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
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Frattini
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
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

universe groupUniverse

abbrev pGroupFrattiniCommGroup {Ambient : Type groupUniverse} [Group Ambient] [Finite Ambient]
    {prime : ℕ} (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient) :
    CommGroup (Ambient ⧸ frattini Ambient) := by
  let : IsMulCommutative (Ambient ⧸ frattini Ambient) :=
    pGroup_frattini_quotient_commutative hprime hpgroup
  exact { (inferInstance : Group (Ambient ⧸ frattini Ambient)) with mul_comm := mul_comm' }

abbrev elementaryZModModule {Elementary : Type groupUniverse} [CommGroup Elementary]
    {prime : ℕ} (hexponent : ∀ element : Elementary, element ^ prime = 1) :
    Module (ZMod prime) (Additive Elementary) :=
  AddCommGroup.zmodModule (fun element => hexponent element.toMul)

@[expose] def elementaryAutLinear {Elementary : Type groupUniverse} [CommGroup Elementary]
    (prime : ℕ) [Module (ZMod prime) (Additive Elementary)] :
    MulAut Elementary →* (Additive Elementary ≃ₗ[ZMod prime] Additive Elementary) where
  toFun automorphism := LinearEquiv.ofLinearMap
    ((MulEquiv.toAdditive automorphism).toAddMonoidHom.toZModLinearMap prime)
    ((MulEquiv.toAdditive automorphism.symm).toAddMonoidHom.toZModLinearMap prime)
    (by ext element; exact automorphism.apply_symm_apply element)
    (by ext element; exact automorphism.symm_apply_apply element)
  map_one' := by
    ext element
    rfl
  map_mul' := by
    intro first second
    ext element
    rfl

theorem elementaryAutLinear_injective {Elementary : Type groupUniverse} [CommGroup Elementary]
    (prime : ℕ) [Module (ZMod prime) (Additive Elementary)] :
    Function.Injective (elementaryAutLinear (Elementary := Elementary) prime) := by
  intro first second heq
  apply MulEquiv.ext
  intro element
  exact congrArg (fun linearAutomorphism : Additive Elementary ≃ₗ[ZMod prime] Additive Elementary =>
    (linearAutomorphism (Additive.ofMul element)).toMul) heq

theorem pGroup_frattini_linear_action {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {prime : ℕ} (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient) :
    let _ : CommGroup (Ambient ⧸ frattini Ambient) := pGroupFrattiniCommGroup hprime hpgroup
    ∃ module : Module (ZMod prime) (Additive (Ambient ⧸ frattini Ambient)),
      let _ := module
      ∃ linearAction : MulAut (Ambient ⧸ frattini Ambient) →*
          (Additive (Ambient ⧸ frattini Ambient) ≃ₗ[ZMod prime]
            Additive (Ambient ⧸ frattini Ambient)),
        Function.Injective linearAction := by
  dsimp only
  let : CommGroup (Ambient ⧸ frattini Ambient) := pGroupFrattiniCommGroup hprime hpgroup
  let module : Module (ZMod prime) (Additive (Ambient ⧸ frattini Ambient)) :=
    elementaryZModModule (pGroup_frattini_quotient_exponent hprime hpgroup)
  refine ⟨module, ?_⟩
  exact ⟨elementaryAutLinear prime, elementaryAutLinear_injective prime⟩

end CFSG.LargeEvenClassification.Helpers
