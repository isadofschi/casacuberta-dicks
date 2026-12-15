/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.PathSlide
import CDCompact.OS.S3.Examples.Indices
import CDCompact.Shared.Data.Fin.Cases

/-!
# How the orbits connect for `PSL₂(2ⁿ)` ([SC25, Prop. 3.10])

Let `D : PSL2EvenData G q` with `4 ≤ q`, and let `K` be an OS complex (`OSCx K`) whose edge
orbits are those of [OS02, Example 3.4]: one orbit `G eT` with stabilizers conjugate to `T`, and
two distinct orbits `G ec₁`, `G ec₂` with stabilizers conjugate to `⟨c⟩` (`EvenEdgeTypes`).
Write `τB, τDm, τDp` for the types (vertex orbits) of the vertices with stabilizer `B, Dm, Dp`.

* `connectEven`: some `OSCx` rewiring of `K` (at most two slides of the `⟨c⟩`-orbits) has the
  pattern of [SC25, Figure 1]: `pattern (G eT) = {τB, τDm}` and
  `{pattern (G ec₁), pattern (G ec₂)} = {{τB, τDp}, {τDm, τDp}}` (`FigureEven`).
* `howOrbitsConnect_even`: the same, stated as an implication between existence statements, to
  be composed with Example 3.4.

Proof:
* the `T`-orbit: pattern lemma in `X^T` with `τ = τDm` (`patT`);
* the `⟨c⟩`-orbits: two-orbit lemma in `X^{⟨c⟩}` (`patC`), three survivors;
* slides: leaf lemma + path-slide lemma (`slideC`), applied as
  `P3 → P2` (`stepP3`) and `P1 → P3 → P2` (`stepP1`, `fromBDm`).

The group-theoretic facts used here are derived locally from the `PSL2EvenData` fields
(orders, Lagrange, Cauchy + `inv_conj`); no extra hypothesis is needed.

## Source

[SC25, Prop. 3.10], case `PSL₂(2ⁿ)`, on the complex of [OS02, Ex. 3.4].
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mul conjugateBy_one mem_conjugateBy)
open Set MulAction CDCompact.Comb CDCompact.OSChain

namespace CDCompact.OSExamples

open CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

namespace ConnectEven

/-! ### Small group facts -/
/-- Two integers `d ∣ q`, `d ∣ 2 m` with `m = q ∓ 1` give `d ∣ 2`. -/
lemma ce_dvd_two {d q m : ℕ} (h1 : d ∣ q) (h2 : d ∣ 2 * m) (hm : m + 1 = q ∨ q + 1 = m) :
    d ∣ 2 := by
  rcases hm with hm | hm
  · have h3 : d ∣ 2 * q := dvd_mul_of_dvd_right h1 2
    rw [show 2 * q = 2 * m + 2 by omega] at h3
    exact (Nat.dvd_add_right h2).mp h3
  · have h3 : d ∣ 2 * q := dvd_mul_of_dvd_right h1 2
    rw [show 2 * m = 2 * q + 2 by omega] at h2
    exact (Nat.dvd_add_right h3).mp h2

variable {q : ℕ} (D : PSL2EvenData G q)

lemma ce_card_zc : Nat.card (Subgroup.zpowers D.c) = 2 := by
  rw [Nat.card_zpowers, D.order_c]

include D in
lemma ce_two_dvd_q : 2 ∣ q := by
  have := Subgroup.orderOf_dvd_natCard D.U D.c_mem_U
  rwa [D.order_c, D.card_U] at this

lemma ce_T_le_Dm : D.T ≤ D.Dm := fun x hx =>
  (show x ∈ D.B ⊓ D.Dm by rw [D.B_inf_Dm]; exact hx).2

lemma ce_c_mem_B : D.c ∈ D.B := D.U_le_B D.c_mem_U

variable [Finite G]

lemma ce_T_not_le_cjC (hq : 4 ≤ q) (g : G) : ¬ D.T ≤ conjugateBy g (Subgroup.zpowers D.c) := by
  intro h
  have := Subgroup.card_le_of_le h
  rw [card_conjugateBy, ce_card_zc, D.card_T] at this
  omega

lemma ce_C_not_le_cjT (hq : 4 ≤ q) (g : G) : ¬ Subgroup.zpowers D.c ≤ conjugateBy g D.T := by
  intro h
  have := Subgroup.card_dvd_of_le h
  rw [card_conjugateBy, ce_card_zc, D.card_T] at this
  obtain ⟨k, hk⟩ := ce_two_dvd_q D
  obtain ⟨m, hm⟩ := this
  omega

