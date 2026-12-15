/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/PrincipalBlockKernel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.OddNormalBlock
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
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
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
public import Mathlib.RepresentationTheory.Basic

public section

namespace CFSG

namespace ZStar.PrincipalBlockKernel

open ZStar.Helpers ZStar.OddNormalBlock

universe u v

variable {G : Type u} [Group G] [Fintype G]
variable {V : Type v} [AddCommMonoid V] [Module (ZMod 2) V]

@[expose] def PrincipalBlockActsAsIdentity
    (ρ : Representation (ZMod 2) G V) : Prop :=
  ρ.asAlgebraHom (principalBlockCandidate G) =
    (1 : Module.End (ZMod 2) V)

theorem oddNormal_action_eq_one
    (ρ : Representation (ZMod 2) G V)
    (hρ : PrincipalBlockActsAsIdentity ρ)
    (N : Subgroup G) [N.Normal] (hNodd : Odd (Nat.card N))
    (n : N) :
    ρ (n : G) = (1 : Module.End (ZMod 2) V) := by
  have hfix := single_mul_principalBlockCandidate_of_mem N hNodd n
  have hmap := congrArg ρ.asAlgebraHom hfix
  change ρ.asAlgebraHom (principalBlockCandidate G) = 1 at hρ
  simpa only [map_mul, Representation.asAlgebraHom_single_one, hρ,
    mul_one] using hmap

theorem oddNormal_le_ker
    (ρ : Representation (ZMod 2) G V)
    (hρ : PrincipalBlockActsAsIdentity ρ)
    (N : Subgroup G) [N.Normal] (hNodd : Odd (Nat.card N)) :
    N ≤ ρ.ker := by
  intro n hn
  apply MonoidHom.mem_ker.mpr
  exact oddNormal_action_eq_one ρ hρ N hNodd ⟨n, hn⟩

theorem oddNormal_action_apply
    (ρ : Representation (ZMod 2) G V)
    (hρ : PrincipalBlockActsAsIdentity ρ)
    (N : Subgroup G) [N.Normal] (hNodd : Odd (Nat.card N))
    (n : N) (v : V) :
    ρ (n : G) v = v := by
  have h := congrArg (fun f : Module.End (ZMod 2) V => f v)
    (oddNormal_action_eq_one ρ hρ N hNodd n)
  simpa using h

end ZStar.PrincipalBlockKernel

end CFSG
