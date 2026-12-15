/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop511Orbit

/-!
# Potentials from subcomplexes of `Δ(P)/G` (for [OS02, Prop. 5.11])

* `pot_of_sub`: if `Q ⊆ P` is conjugation-closed and `Δ(Q)/G` is connected with `H₁ = 0`, then
  `ε` restricted to `Q` has a conjugation-invariant potential, and the vertices of `Q` are
  connected in `Δ(P)/G` (pushed forward along the inclusion `Δ(Q)/G → Δ(P)/G`).
* `const_of_image`: if the image of `Δ(Q')` in `Δ(P)/G` is connected and nonempty, a
  conjugation-invariant function constant along the edges of `Q'` is constant on `Q'`.
-/

open Subgroup (conjugateBy)
open Finsupp Set MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5.P511

variable {G : Type} [Group G]

lemma eq_sub_of_cyc {M : Type} [AddCommGroup M] {a b c : M} (h : a - b + c = 0) : a = b - c := by
  rw [← sub_eq_zero, ← h]; abel

lemma oD_zero_eq {P : Set (Subgroup G)} (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P) (x : OC P hP 1) :
    oD P hP 0 x = 0 :=
  Finsupp.ext fun q => (show PEmpty from q.out).elim

/-- A vertex from exactness at the augmentation. -/
lemma exists_of_exact_zero {P : Set (Subgroup G)} (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)
    {Y : ∀ n, Set ((nerveC P hP).S n)} (hY1 : ∀ s, s ∈ Y 1)
    (h : ExactAt ((nerveC P hP).orbitD ⊤)
      (fun n => supported ℤ ℤ ((nerveC P hP).oFam ⊤ Y n)) 0) :
    ∃ σ : (nerveC P hP).S 2, σ ∈ Y 2 := by
  obtain ⟨w, hw, hdw⟩ := h (pt P hP)
    (by rw [pt, Smith.proj_single]; exact single_mem_supported ℤ _ ⟨u1 P hP, hY1 _, rfl⟩)
    (oD_zero_eq hP _)
  have hw0 : w ≠ 0 := by
    rintro rfl
    rw [map_zero] at hdw
    exact pt_ne P hP hdw.symm
  obtain ⟨o, ho⟩ := Finsupp.support_nonempty_iff.mpr hw0
  obtain ⟨σ, hσ, -⟩ := (mem_supported ℤ w).mp hw ho
  exact ⟨σ, hσ⟩

section Sub

variable {P Q : Set (Subgroup G)} (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)
  (hQ : ∀ H ∈ Q, ∀ g : G, conjugateBy g H ∈ Q) (hsub : Q ⊆ P)

/-- The inclusion `Δ(Q)/G → Δ(P)/G`. -/
noncomputable abbrev Φ (n : ℕ) : OC Q hQ n →ₗ[ℤ] OC P hP n := (inclEq hsub hQ hP).fbar ⊤ n

