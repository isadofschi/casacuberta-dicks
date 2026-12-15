/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Data.OddInter

/-!
# `psl2OddDataExt`: the group data of `PSL₂(q)`, `q ≡ ±3 (8)`

For a finite field `F` with `|F| = q = pᵏ`, `p` odd, `q ≥ 11`, `q ≡ ±3 (8)`, we build
`PSL2OddData PSL(2, F) p q` (`CDCompact.PSL2Odd.oddData`) with `B = borel F`,
`U = unipotent F`, `T = splitTorus F`, `Dm = monomial F = N(T)`, `Dp = nonsplitNormalizer F`,
`W` the Klein four group of `PSL2.klein_frame`, `Tet = N(W)` (order `12`), `Y = ⟨y⟩` with `y ∈ Tet`
of order `3`, `c ∈ W` with `N(⟨c⟩) = D₊`, `DW = D₊`; and deduce
**`CDCompact.psl2OddDataExt`**.

* `OSGroupCore`: `MaxSolvable.osGroupCore_of` with `solvList`, `interList` (`OddInter.lean`).
* Row `Y`: the element trichotomy (`y` lies in a conjugate of `T`, `Tp` or `U`) gives `Yloc`,
  `N(Y)` inside a conjugate of `N`, `Np` or `B` (solvable) and an abelian overgroup of order
  `> 3` (`Y < N(Y)`); `Tet ⊓ N(Y) = Y` and Sylow-3 conjugacy in `Tet` come from
  `PSL2.OddRows`; `Y_above`: every maximal solvable or candidate overgroup `L > Y` other than a
  conjugate of `Tet` contains an abelian subgroup of order `> 3` through `Y`.
* Row `c`: likewise, with the dihedral group `D₊` (even cyclic part) excluded by the Klein four
  group `⟨x, z⟩`, `z` the central involution.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_mono conjugateBy_one mem_conjugateBy)
open Subgroup (IsMaxSolvable)
open MulAction OnePoint
open scoped MatrixGroups
open CDCompact.OSExamples
open PSL2

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.PSL2Odd

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

/-! ### Generic helpers -/

theorem comm_cj {K : Subgroup PSL(2, F)} (hK : ∀ a ∈ K, ∀ b ∈ K, a * b = b * a)
    (g : PSL(2, F)) : ∀ a ∈ conjugateBy g K, ∀ b ∈ conjugateBy g K, a * b = b * a := by
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  rw [← map_mul, ← map_mul, hK a ha b hb]

/-- An abelian subgroup `A ≤ L` through `x` with `L ⊓ N(⟨x⟩) = ⟨x⟩` has `|A| ≤ ord x`. -/
theorem card_le_of_above {L A : Subgroup PSL(2, F)} {x : PSL(2, F)}
    (hL : L ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set PSL(2, F)) = Subgroup.zpowers x)
    (hAL : A ≤ L) (hxA : x ∈ A) (hA : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a) :
    Nat.card A ≤ orderOf x := by
  have : A ≤ Subgroup.zpowers x := by
    rw [← hL]
    exact fun a ha => ⟨hAL ha, Subgroup.mem_normalizer_zpowers_of_commute (hA a ha x hxA)⟩
  rw [← Nat.card_zpowers]
  exact Subgroup.card_le_of_le this

/-- Transport of an abelian container along conjugation. -/
theorem container_cj {D : Subgroup PSL(2, F)} {g x : PSL(2, F)} {n : ℕ}
    (h : ∃ K ≤ D, g⁻¹ * x * g ∈ K ∧ (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) ∧ n ≤ Nat.card K) :
    ∃ K ≤ conjugateBy g D, x ∈ K ∧ (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) ∧ n ≤ Nat.card K := by
  obtain ⟨K, hKD, hxK, hK, hn⟩ := h
  exact ⟨conjugateBy g K, conjugateBy_mono hKD, mem_conjugateBy.mpr hxK, comm_cj hK g, by rw [card_conjugateBy]; exact hn⟩

