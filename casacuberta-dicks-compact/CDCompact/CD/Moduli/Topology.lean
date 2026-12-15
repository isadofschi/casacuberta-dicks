/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.Quotient
import CDCompact.Shared.Geometry.Lie.ProperCompact
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Constructions
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Maps.OpenQuotient
import Mathlib.Topology.Compactness.Compact

/-!
# The topological quotient moduli ([SC25, Thm. 5.3], topological part)

The part of the quotient of the moduli by the gauge group that needs no manifold structure. Let `𝔾`
be a topological group. The moduli `M = ∏_e C_𝔾(ρ₀(G_e))` and the gauge group `ℋ` carry their
subspace and product topologies.

* The gauge action is a right action; we use the left action `α • τ = τ·α⁻¹`
  (`BrownData.instMulActionGauge`), which has the same orbits, so that the orbit space is Mathlib's
  `MulAction.orbitRel.Quotient ℋ M`. This orbit space is `M̄` (`BrownData.ModuliBar`). A left
  action of `ℋ` itself (rather than of `ℋᵐᵒᵖ`) lets the quotient manifold theorem use the Lie group
  structure of `ℋ` directly.
* The action is continuous (`BrownData.instContinuousSMulGauge`). If `𝔾` is compact and
  Hausdorff, `M` and `ℋ` are compact, the action is proper (`BrownData.properSMul_gauge`, by
  [Lee, Cor. 21.6]), and `M̄` is compact and Hausdorff.
* **Words induce continuous maps.** For every `w ∈ Γ` the map `W : M → 𝔾`, `τ ↦ ρ_τ(w)`, is
  continuous (`BrownData.continuous_repr_apply`). This follows from a general closure principle
  (`BrownData.repr_apply_of_closure`): any class of maps into `𝔾` closed under constants, products and
  inverses, and containing the coordinates `τ ↦ τ_e`, contains every `W`. The smooth version
  (`contMDiff_repr`) is the same principle.
* **(v), topological form.** `ρ̄ : M̄ → Hom(Γ, 𝔾)` is well defined and injective
  (`BrownData.reprBar`, `BrownData.reprBar_injective`, from (ii)), and `W̄ : M̄ → 𝔾` is
  continuous with `W̄ ∘ p = W` (`BrownData.continuous_WBar`).
* **Invariant homotopies descend** (`BrownData.continuous_descend_prod`): an `ℋ`-invariant
  continuous map `M × Z → Y` induces a continuous map `M̄ × Z → Y`. This is how [SC25, Lemma 5.9,
  Props. 5.10, 5.11] pass from `M` to `M̄`.

## Source

[SC25, Thm. 5.3], topological part, for any topological group.
-/

open Topology

namespace BrownData

universe u

variable {G : Type u} [Group G] {D : BrownData G}
variable {𝔾 : Type*} [Group 𝔾] {ρ₀ : G →* 𝔾}

/-! ### The gauge action as a group action -/

@[simp] lemma Gauge.coe_mul_apply (α β : D.Gauge ρ₀) (v : D.V) :
    (((α * β : D.Gauge ρ₀).1 v : D.vertexCentralizer ρ₀ v) : 𝔾) =
      (α.1 v : 𝔾) * (β.1 v : 𝔾) := rfl

@[simp] lemma Gauge.coe_one_apply (v : D.V) :
    (((1 : D.Gauge ρ₀).1 v : D.vertexCentralizer ρ₀ v) : 𝔾) = 1 := rfl

/-- The gauge action is a right action: `τ·(αβ) = (τ·α)·β`. -/
lemma gaugeAct_mul (τ : D.Moduli ρ₀) (α β : D.Gauge ρ₀) :
    gaugeAct τ (α * β) = gaugeAct (gaugeAct τ α) β := by
  funext e
  apply Subtype.ext
  simp only [coe_gaugeAct, gaugeCoord, Gauge.coe_mul_apply]
  group

lemma gaugeAct_one (τ : D.Moduli ρ₀) : gaugeAct τ 1 = τ :=
  (gaugeAct_eq_self_iff τ 1).2 fun _ => rfl

/-- The gauge action as a left action: `α • τ = τ·α⁻¹`. -/
instance instMulActionGauge : MulAction (D.Gauge ρ₀) (D.Moduli ρ₀) where
  smul α τ := gaugeAct τ α⁻¹
  one_smul τ := by change gaugeAct τ 1⁻¹ = τ; rw [inv_one, gaugeAct_one]
  mul_smul a b τ := by
    change gaugeAct τ (a * b)⁻¹ = gaugeAct (gaugeAct τ b⁻¹) a⁻¹
    rw [mul_inv_rev, gaugeAct_mul]

