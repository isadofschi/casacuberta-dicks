/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.Maps

/-!
# Brown's theorem with 2-cells

`X` is obtained from the connected `G`-graph `X₁` by attaching free... (any) `G`-orbits of 2-cells
along closed edge paths `ω_j` at `v₀` (an attaching loop based elsewhere is tethered to `v₀`).
Combinatorially, `π₁(X, v₀)` is `π₁(X₁, v₀)` modulo the normal closure of all `G`-translates of
the `ω_j`, each tethered back to `v₀` (`Pi1Comb`).  The bridge to the topological fundamental group
of a CW complex is not formalized.

## Main results
* `map_relLoops` (T1): `i` carries the relation subgroup of `π₁(X₁)` onto `⟪i(ω_j)⟫^Γ` (`wRel`).
* `wRel_le_ker` (T2): `⟪i(ω_j)⟫^Γ ≤ N = ker φ`.
* `pi1CombEquiv` (T3), **the form used in [SC25, Theorem A] and [PSC25, Thm C]**:
  `π₁(X, v₀) ≅ N / ⟪i(ω₀), …, i(ω_k)⟫^Γ`.
* `quotient_exact_sequence` (T4): `1 → π₁(X, v₀) → Γ/⟪i(ω)⟫ → G → 1`, the exact sequence of
  Brown's theorem.
-/

universe u v w s t

open CategoryTheory Quiver

set_option backward.isDefEq.respectTransparency false

namespace IsGGraph.Choices

variable {G : Type u} {X : Type v} [Group G] [Quiver.{w} X]
  [MulAction G X] [MulAction G (Edges X)] [IsGGraph G X]
variable (c : Choices.{u, v, w, s, t} G X) {J : Type*} (ω : J → pi1 (V := X) c.basepoint)

/-- The attaching loops with all their translates, tethered to `v₀`. -/
def loopSet : Set (pi1 (V := X) c.basepoint) :=
  {p | ∃ (j : J) (a : G) (q : vertex (a • c.basepoint) ⟶ vertex c.basepoint),
    p = translate a q (ω j)}

/-- The relations of `π₁(X)`: the normal closure of the translated attaching loops. -/
abbrev relLoops : Subgroup (pi1 (V := X) c.basepoint) := Subgroup.normalClosure (c.loopSet ω)

instance : (c.relLoops ω).Normal := Subgroup.normalClosure_normal

/-- **The combinatorial fundamental group of `X = X₁ ∪ (2-cells along the ω_j)`.** -/
abbrev Pi1Comb := pi1 (V := X) c.basepoint ⧸ c.relLoops ω

/-- `⟪w₀, …, w_k⟫^Γ` with `w_j = i(ω_j)`. -/
noncomputable abbrev wRel : Subgroup c.toBrownData.Γ := Subgroup.normalClosure (Set.range (c.iPres ∘ ω))

instance : (c.wRel ω).Normal := Subgroup.normalClosure_normal

/-- A translated loop is exactly a loop whose image is `Γ`-conjugate to some `i(ω_j)`. -/
theorem mem_loopSet_iff (p : pi1 (V := X) c.basepoint) :
    p ∈ c.loopSet ω ↔ ∃ (j : J) (γ : c.toBrownData.Γ), c.iPres p = γ * c.iPres (ω j) * γ⁻¹ := by
  constructor
  · rintro ⟨j, a, q, rfl⟩
    exact ⟨j, _, c.iPres_translate a q (ω j)⟩
  · rintro ⟨j, γ, h⟩
    obtain ⟨a, q, rfl, -⟩ := c.exists_eq_psi_gammaMk γ
    exact ⟨j, a, q, c.iPres_injective (h.trans (c.iPres_translate a q (ω j)).symm)⟩

theorem iPres_mem_range_of_mem_ker {γ : c.toBrownData.Γ} (h : γ ∈ c.toBrownData.φ.ker) :
    ∃ p, c.iPres p = γ := by
  rw [← c.range_iPres_eq_ker_φ] at h
  exact h

