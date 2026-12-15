/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Carrier
import CDCompact.FiniteSimpleGroups.Ree.Std.Eight
import CDCompact.FiniteSimpleGroups.Ree.Std.ThreeNorm
import CDCompact.FiniteSimpleGroups.Ree.Rep.HullArith
import CDCompact.FiniteSimpleGroups.RankOne.Prop67Arith

/-!
# `ReeStd` from AxiomMath/CFSG, [Kl, Thm C] and the torus rows

`reeStd_of (hA : ReeAx G m) (hK : ReeMaxCover G m) (S : TorusStd G m) : ReeStd G m`, with
* `M1 = N(U)`, `M1P = U`, `M1T = T` (Borel, Axiom); `M2 = C(x₀)`, `M2Z = ⟨x₀⟩` (Ward, Axiom);
  `M3 = N(V_L)`, `M3V = V_L` (`Four.lean`, `Eight.lean`); `syl2_elem`, `syl2_nrm` (`Eight.lean`);
  the torus rows from `S : TorusStd` (Ward + cyclic tori), `three_norm_even` from `h3`;
* `max_cover` from the intrinsic [Kl, Thm C] (`ReeMaxCover`): row 1 by Sylow's theorem, row 2 by
  one class of involutions, row 3 by one class of four-groups (`InvData.four_conj`), rows 4–5 by
  `torus_conj` (a Sylow `r` of `A`, `r ∣ q ± s + 1`, is conjugated into `C±`; then
  `A ≤ C(R) ≤ N(R) = M±` and `A = C±`, the normal Hall subgroup), row 6 unchanged.

Applied to TauCeti's carrier in `ReeKleidman.reeStdExt` (tori and `three_norm_even` from
Ward).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one mem_conjugateBy normalizer_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep
open scoped MatrixGroups

namespace CDCompact.ReeStdProof