lemma ce_T_not_le_cjDp (hq : 4 ≤ q) (g : G) : ¬ D.T ≤ conjugateBy g D.Dp := by
  intro h
  have hd := Subgroup.card_dvd_of_le h
  rw [card_conjugateBy, D.card_Dp, D.card_T] at hd
  rw [show 2 * (q + 1) = 2 * (q - 1) + 4 by omega] at hd
  have h4 : q - 1 ∣ 4 := (Nat.dvd_add_right (Dvd.intro_left 2 rfl)).mp hd
  have h5 := Nat.le_of_dvd (by norm_num) h4
  obtain ⟨k, hk⟩ := ce_two_dvd_q D
  have : q = 4 := by omega
  subst this
  exact absurd h4 (by decide)

/-- `X ⊓ U ≤ ⟨c⟩` for `c ∈ X`, `|X| = 2 (q ∓ 1)` (Lagrange). -/
lemma ce_inf_U_le {X : Subgroup G} (hc : D.c ∈ X) {m : ℕ} (hX : Nat.card X = 2 * m)
    (hm : m + 1 = q ∨ q + 1 = m) : X ⊓ D.U ≤ Subgroup.zpowers D.c := by
  have hle : Subgroup.zpowers D.c ≤ X ⊓ D.U :=
    le_inf (Subgroup.zpowers_le.mpr hc) (Subgroup.zpowers_le.mpr D.c_mem_U)
  have h1 : Nat.card (X ⊓ D.U : Subgroup G) ∣ q := by
    have := Subgroup.card_dvd_of_le (inf_le_right : X ⊓ D.U ≤ D.U)
    rwa [D.card_U] at this
  have h2 : Nat.card (X ⊓ D.U : Subgroup G) ∣ 2 * m := by
    have := Subgroup.card_dvd_of_le (inf_le_left : X ⊓ D.U ≤ X)
    rwa [hX] at this
  have h4 := Nat.le_of_dvd (by norm_num) (ce_dvd_two h1 h2 hm)
  exact (Subgroup.eq_of_le_of_card_ge hle (by rw [ce_card_zc]; exact h4)).ge

/-- **Cauchy + one class of involutions**: `c` lies in a conjugate of every subgroup of even
order. -/
lemma ce_c_mem_cj {X : Subgroup G} (hX : 2 ∣ Nat.card X) : ∃ g : G, D.c ∈ conjugateBy g X := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := X) 2 hX
  obtain ⟨g, hg⟩ := D.core.inv_conj (x : G) D.c (by rw [Subgroup.orderOf_coe]; exact hx)
    D.order_c
  refine ⟨g, mem_conjugateBy.mpr ?_⟩
  have : g⁻¹ * D.c * g = x := by rw [← hg]; group
  rw [this]; exact x.2

/-! ### Vertex types -/

variable {K : CombComplex G}

lemma ce_stab_cases (hK : OSCx K) (v : K.V) :
    (∃ g, stabilizer G v = conjugateBy g D.B) ∨ (∃ g, stabilizer G v = conjugateBy g D.Dm) ∨
      ∃ g, stabilizer G v = conjugateBy g D.Dp := by
  obtain ⟨i, g, h⟩ := D.core.cover _ (hK.maxSolv_vertex v)
  rcases Fin.three_cases i with rfl | rfl | rfl
  · exact Or.inl ⟨g, h⟩
  · exact Or.inr (Or.inl ⟨g, h⟩)
  · exact Or.inr (Or.inr ⟨g, h⟩)

lemma ce_vtype_ne (hK : OSCx K) {v w : K.V} {i j : Fin 3} (hij : i ≠ j)
    (hv : stabilizer G v = evenMax D.B D.Dm D.Dp i)
    (hw : stabilizer G w = evenMax D.B D.Dm D.Dp j) : K.vtype v ≠ K.vtype w := by
  intro h
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp h
  rw [hv, hw] at hg
  exact hij (D.core.nonconj g j i hg.symm).symm

lemma ce_vtype_of (hK : OSCx K) {v w : K.V} {g : G} (h : stabilizer G v = conjugateBy g (stabilizer G w)) :
    K.vtype v = K.vtype w :=
  hK.vtype_eq_iff_conj.mpr ⟨g, h⟩

/-- A `⟨c⟩`-fixed vertex of the type of `v`, if `|G_v|` is even. -/
lemma ce_cfixed {v : K.V} (hv : 2 ∣ Nat.card (stabilizer G v)) :
    ∃ w : K.V, (∀ h ∈ Subgroup.zpowers D.c, h • w = w) ∧ K.vtype w = K.vtype v := by
  obtain ⟨g, hg⟩ := ce_c_mem_cj D hv
  refine ⟨g • v, (MulAction.forall_smul_smul_eq_iff_le_conjugateBy _ g v).mpr
    (Subgroup.zpowers_le.mpr hg), K.vtype_smul g v⟩

