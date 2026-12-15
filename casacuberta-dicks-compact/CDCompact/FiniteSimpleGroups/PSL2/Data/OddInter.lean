/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Data.OddFrame

/-!
# `PSL2OddData`, part 2: maximal solvable subgroups and intersections

For `PSL₂(F)`, `|F| = q = pᵏ ≡ ±3 (8)`, `q ≥ 11`, with a `Frame F W c y`:

* `solvList`: `B, N, Np, Tet` (`Tet = N(W)`) form a `MaxSolvable.SolvList`
  (solvable; Dickson in conjugacy form covers every solvable subgroup — the `A₄` and
  `PSL₂(3) ≅ A₄` cases lie in a conjugate of `Tet` by `A4_one_class`-type arguments, `S₄` and
  `PGL₂(3)` are excluded by `8 ∤ |G|`; no cross-containments, from the rows and orders);
* `interList`: all two-term intersections are trivial or conjugate to `T, W, Y, ⟨c⟩`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_mono mem_conjugateBy)
open MulAction OnePoint
open scoped MatrixGroups
open CDCompact.OSExamples
open PSL2

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.PSL2Odd

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

/-- The maximal solvable representatives `B, N, Np, Tet`. -/
abbrev M (W : Subgroup PSL(2, F)) : Fin 4 → Subgroup PSL(2, F) :=
  oddMax (borel F) (monomial F) (nonsplitNormalizer F) (Subgroup.normalizer (W : Set PSL(2, F)))

/-- The candidates `T, W, Y, ⟨c⟩`. -/
abbrev Hc (W : Subgroup PSL(2, F)) (y c : PSL(2, F)) : Fin 4 → Subgroup PSL(2, F) :=
  oddCands (splitTorus F) W (Subgroup.zpowers y) c

theorem mul_self_of_conj {g t : PSL(2, F)} (h : (g⁻¹ * t * g) * (g⁻¹ * t * g) = 1) :
    t * t = 1 := by
  have h' : g⁻¹ * (t * t) * g = 1 := by rw [← h]; group
  calc t * t = g * (g⁻¹ * (t * t) * g) * g⁻¹ := by group
    _ = 1 := by rw [h']; group

theorem Good.ofInter {W Y : Subgroup PSL(2, F)} {c : PSL(2, F)} {X : Subgroup PSL(2, F)}
    (h : Inter.Good c X) : Good W Y c X := by
  rcases h with h | ⟨g, hg⟩ | ⟨g, hg⟩
  · exact Or.inl h
  · exact Or.inr ⟨0, g, hg⟩
  · exact Or.inr ⟨3, g, hg⟩

section Rows

variable {W : Subgroup PSL(2, F)} {c y : PSL(2, F)} (H : Frame F W c y)
include H

/-! ### Arithmetic -/

theorem Frame.not4T : ¬ 4 ∣ Nat.card (splitTorus F) := by
  have := H.cardT; have := H.h8; omega

theorem Frame.not4Tp : ¬ 4 ∣ Nat.card (nonsplitTorus F) := by
  have := H.cardTp; have := H.h8; omega

theorem Frame.not4B : ¬ 4 ∣ Nat.card (borel F) := by
  intro h4
  rw [card_borel_eq] at h4
  have hodd : Odd (Fintype.card F) := Nat.odd_iff.mpr (by have := H.h8; omega)
  have hcop : Nat.Coprime 4 (Fintype.card F) :=
    (Nat.coprime_two_left.mpr hodd).pow_left 2
  exact H.not4T (hcop.dvd_of_dvd_mul_left h4)

/-- `Good X` forces `|X| ∈ {1, |T|, 4, 3, 2}`. -/
theorem Good.card' {X : Subgroup PSL(2, F)} (hX : Good W (Subgroup.zpowers y) c X) :
    Nat.card X = 1 ∨ Nat.card X = Nat.card (splitTorus F) ∨ Nat.card X = 4 ∨
      Nat.card X = 3 ∨ Nat.card X = 2 := by
  rcases hX with rfl | ⟨j, g, rfl⟩
  · exact Or.inl Subgroup.card_bot
  · rw [card_conjugateBy]
    fin_cases j
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr (Or.inl H.hW4))
    · exact Or.inr (Or.inr (Or.inr (Or.inl H.cardY)))
    · refine Or.inr (Or.inr (Or.inr (Or.inr ?_)))
      show Nat.card (Subgroup.zpowers c) = 2
      rw [Nat.card_zpowers, H.hc]

