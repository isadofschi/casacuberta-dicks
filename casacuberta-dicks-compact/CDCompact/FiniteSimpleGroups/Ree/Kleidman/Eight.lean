/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.GroupTheory.Socle
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Simple
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.JT
import CDCompact.FiniteSimpleGroups.Ree.Std.TorusCarrier
import CFSG.LieType.Ree.SmallReeThreeDerived
import CFSG.LieType.Ree.G2PrimeFieldWords
import CFSG.LieType.Ree.SmallReeBorelCosetAction

/-!
# Case `2³` of [Kl, Prop 6.3]: `N(E)`, `|E| = 8`, is not maximal in `²G₂(q)`

`reeEightNotCoatomExt`. On TauCeti's `²G₂(3^(2m+1))`, `m ≥ 1`, the
normalizer of a subgroup of order `8` is not a maximal subgroup.

Route ([Kl]: `N(E) ≤ ²G₂(3)`). Axiom's matrix model `Γ = reeGamma K m` contains the
prime-field elements `u₀ = g2U₀`, `n` (longest Weyl element) and `u₁ = g2U₁`, for every field `K`
of characteristic `3`. They permute 56 vectors spanning the module (`srGraph`), so a relation
between words in `u₀, n, u₁` holds iff it holds between the permutations `srSigma0`,
`srSigmaN`, `srSigma1` of `Fin 56`; we check those by `decide +kernel` on Axiom's `permCode`
numbers. With `D = ⟨u₀, n⟩ ≅ L₂(8)` (`|D| = 504`, `nonempty_srD_mulEquiv`) and
`H = ⟨u₀, n, u₁⟩ ≤ N_Γ(D)` (`srD_u1`):
* explicit words `e₁, e₂, e₃` generate `E` with `|E| = 8` (commuting involutions, five distinct
  elements, inside a Sylow `2` of order `8`);
* explicit words `f` (order `7`) and `y = u₁` (order `3`) normalize `E`; since
  `|N(E)| = 168` (`card_nrm_eight`), `N(E) = N(E) ⊓ H ≤ H`;
* `|H| ≥ |D| = 504 > 168`, and `H ≤ N(D) ≠ ⊤` since `Γ` is simple;
* every subgroup of order `8` is conjugate to `E` (Sylow).
No subfield subgroup or field automorphism is needed.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono normalizer_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep CDCompact.ReeStdProof
open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open Equiv

namespace CDCompact.ReeKleidman

namespace EightWords

/-! ### Words in three generators -/

/-- The word `l` evaluated at the generators `x`. -/
def wX {G : Type*} [Group G] (x : Fin 3 → G) (l : List (Fin 3)) : G := (l.map x).prod

section Words

variable {G : Type*} [Group G] (x : Fin 3 → G)

@[simp] lemma wX_nil : wX x [] = 1 := by simp [wX]

lemma wX_cons (a : Fin 3) (l : List (Fin 3)) : wX x (a :: l) = x a * wX x l := by simp [wX]

lemma wX_append (l₁ l₂ : List (Fin 3)) : wX x (l₁ ++ l₂) = wX x l₁ * wX x l₂ := by
  simp [wX]

