/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Basic

/-!
# Basic API for equivariant homotopies

Reflexivity, symmetry, transitivity and compatibility with composition for `GHomotopy`,
`GHomotopic` and `GHomotopyEquiv`; the forgetful map to ordinary homotopy equivalences; the
fact that each stage of a `G`-homotopy is a `G`-map and that the track of a point `x` lies in the
fixed set of its stabilizer.
-/

open Set Topology

namespace CDCompact.Equivariant

variable (G : Type*) [Group G] {α β γ δ : Type*} [TopologicalSpace α] [TopologicalSpace β]
  [TopologicalSpace γ] [TopologicalSpace δ] [MulAction G α] [MulAction G β] [MulAction G γ]
  [MulAction G δ]

/-! ### `G`-maps -/

theorem IsGMap.id : IsGMap G (ContinuousMap.id α) := fun _ _ => rfl

variable {G}

theorem IsGMap.comp {f : C(α, β)} {k : C(β, γ)} (hk : IsGMap G k) (hf : IsGMap G f) :
    IsGMap G (k.comp f) := fun g x => by
  show k (f (g • x)) = g • k (f x)
  rw [hf g x, hk g]

/-! ### `G`-homotopies -/

namespace GHomotopy

theorem map_smul {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) (t : unitInterval) (g : G) (x : α) :
    H.toHomotopy (t, g • x) = g • H.toHomotopy (t, x) := H.map_smul' t g x

/-- The left end of a `G`-homotopy is a `G`-map. -/
theorem isGMap_left {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) : IsGMap G f₀ := fun g x => by
  have := H.map_smul 0 g x
  simpa using this

/-- The right end of a `G`-homotopy is a `G`-map. -/
theorem isGMap_right {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) : IsGMap G f₁ := fun g x => by
  have := H.map_smul 1 g x
  simpa using this

/-- Build a `G`-homotopy from a homotopy that is equivariant. -/
def mk' {f₀ f₁ : C(α, β)} (H : ContinuousMap.Homotopy f₀ f₁)
    (h : ∀ (t : unitInterval) (g : G) (x : α), H (t, g • x) = g • H (t, x)) :
    GHomotopy G f₀ f₁ where
  toHomotopy := H
  map_smul' := h

/-- The constant `G`-homotopy of a `G`-map. -/
def refl (f : C(α, β)) (hf : IsGMap G f) : GHomotopy G f f :=
  mk' (ContinuousMap.Homotopy.refl f) fun _ g x => by
    simpa using hf g x

/-- Reversed `G`-homotopy. -/
def symm {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) : GHomotopy G f₁ f₀ :=
  mk' H.toHomotopy.symm fun t g x => by
    simp only [ContinuousMap.Homotopy.symm_apply]
    exact H.map_smul _ g x

/-- Concatenated `G`-homotopy. -/
noncomputable def trans {f₀ f₁ f₂ : C(α, β)} (H : GHomotopy G f₀ f₁) (K : GHomotopy G f₁ f₂) :
    GHomotopy G f₀ f₂ :=
  mk' (H.toHomotopy.trans K.toHomotopy) fun t g x => by
    simp only [ContinuousMap.Homotopy.trans_apply]
    split_ifs
    · exact H.map_smul _ g x
    · exact K.map_smul _ g x

/-- Post-composition of a `G`-homotopy with a `G`-map. -/
def compLeft {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) (k : C(β, γ)) (hk : IsGMap G k) :
    GHomotopy G (k.comp f₀) (k.comp f₁) :=
  mk'
    { toFun := fun p => k (H.toHomotopy p)
      continuous_toFun := k.continuous.comp H.toHomotopy.continuous
      map_zero_left := fun x => by simp
      map_one_left := fun x => by simp }
    fun t g x => by
      show k (H.toHomotopy (t, g • x)) = g • k (H.toHomotopy (t, x))
      rw [H.map_smul, hk]

