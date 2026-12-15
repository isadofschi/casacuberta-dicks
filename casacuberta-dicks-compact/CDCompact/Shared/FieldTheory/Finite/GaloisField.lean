/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.FieldTheory.Finite.GaloisField

/-!
# Order and characteristic of `GaloisField p k`

* `GaloisField.fintype_card`: `Fintype.card (GaloisField p k) = p ^ k` for any `Fintype` instance
  (Mathlib's `GaloisField.card` is stated with `Nat.card`);
* `GaloisField.ringChar_eq`: `ringChar (GaloisField p k) = p`.
-/

namespace GaloisField

theorem fintype_card (p k : ℕ) [Fact p.Prime] [Fintype (GaloisField p k)] (hk : k ≠ 0) :
    Fintype.card (GaloisField p k) = p ^ k := by
  rw [Fintype.card_eq_nat_card, GaloisField.card p k hk]

theorem ringChar_eq (p k : ℕ) [Fact p.Prime] : ringChar (GaloisField p k) = p :=
  ringChar.eq (GaloisField p k) p

end GaloisField