lemma Φ_ed (a b : ↥Q) :
    Φ hP hQ hsub 3 (ed Q hQ a b) = ed P hP (Set.inclusionOrderEmbedding hsub a) (Set.inclusionOrderEmbedding hsub b) := by
  rw [ed, ed, EqChainMap.fbar_proj]
  congr 1
  change oMap (Set.inclusionOrderEmbedding hsub) 3 (nd₁ a b) = nd₁ (Set.inclusionOrderEmbedding hsub a) (Set.inclusionOrderEmbedding hsub b)
  by_cases h : a < b
  · have h' : Set.inclusionOrderEmbedding hsub a < Set.inclusionOrderEmbedding hsub b := (Set.inclusionOrderEmbedding hsub).lt_iff_lt.mpr h
    have hs : StrictMono ![a, b] := by
      refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
      fin_cases i; exact h
    have hs' : StrictMono ![Set.inclusionOrderEmbedding hsub a, Set.inclusionOrderEmbedding hsub b] := by
      refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
      fin_cases i; exact h'
    rw [nd₁_of_lt h hs, nd₁_of_lt h' hs']
    change mapDomain (chainMap (Set.inclusionOrderEmbedding hsub)) (single _ 1) = _
    rw [mapDomain_single]
    congr 1
    apply Subtype.ext
    funext k
    fin_cases k <;> rfl
  · have h' : ¬ Set.inclusionOrderEmbedding hsub a < Set.inclusionOrderEmbedding hsub b := fun h' => h ((Set.inclusionOrderEmbedding hsub).lt_iff_lt.mp h')
    rw [nd₁, nd₁, dif_neg h, dif_neg h', map_zero]

lemma Φ_vx (a : ↥Q) : Φ hP hQ hsub 2 (vx Q hQ a) = vx P hP (Set.inclusionOrderEmbedding hsub a) := by
  rw [vx, vx, EqChainMap.fbar_proj]
  congr 1
  change mapDomain (chainMap (Set.inclusionOrderEmbedding hsub)) (single (c0 Q a) 1) = single (c0 P (Set.inclusionOrderEmbedding hsub a)) 1
  rw [mapDomain_single]
  congr 1
  apply Subtype.ext
  funext k
  fin_cases k
  rfl

lemma inclEmb_mk {a : Subgroup G} (h : a ∈ Q) : Set.inclusionOrderEmbedding hsub ⟨a, h⟩ = ⟨a, hsub h⟩ := rfl

include hsub in
/-- **Potential on a subfamily with `Δ(Q)/G` connected and `H₁ = 0`.** -/
theorem pot_of_sub
    (hconn : ∀ m ≤ 2, ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((nerveC Q hQ).S n) →₀ ℤ)
      ((nerveC Q hQ).orbitD ⊤) (fun _ => ⊤) m) :
    ∃ π : Subgroup G → Aq P hP, IsPot P hP π Q ∧
      (∀ H ∈ Q, ∀ K ∈ Q, vtx P hP H - vtx P hP K ∈ LinearMap.range (oD P hP 2)) ∧
      Q.Nonempty := by
  classical
  obtain ⟨σ₀, -⟩ := exists_of_exact_zero hQ (Y := fun _ => univ) (fun _ => trivial) (by
    have := hconn 0 (by omega)
    have hu : ∀ n, (nerveC Q hQ).oFam ⊤ (fun _ => univ) n = univ := fun n =>
      image_univ_of_surjective Quotient.mk_surjective
    simp only [hu, supported_univ]
    exact this)
  set b₀ : ↥Q := σ₀.1 0
  have hpath : ∀ a : ↥Q, ∃ c : OC Q hQ 3, oD Q hQ 2 c = vx Q hQ a - vx Q hQ b₀ := fun a => by
    obtain ⟨w, -, hw⟩ := hconn 1 (by omega) (vx Q hQ a - vx Q hQ b₀) Submodule.mem_top
      (by
        change oD Q hQ 1 _ = 0
        rw [map_sub, oD_vx, oD_vx, sub_self])
    exact ⟨w, hw⟩
  choose c hc using hpath
  have hcyc : ∀ z : OC Q hQ 3, oD Q hQ 2 z = 0 → mq P hP (Φ hP hQ hsub 3 z) = 0 := by
    intro z hz
    obtain ⟨w, -, hw⟩ := hconn 2 le_rfl z Submodule.mem_top hz
    rw [← hw]
    change mq P hP (Φ hP hQ hsub 3 (oD Q hQ 3 w)) = 0
    rw [← EqChainMap.fbar_comm]
    exact (Submodule.Quotient.mk_eq_zero _).mpr ⟨_, rfl⟩
  refine ⟨fun H => if h : H ∈ Q then mq P hP (Φ hP hQ hsub 3 (c ⟨H, h⟩)) else 0, ⟨?_, ?_⟩, ?_,
    ⟨b₀.1, b₀.2⟩⟩
  · intro H hH g hg
    simp only [dif_pos hH, dif_pos hg]
    have := hcyc (c ⟨conjugateBy g H, hg⟩ - c ⟨H, hH⟩) (by
      rw [map_sub, hc, hc]
      rw [show (⟨conjugateBy g H, hg⟩ : ↥Q) = cjP Q hQ g ⟨H, hH⟩ from rfl, vx_cjP]
      abel)
    rw [map_sub, map_sub, sub_eq_zero] at this
    exact this
  · intro H K hH hK hle
    simp only [dif_pos hH, dif_pos hK]
    rw [ε_mk (hsub hH) (hsub hK)]
    have e : ed P hP ⟨H, hsub hH⟩ ⟨K, hsub hK⟩ = Φ hP hQ hsub 3 (ed Q hQ ⟨H, hH⟩ ⟨K, hK⟩) :=
      by rw [Φ_ed, inclEmb_mk, inclEmb_mk]
    have := hcyc (ed Q hQ ⟨H, hH⟩ ⟨K, hK⟩ - c ⟨K, hK⟩ + c ⟨H, hH⟩) (by
      rw [map_add, map_sub, oD_ed Q hQ (show (⟨H, hH⟩ : ↥Q) ≤ ⟨K, hK⟩ from hle), hc, hc]
      abel)
    rw [map_add, map_sub, map_add, map_sub] at this
    rw [e]
    exact eq_sub_of_cyc this
  · intro H hH K hK
    refine ⟨Φ hP hQ hsub 3 (c ⟨H, hH⟩ - c ⟨K, hK⟩), ?_⟩
    change oD P hP 2 (Φ hP hQ hsub 3 _) = _
    rw [EqChainMap.fbar_comm]
    change Φ hP hQ hsub 2 (oD Q hQ 2 _) = _
    rw [map_sub, hc, hc, sub_sub_sub_cancel_right, map_sub, Φ_vx, Φ_vx, inclEmb_mk, inclEmb_mk,
      vtx_mk (hsub hH), vtx_mk (hsub hK)]

end Sub

/-! ### Constancy along a connected image -/

section Image

variable {P : Set (Subgroup G)} (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)

/-- **A conjugation-invariant function constant along edges of `Q'` is constant on `Q'`**, when
the image of `Δ(Q')` in `Δ(P)/G` is connected (and the image is nonempty). -/
theorem const_of_image {Q' : Set (Subgroup G)}
    (hImg : ∀ m ≤ 1, ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S n) →₀ ℤ)
      ((nerveC P hP).orbitD ⊤)
      (fun n => supported ℤ ℤ ((nerveC P hP).oFam ⊤ (inP {a : ↥P | a.1 ∈ Q'}) n)) m)
    {M : Type} [AddCommGroup M] (κ : Subgroup G → M)
    (hκ1 : ∀ H K, H ∈ P → K ∈ P → H ∈ Q' → K ∈ Q' → H < K → κ H = κ K)
    (hκ2 : ∀ H ∈ P, H ∈ Q' → ∀ g : G, conjugateBy g H ∈ Q' → κ (conjugateBy g H) = κ H) :
    (∃ H ∈ P, H ∈ Q') ∧ ∀ H K, H ∈ P → K ∈ P → H ∈ Q' → K ∈ Q' → κ H = κ K := by
  classical
  constructor
  · obtain ⟨σ, hσ⟩ := exists_of_exact_zero hP (Y := inP {a : ↥P | a.1 ∈ Q'})
      (fun _ => trivial) (hImg 0 (by omega))
    exact ⟨(σ.1 0).1, (σ.1 0).2, hσ 0⟩
  set Ψ : OC P hP 2 →ₗ[ℤ] M := linearCombination ℤ (fun o =>
    if h : ∃ a : ↥P, a.1 ∈ Q' ∧ omk (⊤ : Subgroup G) (v0 P hP a) = o then κ h.choose.1
    else 0) with hΨ
  have hΨvx : ∀ a : ↥P, a.1 ∈ Q' → Ψ (vx P hP a) = κ a.1 := by
    intro a ha
    have hex : ∃ b : ↥P, b.1 ∈ Q' ∧ omk (⊤ : Subgroup G) (v0 P hP b) =
        omk (⊤ : Subgroup G) (v0 P hP a) := ⟨a, ha, rfl⟩
    rw [vx, Smith.proj_single, hΨ, linearCombination_single, one_smul, dif_pos hex]
    obtain ⟨hb, hbo⟩ := hex.choose_spec
    obtain ⟨k, -, hk⟩ := omk_eq_iff.mp hbo
    have e : hex.choose = cjP P hP k a := by
      have := congrArg (fun τ : (nerveC P hP).S 2 => τ.1 0) hk
      exact this.symm
    rw [e] at hb ⊢
    exact hκ2 a.1 a.2 ha k hb
  have hΨe : ∀ w ∈ supported ℤ ℤ ((nerveC P hP).oFam ⊤ (inP {a : ↥P | a.1 ∈ Q'}) 3),
      Ψ (oD P hP 2 w) = 0 := by
    intro w hw
    rw [supported_eq_span_single] at hw
    induction hw using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨o, ⟨σ, hσ, rfl⟩, rfl⟩ := hx
      change Ψ (oD P hP 2 (single (omk ⊤ σ) 1)) = 0
      have hlt : σ.1 0 < σ.1 1 := σ.2 (by decide)
      rw [single_omk_edge P hP σ, oD_ed P hP hlt.le, map_sub, hΨvx _ (hσ 1), hΨvx _ (hσ 0),
        hκ1 _ _ (σ.1 0).2 (σ.1 1).2 (hσ 0) (hσ 1) hlt, sub_self]
    | zero => rw [map_zero, map_zero]
    | add x y _ _ hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | smul a x _ hx => rw [map_zsmul, map_zsmul, hx, smul_zero]
  intro H K hH hK hHQ hKQ
  have hvmem : ∀ a : ↥P, a.1 ∈ Q' →
      vx P hP a ∈ supported ℤ ℤ ((nerveC P hP).oFam ⊤ (inP {a : ↥P | a.1 ∈ Q'}) 2) := by
    intro a ha
    rw [vx, Smith.proj_single]
    refine single_mem_supported ℤ _ ⟨(v0 P hP a), fun i => ?_, rfl⟩
    fin_cases i
    exact ha
  obtain ⟨w, hw, hdw⟩ := hImg 1 le_rfl (vx P hP ⟨H, hH⟩ - vx P hP ⟨K, hK⟩)
    (sub_mem (hvmem _ hHQ) (hvmem _ hKQ))
    (by change oD P hP 1 _ = 0; rw [map_sub, oD_vx, oD_vx, sub_self])
  have := hΨe w hw
  change Ψ (oD P hP 2 w) = 0 at this
  rw [show oD P hP 2 w = _ from hdw, map_sub, hΨvx _ hHQ, hΨvx _ hKQ, sub_eq_zero] at this
  exact this

end Image

end CDCompact.OS5.P511