lemma smul_eq_gaugeAct (α : D.Gauge ρ₀) (τ : D.Moduli ρ₀) : α • τ = gaugeAct τ α⁻¹ := rfl

lemma inv_smul_eq_gaugeAct (α : D.Gauge ρ₀) (τ : D.Moduli ρ₀) : α⁻¹ • τ = gaugeAct τ α := by
  rw [smul_eq_gaugeAct, inv_inv]

variable (D ρ₀) in
/-- **The quotient moduli** `M̄ = M/ℋ`, as Mathlib's orbit space. -/
abbrev ModuliBar : Type _ := MulAction.orbitRel.Quotient (D.Gauge ρ₀) (D.Moduli ρ₀)

/-- The projection `p : M → M̄`. -/
abbrev moduliBarMk (τ : D.Moduli ρ₀) : D.ModuliBar ρ₀ :=
  Quotient.mk (MulAction.orbitRel (D.Gauge ρ₀) (D.Moduli ρ₀)) τ

lemma moduliBarMk_eq_iff {τ τ' : D.Moduli ρ₀} :
    moduliBarMk τ = moduliBarMk τ' ↔ ∃ α : D.Gauge ρ₀, gaugeAct τ' α = τ := by
  rw [Quotient.eq]
  change τ ∈ MulAction.orbit _ τ' ↔ _
  constructor
  · rintro ⟨a, rfl⟩; exact ⟨a⁻¹, rfl⟩
  · rintro ⟨α, rfl⟩; exact ⟨α⁻¹, inv_smul_eq_gaugeAct α τ'⟩

/-! ### Words induce maps: a closure principle -/

/-- **Closure principle for the maps induced by words.** Let `c : X → M` be a family of points of
the moduli, and `P` a class of maps `X → 𝔾` closed under constants, pointwise products and
inverses, and containing the coordinate maps `x ↦ (c x)_e`. Then `P` contains `x ↦ ρ_{c x}(w)`
for every `w ∈ Γ`. -/
theorem repr_apply_of_closure {X : Type*} (c : X → D.Moduli ρ₀) (P : (X → 𝔾) → Prop)
    (hconst : ∀ g : 𝔾, P fun _ => g)
    (hmul : ∀ f g : X → 𝔾, P f → P g → P fun x => f x * g x)
    (hinv : ∀ f : X → 𝔾, P f → P fun x => (f x)⁻¹)
    (hcoord : ∀ e : D.E, P fun x => ((c x e : D.edgeCentralizer ρ₀ e) : 𝔾)) (w : D.Γ) :
    P fun x => D.repr ρ₀ (c x) w := by
  have htau : ∀ v : D.V, P fun x => D.tauV ρ₀ (c x) v := by
    intro v
    induction v using D.tree_induction with
    | hroot => simpa only [tauV_root] using hconst 1
    | hstep v e h ih =>
      have hfun : (fun x => D.tauV ρ₀ (c x) v) =
          fun x => ((c x e : D.edgeCentralizer ρ₀ e) : 𝔾) * D.tauV ρ₀ (c x) (D.src e) := by
        funext x; exact tauV_par _ h
      rw [hfun]
      exact hmul _ _ (hcoord e) ih
  let S : Subgroup D.Γ :=
    { carrier := {w | P fun x => D.repr ρ₀ (c x) w}
      one_mem' := by simpa only [Set.mem_ofPred_eq, map_one] using hconst 1
      mul_mem' := fun {a b} ha hb => by
        simpa only [Set.mem_ofPred_eq, map_mul] using hmul _ _ ha hb
      inv_mem' := fun {a} ha => by
        simpa only [Set.mem_ofPred_eq, map_inv] using hinv _ ha }
  have htop : S = ⊤ := by
    refine D.eq_top_of_gens S (fun e => ?_) (fun v a => ?_)
    · change P _
      simp only [repr_x]
      exact hmul _ _ (hmul _ _ (hmul _ _ (hinv _ (htau _)) (hinv _ (hcoord e))) (hconst _))
        (htau _)
    · change P _
      simp only [repr_ι]
      exact hmul _ _ (hmul _ _ (hinv _ (htau v)) (hconst _)) (htau v)
  have : w ∈ S := htop ▸ Subgroup.mem_top w
  exact this

/-! ### Topology -/

section Topology

variable [TopologicalSpace 𝔾] [IsTopologicalGroup 𝔾]

lemma continuous_coord (e : D.E) :
    Continuous fun τ : D.Moduli ρ₀ => ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) :=
  continuous_subtype_val.comp (continuous_apply e)

