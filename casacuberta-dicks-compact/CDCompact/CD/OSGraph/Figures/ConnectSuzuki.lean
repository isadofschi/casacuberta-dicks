/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.ConnectEven
import CDCompact.OS.S3.Examples.TableSuzuki
import CDCompact.Shared.Data.Fin.Cases

/-!
# How the orbits connect for `Sz(q)` ([SC25, Prop. 3.10])

Let `D : SuzukiData G q r` with `8 ≤ q`, and let `K` be an OS complex (`OSCx K`) whose edge
orbits are those of [OS02, Example 3.7]: one orbit `G eT` with stabilizers conjugate to `T`, two
distinct orbits `G eρ₁`, `G eρ₂` with stabilizers conjugate to `⟨ρ⟩ ≅ C₄`, and one orbit `G eσ`
with stabilizers conjugate to `⟨σ⟩ = ⟨ρ²⟩ ≅ C₂` (`SuzukiEdgeTypes`). Write `τB, τN, τ₊, τ₋` for
the types of the vertices with stabilizer `B, N, Mp, Mm` (`|Mp| = 4 (q + r + 1)`,
`|Mm| = 4 (q - r + 1)`).

* `connectSuzuki`: some `OSCx` rewiring of `K` (at most three slides) has the pattern of
  [SC25, Figure 1] for `Sz(q)` (`FigureSuzuki`): `B –T– N`, `N –C₂– M₊`, and the two
  `C₄`-orbits are `M₊ – M₋` and `M₋ – B` (in some order).
* `howOrbitsConnect_suzuki`: the same, stated as an implication between existence statements,
  to be composed with Example 3.7.

Proof:
* the `T`-orbit: pattern lemma in `X^T` with `τ = τN` (`patT`); the remaining types
  `M±` are excluded by `gcd(q - 1, 4 (q ± r + 1)) = 1`. This also excludes `B – B`;
* the `C₄`-orbits: two-orbit lemma in `X^{⟨ρ⟩}` (types `B, M₊, M₋`; not `N` since
  `4 ∤ 2 (q - 1)`), three survivors; slides as in the even case with `(Dm, Dp) ↦ (M₊, M₋)`
  (`rhoPart`), using the leaf facts `M±' ⊓ N(⟨ρ⟩) = ⟨ρ⟩` (`sn_transport` from `MpR_cent`,
  `MmR_cent` and the Sylow conjugacy `inside_ρ`);
* the `C₂`-orbit: PL in `X^{⟨σ⟩}` with `τ = τN` (the `C₄`-patterns now omit `τN`), then the
  leaf lemma (`N' ⊓ S = ⟨σ⟩`) and a path slide of the other end to a `σ`-fixed `M₊` vertex
  (`stepSigma`).

The generic slide steps (`gstepP3`, `gstepP1`, `gfromB`) are stated for an arbitrary
stabilizer `C` and arbitrary types; they reuse `slideC` from `ConnectEven`.

No hypothesis beyond `SuzukiData`, `8 ≤ q`, `[Finite G]` is used.

## Source

[SC25, Prop. 3.10], case `Sz(q)`, on the complex of [OS02, Ex. 3.7]. For the `C_{q−1}` orbit, the
endpoints `M_±` are excluded by `q − 1 ∤ 4(q ± r + 1)`, and `B–B` by the pattern lemma `patT`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mul conjugateBy_one)
open Set MulAction CDCompact.Comb CDCompact.OSChain

namespace CDCompact.OSExamples

open CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-! ### Edge-orbit data and the figure -/

/-- **Edge orbits of [OS02, Example 3.7]**: one orbit `G eT` with stabilizers conjugate to `T`,
two distinct orbits `G eρ₁, G eρ₂` with stabilizers conjugate to `⟨ρ⟩`, one orbit `G eσ` with
stabilizers conjugate to `⟨ρ²⟩`, and no other orbit. -/
structure SuzukiEdgeTypes {q r : ℕ} (D : SuzukiData G q r) (K : CombComplex G)
    (eT eρ₁ eρ₂ eσ : K.E) : Prop where
  stab_eT : ∃ g : G, stabilizer G eT = conjugateBy g D.T
  stab_eρ₁ : ∃ g : G, stabilizer G eρ₁ = conjugateBy g (Subgroup.zpowers D.ρ)
  stab_eρ₂ : ∃ g : G, stabilizer G eρ₂ = conjugateBy g (Subgroup.zpowers D.ρ)
  stab_eσ : ∃ g : G, stabilizer G eσ = conjugateBy g (Subgroup.zpowers (D.ρ ^ 2))
  ne₁₂ : K.eorb eρ₁ ≠ K.eorb eρ₂
  orbits : ∀ e : K.E, K.eorb e = K.eorb eT ∨ K.eorb e = K.eorb eρ₁ ∨ K.eorb e = K.eorb eρ₂ ∨
    K.eorb e = K.eorb eσ

/-- **The pattern of [SC25, Figure 1] for `Sz(q)`**: `B –T– N`, `N –C₂– M₊`, and the two
`C₄`-orbits are `M₊ – M₋` and `M₋ – B` (in some order). Here `vB, vN, vp, vm` are vertices of
the four types (`vp` of type `Mp`, `|Mp| = 4 (q + r + 1)`; `vm` of type `Mm`). -/
def FigureSuzuki (K : CombComplex G) (jT j₁ j₂ jσ : orbitRel.Quotient G K.E)
    (vB vN vp vm : K.V) : Prop :=
  K.pattern jT = s(K.vtype vB, K.vtype vN) ∧ K.pattern jσ = s(K.vtype vN, K.vtype vp) ∧
    ((K.pattern j₁ = s(K.vtype vp, K.vtype vm) ∧ K.pattern j₂ = s(K.vtype vm, K.vtype vB)) ∨
      (K.pattern j₁ = s(K.vtype vm, K.vtype vB) ∧ K.pattern j₂ = s(K.vtype vp, K.vtype vm)))

