/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.TableEven
import CDCompact.OS.S3.Examples.TableOdd
import CDCompact.OS.S3.Examples.TableSuzuki
import CDCompact.CD.OSGraph.Figures.ConnectEven
import CDCompact.CD.OSGraph.Figures.ConnectOdd
import CDCompact.CD.OSGraph.Figures.ConnectSuzuki
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even
import CDCompact.FiniteSimpleGroups.PSL2.Data.Odd
import CDCompact.FiniteSimpleGroups.Suzuki.Data.Main
import CDCompact.Shared.Data.Fin.Cases

/-!
# End-to-end: [OS02, Examples 3.4/3.5/3.7] ⇒ [SC25, Prop. 3.10]

* `Example34Concl.toEdge` / `Example35Concl.toEdge` / `Example37Concl.toEdge`: the conclusion of
  [OS02, Ex. 3.4/3.5/3.7] gives `OSCx K` and the edge-orbit representatives (`EvenEdgeTypes`,
  `OddEdgeTypes`, `SuzukiEdgeTypes`).
* `xos_even`, `xos_odd_{3,19,11,13,5}`, `xos_suzuki`: from the group data, an `OSCx` complex with
  the edge orbits of [OS02, Ex. 3.4/3.5/3.7] and the pattern of [SC25, Figure 1] ([SC25, Prop.
  3.10]).
* `xos_even_concrete`, `xos_odd_r_concrete`, `xos_suzuki_concrete`: the same for
  `PSL(2, GF(2ⁿ))`, `PSL(2, GF(pᵏ))` (`pᵏ ≡ r mod 24`) and `Sz(2^(2k+1))`, via
  `psl2EvenDataExt`, `psl2OddDataExt`, `suzukiDataExt`.

## Source

[SC25, Prop. 3.10], composed with [OS02, Ex. 3.4, 3.5, 3.7].
-/

open Subgroup (conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mul)
open CDCompact.Comb CDCompact.OSChain MulAction
open scoped MatrixGroups

namespace CDCompact.OSExamples

open CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-! ### Orbit-type counts and edge representatives -/

lemma isConj_iff {X Y : Subgroup G} : IsConjSubgroup X Y ↔ ∃ g : G, X = conjugateBy g Y := by
  constructor
  · rintro ⟨g, hg⟩
    exact ⟨g⁻¹, by rw [← conjugateBy_inv_conjugateBy g X]; exact congrArg (conjugateBy g⁻¹) hg⟩
  · rintro ⟨g, rfl⟩
    exact ⟨g⁻¹, conjugateBy_inv_conjugateBy g Y⟩

lemma orbTypeCount_conj (C : Smith.PermComplex.{0} G ℤ) (g : G) (H : Subgroup G) (n : ℕ) :
    orbTypeCount C (conjugateBy g H) n = orbTypeCount C H n := by
  unfold orbTypeCount
  refine Nat.card_congr (Equiv.subtypeEquivRight fun ω => ?_)
  refine exists_congr fun i => and_congr_right fun _ => ?_
  rw [isConj_iff, isConj_iff]
  constructor
  · rintro ⟨k, hk⟩
    exact ⟨k * g, by rw [conjugateBy_mul]; exact hk⟩
  · rintro ⟨k, hk⟩
    exact ⟨k * g⁻¹, by rw [conjugateBy_mul, conjugateBy_inv_conjugateBy]; exact hk⟩

variable (K : CombComplex G)

/-- Edge orbits whose stabilizers are conjugate to `H`. -/
lemma orbTypeCount_one_eq (H : Subgroup G) :
    orbTypeCount K.perm H 1 = Nat.card {ω : orbitRel.Quotient G K.E //
      ∃ e : K.E, K.eorb e = ω ∧ ∃ g : G, stabilizer G e = conjugateBy g H} := by
  unfold orbTypeCount
  refine Nat.card_congr (Equiv.subtypeEquivRight fun ω => ?_)
  refine exists_congr fun e => and_congr_right fun _ => ?_
  exact isConj_iff

