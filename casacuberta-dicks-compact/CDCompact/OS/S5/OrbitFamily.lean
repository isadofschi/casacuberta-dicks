/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.FamilyOrbit
import CDCompact.Shared.GroupTheory.SylowAux
import CDCompact.Shared.GroupTheory.GroupAction.Basic

/-!
# Orbit spaces of `p`-subgroup families ([OS02, Prop. 5.6], chain level)

Let `C` be a cellular `G`-complex over `ℤ` (`G` finite, `C` bounded, nothing in degree `0`)
such that `C^P` is exact for every `p`-subgroup `P`. Then for every nonempty conjugation-invariant
family `𝒫` of `p`-subgroups, the orbit chains of `C^𝒫 = ⋃_{P ∈ 𝒫} C^P` are exact:
"`X^𝒫 / G` is acyclic" (`oExact_famIn_top`).

The proof follows [OS02, Prop. 5.6]. Everything happens inside `C`, with orbits by subgroups `H`
and cell families `Y`. The statement `oExact_famIn` is proved by an outer induction on
`|H| - |K|`, where `K ⊴ H` is a `p`-subgroup fixing `Y`, and an inner induction on `|𝒫|`, with
`𝒫` upward closed among the `p`-subgroups between `K` and `H`. At each step, remove the class of
a smallest `P ∈ 𝒫`:
* the relative piece `(Y^𝒫, Y^{𝒫₀}) / H` is the piece `(Y^P, Y^P_s) / N_H(P)`
  (`relExact_piece`, by Sylow's theorem in cell stabilizers), where
  `Y^P_s = ⋃_{Q > P} Y^Q` with `Q` a `p`-subgroup of `N_H(P)`;
* `Y^P / N_H(P)` is exact by Smith's orbit theorem (`oExact_of_fExact`);
* `Y^P_s / N_H(P)` is exact by the outer induction (`|N_H(P)| - |P| < |H| - |K|`), or by the
  inner induction when `P = K`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_eq_of_mem_normalizer conjugateBy_le_of_mem conjugateBy_mono conjugateBy_mul conjugateBy_one conj_mem_conjugateBy eq_conjugateBy_of_le_of_card_le isPGroup_conjugateBy mem_conjugateBy mem_normalizer_of_conjugateBy_eq)
open Finsupp Set

namespace CDCompact.Smith.PermComplex

universe u v

variable {G : Type v} [Group G] {C : PermComplex.{u} G ℤ}

/-- `N_H(P)`. -/
abbrev nz (H P : Subgroup G) : Subgroup G := H ⊓ Subgroup.normalizer (P : Set G)

/-- The `p`-subgroups of `N` strictly above `P`. -/
def famUp (p : ℕ) (N P : Subgroup G) : Set (Subgroup G) := {Q | Q ≤ N ∧ IsPGroup p Q ∧ P < Q}

/-- `𝒫` minus the `H`-class of `P`. -/
def famMinus (H : Subgroup G) (Fam : Set (Subgroup G)) (P : Subgroup G) : Set (Subgroup G) :=
  {Q | Q ∈ Fam ∧ ∀ h ∈ H, Q ≠ conjugateBy h P}

section Piece

variable [Finite G] {p : ℕ} [Fact p.Prime]

/-- A cell of `Y^P` outside `Y^P_s` has `P` as a maximal `p`-subgroup of its `H`-stabilizer. -/
lemma maximal_of_not_mem {H P : Subgroup G} (hPH : P ≤ H) {Y : ∀ n, Set (C.S n)} {n : ℕ}
    {s : C.S n} (hs : s ∈ C.fixIn Y P n) (hns : s ∉ C.famIn (C.fixIn Y P) (famUp p (nz H P) P) n) :
    ∀ R : Subgroup G, P < R → R ≤ H ⊓ MulAction.stabilizer G s → ¬ IsPGroup p R := by
  intro R hPR hRS hR
  have hlt := IsPGroup.lt_inf_normalizer hPR hR
  apply hns
  refine ⟨hs, R ⊓ Subgroup.normalizer (P : Set G), ⟨?_, hR.to_le inf_le_left, hlt⟩, ?_⟩
  · exact le_inf (inf_le_left.trans (hRS.trans inf_le_left)) inf_le_right
  · exact MulAction.le_stabilizer_iff.mp (inf_le_left.trans (hRS.trans inf_le_right))

