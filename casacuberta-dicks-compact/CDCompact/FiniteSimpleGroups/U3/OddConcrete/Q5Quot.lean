/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q5Basic
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.L27
import CDCompact.FiniteSimpleGroups.U3.SU3.Model
import CFSG.Alternating.Multipliers.Carmichael

/-!
# `U₃(5)`: the maximal `A₇`

`Q = SU₃(5)/Z`. The Carmichael presentation of `A₇` (AxiomMath `isPresentation_carmichael`,
vendored) gives `ψ : A₇ →* Q` with `ψ (0 1 i+2) = [carm i]`, injective since `A₇` is simple.
`M = range ψ ≅ A₇` is maximal (`isCoatom_M`): its preimage `X̃` (order `3 · 2520`) is transitive
on the `126` isotropic points, so TOL applies (`N₁ = 5`, `N₂ ≤ 12`), and `|Q| = 126000`.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix CFSG.Open
open CFSG.Alternating.Multipliers CFSG.LieType.Multipliers CFSG.LocalAnalysis.ComponentInitial

namespace CDCompact.U3OddConcrete.Q5

/-- `SU₃(5)` (identity form). -/
abbrev SU5 : Type := SUid σ25 3

/-- `U₃(5) = SU₃(5)/Z`. -/
abbrev Q : Type := SU5 ⧸ Subgroup.center SU5

/-- The projection. -/
noncomputable abbrev mk : SU5 →* Q := QuotientGroup.mk' _

theorem mk_surjective : Function.Surjective mk := QuotientGroup.mk'_surjective _

/-! ### Scalars -/

/-- `ωᵏ · 1`. -/
def zMat (k : Fin 3) : Matrix (Fin 3) (Fin 3) K := Matrix.scalar (Fin 3) (omega ^ (k : ℕ))

theorem zMat_ok : ∀ k, (zMat k).det = 1 ∧ ((zMat k).map cj25)ᵀ * zMat k = 1 := by
  intro k; rw [Matrix.det_fin_three]; revert k; decide +kernel

/-- The central scalars. -/
noncomputable def zSU (k : Fin 3) : SU5 := toSU (zMat k) (zMat_ok k).1 (zMat_ok k).2

theorem zSU_mem_center (k : Fin 3) : zSU k ∈ Subgroup.center SU5 := by
  rw [Subgroup.mem_center_iff]
  intro x
  apply val_injective
  simp only [val_mul, zSU, toSU_val, zMat]
  exact (Matrix.scalar_commute _ (fun _ => Commute.all _ _) _).symm

theorem zMat_inj : ∀ k l, zMat k = zMat l → k = l := by decide +kernel

theorem three_le_card_center : 3 ≤ Nat.card (Subgroup.center SU5) := by
  have : Function.Injective fun k : Fin 3 => (⟨zSU k, zSU_mem_center k⟩ : Subgroup.center SU5) :=
    fun k l h => zMat_inj k l (by
      have := congrArg (fun x : Subgroup.center SU5 => (((x : SU5) : GL (Fin 3) K) :
        Matrix (Fin 3) (Fin 3) K)) h
      simpa [zSU] using this)
  simpa using Nat.card_le_card_of_injective _ this

theorem mk_zSU (k : Fin 3) : mk (zSU k) = 1 :=
  (QuotientGroup.eq_one_iff _).mpr (zSU_mem_center k)

/-! ### The Carmichael relations and `ψ : A₇ →* Q` -/

theorem carm_cube : ∀ i, carm i * carm i * carm i = 1 := by decide +kernel

theorem carm_sq : ∀ i j, i ≠ j → carm i * carm j * (carm i * carm j) = zMat (relsq i j) := by
  decide +kernel

