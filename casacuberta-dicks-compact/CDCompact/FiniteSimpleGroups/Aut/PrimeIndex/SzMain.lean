/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzModelData
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzTransport
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.L2Assembly
import CDCompact.FiniteSimpleGroups.Aut.OuterL2Sz.Main

/-!
# `autPrimeIndex`, `Sz` half, and the full `autPrimeIndexL2Sz`

**`autPrimeIndexSz`**, **`autPrimeIndexL2Sz`** and **`RankOne.autAlmostSimpleL2Sz`**.

Proof. `C_G(L) = 1` embeds `G'` into `Aut(Sz(q))` (`psi`), `L` onto the inner automorphisms; let
`H` be the image. Field automorphisms are outer (`szFa_outer`), so `Aut 𝔽_q` (order `2n+1`)
embeds into `Out(Sz(q))`, which is cyclic of order dividing `2n+1`
(`OuterL2Sz.outer_suzuki_isCyclic_card_dvd`): `Out = Gal`. The image of `H` in `Out` has prime
order `r`, so `r ∣ 2n+1` and it is the image of `⟨σ⟩`, `σ = x ↦ x^{2^{(2n+1)/r}}`; hence
`szFa σ ∈ H`, and `H = Inn ⋊ ⟨szFa σ⟩ ≅ Sz(q) ⋊ ⟨σ⟩` (`iotaSz`, orders). The model data
`szModelData` transport to `G'`.
-/

open TauCeti TauCeti.Suzuki
open CFSG.ComponentClassification.OuterAutomorphisms
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open CDCompact.Suzuki RankOne Gen

section Embed

variable {Gp : Type} [Group Gp] {L : Subgroup Gp} [L.Normal] {n : ℕ}

