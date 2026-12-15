/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q3Carrier
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q5Carrier

/-!
# `U₃(q)`, `q` odd: the proved parts of the [OS02, Prop. 6.5] data

* `card_G`: `|U₃(q)| · gcd(3, q+1) = q³(q²-1)(q³+1)` (`SU3.card_PSUJ` + `SU3.exists_u3Group_equiv`);
* `q = 3`: `Q3.u3Case3`; `q = 5`: `Q5.u3Case5` (consumed by `RankOne.osProp65Perm_small`).

The case `q ≥ 7` goes through [OS02, Prop. E.1] (`U3FourInv.fourSubgroupData_u3`).
-/

open TauCeti

namespace CDCompact.U3OddConcrete

open CDCompact.RankOne

/-- **`card_G` proved** (the SU3 layer). -/
theorem card_G (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid) (hp : q.p ≠ 2) :
    Nat.card (U3Group q hv) * u3d (q.p ^ q.exponent) =
      (q.p ^ q.exponent) ^ 3 * ((q.p ^ q.exponent) ^ 2 - 1) * ((q.p ^ q.exponent) ^ 3 + 1) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  have he := q.exponent_pos
  have hq : q.p ^ q.exponent ≠ 2 := fun h => hp
    ((Nat.prime_dvd_prime_iff_eq q.prime_p Nat.prime_two).mp (h ▸ dvd_pow_self _ he.ne'))
  obtain ⟨e⟩ := SU3.exists_u3Group_equiv q hv hq
  have hF : Nat.card (GaloisField q.p (2 * q.exponent)) = (q.p ^ q.exponent) ^ 2 := by
    rw [GaloisField.card _ _ (by omega), ← pow_mul, mul_comm]
  rw [Nat.card_congr e.toEquiv]
  exact SU3.card_PSUJ hF hq

end CDCompact.U3OddConcrete
