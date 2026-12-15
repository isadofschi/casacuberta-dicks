/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Burnside/CharacterObstruction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Burnside.CharacterArithmetic
public import CFSG.CharacterTheory.Burnside.CharacterSelection
public import CFSG.CharacterTheory.Burnside.ClassSumIntegral
public import CFSG.CharacterTheory.Burnside.IntegralTraceScalar
public import CFSG.CharacterTheory.Burnside.NontrivialIrrep
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Action
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Orthogonality
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Simple
public import CFSG.ThirdParty.BrauerInduction.Background.Group.Conjugacy
public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Algebra
public import Mathlib.Algebra.Category.ModuleCat.Colimits
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects
public import Mathlib.CategoryTheory.Preadditive.Schur
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.Rank
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FDRep
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RingTheory.Finiteness.Prod
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.GCD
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

namespace Burnside.CharacterObstruction

open CategoryTheory
open scoped BigOperators

theorem no_prime_pow_conjClass
    {G : Type} [Group G] [Fintype G] [IsSimpleGroup G]
    (hnoncomm : ¬ ∀ y z : G, y * z = z * y)
    (x : G) (hx : x ≠ 1) (r k : ℕ) (hr : Nat.Prime r) :
    Nat.card (ConjClasses.mk x).carrier ≠ r ^ k := by
  classical
  intro hclasspow
  let B : _root_.CFSG.ClassFun.IrrepCharBasis ℂ G :=
    _root_.CFSG.ClassFun.irrepCharBasis (k := ℂ) (G := G)
  obtain ⟨i₀, i, hi₀char, -, hii₀, hχx, hrdim⟩ :=
    Burnside.ClassFun.IrrepCharBasis.exists_char_ne_zero_not_dvd_finrank
      B hx hr
  let V : FDRep ℂ G := B.V i
  let : Simple V := B.simple i
  let : Nontrivial V := FDRep.nontrivial_of_simple V
  let d : ℕ := Module.finrank ℂ V
  let c : ℕ := (Finset.univ.filter fun y : G => IsConj y x).card
  let f : _root_.CFSG.ClassFun ℂ G :=
    _root_.CFSG.ClassFun.conjClassIndicator ℂ x⁻¹
  obtain ⟨lambda, hlambdaHom⟩ :=
    _root_.CFSG.ClassFun.actionHom_is_scalar f V
  have hlambda : _root_.CFSG.ClassFun.action f V =
      lambda • (LinearMap.id : Module.End ℂ V) := by
    have h := congrArg
      (fun m : V ⟶ V => FDRep.homToLinearMap m) hlambdaHom
    exact h
  have hlambdaInt : IsIntegral ℤ lambda :=
    Burnside.ClassFun.isIntegral_scalar_of_action_conjClassIndicator_eq
      x V lambda hlambda
  have htraceClass :
      LinearMap.trace ℂ V (_root_.CFSG.ClassFun.action f V) =
        (c : ℂ) * V.character x := by
    rw [_root_.CFSG.ClassFun.trace_action]
    calc
      (∑ g : G, f g * V.character g⁻¹) =
          ∑ g : G, f g⁻¹ * V.character g := by
        simpa using
          (Equiv.sum_comp (Equiv.inv G)
            (fun g : G => f g * V.character g⁻¹)).symm
      _ = _root_.CFSG.ClassFun.characterPairingLeft ℂ G
          (_root_.CFSG.ClassFun.character V) f := by
        rw [_root_.CFSG.ClassFun.characterPairingLeft_apply]
        apply Finset.sum_congr rfl
        intro g _
        exact mul_comm _ _
      _ = (c : ℂ) * V.character x := by
        simpa [f, c] using
          (_root_.CFSG.ClassFun.characterPairingLeft_conjClassIndicator
            (_root_.CFSG.ClassFun.character V) x)
  have htraceScalar :
      LinearMap.trace ℂ V (_root_.CFSG.ClassFun.action f V) =
        lambda * (d : ℂ) := by
    simpa [d] using
      (_root_.CFSG.ClassFun.trace_action_eq_scalar_mul_finrank
        f V lambda hlambdaHom)
  have hclassEq : (c : ℂ) * V.character x = (d : ℂ) * lambda := by
    rw [← htraceClass, htraceScalar]
    exact mul_comm _ _
  have hset : (ConjClasses.mk x).carrier = {y : G | IsConj y x} := by
    ext y
    simp only [Set.mem_ofPred_eq, ConjClasses.mem_carrier_iff_mk_eq,
      ConjClasses.mk_eq_mk_iff_isConj]
  have hcClass : c = Nat.card (ConjClasses.mk x).carrier := by
    dsimp [c]
    rw [hset]
    change (Finset.univ.filter fun y : G => IsConj y x).card =
      Nat.card {y : G // IsConj y x}
    rw [Nat.card_eq_fintype_card]
    exact (Fintype.card_subtype _).symm
  have hcpow : c = r ^ k := hcClass.trans hclasspow
  have hcop : c.Coprime d := by
    rw [hcpow]
    exact (hr.coprime_pow_of_not_dvd hrdim).symm
  have hd0 : d ≠ 0 := by
    exact (Module.finrank_pos (R := ℂ) (M := V)).ne'
  have hcharInt : IsIntegral ℤ (V.character x) :=
    Representation.isIntegral_character_of_isOfFinOrder
      V.ρ x (isOfFinOrder_of_finite x)
  have hnormalizedInt :
      IsIntegral ℤ (V.character x / (d : ℂ)) :=
    isIntegral_div_of_coprime_mul_eq_mul hd0 hcop hcharInt hlambdaInt hclassEq
  change IsIntegral ℤ
    (LinearMap.trace ℂ V (V.ρ x) / (d : ℂ)) at hnormalizedInt
  obtain ⟨n, hn, hxn⟩ :=
    isOfFinOrder_iff_pow_eq_one.mp (isOfFinOrder_of_finite x)
  have hrhoPow : V.ρ x ^ n = 1 := by
    rw [← map_pow, hxn, map_one]
  have htraceNe :
      LinearMap.trace ℂ V (V.ρ x) / (Module.finrank ℂ V : ℂ) ≠ 0 := by
    change V.character x / (d : ℂ) ≠ 0
    exact div_ne_zero hχx (by exact_mod_cast hd0)
  have hscalarRho : V.ρ x =
      (V.character x / (d : ℂ)) •
        (1 : Module.End ℂ V) := by
    apply Module.End.eq_smul_one_of_pow_eq_one_of_isIntegral_trace_div_finrank
      (V.ρ x) hn hrhoPow htraceNe
    simpa [d] using hnormalizedInt
  have hrhoNe : V.ρ ≠ 1 :=
    Burnside.ClassFun.IrrepCharBasis.rho_ne_one_of_ne_of_character_eq_one
      B hii₀ hi₀char
  have hscalarRhoId : V.ρ x =
      (V.character x / (d : ℂ)) •
        (LinearMap.id : Module.End ℂ V) := by
    rw [hscalarRho]
    congr 1
  exact
    (Burnside.ScalarKernel.no_nonidentity_scalar_of_isSimpleGroup
      V.ρ hrhoNe hnoncomm hx)
      ⟨V.character x / (d : ℂ), hscalarRhoId⟩

end Burnside.CharacterObstruction

end CFSG