/-- In a dihedral group `D = A ∪ A w⁻¹` (`A` cyclic of even order `> 2`, normalized by `D`), every
involution lies in an abelian subgroup of order `> 2`. -/
theorem dihedral_container [Finite PSL(2, F)] {A D : Subgroup PSL(2, F)} [IsCyclic A]
    {w : PSL(2, F)} (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) (hAD : A ≤ D)
    (hDA : ∀ d ∈ D, ∀ a ∈ A, d * a * d⁻¹ ∈ A) (hA : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a)
    (h3 : 3 ≤ Nat.card A) {z : PSL(2, F)} (hzA : z ∈ A) (hz : orderOf z = 2)
    {x : PSL(2, F)} (hxD : x ∈ D) (hxx : x * x = 1) (hx1 : x ≠ 1) :
    ∃ K ≤ D, x ∈ K ∧ (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) ∧ 3 ≤ Nat.card K := by
  by_cases hxA : x ∈ A
  · exact ⟨A, hAD, hxA, hA, h3⟩
  have hzz := mul_self_eq_one_of_orderOf_eq_two hz
  have hz1 : z ≠ 1 := by rintro rfl; rw [orderOf_one] at hz; omega
  have hxinv : x⁻¹ = x := inv_eq_of_mul_eq_one_right hxx
  have hcomm : x * z = z * x := by
    have hm : x * z * x⁻¹ ∈ A := hDA x hxD z hzA
    have hmm : (x * z * x⁻¹) * (x * z * x⁻¹) = 1 := by
      calc (x * z * x⁻¹) * (x * z * x⁻¹) = x * (z * z) * x⁻¹ := by group
        _ = 1 := by rw [hzz]; group
    have hm1 : x * z * x⁻¹ ≠ 1 := by
      intro h; apply hz1
      calc z = x⁻¹ * (x * z * x⁻¹) * x := by group
        _ = 1 := by rw [h]; group
    have e := Subgroup.eq_of_mem_of_isCyclic_of_mul_self_eq_one hzA hm hzz hmm hz1 hm1
    calc x * z = x * z * x⁻¹ * x := by group
      _ = z * x := by rw [e]
  have hxz : x ≠ z := fun h => hxA (h ▸ hzA)
  refine ⟨Subgroup.klein x z hxx hzz hcomm, ?_, Subgroup.left_mem_klein, fun a ha b hb => Subgroup.klein_comm ha hb, ?_⟩
  · intro u hu
    rcases Subgroup.mem_klein.mp hu with rfl | rfl | rfl | rfl
    · exact D.one_mem
    · exact hxD
    · exact hAD hzA
    · exact D.mul_mem hxD (hAD hzA)
  · rw [Subgroup.card_klein hx1 hz1 hxz]; omega

section Fields

variable {W : Subgroup PSL(2, F)} {c y : PSL(2, F)} (H : Frame F W c y)
include H

theorem Frame.T_comm : ∀ a ∈ splitTorus F, ∀ b ∈ splitTorus F, a * b = b * a :=
  fun _ ha _ hb => splitTorus_comm ha hb

theorem Frame.Tp_comm : ∀ a ∈ nonsplitTorus F, ∀ b ∈ nonsplitTorus F, a * b = b * a :=
  fun _ ha _ hb => nonsplitTorus_comm ha hb

theorem Frame.U_comm : ∀ a ∈ unipotent F, ∀ b ∈ unipotent F, a * b = b * a :=
  fun _ ha _ hb => unipotent_comm ha hb

theorem Frame.cardU : 11 ≤ Nat.card (unipotent F) := by rw [card_unipotent]; exact H.hq

/-- Abelian containers in a conjugate of `B`. -/
theorem container_borel (g x : PSL(2, F)) (hx : x ∈ conjugateBy g (borel F)) :
    ∃ K ≤ conjugateBy g (borel F), x ∈ K ∧ (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) ∧ 5 ≤ Nat.card K := by
  refine container_cj ?_
  rcases borel_dichotomy (mem_conjugateBy.mp hx) with hU | ⟨h, hhB, hh⟩
  · exact ⟨unipotent F, unipotent_le_borel, hU, H.U_comm, by have := H.cardU; omega⟩
  · exact ⟨conjugateBy h (splitTorus F), hhB, hh, comm_cj H.T_comm h, by rw [card_conjugateBy]; exact H.five_le_T⟩

