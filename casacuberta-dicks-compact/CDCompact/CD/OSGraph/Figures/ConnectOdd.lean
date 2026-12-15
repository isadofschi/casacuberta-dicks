/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.ConnectOddCommon
import CDCompact.Shared.Data.Fin.Cases

/-!
# How the orbits connect for `PSL₂(q)`, `q` odd, `q ≡ ±3 mod 8`, `q ≥ 11`: the five cases
([SC25, Prop. 3.10])

With the common steps of `ConnectOddCommon.lean`, the case written as `q % 24 = r`:
`r = 3` (`q = 3ⁿ`, `n` odd), `19`, `11`, `13`, `5`: `connectOdd_<r>`, `howOrbitsConnect_odd_<r>`,
figures `FigureOdd_<r>` ([SC25, Figure 1]).
* `3`, `11`, `5`: `T, W, Y` forced; one `C`-slide (to `Dp`, `Dp`, `B`).
* `19`, `13`: `T, W` forced; at most one `Y`-slide (to `B`) and one `C`-slide (to `Dp`, `Dm`).

Only arithmetic on `q` is used; the case `3ⁿ` is stated for `q % 24 = 3` (which holds for
`q = 3ⁿ`, `n` odd). No hypothesis beyond `PSL2OddData` is needed.

## Source

[SC25, Prop. 3.10], odd cases `q ≡ 3, 19, 11, 13, 5 mod 24` on the complex of [OS02, Ex. 3.5]. The
cases `13` and `5` are the figures that [PSC25, §3] uses for Theorem C.
-/

open Set MulAction CDCompact.Comb CDCompact.OSChain

namespace CDCompact.OSExamples

open CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-! ### The figures -/

/-- **[SC25, Figure 1], `q = 3ⁿ`** (`n` odd): `B –T– Dm`, `B –C₃– Tet`, `Tet –C₂²– Dp`,
`Dm –C₂– Dp`. Arguments: orbits `jT jW jY jC`, vertices `vB vm vp vt` of the four types. -/
def FigureOdd_3 (K : CombComplex G) (jT jW jY jC : orbitRel.Quotient G K.E) (vB vm vp vt : K.V) :
    Prop :=
  K.pattern jT = s(K.vtype vB, K.vtype vm) ∧ K.pattern jY = s(K.vtype vB, K.vtype vt) ∧
    K.pattern jW = s(K.vtype vt, K.vtype vp) ∧ K.pattern jC = s(K.vtype vm, K.vtype vp)

/-- **[SC25, Figure 1], `q ≡ 19 mod 24`**: the same pattern as `3ⁿ`. -/
def FigureOdd_19 (K : CombComplex G) (jT jW jY jC : orbitRel.Quotient G K.E)
    (vB vm vp vt : K.V) : Prop :=
  K.pattern jT = s(K.vtype vB, K.vtype vm) ∧ K.pattern jY = s(K.vtype vB, K.vtype vt) ∧
    K.pattern jW = s(K.vtype vt, K.vtype vp) ∧ K.pattern jC = s(K.vtype vm, K.vtype vp)

/-- **[SC25, Figure 1], `q ≡ 11 mod 24`**: `B –T– Dm`, `Tet –C₂²– Dp`, `Tet –C₃– Dp`,
`Dm –C₂– Dp`. -/
def FigureOdd_11 (K : CombComplex G) (jT jW jY jC : orbitRel.Quotient G K.E)
    (vB vm vp vt : K.V) : Prop :=
  K.pattern jT = s(K.vtype vB, K.vtype vm) ∧ K.pattern jW = s(K.vtype vt, K.vtype vp) ∧
    K.pattern jY = s(K.vtype vt, K.vtype vp) ∧ K.pattern jC = s(K.vtype vm, K.vtype vp)

/-- **[SC25, Figure 1], `q ≡ 13 mod 24`**: `B –T– Dm`, `B –C₃– Tet`, `Tet –C₂²– Dm`,
`Dm –C₂– Dp`. -/
def FigureOdd_13 (K : CombComplex G) (jT jW jY jC : orbitRel.Quotient G K.E)
    (vB vm vp vt : K.V) : Prop :=
  K.pattern jT = s(K.vtype vB, K.vtype vm) ∧ K.pattern jY = s(K.vtype vB, K.vtype vt) ∧
    K.pattern jW = s(K.vtype vt, K.vtype vm) ∧ K.pattern jC = s(K.vtype vm, K.vtype vp)