variable {G : Type} [Group G] {m : ℕ}
/-- **Tori are conjugate.** A commutative `A` with `|A| = |C|`, `C ⊴ M` a normal subgroup of
index `6`, `(|C|, 6) = 1`, `N(P) = M` for `1 ≠ P ≤ C`, and `|C|` prime to its index in `G`,
satisfies `N(A) = g M g⁻¹`. -/
theorem torus_conj [Finite G] {M C A : Subgroup G} (hCle : C ≤ M) (hCn : (C.subgroupOf M).Normal)
    (hcard : Nat.card M = 6 * Nat.card C) (hcop : Nat.Coprime (Nat.card C) 6)
    (hnrm : ∀ P : Subgroup G, P ≤ C → P ≠ ⊥ → Subgroup.normalizer (P : Set G) = M) (hC1 : 1 < Nat.card C) {k : ℕ}
    (hG : Nat.card G = Nat.card C * k) (hk : ∀ r : ℕ, r.Prime → r ∣ Nat.card C → ¬ r ∣ k)
    (hA : Nat.card A = Nat.card C) (hAc : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x) :
    ∃ g : G, Subgroup.normalizer (A : Set G) = conjugateBy g M := by
  obtain ⟨r, hr, hrC⟩ := Nat.exists_prime_and_dvd (show Nat.card C ≠ 1 by omega)
  haveI : Fact r.Prime := ⟨hr⟩
  have hC0 : Nat.card C ≠ 0 := by omega
  obtain ⟨SA⟩ : Nonempty (Sylow r A) := inferInstance
  obtain ⟨SC⟩ : Nonempty (Sylow r C) := inferInstance
  set R := (SA : Subgroup A).map A.subtype
  set P := (SC : Subgroup C).map C.subtype
  have hR : Nat.card R = r ^ (Nat.card C).factorization r := by
    rw [Subgroup.card_map_of_injective A.subtype_injective, Sylow.card_eq_multiplicity, hA]
  have hP : Nat.card P = r ^ (Nat.card C).factorization r := by
    rw [Subgroup.card_map_of_injective C.subtype_injective, Sylow.card_eq_multiplicity]
  have hPC : P ≤ C := Subgroup.map_subtype_le _
  have hRA : R ≤ A := Subgroup.map_subtype_le _
  have hv : 1 ≤ (Nat.card C).factorization r := hr.factorization_pos_of_dvd hC0 hrC
  -- a Sylow `r` of `C` is a Sylow `r` of `G`
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := r) (St := ⊤) (P := P) (Q := R) le_top
    (IsPGroup.of_card hP) (k := ordCompl[r] (Nat.card C) * k)
    (by rw [Subgroup.card_top, hG, hP, ← mul_assoc, Nat.ordProj_mul_ordCompl_eq_self])
    (by
      intro hd
      rcases (Nat.Prime.dvd_mul hr).mp hd with h | h
      · exact Nat.not_dvd_ordCompl hr hC0 h
      · exact hk r hr hrC h)
    (IsPGroup.of_card hR) le_top
  -- conjugate back: `R' = g⁻¹ R g ≤ C`, `A' = g⁻¹ A g`
  set R' := conjugateBy g⁻¹ R
  set A' := conjugateBy g⁻¹ A
  have hR'C : R' ≤ C := by
    intro x hx
    rw [mem_conjugateBy, inv_inv] at hx
    have := hg hx
    rw [mem_conjugateBy] at this
    apply hPC
    simpa [mul_assoc] using this
  have hR'ne : R' ≠ ⊥ := by
    intro h
    have := card_conjugateBy g⁻¹ R
    rw [show conjugateBy g⁻¹ R = R' from rfl, h, Subgroup.card_bot, hR] at this
    have := Nat.one_lt_pow (by omega : (Nat.card C).factorization r ≠ 0) hr.one_lt
    omega
  have hA'c : ∀ x ∈ A', ∀ y ∈ A', x * y = y * x := by
    intro x hx y hy
    rw [mem_conjugateBy, inv_inv] at hx hy
    have := hAc _ hx _ hy
    calc x * y = g⁻¹ * ((g * x * g⁻¹) * (g * y * g⁻¹)) * g := by group
      _ = g⁻¹ * ((g * y * g⁻¹) * (g * x * g⁻¹)) * g := by rw [this]
      _ = y * x := by group
  have hR'A' : R' ≤ A' := conjugateBy_mono hRA
  have hA'M : A' ≤ M := by
    rw [← hnrm R' hR'C hR'ne]
    intro x hx
    apply Subgroup.centralizer_le_normalizer
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact hA'c _ (hR'A' hy) _ hx
  have hA'card : Nat.card A' = Nat.card C := by rw [card_conjugateBy, hA]
  -- `A' ≤ C`: the image of `A'` in `M/C` has order prime to `6`
  have hA'C : A' ≤ C := by
    intro x hx
    set N := C.subgroupOf M
    have hNc : Nat.card N = Nat.card C :=
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hCle).toEquiv
    have hQc : Nat.card (M ⧸ N) = 6 := by
      have := Subgroup.card_eq_card_quotient_mul_card_subgroup N
      rw [hcard, hNc] at this
      have hpos : 0 < Nat.card C := Nat.card_pos
      nlinarith
    set y : M ⧸ N := QuotientGroup.mk (⟨x, hA'M hx⟩ : M)
    have h1 : orderOf y ∣ 6 := hQc ▸ orderOf_dvd_natCard y
    have h2 : orderOf y ∣ Nat.card C := by
      have := orderOf_map_dvd (QuotientGroup.mk' N) (⟨x, hA'M hx⟩ : M)
      rw [Subgroup.orderOf_mk] at this
      exact this.trans (hA'card ▸ Subgroup.orderOf_dvd_natCard A' hx)
    have hy1 : orderOf y = 1 := Nat.eq_one_of_dvd_coprimes hcop h2 h1
    rw [orderOf_eq_one_iff, QuotientGroup.eq_one_iff] at hy1
    exact hy1
  have hA'eq : A' = C := Subgroup.eq_of_le_of_card_ge hA'C (by rw [hA'card])
  have hAeq : A = conjugateBy g C := by
    rw [← hA'eq, ← conjugateBy_mul, mul_inv_cancel, conjugateBy_one]
  have hCne : C ≠ ⊥ := by
    intro h; rw [h, Subgroup.card_bot] at hC1; omega
  refine ⟨g, ?_⟩
  rw [hAeq, normalizer_conjugateBy, hnrm C le_rfl hCne]

/-- The torus rows of `ReeStd` built
from Ward's tori (`TorusFacts`) and the cyclicity clause of `ReeMaxCover` (`TorusStd.of`). -/
structure TorusStd (G : Type) [Group G] (m : ℕ) where
  Mp : Subgroup G
  Mm : Subgroup G
  MpC : Subgroup G
  MmC : Subgroup G
  card_Mp : Nat.card Mp = 6 * (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1)
  card_Mm : Nat.card Mm = 6 * (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1)
  Mp_solvable : Group.IsSolvable Mp
  Mm_solvable : Group.IsSolvable Mm
  MpC_le : MpC ≤ Mp
  MmC_le : MmC ≤ Mm
  MpC_normal : (MpC.subgroupOf Mp).Normal
  MmC_normal : (MmC.subgroupOf Mm).Normal
  MpC_comm : ∀ x ∈ MpC, ∀ y ∈ MpC, x * y = y * x
  MmC_comm : ∀ x ∈ MmC, ∀ y ∈ MmC, x * y = y * x
  card_MpC : Nat.card MpC = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1
  card_MmC : Nat.card MmC = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1
  Mp_action : ∃ c ∈ Mp, orderOf c = 6 ∧ ∃ Q : ℕ, 1 ≤ Q ∧ (∀ x ∈ MpC, c * x * c⁻¹ = x ^ Q) ∧
    ∀ i, 1 ≤ i → i ≤ 5 → ∀ x ∈ MpC, x ^ (Q ^ i) = x → x = 1
  Mm_action : ∃ c ∈ Mm, orderOf c = 6 ∧ ∃ Q : ℕ, 1 ≤ Q ∧ (∀ x ∈ MmC, c * x * c⁻¹ = x ^ Q) ∧
    ∀ i, 1 ≤ i → i ≤ 5 → ∀ x ∈ MmC, x ^ (Q ^ i) = x → x = 1
  Mp_normalizer : ∀ P : Subgroup G, P ≤ MpC → P ≠ ⊥ → Subgroup.normalizer (P : Set G) = Mp
  Mm_normalizer : ∀ P : Subgroup G, P ≤ MmC → P ≠ ⊥ → Subgroup.normalizer (P : Set G) = Mm

/-- `TorusStd` from Ward's tori and cyclic tori. -/
noncomputable def TorusStd.of [Finite G]
    (hT : TorusFacts G (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) ∧
      TorusFacts G (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1))
    (hcyc : ∀ A : Subgroup G, (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) →
      (Nat.card A = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨
        Nat.card A = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) → IsCyclic A) : TorusStd G m :=
  let hp := hT.1.rows fun A hA hc => hcyc A hA (Or.inl hc)
  let hm := hT.2.rows fun A hA hc => hcyc A hA (Or.inr hc)
  have sp := hp.choose_spec.choose_spec
  have sm := hm.choose_spec.choose_spec
  { Mp := hp.choose
    Mm := hm.choose
    MpC := hp.choose_spec.choose
    MmC := hm.choose_spec.choose
    card_Mp := sp.1
    card_Mm := sm.1
    Mp_solvable := sp.2.1
    Mm_solvable := sm.2.1
    MpC_le := sp.2.2.1
    MmC_le := sm.2.2.1
    MpC_normal := sp.2.2.2.1
    MmC_normal := sm.2.2.2.1
    MpC_comm := sp.2.2.2.2.1
    MmC_comm := sm.2.2.2.2.1
    card_MpC := sp.2.2.2.2.2.1
    card_MmC := sm.2.2.2.2.2.1
    Mp_action := sp.2.2.2.2.2.2.1
    Mm_action := sm.2.2.2.2.2.2.1
    Mp_normalizer := sp.2.2.2.2.2.2.2
    Mm_normalizer := sm.2.2.2.2.2.2.2 }

/-- Row 4–5 of `max_cover`: a commutative `A` of order `q + s + 1` normalizes to a conjugate of
`Mp`. -/
theorem torus_conj_plus (hA : ReeAx G m) (S : TorusStd G m) {A : Subgroup G}
    (hAc : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x)
    (hcard : Nat.card A = 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) : ∃ g : G, Subgroup.normalizer (A : Set G) = conjugateBy g S.Mp := by
  haveI := hA.finite
  refine torus_conj S.MpC_le S.MpC_normal (by rw [S.card_Mp, S.card_MpC])
    (by rw [S.card_MpC]; exact Ree67.coprime_six_plus m) S.Mp_normalizer
    (by rw [S.card_MpC]; exact Nat.lt_add_of_pos_left (by positivity))
    (k := (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) * (3 ^ (2 * m + 1) - 1) *
      (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1)) (by rw [hA.card_G, S.card_MpC]; exact card_G_eq_plus m)
    ?_ (by rw [hcard, S.card_MpC]) hAc
  intro r hr hrC
  rw [S.card_MpC] at hrC
  exact not_dvd_index_plus hr (by rw [qq_eq]; exact hrC.mul_right _) hrC

theorem torus_conj_minus (hA : ReeAx G m) (S : TorusStd G m) {A : Subgroup G}
    (hAc : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x)
    (hcard : Nat.card A = 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) : ∃ g : G, Subgroup.normalizer (A : Set G) = conjugateBy g S.Mm := by
  haveI := hA.finite
  have hs : 3 ^ (m + 1) < 3 ^ (2 * m + 1) :=
    Nat.pow_lt_pow_right (by norm_num) (by have := hA.one_le; omega)
  refine torus_conj S.MmC_le S.MmC_normal (by rw [S.card_Mm, S.card_MmC])
    (by rw [S.card_MmC]; exact Ree67.coprime_six_minus m) S.Mm_normalizer
    (by rw [S.card_MmC]; omega)
    (k := (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) * (3 ^ (2 * m + 1) - 1) *
      (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1)) (by rw [hA.card_G, S.card_MmC]; exact card_G_eq_minus m)
    ?_ (by rw [hcard, S.card_MmC]) hAc
  intro r hr hrC
  rw [S.card_MmC] at hrC
  exact not_dvd_index_minus hr (by rw [qq_eq]; exact hrC.mul_left _) hrC

/-- `C(g⁻¹ x g) = g⁻¹ C(x) g`. -/
lemma centralizer_conj (g x : G) :
    Subgroup.centralizer {g⁻¹ * x * g} = conjugateBy g⁻¹ (Subgroup.centralizer {x}) := by
  have := centralizer_singleton_mapE (MulAut.conj g⁻¹).symm x
  rw [MulEquiv.symm_symm] at this
  rw [show g⁻¹ * x * g = MulAut.conj g⁻¹ x by simp]
  exact this

/-- `max_cover` from the intrinsic [Kl, Thm C]. -/
theorem max_cover_of (hA : ReeAx G m) (hK : ReeMaxCover G m) (S : TorusStd G m)
    (D : InvData G m) (F : FourData D) {U : Subgroup G} (hU : Nat.card U = (rq m) ^ 3)
    (M : Subgroup G) (hM : IsCoatom M) :
    (∃ g : G, M = conjugateBy g (Subgroup.normalizer (U : Set G))) ∨ (∃ g : G, M = conjugateBy g (Subgroup.centralizer {D.x₀})) ∨
    (∃ g : G, M = conjugateBy g (Subgroup.normalizer (F.VL : Set G))) ∨ (∃ g : G, M = conjugateBy g S.Mp) ∨
    (∃ g : G, M = conjugateBy g S.Mm) ∨ IsReeSubfieldType m M := by
  haveI := hA.finite
  rcases hK.1 M hM with ⟨P, hP, rfl⟩ | ⟨t, ht, rfl⟩ | ⟨V, hV, hV2, rfl⟩ | ⟨A, hAc, hAcard, rfl⟩ | h5
  · -- row 1: Sylow `3`
    left
    haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    have hp : ∀ {X : Subgroup G}, Nat.card X = (rq m) ^ 3 → IsPGroup 3 X := fun hX =>
      IsPGroup.of_card (n := 3 * (2 * m + 1)) (by rw [hX, rq, ← pow_mul, mul_comm])
    obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 3) (St := ⊤) (P := U) (Q := P) le_top
      (hp hU) (k := ((rq m) ^ 3 + 1) * (rq m - 1))
      (by rw [Subgroup.card_top, hA.card_G, hU]; ring) (not_three_dvd m) (hp hP) le_top
    have heq : P = conjugateBy g U :=
      Subgroup.eq_of_le_of_card_ge hg (by rw [card_conjugateBy, hU, hP])
    exact ⟨g, by rw [heq, normalizer_conjugateBy]⟩
  · -- row 2: one class of involutions
    right; left
    obtain ⟨g, hg⟩ := D.conj t ht
    have ht' : t = g⁻¹ * D.x₀ * g := by rw [← hg]; group
    exact ⟨g⁻¹, by rw [ht', centralizer_conj]⟩
  · -- row 3: one class of four-groups
    right; right; left
    have hV4 : Subgroup.IsFourGroup V := ⟨hV, fun v hv => by rw [← sq]; exact hV2 v hv⟩
    obtain ⟨g, hg⟩ := D.four_conj F.four_VL hV4
    exact ⟨g, by rw [hg]; exact normalizer_conjugateBy g F.VL⟩
  · -- rows 4–5: tori
    rcases hAcard with h | h
    · right; right; right; left
      obtain ⟨g, hg⟩ := torus_conj_plus hA S hAc h
      exact ⟨g, hg⟩
    · right; right; right; right; left
      obtain ⟨g, hg⟩ := torus_conj_minus hA S hAc h
      exact ⟨g, hg⟩
  · right; right; right; right; right
    exact h5

/-- **`ReeStd` from `ReeAx` (AxiomMath/CFSG), `ReeMaxCover` ([Kl, Thm C]) and `ReeTorusStd`.** -/
noncomputable def reeStd_of (hA : ReeAx G m) (hK : ReeMaxCover G m) (S : TorusStd G m)
    (h3 : ReeThreeNormEven G) :
    ReeStd G m :=
  haveI := hA.finite
  let D := hA.invData
  let F := (exists_fourData hA D).some
  let U := hA.borel.choose
  let T := hA.borel.choose_spec.choose
  have hb := hA.borel.choose_spec.choose_spec
  { one_le := hA.one_le
    card_G := hA.card_G
    M1 := Subgroup.normalizer (U : Set G)
    M2 := Subgroup.centralizer {D.x₀}
    M3 := Subgroup.normalizer (F.VL : Set G)
    Mp := S.Mp
    Mm := S.Mm
    M2Z := Subgroup.zpowers D.x₀
    MpC := S.MpC
    MmC := S.MmC
    card_M1 := hb.2.1
    card_M2 := D.card_C
    card_M3 := F.card_nrm_VL hA
    card_Mp := S.card_Mp
    card_Mm := S.card_Mm
    max_cover := max_cover_of hA hK S D F hb.1
    M1_solvable := hb.2.2.1
    M3_solvable := F.isSolvable_nrm_VL hA
    Mp_solvable := S.Mp_solvable
    Mm_solvable := S.Mm_solvable
    M2Z_le := Subgroup.zpowers_le.mpr (Subgroup.mem_centralizer_singleton_iff.mpr rfl)
    card_M2Z := D.card_zpowers
    M2_centralizer := by rw [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure]
    MpC_le := S.MpC_le
    MmC_le := S.MmC_le
    MpC_normal := S.MpC_normal
    MmC_normal := S.MmC_normal
    MpC_comm := S.MpC_comm
    MmC_comm := S.MmC_comm
    card_MpC := S.card_MpC
    card_MmC := S.card_MmC
    Mp_action := S.Mp_action
    Mm_action := S.Mm_action
    Mp_normalizer := S.Mp_normalizer
    Mm_normalizer := S.Mm_normalizer
    M1P := U
    M1T := T
    M1P_le := Subgroup.le_normalizer
    M1P_normal := Subgroup.normal_in_normalizer
    card_M1P := hb.1
    M1T_le := hb.2.2.2.2.1
    M1T_comm := hb.2.2.2.2.2.2
    card_M1T := hb.2.2.2.2.2.1
    M1_TI := hb.2.2.2.1
    three_norm_even := h3
    M3V := F.VL
    card_M3V := F.card_VL
    nrm_M3V := rfl
    syl2_elem := hA.elem_of_card_eight
    syl2_nrm := card_nrm_eight hA }

end CDCompact.ReeStdProof