/-- **Words induce continuous maps** `W : M → 𝔾`, `τ ↦ ρ_τ(w)`. -/
theorem continuous_repr_apply (w : D.Γ) : Continuous fun τ : D.Moduli ρ₀ => D.repr ρ₀ τ w :=
  repr_apply_of_closure id (fun f => Continuous f) (fun _ => continuous_const)
    (fun _ _ hf hg => hf.mul hg) (fun _ hf => hf.inv) continuous_coord w

lemma continuous_gauge_coord (v : D.V) :
    Continuous fun α : D.Gauge ρ₀ => ((α.1 v : D.vertexCentralizer ρ₀ v) : 𝔾) :=
  continuous_subtype_val.comp ((continuous_apply v).comp continuous_subtype_val)

/-- The gauge action is continuous. -/
instance instContinuousSMulGauge : ContinuousSMul (D.Gauge ρ₀) (D.Moduli ρ₀) where
  continuous_smul := by
    refine continuous_pi fun e => Continuous.subtype_mk ?_ _
    have hα : ∀ v, Continuous fun p : D.Gauge ρ₀ × D.Moduli ρ₀ =>
        ((p.1⁻¹.1 v : D.vertexCentralizer ρ₀ v) : 𝔾) := fun v =>
      (continuous_gauge_coord v).comp (continuous_inv.comp continuous_fst)
    change Continuous fun p : D.Gauge ρ₀ × D.Moduli ρ₀ => gaugeCoord p.2 p.1⁻¹.1 e
    unfold gaugeCoord
    exact ((((continuous_const.mul (hα _).inv).mul continuous_const).mul
      ((continuous_coord e).comp continuous_snd)).mul (hα _))

/-- The projection `p : M → M̄` is an open quotient map. -/
lemma isOpenQuotientMap_moduliBarMk :
    IsOpenQuotientMap (moduliBarMk : D.Moduli ρ₀ → D.ModuliBar ρ₀) :=
  MulAction.isOpenQuotientMap_quotientMk

/-! ### `ρ̄` and `W̄` -/

/-- **`ρ̄ : M̄ → Hom(Γ, 𝔾)`** ([SC25, Thm. 5.3 (v)]). -/
def reprBar (x : D.ModuliBar ρ₀) : D.Γ →* 𝔾 :=
  Quotient.liftOn x (D.repr ρ₀) fun a b h => by
    obtain ⟨g, rfl⟩ := h
    exact repr_gaugeAct b g⁻¹

@[simp] lemma reprBar_mk (τ : D.Moduli ρ₀) : reprBar (moduliBarMk τ) = D.repr ρ₀ τ := rfl