namespace ConnectSuzuki

open ConnectEven

/-! ### Generic slide steps (as in `ConnectEven`, for an arbitrary stabilizer `C`) -/

section Generic

variable [Finite G] {K : CombComplex G}

/-- **`P3 → P2`**: if `G ea = tB–tm` (`G_{ea} = C`) and `G eb = tB–tp`, slide the `tB`-end of
`ea` (fixed end: its `tm`-leaf) to a `C`-fixed vertex `w` of type `tp`. -/
theorem gstepP3 (hK : OSCx K) {C : Subgroup G} {tB tm tp : orbitRel.Quotient G K.V}
    (hmB : tm ≠ tB) (hmp : tm ≠ tp)
    (L1m : ∀ x : K.V, (∀ h ∈ C, h • x = x) → K.vtype x = tm → stabilizer G x ⊓ Subgroup.normalizer (C : Set G) ≤ C)
    {w : K.V} (hw : ∀ h ∈ C, h • w = w) (hwt : K.vtype w = tp)
    {ea eb : K.E} (hea : stabilizer G ea = C)
    (hall : ∀ e ∈ K.FE C, K.eorb e = K.eorb ea ∨ K.eorb e = K.eorb eb)
    (hpa : K.pattern (K.eorb ea) = s(tB, tm)) (hpb : K.pattern (K.eorb eb) = s(tB, tp)) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb ea → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb ea) = s(tm, tp) := by
  obtain ⟨R, hR, hoth, hself⟩ := slideC hK hea hmB (by rw [hpa, Sym2.eq_swap]) L1m
    (fun e he hτ => by
      rcases hall e he with h | h
      · exact h
      · exact (ce_not_end (by rw [h]; exact hpb) hmB hmp hτ).elim)
    hw (by rw [hwt]; exact hmp.symm)
  exact ⟨R, hR, hoth, by rw [hself, hwt]⟩

/-- **`P1 → P3`**: if `G ea = tB–tm` and `G eb = tm–tp` (`G_{eb} = C`), slide the `tm`-end of
`eb` (fixed end: its `tp`-leaf) to a `C`-fixed vertex `vB` of type `tB`. -/
theorem gstepP1 (hK : OSCx K) {C : Subgroup G} {tB tm tp : orbitRel.Quotient G K.V}
    (hpB : tp ≠ tB) (hpm : tp ≠ tm)
    (L1p : ∀ x : K.V, (∀ h ∈ C, h • x = x) → K.vtype x = tp → stabilizer G x ⊓ Subgroup.normalizer (C : Set G) ≤ C)
    {vB : K.V} (hvB : ∀ h ∈ C, h • vB = vB) (hvBt : K.vtype vB = tB)
    {ea eb : K.E} (heb : stabilizer G eb = C)
    (hall : ∀ e ∈ K.FE C, K.eorb e = K.eorb ea ∨ K.eorb e = K.eorb eb)
    (hpa : K.pattern (K.eorb ea) = s(tB, tm)) (hpb : K.pattern (K.eorb eb) = s(tm, tp)) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb eb → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb eb) = s(tB, tp) := by
  obtain ⟨R, hR, hoth, hself⟩ := slideC hK heb hpm (by rw [hpb, Sym2.eq_swap]) L1p
    (fun e he hτ => by
      rcases hall e he with h | h
      · exact (ce_not_end (by rw [h]; exact hpa) hpB hpm hτ).elim
      · exact h)
    hvB (by rw [hvBt]; exact hpB.symm)
  exact ⟨R, hR, hoth, by rw [hself, hvBt, Sym2.eq_swap]⟩

/-- From `G ea = tB–tm` and `G eb ∈ {tB–tp, tm–tp}` to `G ea = tm–tp`, `G eb = tp–tB`, by at
most two slides. -/
theorem gfromB (hK : OSCx K) {C : Subgroup G} {tB tm tp : orbitRel.Quotient G K.V}
    (hmB : tm ≠ tB) (hmp : tm ≠ tp) (hpB : tp ≠ tB)
    (L1m : ∀ x : K.V, (∀ h ∈ C, h • x = x) → K.vtype x = tm → stabilizer G x ⊓ Subgroup.normalizer (C : Set G) ≤ C)
    (L1p : ∀ x : K.V, (∀ h ∈ C, h • x = x) → K.vtype x = tp → stabilizer G x ⊓ Subgroup.normalizer (C : Set G) ≤ C)
    {vB : K.V} (hvB : ∀ h ∈ C, h • vB = vB) (hvBt : K.vtype vB = tB)
    {w : K.V} (hw : ∀ h ∈ C, h • w = w) (hwt : K.vtype w = tp)
    {ea eb : K.E} (hea : stabilizer G ea = C) (heb : stabilizer G eb = C)
    (hab : K.eorb ea ≠ K.eorb eb)
    (hall : ∀ e ∈ K.FE C, K.eorb e = K.eorb ea ∨ K.eorb e = K.eorb eb)
    (hpa : K.pattern (K.eorb ea) = s(tB, tm))
    (hpb : K.pattern (K.eorb eb) = s(tB, tp) ∨ K.pattern (K.eorb eb) = s(tm, tp)) :
    ∃ R : Rewire K, OSCx R.cx ∧
      (∀ j, j ≠ K.eorb ea → j ≠ K.eorb eb → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb ea) = s(tm, tp) ∧ R.cx.pattern (K.eorb eb) = s(tp, tB) := by
  rcases hpb with hpb | hpb
  · obtain ⟨R, hR, hoth, hself⟩ := gstepP3 hK hmB hmp L1m hw hwt hea hall hpa hpb
    exact ⟨R, hR, fun j hj _ => hoth j hj, hself,
      (hoth _ hab.symm).trans (hpb.trans Sym2.eq_swap)⟩
  · obtain ⟨R₁, hR₁, hoth₁, hself₁⟩ := gstepP1 hK hpB hmp.symm L1p hvB hvBt heb hall hpa hpb
    obtain ⟨R₂, hR₂, hoth₂, hself₂⟩ :=
      gstepP3 (K := R₁.cx) hR₁ hmB hmp L1m hw hwt hea hall ((hoth₁ _ hab).trans hpa) hself₁
    exact ⟨Rewire.flat R₂, hR₂, fun j hja hjb => (hoth₂ j hja).trans (hoth₁ j hjb), hself₂,
      (hoth₂ _ hab.symm).trans (hself₁.trans Sym2.eq_swap)⟩