/-- Conjugating a translated loop in `Γ` gives a translated loop. -/
theorem exists_conj_mem_loopSet (γ : c.toBrownData.Γ) {p : pi1 (V := X) c.basepoint}
    (hp : p ∈ c.loopSet ω) :
    ∃ p' ∈ c.loopSet ω, c.iPres p' = γ * c.iPres p * γ⁻¹ := by
  obtain ⟨j, δ, hδ⟩ := (c.mem_loopSet_iff ω p).mp hp
  have hker : γ * c.iPres p * γ⁻¹ ∈ c.toBrownData.φ.ker := by
    have : c.iPres p ∈ c.toBrownData.φ.ker := by
      rw [← c.range_iPres_eq_ker_φ]; exact ⟨p, rfl⟩
    exact (inferInstance : (c.toBrownData.φ.ker).Normal).conj_mem _ this γ
  obtain ⟨p', hp'⟩ := c.iPres_mem_range_of_mem_ker hker
  refine ⟨p', (c.mem_loopSet_iff ω p').mpr ⟨j, γ * δ, ?_⟩, hp'⟩
  rw [hp', hδ]
  group

/-- `i(relLoops)` is normal in `Γ`. -/
theorem exists_conj_mem_relLoops (γ : c.toBrownData.Γ) {p : pi1 (V := X) c.basepoint}
    (hp : p ∈ c.relLoops ω) :
    ∃ p' ∈ c.relLoops ω, c.iPres p' = γ * c.iPres p * γ⁻¹ := by
  change p ∈ Subgroup.closure (Group.conjugatesOfSet (c.loopSet ω)) at hp
  induction hp using Subgroup.closure_induction generalizing γ with
  | mem x hx =>
    obtain ⟨b, hb, hconj⟩ := Group.mem_conjugatesOfSet_iff.mp hx
    obtain ⟨k, rfl⟩ := isConj_iff.mp hconj
    obtain ⟨p', hp', he⟩ := c.exists_conj_mem_loopSet ω (γ * c.iPres k) hb
    exact ⟨p', Subgroup.subset_normalClosure hp', by rw [he, map_mul, map_mul, map_inv]; group⟩
  | one => exact ⟨1, Subgroup.one_mem _, by simp⟩
  | mul x y _ _ hx hy =>
    obtain ⟨x', hx', ex⟩ := hx γ
    obtain ⟨y', hy', ey⟩ := hy γ
    exact ⟨x' * y', Subgroup.mul_mem _ hx' hy', by rw [map_mul, ex, ey, map_mul]; group⟩
  | inv x _ hx =>
    obtain ⟨x', hx', ex⟩ := hx γ
    exact ⟨x'⁻¹, Subgroup.inv_mem _ hx', by rw [map_inv, ex, map_inv]; group⟩

/-- (T1) **`i(relLoops) = ⟪i(ω_j)⟫^Γ`.** -/
theorem map_relLoops : (c.relLoops ω).map c.iPres = c.wRel ω := by
  apply le_antisymm
  · rw [Subgroup.map_le_iff_le_comap]
    refine Subgroup.normalClosure_le_normal fun p hp => ?_
    obtain ⟨j, γ, h⟩ := (c.mem_loopSet_iff ω p).mp hp
    change c.iPres p ∈ c.wRel ω
    rw [h]
    exact (inferInstance : (c.wRel ω).Normal).conj_mem _
      (Subgroup.subset_normalClosure ⟨j, rfl⟩) γ
  · have hN : ((c.relLoops ω).map c.iPres).Normal := by
      refine ⟨fun n hn γ => ?_⟩
      obtain ⟨p, hp, rfl⟩ := Subgroup.mem_map.mp hn
      obtain ⟨p', hp', he⟩ := c.exists_conj_mem_relLoops ω γ hp
      exact Subgroup.mem_map.mpr ⟨p', hp', he⟩
    refine Subgroup.normalClosure_le_normal ?_
    rintro _ ⟨j, rfl⟩
    exact ⟨ω j, Subgroup.subset_normalClosure ((c.mem_loopSet_iff ω (ω j)).mpr ⟨j, 1, by simp⟩),
      rfl⟩

/-- (T2) **`⟪i(ω_j)⟫^Γ ≤ N = ker φ`.** -/
theorem wRel_le_ker : c.wRel ω ≤ c.toBrownData.φ.ker := by
  rw [← c.map_relLoops ω, ← c.range_iPres_eq_ker_φ]
  exact Subgroup.map_le_range _ _

theorem mem_relLoops_of_iPres_mem {p : pi1 (V := X) c.basepoint} (hp : c.iPres p ∈ c.wRel ω) :
    p ∈ c.relLoops ω := by
  rw [← c.map_relLoops ω] at hp
  obtain ⟨p', hp', he⟩ := Subgroup.mem_map.mp hp
  rwa [← c.iPres_injective he]

theorem iPres_mem_wRel_iff (p : pi1 (V := X) c.basepoint) :
    c.iPres p ∈ c.wRel ω ↔ p ∈ c.relLoops ω :=
  ⟨c.mem_relLoops_of_iPres_mem ω, fun hp => c.map_relLoops ω ▸ Subgroup.mem_map_of_mem _ hp⟩

/-- `relLoops` corresponds to `⟪i(ω)⟫^Γ ∩ N` under `π₁(X₁) ≅ N`. -/
theorem map_iEquivKer_relLoops :
    (c.relLoops ω).map (c.iEquivKer : pi1 (V := X) c.basepoint →* c.toBrownData.φ.ker) =
      (c.wRel ω).subgroupOf c.toBrownData.φ.ker := by
  ext n
  rw [Subgroup.mem_subgroupOf, Subgroup.mem_map]
  constructor
  · rintro ⟨p, hp, rfl⟩
    change ((c.iEquivKer p : c.toBrownData.φ.ker) : c.toBrownData.Γ) ∈ _
    rw [iEquivKer_apply]
    exact (c.iPres_mem_wRel_iff ω p).mpr hp
  · intro hn
    obtain ⟨p, hp⟩ := c.iPres_mem_range_of_mem_ker n.2
    refine ⟨p, (c.iPres_mem_wRel_iff ω p).mp (hp ▸ hn), Subtype.ext ?_⟩
    change ((c.iEquivKer p : c.toBrownData.φ.ker) : c.toBrownData.Γ) = _
    rw [iEquivKer_apply, hp]

/-- (T3) **`π₁(X, v₀) ≅ N / ⟪i(ω₀), …, i(ω_k)⟫^Γ`**: the form of Brown's theorem used in
[SC25, Theorem A] and [PSC25, Thm C]. -/
noncomputable def pi1CombEquiv :
    c.Pi1Comb ω ≃* c.toBrownData.φ.ker ⧸ (c.wRel ω).subgroupOf c.toBrownData.φ.ker :=
  QuotientGroup.congr (c.relLoops ω) _ c.iEquivKer (c.map_iEquivKer_relLoops ω)

@[simp] theorem pi1CombEquiv_mk (p : pi1 (V := X) c.basepoint) :
    c.pi1CombEquiv ω (QuotientGroup.mk p) = QuotientGroup.mk (c.iEquivKer p) := rfl

/-! ### (T4) The quotient sequence `1 → π₁(X) → Γ/⟪i(ω)⟫ → G → 1` -/

/-- `φ̄ : Γ/⟪i(ω)⟫ → G`. -/
noncomputable def phiBar : c.toBrownData.Γ ⧸ c.wRel ω →* G :=
  QuotientGroup.lift (c.wRel ω) c.toBrownData.φ (c.wRel_le_ker ω)

/-- `ī : π₁(X) → Γ/⟪i(ω)⟫`. -/
noncomputable def iBar : c.Pi1Comb ω →* c.toBrownData.Γ ⧸ c.wRel ω :=
  QuotientGroup.map (c.relLoops ω) (c.wRel ω) c.iPres
    (Subgroup.map_le_iff_le_comap.mp (c.map_relLoops ω).le)

@[simp] theorem iBar_mk (p : pi1 (V := X) c.basepoint) :
    c.iBar ω (QuotientGroup.mk p) = QuotientGroup.mk (c.iPres p) := rfl

@[simp] theorem phiBar_mk (γ : c.toBrownData.Γ) :
    c.phiBar ω (QuotientGroup.mk γ) = c.toBrownData.φ γ := rfl

/-- (T4) **Brown's sequence with 2-cells**: `1 → π₁(X, v₀) → Γ/⟪i(ω)⟫ → G → 1` is exact. -/
theorem quotient_exact_sequence (hconn : IsConnectedGraph X) :
    Function.Injective (c.iBar ω) ∧ (c.iBar ω).range = (c.phiBar ω).ker ∧
      Function.Surjective (c.phiBar ω) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [injective_iff_map_eq_one]
    intro x hx
    induction x using QuotientGroup.induction_on with
    | H p =>
      rw [iBar_mk, QuotientGroup.eq_one_iff] at hx
      exact (QuotientGroup.eq_one_iff _).mpr (c.mem_relLoops_of_iPres_mem ω hx)
  · ext x
    induction x using QuotientGroup.induction_on with
    | H γ =>
      rw [MonoidHom.mem_range, MonoidHom.mem_ker, phiBar_mk]
      constructor
      · rintro ⟨y, hy⟩
        induction y using QuotientGroup.induction_on with
        | H p =>
          rw [iBar_mk, QuotientGroup.eq] at hy
          have h1 : c.toBrownData.φ ((c.iPres p)⁻¹ * γ) = 1 :=
            c.wRel_le_ker ω hy
          have h2 : c.toBrownData.φ (c.iPres p) = 1 := by
            rw [← MonoidHom.mem_ker, ← c.range_iPres_eq_ker_φ]; exact ⟨p, rfl⟩
          rwa [map_mul, map_inv, h2, inv_one, one_mul] at h1
      · intro hγ
        obtain ⟨p, hp⟩ := c.iPres_mem_range_of_mem_ker hγ
        exact ⟨QuotientGroup.mk p, by rw [iBar_mk, hp]⟩
  · intro g
    obtain ⟨γ, hγ⟩ := (c.brown_exact_sequence_pres hconn).2.2 g
    exact ⟨QuotientGroup.mk γ, hγ⟩

end IsGGraph.Choices