omit [Finite G] in
lemma ce_le_stab {H : Subgroup G} {x : K.V} (hx : ∀ h ∈ H, h • x = x) :
    H ≤ stabilizer G x := fun h hh => mem_stabilizer_iff.mpr (hx h hh)

omit [Finite G] in
lemma ce_le_stabE {H : Subgroup G} {e : K.E} (he : e ∈ K.FE H) :
    H ≤ stabilizer G e := fun h hh => mem_stabilizer_iff.mpr (he h hh)

omit [Finite G] in
lemma ce_fixed_of_stab {C : Subgroup G} {e : K.E} (he : stabilizer G e = C) : e ∈ K.FE C := by
  intro h hh
  rw [← he] at hh
  exact mem_stabilizer_iff.mp hh

/-- (L1) of the leaf lemma for `⟨c⟩` at the vertices of type `τ` with `|G_v| = 2 (q ∓ 1)`. -/
lemma ce_L1 (hK : OSCx K) {v : K.V} {m : ℕ} (hv : Nat.card (stabilizer G v) = 2 * m)
    (hm : m + 1 = q ∨ q + 1 = m) :
    ∀ x : K.V, (∀ h ∈ Subgroup.zpowers D.c, h • x = x) → K.vtype x = K.vtype v →
      stabilizer G x ⊓ Subgroup.normalizer (Subgroup.zpowers D.c : Set G) ≤ Subgroup.zpowers D.c := by
  intro x hx hxt
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp hxt
  rw [D.normalizer_c]
  refine ce_inf_U_le D (ce_le_stab hx (Subgroup.mem_zpowers D.c)) (m := m) ?_ hm
  rw [hg, card_conjugateBy, hv]

omit [Finite G] in
/-- If `pattern (G e) = {a, b}` and `τ ∉ {a, b}`, no endpoint of `e` has type `τ`. -/
lemma ce_not_end {e : K.E} {a b τ : orbitRel.Quotient G K.V}
    (hp : K.pattern (K.eorb e) = s(a, b)) (ha : τ ≠ a) (hb : τ ≠ b) :
    ¬ (K.vtype (K.src e) = τ ∨ K.vtype (K.tgt e) = τ) := by
  rw [pattern_eorb] at hp
  have hs : K.vtype (K.src e) ∈ s(a, b) := by rw [← hp]; exact Sym2.mem_mk_left _ _
  have ht : K.vtype (K.tgt e) ∈ s(a, b) := by rw [← hp]; exact Sym2.mem_mk_right _ _
  rw [Sym2.mem_iff] at hs ht
  rintro (h | h)
  · rcases hs with h' | h' <;> rw [h] at h' <;> [exact ha h'; exact hb h']
  · rcases ht with h' | h' <;> rw [h] at h' <;> [exact ha h'; exact hb h']

end ConnectEven

open ConnectEven

/-! ### The slide step  -/

section Slide

variable [Finite G] {K : CombComplex G}

/-- **Leaf + path slide.** Let `G_{ea} = C`, `pattern (G ea) = {τ, σ}` (`τ ≠ σ`), and let
(L1), (L2) of the leaf lemma hold for `τ`. Then for every `C`-fixed vertex `w` of type `≠ τ` some
`OSCx` rewiring of `K` gives `G ea` the pattern `{τ, type w}` and keeps all other patterns. -/
theorem slideC (hK : OSCx K) {C : Subgroup G} {ea : K.E} (hea : stabilizer G ea = C)
    {τ σ : orbitRel.Quotient G K.V} (hτσ : τ ≠ σ) (hpat : K.pattern (K.eorb ea) = s(τ, σ))
    (L1 : ∀ x : K.V, (∀ h ∈ C, h • x = x) → K.vtype x = τ → stabilizer G x ⊓ Subgroup.normalizer (C : Set G) ≤ C)
    (L2 : ∀ e ∈ K.FE C, (K.vtype (K.src e) = τ ∨ K.vtype (K.tgt e) = τ) →
      K.eorb e = K.eorb ea)
    {w : K.V} (hw : ∀ h ∈ C, h • w = w) (hwτ : K.vtype w ≠ τ) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb ea → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb ea) = s(τ, K.vtype w) := by
  obtain ⟨-, hconn⟩ := leafLemma hK hea hτσ hpat L1 L2 ⟨w, hw, hwτ⟩
  have hfa : ea ∈ K.FE C := ce_fixed_of_stab hea
  have hpe : s(K.vtype (K.src ea), K.vtype (K.tgt ea)) = s(τ, σ) := hpat
  obtain ⟨p, x, hends, hpτ, hxσ, hx⟩ : ∃ p x : K.V, s(K.src ea, K.tgt ea) = s(p, x) ∧
      K.vtype p = τ ∧ K.vtype x = σ ∧ ∀ h ∈ C, h • x = x := by
    rw [Sym2.eq_iff] at hpe
    rcases hpe with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact ⟨_, _, rfl, h1, h2, fixedFE_tgt hfa⟩
    · exact ⟨_, _, Sym2.eq_swap, h2, h1, fixedFE_src hfa⟩
  have hsub : K.leafRest C τ ⊆ {f | f ∈ K.FE C ∧ ∀ g : G, g • ea ≠ f} := by
    rintro f ⟨hf, h1, h2⟩
    refine ⟨hf, fun g hg => ?_⟩
    have hp : K.pattern (K.eorb f) = s(τ, σ) := by rw [← hg, K.eorb_smul, hpat]
    rw [pattern_eorb] at hp
    have hm : τ ∈ s(K.vtype (K.src f), K.vtype (K.tgt f)) := by
      rw [hp]; exact Sym2.mem_mk_left _ _
    rcases Sym2.mem_iff.mp hm with h | h
    · exact h1 h.symm
    · exact h2 h.symm
  have hxτ : K.vtype x ≠ τ := by rw [hxσ]; exact hτσ.symm
  have hpath := Graph.conn_mono hsub (hconn x w hx hw hxτ hwτ)
  obtain ⟨R, hR, -, -, hoth, hself⟩ := pathSlide hK hea hends hpath
  exact ⟨R, hR, hoth, by rw [hself, hpτ]⟩