/-- `G' → Aut(L) ≅ Aut(Sz(q))`. -/
def psi (G' : Subgroup Gp) (e : L ≃* G n) : G' →* MulAut (G n) :=
  (MulAut.congr e).toMonoidHom.comp ((MulAut.conjNormal (H := L)).comp G'.subtype)

theorem psi_injective (G' : Subgroup Gp) (e : L ≃* G n)
    (hC : Subgroup.centralizer (L : Set Gp) = ⊥) : Function.Injective (psi G' e) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro g hg
  rw [MonoidHom.mem_ker] at hg
  have h1 : MulAut.conjNormal (H := L) (g : Gp) = 1 :=
    (MulAut.congr e).injective (hg.trans (map_one _).symm)
  have hgC : (g : Gp) ∈ Subgroup.centralizer (L : Set Gp) := by
    rw [Subgroup.mem_centralizer_iff]
    intro l hl
    have := congrArg (fun f : MulAut L => ((f ⟨l, hl⟩ : L) : Gp)) h1
    simp only [MulAut.conjNormal_apply, MulAut.one_apply] at this
    rw [mul_inv_eq_iff_eq_mul] at this
    exact this.symm
  rw [hC, Subgroup.mem_bot] at hgC
  rw [Subgroup.mem_bot]
  exact Subtype.ext hgC

theorem psi_of_mem (G' : Subgroup Gp) (e : L ≃* G n) (l : L) (hl : (l : Gp) ∈ G') :
    psi G' e ⟨l, hl⟩ = MulAut.conj (e l) := by
  refine MulEquiv.ext fun y => ?_
  have h : (MulAut.conjNormal (H := L) (l : Gp)) (e.symm y) = l * e.symm y * l⁻¹ :=
    Subtype.ext (by simp [MulAut.conjNormal_apply])
  change e ((MulAut.conjNormal (H := L) (l : Gp)) (e.symm y)) = e l * y * (e l)⁻¹
  rw [h, map_mul, map_mul, map_inv, MulEquiv.apply_symm_apply]

end Embed

section Iota

variable {n : ℕ} [Fintype (GaloisField 2 (2 * n + 1))] [DecidableEq (GaloisField 2 (2 * n + 1))]
  {m : ℕ}

/-- `Sz(q) ⋊ ⟨σ⟩ → Aut(Sz(q))`. -/
def iotaSz : SzM n m →* MulAut (G n) :=
  SemidirectProduct.lift (MulAut.conj : G n →* MulAut (G n))
    ((szFa : (Fq n ≃+* Fq n) →* MulAut (G n)).comp (Subgroup.zpowers (sig n m)).subtype) (by
      intro z
      refine MonoidHom.ext fun x => ?_
      simp only [MonoidHom.coe_comp, Function.comp_apply, MulEquiv.coe_toMonoidHom,
        MulAut.conj_apply]
      ext y
      rw [MulAut.mul_apply, MulAut.mul_apply, MulAut.conj_apply, MulAut.conj_apply, map_mul,
        map_mul, map_inv, MulAut.apply_inv_self])

theorem iotaSz_apply (g : SzM n m) :
    iotaSz g = MulAut.conj g.left * szFa ((g.right : Subgroup.zpowers (sig n m)) : Fq n ≃+* Fq n) := by
  conv_lhs => rw [← SemidirectProduct.inl_left_mul_inr_right g]
  rw [map_mul]
  simp [iotaSz]

theorem conj_injective (hn : 1 ≤ n) : Function.Injective (MulAut.conj : G n →* MulAut (G n)) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro x hx
  rw [MonoidHom.mem_ker] at hx
  rw [Subgroup.mem_bot]
  apply eq_one_of_central hn
  intro y
  have := congrArg (fun f : MulAut (G n) => f y) hx
  simp only [MulAut.conj_apply, MulAut.one_apply] at this
  rw [mul_inv_eq_iff_eq_mul] at this
  exact this

theorem iotaSz_injective (hn : 1 ≤ n) : Function.Injective (iotaSz (n := n) (m := m)) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro g hg
  rw [MonoidHom.mem_ker, iotaSz_apply] at hg
  have hc : szFa ((g.right : Subgroup.zpowers (sig n m)) : Fq n ≃+* Fq n) =
      MulAut.conj g.left⁻¹ := by
    rw [map_inv]; exact eq_inv_of_mul_eq_one_right hg
  have hr := szFa_outer hn hc
  have hr' : g.right = 1 := Subtype.ext hr
  rw [hr', OneMemClass.coe_one, map_one, mul_one] at hg
  have hl : g.left = 1 := conj_injective hn (hg.trans (map_one _).symm)
  rw [Subgroup.mem_bot]
  exact SemidirectProduct.ext hl (by rw [hr']; rfl)

theorem iotaSz_inl (x : G n) : iotaSz (n := n) (m := m) (SemidirectProduct.inl x) =
    MulAut.conj x := by
  simp [iotaSz]

end Iota

/-- **`autPrimeIndex`, `Sz` half** (the `Sz` conjunct of `autPrimeIndexL2Sz`). -/
theorem autPrimeIndexSz :
    ∀ (G : Type) [Group G] [Finite G] (L : Subgroup G) [L.Normal],
      Subgroup.centralizer (L : Set G) = ⊥ →
      ∀ n : ℕ, 1 ≤ n → Nonempty (L ≃* TauCeti.suzukiGroup n) →
        ∀ G' : Subgroup G, L ≤ G' → (L.relIndex G').Prime →
          ∃ D : SzFieldAutData G' n, D.L = L.subgroupOf G' := by
  intro Gp _ _ L _ hC n hn hiso G' hLG' hprime
  classical
  let _ := Fintype.ofFinite (GaloisField 2 (2 * n + 1))
  have hk : 2 * n + 1 ≠ 0 := by omega
  obtain ⟨e⟩ := hiso
  set r := L.relIndex G' with hr_def
  set ψ := psi G' e
  have hψ : Function.Injective ψ := psi_injective G' e hC
  set H := ψ.range
  have hpos : 0 < Nat.card (G n) := Nat.card_pos
  have hcardG' : Nat.card G' = Nat.card (G n) * r := by
    have h := (L.subgroupOf G').card_mul_index
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hLG').toEquiv,
      Nat.card_congr e.toEquiv] at h
    exact h.symm
  have hcardH : Nat.card H = Nat.card G' :=
    (Nat.card_congr (MonoidHom.ofInjective hψ).toEquiv).symm
  have hInnH : inner (G n) ≤ H := by
    rintro _ ⟨x, rfl⟩
    refine ⟨⟨e.symm x, hLG' (e.symm x).2⟩, ?_⟩
    rw [psi_of_mem, MulEquiv.apply_symm_apply]
  have hcardInn : Nat.card (inner (G n)) = Nat.card (G n) :=
    (Nat.card_congr (MonoidHom.ofInjective (conj_injective hn)).toEquiv).symm
  set π := QuotientGroup.mk' (inner (G n))
  -- the image of `H` in `Out` has order `r`
  set f : H →* Outer (G n) := π.comp H.subtype
  have hker : f.ker = (inner (G n)).subgroupOf H := by
    ext x
    rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf]
    exact QuotientGroup.eq_one_iff _
  have hcardf : Nat.card H = Nat.card f.range * Nat.card f.ker := by
    rw [Subgroup.card_eq_card_quotient_mul_card_subgroup f.ker,
      Nat.card_congr (QuotientGroup.quotientKerEquivRange f).toEquiv]
  rw [hker, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hInnH).toEquiv, hcardInn, hcardH,
    hcardG'] at hcardf
  have hfr : Nat.card f.range = r := by
    have : Nat.card (G n) * r = Nat.card (G n) * Nat.card f.range := by rw [hcardf]; ring
    exact (Nat.eq_of_mul_eq_mul_left hpos this).symm
  -- `Gal` maps isomorphically onto `Out`
  set gq : (Fq n ≃+* Fq n) →* Outer (G n) := π.comp szFa
  have hgq : Function.Injective gq := by
    rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
    intro c hc
    rw [MonoidHom.mem_ker] at hc
    obtain ⟨x, hx⟩ := (QuotientGroup.eq_one_iff _).mp hc
    exact (Subgroup.mem_bot).mpr (szFa_outer hn hx.symm)
  obtain ⟨hcyc, hdvd⟩ := OuterL2Sz.outer_suzuki_isCyclic_card_dvd hn (MulEquiv.refl (G n))
  have hrk : r ∣ 2 * n + 1 :=
    hfr ▸ (Subgroup.card_subgroup_dvd_card f.range).trans hdvd
  set m := (2 * n + 1) / r
  set σ := sig n m
  have hσ : orderOf σ = r := orderOf_frobPow hprime hrk hk
  have hσH : szFa σ ∈ H := by
    have hz : Subgroup.zpowers (gq σ) = f.range := by
      rw [IsCyclic.subgroup_eq_iff_card_eq, Nat.card_zpowers, orderOf_injective gq hgq, hσ, hfr]
    obtain ⟨⟨k, hk⟩, hkσ⟩ : gq σ ∈ f.range := hz ▸ Subgroup.mem_zpowers _
    have hk' : k⁻¹ * szFa σ ∈ inner (G n) := (QuotientGroup.eq).mp hkσ
    have : szFa σ = k * (k⁻¹ * szFa σ) := by group
    rw [this]
    exact H.mul_mem hk (hInnH hk')
  -- `H = Inn ⋊ ⟨szFa σ⟩`
  have hle : (iotaSz (n := n) (m := m)).range ≤ H := by
    rintro _ ⟨g, rfl⟩
    rw [iotaSz_apply]
    refine H.mul_mem (hInnH ⟨g.left, rfl⟩) ?_
    obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp g.right.2
    rw [← hj, map_zpow]
    exact H.zpow_mem hσH j
  have hιH : (iotaSz (n := n) (m := m)).range = H := by
    refine Subgroup.eq_of_le_of_card_ge hle (le_of_eq ?_)
    rw [← Nat.card_congr (MonoidHom.ofInjective (iotaSz_injective (m := m) hn)).toEquiv, SemidirectProduct.card,
      Nat.card_zpowers, hσ, hcardH, hcardG']
  let Ψ : G' ≃* SzM n m := (MonoidHom.ofInjective hψ).trans
    ((MulEquiv.subgroupCongr hιH.symm).trans
      (MonoidHom.ofInjective (iotaSz_injective (m := m) hn)).symm)
  have hΨ : ∀ g, iotaSz (Ψ g) = ψ g := by
    intro g
    rw [← MonoidHom.ofInjective_apply (iotaSz_injective (m := m) hn)]
    simp only [Ψ, MulEquiv.trans_apply, MulEquiv.apply_symm_apply]
    rfl
  have hΨL : (L.subgroupOf G').map Ψ.toMonoidHom =
      (SemidirectProduct.inl : G n →* SzM n m).range := by
    apply Subgroup.eq_of_le_of_card_ge
    · rintro _ ⟨g, hg, rfl⟩
      have hg' : (g : Gp) ∈ L := Subgroup.mem_subgroupOf.mp hg
      refine ⟨e ⟨g, hg'⟩, iotaSz_injective (m := m) hn ?_⟩
      rw [MulEquiv.coe_toMonoidHom, hΨ, iotaSz_inl]
      exact (psi_of_mem G' e ⟨g, hg'⟩ g.2).symm
    · refine le_of_eq ?_
      rw [← Nat.card_congr (MonoidHom.ofInjective SemidirectProduct.inl_injective).toEquiv,
        Subgroup.card_map_of_injective Ψ.injective,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hLG').toEquiv, Nat.card_congr e.toEquiv]
  refine ⟨szMapEquiv (szModelData hn hprime hrk) Ψ.symm, ?_⟩
  rw [szMapEquiv_L]
  show Subgroup.map Ψ.symm.toMonoidHom
    (SemidirectProduct.inl : G n →* SzM n m).range = _
  ext x
  rw [Subgroup.mem_map_equiv, MulEquiv.symm_symm, ← hΨL, Subgroup.mem_map_equiv,
    MulEquiv.symm_apply_apply]

/-- **Prime-index overgroups of `L₂(q)` and of `Sz(q)`** (parts (ii)+(iii)
of `RankOne.autAlmostSimpleL2Sz`): `q` as in the docstring of `RankOne.autAlmostSimpleL2Sz`. -/
theorem autPrimeIndexL2Sz :
    ∀ (G : Type) [Group G] [Finite G] (L : Subgroup G) [L.Normal],
      Subgroup.centralizer (L : Set G) = ⊥ →
      (∀ (p k : ℕ) [Fact p.Prime], 4 ≤ p ^ k → Nonempty (L ≃* PSL(2, GaloisField p k)) →
        (p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) →
        ∀ G' : Subgroup G, L ≤ G' → (L.relIndex G').Prime →
          (p ≠ 2 ∧ Nonempty (G' ≃* PGL2 (GaloisField p k))) ∨
          ∃ D : L2FieldAutData G' p k, D.L = L.subgroupOf G') ∧
      (∀ n : ℕ, 1 ≤ n → Nonempty (L ≃* TauCeti.suzukiGroup n) →
        ∀ G' : Subgroup G, L ≤ G' → (L.relIndex G').Prime →
          ∃ D : SzFieldAutData G' n, D.L = L.subgroupOf G') :=
  fun G _ _ L _ hC => ⟨autPrimeIndexL2 G L hC, autPrimeIndexSz G L hC⟩

end CDCompact.AutPrimeIndex

namespace CDCompact.RankOne

/-- **Automorphisms of `Sz(q)`, extension form** ([Carter, 12.5.1], [Sz, Thm 11]; [OS02, proof of
Prop. 6.4]). Let `L ⊴ G` with `C_G(L) = 1`, so `G ↪ Aut(L)`. If `L ≅ L₂(p^k)` (`k ≥ 1`) or `L ≅
Sz(2^(2n+1))`, then `G/L ↪ Out(L)` is solvable. (The hypothesis on `L` is needed: without it the
clause is false, e.g. for `G = A₅ ≀ A₅`, `L = A₅⁵`; for arbitrary simple `L`
it would be Schreier's conjecture, a consequence of CFSG.) If moreover
`L ≅ L₂(q)` with `q = p^k ≥ 4` a power of `2` or `q ≡ ±3 (mod 8)` (so `Out(L) = C₂ × C_k` with `k`
odd, resp. `C_k`), or `L ≅ Sz(q)` (`Out(L) = C_{2n+1}`), then every `L ≤ G' ≤ G` with `[G' : L]`
prime is `PGL₂(q)` (`p` odd) or `L ⋊ A` with `A` field automorphisms of prime order.
Part (i) is `OuterL2Sz.outerSolvableL2Sz`, parts (ii)+(iii) `AutPrimeIndex.autPrimeIndexL2Sz`. -/
theorem autAlmostSimpleL2Sz :
    ∀ (G : Type) [Group G] [Finite G] (L : Subgroup G) [L.Normal],
      Subgroup.centralizer (L : Set G) = ⊥ →
      ((∃ p k : ℕ, 1 ≤ k ∧ IsPSL2 L p k) ∨ (∃ n : ℕ, IsSuzuki L n) →
        Group.IsSolvable (G ⧸ L)) ∧
      (∀ (p k : ℕ) [Fact p.Prime], 4 ≤ p ^ k → Nonempty (L ≃* PSL(2, GaloisField p k)) →
        (p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) →
        ∀ G' : Subgroup G, L ≤ G' → (L.relIndex G').Prime →
          (p ≠ 2 ∧ Nonempty (G' ≃* PGL2 (GaloisField p k))) ∨
          ∃ D : L2FieldAutData G' p k, D.L = L.subgroupOf G') ∧
      (∀ n : ℕ, 1 ≤ n → Nonempty (L ≃* TauCeti.suzukiGroup n) →
        ∀ G' : Subgroup G, L ≤ G' → (L.relIndex G').Prime →
          ∃ D : SzFieldAutData G' n, D.L = L.subgroupOf G') :=
  fun G _ _ L _ hc =>
    ⟨OuterL2Sz.outerSolvableL2Sz G L hc, AutPrimeIndex.autPrimeIndexL2Sz G L hc⟩

end CDCompact.RankOne

end