variable {H : Subgroup G} {Y : ∀ n, Set (C.S n)} (hinv : C.FInv H Y) (hcl : FamClosed C.d Y)
  {Fam : Set (Subgroup G)} (hFam : ∀ Q ∈ Fam, Q ≤ H ∧ IsPGroup p Q)
  (hup : ∀ P ∈ Fam, ∀ Q, P ≤ Q → Q ≤ H → IsPGroup p Q → Q ∈ Fam)
  (hconj : ∀ P ∈ Fam, ∀ h ∈ H, conjugateBy h P ∈ Fam)
  {P : Subgroup G} (hP : P ∈ Fam) (hmin : ∀ Q ∈ Fam, Nat.card P ≤ Nat.card Q)

include hFam hup hP hmin in
lemma mem_famMinus_of_lt {Q : Subgroup G} (hPQ : P < Q) (hQH : Q ≤ H) (hQ : IsPGroup p Q) :
    Q ∈ famMinus H Fam P := by
  refine ⟨hup P hP Q hPQ.le hQH hQ, fun h _ he => ?_⟩
  have := Subgroup.card_lt_of_lt hPQ
  rw [he, card_conjugateBy] at this
  exact lt_irrefl _ this

include hconj in
lemma famMinus_conj : ∀ Q ∈ famMinus H Fam P, ∀ h ∈ H, conjugateBy h Q ∈ famMinus H Fam P := by
  intro Q hQ h hh
  refine ⟨hconj Q hQ.1 h hh, fun h' hh' he => hQ.2 (h⁻¹ * h') (H.mul_mem (H.inv_mem hh) hh') ?_⟩
  rw [conjugateBy_mul, ← he, ← conjugateBy_mul, inv_mul_cancel, conjugateBy_one]

lemma famUp_conj : ∀ Q ∈ famUp p (nz H P) P, ∀ n ∈ nz H P, conjugateBy n Q ∈ famUp p (nz H P) P := by
  intro Q ⟨hQN, hQ, hPQ⟩ n hn
  refine ⟨conjugateBy_le_of_mem hQN hn, isPGroup_conjugateBy hQ n, ?_⟩
  have h1 : P ≤ conjugateBy n Q := by
    rw [← conjugateBy_eq_of_mem_normalizer hn.2]; exact conjugateBy_mono hPQ.le
  refine lt_of_le_of_ne h1 fun he => ?_
  have := Subgroup.card_lt_of_lt hPQ
  rw [he, card_conjugateBy] at this
  exact lt_irrefl _ this

include hFam hup hconj hP hmin in
lemma mem_famMinus_of_lt' {h : G} (hh : h ∈ H) {Q : Subgroup G} (hPQ : conjugateBy h P < Q)
    (hQH : Q ≤ H) (hQ : IsPGroup p Q) : Q ∈ famMinus H Fam P := by
  refine ⟨hup _ (hconj P hP h hh) Q hPQ.le hQH hQ, fun h' _ he => ?_⟩
  have := Subgroup.card_lt_of_lt hPQ
  rw [he, card_conjugateBy, card_conjugateBy] at this
  exact lt_irrefl _ this