/-! ### Containments -/

theorem tet_not_le_dihedral {A D : Subgroup PSL(2, F)} {w : PSL(2, F)}
    (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) (hA4 : ¬ 4 ∣ Nat.card A) (g : PSL(2, F)) :
    ¬ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) ≤ D := by
  intro hle
  set X := conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F)))
  have hX : Nat.card X = 12 := H.card_tet_cj g
  have h2 := Subgroup.card_le_two_mul_inf hD hle
  have hd : Nat.card (X ⊓ A : Subgroup PSL(2, F)) ∣ 12 := hX ▸ Subgroup.card_dvd_of_le inf_le_left
  have h6 := H.card_ne_six_cj (X := X ⊓ A) (g := g) inf_le_left
  have hle12 := Nat.le_of_dvd (by norm_num) hd
  have h12 : Nat.card (X ⊓ A : Subgroup PSL(2, F)) = 12 := by
    interval_cases h : Nat.card (X ⊓ A : Subgroup PSL(2, F)) <;> omega
  have := Subgroup.card_dvd_of_le (inf_le_right : X ⊓ A ≤ A)
  rw [h12] at this
  exact hA4 (Nat.dvd_trans (by norm_num) this)

theorem tet_not_le_monomial (g : PSL(2, F)) :
    ¬ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) ≤ monomial F :=
  tet_not_le_dihedral H (fun x hx => (mem_monomial_iff' H.hq4).mp hx) H.not4T g

theorem tet_not_le_nonsplit (g : PSL(2, F)) :
    ¬ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) ≤ nonsplitNormalizer F :=
  tet_not_le_dihedral H (fun x hx => mem_nonsplitNormalizer_iff.mp hx) H.not4Tp g

theorem tet_not_le_borel (g : PSL(2, F)) :
    ¬ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) ≤ borel F := by
  intro hle
  have := Subgroup.card_dvd_of_le hle
  rw [H.card_tet_cj g] at this
  exact H.not4B (Nat.dvd_trans (by norm_num) this)

/-! ### Small-intersection criteria -/

/-- If `X ≤ D = A ∪ A w⁻¹` (`A` cyclic) and the elements of `X ⊓ A` square to `1`, then `X` is
good. -/
theorem good_of_dihedral {A D X : Subgroup PSL(2, F)} [IsCyclic A] {w : PSL(2, F)}
    (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) (hXD : X ≤ D) (hsq : ∀ t ∈ X ⊓ A, t * t = 1) :
    Good W (Subgroup.zpowers y) c X := by
  have h1 := Subgroup.card_le_two_of_mul_self (A := A) (K := X ⊓ A) inf_le_right hsq
  have h2 := Subgroup.card_le_two_mul_inf hD hXD
  have hdvd := Subgroup.card_dvd_of_le (inf_le_left : X ⊓ A ≤ X)
  by_cases hX2 : Nat.card X ≤ 2
  · exact good_of_card_le_two H hX2
  have hpos : 0 < Nat.card (X ⊓ A : Subgroup PSL(2, F)) := Nat.card_pos
  refine good_of_card_four H ?_
  interval_cases h : Nat.card (X ⊓ A : Subgroup PSL(2, F))
  · omega
  · omega

/-- `K ⊓ g Np g⁻¹` is good when `|K|` is prime to `|Tp|`. -/
theorem good_inf_nonsplit {K : Subgroup PSL(2, F)}
    (hK : Nat.Coprime (Nat.card K) (Nat.card (nonsplitTorus F))) (g : PSL(2, F)) :
    Good W (Subgroup.zpowers y) c (K ⊓ conjugateBy g (nonsplitNormalizer F)) := by
  rw [Subgroup.inf_conjugateBy_eq]
  refine Good.conj (good_of_card_le_two H ?_) g
  refine Subgroup.card_le_two_of_inf_eq_bot (D := nonsplitNormalizer F) (A := nonsplitTorus F)
    (w := nsW F) (fun x hx => mem_nonsplitNormalizer_iff.mp hx) inf_le_left ?_
  refine eq_bot_mono ?_ (Subgroup.disjoint_of_coprime_natCard
    (H := conjugateBy g⁻¹ K) (K := nonsplitTorus F)
    (by rw [card_conjugateBy]; exact hK)).eq_bot
  exact le_inf (inf_le_left.trans inf_le_right) inf_le_right

