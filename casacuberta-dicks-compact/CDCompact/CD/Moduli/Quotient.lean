/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.Moduli

/-!
# The gauge action on the moduli ([SC25, Thm. 5.3 (i)–(ii)])

The algebraic part of the quotient of the moduli by the gauge group. The gauge group
`ℋ = {α ∈ ∏_v C_𝔾(ρ₀(G_v)) | α_{v₀} = 1}` acts on the moduli `M = ∏_e C_𝔾(ρ₀(G_e))` on the right by
`(τ·α)_e = ρ₀(g_e) α_{w(e)}⁻¹ ρ₀(g_e)⁻¹ τ_e α_{s(e)}`. We prove:

* (i) the action is free (`gaugeAct_eq_self_iff`);
* (ii) `ρ_τ = ρ_{τ'}` iff `τ' = τ·α` for some `α ∈ ℋ` (`repr_eq_repr_iff`).

The manifold statements (iii)–(iv) use the quotient manifold theorem and are not in this file.

## Source

[SC25, Thm. 5.3 (i)–(ii)].
-/

namespace BrownData

universe u

variable {G : Type u} [Group G] {D : BrownData G}
variable {𝔾 : Type*} [Group 𝔾] {ρ₀ : G →* 𝔾}

variable (D ρ₀) in
/-- The centralizer `C_𝔾(ρ₀(G_v))` of the image of a vertex group. -/
def vertexCentralizer (v : D.V) : Subgroup 𝔾 :=
  Subgroup.centralizer (ρ₀ '' (D.Gv v : Set G))

variable (D ρ₀) in
/-- The gauge group `ℋ ≤ ∏_v C_𝔾(ρ₀(G_v))`: families with `α_{v₀} = 1`. -/
def gaugeSubgroup : Subgroup (∀ v : D.V, D.vertexCentralizer ρ₀ v) where
  carrier := {α | α D.root = 1}
  mul_mem' {a b} ha hb := by simp only [Set.mem_ofPred_eq] at *; simp [ha, hb]
  one_mem' := rfl
  inv_mem' {a} ha := by simp only [Set.mem_ofPred_eq] at *; simp [ha]

variable (D ρ₀) in
/-- The gauge group `ℋ`: families `α_v ∈ C_𝔾(ρ₀(G_v))` with `α_{v₀} = 1`. -/
abbrev Gauge : Type _ := D.gaugeSubgroup ρ₀

lemma Gauge.root_eq_one (α : D.Gauge ρ₀) : α.1 D.root = 1 := α.2

lemma vertex_commute (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v) (v : D.V) {a : G}
    (ha : a ∈ D.Gv v) : ρ₀ a * (α v : 𝔾) = (α v : 𝔾) * ρ₀ a :=
  Subgroup.mem_centralizer_iff.1 (α v).2 (ρ₀ a) ⟨a, ha, rfl⟩

/-- The new edge coordinate `ρ₀(g_e) α_{w(e)}⁻¹ ρ₀(g_e)⁻¹ τ_e α_{s(e)}`, as an element of `𝔾`. -/
def gaugeCoord (τ : D.Moduli ρ₀) (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v) (e : D.E) : 𝔾 :=
  ρ₀ (D.g e) * (α (D.tgt e) : 𝔾)⁻¹ * (ρ₀ (D.g e))⁻¹ * (τ e : 𝔾) * (α (D.src e) : 𝔾)