end Generic

/-! ### Group facts (orders, Lagrange, coprimality) -/

section Facts

variable {q r : ℕ} (D : SuzukiData G q r) [Finite G]

lemma cs_T_not_le_cjρ (hq : 8 ≤ q) (g : G) : ¬ D.T ≤ conjugateBy g (Subgroup.zpowers D.ρ) := by
  intro h
  have := Subgroup.card_le_of_le h
  rw [card_conjugateBy, D.card_zρ, D.card_T] at this
  omega

lemma cs_T_not_le_cjσ (hq : 8 ≤ q) (g : G) : ¬ D.T ≤ conjugateBy g (Subgroup.zpowers (D.ρ ^ 2)) := by
  intro h
  have := Subgroup.card_le_of_le h
  rw [card_conjugateBy, D.card_zσ, D.card_T] at this
  omega

lemma cs_ρ_not_le_cjσ (g : G) : ¬ Subgroup.zpowers D.ρ ≤ conjugateBy g (Subgroup.zpowers (D.ρ ^ 2)) := by
  intro h
  have := Subgroup.card_le_of_le h
  rw [card_conjugateBy, D.card_zσ, D.card_zρ] at this
  omega

lemma cs_ρ_not_le_cjT (hq : 8 ≤ q) (g : G) : ¬ Subgroup.zpowers D.ρ ≤ conjugateBy g D.T := by
  intro h
  have hd := Subgroup.card_dvd_of_le h
  rw [card_conjugateBy, D.card_zρ, D.card_T] at hd
  obtain ⟨k, hk⟩ := D.two_dvd_q
  obtain ⟨m, hm⟩ := hd
  omega

lemma cs_σ_not_le_cjT (hq : 8 ≤ q) (g : G) : ¬ Subgroup.zpowers (D.ρ ^ 2) ≤ conjugateBy g D.T := by
  intro h
  have hd := Subgroup.card_dvd_of_le h
  rw [card_conjugateBy, D.card_zσ, D.card_T] at hd
  obtain ⟨k, hk⟩ := D.two_dvd_q
  obtain ⟨m, hm⟩ := hd
  omega

lemma cs_ρ_not_le_cjN (hq : 8 ≤ q) (g : G) : ¬ Subgroup.zpowers D.ρ ≤ conjugateBy g D.N := by
  intro h
  have hd := Subgroup.card_dvd_of_le h
  rw [card_conjugateBy, D.card_zρ, D.card_N] at hd
  obtain ⟨k, hk⟩ := D.two_dvd_q
  obtain ⟨m, hm⟩ := hd
  omega

lemma cs_T_not_le_cjMp (hq : 8 ≤ q) (g : G) : ¬ D.T ≤ conjugateBy g D.Mp := by
  intro h
  have hd := Subgroup.card_dvd_of_le h
  rw [card_conjugateBy, D.card_Mp, D.card_T] at hd
  have h5 := Nat.le_of_dvd (by norm_num) (D.coprime_p.dvd_of_dvd_mul_right hd)
  omega

lemma cs_T_not_le_cjMm (hq : 8 ≤ q) (g : G) : ¬ D.T ≤ conjugateBy g D.Mm := by
  intro h
  have hd := Subgroup.card_dvd_of_le h
  rw [card_conjugateBy, D.card_Mm, D.card_T] at hd
  have h5 := Nat.le_of_dvd (by norm_num) (D.coprime_m.dvd_of_dvd_mul_right hd)
  omega

end Facts

/-! ### Vertex types -/

section Vertices

variable {q r : ℕ} (D : SuzukiData G q r) [Finite G] {K : CombComplex G}

lemma cs_stab_cases (hK : OSCx K) (v : K.V) :
    (∃ g, stabilizer G v = conjugateBy g D.B) ∨ (∃ g, stabilizer G v = conjugateBy g D.N) ∨
      (∃ g, stabilizer G v = conjugateBy g D.Mp) ∨ ∃ g, stabilizer G v = conjugateBy g D.Mm := by
  obtain ⟨i, g, h⟩ := D.core.cover _ (hK.maxSolv_vertex v)
  rcases Fin.four_cases i with rfl | rfl | rfl | rfl
  · exact Or.inl ⟨g, h⟩
  · exact Or.inr (Or.inl ⟨g, h⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨g, h⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨g, h⟩))

lemma cs_vtype_ne (hK : OSCx K) {v w : K.V} {i j : Fin 4} (hij : i ≠ j)
    (hv : stabilizer G v = suzMax D.B D.N D.Mp D.Mm i)
    (hw : stabilizer G w = suzMax D.B D.N D.Mp D.Mm j) : K.vtype v ≠ K.vtype w := by
  intro h
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp h
  rw [hv, hw] at hg
  exact hij (D.core.nonconj g j i hg.symm).symm

omit [Finite G] in
lemma cs_fixed_le {H : Subgroup G} {v : K.V} (h : H ≤ stabilizer G v) :
    ∀ x ∈ H, x • v = v := fun _ hx => mem_stabilizer_iff.mp (h hx)