variable {K}

/-- One orbit of edges with stabilizers conjugate to `H`. -/
lemma exists_edge_of_count_one {H : Subgroup G} (h : orbTypeCount K.perm H 1 = 1) :
    ∃ e₀ : K.E, (∃ g : G, stabilizer G e₀ = conjugateBy g H) ∧
      ∀ e : K.E, (∃ g : G, stabilizer G e = conjugateBy g H) → K.eorb e = K.eorb e₀ := by
  rw [orbTypeCount_one_eq] at h
  obtain ⟨hsub, hne⟩ := Nat.card_eq_one_iff_unique.mp h
  obtain ⟨⟨ω, e₀, rfl, hg⟩⟩ := hne
  refine ⟨e₀, hg, fun e he => ?_⟩
  have := hsub.elim ⟨K.eorb e, e, rfl, he⟩ ⟨K.eorb e₀, e₀, rfl, hg⟩
  exact congrArg Subtype.val this

/-- Two orbits of edges with stabilizers conjugate to `H`. -/
lemma exists_edges_of_count_two {H : Subgroup G} (h : orbTypeCount K.perm H 1 = 2) :
    ∃ e₁ e₂ : K.E, (∃ g : G, stabilizer G e₁ = conjugateBy g H) ∧ (∃ g : G, stabilizer G e₂ = conjugateBy g H) ∧
      K.eorb e₁ ≠ K.eorb e₂ ∧
      ∀ e : K.E, (∃ g : G, stabilizer G e = conjugateBy g H) → K.eorb e = K.eorb e₁ ∨ K.eorb e = K.eorb e₂ := by
  rw [orbTypeCount_one_eq] at h
  obtain ⟨x, y, hxy, hu⟩ := Nat.card_eq_two_iff.mp h
  obtain ⟨e₁, hx1, hx2⟩ := x.2
  obtain ⟨e₂, hy1, hy2⟩ := y.2
  refine ⟨e₁, e₂, hx2, hy2, fun heq => hxy (Subtype.ext (hx1.symm.trans (heq.trans hy1))), ?_⟩
  intro e he
  have hm : (⟨K.eorb e, e, rfl, he⟩ : {ω : orbitRel.Quotient G K.E //
      ∃ e : K.E, K.eorb e = ω ∧ ∃ g : G, stabilizer G e = conjugateBy g H}) ∈ ({x, y} : Set _) := by
    rw [hu]; trivial
  rcases hm with hm | hm
  · exact Or.inl ((congrArg Subtype.val hm).trans hx1.symm)
  · exact Or.inr ((congrArg Subtype.val hm).trans hy1.symm)

/-! ### `OSCx` from the table conclusion -/


/-- `OSCx` from the common fields of the `Example3xConcl`. -/
lemma osCx_of_core {B : Subgroup G} {n k : ℕ} {M : Fin n → Subgroup G} {Hc : Fin k → Subgroup G}
    [Finite G] (core : OSGroupCore G B M Hc) {K : CombComplex G}
    (hV : Finite K.V) (hE : Finite K.E) (hF : Finite K.F) (hU : K.perm.HUniv (SLV G))
    (hD : AllStabD K (R32s (SLV G))) (h0 : ∀ i, orbTypeCount K.perm (M i) 0 = 1)
    (hfr : ∀ σ : K.F, stabilizer G σ = ⊥) (hF1 : Nat.card (orbitRel.Quotient G K.F) = 1) :
    OSCx K := by
  refine ⟨core.not_solv, hV, hE, hF, hU, hD, fun M' hM' => ?_, ?_⟩
  · obtain ⟨i, g, rfl⟩ := core.cover M' (isMaxIn_SLV_iff.mp hM')
    rw [orbTypeCount_conj]
    exact h0 i
  · rw [orbTypeCount_bot_two K hfr, hF1]

/-! ### Bridges: `Example3xConcl ⇒ OSCx ∧ edge representatives` -/