/-- `ρ̄` is injective ([SC25, Thm. 5.3 (ii)]): `M̄` is a set of representations of `Γ`. -/
theorem reprBar_injective : Function.Injective (reprBar : D.ModuliBar ρ₀ → D.Γ →* 𝔾) := by
  rintro ⟨τ⟩ ⟨τ'⟩ h
  obtain ⟨α, hα⟩ := (repr_eq_repr_iff τ' τ).1 h.symm
  exact moduliBarMk_eq_iff.2 ⟨α, hα⟩

/-- The map `W̄ : M̄ → 𝔾` induced by a word `w`. -/
def WBar (w : D.Γ) (x : D.ModuliBar ρ₀) : 𝔾 := reprBar x w

@[simp] lemma WBar_mk (w : D.Γ) (τ : D.Moduli ρ₀) : WBar w (moduliBarMk τ) = D.repr ρ₀ τ w := rfl

/-- **`W̄` is continuous**, and `W̄ ∘ p = W` (`WBar_mk`). -/
theorem continuous_WBar (w : D.Γ) : Continuous (WBar w : D.ModuliBar ρ₀ → 𝔾) :=
  isOpenQuotientMap_moduliBarMk.isQuotientMap.continuous_iff.2 (continuous_repr_apply w)

/-! ### Descent of invariant homotopies -/

/-- The map `M̄ × Z → Y` induced by a gauge-invariant map `M × Z → Y`. -/
def descendProd {Z Y : Type*} (H : D.Moduli ρ₀ × Z → Y)
    (hH : ∀ (α : D.Gauge ρ₀) τ z, H (gaugeAct τ α, z) = H (τ, z)) (q : D.ModuliBar ρ₀ × Z) : Y :=
  Quotient.liftOn q.1 (fun τ => H (τ, q.2)) fun a b h => by
    obtain ⟨g, rfl⟩ := h
    exact hH g⁻¹ b q.2

@[simp] lemma descendProd_mk {Z Y : Type*} (H : D.Moduli ρ₀ × Z → Y)
    (hH : ∀ (α : D.Gauge ρ₀) τ z, H (gaugeAct τ α, z) = H (τ, z)) (τ : D.Moduli ρ₀) (z : Z) :
    descendProd H hH (moduliBarMk τ, z) = H (τ, z) := rfl

/-- **Invariant homotopies descend.** A gauge-invariant continuous map `M × Z → Y` induces a
continuous map `M̄ × Z → Y`. With `Z = [0, 1]`, a gauge-invariant homotopy between maps `M → Y`
is a homotopy between the induced maps `M̄ → Y`. -/
theorem continuous_descendProd {Z Y : Type*} [TopologicalSpace Z] [TopologicalSpace Y]
    (H : D.Moduli ρ₀ × Z → Y) (hc : Continuous H)
    (hH : ∀ (α : D.Gauge ρ₀) τ z, H (gaugeAct τ α, z) = H (τ, z)) :
    Continuous (descendProd H hH) := by
  have hq : IsOpenQuotientMap (Prod.map (moduliBarMk : D.Moduli ρ₀ → D.ModuliBar ρ₀) (id : Z → Z)) :=
    isOpenQuotientMap_moduliBarMk.prodMap IsOpenQuotientMap.id
  exact hq.isQuotientMap.continuous_iff.2 hc

/-! ### Compactness and properness -/

section Closed

variable [T2Space 𝔾]

lemma isClosed_edgeCentralizer (e : D.E) : IsClosed (D.edgeCentralizer ρ₀ e : Set 𝔾) :=
  Set.isClosed_centralizer _

lemma isClosed_vertexCentralizer (v : D.V) : IsClosed (D.vertexCentralizer ρ₀ v : Set 𝔾) :=
  Set.isClosed_centralizer _

lemma isClosed_gaugeSubgroup :
    IsClosed (D.gaugeSubgroup ρ₀ : Set (∀ v : D.V, D.vertexCentralizer ρ₀ v)) :=
  isClosed_eq (continuous_apply D.root) continuous_const

end Closed

/-- The gauge action is free. -/
lemma gauge_smul_eq_self_iff (α : D.Gauge ρ₀) (τ : D.Moduli ρ₀) : α • τ = τ ↔ α = 1 := by
  rw [smul_eq_gaugeAct, gaugeAct_eq_self_iff]
  constructor
  · intro h
    have : α⁻¹ = 1 := Subtype.ext (funext h)
    exact inv_eq_one.1 this
  · rintro rfl v; rw [inv_one]; rfl

section Compact

variable [CompactSpace 𝔾] [T2Space 𝔾]

instance (e : D.E) : CompactSpace (D.edgeCentralizer ρ₀ e) :=
  isCompact_iff_compactSpace.1 (isClosed_edgeCentralizer e).isCompact

instance (v : D.V) : CompactSpace (D.vertexCentralizer ρ₀ v) :=
  isCompact_iff_compactSpace.1 (isClosed_vertexCentralizer v).isCompact

/-- The moduli `M` is compact. -/
instance : CompactSpace (D.Moduli ρ₀) := inferInstance

/-- The gauge group `ℋ` is compact (for `𝔾` compact). -/
instance : CompactSpace (D.Gauge ρ₀) :=
  isCompact_iff_compactSpace.1 isClosed_gaugeSubgroup.isCompact

/-- **The gauge action is proper** ([SC25, Thm. 5.3 (iii)], via [Lee, Cor. 21.6]). -/
instance properSMul_gauge : ProperSMul (D.Gauge ρ₀) (D.Moduli ρ₀) :=
  CDCompact.properSMul_of_compactSpace _ _

/-- `M̄` is Hausdorff. -/
instance : T2Space (D.ModuliBar ρ₀) := inferInstance

/-- `M̄` is compact. -/
instance : CompactSpace (D.ModuliBar ρ₀) := Quotient.compactSpace

end Compact

end Topology

end BrownData