omit [Finite G] in
/-- An `H`-fixed vertex of the type of `v`, if `H` lies in a conjugate of `G_v`. -/
lemma cs_fixed_of_cj {H : Subgroup G} {v : K.V} {a : G} (h : H ≤ conjugateBy a (stabilizer G v)) :
    ∃ w : K.V, (∀ x ∈ H, x • w = w) ∧ K.vtype w = K.vtype v :=
  ⟨a • v, (MulAction.forall_smul_smul_eq_iff_le_conjugateBy H a v).mpr h, K.vtype_smul a v⟩

omit [Finite G] in
lemma cs_eorb_ne {e f : K.E} {X Y : Subgroup G} (he : stabilizer G e = X)
    (hf : stabilizer G f = Y) (h : ∀ g : G, ¬ X ≤ conjugateBy g Y) : K.eorb e ≠ K.eorb f := by
  intro hef
  obtain ⟨g, hg⟩ := ce_orbit_stab ⟨1, by rw [hf, conjugateBy_one]⟩ hef
  exact h g (by rw [← hg, he])

/-- (L1) of the leaf lemma for `⟨ρ⟩` at the vertices of type `Mp`(from `MpR_cent` and
the Sylow conjugacy `inside_ρ`). -/
lemma cs_L1_p (hq : 8 ≤ q) (hK : OSCx K) {vp : K.V} (hp : stabilizer G vp = D.Mp) :
    ∀ x : K.V, (∀ h ∈ Subgroup.zpowers D.ρ, h • x = x) → K.vtype x = K.vtype vp →
      stabilizer G x ⊓ Subgroup.normalizer (Subgroup.zpowers D.ρ : Set G) ≤ Subgroup.zpowers D.ρ := by
  intro x hx hxt
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp hxt
  obtain ⟨a, ha⟩ := D.MpR_conj
  have hin : Inside (Subgroup.zpowers D.ρ) D.MpR := D.inside_ρ hq ⟨a, Or.inl ha⟩ D.ρ_mem_MpR
  have e : stabilizer G x = conjugateBy (g * a⁻¹) D.MpR := by rw [hg, hp, ha, conjugateBy_mul, conjugateBy_inv_conjugateBy]
  have hle : Subgroup.zpowers D.ρ ≤ conjugateBy (g * a⁻¹) D.MpR := by rw [← e]; exact ce_le_stab hx
  rw [e, sn_transport D.MpR_cent hin hle]

/-- (L1) of the leaf lemma for `⟨ρ⟩` at the vertices of type `Mm`. -/
lemma cs_L1_m (hq : 8 ≤ q) (hK : OSCx K) {vm : K.V} (hm : stabilizer G vm = D.Mm) :
    ∀ x : K.V, (∀ h ∈ Subgroup.zpowers D.ρ, h • x = x) → K.vtype x = K.vtype vm →
      stabilizer G x ⊓ Subgroup.normalizer (Subgroup.zpowers D.ρ : Set G) ≤ Subgroup.zpowers D.ρ := by
  intro x hx hxt
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp hxt
  obtain ⟨a, ha⟩ := D.MmR_conj
  have hin : Inside (Subgroup.zpowers D.ρ) D.MmR := D.inside_ρ hq ⟨a, Or.inr ha⟩ D.ρ_mem_MmR
  have e : stabilizer G x = conjugateBy (g * a⁻¹) D.MmR := by rw [hg, hm, ha, conjugateBy_mul, conjugateBy_inv_conjugateBy]
  have hle : Subgroup.zpowers D.ρ ≤ conjugateBy (g * a⁻¹) D.MmR := by rw [← e]; exact ce_le_stab hx
  rw [e, sn_transport D.MmR_cent hin hle]

/-- (L1) of the leaf lemma for `⟨σ⟩` at the vertices of type `N` (`N' ⊓ S = ⟨σ⟩`). -/
lemma cs_L1_N (hq : 8 ≤ q) (hK : OSCx K) {vN : K.V} (hN : stabilizer G vN = D.N) :
    ∀ x : K.V, (∀ h ∈ Subgroup.zpowers (D.ρ ^ 2), h • x = x) → K.vtype x = K.vtype vN →
      stabilizer G x ⊓ Subgroup.normalizer (Subgroup.zpowers (D.ρ ^ 2) : Set G) ≤ Subgroup.zpowers (D.ρ ^ 2) := by
  intro x hx hxt
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp hxt
  rw [D.normalizer_sq]
  refine (D.inter_N_S hq (ce_le_stab hx (Subgroup.mem_zpowers _)) ?_).le
  rw [hg, card_conjugateBy, hN, D.card_N]

end Vertices

/-! ### The three steps -/

variable {q r : ℕ} (D : SuzukiData G q r) [Finite G] {K : CombComplex G}