/-- **[OS02, Ex. 3.4]** gives an `OSCx` complex with the edge orbits `EvenEdgeTypes`. -/
theorem Example34Concl.toEdge [Finite G] {q : ℕ} {D : PSL2EvenData G q} {K : CombComplex G}
    (h : Example34Concl D K) :
    OSCx K ∧ ∃ eT ec₁ ec₂ : K.E, EvenEdgeTypes D K eT ec₁ ec₂ := by
  obtain ⟨hV, hE, hF, -, -, hU, hD, -, -, hB, hm, hp, he, hT, hc, hfr, hF1⟩ := h
  refine ⟨osCx_of_core D.core hV hE hF hU hD (fun i => ?_) hfr hF1, ?_⟩
  · fin_cases i
    exacts [hB, hm, hp]
  · obtain ⟨eT, sT, oT⟩ := exists_edge_of_count_one hT
    obtain ⟨e₁, e₂, s₁, s₂, hne, o⟩ := exists_edges_of_count_two hc
    refine ⟨eT, e₁, e₂, ⟨sT, s₁, s₂, hne, fun e => ?_⟩⟩
    obtain ⟨j, g, hg⟩ := he e
    rcases Fin.two_cases j with rfl | rfl
    · exact Or.inl (oT e ⟨g, hg⟩)
    · exact (o e ⟨g, hg⟩).elim (Or.inr ∘ Or.inl) (Or.inr ∘ Or.inr)

/-- **[OS02, Ex. 3.5]** gives an `OSCx` complex with the edge orbits `OddEdgeTypes`. -/
theorem Example35Concl.toEdge [Finite G] {p q : ℕ} {D : PSL2OddData G p q} {K : CombComplex G}
    (h : Example35Concl D K) :
    OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec := by
  obtain ⟨hV, hE, hF, -, -, hU, hD, -, -, hB, hm, hp, ht, he, hT, hW, hY, hc, hfr, hF1⟩ := h
  refine ⟨osCx_of_core D.core hV hE hF hU hD (fun i => ?_) hfr hF1, ?_⟩
  · fin_cases i
    exacts [hB, hm, hp, ht]
  · obtain ⟨eT, sT, oT⟩ := exists_edge_of_count_one hT
    obtain ⟨eW, sW, oW⟩ := exists_edge_of_count_one hW
    obtain ⟨eY, sY, oY⟩ := exists_edge_of_count_one hY
    obtain ⟨ec, sc, oc⟩ := exists_edge_of_count_one hc
    refine ⟨eT, eW, eY, ec, ⟨sT, sW, sY, sc, fun e => ?_⟩⟩
    obtain ⟨j, g, hg⟩ := he e
    fin_cases j
    · exact Or.inl (oT e ⟨g, hg⟩)
    · exact Or.inr (Or.inl (oW e ⟨g, hg⟩))
    · exact Or.inr (Or.inr (Or.inl (oY e ⟨g, hg⟩)))
    · exact Or.inr (Or.inr (Or.inr (oc e ⟨g, hg⟩)))

/-- **[OS02, Ex. 3.7]** gives an `OSCx` complex with the edge orbits `SuzukiEdgeTypes`. -/
theorem Example37Concl.toEdge [Finite G] {q r : ℕ} {D : SuzukiData G q r} {K : CombComplex G}
    (h : Example37Concl D K) :
    OSCx K ∧ ∃ eT eρ₁ eρ₂ eσ : K.E, SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ := by
  obtain ⟨hV, hE, hF, -, -, hU, hD, -, -, hB, hN, hp, hm, he, hT, hρ, hσ, hfr, hF1⟩ := h
  refine ⟨osCx_of_core D.core hV hE hF hU hD (fun i => ?_) hfr hF1, ?_⟩
  · fin_cases i
    exacts [hB, hN, hp, hm]
  · obtain ⟨eT, sT, oT⟩ := exists_edge_of_count_one hT
    obtain ⟨e₁, e₂, s₁, s₂, hne, o⟩ := exists_edges_of_count_two hρ
    obtain ⟨eσ, sσ, oσ⟩ := exists_edge_of_count_one hσ
    refine ⟨eT, e₁, e₂, eσ, ⟨sT, s₁, s₂, sσ, hne, fun e => ?_⟩⟩
    obtain ⟨j, g, hg⟩ := he e
    fin_cases j
    · exact Or.inl (oT e ⟨g, hg⟩)
    · exact (o e ⟨g, hg⟩).elim (Or.inr ∘ Or.inl) (Or.inr ∘ Or.inr ∘ Or.inl)
    · exact Or.inr (Or.inr (Or.inr (oσ e ⟨g, hg⟩)))

