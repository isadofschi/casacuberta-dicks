/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Eight

/-!
# [Kl, Thm C]: local coatoms and the socle of a non-local coatom

On TauCeti's `²G₂(3^(2m+1))`, `m ≥ 1`:
* `ree_localRow` ([Kl, Prop 6.3]): a coatom normalizing a nontrivial `p`-subgroup is a row
  1–4 of `ReeMaxCover` (the `2³:7:3` case is excluded by `reeEightNotCoatomExt`);
* `ree_socle`: a non-local coatom `M` has `T ≤ M`, `T ⊴ M`, nonabelian simple,
  `C(T) = 1`, `M = N(T)`.
The non-local case and the assembly `reeMaxCoverExt` are in `Assembly.lean`.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeRep CDCompact.ReeStdProof

namespace CDCompact.ReeKleidman

variable (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid)

/-- **Local coatoms of `²G₂(q)`** ([Kl, Prop 6.3]). -/
theorem ree_localRow {M : Subgroup (ReeGroup m hv)}
    (hM : IsCoatom M) {p : ℕ} (hp : p.Prime) {P : Subgroup (ReeGroup m hv)} (hP : P ≠ ⊥)
    (hPp : IsPGroup p P) (hMP : M ≤ Subgroup.normalizer P) : ReeLocalRow m M :=
  haveI := (reeAx m hv).finite
  localRow (reeAx m hv) (reeTorusFacts m hv) (reeJTA m hv) (reeEightNotCoatomExt m hv) hM hp hP
    hPp hMP

/-- A coatom that is not local in the sense of `Subgroup.IsNonLocalIn` is nontrivial. -/
lemma ne_bot_of_isNonLocalIn {M : Subgroup (ReeGroup m hv)} (hloc : Subgroup.IsNonLocalIn M) :
    M ≠ ⊥ := by
  rintro rfl
  have hA := reeAx m hv
  haveI := hA.finite
  obtain ⟨U, -, hU, -⟩ := hA.borel
  apply hloc 3 Nat.prime_three U _ (IsPGroup.of_card (n := 3 * (2 * m + 1))
    (by rw [hU, rq, ← pow_mul, mul_comm])) bot_le
  intro h
  rw [h, Subgroup.card_bot] at hU
  have : 1 < rq m ^ 3 := Nat.one_lt_pow (by norm_num) (by have := three_le_rq m; omega)
  omega

/-- **`²G₂(q)`**: the socle of a non-local coatom. -/
theorem ree_socle {M : Subgroup (ReeGroup m hv)} (hM : IsCoatom M)
    (hloc : Subgroup.IsNonLocalIn M) :
    ∃ T : Subgroup (ReeGroup m hv), T ≤ M ∧ (T.subgroupOf M).Normal ∧ IsSimpleGroup T ∧
      (∃ x y : T, x * y ≠ y * x) ∧ Subgroup.centralizer (T : Set (ReeGroup m hv)) = ⊥ ∧
      M = Subgroup.normalizer T := by
  have hA := reeAx m hv
  haveI := hA.finite
  haveI := isSimpleGroup_ree m hv
  exact hloc.exists_simple_normal_of_isCoatom hA.not_sixteen_dvd hM
    (ne_bot_of_isNonLocalIn m hv hloc)

end CDCompact.ReeKleidman