/-- **The `T`-orbit** (PL in `X^T`, `τ = τN`). Excludes `B – B`. -/
theorem patT (hq : 8 ≤ q) (hK : OSCx K) {eT eρ₁ eρ₂ eσ : K.E}
    (hE : SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ) (hTe : stabilizer G eT = D.T) {vB vN : K.V}
    (hB : stabilizer G vB = D.B) (hN : stabilizer G vN = D.N) :
    K.pattern (K.eorb eT) = s(K.vtype vB, K.vtype vN) := by
  have hs : Group.IsSolvable D.T := by rw [← hTe]; exact hK.stab_edge_solvable eT
  have hNB : K.vtype vN ≠ K.vtype vB := cs_vtype_ne D hK (i := 1) (j := 0) (by decide) hN hB
  obtain ⟨-, -, -, τ', hτ', hpat, w, hw, hwτ⟩ :=
    hK.patternLemma (D.T_ne_bot hq) hs (j₀ := K.eorb eT) (τ := K.vtype vN)
      ⟨vN, cs_fixed_le (by rw [hN]; exact D.T_le_N), rfl⟩
      ⟨vB, cs_fixed_le (by rw [hB]; exact D.T_le_B), hNB.symm⟩
      (fun e he _ => by
        rcases hE.orbits e with h | h | h | h
        · exact h
        · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eρ₁ h
          exact (cs_T_not_le_cjρ D hq g (by rw [← hg]; exact ce_le_stabE he)).elim
        · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eρ₂ h
          exact (cs_T_not_le_cjρ D hq g (by rw [← hg]; exact ce_le_stabE he)).elim
        · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eσ h
          exact (cs_T_not_le_cjσ D hq g (by rw [← hg]; exact ce_le_stabE he)).elim)
  have : τ' = K.vtype vB := by
    subst hwτ
    rcases cs_stab_cases D hK w with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
    · exact ce_vtype_of hK (g := g) (by rw [hg, hB])
    · exact absurd (ce_vtype_of hK (g := g) (by rw [hg, hN])) hτ'
    · exact absurd (by rw [← hg]; exact ce_le_stab hw) (cs_T_not_le_cjMp D hq g)
    · exact absurd (by rw [← hg]; exact ce_le_stab hw) (cs_T_not_le_cjMm D hq g)
  rw [hpat, this, Sym2.eq_swap]

/-- `⟨ρ⟩`-fixed edges lie in the two `C₄`-orbits. -/
theorem hallRho (hq : 8 ≤ q) {eT eρ₁ eρ₂ eσ : K.E} (hE : SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ) :
    ∀ e ∈ K.FE (Subgroup.zpowers D.ρ), K.eorb e = K.eorb eρ₁ ∨ K.eorb e = K.eorb eρ₂ := by
  intro e he
  rcases hE.orbits e with h | h | h | h
  · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eT h
    exact (cs_ρ_not_le_cjT D hq g (by rw [← hg]; exact ce_le_stabE he)).elim
  · exact Or.inl h
  · exact Or.inr h
  · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eσ h
    exact (cs_ρ_not_le_cjσ D g (by rw [← hg]; exact ce_le_stabE he)).elim