/-! ### End-to-end theorems -/

/-- **[OS02, Ex. 3.4] ⇒ [SC25, Prop. 3.10], `PSL₂(2ⁿ)`.** -/
theorem xos_even [Finite G] {q : ℕ}
    (D : PSL2EvenData G q) (hq : 4 ≤ q) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT ec₁ ec₂ : K.E, EvenEdgeTypes D K eT ec₁ ec₂ ∧
      ∀ vB vm vp : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → FigureEven K (K.eorb eT) (K.eorb ec₁) (K.eorb ec₂) vB vm vp := by
  obtain ⟨K, hK⟩ : ∃ K : CombComplex G, Example34Concl D K := example34 D hq
  obtain ⟨hOS, hE⟩ := hK.toEdge
  exact howOrbitsConnect_even D hq ⟨K, hOS, hE⟩

/-- **[OS02, Ex. 3.7] ⇒ [SC25, Prop. 3.10], `Sz(q)`.** -/
theorem xos_suzuki [Finite G] {q r : ℕ}
    (D : SuzukiData G q r) (hq : 8 ≤ q) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eρ₁ eρ₂ eσ : K.E, SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ ∧
      ∀ vB vN vp vm : K.V, stabilizer G vB = D.B → stabilizer G vN = D.N →
        stabilizer G vp = D.Mp → stabilizer G vm = D.Mm →
        FigureSuzuki K (K.eorb eT) (K.eorb eρ₁) (K.eorb eρ₂) (K.eorb eσ) vB vN vp vm := by
  obtain ⟨K, hK⟩ : ∃ K : CombComplex G, Example37Concl D K := example37 D hq
  obtain ⟨hOS, hE⟩ := hK.toEdge
  exact howOrbitsConnect_suzuki D hq ⟨K, hOS, hE⟩

section Odd

variable [Finite G] {p q : ℕ}
  (D : PSL2OddData G p q)
  (hq : 11 ≤ q)
include hq

private theorem odd_start (hq8 : q % 8 = 3 ∨ q % 8 = 5) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec := by
  obtain ⟨K, hK⟩ : ∃ K : CombComplex G, Example35Concl D K := example35 D hq hq8
  obtain ⟨hOS, hE⟩ := hK.toEdge
  exact ⟨K, hOS, hE⟩

/-- **[OS02, Ex. 3.5] ⇒ [SC25, Prop. 3.10], `q ≡ 3 mod 24`.** -/
theorem xos_odd_3 (h24 : q % 24 = 3) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_3 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  howOrbitsConnect_odd_3 D hq h24 (odd_start D hq (by omega))

/-- **[OS02, Ex. 3.5] ⇒ [SC25, Prop. 3.10], `q ≡ 19 mod 24`.** -/
theorem xos_odd_19 (h24 : q % 24 = 19) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_19 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  howOrbitsConnect_odd_19 D hq h24 (odd_start D hq (by omega))

/-- **[OS02, Ex. 3.5] ⇒ [SC25, Prop. 3.10], `q ≡ 11 mod 24`.** -/
theorem xos_odd_11 (h24 : q % 24 = 11) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_11 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  howOrbitsConnect_odd_11 D hq h24 (odd_start D hq (by omega))

