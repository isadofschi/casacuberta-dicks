/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/PGroupIrreducibleDegreePower.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.FiniteOrderTraceCharacters
import CFSG.FeitThompson.Representations.IrreducibleDegreeDividesOrder
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Nat.Totient
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Rank
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open Module

namespace Representation

variable {G : Type*} [Group G] {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]

theorem exists_finrank_eq_pow_of_card_eq_prime_pow {p a : ℕ} (hp : p.Prime)
    (hcard : Nat.card G = p ^ a) (ρ : _root_.Representation ℂ G V) [ρ.IsIrreducible] :
    ∃ b ≤ a, finrank ℂ V = p ^ b := by
  have : Finite G := Nat.finite_of_card_ne_zero (by rw [hcard]; exact pow_ne_zero _ hp.pos.ne')
  have hdvd := finrank_dvd_card ρ
  rw [hcard] at hdvd
  exact (Nat.dvd_prime_pow hp).1 hdvd

theorem exists_character_one_eq_pow_of_card_eq_prime_pow {p a : ℕ} (hp : p.Prime)
    (hcard : Nat.card G = p ^ a) (ρ : _root_.Representation ℂ G V) [ρ.IsIrreducible] :
    ∃ b ≤ a, ρ.character 1 = (p : ℂ) ^ b := by
  obtain ⟨b, hb, hfr⟩ := exists_finrank_eq_pow_of_card_eq_prime_pow hp hcard ρ
  have := nontrivial_of_isIrreducible ρ ‹_›
  refine ⟨b, hb, ?_⟩
  rw [ρ.char_one, hfr]
  push_cast
  ring

end Representation

theorem Irr.exists_one_eq_pow_of_card_eq_prime_pow {p a : ℕ} (hp : p.Prime) {P : Type*} [Group P]
    (hcard : Nat.card P = p ^ a) {χ : P → ℂ} (hχ : χ ∈ Irr P) :
    ∃ b ≤ a, χ 1 = (p : ℂ) ^ b := by
  have : Finite P := Nat.finite_of_card_ne_zero (by rw [hcard]; exact pow_ne_zero _ hp.pos.ne')
  obtain ⟨n, -, hχ1, hdvd⟩ := Irr.exists_degree hχ
  rw [hcard] at hdvd
  obtain ⟨b, hb, rfl⟩ := (Nat.dvd_prime_pow hp).1 hdvd
  exact ⟨b, hb, by rw [hχ1]; push_cast; ring⟩

theorem irreducibleCharacters.exists_one_eq_pow_of_card_eq_prime_pow {p a : ℕ} (hp : p.Prime)
    {P : Type*} [Group P] (hcard : Nat.card P = p ^ a) {χ : P → ℂ}
    (hχ : χ ∈ irreducibleCharacters P) : ∃ b ≤ a, χ 1 = (p : ℂ) ^ b := by
  have : Finite P := Nat.finite_of_card_ne_zero (by rw [hcard]; exact pow_ne_zero _ hp.pos.ne')
  obtain ⟨n, -, hχ1, hdvd⟩ := irreducibleCharacters.exists_degree hχ
  rw [hcard] at hdvd
  obtain ⟨b, hb, rfl⟩ := (Nat.dvd_prime_pow hp).1 hdvd
  exact ⟨b, hb, by rw [hχ1]; push_cast; ring⟩

end CFSG.FeitThompson