/-! ### The rows `M i ⊓ g M i' g⁻¹`, `i ≤ i'` -/

theorem row_BB {g : PSL(2, F)} (hne : ¬ borel F ≤ conjugateBy g (borel F)) :
    Good W (Subgroup.zpowers y) c (borel F ⊓ conjugateBy g (borel F)) :=
  Good.ofInter (Inter.good_borel_borel c hne)

theorem row_BN (g : PSL(2, F)) :
    Good W (Subgroup.zpowers y) c (borel F ⊓ conjugateBy g (monomial F)) :=
  Good.ofInter (Inter.good_borel_monomial H.hc H.hq4 g)

theorem row_BNp (g : PSL(2, F)) :
    Good W (Subgroup.zpowers y) c (borel F ⊓ conjugateBy g (nonsplitNormalizer F)) :=
  good_inf_nonsplit H (coprime_borel_nonsplitTorus H.h8) g

theorem row_tet {K : Subgroup PSL(2, F)} (g : PSL(2, F))
    (hne : ¬ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) ≤ K) :
    Good W (Subgroup.zpowers y) c (K ⊓ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F)))) :=
  good_of_le_cj_tet H inf_le_right fun h => hne (h ▸ inf_le_left)

theorem row_NN {g : PSL(2, F)} (hne : ¬ monomial F ≤ conjugateBy g (monomial F)) :
    Good W (Subgroup.zpowers y) c (monomial F ⊓ conjugateBy g (monomial F)) := by
  have : IsCyclic (splitTorus F) := isCyclic_splitTorus
  refine good_of_dihedral H (A := splitTorus F) (D := monomial F) (w := weyl F)
    (fun x hx => (mem_monomial_iff' H.hq4).mp hx) inf_le_left ?_
  rintro t ⟨⟨-, htg⟩, htT⟩
  have htg' := mem_conjugateBy.mp htg
  by_cases h : g⁻¹ * t * g ∈ splitTorus F
  · by_cases ht1 : t = 1
    · rw [ht1, one_mul]
    · exact absurd ((cj_monomial_eq_of_mem H.hq4 (by have := H.five_le_T; omega) ht1 htT
        (mem_conjugateBy.mpr h)).symm ▸ le_refl _) hne
  · exact mul_self_of_conj (mul_self_of_mem_monomial H.hq4 htg' h)

theorem row_NNp (g : PSL(2, F)) :
    Good W (Subgroup.zpowers y) c (monomial F ⊓ conjugateBy g (nonsplitNormalizer F)) := by
  have : IsCyclic (splitTorus F) := isCyclic_splitTorus
  refine good_of_dihedral H (A := splitTorus F) (D := monomial F) (w := weyl F)
    (fun x hx => (mem_monomial_iff' H.hq4).mp hx) inf_le_left ?_
  rintro t ⟨⟨-, htg⟩, htT⟩
  have htg' := mem_conjugateBy.mp htg
  by_cases h : g⁻¹ * t * g ∈ nonsplitTorus F
  · have : t = 1 := Subgroup.disjoint_def.mp
      (Subgroup.disjoint_of_coprime_natCard (H := splitTorus F)
      (K := conjugateBy g (nonsplitTorus F))
      (by rw [card_conjugateBy]; exact coprime_splitTorus_nonsplitTorus H.h8)) htT
      (mem_conjugateBy.mpr h)
    rw [this, one_mul]
  · exact mul_self_of_conj (mul_self_of_mem_nonsplitNormalizer htg' h)

theorem row_NpNp {g : PSL(2, F)} (hne : ¬ nonsplitNormalizer F ≤ conjugateBy g (nonsplitNormalizer F)) :
    Good W (Subgroup.zpowers y) c (nonsplitNormalizer F ⊓ conjugateBy g (nonsplitNormalizer F)) := by
  have : IsCyclic (nonsplitTorus F) := isCyclic_nonsplitTorus
  refine good_of_dihedral H (A := nonsplitTorus F) (D := nonsplitNormalizer F) (w := nsW F)
    (fun x hx => mem_nonsplitNormalizer_iff.mp hx) inf_le_left ?_
  rintro t ⟨⟨-, htg⟩, htT⟩
  have htg' := mem_conjugateBy.mp htg
  by_cases h : g⁻¹ * t * g ∈ nonsplitTorus F
  · by_cases ht1 : t = 1
    · rw [ht1, one_mul]
    · exact absurd ((cj_nonsplitNormalizer_eq_of_mem (by have := H.six_le_Tp; omega) ht1 htT
        (mem_conjugateBy.mpr h)).symm ▸ le_refl _) hne
  · exact mul_self_of_conj (mul_self_of_mem_nonsplitNormalizer htg' h)

/-- Swapping the factors of a row. -/
theorem good_swap {K L : Subgroup PSL(2, F)} {g : PSL(2, F)}
    (h : Good W (Subgroup.zpowers y) c (L ⊓ conjugateBy g⁻¹ K)) :
    Good W (Subgroup.zpowers y) c (K ⊓ conjugateBy g L) := by
  rw [Subgroup.inf_conjugateBy_eq]; exact h.conj g

theorem not_le_cj_inv {K : Subgroup PSL(2, F)} {g : PSL(2, F)} (h : ¬ K ≤ conjugateBy g K) :
    ¬ K ≤ conjugateBy g⁻¹ K := by
  intro h'
  apply h
  have h1 : conjugateBy g K ≤ K := by
    have := conjugateBy_mono (g := g) h'
    rwa [conjugateBy_conjugateBy_inv] at this
  rw [Subgroup.conjugateBy_eq_of_conjugateBy_le h1]

/-- **All rows.** Off the diagonal no non-containment hypothesis is needed. -/
theorem rowGood (i i' : Fin 4) (g : PSL(2, F)) (h : i ≠ i' ∨ ¬ M W i ≤ conjugateBy g (M W i')) :
    Good W (Subgroup.zpowers y) c (M W i ⊓ conjugateBy g (M W i')) := by
  fin_cases i <;> fin_cases i'
  · exact row_BB H (h.resolve_left (by decide))
  · exact row_BN H g
  · exact row_BNp H g
  · exact row_tet H g (tet_not_le_borel H g)
  · exact good_swap H (row_BN H g⁻¹)
  · exact row_NN H (h.resolve_left (by decide))
  · exact row_NNp H g
  · exact row_tet H g (tet_not_le_monomial H g)
  · exact good_swap H (row_BNp H g⁻¹)
  · exact good_swap H (row_NNp H g⁻¹)
  · exact row_NpNp H (h.resolve_left (by decide))
  · exact row_tet H g (tet_not_le_nonsplit H g)
  · exact good_swap H (row_tet H g⁻¹ (tet_not_le_borel H g⁻¹))
  · exact good_swap H (row_tet H g⁻¹ (tet_not_le_monomial H g⁻¹))
  · exact good_swap H (row_tet H g⁻¹ (tet_not_le_nonsplit H g⁻¹))
  · refine row_tet H g fun hle => (h.resolve_left (by decide)) ?_
    show Subgroup.normalizer (W : Set PSL(2, F)) ≤ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F)))
    have := Subgroup.conjugateBy_eq_of_conjugateBy_le hle
    rw [this]

/-! ### Candidate rows -/

theorem cand_T (i : Fin 4) (g : PSL(2, F)) (hne : ¬ splitTorus F ≤ conjugateBy g (M W i)) :
    Good W (Subgroup.zpowers y) c (splitTorus F ⊓ conjugateBy g (M W i)) := by
  have : IsCyclic (splitTorus F) := isCyclic_splitTorus
  fin_cases i
  · exact Or.inl (Inter.splitTorus_inf_cj_borel hne)
  · refine good_of_card_le_two H (Subgroup.card_le_two_of_mul_self (A := splitTorus F) inf_le_left ?_)
    rintro t ⟨htT, htg⟩
    have htg' := mem_conjugateBy.mp htg
    by_cases h : g⁻¹ * t * g ∈ splitTorus F
    · by_cases ht1 : t = 1
      · rw [ht1, one_mul]
      · refine absurd ?_ hne
        have e := cj_monomial_eq_of_mem H.hq4 (by have := H.five_le_T; omega) ht1 htT
          (mem_conjugateBy.mpr h)
        show splitTorus F ≤ conjugateBy g (monomial F)
        rw [e]; exact splitTorus_le_monomial
    · exact mul_self_of_conj (mul_self_of_mem_monomial H.hq4 htg' h)
  · refine good_of_card_le_two H (Subgroup.card_le_two_of_mul_self (A := splitTorus F) inf_le_left ?_)
    rintro t ⟨htT, htg⟩
    have htg' := mem_conjugateBy.mp htg
    by_cases h : g⁻¹ * t * g ∈ nonsplitTorus F
    · have : t = 1 := Subgroup.disjoint_def.mp
        (Subgroup.disjoint_of_coprime_natCard (H := splitTorus F)
        (K := conjugateBy g (nonsplitTorus F))
        (by rw [card_conjugateBy]; exact coprime_splitTorus_nonsplitTorus H.h8)) htT
        (mem_conjugateBy.mpr h)
      rw [this, one_mul]
    · exact mul_self_of_conj (mul_self_of_mem_nonsplitNormalizer htg' h)
  · refine good_of_le_cj_tet H inf_le_right fun e => ?_
    have hle : conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) ≤ splitTorus F := e ▸ inf_le_left
    have := Subgroup.card_dvd_of_le hle
    rw [H.card_tet_cj g] at this
    exact H.not4T (Nat.dvd_trans (by norm_num) this)

theorem cand_W (i : Fin 4) (g : PSL(2, F)) (hne : ¬ W ≤ conjugateBy g (M W i)) :
    Good W (Subgroup.zpowers y) c (W ⊓ conjugateBy g (M W i)) := by
  refine good_of_card_le_two H ?_
  have hd : Nat.card (W ⊓ conjugateBy g (M W i) : Subgroup PSL(2, F)) ∣ 4 :=
    H.hW4 ▸ Subgroup.card_dvd_of_le inf_le_left
  have h4 : Nat.card (W ⊓ conjugateBy g (M W i) : Subgroup PSL(2, F)) ≠ 4 := by
    intro h4
    have e : W ⊓ conjugateBy g (M W i) = W :=
      Subgroup.eq_of_le_of_card_ge (inf_le_left : W ⊓ conjugateBy g (M W i) ≤ W) (by rw [h4, H.hW4])
    have h' : W ⊓ conjugateBy g (M W i) ≤ conjugateBy g (M W i) := inf_le_right
    rw [e] at h'
    exact hne h'
  have hle := Nat.le_of_dvd (by norm_num) hd
  interval_cases h : Nat.card (W ⊓ conjugateBy g (M W i) : Subgroup PSL(2, F)) <;> omega

theorem cand_prime {K : Subgroup PSL(2, F)} (hK : (Nat.card K).Prime) (L : Subgroup PSL(2, F))
    (hne : ¬ K ≤ L) : K ⊓ L = ⊥ :=
  (Subgroup.inf_eq_bot_or_eq_left_of_prime_card hK L).resolve_right fun h =>
    hne (h ▸ inf_le_right)

theorem Good.toInter {X : Subgroup PSL(2, F)} (h : Good W (Subgroup.zpowers y) c X) :
    X = ⊥ ∨ ∃ (j : Fin 4) (g : PSL(2, F)), X = conjugateBy g (Hc W y c j) := h

theorem interList : MaxSolvable.InterList (M W) (Hc W y c) where
  max_max i i' g hne := Good.toInter H (rowGood H i i' g (Or.inr hne))
  cand_max j i g hne := by
    fin_cases j
    · exact Good.toInter H (cand_T H i g hne)
    · exact Good.toInter H (cand_W H i g hne)
    · exact Or.inl (cand_prime H (by
        show (Nat.card (Subgroup.zpowers y)).Prime
        rw [H.cardY]; exact Nat.prime_three) _ hne)
    · exact Or.inl (cand_prime H (by
        show (Nat.card (Subgroup.zpowers c)).Prime
        rw [Nat.card_zpowers, H.hc]; exact Nat.prime_two) _ hne)

/-! ### Solvability and covering -/

theorem isSolvable_tet : Group.IsSolvable (Subgroup.normalizer (W : Set PSL(2, F))) := by
  set N := Subgroup.normalizer (W : Set PSL(2, F))
  set E := W.subgroupOf N
  set C := (Subgroup.zpowers y).subgroupOf N
  have : E.Normal := Subgroup.normal_in_normalizer
  have hE4 : Nat.card E = 4 := by
    rw [← H.hW4]; exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe Subgroup.le_normalizer).toEquiv
  have hC3 : Nat.card C = 3 := by
    rw [← H.cardY]; exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe H.Y_le_tet).toEquiv
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hCc : IsCyclic C := isCyclic_of_prime_card hC3
  have hEC : E ⊔ C = ⊤ := by
    have h4 : 4 ∣ Nat.card (E ⊔ C : Subgroup N) := hE4 ▸ Subgroup.card_dvd_of_le le_sup_left
    have h3 : 3 ∣ Nat.card (E ⊔ C : Subgroup N) := hC3 ▸ Subgroup.card_dvd_of_le le_sup_right
    have h12 : Nat.card (E ⊔ C : Subgroup N) ∣ 12 := by
      have := Subgroup.card_subgroup_dvd_card (E ⊔ C)
      rwa [H.h12] at this
    have hle := Nat.le_of_dvd (by norm_num) h12
    rw [← Subgroup.card_eq_iff_eq_top, H.h12]
    interval_cases h : Nat.card (E ⊔ C : Subgroup N) <;> omega
  exact Group.isSolvable_of_normal_comm_of_isCyclic (E := E) (C := C)
    (fun a b => Subtype.ext (Subtype.ext (H.hWcomm _ a.2 _ b.2))) hCc hEC

theorem Frame.tet_eq_cj {P : Subgroup PSL(2, F)} (hP : Nat.card P = 4) :
    ∃ g, Subgroup.normalizer (P : Set PSL(2, F)) = conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) := by
  obtain ⟨g, rfl⟩ := Subgroup.exists_conj_of_card_four H.not8 H.hW4 hP
  exact ⟨g, Subgroup.normalizer_map_conj W g⟩

theorem le_cj_tet_of_A4 {S : Subgroup PSL(2, F)} (e : S ≃* alternatingGroup (Fin 4)) :
    ∃ g, S ≤ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) := by
  obtain ⟨P, hP, rfl⟩ := eq_normalizer_of_A4 H.hq4 H.h8 e
  obtain ⟨g, hg⟩ := H.tet_eq_cj hP
  exact ⟨g, hg.le⟩

/-- **Dickson, solvable form** for `q ≡ ±3 (8)`. -/
theorem cover_odd {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (S : Subgroup PSL(2, F)) : (∃ (i : Fin 4) (g : PSL(2, F)), S ≤ conjugateBy g (M W i)) ∨
      ¬ Group.IsSolvable S := by
  have hq4 := H.hq4
  have hk : k ≠ 0 := by rintro rfl; rw [hF] at hq4; norm_num at hq4
  have hp2 : p ≠ 2 := by
    rintro rfl
    have h8 := H.h8
    rw [hF] at h8
    obtain ⟨k', rfl⟩ := Nat.exists_eq_add_of_lt (Nat.pos_of_ne_zero hk)
    rw [zero_add, pow_succ] at h8
    omega
  have h8G := H.not8
  have hpos : 0 < Nat.card PSL(2, F) := Nat.card_pos
  rcases dickson_conj hF (hF ▸ hq4) S with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | he | he |
      he | ⟨j, hj1, -, he | he⟩
  · exact Or.inl ⟨0, g, hg⟩
  · exact Or.inl ⟨1, g, hg⟩
  · exact Or.inl ⟨2, g, hg⟩
  · obtain ⟨e⟩ := he
    obtain ⟨g, hg⟩ := le_cj_tet_of_A4 H e
    exact Or.inl ⟨3, g, hg⟩
  · obtain ⟨e⟩ := he
    exfalso
    have h24 : Nat.card S = 24 := by
      rw [Nat.card_congr e.toEquiv, Nat.card_perm, Nat.card_eq_fintype_card, Fintype.card_fin]
      rfl
    exact h8G ((show 8 ∣ Nat.card S by rw [h24]; norm_num).trans
      (Subgroup.card_subgroup_dvd_card S))
  · obtain ⟨e⟩ := he
    exact Or.inr (Group.not_isSolvable_of_mulEquiv e PSL2Even.not_isSolvable_A5)
  · obtain ⟨e⟩ := he
    let _ := Fintype.ofFinite (GaloisField p j)
    have hc := GaloisField.fintype_card p j (by omega)
    rcases Nat.lt_or_ge (p ^ j) 4 with hj | hj
    · left
      have hp3 : 3 ≤ p := by
        have := hp.out.two_le; omega
      have hpj : p ≤ p ^ j := Nat.le_self_pow (by omega) p
      have h3 : p ^ j = 3 := by omega
      classical
      obtain ⟨e'⟩ := nonempty_mulEquiv_A4_of_card_three (K := GaloisField p j) (by rw [hc, h3])
      obtain ⟨g, hg⟩ := le_cj_tet_of_A4 H (e.trans e')
      exact ⟨3, g, hg⟩
    · exact Or.inr (Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PSL _ (by rw [hc]; exact hj)))
  · obtain ⟨e⟩ := he
    let _ := Fintype.ofFinite (GaloisField p j)
    have hc := GaloisField.fintype_card p j (by omega)
    rcases Nat.lt_or_ge (p ^ j) 4 with hj | hj
    · exfalso
      have hp3 : 3 ≤ p := by
        have := hp.out.two_le; omega
      have hpj : p ≤ p ^ j := Nat.le_self_pow (by omega) p
      have h3 : p ^ j = 3 := by omega
      have h24 : Nat.card S = 24 := by
        rw [Nat.card_congr e.toEquiv, card_PGL_of_card (GaloisField p j) hc, h3]
        rw [show 2 * j = j * 2 by ring, pow_mul, h3]; norm_num
      exact h8G ((show 8 ∣ Nat.card S by rw [h24]; norm_num).trans
        (Subgroup.card_subgroup_dvd_card S))
    · exact Or.inr (Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PGL _ (by rw [hc]; exact hj)))

theorem card_M_ne (i : Fin 4) : Nat.card (M W i) ≠ 1 ∧
    Nat.card (M W i) ≠ Nat.card (splitTorus F) ∧ Nat.card (M W i) ≠ 4 ∧
    Nat.card (M W i) ≠ 3 ∧ Nat.card (M W i) ≠ 2 := by
  have h5 := H.five_le_T
  have hT4 := H.not4T
  fin_cases i
  · change Nat.card (borel F) ≠ 1 ∧ Nat.card (borel F) ≠ Nat.card (splitTorus F) ∧ Nat.card (borel F) ≠ 4 ∧ Nat.card (borel F) ≠ 3 ∧ Nat.card (borel F) ≠ 2
    have hB : 11 * Nat.card (splitTorus F) ≤ Nat.card (borel F) := by
      rw [card_borel_eq]; exact Nat.mul_le_mul_right _ H.hq
    omega
  · change Nat.card (monomial F) ≠ 1 ∧ Nat.card (monomial F) ≠ Nat.card (splitTorus F) ∧ Nat.card (monomial F) ≠ 4 ∧ Nat.card (monomial F) ≠ 3 ∧ Nat.card (monomial F) ≠ 2
    rw [card_monomial H.hq4]
    omega
  · change Nat.card (nonsplitNormalizer F) ≠ 1 ∧ Nat.card (nonsplitNormalizer F) ≠ Nat.card (splitTorus F) ∧ Nat.card (nonsplitNormalizer F) ≠ 4 ∧ Nat.card (nonsplitNormalizer F) ≠ 3 ∧ Nat.card (nonsplitNormalizer F) ≠ 2
    rw [card_nonsplitNormalizer]
    have := H.cardT; have := H.cardTp
    omega
  · change Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) ≠ 1 ∧ Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) ≠ Nat.card (splitTorus F) ∧ Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) ≠ 4 ∧ Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) ≠ 3 ∧ Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) ≠ 2
    rw [H.h12]
    omega

theorem solvList {p k : ℕ} [Fact p.Prime] (hF : Fintype.card F = p ^ k) :
    MaxSolvable.SolvList (M W) where
  solv i := by
    fin_cases i
    · exact PSL2Even.isSolvable_borel
    · exact PSL2Even.isSolvable_monomial H.hq4
    · exact PSL2Even.isSolvable_nonsplitNormalizer
    · exact isSolvable_tet H
  cover := MaxSolvable.cover_of_or (cover_odd H hF)
  not_le i j g hij hle := by
    have hg := rowGood H i j g (Or.inl hij)
    rw [inf_eq_left.mpr hle] at hg
    have hcard := Good.card' H hg
    obtain ⟨n1, n2, n3, n4, n5⟩ := card_M_ne H i
    rcases hcard with h | h | h | h | h
    · exact n1 h
    · exact n2 h
    · exact n3 h
    · exact n4 h
    · exact n5 h

end Rows

end CDCompact.PSL2Odd
