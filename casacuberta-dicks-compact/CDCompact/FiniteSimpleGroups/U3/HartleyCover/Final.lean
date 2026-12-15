/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Even.Main
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Main
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Main

/-!
# Hartley's cover theorem for `PSU₃(2^k)` (Assembly) and `u3EvenStdExt`

`hartleyCover`: every proper `H ≤ PSUJ K 2 k` is `Listed`: `H = 1` lies in `M1E`; if `|H|` is odd,
`H ≤ N(H)` and (N) `oddNormalizerListed` applies; if `|H|` is even, (E) `listed_of_even` (which uses
(N) and (H1) `psu3NormalListed`).

`U3EvenConcrete.u3EvenStdModel`: every clause of `U3EvenStd` holds for the explicit subgroups
`M1E, M2E, M3E, M4E j, M5E` of `PSUJ K 2 k` (the `cover` clause is `hartleyCover`), and
`U3EvenConcrete.u3EvenStdExt` transports it to TauCeti's `U3Group` along the vendored carrier bridge.

## References

* R. Brauer, M. Suzuki, *On finite groups of even order whose 2-Sylow group is a quaternion
  group*, Proc. Nat. Acad. Sci. U.S.A. 45 (1959), 1757–1759.
-/

open Subgroup (conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

/-- **Hartley's cover theorem for `PSU₃(2^k)`, `k ≥ 2`** ([Ha, p. 158]; [BHRD, Tables 8.5–8.6]),
for the explicit subgroups of `PSUJ K 2 k` (`U₃(2^k)` when `|K| = 4^k`).

Every proper subgroup lies in a conjugate of `M1E` (Borel: stabilizer of the isotropic `⟨e₀⟩`,
[BHRD, Table 8.5] class `C₁` row `E_q^{1+2} : (q²−1)`), `M2E` (stabilizer of the anisotropic `⟨e₁⟩`,
class `C₁` row `GU₂(q)`, here `(q+1)/d × L₂(q)`), `M3E` (stabilizer of an orthonormal frame, class `C₂`
row `(q+1)² : S₃`) or `M5E` (normalizer of the Singer cycle `μ_{q²−q+1}(𝔽_{q⁶})`, class `C₃` row
`(q² − q + 1) : 3`), or in an automorphic image of the subfield normalizer `M4E j` (`k/j` an odd prime,
class `C₅` row `SU₃(q₀) . ((q+1)/(q₀+1), 3)`), and in a `G`-conjugate of `M4E j` when
`gcd(k/j, d) = 1` (one class: BHRD column `c`). [Ha, p. 158] lists the same groups. In the literature:
`G` is finite, every proper subgroup lies in a maximal one, and [Ha]/[BHRD, Tables 8.5–8.6] list the
maximal subgroups of `U₃(2^k)`, `k ≥ 2`, up to conjugacy (Table 8.6, class `S`, is empty for `q`
even). Proved here: (N) `oddNormalizerListed`, (H1) `psu3NormalListed`, (E)
`listed_of_even`, using the vendored Feit–Thompson, Bender, Brauer–Suzuki and Dickson theorems. -/
theorem hartleyCover :
    ∀ H : Subgroup (PSUJ K 2 k), H ≠ ⊤ →
      (∃ g, H ≤ conjugateBy g (M1E K k)) ∨ (∃ g, H ≤ conjugateBy g (M2E K k)) ∨
      (∃ g, H ≤ conjugateBy g (M3E K k hF)) ∨ (∃ g, H ≤ conjugateBy g (M5E K k hF hk)) ∨
      ∃ j, IsU3SubIndex k j ∧ ∃ σ : PSUJ K 2 k ≃* PSUJ K 2 k, H.map σ.toMonoidHom ≤ M4E K k hF j ∧
        (Nat.gcd (k / j) (u3d (2 ^ k)) = 1 → ∃ g, H ≤ conjugateBy g (M4E K k hF j)) :=
  fun H hH => show Listed hF hk H by
    rcases Nat.even_or_odd (Nat.card H) with he | ho
    · exact listed_of_even hF hk hH he
    · by_cases hb : H = ⊥
      · exact Or.inl ⟨1, hb ▸ bot_le⟩
      · exact Listed.mono Subgroup.le_normalizer (oddNormalizerListed hF hk H ho hb)

end CDCompact.HartleyCover

namespace CDCompact.U3EvenConcrete

section Model

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

/-- **`U3EvenStd` for the explicit subgroups** (the `cover` clause is `HartleyCover.hartleyCover`). -/
def u3EvenStdModel : U3EvenStd (PSUJ K 2 k) k where
  two_le := hk
  card_G := card_PSUJ hF (two_pow_ne_two hk)
  M1 := M1E K k
  M2 := M2E K k
  M3 := M3E K k hF
  M4 := M4E K k hF
  M5 := M5E K k hF hk
  M2C := M2CE K k hF
  M2L := M2LE K k
  M5C := M5CE K k hF hk
  card_M1 := card_M1E hF hk
  card_M2 := card_M2E hF hk
  card_M3 := card_M3E hF hk
  card_M4 _ h := card_M4E hF hk h
  card_M5 := card_M5E hF hk
  cover := HartleyCover.hartleyCover hF hk
  M2C_le := M2CE_le hF
  M2L_le := M2LE_le
  M2C_inf := M2CE_inf hF hk
  M2C_sup := M2CE_sup hF
  M2C_comm := M2CE_comm hF
  M2C_cyclic := M2CE_cyclic hF
  card_M2C := card_M2CE hF hk
  M2L_iso := M2LE_iso hF hk
  M4_iso j hj hv h hd := M4E_iso hF hk j hj hv h hd
  M4_pgu j hj hv h hd := M4E_pgu hF hk j hj hv h hd
  M5C_le := M5CE_le hF hk
  M5C_normal := M5CE_normal hF hk
  M5C_cyclic := M5CE_cyclic hF hk
  card_M5C := card_M5CE hF hk
  M5_action := M5E_action hF hk
  simple := isSimpleGroup_PSUJ hF (two_pow_ne_two hk)
  M1_Q := M1E_Q hF hk
  M3_T := M3E_T hF hk
  M1_M2 := M1E_M2E hF hk
  M3_M2 := M3E_M2E hF hk
  M4_M2 _ h := M4E_M2 hF hk h
  M4_M3 h := M4E_M3 hF hk h
  M4_M4 _ _ h h' hne := M4E_M4 hF hk h h' hne

end Model

/-- **`U3EvenStd` for `U₃(2^k)`**: `U₃(2^k)`, `k ≥ 2`, carries `U3EvenStd`; from
Hartley's cover theorem (`HartleyCover.hartleyCover`) via `u3EvenStdModel`. -/
theorem u3EvenStdExt :
    ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p = 2 →
      Nonempty (U3EvenStd (U3Group q hv) q.exponent) := by
  rintro ⟨p, n, hp, hn⟩ hv hp2
  simp only at hp2
  subst hp2
  have hk : 2 ≤ n := by
    have := ((LieTypeIndex.valid_iff _).mp hv).1
    rw [LieTypeIndex.inStandardRange_iff] at this
    have h3 : 3 ≤ 2 ^ n := this.2 rfl
    by_contra hlt
    interval_cases n <;> simp_all
  obtain ⟨e⟩ := exists_u3Group_equiv_of_field ⟨2, n, hp, hn⟩ hv (two_pow_ne_two hk) (KE n)
    (card_KE (by omega))
  exact ⟨U3EvenStd.ofEquiv e.symm (u3EvenStdModel (card_KE (by omega)) hk)⟩

end CDCompact.U3EvenConcrete
