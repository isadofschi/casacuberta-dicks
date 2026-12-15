/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.Dickson
import CDCompact.FiniteSimpleGroups.U3.FourInv.Frame
import CFSG.ClassicalGroups.Unitary.Finite

/-!
# Field setup for the four-involution route

`F₀` is a finite field with `|F₀| = q = p^k` (any `Fintype` model, e.g. `GaloisField p k`), and
`K := PSL2.nsE F₀ = F₀[X]/(f)` the quadratic extension already used by `PGLTwo.emb`, so
`|K| = q²` (`card_nsE`). The unitary involution is Axiom's `σ = unitaryInvolution K p k`
(`x ↦ x^q`).

* `sig_algebraMap`: `σ` fixes `F₀`;
* `exists_algebraMap_of_sig`: the fixed field of `σ` is exactly `F₀` (write `x = aω + b`;
  if `a ≠ 0` and `σx = x` then `σω = ω`, so `σ = id`, contradicting
  `exists_unitaryInvolution_ne`);
* `realStr`: the package `RealStr σ (algebraMap F₀ K)` consumed by `WFrame` (needs `p ≠ 2`);
* `isUnitaryInvolution_sig`: Axiom's `IsUnitaryInvolution σ`.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.BorelTits PSL2

noncomputable section

namespace CDCompact.U3FourInv

variable (F : Type) [Field F] [Fintype F] [DecidableEq F]

instance : Module.Finite F (nsE F) := (AdjoinRoot.powerBasis (nsPoly_monic F).ne_zero).finite

instance : Finite (nsE F) := Module.finite_of_finite F

instance charP_nsE (p : ℕ) [CharP F p] : CharP (nsE F) p :=
  charP_of_injective_algebraMap (algebraMap F (nsE F)).injective p

variable {F} {p k : ℕ} [Fact p.Prime] [CharP F p]

local notation "ι" => algebraMap F (nsE F)
local notation "σ" => unitaryInvolution (nsE F) p k

omit [Fact p.Prime] [CharP F p] in
theorem card_nsE (hF : Fintype.card F = p ^ k) : Nat.card (nsE F) = (p ^ k) ^ 2 := by
  rw [PGLTwo.natCard_nsE, hF]

theorem sig_algebraMap (hF : Fintype.card F = p ^ k) (a : F) : σ (ι a) = ι a := by
  rw [unitaryInvolution_apply, ← map_pow, ← hF, FiniteField.pow_card]

theorem exists_algebraMap_of_sig (hF : Fintype.card F = p ^ k) (x : nsE F) (hx : σ x = x) :
    ∃ a : F, ι a = x := by
  obtain ⟨a, b, rfl⟩ := nsE_decomp x
  by_cases ha : a = 0
  · exact ⟨b, by simp [ha]⟩
  exfalso
  have hω : σ (nsω F) = nsω F := by
    simp only [map_add, map_mul, sig_algebraMap hF] at hx
    have h0 : ι a * (σ (nsω F) - nsω F) = 0 := by linear_combination hx
    exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_left ((map_ne_zero _).mpr ha))
  obtain ⟨c, hc⟩ := exists_unitaryInvolution_ne (card_nsE hF)
  apply hc
  obtain ⟨a', b', rfl⟩ := nsE_decomp c
  simp only [map_add, map_mul, sig_algebraMap hF, hω]

/-- `σ` is an involution with fixed field `F₀`, and `2 ≠ 0` (`p` odd). -/
theorem realStr (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) : RealStr σ ι where
  invol := unitaryInvolution_involutive (card_nsE hF)
  fix := sig_algebraMap hF
  exists_eq := exists_algebraMap_of_sig hF
  two_ne_zero := by
    intro h
    have h' : ((2 : ℕ) : nsE F) = 0 := by exact_mod_cast h
    have : p ∣ 2 := (CharP.cast_eq_zero_iff (nsE F) p 2).mp h'
    exact hp2 ((Nat.prime_dvd_prime_iff_eq Fact.out Nat.prime_two).mp this)

theorem isUnitaryInvolution_sig (hF : Fintype.card F = p ^ k) : IsUnitaryInvolution σ :=
  isUnitaryInvolution_unitaryInvolution (card_nsE hF)

end CDCompact.U3FourInv