/-- **[OS02, Ex. 3.5] ⇒ [SC25, Prop. 3.10], `q ≡ 13 mod 24`.** -/
theorem xos_odd_13 (h24 : q % 24 = 13) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_13 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  howOrbitsConnect_odd_13 D hq h24 (odd_start D hq (by omega))

/-- **[OS02, Ex. 3.5] ⇒ [SC25, Prop. 3.10], `q ≡ 5 mod 24`.** -/
theorem xos_odd_5 (h24 : q % 24 = 5) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        FigureOdd_5 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt :=
  howOrbitsConnect_odd_5 D hq h24 (odd_start D hq (by omega))

end Odd

/-! ### Concrete groups -/

/-- **`PSL(2, GF(2ⁿ))`**, `n ≥ 2`. -/
theorem xos_even_concrete
    (n : ℕ) (hn : 2 ≤ n) :
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    ∃ D : PSL2EvenData (PSL(2, GaloisField 2 n)) (2 ^ n),
      ∃ K : CombComplex (PSL(2, GaloisField 2 n)), OSCx K ∧ ∃ eT ec₁ ec₂ : K.E,
        EvenEdgeTypes D K eT ec₁ ec₂ ∧
        ∀ vB vm vp : K.V, stabilizer _ vB = D.B → stabilizer _ vm = D.Dm →
          stabilizer _ vp = D.Dp → FigureEven K (K.eorb eT) (K.eorb ec₁) (K.eorb ec₂) vB vm vp := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨D⟩ := psl2EvenDataExt n hn
  have hq : 4 ≤ 2 ^ n := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  exact ⟨D, xos_even D hq⟩

