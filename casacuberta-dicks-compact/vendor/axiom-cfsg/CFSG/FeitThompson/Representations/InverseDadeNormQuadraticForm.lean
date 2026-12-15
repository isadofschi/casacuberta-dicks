/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/InverseDadeNormQuadraticForm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.DadeAveragingMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
import CFSG.FeitThompson.Representations.DisjointAntirealBlocksOrthogonal
import CFSG.FeitThompson.Representations.EqualDegreeZeroLatticeBasis
public import CFSG.FeitThompson.Representations.InverseDadeInducedBasisExpansion
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.UnitInnerProductSignedPair
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Set.Card
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow
import Mathlib.Algebra.BigOperators.Field

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open ComplexConjugate NormalInducedSupportBasis

theorem cfInner_self_eq_sum_sum_of_eq_sum_of_ne_one {ι : Type*}
    {M : Type*} [Fintype M] [One M] (T : Finset ι) (v : ι → M → ℂ) (c n : ι → ℂ)
    (hn : ∀ i, n i ≠ 0) (hnconj : ∀ i, conj (n i) = n i)
    (hvone : ∀ i, conj (v i 1) = v i 1)
    (r : M → ℂ) (hr1 : r 1 = 0)
    (hrF : ∀ y : M, y ≠ 1 → r y = ∑ i ∈ T, conj (c i) / n i * v i y) :
    cfInner r r = ∑ i ∈ T, ∑ j ∈ T, conj (c i) * c j / (n i * n j) *
      (cfInner (v i) (v j) - v i 1 * v j 1 / (Nat.card M : ℂ)) := by
  classical
  have hcard : (Nat.card M : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Nat.card_pos.ne'
  set F : M → ℂ := ∑ i ∈ T, (conj (c i) / n i) • v i with hFdef
  have hFapply : ∀ y : M, F y = ∑ i ∈ T, conj (c i) / n i * v i y := by
    intro y
    rw [hFdef]
    simp [Finset.sum_apply]
  have hrF' : ∀ y : M, y ≠ 1 → r y = F y := fun y hy => by rw [hrF y hy, hFapply y]
  have key : cfInner r r = cfInner F F - F 1 * conj (F 1) / (Nat.card M : ℂ) := by
    rw [cfInner_def, cfInner_def]
    have h1 : ∑ y : M, r y * conj (r y)
        = (∑ y : M, F y * conj (F y)) - F 1 * conj (F 1) := by
      rw [← Finset.sum_erase_add Finset.univ (fun y : M => r y * conj (r y))
            (Finset.mem_univ (1 : M)),
        ← Finset.sum_erase_add Finset.univ (fun y : M => F y * conj (F y))
            (Finset.mem_univ (1 : M)), hr1,
        Finset.sum_congr rfl fun y hy => by
          rw [hrF' y (Finset.ne_of_mem_erase hy)]]
      ring
    rw [h1]
    ring
  have hFF : cfInner F F
      = ∑ i ∈ T, ∑ j ∈ T, conj (c i) * c j / (n i * n j) * cfInner (v i) (v j) := by
    rw [hFdef, cfInner_sum_left]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [cfInner_smul_left, cfInner_sum_right, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [cfInner_smul_right, map_div₀, hnconj j, Complex.conj_conj]
    have h1 := hn i
    have h2 := hn j
    field_simp
  have hF1 : F 1 = ∑ i ∈ T, conj (c i) * v i 1 / n i := by
    rw [hFapply]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hF1c : conj (F 1) = ∑ j ∈ T, c j * v j 1 / n j := by
    rw [hF1, map_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_div₀, map_mul, Complex.conj_conj, hvone j, hnconj j]
  have hprod : F 1 * conj (F 1) / (Nat.card M : ℂ)
      = ∑ i ∈ T, ∑ j ∈ T,
          conj (c i) * c j / (n i * n j) * (v i 1 * v j 1 / (Nat.card M : ℂ)) := by
    rw [hF1c, hF1, Finset.sum_mul_sum, Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_div]
    refine Finset.sum_congr rfl fun j _ => ?_
    have h1 := hn i
    have h2 := hn j
    field_simp
  rw [key, hFF, hprod, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun j _ => by ring

variable {G : Type*} [Group G] [Fintype G] {L : Subgroup G} [Fintype ↥L]
  {A : Set G} {J : G → Subgroup G} {χ : G → ℂ} {N : Subgroup ↥L}

theorem cfInner_self_dadeAverage_eq_sum_sum
    [N.Normal] [Fintype (indFam N (Irr ↥N))] (hD : IsDadeData L A J)
    (hA : A = ((N.map L.subtype : Subgroup G) : Set G) \ {1})
    (hχ : χ ∈ classFun G) (ξ₀ : indFam N (Irr ↥N)) :
    cfInner (fun y : ↥L => dadeAverage A J χ (y : G))
        (fun y : ↥L => dadeAverage A J χ (y : G))
      = ∑ ξ ∈ Finset.univ.erase ξ₀, ∑ μ ∈ Finset.univ.erase ξ₀,
          conj (cfInner ((dadeMap hD (puncturedDiffDade hA ξ₀ ξ) : classFun G) : G → ℂ) χ)
              * cfInner ((dadeMap hD (puncturedDiffDade hA ξ₀ μ) : classFun G) : G → ℂ) χ
              / (cfInner (ξ : ↥L → ℂ) (ξ : ↥L → ℂ) * cfInner (μ : ↥L → ℂ) (μ : ↥L → ℂ))
            * (cfInner (ξ : ↥L → ℂ) (μ : ↥L → ℂ)
                - (ξ : ↥L → ℂ) 1 * (μ : ↥L → ℂ) 1 / (Nat.card ↥L : ℂ)) := by
  classical
  refine cfInner_self_eq_sum_sum_of_eq_sum_of_ne_one _ (fun ξ : indFam N (Irr ↥N) => (ξ : ↥L → ℂ))
    (fun ξ => cfInner ((dadeMap hD (puncturedDiffDade hA ξ₀ ξ) : classFun G) : G → ℂ) χ)
    (fun ξ => cfInner (ξ : ↥L → ℂ) (ξ : ↥L → ℂ))
    (fun ξ => cfInner_self_ne_zero_of_mem_indFam N ξ.2) (fun ξ => ?_)
    (fun ξ => conj_apply_one_of_mem_indFam N ξ.2) _ ?_ ?_
  ·
    obtain ⟨m, -, hm⟩ := exists_cfInner_self_eq_of_mem_indFam N ξ.2
    rw [hm, Complex.conj_natCast]
  ·
    exact dadeAverage_eq_zero_of_notMem fun h => hD.ne_one h rfl
  ·
    intro y hy
    by_cases hyN : y ∈ N
    · rw [dadeAverage_eq_sum_conj_cfInner_dadeMap_puncturedDiff' hD hA hχ ξ₀ hyN hy]
      exact Finset.sum_congr rfl fun ξ _ => by ring
    ·
      rw [dadeAverage_eq_zero_of_notMem
        (fun h => hyN ((coe_mem_iff_of_eq_sdiff hA y).1 h).1)]
      refine (Finset.sum_eq_zero fun ξ _ => ?_).symm
      rw [eq_zero_of_mem_indFam_of_notMem N ξ.2 hyN, mul_zero]

end CFSG.FeitThompson