/-- Abelian containers in a conjugate of `N` for non-involutions. -/
theorem container_monomial (g x : PSL(2, F)) (hx : x ∈ conjugateBy g (monomial F)) (hxx : x * x ≠ 1) :
    ∃ K ≤ conjugateBy g (monomial F), x ∈ K ∧ (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) ∧ 5 ≤ Nat.card K := by
  refine container_cj ⟨splitTorus F, splitTorus_le_monomial, ?_, H.T_comm, H.five_le_T⟩
  by_contra h
  exact hxx (mul_self_of_conj (mul_self_of_mem_monomial H.hq4 (mem_conjugateBy.mp hx) h))

/-- Abelian containers in a conjugate of `Np` for non-involutions. -/
theorem container_nonsplit (g x : PSL(2, F)) (hx : x ∈ conjugateBy g (nonsplitNormalizer F))
    (hxx : x * x ≠ 1) :
    ∃ K ≤ conjugateBy g (nonsplitNormalizer F), x ∈ K ∧ (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) ∧
      5 ≤ Nat.card K := by
  refine container_cj ⟨nonsplitTorus F, nonsplitTorus_le_normalizer, ?_, H.Tp_comm,
    by have := H.six_le_Tp; omega⟩
  by_contra h
  exact hxx (mul_self_of_conj (mul_self_of_mem_nonsplitNormalizer (mem_conjugateBy.mp hx) h))

theorem Frame.y_sq : y * y ≠ 1 := by
  intro h
  have := orderOf_dvd_of_pow_eq_one (x := y) (n := 2) (by rw [sq]; exact h)
  rw [H.hy] at this; norm_num at this

/-- Classification of the maximal solvables and candidates. -/
theorem classify {p k : ℕ} [Fact p.Prime] (hF : Fintype.card F = p ^ k) {L : Subgroup PSL(2, F)}
    (hL : IsMaxSolvable L ∨ ∃ (j : Fin 4) (g : PSL(2, F)), L = conjugateBy g (Hc W y c j)) :
    ∃ g : PSL(2, F), L = conjugateBy g (borel F) ∨ L = conjugateBy g (monomial F) ∨
      L = conjugateBy g (nonsplitNormalizer F) ∨ L = conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) ∨
      L = conjugateBy g (splitTorus F) ∨ L = conjugateBy g W ∨ L = conjugateBy g (Subgroup.zpowers y) ∨
      L = conjugateBy g (Subgroup.zpowers c) := by
  rcases hL with hL | ⟨j, g, rfl⟩
  · obtain ⟨i, g, rfl⟩ := (solvList H hF).cover_maxSolv L hL
    refine ⟨g, ?_⟩
    fin_cases i
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  · refine ⟨g, ?_⟩
    fin_cases j
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl))))))

/-- **`Y_above`**. -/
theorem Y_above {p k : ℕ} [Fact p.Prime] (hF : Fintype.card F = p ^ k) (L : Subgroup PSL(2, F))
    (hL : IsMaxSolvable L ∨ ∃ (j : Fin 4) (g : PSL(2, F)), L = conjugateBy g (Hc W y c j))
    (hlt : Subgroup.zpowers y < L)
    (hN : L ⊓ Subgroup.normalizer (Subgroup.zpowers y : Set PSL(2, F)) = Subgroup.zpowers y) :
    ∃ g : PSL(2, F), L = conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) := by
  have hyL : y ∈ L := hlt.le (Subgroup.mem_zpowers y)
  have hcont : ∀ K ≤ L, y ∈ K → (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) → 5 ≤ Nat.card K → False :=
    fun K hKL hyK hK h5 => by
      have := card_le_of_above hN hKL hyK hK
      rw [H.hy] at this; omega
  have hd3 : 3 ∣ Nat.card L := H.cardY ▸ Subgroup.card_dvd_of_le hlt.le
  have hgt : 3 < Nat.card L := H.cardY ▸ Subgroup.card_lt_of_lt hlt
  obtain ⟨g, h | h | h | h | h | h | h | h⟩ := classify H hF hL <;> subst h
  · obtain ⟨K, hK, hyK, hKc, h5⟩ := container_borel H g y hyL
    exact (hcont K hK hyK hKc h5).elim
  · obtain ⟨K, hK, hyK, hKc, h5⟩ := container_monomial H g y hyL H.y_sq
    exact (hcont K hK hyK hKc h5).elim
  · obtain ⟨K, hK, hyK, hKc, h5⟩ := container_nonsplit H g y hyL H.y_sq
    exact (hcont K hK hyK hKc h5).elim
  · exact ⟨g, rfl⟩
  · exact (hcont _ le_rfl hyL (comm_cj H.T_comm g) (by rw [card_conjugateBy]; exact H.five_le_T)).elim
  · rw [card_conjugateBy, H.hW4] at hd3; norm_num at hd3
  · rw [card_conjugateBy, H.cardY] at hgt; omega
  · rw [card_conjugateBy, Nat.card_zpowers, H.hc] at hgt; omega