end Slide

/-! ### Edge-orbit data and the figure -/

/-- **Edge orbits of [OS02, Example 3.4]**: one orbit `G eT` with stabilizers conjugate to `T`,
two distinct orbits `G ec₁, G ec₂` with stabilizers conjugate to `⟨c⟩`, and no other orbit. -/
structure EvenEdgeTypes {q : ℕ} (D : PSL2EvenData G q) (K : CombComplex G) (eT ec₁ ec₂ : K.E) :
    Prop where
  stab_eT : ∃ g : G, stabilizer G eT = conjugateBy g D.T
  stab_ec₁ : ∃ g : G, stabilizer G ec₁ = conjugateBy g (Subgroup.zpowers D.c)
  stab_ec₂ : ∃ g : G, stabilizer G ec₂ = conjugateBy g (Subgroup.zpowers D.c)
  ne₁₂ : K.eorb ec₁ ≠ K.eorb ec₂
  orbits : ∀ e : K.E, K.eorb e = K.eorb eT ∨ K.eorb e = K.eorb ec₁ ∨ K.eorb e = K.eorb ec₂

/-- **The pattern of [SC25, Figure 1] for `PSL₂(2ⁿ)`**: `B –T– Dm`, and the two `C₂`-orbits are
`B – Dp` and `Dm – Dp` (in some order). Here `vB, vm, vp` are vertices of the three types. -/
def FigureEven (K : CombComplex G) (jT j₁ j₂ : orbitRel.Quotient G K.E) (vB vm vp : K.V) :
    Prop :=
  K.pattern jT = s(K.vtype vB, K.vtype vm) ∧
    ((K.pattern j₁ = s(K.vtype vB, K.vtype vp) ∧ K.pattern j₂ = s(K.vtype vm, K.vtype vp)) ∨
      (K.pattern j₁ = s(K.vtype vm, K.vtype vp) ∧ K.pattern j₂ = s(K.vtype vB, K.vtype vp)))

namespace ConnectEven

variable [Finite G] {q : ℕ} (D : PSL2EvenData G q) {K : CombComplex G}

omit [Finite G] in
lemma ce_orbit_stab {e f : K.E} {X : Subgroup G} (hf : ∃ g : G, stabilizer G f = conjugateBy g X)
    (h : K.eorb e = K.eorb f) : ∃ g : G, stabilizer G e = conjugateBy g X := by
  obtain ⟨g₀, hg₀⟩ := hf
  obtain ⟨g, rfl⟩ := (K.eorb_eq_iff).mp h
  exact ⟨g * g₀, by rw [stabilizer_smul_eq_stabilizer_map_conj, hg₀, conjugateBy_mul]⟩

