/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.Shared.AlgebraicTopology.Smith.Reorient
import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Topology.CWComplex.Classical.Subcomplex

/-!
# Equivariant maps, homotopies and homotopy equivalences

Equivariant homotopies ([SC25, Def. 3.2]). For a group `G` acting on topological spaces `α`
and `β` (in practice the subtypes `↥C` of `G`-CW complexes):

* `IsGMap G f`: `f (g • x) = g • f x`;
* `GHomotopy G f₀ f₁`: a homotopy `H` with `H (t, g • x) = g • H (t, x)`;
* `GHomotopic`, `GHomotopicRel` (rel a subset);
* `GHomotopyEquiv G α β` and `GHomotopyEquivalent G α β`.

Also: `fixedPts H Y` (the points of a `G`-space fixed by `H`), invariant subcomplexes and the
restricted action on them (`IsInvariantSubcomplex`, `subAction`), and the isotropy group of a cell
of an admissible action (`cellStab`).
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact.Equivariant

section Maps

variable (G : Type*) [Group G] {α β γ : Type*} [TopologicalSpace α] [TopologicalSpace β]
  [TopologicalSpace γ] [MulAction G α] [MulAction G β] [MulAction G γ]

/-- A `G`-map: an equivariant continuous map. -/
def IsGMap (f : C(α, β)) : Prop := ∀ (g : G) (x : α), f (g • x) = g • f x

/-- A `G`-homotopy between `f₀` and `f₁`: a homotopy through equivariant maps. -/
structure GHomotopy (f₀ f₁ : C(α, β)) extends ContinuousMap.Homotopy f₀ f₁ where
  map_smul' : ∀ (t : unitInterval) (g : G) (x : α), toFun (t, g • x) = g • toFun (t, x)

/-- `f₀` and `f₁` are `G`-homotopic. -/
def GHomotopic (f₀ f₁ : C(α, β)) : Prop := Nonempty (GHomotopy G f₀ f₁)

/-- `f₀` and `f₁` are `G`-homotopic relative to `S`: there is a `G`-homotopy fixed on `S`. -/
def GHomotopicRel (f₀ f₁ : C(α, β)) (S : Set α) : Prop :=
  ∃ H : GHomotopy G f₀ f₁, ∀ (t : unitInterval), ∀ x ∈ S, H.toHomotopy (t, x) = f₀ x

/-- A `G`-homotopy equivalence: `G`-maps both ways whose composites are `G`-homotopic to the
identities. -/
structure GHomotopyEquiv (α β : Type*) [TopologicalSpace α] [TopologicalSpace β]
    [MulAction G α] [MulAction G β] where
  toFun : C(α, β)
  invFun : C(β, α)
  isGMap_toFun : IsGMap G toFun
  isGMap_invFun : IsGMap G invFun
  left_inv : GHomotopic G (invFun.comp toFun) (ContinuousMap.id α)
  right_inv : GHomotopic G (toFun.comp invFun) (ContinuousMap.id β)

/-- `α` and `β` are `G`-homotopy equivalent. -/
def GHomotopyEquivalent (α β : Type*) [TopologicalSpace α] [TopologicalSpace β]
    [MulAction G α] [MulAction G β] : Prop :=
  Nonempty (GHomotopyEquiv G α β)

/-- `α` and `β` are equivariantly homeomorphic. -/
def GHomeomorphic (α β : Type*) [TopologicalSpace α] [TopologicalSpace β]
    [MulAction G α] [MulAction G β] : Prop :=
  ∃ e : α ≃ₜ β, ∀ (g : G) (x : α), e (g • x) = g • e x

/-- The points of `Y` fixed by every element of `H`. -/
def fixedPts {Y : Type*} [MulAction G Y] (H : Subgroup G) : Set Y :=
  {y | ∀ h ∈ H, h • y = y}

end Maps

section Subcomplex

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]
  {C : Set X} [CWComplex C] [MulAction G C]

/-- A subcomplex `A` of `C` is `G`-invariant. -/
def IsInvariantSubcomplex (G : Type) [Group G] [MulAction G C] (A : CWComplex.Subcomplex C) :
    Prop :=
  ∀ (g : G) (x : C), (x : X) ∈ (A : Set X) → ((g • x : C) : X) ∈ (A : Set X)

/-- A point of an invariant subcomplex as a point of `C`. -/
def subToC (A : CWComplex.Subcomplex C) (z : (A : Set X)) : C :=
  ⟨z.1, A.subset_complex z.2⟩

/-- The restricted action of `G` on an invariant subcomplex. -/
@[reducible] def subAction (A : CWComplex.Subcomplex C) (hA : IsInvariantSubcomplex G A) :
    MulAction G (A : Set X) where
  smul g z := ⟨((g • subToC A z : C) : X), hA g _ z.2⟩
  one_smul z := Subtype.ext (by
    show ((1 • subToC A z : C) : X) = z
    simp [subToC])
  mul_smul g h z := Subtype.ext (by
    show (((g * h) • subToC A z : C) : X) = ((g • subToC A ⟨((h • subToC A z : C) : X), _⟩ : C) : X)
    rw [mul_smul]; rfl)

/-- The isotropy group of a cell of an admissible action: the elements carrying the open cell to
itself (equivalently, fixing it pointwise). -/
noncomputable def cellStab (hadm : IsAdmissibleAction G C) {n : ℕ} (j : cell C n) : Subgroup G :=
  @MulAction.stabilizer G (cell C n) _ (Smith.cellAction hadm n) j

end Subcomplex

end CDCompact.Equivariant