lemma wX_replicate (l : List (Fin 3)) (k : ℕ) :
    wX x (List.flatten (List.replicate k l)) = wX x l ^ k := by
  induction k with
  | zero => simp [wX]
  | succ k ih => rw [List.replicate_succ, List.flatten_cons, wX_append, ih, pow_succ']

lemma wX_mem {H : Subgroup G} (h : ∀ i, x i ∈ H) : ∀ l, wX x l ∈ H
  | [] => by rw [wX_nil]; exact H.one_mem
  | a :: l => by rw [wX_cons]; exact H.mul_mem (h a) (wX_mem h l)

lemma map_wX {G' : Type*} [Group G'] (φ : G →* G') (l : List (Fin 3)) :
    φ (wX x l) = wX (fun i => φ (x i)) l := by
  induction l with
  | nil => simp
  | cons a l ih => rw [wX_cons, wX_cons, map_mul, ih]

end Words

/-! ### The permutation model and its codes -/

/-- Axiom's permutations of the 56 vectors: `u₀`, `n`, `u₁`. -/
def gP : Fin 3 → Perm (Fin 56) := ![srSigma0, srSigmaN, srSigma1]

/-- Their `permCode`s. -/
def gC (i : Fin 3) : ℕ :=
  if i.val = 0 then penc srPermU0 else if i.val = 1 then penc srPermN else penc srPermU1

/-- The `permCode` of a word, computed with `cmul`. -/
def wC : List (Fin 3) → ℕ
  | [] => penc (List.range 56)
  | a :: l => cmul (gC a) (wC l)

lemma permCode_gP (i : Fin 3) : permCode (gP i) = gC i := by
  fin_cases i
  · exact permCode_srSigma0
  · exact permCode_srSigmaN
  · exact permCode_srSigma1

lemma permCode_wP : ∀ l, permCode (wX gP l) = wC l
  | [] => by rw [wX_nil]; exact permCode_one
  | a :: l => by rw [wX_cons, permCode_mul, permCode_gP, permCode_wP l]; rfl

lemma wP_eq_iff (l₁ l₂ : List (Fin 3)) : wX gP l₁ = wX gP l₂ ↔ wC l₁ = wC l₂ := by
  rw [← permCode_wP, ← permCode_wP]
  exact permCode_injective.eq_iff.symm

/-! ### The words (found by computer search; checked here by the
kernel) -/

/-- `e₁ = n`. -/
def l1 : List (Fin 3) := [1]
/-- `e₂ = u₁ n u₁²`. -/
def l2 : List (Fin 3) := [2, 1, 2, 2]
/-- `e₃`. -/
def l3 : List (Fin 3) := [0, 1, 0, 2, 1, 0, 1, 0, 2, 2, 1, 0]
/-- `f`, of order `7`, normalizing `E = ⟨e₁, e₂, e₃⟩`. -/
def lf : List (Fin 3) := [0, 0, 1, 0, 1, 0, 1, 0]
/-- `y = u₁`, of order `3`, normalizing `E`. -/
def ly : List (Fin 3) := [2]

/-- Five words giving distinct elements of `E`: `1, e₁, e₂, e₃, e₁e₂`. -/
def W5 : Fin 5 → List (Fin 3) := ![[], l1, l2, l3, l1 ++ l2]

/-! ### The abstract argument -/

section Abstract

variable {G : Type} [Group G]

/-- In a finite group, `g` normalizes `⟨s⟩` once it conjugates `s` into `⟨s⟩`. -/
lemma mem_nrm_closure [Finite G] {s : Set G} {g : G}
    (h : ∀ a ∈ s, g * a * g⁻¹ ∈ Subgroup.closure s) : g ∈ Subgroup.normalizer (Subgroup.closure s : Set G) := by
  set A := Subgroup.closure s
  have hle : A.map (MulAut.conj g).toMonoidHom ≤ A := by
    rw [Subgroup.map_le_iff_le_comap, Subgroup.closure_le]
    intro a ha
    exact h a ha
  have heq : A.map (MulAut.conj g).toMonoidHom = A :=
    Subgroup.eq_of_le_of_card_ge hle
      (by rw [Subgroup.card_map_of_injective (MulAut.conj g).injective])
  rw [Subgroup.mem_normalizer_iff]
  intro a
  constructor
  · intro ha
    exact hle ⟨a, ha, rfl⟩
  · intro ha
    have ha' : g * a * g⁻¹ ∈ A.map (MulAut.conj g).toMonoidHom := by rw [heq]; exact ha
    obtain ⟨b, hb, hbe⟩ := ha'
    have : b = a := by
      simpa [MulAut.conj_apply] using hbe
    exact this ▸ hb

/-- **The abstract argument.** `G` simple with the Ree facts, and three elements `x` whose word
relations are those of `srSigma0, srSigmaN, srSigma1`, with `|⟨x₀, x₁⟩| = 504` normalized by
`x₂`. Then no `N(E)`, `|E| = 8`, is a coatom. -/
theorem eightNotCoatom_of_words [IsSimpleGroup G] {m : ℕ} (hA : ReeAx G m) (x : Fin 3 → G)
    (hx : ∀ l₁ l₂, wX x l₁ = wX x l₂ ↔ wC l₁ = wC l₂)
    (hD : Nat.card (Subgroup.closure ({x 0, x 1} : Set G)) = 504)
    (hN0 : x 2 * x 0 * (x 2)⁻¹ ∈ Subgroup.closure ({x 0, x 1} : Set G))
    (hN1 : x 2 * x 1 * (x 2)⁻¹ ∈ Subgroup.closure ({x 0, x 1} : Set G)) :
    ReeEightNotCoatom G := by
  have := hA.finite
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  -- relations
  have R : ∀ a b c d : List (Fin 3), wC (a ++ b) = wC (c ++ d) →
      wX x a * wX x b = wX x c * wX x d := fun a b c d h => by
    rw [← wX_append, ← wX_append]; exact (hx _ _).2 h
  have R1 : ∀ a : List (Fin 3), wC a = wC [] → wX x a = 1 := fun a h => by
    rw [← wX_nil x]; exact (hx _ _).2 h
  have Rne : ∀ a : List (Fin 3), wC a ≠ wC [] → wX x a ≠ 1 := fun a h h' => by
    rw [← wX_nil x] at h'; exact h ((hx _ _).1 h')
  set e1 := wX x l1
  set e2 := wX x l2
  set e3 := wX x l3
  -- `E`
  set E := Subgroup.closure ({e1, e2, e3} : Set G) with hEdef
  have m1 : e1 ∈ E := Subgroup.subset_closure (by simp)
  have m2 : e2 ∈ E := Subgroup.subset_closure (by simp)
  have m3 : e3 ∈ E := Subgroup.subset_closure (by simp)
  have c12 : e1 * e2 = e2 * e1 := R _ _ _ _ (by decide +kernel)
  have c13 : e1 * e3 = e3 * e1 := R _ _ _ _ (by decide +kernel)
  have c23 : e2 * e3 = e3 * e2 := R _ _ _ _ (by decide +kernel)
  have hcomm : ({e1, e2, e3} : Set G).Pairwise Commute := by
    intro a ha b hb _
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha hb
    rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl
    all_goals first
      | exact Commute.refl _
      | exact c12 | exact c13 | exact c23
      | exact c12.symm | exact c13.symm | exact c23.symm
  have s1 : e1 ^ 2 = 1 := by rw [sq]; exact (R _ _ [] [] (by decide +kernel)).trans (by simp)
  have s2 : e2 ^ 2 = 1 := by rw [sq]; exact (R _ _ [] [] (by decide +kernel)).trans (by simp)
  have s3 : e3 ^ 2 = 1 := by rw [sq]; exact (R _ _ [] [] (by decide +kernel)).trans (by simp)
  have hsq : ∀ g ∈ E, g ^ 2 = 1 := by
    have := Subgroup.isMulCommutative_closure hcomm
    intro g hg
    induction hg using Subgroup.closure_induction with
    | mem a ha =>
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
      rcases ha with rfl | rfl | rfl
      · exact s1
      · exact s2
      · exact s3
    | one => exact one_pow _
    | mul a b ha hb iha ihb =>
      have hab : a * b = b * a :=
        congrArg Subtype.val (IsMulCommutative.is_comm.comm (⟨a, ha⟩ : E) ⟨b, hb⟩)
      rw [(show Commute a b from hab).mul_pow, iha, ihb, one_mul]
    | inv a ha ih => rw [inv_pow, ih, inv_one]
  have hE2 : IsPGroup 2 E := fun g => ⟨1, Subtype.ext (by simpa using hsq g g.2)⟩
  obtain ⟨E₀, hE₀, -⟩ := hA.elem8
  obtain ⟨k, hk, hk2⟩ := hA.card_eq_eight_mul
  have hE₀2 : IsPGroup 2 E₀ := IsPGroup.of_card (n := 3) (by rw [hE₀]; norm_num)
  have hdvd : Nat.card E ∣ 2 ^ 3 := by
    obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 2) (St := ⊤) (P := E₀) (Q := E) le_top
      hE₀2 (k := k) (by rw [Subgroup.card_top, hk, hE₀]) hk2 hE2 le_top
    have := Subgroup.card_dvd_of_le hg
    rw [card_conjugateBy, hE₀] at this
    simpa using this
  have hW5 : ∀ i, wX x (W5 i) ∈ E := by
    intro i
    fin_cases i
    · exact E.one_mem
    · exact m1
    · exact m2
    · exact m3
    · show wX x (l1 ++ l2) ∈ E
      rw [wX_append]; exact E.mul_mem m1 m2
  have hge : 5 ≤ Nat.card E := by
    let v : Fin 5 → E := fun i => ⟨wX x (W5 i), hW5 i⟩
    have hv : Function.Injective v := by
      intro i j hij
      have h := (hx _ _).1 (congrArg Subtype.val hij)
      fin_cases i <;> fin_cases j <;> first | rfl | exact absurd h (by decide +kernel)
    simpa using Nat.card_le_card_of_injective v hv
  have hE8 : Nat.card E = 8 := by
    obtain ⟨i, hi, hci⟩ := (Nat.dvd_prime_pow Nat.prime_two).1 hdvd
    interval_cases i
    all_goals rw [hci] at hge ⊢
    all_goals first | rfl | norm_num at hge
  -- `N(E)` and `H`
  set N := Subgroup.normalizer (E : Set G) with hNdef
  have hN : Nat.card N = 168 := card_nrm_eight hA E hE8
  set H := Subgroup.closure (Set.range x) with hHdef
  have hwH : ∀ l, wX x l ∈ H := wX_mem x (fun i => Subgroup.subset_closure ⟨i, rfl⟩)
  have hconj : ∀ (lg a c : List (Fin 3)), wC (lg ++ a) = wC (c ++ lg) → wX x c ∈ E →
      wX x lg * wX x a * (wX x lg)⁻¹ ∈ E := fun lg a c h hc => by
    rw [R lg a c lg h, mul_inv_cancel_right]; exact hc
  have m12 : wX x (l1 ++ l2) ∈ E := by rw [wX_append]; exact E.mul_mem m1 m2
  have m13 : wX x (l1 ++ l3) ∈ E := by rw [wX_append]; exact E.mul_mem m1 m3
  have m123 : wX x (l1 ++ l2 ++ l3) ∈ E := by
    rw [wX_append, wX_append]; exact E.mul_mem (E.mul_mem m1 m2) m3
  have hnrm : ∀ lg : List (Fin 3), (∀ a ∈ ({e1, e2, e3} : Set G),
      wX x lg * a * (wX x lg)⁻¹ ∈ E) → wX x lg ∈ N := fun lg h => mem_nrm_closure h
  have hfN : wX x lf ∈ N := by
    apply hnrm
    intro a ha
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    rcases ha with rfl | rfl | rfl
    · exact hconj lf l1 (l1 ++ l2 ++ l3) (by decide +kernel) m123
    · exact hconj lf l2 l1 (by decide +kernel) m1
    · exact hconj lf l3 (l1 ++ l3) (by decide +kernel) m13
  have hyN : wX x ly ∈ N := by
    apply hnrm
    intro a ha
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    rcases ha with rfl | rfl | rfl
    · exact hconj ly l1 l2 (by decide +kernel) m2
    · exact hconj ly l2 (l1 ++ l2) (by decide +kernel) m12
    · exact hconj ly l3 (l1 ++ l2 ++ l3) (by decide +kernel) m123
  have hf7 : orderOf (wX x lf) = 7 := by
    refine orderOf_eq_prime ?_ (Rne lf (by decide +kernel))
    rw [← wX_replicate]; exact R1 _ (by decide +kernel)
  have hy3 : orderOf (wX x ly) = 3 := by
    refine orderOf_eq_prime ?_ (Rne ly (by decide +kernel))
    rw [← wX_replicate]; exact R1 _ (by decide +kernel)
  -- `N(E) ≤ H`
  set W := N ⊓ H with hWdef
  have hEH : E ≤ H := by
    rw [hEdef, Subgroup.closure_le]
    intro a ha
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    rcases ha with rfl | rfl | rfl <;> exact hwH _
  have hEW : E ≤ W := le_inf Subgroup.le_normalizer hEH
  have h8 : 8 ∣ Nat.card W := hE8 ▸ Subgroup.card_dvd_of_le hEW
  have h7 : 7 ∣ Nat.card W := hf7 ▸ Subgroup.orderOf_dvd_natCard W ⟨hfN, hwH lf⟩
  have h3 : 3 ∣ Nat.card W := hy3 ▸ Subgroup.orderOf_dvd_natCard W ⟨hyN, hwH ly⟩
  have hWle : Nat.card W ≤ 168 := hN ▸ Subgroup.card_le_of_le inf_le_left
  have hWpos : 0 < Nat.card W := Nat.card_pos
  have hW : Nat.card W = 168 := by omega
  have hWN : W = N := Subgroup.eq_of_le_of_card_ge inf_le_left (by rw [hN, hW])
  have hNH : N ≤ H := hWN ▸ inf_le_right
  -- `D` and `N(D)`
  set D := Subgroup.closure ({x 0, x 1} : Set G) with hDdef
  have hDH : D ≤ H := Subgroup.closure_mono (by
    intro a ha
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
    rcases ha with rfl | rfl
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩)
  have hH504 : 504 ≤ Nat.card H := hD ▸ Subgroup.card_le_of_le hDH
  have hHnD : H ≤ Subgroup.normalizer (D : Set G) := by
    rw [hHdef, Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    fin_cases i
    · exact Subgroup.le_normalizer (Subgroup.subset_closure (by simp))
    · exact Subgroup.le_normalizer (Subgroup.subset_closure (by simp))
    · apply mem_nrm_closure
      intro a ha
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
      rcases ha with rfl | rfl
      · exact hN0
      · exact hN1
  have hcG : 504 < Nat.card G := by
    have := cube_ge hA
    have := rq_ge_27 hA
    exact lt_card_G hA (by nlinarith)
  have hnDtop : Nat.card (Subgroup.normalizer (D : Set G)) < Nat.card G := by
    refine lt_of_le_of_ne (Subgroup.card_le_card_group _) fun hc => ?_
    have htop : Subgroup.normalizer (D : Set G) = ⊤ := Subgroup.eq_top_of_card_eq _ hc
    have : D.Normal := Subgroup.normalizer_eq_top_iff.mp htop
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal D with h | h
    · rw [h, Subgroup.card_bot] at hD; omega
    · rw [h, Subgroup.card_top] at hD; omega
  -- conclusion, via Sylow conjugacy
  intro E' hE' hco
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (p := 2) (St := ⊤) (P := E) (Q := E') le_top
    (IsPGroup.of_card (n := 3) (by rw [hE8]; norm_num)) (k := k)
    (by rw [Subgroup.card_top, hk, hE8]) hk2
    (IsPGroup.of_card (n := 3) (by rw [hE']; norm_num)) le_top
  have hEE : E' = conjugateBy g E :=
    Subgroup.eq_of_le_of_card_ge hg (by rw [card_conjugateBy, hE8, hE'])
  have hle : Subgroup.normalizer (E' : Set G) ≤ conjugateBy g (Subgroup.normalizer (D : Set G)) := by
    rw [hEE, normalizer_conjugateBy]
    exact conjugateBy_mono (hNH.trans hHnD)
  rcases hco.le_iff.mp hle with h | h
  · have := card_conjugateBy g (Subgroup.normalizer (D : Set G))
    rw [h, Subgroup.card_top] at this
    omega
  · have h1 := card_conjugateBy g (Subgroup.normalizer (D : Set G))
    rw [h, hEE, normalizer_conjugateBy, card_conjugateBy] at h1
    have h2 := Subgroup.card_le_of_le hHnD
    rw [hN] at h1
    omega

/-- `ReeEightNotCoatom` transports along isomorphisms. -/
lemma eightNotCoatom_of_equiv {G' : Type} [Group G'] (e : G ≃* G')
    (h : ReeEightNotCoatom G') : ReeEightNotCoatom G := by
  intro E hE hco
  apply h (E.map e.toMonoidHom) (by rw [Subgroup.card_map_of_injective e.injective, hE])
  rw [← Subgroup.map_equiv_normalizer_eq]
  exact (OrderIso.isCoatom_iff e.mapSubgroup _).2 hco

end Abstract

/-! ### Axiom's matrix model -/

section Gamma

open ReeTag

variable {K : Type} [Field K] [Finite K] [CharP K G2.prime] {a : ℕ}

/-- **`ReeEightNotCoatom` for Axiom's `²G₂(K)`**, `|K| = 3^(2a+1)`, `a ≥ 1` (given simplicity). -/
theorem eightNotCoatom_gamma (ha : 1 ≤ a) (hK : Nat.card K = 3 ^ (2 * a + 1))
    [IsSimpleGroup (G2.reeGamma K a)] : ReeEightNotCoatom (G2.reeGamma K a) := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element G2.tag
  set Γ := G2.reeGamma K a
  let x : Fin 3 → Γ := ![⟨g2U₀ K, g2U₀_mem_reeGamma K a⟩,
    ⟨canonicalRep (coxeterSystem G2.tag) K w₀, canonicalRep_longest_mem_reeGamma hw₀⟩,
    ⟨g2U₁ K, g2U₁_mem_reeGamma K a⟩]
  let q : Fin 3 → srGraph K := ![⟨_, srGraph_u0 K⟩, ⟨_, srGraph_n K hw₀⟩, ⟨_, srGraph_u1 K⟩]
  have hfst : ∀ l, srFst K (wX q l) = Γ.subtype (wX x l) := by
    intro l
    rw [map_wX, map_wX]
    congr 1
    funext i
    fin_cases i <;> rfl
  have hsnd : ∀ l, srSnd K (wX q l) = wX gP l := by
    intro l
    rw [map_wX]
    congr 1
    funext i
    fin_cases i <;> rfl
  have hx : ∀ l₁ l₂, wX x l₁ = wX x l₂ ↔ wC l₁ = wC l₂ := by
    intro l₁ l₂
    rw [← wP_eq_iff, ← hsnd, ← hsnd, (srSnd_injective K).eq_iff, ← (srFst_injective K).eq_iff,
      hfst, hfst, (Subgroup.subtype_injective Γ).eq_iff]
  have hDmap : (Subgroup.closure ({x 0, x 1} : Set Γ)).map Γ.subtype =
      Subgroup.closure {g2U₀ K, canonicalRep (coxeterSystem G2.tag) K w₀} := by
    rw [MonoidHom.map_closure, Set.image_pair]
    rfl
  have hD : Nat.card (Subgroup.closure ({x 0, x 1} : Set Γ)) = 504 := by
    rw [← Subgroup.card_map_of_injective (Subgroup.subtype_injective Γ), hDmap]
    obtain ⟨e⟩ := nonempty_srD_mulEquiv (K := K) hw₀
    exact (Nat.card_congr e.toEquiv).trans card_srP
  obtain ⟨hc0, hcn, -⟩ := srD_u1 (K := K) hw₀
  have hN0 : x 2 * x 0 * (x 2)⁻¹ ∈ Subgroup.closure ({x 0, x 1} : Set Γ) := by
    rw [← Subgroup.mem_map_iff_mem (Subgroup.subtype_injective Γ), hDmap]
    exact hc0
  have hN1 : x 2 * x 1 * (x 2)⁻¹ ∈ Subgroup.closure ({x 0, x 1} : Set Γ) := by
    rw [← Subgroup.mem_map_iff_mem (Subgroup.subtype_injective Γ), hDmap]
    exact hcn
  exact eightNotCoatom_of_words (reeAx_gamma ha hK) x hx hD hN0 hN1

end Gamma

end EightWords

open CFSG.LieType.Ree.ReeTag in
/-- **Case `2³` of [Kl, Prop 6.3]**: on `²G₂(3^(2m+1))`, `m ≥ 1`, the normalizer of a subgroup
of order `8` is not a maximal subgroup. -/
theorem reeEightNotCoatomExt :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid), ReeEightNotCoatom (ReeGroup m hv) := by
  intro m hv
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have := charP_gf m
  obtain ⟨e⟩ := ree_equiv_gamma m hv
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  have : IsSimpleGroup (G2.reeGamma (GaloisField 3 (2 * m + 1)) m) :=
    e.isSimpleGroup_congr.1 (isSimpleGroup_ree m hv)
  exact EightWords.eightNotCoatom_of_equiv e
    (EightWords.eightNotCoatom_gamma (one_le_of_valid hv) hK)

end CDCompact.ReeKleidman