/-- **The `T`-orbit** (PL in `X^T`, `τ = τDm`). -/
theorem patT (hq : 4 ≤ q) (hK : OSCx K) {eT ec₁ ec₂ : K.E} (hE : EvenEdgeTypes D K eT ec₁ ec₂)
    (hTe : stabilizer G eT = D.T) {vB vm : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) :
    K.pattern (K.eorb eT) = s(K.vtype vB, K.vtype vm) := by
  have hne : D.T ≠ ⊥ := by rw [← hTe]; exact hK.stab_edge_ne_bot eT
  have hs : Group.IsSolvable D.T := by rw [← hTe]; exact hK.stab_edge_solvable eT
  have hmB : K.vtype vm ≠ K.vtype vB := ce_vtype_ne D hK (i := 1) (j := 0) (by decide) hm hB
  obtain ⟨-, -, -, τ', hτ', hpat, w, hw, hwτ⟩ :=
    hK.patternLemma hne hs (j₀ := K.eorb eT) (τ := K.vtype vm)
      ⟨vm, fun h hh => mem_stabilizer_iff.mp (by rw [hm]; exact ce_T_le_Dm D hh), rfl⟩
      ⟨vB, fun h hh => mem_stabilizer_iff.mp (by rw [hB]; exact D.T_le_B hh), hmB.symm⟩
      (fun e he _ => by
        rcases hE.orbits e with h | h | h
        · exact h
        · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_ec₁ h
          exact (ce_T_not_le_cjC D hq g (by rw [← hg]; exact ce_le_stabE he)).elim
        · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_ec₂ h
          exact (ce_T_not_le_cjC D hq g (by rw [← hg]; exact ce_le_stabE he)).elim)
  have : τ' = K.vtype vB := by
    subst hwτ
    rcases ce_stab_cases D hK w with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
    · exact ce_vtype_of hK (g := g) (by rw [hg, hB])
    · exact absurd (ce_vtype_of hK (g := g) (by rw [hg, hm])) hτ'
    · exact absurd (by rw [← hg]; exact ce_le_stab hw) (ce_T_not_le_cjDp D hq g)
  rw [hpat, this, Sym2.eq_swap]

/-- `⟨c⟩`-fixed edges lie in the two `C₂`-orbits. -/
theorem hallC (hq : 4 ≤ q) {eT ec₁ ec₂ : K.E} (hE : EvenEdgeTypes D K eT ec₁ ec₂) :
    ∀ e ∈ K.FE (Subgroup.zpowers D.c), K.eorb e = K.eorb ec₁ ∨ K.eorb e = K.eorb ec₂ := by
  intro e he
  rcases hE.orbits e with h | h | h
  · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eT h
    exact (ce_C_not_le_cjT D hq g (by rw [← hg]; exact ce_le_stabE he)).elim
  · exact Or.inl h
  · exact Or.inr h

omit [Finite G] in
lemma ce_B_cfixed {vB : K.V} (hB : stabilizer G vB = D.B) :
    ∀ h ∈ Subgroup.zpowers D.c, h • vB = vB := fun h hh =>
  mem_stabilizer_iff.mp (by rw [hB]; exact Subgroup.zpowers_le.mpr (ce_c_mem_B D) hh)

/-- **The two `C₂`-orbits** (two-orbit lemma in `X^{⟨c⟩}`): three survivors. -/
theorem patC (hq : 4 ≤ q) (hK : OSCx K) {eT ec₁ ec₂ : K.E} (hE : EvenEdgeTypes D K eT ec₁ ec₂)
    (hc₁ : stabilizer G ec₁ = Subgroup.zpowers D.c) (hc₂ : stabilizer G ec₂ = Subgroup.zpowers D.c)
    {vB vm vp : K.V} (hB : stabilizer G vB = D.B) (hm : stabilizer G vm = D.Dm)
    (hp : stabilizer G vp = D.Dp) :
    K.pattern (K.eorb ec₁) ≠ K.pattern (K.eorb ec₂) ∧
      (K.pattern (K.eorb ec₁) = s(K.vtype vB, K.vtype vm) ∨
        K.pattern (K.eorb ec₁) = s(K.vtype vB, K.vtype vp) ∨
        K.pattern (K.eorb ec₁) = s(K.vtype vm, K.vtype vp)) ∧
      (K.pattern (K.eorb ec₂) = s(K.vtype vB, K.vtype vm) ∨
        K.pattern (K.eorb ec₂) = s(K.vtype vB, K.vtype vp) ∨
        K.pattern (K.eorb ec₂) = s(K.vtype vm, K.vtype vp)) := by
  have hne : Subgroup.zpowers D.c ≠ ⊥ := by rw [← hc₁]; exact hK.stab_edge_ne_bot ec₁
  have hs : Group.IsSolvable (Subgroup.zpowers D.c) := by
    rw [← hc₁]; exact hK.stab_edge_solvable ec₁
  refine hK.twoOrbitLemma hne hs ⟨ec₁, ce_fixed_of_stab hc₁, rfl⟩ ⟨ec₂, ce_fixed_of_stab hc₂, rfl⟩
    (hallC D hq hE) (ce_vtype_ne D hK (i := 0) (j := 1) (by decide) hB hm)
    (ce_vtype_ne D hK (i := 0) (j := 2) (by decide) hB hp)
    (ce_vtype_ne D hK (i := 1) (j := 2) (by decide) hm hp) (fun v _ => ?_)
    ⟨vB, ce_B_cfixed D hB, rfl⟩
    (ce_cfixed D (v := vm) (by rw [hm, D.card_Dm]; exact dvd_mul_right 2 _))
    (ce_cfixed D (v := vp) (by rw [hp, D.card_Dp]; exact dvd_mul_right 2 _))
  rcases ce_stab_cases D hK v with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
  · exact Or.inl (ce_vtype_of hK (g := g) (by rw [hg, hB]))
  · exact Or.inr (Or.inl (ce_vtype_of hK (g := g) (by rw [hg, hm])))
  · exact Or.inr (Or.inr (ce_vtype_of hK (g := g) (by rw [hg, hp])))