lemma gaugeCoord_mem (τ : D.Moduli ρ₀) (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v) (e : D.E) :
    gaugeCoord τ α e ∈ D.edgeCentralizer ρ₀ e := by
  rw [edgeCentralizer, Subgroup.mem_centralizer_iff]
  rintro _ ⟨a, ha, rfl⟩
  have h1 : ρ₀ ((D.g e)⁻¹ * a * D.g e) * (α (D.tgt e) : 𝔾) =
      (α (D.tgt e) : 𝔾) * ρ₀ ((D.g e)⁻¹ * a * D.g e) :=
    vertex_commute α (D.tgt e) (D.edge_le_tgt e a ha)
  have h2 : ρ₀ a * (τ e : 𝔾) = (τ e : 𝔾) * ρ₀ a := moduli_commute τ e ha
  have h3 : ρ₀ a * (α (D.src e) : 𝔾) = (α (D.src e) : 𝔾) * ρ₀ a :=
    vertex_commute α (D.src e) (D.edge_le_src e ha)
  simp only [map_mul, map_inv] at h1
  -- from h1: α_w⁻¹ commutes with ρ₀(g)⁻¹ ρ₀(a) ρ₀(g)
  have h1' : ρ₀ a * (ρ₀ (D.g e) * (α (D.tgt e) : 𝔾)⁻¹ * (ρ₀ (D.g e))⁻¹) =
      (ρ₀ (D.g e) * (α (D.tgt e) : 𝔾)⁻¹ * (ρ₀ (D.g e))⁻¹) * ρ₀ a := by
    have := congrArg (fun x => ρ₀ (D.g e) * (α (D.tgt e) : 𝔾)⁻¹ * x * (α (D.tgt e) : 𝔾)⁻¹ *
      (ρ₀ (D.g e))⁻¹) h1
    simp only [mul_assoc, mul_inv_cancel, mul_one] at this
    simpa [mul_assoc] using this.symm
  unfold gaugeCoord
  calc ρ₀ a * (ρ₀ (D.g e) * (α (D.tgt e) : 𝔾)⁻¹ * (ρ₀ (D.g e))⁻¹ * (τ e : 𝔾) *
        (α (D.src e) : 𝔾))
      = (ρ₀ a * (ρ₀ (D.g e) * (α (D.tgt e) : 𝔾)⁻¹ * (ρ₀ (D.g e))⁻¹)) * (τ e : 𝔾) *
          (α (D.src e) : 𝔾) := by group
    _ = (ρ₀ (D.g e) * (α (D.tgt e) : 𝔾)⁻¹ * (ρ₀ (D.g e))⁻¹) * (ρ₀ a * (τ e : 𝔾)) *
          (α (D.src e) : 𝔾) := by rw [h1']; group
    _ = (ρ₀ (D.g e) * (α (D.tgt e) : 𝔾)⁻¹ * (ρ₀ (D.g e))⁻¹) * (τ e : 𝔾) *
          (ρ₀ a * (α (D.src e) : 𝔾)) := by rw [h2]; group
    _ = _ := by rw [h3]; group

/-- **The gauge action** `τ·α` ([SC25, Thm. 5.3 (i)]). -/
def gaugeAct (τ : D.Moduli ρ₀) (α : D.Gauge ρ₀) : D.Moduli ρ₀ :=
  fun e => ⟨gaugeCoord τ α.1 e, gaugeCoord_mem τ α.1 e⟩

@[simp] lemma coe_gaugeAct (τ : D.Moduli ρ₀) (α : D.Gauge ρ₀) (e : D.E) :
    ((gaugeAct τ α e : D.edgeCentralizer ρ₀ e) : 𝔾) = gaugeCoord τ α.1 e := rfl

/-- `(τ·α)_v = α_v⁻¹ τ_v` along the spanning tree. -/
lemma tauV_gaugeAct (τ : D.Moduli ρ₀) (α : D.Gauge ρ₀) (v : D.V) :
    D.tauV ρ₀ (gaugeAct τ α) v = (α.1 v : 𝔾)⁻¹ * D.tauV ρ₀ τ v := by
  induction v using D.tree_induction with
  | hroot => simp [Gauge.root_eq_one α]
  | hstep v e h ih =>
    rw [tauV_par _ h, tauV_par _ h, ih, coe_gaugeAct, gaugeCoord, D.par_g h, D.par_tgt h]
    simp only [map_one, inv_one, one_mul, mul_one]
    group

/-- **[SC25, Thm. 5.3 (ii), ⇐]** The representation is constant on gauge orbits. -/
theorem repr_gaugeAct (τ : D.Moduli ρ₀) (α : D.Gauge ρ₀) :
    D.repr ρ₀ (gaugeAct τ α) = D.repr ρ₀ τ := by
  refine D.hom_ext (fun e => ?_) (fun v a => ?_)
  · rw [repr_x, repr_x, tauV_gaugeAct, tauV_gaugeAct, coe_gaugeAct, gaugeCoord]
    group
  · rw [repr_ι, repr_ι, tauV_gaugeAct]
    have hc := vertex_commute α.1 v a.2
    calc ((α.1 v : 𝔾)⁻¹ * D.tauV ρ₀ τ v)⁻¹ * ρ₀ (a : G) * ((α.1 v : 𝔾)⁻¹ * D.tauV ρ₀ τ v)
        = (D.tauV ρ₀ τ v)⁻¹ * ((α.1 v : 𝔾) * ρ₀ (a : G) * (α.1 v : 𝔾)⁻¹) * D.tauV ρ₀ τ v := by
          group
      _ = (D.tauV ρ₀ τ v)⁻¹ * ρ₀ (a : G) * D.tauV ρ₀ τ v := by
          rw [← hc]; group

/-- **[SC25, Thm. 5.3 (ii), ⇒]** Points with the same representation are gauge equivalent. -/
theorem exists_gaugeAct_of_repr_eq {τ τ' : D.Moduli ρ₀} (h : D.repr ρ₀ τ = D.repr ρ₀ τ') :
    ∃ α : D.Gauge ρ₀, gaugeAct τ α = τ' := by
  -- α_v = τ_v τ'_v⁻¹ centralizes ρ₀(G_v)
  have hmem : ∀ v, D.tauV ρ₀ τ v * (D.tauV ρ₀ τ' v)⁻¹ ∈ D.vertexCentralizer ρ₀ v := by
    intro v
    rw [vertexCentralizer, Subgroup.mem_centralizer_iff]
    rintro _ ⟨a, ha, rfl⟩
    have := congrArg (fun f => f (D.ι v ⟨a, ha⟩)) h
    simp only [repr_ι] at this
    have h' : D.tauV ρ₀ τ' v * (D.tauV ρ₀ τ v)⁻¹ * ρ₀ a =
        ρ₀ a * (D.tauV ρ₀ τ' v * (D.tauV ρ₀ τ v)⁻¹) := by
      have := congrArg (fun x => D.tauV ρ₀ τ' v * x * (D.tauV ρ₀ τ v)⁻¹) this
      calc D.tauV ρ₀ τ' v * (D.tauV ρ₀ τ v)⁻¹ * ρ₀ a
          = D.tauV ρ₀ τ' v * ((D.tauV ρ₀ τ v)⁻¹ * ρ₀ a * D.tauV ρ₀ τ v) *
              (D.tauV ρ₀ τ v)⁻¹ := by group
        _ = D.tauV ρ₀ τ' v * ((D.tauV ρ₀ τ' v)⁻¹ * ρ₀ a * D.tauV ρ₀ τ' v) *
              (D.tauV ρ₀ τ v)⁻¹ := by rw [this]
        _ = _ := by group
    calc ρ₀ a * (D.tauV ρ₀ τ v * (D.tauV ρ₀ τ' v)⁻¹)
        = (D.tauV ρ₀ τ v * (D.tauV ρ₀ τ' v)⁻¹) *
            ((D.tauV ρ₀ τ' v * (D.tauV ρ₀ τ v)⁻¹) * ρ₀ a) *
            (D.tauV ρ₀ τ v * (D.tauV ρ₀ τ' v)⁻¹) := by group
      _ = (D.tauV ρ₀ τ v * (D.tauV ρ₀ τ' v)⁻¹) *
            (ρ₀ a * (D.tauV ρ₀ τ' v * (D.tauV ρ₀ τ v)⁻¹)) *
            (D.tauV ρ₀ τ v * (D.tauV ρ₀ τ' v)⁻¹) := by rw [h']
      _ = _ := by group
  let α : D.Gauge ρ₀ := ⟨fun v => ⟨_, hmem v⟩, by show _ = _; ext; simp⟩
  refine ⟨α, funext fun e => Subtype.ext ?_⟩
  have hx := congrArg (fun f => f (D.x e)) h
  simp only [repr_x] at hx
  rw [coe_gaugeAct, gaugeCoord]
  show ρ₀ (D.g e) * (D.tauV ρ₀ τ (D.tgt e) * (D.tauV ρ₀ τ' (D.tgt e))⁻¹)⁻¹ * (ρ₀ (D.g e))⁻¹ *
      (τ e : 𝔾) * (D.tauV ρ₀ τ (D.src e) * (D.tauV ρ₀ τ' (D.src e))⁻¹) = (τ' e : 𝔾)
  -- solve `hx` for `τ'_e`
  have := congrArg (fun y => ρ₀ (D.g e) * D.tauV ρ₀ τ' (D.tgt e) * y⁻¹ *
    (D.tauV ρ₀ τ' (D.src e))⁻¹) hx
  calc _ = ρ₀ (D.g e) * D.tauV ρ₀ τ' (D.tgt e) *
          ((D.tauV ρ₀ τ (D.src e))⁻¹ * (τ e : 𝔾)⁻¹ * ρ₀ (D.g e) * D.tauV ρ₀ τ (D.tgt e))⁻¹ *
          (D.tauV ρ₀ τ' (D.src e))⁻¹ := by group
    _ = _ := by rw [this]; group

/-- **[SC25, Thm. 5.3 (ii)]** `ρ_τ = ρ_{τ'}` iff `τ'` is in the gauge orbit of `τ`. -/
theorem repr_eq_repr_iff (τ τ' : D.Moduli ρ₀) :
    D.repr ρ₀ τ = D.repr ρ₀ τ' ↔ ∃ α : D.Gauge ρ₀, gaugeAct τ α = τ' := by
  constructor
  · exact exists_gaugeAct_of_repr_eq
  · rintro ⟨α, rfl⟩; exact (repr_gaugeAct τ α).symm

/-- **[SC25, Thm. 5.3 (i)]** The gauge action is free. -/
theorem gaugeAct_eq_self_iff (τ : D.Moduli ρ₀) (α : D.Gauge ρ₀) :
    gaugeAct τ α = τ ↔ ∀ v, α.1 v = 1 := by
  constructor
  · intro h v
    have := tauV_gaugeAct τ α v
    rw [h] at this
    have h1 : (α.1 v : 𝔾)⁻¹ = 1 := by
      have := congrArg (· * (D.tauV ρ₀ τ v)⁻¹) this
      simpa using this.symm
    exact Subtype.ext (by simpa using h1)
  · intro h
    funext e
    apply Subtype.ext
    simp [gaugeCoord, h]

end BrownData