/-- **The two `C₄`-orbits** (two-orbit lemma in `X^{⟨ρ⟩}`, types `B, M₊, M₋`, then at most two
slides): the `C₄` part of the figure. -/
theorem rhoPart (hq : 8 ≤ q) (hK : OSCx K) {eT eρ₁ eρ₂ eσ : K.E}
    (hE : SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ)
    (h₁ : stabilizer G eρ₁ = Subgroup.zpowers D.ρ) (h₂ : stabilizer G eρ₂ = Subgroup.zpowers D.ρ)
    {vB vN vp vm : K.V} (hB : stabilizer G vB = D.B) (_hN : stabilizer G vN = D.N)
    (hp : stabilizer G vp = D.Mp) (hm : stabilizer G vm = D.Mm) :
    ∃ R : Rewire K, OSCx R.cx ∧
      (∀ j, j ≠ K.eorb eρ₁ → j ≠ K.eorb eρ₂ → R.cx.pattern j = K.pattern j) ∧
      ((R.cx.pattern (K.eorb eρ₁) = s(K.vtype vp, K.vtype vm) ∧
          R.cx.pattern (K.eorb eρ₂) = s(K.vtype vm, K.vtype vB)) ∨
        (R.cx.pattern (K.eorb eρ₁) = s(K.vtype vm, K.vtype vB) ∧
          R.cx.pattern (K.eorb eρ₂) = s(K.vtype vp, K.vtype vm))) := by
  have hne : Subgroup.zpowers D.ρ ≠ ⊥ := D.zρ_ne_bot
  have hs : Group.IsSolvable (Subgroup.zpowers D.ρ) := by
    rw [← h₁]; exact hK.stab_edge_solvable eρ₁
  have hpB := cs_vtype_ne D hK (i := 2) (j := 0) (by decide) hp hB
  have hmB := cs_vtype_ne D hK (i := 3) (j := 0) (by decide) hm hB
  have hpm := cs_vtype_ne D hK (i := 2) (j := 3) (by decide) hp hm
  have hvB : ∀ h ∈ Subgroup.zpowers D.ρ, h • vB = vB :=
    cs_fixed_le (by rw [hB]; exact D.zρ_le_B)
  obtain ⟨a, ha⟩ := D.MpR_conj
  obtain ⟨b, hb⟩ := D.MmR_conj
  obtain ⟨wp, hwp, hwpt⟩ := cs_fixed_of_cj (K := K) (a := a)
    (show Subgroup.zpowers D.ρ ≤ conjugateBy a (stabilizer G vp) by
      rw [hp, ← ha]; exact Subgroup.zpowers_le.mpr D.ρ_mem_MpR)
  obtain ⟨wm, hwm, hwmt⟩ := cs_fixed_of_cj (K := K) (a := b)
    (show Subgroup.zpowers D.ρ ≤ conjugateBy b (stabilizer G vm) by
      rw [hm, ← hb]; exact Subgroup.zpowers_le.mpr D.ρ_mem_MmR)
  have hall := hallRho D hq hE
  have hall' : ∀ e ∈ K.FE (Subgroup.zpowers D.ρ),
      K.eorb e = K.eorb eρ₂ ∨ K.eorb e = K.eorb eρ₁ := fun e he => (hall e he).symm
  have htypes : ∀ v : K.V, (∀ h ∈ Subgroup.zpowers D.ρ, h • v = v) →
      K.vtype v = K.vtype vB ∨ K.vtype v = K.vtype vp ∨ K.vtype v = K.vtype vm := by
    intro v hv
    rcases cs_stab_cases D hK v with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
    · exact Or.inl (ce_vtype_of hK (g := g) (by rw [hg, hB]))
    · exact (cs_ρ_not_le_cjN D hq g (by rw [← hg]; exact ce_le_stab hv)).elim
    · exact Or.inr (Or.inl (ce_vtype_of hK (g := g) (by rw [hg, hp])))
    · exact Or.inr (Or.inr (ce_vtype_of hK (g := g) (by rw [hg, hm])))
  obtain ⟨hne₁₂, c1, c2⟩ := hK.twoOrbitLemma hne hs
    ⟨eρ₁, ce_fixed_of_stab h₁, rfl⟩ ⟨eρ₂, ce_fixed_of_stab h₂, rfl⟩ hall
    hpB.symm hmB.symm hpm htypes ⟨vB, hvB, rfl⟩ ⟨wp, hwp, hwpt⟩ ⟨wm, hwm, hwmt⟩
  have L1p := cs_L1_p D hq hK hp
  have L1m := cs_L1_m D hq hK hm
  -- `gfromB` with `(tB, tm, tp) = (B, Mp, Mm)`
  have go : ∀ {ea eb : K.E}, stabilizer G ea = Subgroup.zpowers D.ρ →
      stabilizer G eb = Subgroup.zpowers D.ρ → K.eorb ea ≠ K.eorb eb →
      (∀ e ∈ K.FE (Subgroup.zpowers D.ρ), K.eorb e = K.eorb ea ∨ K.eorb e = K.eorb eb) →
      K.pattern (K.eorb ea) = s(K.vtype vB, K.vtype vp) →
      (K.pattern (K.eorb eb) = s(K.vtype vB, K.vtype vm) ∨
        K.pattern (K.eorb eb) = s(K.vtype vp, K.vtype vm)) →
      ∃ R : Rewire K, OSCx R.cx ∧
        (∀ j, j ≠ K.eorb ea → j ≠ K.eorb eb → R.cx.pattern j = K.pattern j) ∧
        R.cx.pattern (K.eorb ea) = s(K.vtype vp, K.vtype vm) ∧
        R.cx.pattern (K.eorb eb) = s(K.vtype vm, K.vtype vB) :=
    fun hea heb hab hall hpa hpb =>
      gfromB hK hpB hpm hmB L1p L1m hvB rfl hwm hwmt hea heb hab hall hpa hpb
  rcases c1 with c1 | c1 | c1 <;> rcases c2 with c2 | c2 | c2
  · exact absurd (c1.trans c2.symm) hne₁₂
  · obtain ⟨R, hR, hoth, ha', hb'⟩ := go h₁ h₂ hE.ne₁₂ hall c1 (Or.inl c2)
    exact ⟨R, hR, hoth, Or.inl ⟨ha', hb'⟩⟩
  · obtain ⟨R, hR, hoth, ha', hb'⟩ := go h₁ h₂ hE.ne₁₂ hall c1 (Or.inr c2)
    exact ⟨R, hR, hoth, Or.inl ⟨ha', hb'⟩⟩
  · obtain ⟨R, hR, hoth, ha', hb'⟩ := go h₂ h₁ hE.ne₁₂.symm hall' c2 (Or.inl c1)
    exact ⟨R, hR, fun j hj1 hj2 => hoth j hj2 hj1, Or.inr ⟨hb', ha'⟩⟩
  · exact absurd (c1.trans c2.symm) hne₁₂
  · exact ⟨Rewire.refl K, hK, fun _ _ _ => rfl,
      Or.inr ⟨c1.trans Sym2.eq_swap, c2⟩⟩
  · obtain ⟨R, hR, hoth, ha', hb'⟩ := go h₂ h₁ hE.ne₁₂.symm hall' c2 (Or.inr c1)
    exact ⟨R, hR, fun j hj1 hj2 => hoth j hj2 hj1, Or.inr ⟨hb', ha'⟩⟩
  · exact ⟨Rewire.refl K, hK, fun _ _ _ => rfl,
      Or.inl ⟨c1, c2.trans Sym2.eq_swap⟩⟩
  · exact absurd (c1.trans c2.symm) hne₁₂