/-- **`P3 → P2`**: if `G ea = B–Dm` and `G eb = B–Dp` (`G_{ea} = ⟨c⟩`), slide the `B`-end of
`ea` to a `⟨c⟩`-fixed `Dp` vertex: `G ea` becomes `Dm–Dp`. -/
theorem stepP3 (hq : 4 ≤ q) (hK : OSCx K) {vB vm vp : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) {ea eb : K.E}
    (hea : stabilizer G ea = Subgroup.zpowers D.c)
    (hall : ∀ e ∈ K.FE (Subgroup.zpowers D.c), K.eorb e = K.eorb ea ∨ K.eorb e = K.eorb eb)
    (hpa : K.pattern (K.eorb ea) = s(K.vtype vB, K.vtype vm))
    (hpb : K.pattern (K.eorb eb) = s(K.vtype vB, K.vtype vp)) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb ea → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb ea) = s(K.vtype vm, K.vtype vp) := by
  have hmB := ce_vtype_ne D hK (i := 1) (j := 0) (by decide) hm hB
  have hmp := ce_vtype_ne D hK (i := 1) (j := 2) (by decide) hm hp
  obtain ⟨w, hw, hwt⟩ := ce_cfixed D (v := vp) (by rw [hp, D.card_Dp]; exact dvd_mul_right 2 _)
  obtain ⟨R, hR, hoth, hself⟩ := slideC hK hea hmB (by rw [hpa, Sym2.eq_swap])
    (ce_L1 D hK (v := vm) (m := q - 1) (by rw [hm, D.card_Dm]) (Or.inl (by omega)))
    (fun e he hτ => by
      rcases hall e he with h | h
      · exact h
      · exact (ce_not_end (by rw [h]; exact hpb) hmB hmp hτ).elim)
    hw (by rw [hwt]; exact hmp.symm)
  exact ⟨R, hR, hoth, by rw [hself, hwt]⟩

/-- **`P1 → P3`**: if `G ea = B–Dm` and `G eb = Dm–Dp` (`G_{eb} = ⟨c⟩`), slide the `Dm`-end of
`eb` to the `⟨c⟩`-fixed `B` vertex: `G eb` becomes `B–Dp`. -/
theorem stepP1 (hK : OSCx K) {vB vm vp : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) {ea eb : K.E}
    (heb : stabilizer G eb = Subgroup.zpowers D.c)
    (hall : ∀ e ∈ K.FE (Subgroup.zpowers D.c), K.eorb e = K.eorb ea ∨ K.eorb e = K.eorb eb)
    (hpa : K.pattern (K.eorb ea) = s(K.vtype vB, K.vtype vm))
    (hpb : K.pattern (K.eorb eb) = s(K.vtype vm, K.vtype vp)) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb eb → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb eb) = s(K.vtype vB, K.vtype vp) := by
  have hpB := ce_vtype_ne D hK (i := 2) (j := 0) (by decide) hp hB
  have hpm := ce_vtype_ne D hK (i := 2) (j := 1) (by decide) hp hm
  obtain ⟨R, hR, hoth, hself⟩ := slideC hK heb hpm (by rw [hpb, Sym2.eq_swap])
    (ce_L1 D hK (v := vp) (m := q + 1) (by rw [hp, D.card_Dp]) (Or.inr rfl))
    (fun e he hτ => by
      rcases hall e he with h | h
      · exact (ce_not_end (by rw [h]; exact hpa) hpB hpm hτ).elim
      · exact h)
    (ce_B_cfixed D hB) hpB.symm
  exact ⟨R, hR, hoth, by rw [hself, Sym2.eq_swap]⟩

