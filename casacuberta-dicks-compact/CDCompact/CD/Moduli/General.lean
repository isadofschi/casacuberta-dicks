/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.Topology
import CDCompact.CD.Moduli.Defs

/-!
# Proofs of the general moduli statements of [SC25, §5]

Proofs of the `Prop`s stated in `CD/Moduli/Defs.lean` that need no Lie theory:

* `BrownData.gaugeInvariantDeformation` ([SC25, Prop. 5.10], generalized);
* `BrownData.connectednessModuli` ([SC25, Cor. 5.4]);
* `BrownData.removingConstants` ([SC25, Lemma 5.9]);
* `BrownData.equivariantHomotopyToDeformation` ([SC25, Prop. 5.11], generalized).

## Source

[SC25, Cor. 5.4, Lemma 5.9, Props. 5.10, 5.11]. The Lean statements generalize Props. 5.10 and 5.11:
insertions at every vertex of the tree paths, which covers the matrices `A_e, B_i, C_i` of
[SC25, Table 6]. For [PSC25, Prop. 7.2], see
`Degree/NonSurjective/SL2Trees.lean`.
-/

open Topology

namespace BrownData



variable {G : Type} [Group G] {D : BrownData.{0, 0, 0} G}
variable {𝔾 : Type} [Group 𝔾] {ρ₀ : G →* 𝔾}

/-! ### `tauVc` -/

@[simp]
theorem tauVc_root (τ : D.Moduli ρ₀) (c : D.V → 𝔾) : D.tauVc ρ₀ τ c D.root = c D.root := by
  rw [tauVc, dite_eq_right]
  · intro h; simp [D.par_root] at h

theorem tauVc_par (τ : D.Moduli ρ₀) (c : D.V → 𝔾) {v : D.V} {e : D.E} (h : D.par v = some e) :
    D.tauVc ρ₀ τ c v = c v * (τ e : 𝔾) * D.tauVc ρ₀ τ c (D.src e) := by
  have hs : (D.par v).isSome := by rw [h]; rfl
  have hget : (D.par v).get hs = e := Option.some_inj.1 ((Option.some_get hs).trans h)
  rw [tauVc, dite_eq_left hs, hget]

@[simp]
theorem tauVc_one (τ : D.Moduli ρ₀) (v : D.V) :
    D.tauVc ρ₀ τ (1 : D.V → 𝔾) v = D.tauV ρ₀ τ v := by
  induction v using D.tree_induction with
  | hroot => simp
  | hstep v e h ih => rw [tauVc_par τ _ h, tauV_par τ h, ih]; simp

theorem tauVc_one' (τ : D.Moduli ρ₀) (v : D.V) :
    D.tauVc ρ₀ τ (fun _ => 1) v = D.tauV ρ₀ τ v := tauVc_one τ v

theorem tauVc_gaugeAct (τ : D.Moduli ρ₀) (α : D.Gauge ρ₀) (c : D.V → 𝔾)
    (hc : D.IsAdmissibleInsertion ρ₀ c) (v : D.V) :
    D.tauVc ρ₀ (gaugeAct τ α) c v = (α.1 v : 𝔾)⁻¹ * D.tauVc ρ₀ τ c v := by
  induction v using D.tree_induction with
  | hroot => simp [Gauge.root_eq_one α]
  | hstep v e h ih =>
    rw [tauVc_par _ _ h, tauVc_par _ _ h, ih, coe_gaugeAct, gaugeCoord, D.par_g h, D.par_tgt h]
    have hv : v ≠ D.root := by
      rintro rfl
      have := D.par_root
      simp [this] at h
    have hcomm : (α.1 v : 𝔾) * c v = c v * (α.1 v : 𝔾) :=
      Subgroup.mem_centralizer_iff.1 (hc v hv) (α.1 v : 𝔾) (α.1 v).2
    simp only [map_one, inv_one, one_mul, mul_one]
    -- c v * (α_v⁻¹ τ_e α_s) * (α_s⁻¹ T) = α_v⁻¹ * (c v * τ_e * T)
    have : c v * (α.1 v : 𝔾)⁻¹ = (α.1 v : 𝔾)⁻¹ * c v := by
      rw [mul_inv_eq_iff_eq_mul, mul_assoc, ← hcomm]; group
    calc c v * ((α.1 v : 𝔾)⁻¹ * (τ e : 𝔾) * (α.1 (D.src e) : 𝔾)) *
          ((α.1 (D.src e) : 𝔾)⁻¹ * D.tauVc ρ₀ τ c (D.src e))
        = (c v * (α.1 v : 𝔾)⁻¹) * (τ e : 𝔾) * D.tauVc ρ₀ τ c (D.src e) := by group
      _ = _ := by rw [this]; group