/-- **`Sz(2^(2k+1))`**, `k ≥ 1`. -/
theorem xos_suzuki_concrete
    (k : ℕ) (hk : 1 ≤ k) :
    ∃ D : SuzukiData (TauCeti.suzukiGroup k) (2 ^ (2 * k + 1)) (2 ^ (k + 1)),
      ∃ K : CombComplex (TauCeti.suzukiGroup k), OSCx K ∧ ∃ eT eρ₁ eρ₂ eσ : K.E,
        SuzukiEdgeTypes D K eT eρ₁ eρ₂ eσ ∧
        ∀ vB vN vp vm : K.V, stabilizer _ vB = D.B → stabilizer _ vN = D.N →
          stabilizer _ vp = D.Mp → stabilizer _ vm = D.Mm →
          FigureSuzuki K (K.eorb eT) (K.eorb eρ₁) (K.eorb eρ₂) (K.eorb eσ) vB vN vp vm := by
  obtain ⟨D⟩ := suzukiDataExt k hk
  have hq : 8 ≤ 2 ^ (2 * k + 1) := by
    calc 8 = 2 ^ 3 := by norm_num
      _ ≤ 2 ^ (2 * k + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  exact ⟨D, xos_suzuki D hq⟩

section OddConcrete

variable (p k : ℕ)
  (hp : p.Prime) (hp2 : p ≠ 2) (hq : 11 ≤ p ^ k)
include hp hp2 hq

/-- **`PSL(2, GF(pᵏ))`, `pᵏ ≡ 3 mod 24`** (`p = 3`). -/
theorem xos_odd_3_concrete (h24 : p ^ k % 24 = 3) :
    haveI : Fact p.Prime := ⟨hp⟩
    ∃ D : PSL2OddData (PSL(2, GaloisField p k)) p (p ^ k),
      ∃ K : CombComplex (PSL(2, GaloisField p k)), OSCx K ∧ ∃ eT eW eY ec : K.E,
        OddEdgeTypes D K eT eW eY ec ∧
        ∀ vB vm vp vt : K.V, stabilizer _ vB = D.B → stabilizer _ vm = D.Dm →
          stabilizer _ vp = D.Dp → stabilizer _ vt = D.Tet →
          FigureOdd_3 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt := by
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨D⟩ := psl2OddDataExt p k hp hp2 hq (by omega)
  exact ⟨D, xos_odd_3 D hq h24⟩

/-- **`PSL(2, GF(pᵏ))`, `pᵏ ≡ 19 mod 24`.** -/
theorem xos_odd_19_concrete (h24 : p ^ k % 24 = 19) :
    haveI : Fact p.Prime := ⟨hp⟩
    ∃ D : PSL2OddData (PSL(2, GaloisField p k)) p (p ^ k),
      ∃ K : CombComplex (PSL(2, GaloisField p k)), OSCx K ∧ ∃ eT eW eY ec : K.E,
        OddEdgeTypes D K eT eW eY ec ∧
        ∀ vB vm vp vt : K.V, stabilizer _ vB = D.B → stabilizer _ vm = D.Dm →
          stabilizer _ vp = D.Dp → stabilizer _ vt = D.Tet →
          FigureOdd_19 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt := by
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨D⟩ := psl2OddDataExt p k hp hp2 hq (by omega)
  exact ⟨D, xos_odd_19 D hq h24⟩

/-- **`PSL(2, GF(pᵏ))`, `pᵏ ≡ 11 mod 24`.** -/
theorem xos_odd_11_concrete (h24 : p ^ k % 24 = 11) :
    haveI : Fact p.Prime := ⟨hp⟩
    ∃ D : PSL2OddData (PSL(2, GaloisField p k)) p (p ^ k),
      ∃ K : CombComplex (PSL(2, GaloisField p k)), OSCx K ∧ ∃ eT eW eY ec : K.E,
        OddEdgeTypes D K eT eW eY ec ∧
        ∀ vB vm vp vt : K.V, stabilizer _ vB = D.B → stabilizer _ vm = D.Dm →
          stabilizer _ vp = D.Dp → stabilizer _ vt = D.Tet →
          FigureOdd_11 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt := by
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨D⟩ := psl2OddDataExt p k hp hp2 hq (by omega)
  exact ⟨D, xos_odd_11 D hq h24⟩

/-- **`PSL(2, GF(pᵏ))`, `pᵏ ≡ 13 mod 24`.** -/
theorem xos_odd_13_concrete (h24 : p ^ k % 24 = 13) :
    haveI : Fact p.Prime := ⟨hp⟩
    ∃ D : PSL2OddData (PSL(2, GaloisField p k)) p (p ^ k),
      ∃ K : CombComplex (PSL(2, GaloisField p k)), OSCx K ∧ ∃ eT eW eY ec : K.E,
        OddEdgeTypes D K eT eW eY ec ∧
        ∀ vB vm vp vt : K.V, stabilizer _ vB = D.B → stabilizer _ vm = D.Dm →
          stabilizer _ vp = D.Dp → stabilizer _ vt = D.Tet →
          FigureOdd_13 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt := by
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨D⟩ := psl2OddDataExt p k hp hp2 hq (by omega)
  exact ⟨D, xos_odd_13 D hq h24⟩

/-- **`PSL(2, GF(pᵏ))`, `pᵏ ≡ 5 mod 24`.** -/
theorem xos_odd_5_concrete (h24 : p ^ k % 24 = 5) :
    haveI : Fact p.Prime := ⟨hp⟩
    ∃ D : PSL2OddData (PSL(2, GaloisField p k)) p (p ^ k),
      ∃ K : CombComplex (PSL(2, GaloisField p k)), OSCx K ∧ ∃ eT eW eY ec : K.E,
        OddEdgeTypes D K eT eW eY ec ∧
        ∀ vB vm vp vt : K.V, stabilizer _ vB = D.B → stabilizer _ vm = D.Dm →
          stabilizer _ vp = D.Dp → stabilizer _ vt = D.Tet →
          FigureOdd_5 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt := by
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨D⟩ := psl2OddDataExt p k hp hp2 hq (by omega)
  exact ⟨D, xos_odd_5 D hq h24⟩

end OddConcrete

end CDCompact.OSExamples