/-- **[SC25, Figure 1], `q ≡ 5 mod 24`, `q ≥ 29`**: `B –T– Dm`, `B –C₂– Dp`, `Dp –C₃– Tet`,
`Dm –C₂²– Tet`. -/
def FigureOdd_5 (K : CombComplex G) (jT jW jY jC : orbitRel.Quotient G K.E)
    (vB vm vp vt : K.V) : Prop :=
  K.pattern jT = s(K.vtype vB, K.vtype vm) ∧ K.pattern jC = s(K.vtype vB, K.vtype vp) ∧
    K.pattern jY = s(K.vtype vp, K.vtype vt) ∧ K.pattern jW = s(K.vtype vm, K.vtype vt)

namespace ConnectOdd

variable {p q : ℕ} (D : PSL2OddData G p q) [Finite G] {K : CombComplex G}

/-! ### The five cases -/

section Cases

variable (hq : 11 ≤ q) (hK : OSCx K) {eT eW eY ec : K.E} (hE : OddEdgeTypes D K eT eW eY ec)
  (hTe : stabilizer G eT = D.T) (hWe : stabilizer G eW = D.W) (hYe : stabilizer G eY = D.Y)
  (hce : stabilizer G ec = Subgroup.zpowers D.c) {v : Fin 4 → K.V}
  (hv : ∀ i, stabilizer G (v i) = oddMax D.B D.Dm D.Dp D.Tet i)
include hq hK hE hTe hWe hYe hce hv

omit hK hE hv in
/-- Distinct edge orbits (stabilizer orders `(q−1)/2 ≥ 5, 4, 3, 2`). -/
lemma eorb_ne_all :
    K.eorb eT ≠ K.eorb ec ∧ K.eorb eW ≠ K.eorb ec ∧ K.eorb eY ≠ K.eorb ec ∧
      K.eorb eT ≠ K.eorb eY ∧ K.eorb eW ≠ K.eorb eY := by
  have h5 := D.five_le_T hq
  refine ⟨eorb_ne hTe hce ?_, eorb_ne hWe hce ?_, eorb_ne hYe hce ?_, eorb_ne hTe hYe ?_,
    eorb_ne hWe hYe ?_⟩ <;> simp only [D.card_W, D.card_Y, D.card_zc] <;> omega

/-- Case `q % 24 = 3` (`q = 3ⁿ`, `n` odd): only the `C`-slide (to `Dp`). -/
theorem main_3 (h24 : q % 24 = 3) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_3 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) (v 0) (v 1) (v 2) (v 3) := by
  have h8 : q % 8 = 3 := by omega
  have hq8 : q % 8 = 3 ∨ q % 8 = 5 := Or.inl h8
  have hpl : ipl q = 2 := by simp [ipl, h8]
  have hmi : imi q = 1 := by simp [imi, h8]
  obtain ⟨n1, n2, n3, -, -⟩ := eorb_ne_all D hq hTe hWe hYe hce
  obtain ⟨hpT, hpW, i, hi3, hi, hpY⟩ := common D hq hq8 hK hE hv
  have hi0 : i = 0 := by
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · rfl
    · rw [D.M1, D.card_Dm] at hi; omega
    · rw [D.M2, D.card_Dp] at hi; omega
    · exact absurd rfl hi3
  subst hi0
  obtain ⟨w, hw, hwt⟩ := cfixed D hv (i := 2) (by rw [D.M2, D.card_Dp]; omega)
  obtain ⟨R, hR, hoth, hC⟩ := stepC D hq8 hK hE hv hce hpT hpW hw
    (by rw [hwt, hmi]; exact vne D hK hv (by decide))
  rw [hpl] at hpW
  rw [hwt, hmi] at hC
  exact ⟨R, hR, (hoth _ n1).trans hpT, (hoth _ n3).trans (hpY.trans Sym2.eq_swap),
    (hoth _ n2).trans hpW, hC⟩