theorem g_cube (i : Fin 5) : g i ^ 3 = 1 := by
  apply val_injective
  dsimp only
  rw [pow_three', val_mul, val_mul]
  exact carm_cube i

theorem g_sq (i j : Fin 5) (h : i ≠ j) : (g i * g j) ^ 2 = zSU (relsq i j) := by
  apply val_injective
  dsimp only
  rw [sq, val_mul, val_mul]
  exact carm_sq i j h

/-- The Carmichael generators of `A₇`. -/
abbrev ca : Fin 5 → alternatingGroup (Fin 7) := altThreeCycle (n := 5)

theorem hrel : ∀ r ∈ wordSet (carmichaelWords 5), FreeGroup.lift (fun i => mk (g i)) r = 1 :=
  lift_carmichaelWords_eq_one (fun i => by rw [← map_pow, g_cube, map_one])
    (fun i j h => by rw [← map_mul, ← map_pow, g_sq i j h, mk_zSU])

theorem hP : IsPresentation ca (wordSet (carmichaelWords 5)) := isPresentation_carmichael 5

/-- `A₇ ≅ ⟨x_i | x_i³, (x_i x_j)²⟩`. -/
noncomputable def presEquiv : alternatingGroup (Fin 7) ≃*
    FreeGroup (Fin 5) ⧸ Subgroup.normalClosure (wordSet (carmichaelWords 5)) :=
  (QuotientGroup.quotientKerEquivOfSurjective _ hP.lift_surjective).symm.trans
    (QuotientGroup.quotientMulEquivOfEq hP.ker_lift)

theorem presEquiv_ca (i : Fin 5) : presEquiv (ca i) = PresentedGroup.of i := by
  have h : (QuotientGroup.quotientKerEquivOfSurjective _ hP.lift_surjective)
      (QuotientGroup.mk (FreeGroup.of i)) = ca i := by
    show FreeGroup.lift ca (FreeGroup.of i) = ca i
    simp
  rw [presEquiv, MulEquiv.trans_apply, ← h, MulEquiv.symm_apply_apply]
  rfl

/-- `ψ : A₇ →* Q`. -/
noncomputable def ψ : alternatingGroup (Fin 7) →* Q :=
  (PresentedGroup.toGroup hrel).comp presEquiv.toMonoidHom

theorem ψ_ca (i : Fin 5) : ψ (ca i) = mk (g i) := by
  have h := presEquiv_ca i
  exact (congrArg (PresentedGroup.toGroup hrel) h).trans (PresentedGroup.toGroup.of hrel)

/-- Words in the Carmichael generators. -/
def wordPerm (w : List (Fin 5)) : alternatingGroup (Fin 7) := (w.map ca).prod

theorem ψ_wordPerm (w : List (Fin 5)) : ψ (wordPerm w) = mk (wordSU w) := by
  induction w with
  | nil => simp [wordPerm, wordSU]
  | cons a w ih =>
    simp only [wordPerm, wordSU, List.map_cons, List.prod_cons, map_mul] at ih ⊢
    rw [ih, ψ_ca]

theorem g01_ne : carm 0 * carm 1 ≠ carm 1 * carm 0 := by decide +kernel

instance : IsSimpleGroup (alternatingGroup (Fin 7)) :=
  alternatingGroup.isSimpleGroup (by simp)

theorem ψ_injective : Function.Injective ψ := by
  rw [← MonoidHom.ker_eq_bot_iff]
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal ψ.ker with h | h
  · exact h
  · exfalso
    have h0 : ca 0 ∈ ψ.ker := h ▸ Subgroup.mem_top _
    rw [MonoidHom.mem_ker, ψ_ca, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff,
      Subgroup.mem_center_iff] at h0
    apply g01_ne
    have := congrArg (fun x : SU5 => ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)) (h0 (g 1))
    simpa [val_mul, g] using this.symm

/-- The maximal `A₇`. -/
noncomputable def M : Subgroup Q := ψ.range

/-- **`M ≅ A₇`.** -/
noncomputable def M_equiv : M ≃* alternatingGroup (Fin 7) := (MonoidHom.ofInjective ψ_injective).symm

theorem card_M : Nat.card M = 2520 := by
  rw [Nat.card_congr M_equiv.toEquiv, nat_card_alternatingGroup, Nat.card_eq_fintype_card,
    Fintype.card_fin]
  decide

/-! ### `|Q|` -/

theorem SUid_eq : SUid σ25 3 = StatedSU 3 (5 ^ 1) F25 := SUid_eq_statedSU natCard_F25 3

/-- `SUid ≅ SUJ`. -/
noncomputable def suEquivJ : SU5 ≃* SU3.SUJ F25 5 1 :=
  (MulEquiv.subgroupCongr SUid_eq).trans (equivStatedSU natCard_F25 3).symm

/-- `Q ≅ PSUJ F25 5 1`. -/
noncomputable def qEquiv : Q ≃* SU3.PSUJ F25 5 1 :=
  QuotientGroup.congr _ _ suEquivJ (L27.map_center_eq suEquivJ)