/-- The dihedral `D₊` (even cyclic part) is never above `⟨x⟩` with `L ⊓ N(⟨x⟩) = ⟨x⟩`. -/
theorem container_dihedral_even {A D : Subgroup PSL(2, F)} [IsCyclic A] {w : PSL(2, F)}
    (hD : ∀ x ∈ D, x ∈ A ∨ x * w ∈ A) (hAD : A ≤ D)
    (hDA : ∀ d ∈ D, ∀ a ∈ A, d * a * d⁻¹ ∈ A) (hA : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a)
    (h3 : 3 ≤ Nat.card A) (heven : Even (Nat.card A)) (g x : PSL(2, F)) (hx : x ∈ conjugateBy g D)
    (hxx : x * x = 1) (hx1 : x ≠ 1) :
    ∃ K ≤ conjugateBy g D, x ∈ K ∧ (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) ∧ 3 ≤ Nat.card K := by
  obtain ⟨z, hzA, hz⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card heven
  refine container_cj (dihedral_container hD hAD hDA hA h3 hzA hz (mem_conjugateBy.mp hx) ?_ ?_)
  · have : (g⁻¹ * x * g) * (g⁻¹ * x * g) = g⁻¹ * (x * x) * g := by group
    rw [this, hxx]; group
  · intro h; apply hx1
    calc x = g * (g⁻¹ * x * g) * g⁻¹ := by group
      _ = 1 := by rw [h]; group

