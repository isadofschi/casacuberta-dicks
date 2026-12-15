/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma61P5Members
import CDCompact.OS.S6.NerveConn
import CDCompact.OS.S5.Prop511
import CDCompact.OS.S5.Prop514
import CDCompact.OS.S5.Cor57Acyclic

/-!
# [OS02, Lemma 6.1], Case 2 (`p ≥ 5`)

`Δ(F_{>1})/G` is connected with `H₁ = 0` by [OS02, Prop. 5.11] (`OS5.P511.osProp511Chain`):
condition
(1a) holds for all even order maximal members (`cond1a`); the only odd order maximal members
are the conjugates of `B` (when `|B|` is odd), and condition (2) holds since every nontrivial
subgroup of `B` lying in an even order maximal member is a `p'`-group, hence conjugate into
`T`. The primewise hypothesis of 5.11 is [OS02, Cor. 5.7] under `𝒰` (`OS5.osCor57AcyclicPerm`).

With `F₀` = maximal members together with members in two distinct maximal members, the link
`Lk_{(F₀)_{>1}}(B)` is disconnected: its members are `p'`-groups, each in a unique conjugate of
`T`, and `T`, `sTs⁻¹` (`1 ≠ s ∈ S`) lie in different components. [OS02, Prop. 5.14]
(`osProp514Perm`) concludes.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_eq_of_conjugateBy_le conjugateBy_eq_of_mem_normalizer conjugateBy_inv_conjugateBy conjugateBy_lt_conjugateBy conjugateBy_mono conjugateBy_one mem_normalizer_of_conjugateBy_eq)
open scoped MatrixGroups
open TauCeti CDCompact.OS5

namespace CDCompact.RankOne

variable {G : Type} [Group G] [Finite G] {p k : ℕ} [Fact p.Prime] {pgl : Bool}