theorem card_Q : Nat.card Q = 126000 := by
  have h := SU3.card_PSUJ natCard_F25 (by norm_num)
  rw [← Nat.card_congr qEquiv.toEquiv] at h
  norm_num at h
  omega

instance : IsSimpleGroup Q := by
  have := SU3.isSimpleGroup_PSUJ natCard_F25 (by norm_num : 5 ^ 1 ≠ 2)
  exact qEquiv.isSimpleGroup

theorem M_ne_top : M ≠ ⊤ := by
  intro h
  have := card_M
  rw [h, Subgroup.card_top, card_Q] at this
  omega

/-! ### The preimage `X̃` and TOL -/

/-- The preimage `3 · A₇`. -/
noncomputable def Xt : Subgroup SU5 := M.comap mk

theorem g_mem (i : Fin 5) : g i ∈ Xt := by
  rw [Xt, Subgroup.mem_comap, ← ψ_ca]; exact ⟨_, rfl⟩

theorem map_Xt : Xt.map mk = M := Subgroup.map_comap_eq_self_of_surjective mk_surjective _

theorem card_Xt : 7560 ≤ Nat.card Xt := by
  have h := Subgroup.card_map_mul_card_ker mk (A := Xt) (by
    intro x hx; rw [Xt, Subgroup.mem_comap, MonoidHom.mem_ker.mp hx]; exact M.one_mem)
  rw [map_Xt, card_M, QuotientGroup.ker_mk'] at h
  have := three_le_card_center
  omega

theorem reach_univ : reach perm {base} 8 = Finset.univ := by decide +kernel

theorem exists_smul_base {H : Subgroup SU5} (hXH : Xt ≤ H) (i : Fin 126) :
    ∃ x ∈ H, x • pt' base = pt' i := by
  refine mem_of_mem_reach (f := perm) (s := {base})
    (P := fun j => ∃ x ∈ H, x • pt' base = pt' j) ?_ ?_ 8 i (by rw [reach_univ]; simp)
  · intro j hj
    rw [Finset.mem_singleton] at hj
    subst hj
    exact ⟨1, H.one_mem, one_smul _ _⟩
  · rintro k j ⟨x, hx, hxj⟩
    exact ⟨g k * x, H.mul_mem (hXH (g_mem k)) hx, by rw [mul_smul, hxj, g_smul_pt']⟩

theorem isPretransitive {H : Subgroup SU5} (hXH : Xt ≤ H) :
    MulAction.IsPretransitive H (isoPts σ25 3) := by
  refine ⟨fun p q => ?_⟩
  obtain ⟨i, rfl⟩ := pt'_surjective p
  obtain ⟨j, rfl⟩ := pt'_surjective q
  obtain ⟨x, hx, hxi⟩ := exists_smul_base hXH i
  obtain ⟨y, hy, hyj⟩ := exists_smul_base hXH j
  refine ⟨⟨y * x⁻¹, H.mul_mem hy (H.inv_mem hx)⟩, ?_⟩
  change (y * x⁻¹) • pt' i = pt' j
  rw [mul_smul, ← hxi, inv_smul_smul, hyj]

theorem u0_ok : u0mat.det = 1 ∧ (u0mat.map cj25)ᵀ * u0mat = 1 ∧
    wordMat u0w = zMat u0c * u0mat ∧ u0mat *ᵥ vA = vA ∧ u0mat *ᵥ vE = vE + x0 • vA := by
  refine ⟨by rw [Matrix.det_fin_three]; decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel⟩

noncomputable def u0 : SU5 := toSU u0mat u0_ok.1 u0_ok.2.1

theorem u0_mem : u0 ∈ Xt := by
  have h : wordSU u0w = zSU u0c * u0 := val_injective (by
    dsimp only
    rw [wordSU_val, val_mul]; exact u0_ok.2.2.1)
  rw [Xt, Subgroup.mem_comap]
  have : mk u0 = mk (wordSU u0w) := by rw [h, map_mul, mk_zSU, one_mul]
  rw [this, ← ψ_wordPerm]; exact ⟨_, rfl⟩

theorem hQu0 : F5.IsQ u0 x0 := ⟨u0_ok.2.2.2.1, u0_ok.2.2.2.2⟩

theorem x0_ne : x0 ≠ 0 := by decide

theorem hcyc : ∀ c c' : K, c ≠ 0 → c + σ25 c = 0 → c' + σ25 c' = 0 →
    ∃ n : ℕ, c' = (n : K) * c := by
  have h : ∀ c c' : K, c ≠ 0 → c + cj25 c = 0 → c' + cj25 c' = 0 →
      ∃ n : Fin 5, c' = ((n : ℕ) : K) * c := by decide +kernel
  intro c c' hc hc1 hc2
  rw [σ25_apply] at hc1 hc2
  obtain ⟨n, hn⟩ := h c c' hc hc1 hc2
  exact ⟨n, hn⟩

theorem h3 : ∃ s : K, s ≠ 0 ∧ σ25 s * s ≠ 1 :=
  ⟨⟨1, 1⟩, by decide, by rw [σ25_apply]; decide⟩

theorem card_N1 : Nat.card {x : K // σ25 x * x0 = σ25 x0 * x} = 5 := by
  rw [Nat.card_congr (Equiv.subtypeEquivRight (q := fun x => cj25 x * x0 = cj25 x0 * x)
    (fun x => by rw [σ25_apply, σ25_apply])), Nat.card_eq_fintype_card]
  decide +kernel

theorem card_N2 : Nat.card {l : Kˣ // σ25 ((l : K) ^ 2 / σ25 l) = (l : K) ^ 2 / σ25 l} ≤ 12 := by
  have h : Fintype.card {l : K // l ≠ 0 ∧ cj25 (l ^ 2 / cj25 l) = l ^ 2 / cj25 l} = 12 := by
    decide +kernel
  refine le_trans (Nat.card_le_card_of_injective (β := {l : K // l ≠ 0 ∧
      cj25 (l ^ 2 / cj25 l) = l ^ 2 / cj25 l}) (fun l => ⟨(l.1 : K), l.1.ne_zero, by
    have := l.2; rwa [σ25_apply, σ25_apply] at this⟩) fun l m hlm => ?_) (le_of_eq ?_)
  · exact Subtype.ext (Units.ext (congrArg Subtype.val hlm))
  · rw [Nat.card_eq_fintype_card]; exact h

theorem Xt_ne_top : Xt ≠ ⊤ := by
  intro h
  apply M_ne_top
  rw [← map_Xt, h, Subgroup.map_top_of_surjective _ mk_surjective]

theorem isCoatom_Xt : IsCoatom Xt := by
  refine ⟨Xt_ne_top, fun H hlt => ?_⟩
  have hcard : Nat.card (isoPts σ25 3) * (Nat.card {x : K // σ25 x * x0 = σ25 x0 * x} *
      Nat.card {l : Kˣ // σ25 ((l : K) ^ 2 / σ25 l) = (l : K) ^ 2 / σ25 l}) ≤ Nat.card Xt := by
    rw [card_isoPts, card_N1]
    have := card_N2
    have := card_Xt
    calc 126 * (5 * Nat.card {l : Kˣ // σ25 ((l : K) ^ 2 / σ25 l) = (l : K) ^ 2 / σ25 l})
        ≤ 126 * (5 * 12) := by gcongr
      _ ≤ Nat.card Xt := by omega
  rcases F5.eq_or_top_of_le isUnitaryInvolution_σ25 hcyc h3 hlt.le (isPretransitive le_rfl)
    u0_mem x0_ne hQu0 hcard with h | h
  · exact absurd h (ne_of_gt hlt)
  · exact h

/-- **`A₇` is maximal in `U₃(5)`.** -/
theorem isCoatom_M : IsCoatom M := by
  refine ⟨M_ne_top, fun H hlt => ?_⟩
  have h1 : Xt < H.comap mk := by
    rw [Xt]
    exact (Subgroup.comap_lt_comap_of_surjective mk_surjective).mpr hlt
  have h2 := isCoatom_Xt.2 _ h1
  rw [← Subgroup.map_comap_eq_self_of_surjective mk_surjective H, h2,
    Subgroup.map_top_of_surjective _ mk_surjective]

theorem normalizer_M : Subgroup.normalizer (M : Set Q) = M := by
  rcases isCoatom_M.le_iff.mp (Subgroup.le_normalizer (H := M)) with h | h
  · exfalso
    have hn : M.Normal := Subgroup.normalizer_eq_top_iff.mp h
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal M with h' | h'
    · have := card_M; rw [h', Subgroup.card_bot] at this; omega
    · exact M_ne_top h'
  · exact h

end CDCompact.U3OddConcrete.Q5