/-- **The `C₂`-orbit** (PL in `X^{⟨σ⟩}` with `τ = τN`, then leaf lemma + path slide of the other
end to a `σ`-fixed `M₊` vertex), once the `C₄`-patterns omit `τN`. -/
theorem stepSigma (hq : 8 ≤ q) (hK : OSCx K) {eT eρ₁ eρ₂ eσ : K.E}
    (hE : SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ) (hσe : stabilizer G eσ = Subgroup.zpowers (D.ρ ^ 2))
    {vB vN vp : K.V} (hB : stabilizer G vB = D.B) (hN : stabilizer G vN = D.N)
    (hp : stabilizer G vp = D.Mp)
    (hNρ : ∀ e : K.E, (K.eorb e = K.eorb eρ₁ ∨ K.eorb e = K.eorb eρ₂) →
      ¬ (K.vtype (K.src e) = K.vtype vN ∨ K.vtype (K.tgt e) = K.vtype vN)) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb eσ → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb eσ) = s(K.vtype vN, K.vtype vp) := by
  have hs : Group.IsSolvable (Subgroup.zpowers (D.ρ ^ 2)) := by
    rw [← hσe]; exact hK.stab_edge_solvable eσ
  have hNB := cs_vtype_ne D hK (i := 1) (j := 0) (by decide) hN hB
  have hpN := cs_vtype_ne D hK (i := 2) (j := 1) (by decide) hp hN
  have L2 : ∀ e ∈ K.FE (Subgroup.zpowers (D.ρ ^ 2)),
      (K.vtype (K.src e) = K.vtype vN ∨ K.vtype (K.tgt e) = K.vtype vN) →
        K.eorb e = K.eorb eσ := by
    intro e he hτ
    rcases hE.orbits e with h | h | h | h
    · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eT h
      exact (cs_σ_not_le_cjT D hq g (by rw [← hg]; exact ce_le_stabE he)).elim
    · exact (hNρ e (Or.inl h) hτ).elim
    · exact (hNρ e (Or.inr h) hτ).elim
    · exact h
  obtain ⟨wN, hwN, hwNt⟩ := cs_fixed_of_cj (K := K) (a := D.gN)
    (show Subgroup.zpowers (D.ρ ^ 2) ≤ conjugateBy D.gN (stabilizer G vN) by
      rw [hN]; exact Subgroup.zpowers_le.mpr D.σ_mem_gN)
  obtain ⟨a, ha⟩ := D.MpR_conj
  obtain ⟨wp, hwp, hwpt⟩ := cs_fixed_of_cj (K := K) (a := a)
    (show Subgroup.zpowers (D.ρ ^ 2) ≤ conjugateBy a (stabilizer G vp) by
      rw [hp, ← ha]; exact Subgroup.zpowers_le.mpr (D.MpR.pow_mem D.ρ_mem_MpR 2))
  obtain ⟨-, -, -, τ', hτ', hpat, -, -, -⟩ :=
    hK.patternLemma D.zσ_ne_bot hs (j₀ := K.eorb eσ) (τ := K.vtype vN)
      ⟨wN, hwN, hwNt⟩
      ⟨vB, cs_fixed_le (by rw [hB]; exact D.zσ_le_B), hNB.symm⟩
      (fun e he hx => L2 e he (by
        rcases hx with ⟨h1, -⟩ | ⟨h1, -⟩
        · exact Or.inl h1
        · exact Or.inr h1))
  obtain ⟨R, hR, hoth, hself⟩ := slideC hK hσe hτ'.symm hpat (cs_L1_N D hq hK hN) L2 hwp
    (by rw [hwpt]; exact hpN)
  exact ⟨R, hR, hoth, by rw [hself, hwpt]⟩

/-- `connectSuzuki` with edge representatives whose stabilizers are exactly `T, ⟨ρ⟩, ⟨ρ⟩, ⟨ρ²⟩`. -/
theorem main (hq : 8 ≤ q) (hK : OSCx K) {eT eρ₁ eρ₂ eσ : K.E}
    (hE : SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ) (hTe : stabilizer G eT = D.T)
    (h₁ : stabilizer G eρ₁ = Subgroup.zpowers D.ρ) (h₂ : stabilizer G eρ₂ = Subgroup.zpowers D.ρ)
    (hσe : stabilizer G eσ = Subgroup.zpowers (D.ρ ^ 2))
    {vB vN vp vm : K.V} (hB : stabilizer G vB = D.B) (hN : stabilizer G vN = D.N)
    (hp : stabilizer G vp = D.Mp) (hm : stabilizer G vm = D.Mm) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureSuzuki R.cx (K.eorb eT) (K.eorb eρ₁) (K.eorb eρ₂) (K.eorb eσ) vB vN vp vm := by
  have hpT := patT D hq hK hE hTe hB hN
  have hT1 : K.eorb eT ≠ K.eorb eρ₁ := cs_eorb_ne hTe h₁ (cs_T_not_le_cjρ D hq)
  have hT2 : K.eorb eT ≠ K.eorb eρ₂ := cs_eorb_ne hTe h₂ (cs_T_not_le_cjρ D hq)
  have hTσ : K.eorb eT ≠ K.eorb eσ := cs_eorb_ne hTe hσe (cs_T_not_le_cjσ D hq)
  have h1σ : K.eorb eρ₁ ≠ K.eorb eσ := cs_eorb_ne h₁ hσe (cs_ρ_not_le_cjσ D)
  have h2σ : K.eorb eρ₂ ≠ K.eorb eσ := cs_eorb_ne h₂ hσe (cs_ρ_not_le_cjσ D)
  have hNB := cs_vtype_ne D hK (i := 1) (j := 0) (by decide) hN hB
  have hNp := cs_vtype_ne D hK (i := 1) (j := 2) (by decide) hN hp
  have hNm := cs_vtype_ne D hK (i := 1) (j := 3) (by decide) hN hm
  obtain ⟨R₁, hR₁, hoth₁, hfig₁⟩ := rhoPart D hq hK hE h₁ h₂ hB hN hp hm
  have hE₁ : SuzukiEdgeTypes D R₁.cx eT eρ₁ eρ₂ eσ :=
    ⟨hE.1, hE.2, hE.3, hE.4, hE.5, hE.6⟩
  have hNρ : ∀ e : K.E, (R₁.cx.eorb e = R₁.cx.eorb eρ₁ ∨ R₁.cx.eorb e = R₁.cx.eorb eρ₂) →
      ¬ (R₁.cx.vtype (R₁.cx.src e) = R₁.cx.vtype vN ∨
        R₁.cx.vtype (R₁.cx.tgt e) = R₁.cx.vtype vN) := by
    intro e he
    rcases hfig₁ with ⟨f1, f2⟩ | ⟨f1, f2⟩ <;> rcases he with he | he
    · exact ce_not_end (by rw [he]; exact f1) hNp hNm
    · exact ce_not_end (by rw [he]; exact f2) hNm hNB
    · exact ce_not_end (by rw [he]; exact f1) hNm hNB
    · exact ce_not_end (by rw [he]; exact f2) hNp hNm
  obtain ⟨R₂, hR₂, hoth₂, hσ⟩ := stepSigma D hq (K := R₁.cx) hR₁ hE₁ hσe hB hN hp hNρ
  refine ⟨Rewire.flat R₂, hR₂, (hoth₂ _ hTσ).trans ((hoth₁ _ hT1 hT2).trans hpT), hσ, ?_⟩
  rcases hfig₁ with ⟨f1, f2⟩ | ⟨f1, f2⟩
  · exact Or.inl ⟨(hoth₂ _ h1σ).trans f1, (hoth₂ _ h2σ).trans f2⟩
  · exact Or.inr ⟨(hoth₂ _ h1σ).trans f1, (hoth₂ _ h2σ).trans f2⟩

