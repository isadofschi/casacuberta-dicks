/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/CGT/T75E/RootOrders.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Extracted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): the declarations below are
copied unchanged into a standalone module with fewer imports.
-/
module

public import CFSG.Open.Catalog
public import CFSG.SignalizerFunctorTheorem.McBride.Models.NearSolvable.Orders

/-! VENDOR shim: `not_three_dvd_card_of_mulEquiv_sz`, copied from AxiomMath/CFSG 965a077
(`CFSG/CGT/T75E/RootOrders.lean`, Apache-2.0). It is the only declaration that
`LieType.SuzukiSubgroups.Facts` uses from that module (closure about 1100 modules: Timmesfeld). -/

public section

namespace CFSG.CGT.T75E

open CFSG.Open

theorem not_three_dvd_card_of_mulEquiv_sz {K : Type} [Group K]
    {a : ℕ} (e : K ≃* Sz a) : ¬ 3 ∣ Nat.card K := by
  have hq : 2 ^ (2 * a + 1) % 3 = 2 := by
    rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]
    norm_num
  have hq2 : (2 ^ (2 * a + 1)) ^ 2 % 3 = 1 := by
    rw [Nat.pow_mod, hq]
  have hq1 : 1 ≤ 2 ^ (2 * a + 1) := Nat.one_le_two_pow
  rw [Nat.card_congr e.toEquiv, CFSG.SignalizerFunctorTheorem.McBride.NearSolvable.card_sz a,
    Nat.dvd_iff_mod_eq_zero, Nat.mul_mod, Nat.mul_mod ((2 ^ (2 * a + 1)) ^ 2), hq2,
    show ((2 ^ (2 * a + 1)) ^ 2 + 1) % 3 = 2 by omega,
    show (2 ^ (2 * a + 1) - 1) % 3 = 1 by omega]
  norm_num

end CFSG.CGT.T75E