/-- **[OS02, Lemma 6.1], Case 2** (`p ≥ 5`). -/
theorem lemma61_p5 (D : L2Data G p k pgl) (hp5 : 5 ≤ p) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hyp : ∀ H ∈ F, ¬ Group.IsSolvable H → ∀ j, 1 ≤ j → j < k →
      IsEmpty (H ≃* PSL(2, GaloisField p j)) ∧ IsEmpty (H ≃* PGL2 (GaloisField p j)))
    (hSLV : pgl = false → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → F ≠ SLV G) :
    ¬ OSChain.InUPerm G F := by
  intro hU
  have hFin : Finite (Subgroup G) := Subgroup.instFinite
  have hpr : p.Prime := Fact.out
  have hBmax := B_maximal D hp5 hF
  have hBF : D.B ∈ F := hBmax.1
  have hNF : D.N ∈ F := mem_of_solvable hF _ D.N_solvable
  have hTF : D.T ∈ F := hF.le_mem _ hBF _ D.T_le_B
  have hq5 : 5 ≤ p ^ k := by
    have h1 : p ^ 1 ≤ p ^ k :=
      Nat.pow_le_pow_right hpr.pos (Nat.one_le_iff_ne_zero.mpr (L2Data.k_ne_zero D))
    rw [pow_one] at h1; omega
  have hδ2 : l2Delta (p ^ k) pgl ≤ 2 := by
    unfold l2Delta; split
    · norm_num
    · exact Nat.le_of_dvd (by norm_num) (Nat.gcd_dvd_left _ _)
  have hδ1 := l2Delta_pos (p ^ k) pgl
  have hT2 : 2 ≤ Nat.card D.T := by
    have h := D.card_T
    generalize l2Delta (p ^ k) pgl = d at *
    generalize p ^ k = q at *
    interval_cases d <;> omega
  have hTne : D.T ≠ ⊥ := fun h => by
    rw [h, Subgroup.card_bot] at hT2; omega
  have hcB := L2Data.card_B_eq D
  have hTB : D.T < D.B := lt_of_le_of_ne D.T_le_B fun h => by
    rw [← h, D.card_S] at hcB
    have : 0 < Nat.card D.T := Nat.card_pos
    have h2 : p ^ k * Nat.card D.T = 1 * Nat.card D.T := by rw [← hcB, one_mul]
    have := Nat.eq_of_mul_eq_mul_right this h2
    omega
  have hNB : ¬ D.N ≤ D.B := by
    intro h
    have : D.N = D.T := by rw [← D.B_inf_N, inf_eq_right.mpr h]
    have hc := L2Data.card_N_eq D
    rw [this] at hc
    omega
  obtain ⟨MN, hNMN, hMN⟩ := (Set.toFinite F).exists_le_maximal hNF
  have hMNB : D.B ≠ MN := fun h => hNB (h ▸ hNMN)
  have hMNev : Even (Nat.card MN) := by
    have := Subgroup.card_dvd_of_le hNMN
    rw [L2Data.card_N_eq D] at this
    exact even_iff_two_dvd.mpr ((Dvd.intro _ rfl).trans this)
  have hTMN : D.T ≤ MN := D.T_le_N.trans hNMN
  -- members in two distinct maximal members are `p'`-groups
  have hcop : ∀ H : Subgroup G, ∀ M₁ M₂ : Subgroup G, Maximal (· ∈ F) M₁ →
      Maximal (· ∈ F) M₂ → M₁ ≠ M₂ → H ≤ M₁ → H ≤ M₂ → Nat.Coprime (Nat.card H) p := by
    intro H M₁ M₂ h1 h2 hne hle1 hle2
    refine Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hpr).mpr fun hp => hne ?_)
    obtain ⟨g₁, rfl⟩ := maximal_dvd D hp5 hF hyp h1 (hp.trans (Subgroup.card_dvd_of_le hle1))
    obtain ⟨g₂, rfl⟩ := maximal_dvd D hp5 hF hyp h2 (hp.trans (Subgroup.card_dvd_of_le hle2))
    exact D.borel_unique H hp g₁ g₂ hle1 hle2
  -- the family `F_{>1}`
  have hP : IsConjClosed (famAbove F ⊥) := fun H hH g =>
    ⟨hF.conj_mem H hH.1 g,
      bot_lt_iff_ne_bot.mpr (Subgroup.conjugateBy_ne_bot (g := g) hH.2.ne')⟩
  -- `Δ(F_{>1})/G` is connected with `H₁ = 0`: [OS02, Prop. 5.11]
  have hprime : ∀ ℓ : ℕ, ℓ.Prime → ℓ ∣ Nat.card G → ∀ hQ : IsConjClosed (famDiv F ℓ),
      NerveOrbitConnH1 (famDiv F ℓ) hQ := by
    intro ℓ hℓ hdvd hQ m _
    have := OS5.osCor57AcyclicPerm G F hF hU ℓ 1 hℓ (by rwa [pow_one])
    rw [pow_one] at this
    exact this hQ m
  have h1a : ∀ M : Subgroup G, Maximal (· ∈ F) M → Even (Nat.card M) →
      ∀ x ∈ M, (orderOf x).Prime → Odd (orderOf x) →
        Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G))) ∨
        ∃ y ∈ M, (orderOf y).Prime ∧ Odd (orderOf y) ∧
          Even (Nat.card ↥(Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G) ⊓
            Subgroup.normalizer ((Subgroup.zpowers y : Subgroup G) : Set G))) ∧
          Even (Nat.card ↥(M ⊓ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup G) : Set G))) :=
    fun M hM hev x hx hpx hox => Or.inl (cond1a D hp5 hF hyp hSLV hM hev hx hpx hox)
  have hEven := card_G_even D hp5 hF hyp
  have hconn : NerveOrbitConnH1 (famAbove F ⊥) hP := by
    by_cases hBodd : Odd (Nat.card D.B)
    · refine OS5.P511.osProp511Chain G F hEven hF hprime h1a 1 (fun _ => D.B) (fun _ => ⟨hBmax, hBodd⟩)
        (fun i j _ _ => Subsingleton.elim i j) (fun M hM hodd => ?_) hP (fun i => ?_)
      · obtain ⟨g, hg⟩ := odd_maximal D hp5 hF hyp hSLV hM hodd
        exact ⟨0, g, hg.symm⟩
      · refine nerveOrbitImageConnected_of _ hP _ (v₀ := D.T) ⟨hTF, bot_lt_iff_ne_bot.mpr hTne⟩
          ⟨⟨D.T_le_B, Or.inl ⟨MN, hMN, hMNev, hTMN⟩⟩, bot_lt_iff_ne_bot.mpr hTne⟩ ?_
        rintro v ⟨hvF, hv1⟩ ⟨⟨hvB, hvM⟩, -⟩
        obtain ⟨M', hM', hev', hvM'⟩ : ∃ M' : Subgroup G, Maximal (· ∈ F) M' ∧
            Even (Nat.card M') ∧ v ≤ M' := by
          rcases hvM with h | ⟨j, hj, -⟩
          · exact h
          · exact absurd (show (j : ℕ) < i from hj) (by have := i.isLt; omega)
        have hcv : Nat.Coprime (Nat.card v) p := by
          refine Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hpr).mpr fun hp => ?_)
          obtain ⟨g, rfl⟩ := maximal_dvd D hp5 hF hyp hM'
            (hp.trans (Subgroup.card_dvd_of_le hvM'))
          have := D.borel_unique v hp g 1 hvM' (by show v ≤ conjugateBy 1 D.B; rw [conjugateBy_one]; exact hvB)
          have e2 : conjugateBy g D.B = D.B := this.trans (conjugateBy_one D.B)
          rw [e2] at hev'
          exact (Nat.not_even_iff_odd.mpr hBodd) hev'
        obtain ⟨g, hvg, -⟩ := D.torus_unique v hv1.ne' hvB hcv
        have hle : conjugateBy g⁻¹ v ≤ D.T := by
          have := conjugateBy_mono (g := g⁻¹) hvg
          rwa [conjugateBy_inv_conjugateBy] at this
        refine ⟨g⁻¹, ⟨⟨hle.trans D.T_le_B, Or.inl ⟨MN, hMN, hMNev, hle.trans hTMN⟩⟩,
          bot_lt_iff_ne_bot.mpr (Subgroup.conjugateBy_ne_bot (g := g⁻¹) hv1.ne')⟩, hle⟩
    · refine OS5.P511.osProp511Chain G F hEven hF hprime h1a 0 Fin.elim0 (fun i => i.elim0) (fun i => i.elim0)
        (fun M hM hodd => ?_) hP (fun i => i.elim0)
      obtain ⟨g, rfl⟩ := odd_maximal D hp5 hF hyp hSLV hM hodd
      rw [card_conjugateBy] at hodd
      exact absurd hodd hBodd
  -- the family `F₀` and [OS02, Prop. 5.14]
  set F₀ : Set (Subgroup G) := {H | Maximal (· ∈ F) H ∨ (H ∈ F ∧ ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧
    Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧ H ≤ M₁ ∧ H ≤ M₂)} with hF₀
  have hF₀conj : IsConjClosed F₀ := by
    rintro H (hmax | ⟨hHF, M₁, M₂, h1, h2, hne, hle1, hle2⟩) g
    · exact Or.inl (maximal_cj hF hmax g)
    · refine Or.inr ⟨hF.conj_mem H hHF g, conjugateBy g M₁, conjugateBy g M₂, maximal_cj hF h1 g,
        maximal_cj hF h2 g, fun h => hne ?_, conjugateBy_mono hle1, conjugateBy_mono hle2⟩
      have := congrArg (conjugateBy g⁻¹) h
      rwa [conjugateBy_inv_conjugateBy, conjugateBy_inv_conjugateBy] at this
  have hF₀F : F₀ ⊆ F := by
    rintro H (hmax | ⟨hHF, -⟩)
    · exact hmax.1
    · exact hHF
  have hFc : OSChain.Fc F ⊆ F₀ := by
    rintro K ⟨hKF, hcrit⟩
    by_contra hK0
    apply hcrit
    refine osLemma31aChain G F (fun H H' H'' _ hH'' _ h2 => hF.le_mem H'' hH'' H' h2) K hKF ?_
    rintro ⟨𝓜, h𝓜, rfl⟩
    by_cases hem : 𝓜 = ∅
    · rw [hem, sInf_empty] at hKF
      exact hF.top_notMem hKF
    obtain ⟨M, hM⟩ := Set.nonempty_iff_ne_empty.mpr hem
    by_cases hall : ∀ M' ∈ 𝓜, M' = M
    · have : sInf 𝓜 = M := le_antisymm (sInf_le hM) (le_sInf fun M' h => (hall M' h).symm ▸ le_rfl)
      rw [this] at hK0
      exact hK0 (Or.inl (h𝓜 M hM))
    · push_neg at hall
      obtain ⟨M', hM', hne⟩ := hall
      exact hK0 (Or.inr ⟨hKF, M', M, h𝓜 M' hM', h𝓜 M hM, hne, sInf_le hM', sInf_le hM⟩)
  have hnonmax : ∀ H ∈ F₀, ¬ Maximal (· ∈ F) H →
      ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧ Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧ H ≤ M₁ ∧ H ≤ M₂ := by
    rintro H (hmax | ⟨-, h⟩) hn
    · exact absurd hmax hn
    · exact h
  -- the link of `B` is disconnected
  set L : Set (Subgroup G) := {H | H ∈ F₀ ∧ ⊥ < H ∧ H < D.B}
  have hL2 : ∀ H ∈ L, ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧ Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧
      H ≤ M₁ ∧ H ≤ M₂ := by
    rintro H ⟨hH0, -, hHB⟩
    refine hnonmax H hH0 fun hmax => hHB.ne ?_
    exact Maximal.eq_of_le hmax hBF hHB.le
  have hLtor : ∀ H ∈ L, ∃ g : G, H ≤ conjugateBy g D.T ∧
      ∀ g' : G, H ≤ conjugateBy g' D.T → conjugateBy g' D.T = conjugateBy g D.T := by
    intro H hH
    obtain ⟨M₁, M₂, h1, h2, hne, hle1, hle2⟩ := hL2 H hH
    exact D.torus_unique H hH.2.1.ne' hH.2.2.le (hcop H M₁ M₂ h1 h2 hne hle1 hle2)
  have hlink : ¬ NerveConnectedIn {H : Subgroup G | H ∈ F₀ ∧ ⊥ < H ∧ H < D.B} := by
    classical
    obtain ⟨⟨s, hsS⟩, hs1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp (show D.S ≠ ⊥ by
      intro h; have := D.card_S; rw [h, Subgroup.card_bot] at this; omega)
    have hs1' : s ≠ 1 := fun h => hs1 (Subtype.ext h)
    have hsB : s ∈ D.B := D.S_le_B hsS
    have hcjB : conjugateBy s D.B = D.B := conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer hsB)
    refine not_nerveConnectedIn_of_split L (· ≤ D.T) ?_ (a := D.T) (b := conjugateBy s D.T) ?_ ?_ le_rfl ?_
    · intro a ha b hb hab
      refine ⟨fun haT => ?_, fun hbT => hab.le.trans hbT⟩
      obtain ⟨g, hbg, -⟩ := hLtor b hb
      obtain ⟨g₀, -, hu⟩ := hLtor a ha
      have e1 := hu 1 (by show a ≤ conjugateBy 1 D.T; rw [conjugateBy_one]; exact haT)
      have e2 := hu g (hab.le.trans hbg)
      have e3 : conjugateBy g D.T = D.T := e2.trans (e1.symm.trans (conjugateBy_one D.T))
      rw [e3] at hbg
      exact hbg
    · exact ⟨Or.inr ⟨hTF, D.B, MN, hBmax, hMN, hMNB, D.T_le_B, hTMN⟩,
        bot_lt_iff_ne_bot.mpr hTne, hTB⟩
    · refine ⟨Or.inr ⟨hF.conj_mem _ hTF s, D.B, conjugateBy s MN, hBmax, maximal_cj hF hMN s,
        fun h => hNB ?_, ?_, conjugateBy_mono hTMN⟩,
          bot_lt_iff_ne_bot.mpr (Subgroup.conjugateBy_ne_bot (g := s) hTne),
        ?_⟩
      · have h' : conjugateBy s D.N ≤ D.B := h ▸ conjugateBy_mono hNMN
        have := conjugateBy_mono (g := s⁻¹) h'
        rwa [conjugateBy_inv_conjugateBy, ← hcjB, conjugateBy_inv_conjugateBy] at this
      · rw [← hcjB]; exact conjugateBy_mono D.T_le_B
      · rw [← hcjB]; exact conjugateBy_lt_conjugateBy hTB
    · intro h
      have heq := conjugateBy_eq_of_conjugateBy_le h
      have hsN : s ∈ D.N := D.normalizer_T ▸ mem_normalizer_of_conjugateBy_eq heq
      have hsT : s ∈ D.T := D.B_inf_N ▸ ⟨hsB, hsN⟩
      have : s ∈ D.S ⊓ D.T := ⟨hsS, hsT⟩
      rw [D.S_inf_T] at this
      exact hs1' (Subgroup.mem_bot.mp this)
  exact osProp514Perm G F F₀ hF hF₀conj hFc hF₀F hnonmax hP hconn ⟨D.B, hBmax, hlink⟩ hU

end CDCompact.RankOne