/-- Pre-composition of a `G`-homotopy with a `G`-map. -/
def compRight {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) (k : C(γ, α)) (hk : IsGMap G k) :
    GHomotopy G (f₀.comp k) (f₁.comp k) :=
  mk'
    { toFun := fun p => H.toHomotopy (p.1, k p.2)
      continuous_toFun :=
        H.toHomotopy.continuous.comp (continuous_fst.prodMk (k.continuous.comp continuous_snd))
      map_zero_left := fun x => by simp
      map_one_left := fun x => by simp }
    fun t g x => by
      show H.toHomotopy (t, k (g • x)) = g • H.toHomotopy (t, k x)
      rw [hk g x, H.map_smul]

/-- The stage `t` of a `G`-homotopy. -/
def stage {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) (t : unitInterval) : C(α, β) :=
  ⟨fun x => H.toHomotopy (t, x),
    H.toHomotopy.continuous.comp (continuous_const.prodMk continuous_id)⟩

theorem stage_apply {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) (t : unitInterval) (x : α) :
    H.stage t x = H.toHomotopy (t, x) := rfl

/-- Each stage of a `G`-homotopy is a `G`-map. -/
theorem isGMap_stage {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) (t : unitInterval) :
    IsGMap G (H.stage t) := fun g x => H.map_smul t g x

/-- The track of `x` under a `G`-homotopy is fixed by the stabilizer of `x`. -/
theorem smul_eq_of_mem_stabilizer {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) (t : unitInterval)
    (x : α) (g : G) (hg : g ∈ MulAction.stabilizer G x) :
    g • H.toHomotopy (t, x) = H.toHomotopy (t, x) := by
  rw [← H.map_smul, MulAction.mem_stabilizer_iff.mp hg]

theorem mem_fixedPts_stabilizer {f₀ f₁ : C(α, β)} (H : GHomotopy G f₀ f₁) (t : unitInterval)
    (x : α) : H.toHomotopy (t, x) ∈ fixedPts G (MulAction.stabilizer G x) :=
  fun g hg => H.smul_eq_of_mem_stabilizer t x g hg

end GHomotopy

/-! ### `G`-homotopic maps -/

namespace GHomotopic

theorem refl {f : C(α, β)} (hf : IsGMap G f) : GHomotopic G f f :=
  ⟨GHomotopy.refl f hf⟩

theorem symm {f₀ f₁ : C(α, β)} (h : GHomotopic G f₀ f₁) : GHomotopic G f₁ f₀ :=
  h.map GHomotopy.symm

theorem trans {f₀ f₁ f₂ : C(α, β)} (h₁ : GHomotopic G f₀ f₁) (h₂ : GHomotopic G f₁ f₂) :
    GHomotopic G f₀ f₂ :=
  ⟨h₁.some.trans h₂.some⟩

theorem isGMap_left {f₀ f₁ : C(α, β)} (h : GHomotopic G f₀ f₁) : IsGMap G f₀ :=
  h.some.isGMap_left

theorem isGMap_right {f₀ f₁ : C(α, β)} (h : GHomotopic G f₀ f₁) : IsGMap G f₁ :=
  h.some.isGMap_right

theorem compLeft {f₀ f₁ : C(α, β)} (h : GHomotopic G f₀ f₁) (k : C(β, γ)) (hk : IsGMap G k) :
    GHomotopic G (k.comp f₀) (k.comp f₁) :=
  h.map fun H => H.compLeft k hk

theorem compRight {f₀ f₁ : C(α, β)} (h : GHomotopic G f₀ f₁) (k : C(γ, α)) (hk : IsGMap G k) :
    GHomotopic G (f₀.comp k) (f₁.comp k) :=
  h.map fun H => H.compRight k hk

/-- Composition of `G`-homotopic `G`-maps. -/
theorem comp {f₀ f₁ : C(α, β)} {g₀ g₁ : C(β, γ)} (hf : GHomotopic G f₀ f₁)
    (hg : GHomotopic G g₀ g₁) : GHomotopic G (g₀.comp f₀) (g₁.comp f₁) :=
  (hg.compRight f₀ hf.isGMap_left).trans (hf.compLeft g₁ hg.isGMap_right)