end ConnectSuzuki

section Final

variable [Finite G] {q r : ℕ} (D : SuzukiData G q r)

/-- **[SC25, Prop. 3.10] for `Sz(q)`**. Let `K` be an OS complex with the edge
orbits of [OS02, Example 3.7] (`SuzukiEdgeTypes`), and `vB, vN, vp, vm` vertices with stabilizers
`B, N, Mp, Mm`. Some `OSCx` rewiring of `K` (same cells and actions; at most three slides) has
the pattern of [SC25, Figure 1]: `B –T– N`, `N –C₂– M₊`, `M₊ –C₄– M₋`, `M₋ –C₄– B`. -/
theorem connectSuzuki (hq : 8 ≤ q) {K : CombComplex G} (hK : OSCx K) {eT eρ₁ eρ₂ eσ : K.E}
    (hE : SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ) {vB vN vp vm : K.V} (hB : stabilizer G vB = D.B)
    (hN : stabilizer G vN = D.N) (hp : stabilizer G vp = D.Mp) (hm : stabilizer G vm = D.Mm) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureSuzuki R.cx (K.eorb eT) (K.eorb eρ₁) (K.eorb eρ₂) (K.eorb eσ) vB vN vp vm := by
  obtain ⟨gT, hgT⟩ := hE.stab_eT
  obtain ⟨g₁, hg₁⟩ := hE.stab_eρ₁
  obtain ⟨g₂, hg₂⟩ := hE.stab_eρ₂
  obtain ⟨gσ, hgσ⟩ := hE.stab_eσ
  have nz : ∀ {e : K.E} {X : Subgroup G} {g : G}, stabilizer G e = conjugateBy g X →
      stabilizer G (g⁻¹ • e) = X := by
    intro e X g h
    rw [stabilizer_smul_eq_stabilizer_map_conj, h]
    exact conjugateBy_inv_conjugateBy g X
  have hE' : SuzukiEdgeTypes D K (gT⁻¹ • eT) (g₁⁻¹ • eρ₁) (g₂⁻¹ • eρ₂) (gσ⁻¹ • eσ) :=
    ⟨⟨1, by rw [nz hgT, conjugateBy_one]⟩, ⟨1, by rw [nz hg₁, conjugateBy_one]⟩, ⟨1, by rw [nz hg₂, conjugateBy_one]⟩,
      ⟨1, by rw [nz hgσ, conjugateBy_one]⟩,
      by rw [K.eorb_smul, K.eorb_smul]; exact hE.ne₁₂,
      fun e => by rw [K.eorb_smul, K.eorb_smul, K.eorb_smul, K.eorb_smul]; exact hE.orbits e⟩
  obtain ⟨R, hR, hF⟩ :=
    ConnectSuzuki.main D hq hK hE' (nz hgT) (nz hg₁) (nz hg₂) (nz hgσ) hB hN hp hm
  rw [K.eorb_smul, K.eorb_smul, K.eorb_smul, K.eorb_smul] at hF
  exact ⟨R, hR, hF⟩

/-- **How the orbits connect, `Sz(q)`** ([SC25, Prop. 3.10]): from an OS
complex with the edge orbits of [OS02, Example 3.7] to one with, in addition, the pattern of
[SC25, Figure 1] (for every choice of vertices `vB, vN, vp, vm` with stabilizers
`B, N, Mp, Mm`). -/
theorem howOrbitsConnect_suzuki (hq : 8 ≤ q)
    (h : ∃ K : CombComplex G, OSCx K ∧ ∃ eT eρ₁ eρ₂ eσ : K.E,
      SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eρ₁ eρ₂ eσ : K.E, SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ ∧
      ∀ vB vN vp vm : K.V, stabilizer G vB = D.B → stabilizer G vN = D.N →
        stabilizer G vp = D.Mp → stabilizer G vm = D.Mm →
        FigureSuzuki K (K.eorb eT) (K.eorb eρ₁) (K.eorb eρ₂) (K.eorb eσ) vB vN vp vm := by
  obtain ⟨K, hK, eT, eρ₁, eρ₂, eσ, hE⟩ := h
  obtain ⟨vB, hB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vN, hN, -⟩ := hK.stabParam.existsUnique D.N (D.core.maxSolv 1)
  obtain ⟨vp, hp, -⟩ := hK.stabParam.existsUnique D.Mp (D.core.maxSolv 2)
  obtain ⟨vm, hm, -⟩ := hK.stabParam.existsUnique D.Mm (D.core.maxSolv 3)
  obtain ⟨R, hR, hF⟩ := connectSuzuki D hq hK hE hB hN hp hm
  refine ⟨R.cx, hR, eT, eρ₁, eρ₂, eσ, ⟨hE.1, hE.2, hE.3, hE.4, hE.5,
    hE.6⟩, fun vB' vN' vp' vm' hB' hN' hp' hm' => ?_⟩
  have e1 : vB' = vB := hR.stabParam.eq_of_stab (hB'.trans hB.symm)
  have e2 : vN' = vN := hR.stabParam.eq_of_stab (hN'.trans hN.symm)
  have e3 : vp' = vp := hR.stabParam.eq_of_stab (hp'.trans hp.symm)
  have e4 : vm' = vm := hR.stabParam.eq_of_stab (hm'.trans hm.symm)
  subst e1 e2 e3 e4
  exact hF

end Final

end CDCompact.OSExamples
