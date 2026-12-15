/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.ModelData
import CDCompact.FiniteSimpleGroups.Ree.Rep.Basic
import CDCompact.Shared.Data.Nat.Lemmas

/-!
# `autPrimeIndex`, `L₂` half

**`CDCompact.AutPrimeIndex.autPrimeIndexL2`**, the `L₂(q)`
conjunct of `autPrimeIndexL2Sz`.

Proof. `C_G(L) = 1` embeds `G'` into `Aut(L) ≅ PΓL₂(q)` (vendored `semilinearEquivAut`), `L` going
to the canonical `PSL₂` layer `P`; let `H` be the image, `[H : P] = r` prime.
* If `H` lies in the `PGL₂` layer, then `r ≤ [PGL₂ : PSL₂] ≤ 2`, so `r = 2`, `p` odd and
  `H = PGL₂(q)`.
* Otherwise `H` maps onto the subgroup of order `r` of `Aut 𝔽_q`, which is `⟨σ⟩`,
  `σ = x ↦ x^{p^{k/r}}`; in particular `r ∣ k`, so `r` is odd when `p` is (`q ≡ ±3 (8)` forces
  `k` odd). Write `h = w · σ ∈ H` with `w` in the `PGL₂` layer. Modulo `P`, `w` has order `≤ 2` and
  commutes with `σ` (`[PGL₂ : PSL₂] ≤ 2`), `h^r ≡ σ^r = 1`, so `w^r ≡ 1` and `w ∈ P` (`r` odd, or
  `P = PGL₂` for `p = 2`). Hence `σ ∈ H`, `H = PSL₂(q) ⋊ ⟨σ⟩` (orders), and the data of
  `modelData` transport to `G'`.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open CFSG.GorensteinWalter CFSG.ComponentClassification.CatalogueSchreierLinearTwo
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open PSL2 RankOne


theorem odd_k_of_mod_eight {p k : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hq : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) :
    Odd k := by
  by_contra hk
  obtain ⟨m, rfl⟩ := Nat.not_odd_iff_even.mp hk
  have hpo : p % 2 = 1 := hp.eq_two_or_odd.resolve_left hp2
  have : (p ^ m) % 2 = 1 := by simp [Nat.pow_mod, hpo]
  have h8 := Nat.sq_mod_eight_of_mod_two_eq_one this
  rw [← pow_mul, mul_two] at h8
  omega

section Embed

variable {G : Type} [Group G] {L : Subgroup G} [L.Normal] {K : Type} [Field K] [Finite K]

/-- `G' → Aut(L) ≅ Aut(PSL₂(K)) ≅ PΓL₂(K)`. -/
def phi (G' : Subgroup G) (e : L ≃* PSL(2, K)) : G' →* PGammaL2 K :=
  (semilinearEquivAut K).symm.toMonoidHom.comp
    ((MulAut.congr e).toMonoidHom.comp ((MulAut.conjNormal (H := L)).comp G'.subtype))

theorem semilinearEquivAut_phi (G' : Subgroup G) (e : L ≃* PSL(2, K)) (g : G') :
    semilinearEquivAut K (phi G' e g) = MulAut.congr e (MulAut.conjNormal (H := L) (g : G)) :=
  (semilinearEquivAut K).apply_symm_apply _

theorem phi_injective (G' : Subgroup G) (e : L ≃* PSL(2, K))
    (hC : Subgroup.centralizer (L : Set G) = ⊥) : Function.Injective (phi G' e) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro g hg
  rw [MonoidHom.mem_ker] at hg
  have h0 : MulAut.congr e (MulAut.conjNormal (H := L) (g : G)) = 1 := by
    rw [← semilinearEquivAut_phi, hg, map_one]
  have h1 : MulAut.conjNormal (H := L) (g : G) = 1 :=
    (MulAut.congr e).injective (h0.trans (map_one _).symm)
  have hgC : (g : G) ∈ Subgroup.centralizer (L : Set G) := by
    rw [Subgroup.mem_centralizer_iff]
    intro l hl
    have := congrArg (fun f : MulAut L => ((f ⟨l, hl⟩ : L) : G)) h1
    simp only [MulAut.conjNormal_apply, MulAut.one_apply] at this
    rw [mul_inv_eq_iff_eq_mul] at this
    exact this.symm
  rw [hC, Subgroup.mem_bot] at hgC
  rw [Subgroup.mem_bot]
  exact Subtype.ext hgC

theorem phi_of_mem (G' : Subgroup G) (e : L ≃* PSL(2, K)) (l : L) (hl : (l : G) ∈ G') :
    phi G' e ⟨l, hl⟩ = SemidirectProduct.inl (toPGL (e l)) := by
  apply (semilinearEquivAut K).injective
  rw [semilinearEquivAut_phi]
  show _ = semilinearAction K _
  rw [semilinearAction_inl, pglAction_toPGL]
  ext y
  have h : (MulAut.conjNormal (H := L) (l : G)) (e.symm y) = l * e.symm y * l⁻¹ :=
    Subtype.ext (by simp [MulAut.conjNormal_apply])
  change e ((MulAut.conjNormal (H := L) (l : G)) (e.symm y)) = e l * y * (e l)⁻¹
  rw [h, map_mul, map_mul, map_inv, MulEquiv.apply_symm_apply]

end Embed

/-! ### The model embedding -/

section Iota

variable {K : Type} [Field K] [Fintype K] [DecidableEq K] (Z : Subgroup (K ≃+* K))

/-- `PSL₂(K) ⋊ Z → PΓL₂(K)`. -/
def iota : Mdl Z →* PGammaL2 K :=
  SemidirectProduct.lift ((SemidirectProduct.inl).comp toPGL)
    ((SemidirectProduct.inr).comp Z.subtype) (by
      intro z
      refine MonoidHom.ext fun x => ?_
      simp only [MonoidHom.coe_comp, Function.comp_apply, MulEquiv.coe_toMonoidHom,
        MulAut.conj_apply, Subgroup.coe_subtype]
      rw [← map_inv, ← SemidirectProduct.inl_aut]
      exact congrArg SemidirectProduct.inl (psl2FieldAut_toPGL (z : K ≃+* K) x))

theorem iota_apply (g : Mdl Z) :
    iota Z g = SemidirectProduct.inl (toPGL g.left) * SemidirectProduct.inr (g.right : K ≃+* K) := by
  conv_lhs => rw [← SemidirectProduct.inl_left_mul_inr_right g]
  rw [map_mul]
  simp [iota]

theorem iota_injective : Function.Injective (iota Z) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro g hg
  rw [MonoidHom.mem_ker, iota_apply, ← SemidirectProduct.mk_eq_inl_mul_inr] at hg
  have hl := congrArg SemidirectProduct.left hg
  have hr := congrArg SemidirectProduct.right hg
  simp only [SemidirectProduct.one_left, SemidirectProduct.one_right] at hl hr
  rw [Subgroup.mem_bot]
  exact SemidirectProduct.ext (toPGL_injective (hl.trans (map_one _).symm)) (Subtype.ext hr)

theorem card_Mdl : Nat.card (Mdl Z) = Nat.card PSL(2, K) * Nat.card Z := by
  rw [← Nat.card_prod]; exact Nat.card_congr SemidirectProduct.equivProd

end Iota

end CDCompact.AutPrimeIndex

end