end GHomotopic

/-! ### `G`-homotopy equivalences -/

namespace GHomotopyEquiv

variable (G α)

/-- The identity `G`-homotopy equivalence. -/
def refl : GHomotopyEquiv G α α where
  toFun := ContinuousMap.id α
  invFun := ContinuousMap.id α
  isGMap_toFun := IsGMap.id G
  isGMap_invFun := IsGMap.id G
  left_inv := GHomotopic.refl (IsGMap.id G)
  right_inv := GHomotopic.refl (IsGMap.id G)

variable {G α}

/-- The inverse `G`-homotopy equivalence. -/
def symm (e : GHomotopyEquiv G α β) : GHomotopyEquiv G β α where
  toFun := e.invFun
  invFun := e.toFun
  isGMap_toFun := e.isGMap_invFun
  isGMap_invFun := e.isGMap_toFun
  left_inv := e.right_inv
  right_inv := e.left_inv

/-- Composite of `G`-homotopy equivalences. -/
noncomputable def trans (e₁ : GHomotopyEquiv G α β) (e₂ : GHomotopyEquiv G β γ) :
    GHomotopyEquiv G α γ where
  toFun := e₂.toFun.comp e₁.toFun
  invFun := e₁.invFun.comp e₂.invFun
  isGMap_toFun := e₂.isGMap_toFun.comp e₁.isGMap_toFun
  isGMap_invFun := e₁.isGMap_invFun.comp e₂.isGMap_invFun
  left_inv :=
    ((e₂.left_inv.compLeft e₁.invFun e₁.isGMap_invFun).compRight e₁.toFun e₁.isGMap_toFun).trans
      e₁.left_inv
  right_inv :=
    ((e₁.right_inv.compLeft e₂.toFun e₂.isGMap_toFun).compRight e₂.invFun e₂.isGMap_invFun).trans
      e₂.right_inv

/-- Forget the equivariance. -/
def toHomotopyEquiv (e : GHomotopyEquiv G α β) : ContinuousMap.HomotopyEquiv α β where
  toFun := e.toFun
  invFun := e.invFun
  left_inv := e.left_inv.map GHomotopy.toHomotopy
  right_inv := e.right_inv.map GHomotopy.toHomotopy

end GHomotopyEquiv

namespace GHomotopyEquivalent

variable (G α)

theorem refl : GHomotopyEquivalent G α α := ⟨GHomotopyEquiv.refl G α⟩

variable {G α}

theorem symm (h : GHomotopyEquivalent G α β) : GHomotopyEquivalent G β α := h.map .symm

theorem trans (h₁ : GHomotopyEquivalent G α β) (h₂ : GHomotopyEquivalent G β γ) :
    GHomotopyEquivalent G α γ :=
  ⟨h₁.some.trans h₂.some⟩

end GHomotopyEquivalent

/-- Equivariantly homeomorphic spaces are `G`-homotopy equivalent. -/
theorem GHomeomorphic.gHomotopyEquivalent (h : GHomeomorphic G α β) :
    GHomotopyEquivalent G α β := by
  obtain ⟨e, he⟩ := h
  have hsymm : IsGMap G (e.symm : C(β, α)) := fun g y => by
    apply e.injective
    simp [he]
  refine ⟨GHomotopyEquiv.mk (e : C(α, β)) (e.symm : C(β, α)) he hsymm ?_ ?_⟩
  · have : (e.symm : C(β, α)).comp (e : C(α, β)) = ContinuousMap.id α := by
      ext x; simp
    rw [this]; exact GHomotopic.refl (IsGMap.id G)
  · have : (e : C(α, β)).comp (e.symm : C(β, α)) = ContinuousMap.id β := by
      ext x; simp
    rw [this]; exact GHomotopic.refl (IsGMap.id G)

end CDCompact.Equivariant