/-- From `G ea = B–Dm` and `G eb ∈ {B–Dp, Dm–Dp}` to the figure, by at most two slides. -/
theorem fromBDm (hq : 4 ≤ q) (hK : OSCx K) {vB vm vp : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) {ea eb : K.E}
    (hea : stabilizer G ea = Subgroup.zpowers D.c) (heb : stabilizer G eb = Subgroup.zpowers D.c)
    (hab : K.eorb ea ≠ K.eorb eb)
    (hall : ∀ e ∈ K.FE (Subgroup.zpowers D.c), K.eorb e = K.eorb ea ∨ K.eorb e = K.eorb eb)
    (hpa : K.pattern (K.eorb ea) = s(K.vtype vB, K.vtype vm))
    (hpb : K.pattern (K.eorb eb) = s(K.vtype vB, K.vtype vp) ∨
      K.pattern (K.eorb eb) = s(K.vtype vm, K.vtype vp)) :
    ∃ R : Rewire K, OSCx R.cx ∧
      (∀ j, j ≠ K.eorb ea → j ≠ K.eorb eb → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb ea) = s(K.vtype vm, K.vtype vp) ∧
      R.cx.pattern (K.eorb eb) = s(K.vtype vB, K.vtype vp) := by
  rcases hpb with hpb | hpb
  · obtain ⟨R, hR, hoth, hself⟩ := stepP3 D hq hK hB hm hp hea hall hpa hpb
    exact ⟨R, hR, fun j hj _ => hoth j hj, hself, (hoth _ hab.symm).trans hpb⟩
  · obtain ⟨R₁, hR₁, hoth₁, hself₁⟩ := stepP1 D hK hB hm hp heb hall hpa hpb
    obtain ⟨R₂, hR₂, hoth₂, hself₂⟩ :=
      stepP3 D hq (K := R₁.cx) hR₁ hB hm hp hea hall ((hoth₁ _ hab).trans hpa) hself₁
    exact ⟨Rewire.flat R₂, hR₂, fun j hja hjb => (hoth₂ j hja).trans (hoth₁ j hjb), hself₂,
      (hoth₂ _ hab.symm).trans hself₁⟩

/-- `connectEven` with edge representatives whose stabilizers are exactly `T`, `⟨c⟩`, `⟨c⟩`. -/
theorem main (hq : 4 ≤ q) (hK : OSCx K) {eT ec₁ ec₂ : K.E} (hE : EvenEdgeTypes D K eT ec₁ ec₂)
    (hTe : stabilizer G eT = D.T) (hc₁ : stabilizer G ec₁ = Subgroup.zpowers D.c)
    (hc₂ : stabilizer G ec₂ = Subgroup.zpowers D.c)
    {vB vm vp : K.V} (hB : stabilizer G vB = D.B) (hm : stabilizer G vm = D.Dm)
    (hp : stabilizer G vp = D.Dp) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureEven R.cx (K.eorb eT) (K.eorb ec₁) (K.eorb ec₂) vB vm vp := by
  have hpT := patT D hq hK hE hTe hB hm
  have hTc : ∀ e : K.E, stabilizer G e = Subgroup.zpowers D.c → K.eorb eT ≠ K.eorb e := by
    intro e he h
    obtain ⟨g, hg⟩ := ce_orbit_stab ⟨1, by rw [hTe, conjugateBy_one]⟩ h.symm
    exact ce_C_not_le_cjT D hq g (by rw [← hg, he])
  have hT1 := hTc ec₁ hc₁
  have hT2 := hTc ec₂ hc₂
  have hall := hallC D hq hE
  have hall' : ∀ e ∈ K.FE (Subgroup.zpowers D.c), K.eorb e = K.eorb ec₂ ∨ K.eorb e = K.eorb ec₁ :=
    fun e he => (hall e he).symm
  obtain ⟨hne, h1, h2⟩ := patC D hq hK hE hc₁ hc₂ hB hm hp
  rcases h1 with h1 | h1 | h1 <;> rcases h2 with h2 | h2 | h2
  · exact absurd (h1.trans h2.symm) hne
  · obtain ⟨R, hR, hoth, ha, hb⟩ :=
      fromBDm D hq hK hB hm hp hc₁ hc₂ hE.ne₁₂ hall h1 (Or.inl h2)
    exact ⟨R, hR, (hoth _ hT1 hT2).trans hpT, Or.inr ⟨ha, hb⟩⟩
  · obtain ⟨R, hR, hoth, ha, hb⟩ :=
      fromBDm D hq hK hB hm hp hc₁ hc₂ hE.ne₁₂ hall h1 (Or.inr h2)
    exact ⟨R, hR, (hoth _ hT1 hT2).trans hpT, Or.inr ⟨ha, hb⟩⟩
  · obtain ⟨R, hR, hoth, ha, hb⟩ :=
      fromBDm D hq hK hB hm hp hc₂ hc₁ hE.ne₁₂.symm hall' h2 (Or.inl h1)
    exact ⟨R, hR, (hoth _ hT2 hT1).trans hpT, Or.inl ⟨hb, ha⟩⟩
  · exact absurd (h1.trans h2.symm) hne
  · exact ⟨Rewire.refl K, hK, hpT, Or.inl ⟨h1, h2⟩⟩
  · obtain ⟨R, hR, hoth, ha, hb⟩ :=
      fromBDm D hq hK hB hm hp hc₂ hc₁ hE.ne₁₂.symm hall' h2 (Or.inr h1)
    exact ⟨R, hR, (hoth _ hT2 hT1).trans hpT, Or.inl ⟨hb, ha⟩⟩
  · exact ⟨Rewire.refl K, hK, hpT, Or.inr ⟨h1, h2⟩⟩
  · exact absurd (h1.trans h2.symm) hne