include hinv hcl hFam hup hconj hP hmin in
/-- **The class of `P` contributes `(Y^P, Y^P_s) / N_H(P)`.** -/
theorem relExact_piece (m : ℕ)
    (h : RelExactAt (C.orbitD (nz H P)) (C.oFam (nz H P) (C.fixIn Y P))
      (C.oFam (nz H P) (C.famIn (C.fixIn Y P) (famUp p (nz H P) P))) m) :
    RelExactAt (C.orbitD H) (C.oFam H (C.famIn Y Fam))
      (C.oFam H (C.famIn Y (famMinus H Fam P))) m := by
  classical
  have hPH : P ≤ H := (hFam P hP).1
  have hPp : IsPGroup p P := (hFam P hP).2
  have hNH : nz H P ≤ H := inf_le_left
  have hinvN : C.FInv (nz H P) Y := fun h hh => hinv h (hNH hh)
  have hnorm : ∀ h ∈ nz H P, ∀ x ∈ P, h⁻¹ * x * h ∈ P := fun h hh x hx => by
    have := (Subgroup.mem_normalizer_iff.mp (inv_mem hh.2) x).mp hx
    simpa using this
  have hinvP : C.FInv (nz H P) (C.fixIn Y P) := fInv_fixIn hinvN hnorm
  have hinvQ : C.FInv (nz H P) (C.famIn (C.fixIn Y P) (famUp p (nz H P) P)) :=
    fInv_famIn hinvP famUp_conj
  have hinvFam₀ : C.FInv H (C.famIn Y (famMinus H Fam P)) := fInv_famIn hinv (famMinus_conj hconj)
  -- cell-level consequences of `s ∉ Y^P_s`
  have hPSt : ∀ {n} {s : C.S n}, s ∈ C.fixIn Y P n → P ≤ H ⊓ MulAction.stabilizer G s :=
    fun hs => le_inf hPH (MulAction.le_stabilizer_iff.mpr hs.2)
  refine relExactAt_map (fun n => qmap hNH) ?_ (famClosed_oFam hinvP (famClosed_fixIn hcl P))
    (famClosed_oFam hinvFam₀ (famClosed_famIn hcl _)) ?_ ?_ ?_ ?_ ?_ h
  · intro n x
    obtain ⟨y, rfl⟩ := proj_surjective (k := ℤ) (K := nz H P) x
    rw [orbitD_proj, mapDomain_qmap_proj, mapDomain_qmap_proj, orbitD_proj]
  · rintro n _ ⟨s, hs, rfl⟩
    exact ⟨s, ⟨hs.1, P, hP, hs.2⟩, rfl⟩
  · rintro n _ ⟨s, ⟨hsP, Q, hQ, hfix⟩, rfl⟩
    exact ⟨s, ⟨hsP.1, Q, mem_famMinus_of_lt hFam hup hP hmin hQ.2.2 (hQ.1.trans hNH) hQ.2.1,
      hfix⟩, rfl⟩
  · rintro n _ ⟨s, hs, rfl⟩ hns hmem
    have hns' : s ∉ C.famIn (C.fixIn Y P) (famUp p (nz H P) P) n := fun h => hns ⟨s, h, rfl⟩
    rw [qmap_omk, mem_oFam hinvFam₀] at hmem
    obtain ⟨-, Q, hQ, hfix⟩ := hmem
    obtain ⟨g, hg, hle⟩ := IsPGroup.exists_le_conjugateBy_of_maximal (hPSt hs) hPp
      (maximal_of_not_mem hPH hs hns') (hFam Q hQ.1).2
      (le_inf (hFam Q hQ.1).1 (MulAction.le_stabilizer_iff.mpr hfix))
    exact hQ.2 g hg.1 (eq_conjugateBy_of_le_of_card_le hle (hmin Q hQ.1))
  · rintro n _ ⟨s, hs, rfl⟩ hns _ ⟨s', hs', rfl⟩ heq
    have hns' : s ∉ C.famIn (C.fixIn Y P) (famUp p (nz H P) P) n := fun h => hns ⟨s, h, rfl⟩
    rw [qmap_omk, qmap_omk] at heq
    obtain ⟨k, hk, hks⟩ := omk_eq_iff.mp heq
    have hfix : ∀ x ∈ conjugateBy k⁻¹ P, x • s = s := by
      intro x hx
      have := ((MulAction.forall_mem_conjugateBy_smul_smul_eq_iff (s := s') k⁻¹).mpr hs'.2) x hx
      rwa [← hks, inv_smul_smul] at this
    obtain ⟨g, hg, hle⟩ := IsPGroup.exists_le_conjugateBy_of_maximal (hPSt hs) hPp
      (maximal_of_not_mem hPH hs hns') (isPGroup_conjugateBy hPp k⁻¹)
      (le_inf (conjugateBy_le_of_mem hPH (inv_mem hk)) (MulAction.le_stabilizer_iff.mpr hfix))
    have he : conjugateBy k⁻¹ P = conjugateBy g P := eq_conjugateBy_of_le_of_card_le hle (by rw [card_conjugateBy])
    have hn : k * g ∈ Subgroup.normalizer (P : Set G) := by
      apply mem_normalizer_of_conjugateBy_eq
      rw [conjugateBy_mul, ← he, ← conjugateBy_mul, mul_inv_cancel, conjugateBy_one]
    refine omk_eq_iff.mpr ⟨k * g, ⟨H.mul_mem hk hg.1, hn⟩, ?_⟩
    rw [mul_smul, MulAction.mem_stabilizer_iff.mp hg.2, hks]
  · rintro n _ ⟨s, ⟨hsY, P', hP', hfix⟩, rfl⟩ hns
    have hns₀ : s ∉ C.famIn Y (famMinus H Fam P) n := fun h => hns ⟨s, h, rfl⟩
    obtain ⟨h, hh, rfl⟩ : ∃ h ∈ H, P' = conjugateBy h P := by
      by_contra hc
      push Not at hc
      exact hns₀ ⟨hsY, P', ⟨hP', fun h hh => hc h hh⟩, hfix⟩
    have hs₀P : ∀ x ∈ P, x • (h⁻¹ • s) = h⁻¹ • s :=
      (MulAction.forall_mem_conjugateBy_smul_smul_eq_iff h).mp (by simpa using hfix)
    refine ⟨omk (nz H P) (h⁻¹ • s), ⟨h⁻¹ • s, ⟨hinv _ (inv_mem hh) n s hsY, hs₀P⟩, rfl⟩, ?_, ?_⟩
    · rw [mem_oFam hinvQ]
      rintro ⟨-, Q, hQ, hfixQ⟩
      apply hns₀
      refine ⟨hsY, conjugateBy h Q, mem_famMinus_of_lt' hFam hup hconj hP hmin hh ?_
        (conjugateBy_le_of_mem (hQ.1.trans hNH) hh) (isPGroup_conjugateBy hQ.2.1 h), ?_⟩
      · refine lt_of_le_of_ne (conjugateBy_mono hQ.2.2.le) fun he => ?_
        have := Subgroup.card_lt_of_lt hQ.2.2
        rw [← card_conjugateBy h Q, ← he, card_conjugateBy] at this
        exact lt_irrefl _ this
      · have := (MulAction.forall_mem_conjugateBy_smul_smul_eq_iff (s := h⁻¹ • s) (P := Q) h).mpr hfixQ
        simpa using this
    · rw [qmap_omk]
      exact omk_eq_iff.mpr ⟨h⁻¹, inv_mem hh, rfl⟩

end Piece

/-! ### The induction -/

section Main

variable [Finite G] {p : ℕ} [Fact p.Prime] {N₀ : ℕ} (hb : C.Bounded N₀) (h0 : IsEmpty (C.S 0))

lemma oExact_empty (H : Subgroup G) (Y : ∀ n, Set (C.S n)) : C.OExact H (C.famIn Y ∅) := by
  intro m z hz _
  have hz0 : z = 0 := by
    rw [mem_supported] at hz
    ext q
    by_contra hq
    obtain ⟨s, hs, -⟩ := hz (Finsupp.mem_support_iff.mpr hq)
    exact (hs.2.elim fun _ h => h.1.elim)
  exact ⟨0, zero_mem _, by rw [map_zero, hz0]⟩

include hb h0 in
/-- **[OS02, Prop. 5.6], relative form.** -/
theorem oExact_famIn : ∀ n (H K : Subgroup G) (Y : ∀ n, Set (C.S n)),
    Nat.card H - Nat.card K = n → K ≤ H → (∀ h ∈ H, conjugateBy h K = K) → IsPGroup p K →
    (∀ k ∈ K, ∀ m (s : C.S m), s ∈ Y m → k • s = s) → C.FInv H Y → FamClosed C.d Y →
    (∀ Q : Subgroup G, K ≤ Q → Q ≤ H → IsPGroup p Q → C.FExact (C.fixIn Y Q)) →
    ∀ Fam : Set (Subgroup G), (∀ P ∈ Fam, K ≤ P ∧ P ≤ H ∧ IsPGroup p P) →
    (∀ P ∈ Fam, ∀ Q, P ≤ Q → Q ≤ H → IsPGroup p Q → Q ∈ Fam) →
    (∀ P ∈ Fam, ∀ h ∈ H, conjugateBy h P ∈ Fam) → C.OExact H (C.famIn Y Fam) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ihn =>
  intro H K Y hn hKH hKn hKp hKY hinv hcl hfixex
  suffices key : ∀ k (Fam : Set (Subgroup G)), Fam.ncard = k →
      (∀ P ∈ Fam, K ≤ P ∧ P ≤ H ∧ IsPGroup p P) →
      (∀ P ∈ Fam, ∀ Q, P ≤ Q → Q ≤ H → IsPGroup p Q → Q ∈ Fam) →
      (∀ P ∈ Fam, ∀ h ∈ H, conjugateBy h P ∈ Fam) → C.OExact H (C.famIn Y Fam) from
    fun Fam h1 h2 h3 => key _ Fam rfl h1 h2 h3
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ihk =>
  intro Fam hk hFam hup hconj
  rcases Fam.eq_empty_or_nonempty with rfl | hne
  · exact oExact_empty H Y
  obtain ⟨P, hP, hmin⟩ := Set.exists_min_image Fam (fun Q => Nat.card Q) Fam.toFinite hne
  obtain ⟨hKP, hPH, hPp⟩ := hFam P hP
  -- the smaller family
  have hsub₀ : famMinus H Fam P ⊆ Fam := fun Q hQ => hQ.1
  have hlt : (famMinus H Fam P).ncard < k := by
    rw [← hk]
    refine Set.ncard_lt_ncard (ssubset_iff_subset_ne.mpr ⟨hsub₀, fun he => ?_⟩) Fam.toFinite
    have : P ∈ famMinus H Fam P := by rw [he]; exact hP
    exact this.2 1 (one_mem H) (conjugateBy_one P).symm
  have hup₀ : ∀ P₀ ∈ famMinus H Fam P, ∀ Q, P₀ ≤ Q → Q ≤ H → IsPGroup p Q →
      Q ∈ famMinus H Fam P := by
    intro P₀ hP₀ Q hle hQH hQ
    refine ⟨hup P₀ hP₀.1 Q hle hQH hQ, fun h hh he => hP₀.2 h hh ?_⟩
    have hc : Nat.card Q ≤ Nat.card P₀ := by
      rw [he, card_conjugateBy]; exact hmin P₀ hP₀.1
    rw [← he]
    exact Subgroup.eq_of_le_of_card_ge hle hc
  have IH0 : C.OExact H (C.famIn Y (famMinus H Fam P)) :=
    ihk _ hlt _ rfl (fun Q hQ => hFam Q hQ.1) hup₀ (famMinus_conj hconj)
  -- the piece over `N_H(P)`
  have hNH : nz H P ≤ H := inf_le_left
  have hinvN : C.FInv (nz H P) Y := fun h hh => hinv h (hNH hh)
  have hnorm : ∀ h ∈ nz H P, ∀ x ∈ P, h⁻¹ * x * h ∈ P := fun h hh x hx => by
    have := (Subgroup.mem_normalizer_iff.mp (inv_mem hh.2) x).mp hx
    simpa using this
  have hinvP : C.FInv (nz H P) (C.fixIn Y P) := fInv_fixIn hinvN hnorm
  have hclP : FamClosed C.d (C.fixIn Y P) := famClosed_fixIn hcl P
  have hEx1 : C.OExact (nz H P) (C.fixIn Y P) :=
    oExact_of_fExact hb h0 _ hinvP hclP (hfixex P hKP hPH hPp)
  have hEx2 : C.OExact (nz H P) (C.famIn (C.fixIn Y P) (famUp p (nz H P) P)) := by
    by_cases hPK : P = K
    · subst hPK
      have hN : nz H P = H :=
        inf_eq_left.mpr fun h hh => mem_normalizer_of_conjugateBy_eq (hKn h hh)
      have hY : C.fixIn Y P = Y := by
        funext m; ext s
        exact ⟨fun h => h.1, fun h => ⟨h, fun x hx => hKY x hx m s h⟩⟩
      have hF : famUp p (nz H P) P = famMinus H Fam P := by
        rw [hN]
        ext Q
        constructor
        · rintro ⟨hQH, hQ, hPQ⟩
          refine ⟨hup P hP Q hPQ.le hQH hQ, fun h hh he => ?_⟩
          rw [he, hKn h hh] at hPQ
          exact lt_irrefl _ hPQ
        · rintro ⟨hQF, hQne⟩
          obtain ⟨hPQ, hQH, hQ⟩ := hFam Q hQF
          exact ⟨hQH, hQ, lt_of_le_of_ne hPQ fun he =>
            hQne 1 (one_mem H) (by rw [conjugateBy_one, he])⟩
      rw [hF, hY, hN]
      exact IH0
    · have hKP' : K < P := lt_of_le_of_ne hKP (Ne.symm hPK)
      have hPN : P ≤ nz H P := le_inf hPH Subgroup.le_normalizer
      have hmeas : Nat.card (nz H P) - Nat.card P < n := by
        have h1 := Subgroup.card_le_of_le hNH
        have h2 := Subgroup.card_lt_of_lt hKP'
        have h3 := Subgroup.card_le_of_le hPN
        have h4 := Subgroup.card_le_of_le hKH
        omega
      refine ihn _ hmeas (nz H P) P (C.fixIn Y P) rfl hPN
        (fun h hh => conjugateBy_eq_of_mem_normalizer hh.2) hPp (fun x hx m s hs => hs.2 x hx)
        hinvP hclP (fun Q hPQ hQN hQ => ?_) (famUp p (nz H P) P)
        (fun Q hQ => ⟨hQ.2.2.le, hQ.1, hQ.2.1⟩)
        (fun Q hQ Q' hQQ' hQ'N hQ' => ⟨hQ'N, hQ', lt_of_lt_of_le hQ.2.2 hQQ'⟩) famUp_conj
      have : C.fixIn (C.fixIn Y P) Q = C.fixIn Y Q := by
        funext m; ext s
        exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, fun x hx => h.2 x (hPQ hx)⟩, h.2⟩⟩
      rw [this]
      exact hfixex Q (hKP.trans hPQ) (hQN.trans hNH) hQ
  have hdd : ∀ (L : Subgroup G) n x, C.orbitD L n (C.orbitD L (n + 1) x) = 0 :=
    fun L n x => (C.orbitComplex L).dd n x
  have hq0 : ∀ L : Subgroup G, IsEmpty (OrbitQ L (C.S 0)) := fun L => ⟨fun q => h0.false q.out⟩
  have hrelN : ∀ m, RelExactAt (C.orbitD (nz H P)) (C.oFam (nz H P) (C.fixIn Y P))
      (C.oFam (nz H P) (C.famIn (C.fixIn Y P) (famUp p (nz H P) P))) m := fun m =>
    relExactAt_of_exactAt (hdd _) (hq0 _) (fun n => image_mono fun s
      (hs : s ∈ C.famIn (C.fixIn Y P) (famUp p (nz H P) P) n) => hs.1) (hEx1 m)
      (fun j _ => hEx2 j)
  intro m
  exact exactAt_of_relExactAt (hdd H)
    (fun n => image_mono fun s (hs : s ∈ C.famIn Y (famMinus H Fam P) n) =>
      (⟨hs.1, hs.2.elim fun Q hQ => ⟨Q, hQ.1.1, hQ.2⟩⟩ : s ∈ C.famIn Y Fam n)) (IH0 m)
    (relExact_piece hinv hcl (fun Q hQ => ⟨(hFam Q hQ).2.1, (hFam Q hQ).2.2⟩) hup hconj hP
      (fun Q hQ => hmin Q hQ) m (hrelN m))

include hb h0 in
/-- **[OS02, Prop. 5.6], chain level.** If `C^Q` is exact for every `p`-subgroup `Q`, then for
every conjugation-invariant family `𝒫` of `p`-subgroups, `C^𝒫 / G` is exact. -/
theorem oExact_famIn_top (hfix : ∀ Q : Subgroup G, IsPGroup p Q → C.FixExact (Q : Set G))
    (Fam : Set (Subgroup G)) (hFam : ∀ P ∈ Fam, IsPGroup p P)
    (hconj : ∀ P ∈ Fam, ∀ g : G, conjugateBy g P ∈ Fam) :
    C.OExact ⊤ (C.famIn (fun _ => univ) Fam) := by
  set Up : Set (Subgroup G) := {Q | IsPGroup p Q ∧ ∃ P ∈ Fam, P ≤ Q}
  have hUp : C.famIn (fun _ => univ) Fam = C.famIn (fun _ => univ) Up := by
    funext m; ext s
    constructor
    · rintro ⟨-, P, hP, hfixP⟩; exact ⟨trivial, P, ⟨hFam P hP, P, hP, le_rfl⟩, hfixP⟩
    · rintro ⟨-, Q, ⟨-, P, hP, hPQ⟩, hfixQ⟩; exact ⟨trivial, P, hP, fun x hx => hfixQ x (hPQ hx)⟩
  rw [hUp]
  refine oExact_famIn hb h0 _ ⊤ ⊥ (fun _ => univ) rfl bot_le
    (fun h _ => by ext x; simp) IsPGroup.of_bot
    (fun k hk m s _ => by rw [(Subgroup.mem_bot).mp hk, one_smul])
    (fun _ _ _ _ _ => trivial) (fun n z _ => by rw [supported_univ]; exact Submodule.mem_top)
    (fun Q _ _ hQ => ?_) Up (fun Q hQ => ⟨bot_le, le_top, hQ.1⟩)
    (fun Q hQ Q' hQQ' _ hQ' => ⟨hQ', hQ.2.elim fun P hP => ⟨P, hP.1, hP.2.trans hQQ'⟩⟩)
    (fun Q hQ g _ => ⟨isPGroup_conjugateBy hQ.1 g, hQ.2.elim fun P hP =>
      ⟨conjugateBy g P, hconj P hP.1 g, conjugateBy_mono hP.2⟩⟩)
  have : C.fixIn (fun _ => univ) Q = C.FixOf (Q : Set G) := by
    funext m; ext s; exact ⟨fun h => h.2, fun h => ⟨trivial, h⟩⟩
  rw [FExact, this]
  exact hfix Q hQ

end Main

end CDCompact.Smith.PermComplex