/-- **`c_above`**. -/
theorem c_above {p k : ℕ} [Fact p.Prime] (hF : Fintype.card F = p ^ k) (L : Subgroup PSL(2, F))
    (hL : IsMaxSolvable L ∨ ∃ (j : Fin 4) (g : PSL(2, F)), L = conjugateBy g (Hc W y c j))
    (hlt : Subgroup.zpowers c < L)
    (hN : L ⊓ Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = Subgroup.zpowers c) :
    ∃ g : PSL(2, F), L = conjugateBy g (dminus (p ^ k) (monomial F) (nonsplitNormalizer F)) := by
  have hcL : c ∈ L := hlt.le (Subgroup.mem_zpowers c)
  have hcc := mul_self_eq_one_of_orderOf_eq_two H.hc
  have hc1 := H.c_ne_one
  have hcont : ∀ K ≤ L, c ∈ K → (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) → 3 ≤ Nat.card K → False :=
    fun K hKL hcK hK h3 => by
      have := card_le_of_above hN hKL hcK hK
      rw [H.hc] at this; omega
  have hd2 : 2 ∣ Nat.card L := by
    have := Subgroup.card_dvd_of_le hlt.le
    rwa [Nat.card_zpowers, H.hc] at this
  have hgt : 2 < Nat.card L := by
    have := Subgroup.card_lt_of_lt hlt
    rwa [Nat.card_zpowers, H.hc] at this
  have hT := H.cardT
  have hTp := H.cardTp
  have h8 := H.h8
  rw [hF] at h8
  unfold dminus
  obtain ⟨g, h | h | h | h | h | h | h | h⟩ := classify H hF hL <;> subst h
  · obtain ⟨K, hK, hcK, hKc, h5⟩ := container_borel H g c hcL
    exact (hcont K hK hcK hKc (by omega)).elim
  · -- `N`: `D₋` if `q ≡ 3 (8)`, else `D₊`
    split_ifs with h3
    · exact ⟨g, rfl⟩
    · have : IsCyclic (splitTorus F) := isCyclic_splitTorus
      obtain ⟨K, hK, hcK, hKc, h5⟩ := container_dihedral_even H (A := splitTorus F)
        (D := monomial F) (w := weyl F) (fun x hx => (mem_monomial_iff' H.hq4).mp hx)
        splitTorus_le_monomial (fun d hd a ha => (Subgroup.mem_normalizer_iff.mp hd a).mp ha)
        H.T_comm (by have := H.five_le_T; omega) (Nat.even_iff.mpr (by omega)) g c hcL hcc hc1
      exact (hcont K hK hcK hKc h5).elim
  · split_ifs with h3
    · have : IsCyclic (nonsplitTorus F) := isCyclic_nonsplitTorus
      obtain ⟨K, hK, hcK, hKc, h5⟩ := container_dihedral_even H (A := nonsplitTorus F)
        (D := nonsplitNormalizer F) (w := nsW F) (fun x hx => mem_nonsplitNormalizer_iff.mp hx)
        nonsplitTorus_le_normalizer
        (fun d hd a ha => (Subgroup.mem_normalizer_iff.mp hd a).mp ha)
        H.Tp_comm (by have := H.six_le_Tp; omega) (Nat.even_iff.mpr (by omega)) g c hcL hcc hc1
      exact (hcont K hK hcK hKc h5).elim
    · exact ⟨g, rfl⟩
  · -- `Tet`: `c` lies in the conjugate of `W`
    have hc' : g⁻¹ * c * g ∈ W := by
      refine Subgroup.mem_of_mem_normalizer_of_mul_self_eq_one H.hW4 H.h12 (mem_conjugateBy.mp hcL) ?_
      have : (g⁻¹ * c * g) * (g⁻¹ * c * g) = g⁻¹ * (c * c) * g := by group
      rw [this, hcc]; group
    exact (hcont (conjugateBy g W) (conjugateBy_mono Subgroup.le_normalizer) (mem_conjugateBy.mpr hc')
      (comm_cj H.hWcomm g) (by rw [card_conjugateBy, H.hW4]; omega)).elim
  · exact (hcont _ le_rfl hcL (comm_cj H.T_comm g)
      (by rw [card_conjugateBy]; have := H.five_le_T; omega)).elim
  · exact (hcont _ le_rfl hcL (comm_cj H.hWcomm g) (by rw [card_conjugateBy, H.hW4]; omega)).elim
  · rw [card_conjugateBy, H.cardY] at hd2; omega
  · rw [card_conjugateBy, Nat.card_zpowers, H.hc] at hgt; omega

/-- `Yloc`. -/
theorem Yloc {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k) :
    (3 ∣ (p ^ k - 1) / 2 ∧ ∃ g : PSL(2, F), Subgroup.zpowers y ≤ conjugateBy g (splitTorus F)) ∨
    (3 ∣ (p ^ k + 1) / 2 ∧ ∃ g : PSL(2, F),
      Subgroup.zpowers y ≤ conjugateBy g (nonsplitNormalizer F)) ∨
    (p = 3 ∧ ∃ g : PSL(2, F), Subgroup.zpowers y ≤ conjugateBy g (unipotent F)) := by
  have hT := H.cardT
  have hTp := H.cardTp
  rw [hF] at hT hTp
  have hdvd : ∀ {K : Subgroup PSL(2, F)}, y ∈ K → 3 ∣ Nat.card K := fun {K} hK => by
    have := orderOf_dvd_natCard (⟨y, hK⟩ : K)
    rwa [Subgroup.orderOf_mk, H.hy] at this
  rcases mem_cj_trichotomy y with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
  · left
    refine ⟨?_, g, (Subgroup.zpowers_le).mpr hg⟩
    have := hdvd hg
    rw [card_conjugateBy] at this
    rw [show (p ^ k - 1) / 2 = Nat.card (splitTorus F) by omega]; exact this
  · right; left
    refine ⟨?_, g, (Subgroup.zpowers_le).mpr (conjugateBy_mono nonsplitTorus_le_normalizer hg)⟩
    have := hdvd hg
    rw [card_conjugateBy] at this
    rw [show (p ^ k + 1) / 2 = Nat.card (nonsplitTorus F) by omega]; exact this
  · right; right
    refine ⟨?_, g, (Subgroup.zpowers_le).mpr hg⟩
    have := hdvd hg
    rw [card_conjugateBy, card_unipotent, hF] at this
    exact ((Nat.prime_dvd_prime_iff_eq Nat.prime_three hp.out).mp
      (Nat.prime_three.dvd_of_dvd_pow this)).symm

/-- `N(R) ≤ B` for a nontrivial `p`-subgroup `R ≤ U`. -/
theorem normalizer_le_borel {R : Subgroup PSL(2, F)} (hRU : R ≤ unipotent F)
    (hp : ringChar F ∣ Nat.card R) : Subgroup.normalizer (R : Set PSL(2, F)) ≤ borel F := by
  intro n hn
  have h1 : R ≤ MulAction.stabilizer PSL(2, F) (∞ : OnePoint F) := hRU.trans unipotent_le_borel
  have h2 : R ≤ MulAction.stabilizer PSL(2, F) (n • (∞ : OnePoint F)) := by
    intro z hz
    have hz' : n⁻¹ * z * n ∈ R := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hn) z).mp hz
      simpa using this
    have hfix : (n⁻¹ * z * n) • (∞ : OnePoint F) = ∞ := h1 hz'
    show z • (n • (∞ : OnePoint F)) = n • ∞
    rw [mul_smul, mul_smul, inv_smul_eq_iff] at hfix
    exact hfix
  exact (eq_of_fix_of_dvd_card hp h1 h2).symm

/-- `N(Y)` is solvable. -/
theorem normalizer_Y_solv {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k) :
    Group.IsSolvable (Subgroup.normalizer (Subgroup.zpowers y : Set PSL(2, F))) := by
  set Y := Subgroup.zpowers y
  have hk : k ≠ 0 := by
    rintro rfl; have := H.hq; rw [hF] at this; norm_num at this
  have key : ∀ {D K : Subgroup PSL(2, F)} (g : PSL(2, F)), y ∈ conjugateBy g K →
      (∀ R ≤ K, R ≠ ⊥ → Subgroup.normalizer (R : Set PSL(2, F)) ≤ D) → Group.IsSolvable D →
      Group.IsSolvable (Subgroup.normalizer (Y : Set PSL(2, F))) := by
    intro D K g hyK hND hD
    have hR : conjugateBy g⁻¹ Y ≤ K := by
      show (Subgroup.zpowers y).map (MulAut.conj g⁻¹).toMonoidHom ≤ _
      rw [Subgroup.zpowers_map_conj, Subgroup.zpowers_le]
      have := mem_conjugateBy.mp hyK
      simpa using this
    have hR1 : conjugateBy g⁻¹ Y ≠ ⊥ := by
      rw [Ne, Subgroup.conjugateBy_eq_bot_iff, Subgroup.zpowers_eq_bot]; exact H.y_ne_one
    have hle : Subgroup.normalizer (Y : Set PSL(2, F)) ≤ conjugateBy g D := by
      have e := Subgroup.normalizer_map_conj (conjugateBy g⁻¹ Y) g
      rw [show (conjugateBy g⁻¹ Y).map (MulAut.conj g).toMonoidHom = Y from conjugateBy_conjugateBy_inv g Y] at e
      rw [e]; exact conjugateBy_mono (hND _ hR hR1)
    exact Subgroup.isSolvable_of_le hle (Subgroup.isSolvable_conjugateBy g hD)
  rcases mem_cj_trichotomy y with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
  · exact key g hg (fun R hR hR1 => normalizer_le_monomial H.hq4 hR hR1)
      (PSL2Even.isSolvable_monomial H.hq4)
  · exact key g hg (fun R hR hR1 => normalizer_le_nonsplitNormalizer hR hR1)
      PSL2Even.isSolvable_nonsplitNormalizer
  · -- `p = 3`: every nontrivial subgroup of `U` is a `p`-group of order divisible by `p`
    have hp3 : p = 3 := by
      have := orderOf_dvd_natCard (⟨y, hg⟩ : conjugateBy g (unipotent F))
      rw [Subgroup.orderOf_mk, H.hy, card_conjugateBy, card_unipotent, hF] at this
      exact ((Nat.prime_dvd_prime_iff_eq Nat.prime_three hp.out).mp
        (Nat.prime_three.dvd_of_dvd_pow this)).symm
    have hchar : ringChar F = 3 := hp3 ▸ ringChar_eq_of_card hF hk
    refine key g hg (fun R hR hR1 => normalizer_le_borel H hR ?_) PSL2Even.isSolvable_borel
    · -- `R ≤ U` nontrivial: `3 ∣ |R|` since `|R|` divides `|U| = 3ᵏ`
      rw [hchar]
      have hd : Nat.card R ∣ 3 ^ k := by
        have := Subgroup.card_dvd_of_le hR
        rwa [card_unipotent, hF, hp3] at this
      obtain ⟨m, -, hm⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp hd
      have hm0 : m ≠ 0 := by
        rintro rfl
        rw [pow_zero, Subgroup.card_eq_one] at hm
        exact hR1 hm
      rw [hm]; exact dvd_pow_self 3 hm0

/-- `Y < N(Y)`. -/
theorem Y_lt_normalizer :
    Subgroup.zpowers y < Subgroup.normalizer (Subgroup.zpowers y : Set PSL(2, F)) := by
  obtain ⟨K, hyK, hK, h5⟩ : ∃ K : Subgroup PSL(2, F), y ∈ K ∧
      (∀ a ∈ K, ∀ b ∈ K, a * b = b * a) ∧ 5 ≤ Nat.card K := by
    rcases mem_cj_trichotomy y with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩
    · exact ⟨_, hg, comm_cj H.T_comm g, by rw [card_conjugateBy]; exact H.five_le_T⟩
    · exact ⟨_, hg, comm_cj H.Tp_comm g, by rw [card_conjugateBy]; have := H.six_le_Tp; omega⟩
    · exact ⟨_, hg, comm_cj H.U_comm g, by rw [card_conjugateBy]; have := H.cardU; omega⟩
  have hKN : K ≤ Subgroup.normalizer (Subgroup.zpowers y : Set PSL(2, F)) := fun a ha =>
    Subgroup.mem_normalizer_zpowers_of_commute (hK a ha y hyK)
  refine lt_of_le_of_ne Subgroup.le_normalizer fun e => ?_
  have := Subgroup.card_le_of_le hKN
  rw [← e, H.cardY] at this
  omega

theorem dplus_eq {p k : ℕ} (hF : Fintype.card F = p ^ k) :
    OSExamples.dplus (p ^ k) (monomial F) (nonsplitNormalizer F) = PSL2.dplus F := by
  unfold OSExamples.dplus PSL2.dplus; rw [hF]

/-- **`PSL₂(q)` carries `PSL2OddData`.** -/
def oddData {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k) :
    PSL2OddData PSL(2, F) p (p ^ k) where
  B := borel F
  U := unipotent F
  T := splitTorus F
  Dm := monomial F
  Dp := nonsplitNormalizer F
  Tet := Subgroup.normalizer (W : Set PSL(2, F))
  W := W
  Y := Subgroup.zpowers y
  c := c
  card_B := by rw [H.cardB, hF]
  card_T := by rw [H.cardT, hF]
  card_Dm := by rw [H.cardN, hF]
  card_Dp := by rw [H.cardNp, hF]
  card_Tet := H.h12
  card_W := H.hW4
  card_Y := H.cardY
  order_c := H.hc
  U_le_B := unipotent_le_borel
  T_le_B := splitTorus_le_borel
  W_le_Tet := Subgroup.le_normalizer
  Y_le_Tet := H.Y_le_tet
  c_mem_W := H.hcW
  normalizer_T := rfl
  normalizer_W := rfl
  normalizer_c := ⟨1, by rw [conjugateBy_one, dplus_eq H hF]; exact H.hNc⟩
  normalizer_Y_solv := normalizer_Y_solv H hF
  Y_lt_normalizer := Y_lt_normalizer H
  B_inf_Dm := borel_inf_monomial H.hq4
  Dm_unique g hg := monomial_unique H.hq4 (by have := H.five_le_T; omega) hg
  hallT := by
    rintro L hL ⟨g, rfl⟩
    exact exists_mem_borel_conj_eq H.hq4 hL
  T_not_le_Tet := H.T_not_le_tet
  DW := PSL2.dplus F
  DW_conj := ⟨1, by rw [conjugateBy_one, dplus_eq H hF]⟩
  W_le_DW := H.hWD
  DW_inf_Tet := H.hDW
  DW_klein := H.hDWk
  Tet_unique_W := H.hTetU
  Tet_inf_normalizer_Y := Subgroup.normalizer_inf_normalizer_eq_of_card_eq_three H.hW4 H.h12 H.hcent H.Y_le_tet H.cardY
  Tet_syl3 := by
    rintro L hL ⟨g, rfl⟩
    have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    obtain ⟨x, hx, hxe⟩ := Subgroup.exists_conj_of_card_prime_in (p := 3)
      (D := Subgroup.normalizer (W : Set PSL(2, F))) (by rw [H.h12]; norm_num) H.Y_le_tet hL
      H.cardY (by rw [card_conjugateBy, H.cardY])
    exact ⟨x, hx, hxe.symm⟩
  Y_above := Y_above H hF
  Dminus_cent := by
    have h8 := H.h8
    have hT := H.cardT
    have hTp := H.cardTp
    rw [hF] at h8
    unfold dminus
    split_ifs with h3
    · exact fun x hx hx2 => monomial_inf_normalizer_zpowers H.hq4
        (Nat.odd_iff.mpr (by omega)) hx hx2
    · exact fun x hx hx2 => nonsplitNormalizer_inf_normalizer_zpowers
        (Nat.odd_iff.mpr (by omega)) hx hx2
  Dminus_inv := by
    have h8 := H.h8
    have hT := H.cardT
    have hTp := H.cardTp
    rw [hF] at h8
    unfold dminus
    split_ifs with h3
    · exact fun x y hx hy hx2 hy2 => involution_conj_monomial H.hq4
        (Nat.odd_iff.mpr (by omega)) hx hy hx2 hy2
    · exact fun x y hx hy hx2 hy2 => involution_conj_nonsplitNormalizer
        (Nat.odd_iff.mpr (by omega)) hx hy hx2 hy2
  c_above := c_above H hF
  Yloc := Yloc H hF
  T_comm x y hx hy := splitTorus_comm hx hy
  T_cyclic := isCyclic_splitTorus
  core := by
    refine MaxSolvable.osGroupCore_of
      (Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard (ι := Fin 2)
        (by rw [Nat.card_eq_fintype_card]; exact H.hq4))
      (not_isSolvable_PSL F H.hq4) (fun x y hx hy => involution_conj hx hy) isCoatom_borel
      (solvList H hF) (interList H) ?_
    intro j x z hx hz
    fin_cases j
    · exact splitTorus_comm hx hz
    · exact H.hWcomm x hx z hz
    · obtain ⟨a, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
      obtain ⟨b, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
      exact zpow_mul_comm _ a b
    · obtain ⟨a, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
      obtain ⟨b, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
      exact zpow_mul_comm _ a b

end Fields

end CDCompact.PSL2Odd

/-- **Subgroup data of `PSL₂(q)`, `q` odd** (Dickson, [Hu, II.8.27], [Dornhoff, §38], [OS02, Props
3.3, 3.6]). For an odd prime `p` with `q = pᵏ ≥ 11`, `q % 8 ∈ {3, 5}`, `PSL₂(GF(p,k))` carries
`PSL2OddData` with that `p` and `q`. -/
theorem CDCompact.psl2OddDataExt :
    ∀ (p k : ℕ) (hp : p.Prime), p ≠ 2 → 11 ≤ p ^ k → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) →
      haveI : Fact p.Prime := ⟨hp⟩
      Nonempty (PSL2OddData (PSL(2, GaloisField p k)) p (p ^ k)) := by
  intro p k hp _ h11 h8
  have : Fact p.Prime := ⟨hp⟩
  classical
  let _ := Fintype.ofFinite (GaloisField p k)
  have hk : k ≠ 0 := by rintro rfl; norm_num at h11
  have hF : Fintype.card (GaloisField p k) = p ^ k := GaloisField.fintype_card p k hk
  obtain ⟨W, c, y, H⟩ := CDCompact.PSL2Odd.exists_frame (F := GaloisField p k) (by rw [hF]; exact h11)
    (by rw [hF]; exact h8)
  exact ⟨CDCompact.PSL2Odd.oddData H hF⟩