/-- **[SC25, Prop. 5.10], generalized.** For admissible insertions `c`, `c'`, the deformed edge map
`deformX c c' η` is gauge invariant, and with `c = c' = 1` it is `X_η = ρ_τ(x_η)`.

Proof route: by tree induction (as `tauV_gaugeAct`), `tauVc (τ·α) c u = α_u⁻¹ · tauVc τ c u`,
using that `c u` commutes with `α_u ∈ C(ρ₀(G_u))` and `α_{v₀} = 1`; then the `α_{s(η)}` and
`α_{w(η)}` cancel as in `repr_gaugeAct`. -/
theorem gaugeInvariantDeformation :
    ∀ (c c' : D.V → 𝔾), D.IsAdmissibleInsertion ρ₀ c → D.IsAdmissibleInsertion ρ₀ c' →
      ∀ (η : D.E),
        (∀ (α : D.Gauge ρ₀) (τ : D.Moduli ρ₀),
          D.deformX ρ₀ c c' η (gaugeAct τ α) = D.deformX ρ₀ c c' η τ) ∧
        (∀ τ : D.Moduli ρ₀, D.deformX ρ₀ 1 1 η τ = D.repr ρ₀ τ (D.x η)) := by
  intro c c' hc hc' η
  refine ⟨fun α τ => ?_, fun τ => ?_⟩
  · simp only [deformX, tauVc_gaugeAct τ α c hc, tauVc_gaugeAct τ α c' hc', coe_gaugeAct,
      gaugeCoord]
    group
  · simp [deformX]

/-! ### Continuity of `tauVc` -/

section Topological

variable [TopologicalSpace 𝔾] [IsTopologicalGroup 𝔾]

theorem continuous_tauVc {X : Type*} [TopologicalSpace X] (τ : X → D.Moduli ρ₀)
    (hτ : Continuous τ) (c : X → D.V → 𝔾) (hc : ∀ v, Continuous fun x => c x v) (v : D.V) :
    Continuous fun x => D.tauVc ρ₀ (τ x) (c x) v := by
  induction v using D.tree_induction with
  | hroot => simpa using hc D.root
  | hstep v e h ih =>
    have : (fun x => D.tauVc ρ₀ (τ x) (c x) v) =
        fun x => c x v * ((τ x e : D.edgeCentralizer ρ₀ e) : 𝔾) *
          D.tauVc ρ₀ (τ x) (c x) (D.src e) := by
      funext x; exact tauVc_par _ _ h
    rw [this]
    exact ((hc v).mul (continuous_coord e |>.comp hτ)).mul ih

theorem continuous_deformX {X : Type*} [TopologicalSpace X] (τ : X → D.Moduli ρ₀)
    (hτ : Continuous τ) (c c' : X → D.V → 𝔾) (hc : ∀ v, Continuous fun x => c x v)
    (hc' : ∀ v, Continuous fun x => c' x v) (η : D.E) :
    Continuous fun x => D.deformX ρ₀ (c x) (c' x) η (τ x) := by
  unfold deformX
  exact (((continuous_tauVc τ hτ c hc _).inv.mul ((continuous_coord η).comp hτ).inv).mul
    continuous_const).mul (continuous_tauVc τ hτ c' hc' _)

/-- **[SC25, Cor. 5.4], connectedness, general form.** If all the centralizers `C_𝔾(ρ₀(G_e))` and
`C_𝔾(ρ₀(G_v))` are path connected (true in `U(m)`: `centralizersPathConnectedU`), then `M`, `ℋ`
and `M̄` are path connected. (`ℋ ≅ ∏_{v ≠ v₀} C_𝔾(ρ₀(G_v))`; `M̄` is a continuous image of `M`.) -/
theorem connectednessModuli :
    (∀ e, IsPathConnected (D.edgeCentralizer ρ₀ e : Set 𝔾)) →
    (∀ v, IsPathConnected (D.vertexCentralizer ρ₀ v : Set 𝔾)) →
      PathConnectedSpace (D.Moduli ρ₀) ∧ PathConnectedSpace (D.Gauge ρ₀) ∧
        PathConnectedSpace (D.ModuliBar ρ₀) := by
  classical
  intro he hv
  haveI : ∀ e, PathConnectedSpace (D.edgeCentralizer ρ₀ e) := fun e =>
    isPathConnected_iff_pathConnectedSpace.1 (he e)
  haveI : ∀ v, PathConnectedSpace (D.vertexCentralizer ρ₀ v) := fun v =>
    isPathConnected_iff_pathConnectedSpace.1 (hv v)
  have hM : PathConnectedSpace (D.Moduli ρ₀) := inferInstance
  have hH : PathConnectedSpace (D.Gauge ρ₀) := by
    let s : ∀ v : D.V, Set (D.vertexCentralizer ρ₀ v) :=
      fun v => if v = D.root then {1} else Set.univ
    have hs : ∀ v, IsPathConnected (s v) := by
      intro v
      by_cases h : v = D.root
      · simp only [s, h, ite_true]; exact isPathConnected_singleton _
      · simp only [s, h, ite_false]; exact isPathConnected_univ
    have heq : (D.gaugeSubgroup ρ₀ : Set (∀ v : D.V, D.vertexCentralizer ρ₀ v)) =
        Set.univ.pi s := by
      ext α
      simp only [SetLike.mem_coe, Set.mem_univ_pi, s]
      constructor
      · intro h v
        by_cases hv : v = D.root
        · subst hv; simpa using (show α D.root = 1 from h)
        · simp [hv]
      · intro h
        have := h D.root
        exact (show α D.root = 1 by simpa using this)
    have : IsPathConnected (D.gaugeSubgroup ρ₀ : Set (∀ v : D.V, D.vertexCentralizer ρ₀ v)) := by
      rw [heq]; exact IsPathConnected.pi hs
    exact isPathConnected_iff_pathConnectedSpace.1 this
  refine ⟨hM, hH, ?_⟩
  exact (show Function.Surjective (moduliBarMk : D.Moduli ρ₀ → D.ModuliBar ρ₀) from
    Quotient.mk_surjective).pathConnectedSpace continuous_quotient_mk'

/-- **[SC25, Lemma 5.9], removing constants.** For `w, w' ∈ Γ`, `v ∈ V`, `a ∈ G_v`:

* if `𝔾` is path connected, the maps `M → 𝔾` induced by `w w'` and `w ι_v(a) w'` are homotopic;
* if `C_𝔾(C_𝔾(ρ₀(G_v)))` is path connected, so are the induced maps `M̄ → 𝔾`.

Proof route: `H(τ, t) = W(τ) τ_v⁻¹ γ(t) τ_v W'(τ)` for a path `γ : 1 ⇝ ρ₀(a)`; inside
`C(C(ρ₀ G_v))` it is gauge invariant (`tauV_gaugeAct`) and descends (`continuous_descendProd`). -/
theorem removingConstants :
    ∀ (w w' : D.Γ) (v : D.V) (a : D.Gv v),
      (PathConnectedSpace 𝔾 →
        ContinuousMap.Homotopic
          ⟨fun τ : D.Moduli ρ₀ => D.repr ρ₀ τ (w * w'), continuous_repr_apply _⟩
          ⟨fun τ : D.Moduli ρ₀ => D.repr ρ₀ τ (w * D.ι v a * w'), continuous_repr_apply _⟩) ∧
      (IsPathConnected (Set.centralizer (D.vertexCentralizer ρ₀ v : Set 𝔾)) →
        ContinuousMap.Homotopic
          ⟨(WBar (w * w') : D.ModuliBar ρ₀ → 𝔾), continuous_WBar _⟩
          ⟨(WBar (w * D.ι v a * w') : D.ModuliBar ρ₀ → 𝔾), continuous_WBar _⟩) := by
  intro w w' v a
  -- the homotopy `H(τ,t) = W(τ) τ_v⁻¹ γ(t) τ_v W'(τ)`
  have key : ∀ (γ : Path (1 : 𝔾) (ρ₀ (a : G))),
      ∃ H : D.Moduli ρ₀ × unitInterval → 𝔾, Continuous H ∧
        (∀ τ, H (τ, 0) = D.repr ρ₀ τ (w * w')) ∧
        (∀ τ, H (τ, 1) = D.repr ρ₀ τ (w * D.ι v a * w')) ∧
        (∀ τ t, H (τ, t) = D.repr ρ₀ τ w * (D.tauV ρ₀ τ v)⁻¹ * γ t * D.tauV ρ₀ τ v *
          D.repr ρ₀ τ w') := by
    intro γ
    refine ⟨fun p => D.repr ρ₀ p.1 w * (D.tauV ρ₀ p.1 v)⁻¹ * γ p.2 * D.tauV ρ₀ p.1 v *
      D.repr ρ₀ p.1 w', ?_, ?_, ?_, fun _ _ => rfl⟩
    · have h1 : Continuous fun p : D.Moduli ρ₀ × unitInterval => D.tauV ρ₀ p.1 v := by
        have := continuous_tauVc (D := D) (ρ₀ := ρ₀) (fun p : D.Moduli ρ₀ × unitInterval => p.1)
          continuous_fst (fun _ => (1 : D.V → 𝔾)) (fun _ => continuous_const) v
        simpa using this
      exact ((((continuous_repr_apply w).comp continuous_fst).mul h1.inv).mul
        (γ.continuous.comp continuous_snd)).mul h1 |>.mul
          ((continuous_repr_apply w').comp continuous_fst)
    · intro τ; simp [map_mul]
    · intro τ
      simp [map_mul, repr_ι]
      group
  constructor
  · intro hpc
    obtain ⟨γ⟩ := PathConnectedSpace.joined (1 : 𝔾) (ρ₀ (a : G))
    obtain ⟨H, hc, h0, h1, -⟩ := key γ
    refine ⟨⟨⟨fun p => H (p.2, p.1), hc.comp (continuous_snd.prodMk continuous_fst)⟩,
      fun x => h0 x, fun x => h1 x⟩⟩
  · intro hpc
    have hmem : ρ₀ (a : G) ∈ Set.centralizer (D.vertexCentralizer ρ₀ v : Set 𝔾) := by
      intro h hh
      exact (Subgroup.mem_centralizer_iff.1 hh (ρ₀ a) ⟨a, a.2, rfl⟩).symm
    have h1mem : (1 : 𝔾) ∈ Set.centralizer (D.vertexCentralizer ρ₀ v : Set 𝔾) :=
      Set.one_mem_centralizer
    obtain ⟨γ, hγ⟩ := hpc.joinedIn 1 h1mem _ hmem
    obtain ⟨H, hc, h0, h1, hform⟩ := key γ
    have hinv : ∀ (α : D.Gauge ρ₀) τ z, H (gaugeAct τ α, z) = H (τ, z) := by
      intro α τ z
      rw [hform, hform, repr_gaugeAct, tauV_gaugeAct]
      have hc' : (α.1 v : 𝔾) * γ z = γ z * (α.1 v : 𝔾) :=
        (hγ z) _ (α.1 v).2
      calc D.repr ρ₀ τ w * ((α.1 v : 𝔾)⁻¹ * D.tauV ρ₀ τ v)⁻¹ * γ z *
            ((α.1 v : 𝔾)⁻¹ * D.tauV ρ₀ τ v) * D.repr ρ₀ τ w'
          = D.repr ρ₀ τ w * (D.tauV ρ₀ τ v)⁻¹ * ((α.1 v : 𝔾) * γ z * (α.1 v : 𝔾)⁻¹) *
            D.tauV ρ₀ τ v * D.repr ρ₀ τ w' := by group
        _ = _ := by rw [hc']; group
    have hcd := continuous_descendProd H hc hinv
    refine ⟨⟨⟨fun p => descendProd H hinv (p.2, p.1),
      hcd.comp (continuous_snd.prodMk continuous_fst)⟩, ?_, ?_⟩⟩
    · intro x
      obtain ⟨τ, rfl⟩ := Quotient.mk_surjective x
      exact h0 τ
    · intro x
      obtain ⟨τ, rfl⟩ := Quotient.mk_surjective x
      exact h1 τ

/-- **[SC25, Prop. 5.11], generalized.** If `𝔾` and every `C_𝔾(C_𝔾(ρ₀(G_v)))` are path connected,
then for admissible insertions `c, c'` there is a homotopy `M × [0,1] → 𝔾` from `X_η` to
`deformX c c' η` which is gauge invariant at every time; it descends to a homotopy between the
induced maps on `M̄` (`continuous_descendProd`).

Proof route: join `1` to `c u` inside `C(C(ρ₀ G_u))` (to `c v₀` inside `𝔾`) and apply
`gaugeInvariantDeformation` at each time. -/
theorem equivariantHomotopyToDeformation :
    PathConnectedSpace 𝔾 →
    (∀ v, IsPathConnected (Set.centralizer (D.vertexCentralizer ρ₀ v : Set 𝔾))) →
    ∀ (c c' : D.V → 𝔾), D.IsAdmissibleInsertion ρ₀ c → D.IsAdmissibleInsertion ρ₀ c' →
      ∀ η : D.E, ∃ F : C(D.Moduli ρ₀ × unitInterval, 𝔾),
        (∀ τ, F (τ, 0) = D.repr ρ₀ τ (D.x η)) ∧ (∀ τ, F (τ, 1) = D.deformX ρ₀ c c' η τ) ∧
        ∀ (α : D.Gauge ρ₀) τ t, F (gaugeAct τ α, t) = F (τ, t) := by
  intro hG hv c c' hc hc' η
  classical
  have pth : ∀ (c : D.V → 𝔾), D.IsAdmissibleInsertion ρ₀ c →
      ∃ p : ∀ u, Path (1 : 𝔾) (c u), ∀ u, u ≠ D.root →
        ∀ t, p u t ∈ Set.centralizer (D.vertexCentralizer ρ₀ u : Set 𝔾) := by
    intro c hc
    have : ∀ u, ∃ p : Path (1 : 𝔾) (c u), u ≠ D.root →
        ∀ t, p t ∈ Set.centralizer (D.vertexCentralizer ρ₀ u : Set 𝔾) := by
      intro u
      by_cases hu : u = D.root
      · exact ⟨(PathConnectedSpace.joined (1 : 𝔾) (c u)).somePath, fun h => absurd hu h⟩
      · have hj := (hv u).joinedIn 1 Set.one_mem_centralizer (c u) (hc u hu)
        exact ⟨hj.somePath, fun _ => hj.somePath_mem⟩
    choose p hp using this
    exact ⟨p, hp⟩
  obtain ⟨p, hp⟩ := pth c hc
  obtain ⟨p', hp'⟩ := pth c' hc'
  have hadm : ∀ t : unitInterval, D.IsAdmissibleInsertion ρ₀ (fun u => p u t) :=
    fun t u hu => hp u hu t
  have hadm' : ∀ t : unitInterval, D.IsAdmissibleInsertion ρ₀ (fun u => p' u t) :=
    fun t u hu => hp' u hu t
  refine ⟨⟨fun q => D.deformX ρ₀ (fun u => p u q.2) (fun u => p' u q.2) η q.1, ?_⟩, ?_, ?_, ?_⟩
  · exact continuous_deformX (fun q : D.Moduli ρ₀ × unitInterval => q.1) continuous_fst
      (fun q u => p u q.2) (fun q u => p' u q.2) (fun u => (p u).continuous.comp continuous_snd)
      (fun u => (p' u).continuous.comp continuous_snd) η
  · intro τ
    show D.deformX ρ₀ (fun u => p u 0) (fun u => p' u 0) η τ = _
    simp only [Path.source, deformX, tauVc_one', repr_x]
  · intro τ
    simp only [ContinuousMap.coe_mk, Path.target]
  · intro α τ t
    exact (gaugeInvariantDeformation (D := D) (ρ₀ := ρ₀) _ _ (hadm t) (hadm' t) η).1 α τ

end Topological

end BrownData