end ConnectEven

section Final

variable [Finite G] {q : ℕ} (D : PSL2EvenData G q)

/-- **[SC25, Prop. 3.10] for `PSL₂(2ⁿ)`**. Let `K` be an OS complex with the edge
orbits of [OS02, Example 3.4] (`EvenEdgeTypes`), and `vB, vm, vp` vertices with stabilizers
`B, Dm, Dp`. Some `OSCx` rewiring of `K` (same cells and actions; at most two slides of the
`C₂`-orbits) has the pattern of [SC25, Figure 1]: `B –T– Dm`, `B –C₂– Dp`, `Dm –C₂– Dp`. -/
theorem connectEven (hq : 4 ≤ q) {K : CombComplex G} (hK : OSCx K) {eT ec₁ ec₂ : K.E}
    (hE : EvenEdgeTypes D K eT ec₁ ec₂) {vB vm vp : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureEven R.cx (K.eorb eT) (K.eorb ec₁) (K.eorb ec₂) vB vm vp := by
  obtain ⟨gT, hgT⟩ := hE.stab_eT
  obtain ⟨g₁, hg₁⟩ := hE.stab_ec₁
  obtain ⟨g₂, hg₂⟩ := hE.stab_ec₂
  have nz : ∀ {e : K.E} {X : Subgroup G} {g : G}, stabilizer G e = conjugateBy g X →
      stabilizer G (g⁻¹ • e) = X := by
    intro e X g h
    rw [stabilizer_smul_eq_stabilizer_map_conj, h]
    exact conjugateBy_inv_conjugateBy g X
  have hE' : EvenEdgeTypes D K (gT⁻¹ • eT) (g₁⁻¹ • ec₁) (g₂⁻¹ • ec₂) :=
    ⟨⟨1, by rw [nz hgT, conjugateBy_one]⟩, ⟨1, by rw [nz hg₁, conjugateBy_one]⟩, ⟨1, by rw [nz hg₂, conjugateBy_one]⟩,
      by rw [K.eorb_smul, K.eorb_smul]; exact hE.ne₁₂,
      fun e => by rw [K.eorb_smul, K.eorb_smul, K.eorb_smul]; exact hE.orbits e⟩
  obtain ⟨R, hR, hF⟩ := ConnectEven.main D hq hK hE' (nz hgT) (nz hg₁) (nz hg₂) hB hm hp
  rw [K.eorb_smul, K.eorb_smul, K.eorb_smul] at hF
  exact ⟨R, hR, hF⟩

/-- **How the orbits connect, `PSL₂(2ⁿ)`** ([SC25, Prop. 3.10]): from an
OS complex with the edge orbits of [OS02, Example 3.4] to one with, in addition, the pattern of
[SC25, Figure 1] (for every choice of vertices `vB, vm, vp` with stabilizers `B, Dm, Dp`). -/
theorem howOrbitsConnect_even (hq : 4 ≤ q)
    (h : ∃ K : CombComplex G, OSCx K ∧ ∃ eT ec₁ ec₂ : K.E, EvenEdgeTypes D K eT ec₁ ec₂) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT ec₁ ec₂ : K.E, EvenEdgeTypes D K eT ec₁ ec₂ ∧
      ∀ vB vm vp : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → FigureEven K (K.eorb eT) (K.eorb ec₁) (K.eorb ec₂) vB vm vp := by
  obtain ⟨K, hK, eT, ec₁, ec₂, hE⟩ := h
  obtain ⟨vB, hB, -⟩ := hK.stabParam.existsUnique D.B (D.core.maxSolv 0)
  obtain ⟨vm, hm, -⟩ := hK.stabParam.existsUnique D.Dm (D.core.maxSolv 1)
  obtain ⟨vp, hp, -⟩ := hK.stabParam.existsUnique D.Dp (D.core.maxSolv 2)
  obtain ⟨R, hR, hF⟩ := connectEven D hq hK hE hB hm hp
  refine ⟨R.cx, hR, eT, ec₁, ec₂, ⟨hE.1, hE.2, hE.3, hE.4, hE.5⟩, fun vB' vm' vp' hB' hm' hp' => ?_⟩
  have e1 : vB' = vB := hR.stabParam.eq_of_stab (hB'.trans hB.symm)
  have e2 : vm' = vm := hR.stabParam.eq_of_stab (hm'.trans hm.symm)
  have e3 : vp' = vp := hR.stabParam.eq_of_stab (hp'.trans hp.symm)
  subst e1 e2 e3
  exact hF

end Final

end CDCompact.OSExamples