/-- Case `q % 24 = 19`: `Y`-slide (if needed) to `B`, `C`-slide to `Dp`. -/
theorem main_19 (h24 : q % 24 = 19) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_19 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) (v 0) (v 1) (v 2)
        (v 3) := by
  have h8 : q % 8 = 3 := by omega
  have hq8 : q % 8 = 3 ∨ q % 8 = 5 := Or.inl h8
  have hpl : ipl q = 2 := by simp [ipl, h8]
  have hmi : imi q = 1 := by simp [imi, h8]
  obtain ⟨n1, n2, n3, n4, n5⟩ := eorb_ne_all D hq hTe hWe hYe hce
  obtain ⟨hpT, hpW, i, hi3, hi, hpY⟩ := common D hq hq8 hK hE hv
  obtain ⟨R₁, hR₁, hoth₁, hY₁⟩ := stageY D hK hE hv (by omega) hYe hpT hi3 hi hpY
  have hpT₁ : R₁.cx.pattern (K.eorb eT) = _ := (hoth₁ _ n4).trans hpT
  have hpW₁ : R₁.cx.pattern (K.eorb eW) = _ := (hoth₁ _ n5).trans hpW
  obtain ⟨w, hw, hwt⟩ := cfixed D (K := R₁.cx) hv (i := 2) (by rw [D.M2, D.card_Dp]; omega)
  obtain ⟨R₂, hR₂, hoth₂, hC⟩ := stepC D hq8 (K := R₁.cx) hR₁ (hE.rewire R₁) hv hce hpT₁ hpW₁ hw
    (by rw [hwt, hmi]; exact vne D hR₁ hv (by decide))
  rw [hpl] at hpW₁
  rw [hwt, hmi] at hC
  exact ⟨Rewire.flat R₂, hR₂, (hoth₂ _ n1).trans hpT₁,
    (hoth₂ _ n3).trans (hY₁.trans Sym2.eq_swap), (hoth₂ _ n2).trans hpW₁, hC⟩

/-- Case `q % 24 = 11`: only the `C`-slide (to `Dp`). -/
theorem main_11 (h24 : q % 24 = 11) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_11 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) (v 0) (v 1) (v 2)
        (v 3) := by
  have h8 : q % 8 = 3 := by omega
  have hq8 : q % 8 = 3 ∨ q % 8 = 5 := Or.inl h8
  have hpl : ipl q = 2 := by simp [ipl, h8]
  have hmi : imi q = 1 := by simp [imi, h8]
  obtain ⟨n1, n2, n3, -, -⟩ := eorb_ne_all D hq hTe hWe hYe hce
  obtain ⟨hpT, hpW, i, hi3, hi, hpY⟩ := common D hq hq8 hK hE hv
  have hi2 : i = 2 := by
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exact (three_dvd_B D hi (by omega)).elim
    · rw [D.M1, D.card_Dm] at hi; omega
    · rfl
    · exact absurd rfl hi3
  subst hi2
  obtain ⟨w, hw, hwt⟩ := cfixed D hv (i := 2) (by rw [D.M2, D.card_Dp]; omega)
  obtain ⟨R, hR, hoth, hC⟩ := stepC D hq8 hK hE hv hce hpT hpW hw
    (by rw [hwt, hmi]; exact vne D hK hv (by decide))
  rw [hpl] at hpW
  rw [hwt, hmi] at hC
  exact ⟨R, hR, (hoth _ n1).trans hpT, (hoth _ n2).trans hpW, (hoth _ n3).trans hpY, hC⟩

/-- Case `q % 24 = 13`: `Y`-slide (if needed) to `B`, `C`-slide to `Dm`. -/
theorem main_13 (h24 : q % 24 = 13) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_13 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) (v 0) (v 1) (v 2)
        (v 3) := by
  have h8 : q % 8 = 5 := by omega
  have hq8 : q % 8 = 3 ∨ q % 8 = 5 := Or.inr h8
  have hpl : ipl q = 1 := by simp [ipl, h8]
  have hmi : imi q = 2 := by simp [imi, h8]
  obtain ⟨n1, n2, n3, n4, n5⟩ := eorb_ne_all D hq hTe hWe hYe hce
  obtain ⟨hpT, hpW, i, hi3, hi, hpY⟩ := common D hq hq8 hK hE hv
  obtain ⟨R₁, hR₁, hoth₁, hY₁⟩ := stageY D hK hE hv (by omega) hYe hpT hi3 hi hpY
  have hpT₁ : R₁.cx.pattern (K.eorb eT) = _ := (hoth₁ _ n4).trans hpT
  have hpW₁ : R₁.cx.pattern (K.eorb eW) = _ := (hoth₁ _ n5).trans hpW
  obtain ⟨w, hw, hwt⟩ := cfixed D (K := R₁.cx) hv (i := 1) (by rw [D.M1, D.card_Dm]; omega)
  obtain ⟨R₂, hR₂, hoth₂, hC⟩ := stepC D hq8 (K := R₁.cx) hR₁ (hE.rewire R₁) hv hce hpT₁ hpW₁ hw
    (by rw [hwt, hmi]; exact vne D hR₁ hv (by decide))
  rw [hpl] at hpW₁
  rw [hwt, hmi] at hC
  exact ⟨Rewire.flat R₂, hR₂, (hoth₂ _ n1).trans hpT₁,
    (hoth₂ _ n3).trans (hY₁.trans Sym2.eq_swap), (hoth₂ _ n2).trans hpW₁,
    hC.trans Sym2.eq_swap⟩

/-- Case `q % 24 = 5` (`q ≥ 29`): only the `C`-slide (to `B`). -/
theorem main_5 (h24 : q % 24 = 5) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_5 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) (v 0) (v 1) (v 2)
        (v 3) := by
  have h8 : q % 8 = 5 := by omega
  have hq8 : q % 8 = 3 ∨ q % 8 = 5 := Or.inr h8
  have hpl : ipl q = 1 := by simp [ipl, h8]
  have hmi : imi q = 2 := by simp [imi, h8]
  obtain ⟨n1, n2, n3, -, -⟩ := eorb_ne_all D hq hTe hWe hYe hce
  obtain ⟨hpT, hpW, i, hi3, hi, hpY⟩ := common D hq hq8 hK hE hv
  have hi2 : i = 2 := by
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exact (three_dvd_B D hi (by omega)).elim
    · rw [D.M1, D.card_Dm] at hi; omega
    · rfl
    · exact absurd rfl hi3
  subst hi2
  obtain ⟨w, hw, hwt⟩ := cfixed D hv (i := 0) (by rw [D.M0]; exact two_dvd_B D h8)
  obtain ⟨R, hR, hoth, hC⟩ := stepC D hq8 hK hE hv hce hpT hpW hw
    (by rw [hwt, hmi]; exact vne D hK hv (by decide))
  rw [hpl] at hpW
  rw [hwt, hmi] at hC
  exact ⟨R, hR, (hoth _ n1).trans hpT, hC.trans Sym2.eq_swap,
    (hoth _ n3).trans (hpY.trans Sym2.eq_swap), (hoth _ n2).trans (hpW.trans Sym2.eq_swap)⟩

end Cases

end ConnectOdd

/-! ### Main statements -/

section Final

variable [Finite G] {p q : ℕ} (D : PSL2OddData G p q) {K : CombComplex G}

/-- **[SC25, Prop. 3.10], `q = 3ⁿ`** (`n` odd; stated for `q % 24 = 3`). Some
`OSCx` rewiring of `K` (one slide of the `C₂`-orbit) has the pattern `FigureOdd_3`. -/
theorem connectOdd_3 (hq : 11 ≤ q) (h24 : q % 24 = 3) (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp)
    (ht : stabilizer G vt = D.Tet) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_3 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.connect_of_exact D FigureOdd_3
    (fun {_} hK {_ _ _ _} hE hT hW hY hc _ hv => ConnectOdd.main_3 D hq hK hE hT hW hY hc hv h24) hK hE hB hm
    hp ht

/-- **[SC25, Prop. 3.10], `q ≡ 19 mod 24`** (at most two slides: `Y` and `C₂`). -/
theorem connectOdd_19 (hq : 11 ≤ q) (h24 : q % 24 = 19) (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp)
    (ht : stabilizer G vt = D.Tet) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_19 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.connect_of_exact D FigureOdd_19
    (fun {_} hK {_ _ _ _} hE hT hW hY hc _ hv => ConnectOdd.main_19 D hq hK hE hT hW hY hc hv h24) hK hE hB hm
    hp ht

/-- **[SC25, Prop. 3.10], `q ≡ 11 mod 24`** (one slide of the `C₂`-orbit). -/
theorem connectOdd_11 (hq : 11 ≤ q) (h24 : q % 24 = 11) (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp)
    (ht : stabilizer G vt = D.Tet) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_11 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.connect_of_exact D FigureOdd_11
    (fun {_} hK {_ _ _ _} hE hT hW hY hc _ hv => ConnectOdd.main_11 D hq hK hE hT hW hY hc hv h24) hK hE hB hm
    hp ht

/-- **[SC25, Prop. 3.10], `q ≡ 13 mod 24`** (at most two slides: `Y` and `C₂`). -/
theorem connectOdd_13 (hq : 11 ≤ q) (h24 : q % 24 = 13) (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp)
    (ht : stabilizer G vt = D.Tet) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_13 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.connect_of_exact D FigureOdd_13
    (fun {_} hK {_ _ _ _} hE hT hW hY hc _ hv => ConnectOdd.main_13 D hq hK hE hT hW hY hc hv h24) hK hE hB hm
    hp ht

/-- **[SC25, Prop. 3.10], `q ≡ 5 mod 24`** (`q ≥ 29` from `11 ≤ q`; one slide of the
`C₂`-orbit). -/
theorem connectOdd_5 (hq : 11 ≤ q) (h24 : q % 24 = 5) (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp)
    (ht : stabilizer G vt = D.Tet) :
    ∃ R : Rewire K, OSCx R.cx ∧
      FigureOdd_5 R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.connect_of_exact D FigureOdd_5
    (fun {_} hK {_ _ _ _} hE hT hW hY hc _ hv => ConnectOdd.main_5 D hq hK hE hT hW hY hc hv h24) hK hE hB hm
    hp ht

/-- **How the orbits connect, `q = 3ⁿ`** (`q % 24 = 3`; [SC25, Prop. 3.10]). -/
theorem howOrbitsConnect_odd_3 (hq : 11 ≤ q) (h24 : q % 24 = 3)
    (h : ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_3 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.howOrbitsConnect_of D FigureOdd_3
    (fun {_} hK {_ _ _ _} hE {_ _ _ _} hB hm hp ht => connectOdd_3 D hq h24 hK hE hB hm hp ht) h

/-- **How the orbits connect, `q ≡ 19 mod 24`**. -/
theorem howOrbitsConnect_odd_19 (hq : 11 ≤ q) (h24 : q % 24 = 19)
    (h : ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_19 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.howOrbitsConnect_of D FigureOdd_19
    (fun {_} hK {_ _ _ _} hE {_ _ _ _} hB hm hp ht => connectOdd_19 D hq h24 hK hE hB hm hp ht) h

/-- **How the orbits connect, `q ≡ 11 mod 24`**. -/
theorem howOrbitsConnect_odd_11 (hq : 11 ≤ q) (h24 : q % 24 = 11)
    (h : ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_11 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.howOrbitsConnect_of D FigureOdd_11
    (fun {_} hK {_ _ _ _} hE {_ _ _ _} hB hm hp ht => connectOdd_11 D hq h24 hK hE hB hm hp ht) h

/-- **How the orbits connect, `q ≡ 13 mod 24`**. -/
theorem howOrbitsConnect_odd_13 (hq : 11 ≤ q) (h24 : q % 24 = 13)
    (h : ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_13 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.howOrbitsConnect_of D FigureOdd_13
    (fun {_} hK {_ _ _ _} hE {_ _ _ _} hB hm hp ht => connectOdd_13 D hq h24 hK hE hB hm hp ht) h

/-- **How the orbits connect, `q ≡ 5 mod 24`** (`q ≥ 29`). -/
theorem howOrbitsConnect_odd_5 (hq : 11 ≤ q) (h24 : q % 24 = 5)
    (h : ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_5 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  ConnectOdd.howOrbitsConnect_of D FigureOdd_5
    (fun {_} hK {_ _ _ _} hE {_ _ _ _} hB hm hp ht => connectOdd_5 D hq h24 hK hE hB hm hp ht) h

end Final

end CDCompact.OSExamples
