/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S0.NerveLemma01Generic
import CDCompact.Shared.AlgebraicTopology.OrderComplex.QIso

/-!
# [OS02, Lemma 0.1], homology part, for a given carried map `φ`

`gnerve_qiso`: for a covering `Ec` of `Y = ⋃ Ec α` satisfying the nerve hypotheses
(`GNerveCover`: antitone, largest indices, acyclic pieces), the carried chain map
`ψ : Δ(ι) → Y` is a homology isomorphism in every degree. Its homotopy inverse is
`φ : Y → Δ(ι)`, carried by `σ ↦ Δ(ι_{≥ θ σ})`.

This is the chain-level form of the second half of [OS02, Lemma 0.1]. For a terminal subposet
`S'`, apply it to the covering restricted to `S'`; the hypotheses are inherited. The `G`-map
`f_X` of the first half is not formalized: chain maps replace it.
-/

open Finsupp CDCompact.Smith Set

namespace CDCompact.Nerve

variable {S : ℕ → Type} {d : ∀ m, (S (m + 1) →₀ ℤ) →ₗ[ℤ] (S m →₀ ℤ)}
variable {ι : Type} [PartialOrder ι]

variable (hS0 : IsEmpty (S 0)) (hdd : ∀ n x, d n (d (n + 1) x) = 0)
variable {Ec : ι → ∀ m, Set (S m)} (hE : GNerveCover d Ec)

include hS0 hdd hE in
/-- **[OS02, Lemma 0.1] (homology), for any carried `φ`.** Every chain map `φ : Y → Δ(ι)` carried by
`σ ↦ Δ(ι_{≥ θ σ})` and equal to the augmentation in degree `1` is a homology isomorphism. -/
theorem gnerve_qiso_of_carried [Unique (S 1)] [Nonempty ι] (φ : (gKφ hS0 hdd hE).CarriedMap)
    (hφ1 : ∀ x ∈ (gKφ hS0 hdd hE).sup 1,
      φ.f 1 x = Finsupp.lmapDomain ℤ ℤ (fun _ => PUnit.unit) x) :
    ∀ m, QIsoAt d (od ι) (fun n => supported ℤ ℤ (gCov Ec n)) (fun _ => ⊤) φ.f m := by
  classical
  have hall : ∀ n (x : oS ι n →₀ ℤ), x ∈ supported ℤ ℤ (univ : Set (oS ι n)) := fun n x => by
    rw [supported_univ]; exact Submodule.mem_top
  have hcov1 : gCov Ec 1 = univ := by
    obtain ⟨α⟩ := ‹Nonempty ι›
    exact eq_univ_of_subset (subset_iUnion (fun α => Ec α 1) α) (hE.one α)
  let fψ : (oS ι 1 →₀ ℤ) →ₗ[ℤ] (S 1 →₀ ℤ) := Finsupp.lmapDomain ℤ ℤ (fun _ => default)
  obtain ⟨ψ, hψ1⟩ := (gKψ hS0 hE).exists_carriedMap hS0 fψ
    (fun σ _ => by change _ ∈ ptCarrier S 1; simp [ptCarrier])
  have hψY : ∀ n x, ψ.f n x ∈ supported ℤ ℤ (gCov Ec n) := by
    intro n x
    match n with
    | 0 => exact (mem_supported ℤ _).mpr fun s _ => hS0.elim s
    | 1 => rw [hcov1, supported_univ]; exact Submodule.mem_top
    | n + 2 =>
      refine map_mem_of_supported (ψ.f (n + 2)) _ (fun σ _ => ?_) x
        (by rw [supported_univ]; exact Submodule.mem_top)
      exact supported_mono (subset_iUnion (fun α => Ec α (n + 2)) _)
        (ψ.carries (n + 2) σ (mem_univ _))
  let idMapY : (gKY hS0 hdd hE).CarriedMap :=
    { f := fun _ => LinearMap.id
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact hS0.elim σ
        | 1, _ => change _ ∈ ptCarrier S 1; simp [ptCarrier]
        | n + 2, σ =>
          change single σ 1 ∈ gΦY hE (n + 2) σ (n + 2)
          rw [gΦY_eq hE σ hσ]
          exact single_mem_supported ℤ 1 (gθ_mem hE σ hσ)
      chain := fun n x _ => rfl }
  let compMapY : (gKY hS0 hdd hE).CarriedMap :=
    { f := fun n => ψ.f n ∘ₗ φ.f n
      carries := fun n σ hσ => by
        match n, σ with
        | 0, σ => exact hS0.elim σ
        | 1, _ => change _ ∈ ptCarrier S 1; simp [ptCarrier]
        | n + 2, σ =>
          change ψ.f (n + 2) (φ.f (n + 2) (single σ 1)) ∈ gΦY hE (n + 2) σ (n + 2)
          rw [gΦY_eq hE σ hσ]
          have hφσ := φ.carries (n + 2) σ hσ
          change _ ∈ gΦφ hE (n + 2) σ (n + 2) at hφσ
          rw [gΦφ_eq hE σ hσ] at hφσ
          refine map_mem_of_supported (ψ.f (n + 2)) _ (fun τ hτ => ?_) _ hφσ
          have h := ψ.carries (n + 2) τ (mem_univ _)
          change _ ∈ supported ℤ ℤ (Ec (τ.1 0) (n + 2)) at h
          exact supported_mono (hE.anti (hτ 0) _) h
      chain := fun n x hx => by
        change d n (ψ.f (n + 1) (φ.f (n + 1) x)) = ψ.f n (φ.f n (d n x))
        exact (ψ.chain n _ (hall _ _)).trans (congrArg (ψ.f n) (φ.chain n x hx)) }
  obtain ⟨hY, hYc, hYh⟩ := Carrier.exists_homotopy idMapY compMapY (fun x _ => by
    change x = ψ.f 1 (φ.f 1 x)
    rw [hψ1, hφ1 _ (by change _ ∈ supported ℤ ℤ (gCov Ec 1); rw [hcov1, supported_univ]; exact Submodule.mem_top)]
    change x = Finsupp.mapDomain _ (Finsupp.mapDomain _ x)
    rw [← Finsupp.mapDomain_comp]
    have : (fun _ : oS ι 1 => (default : S 1)) ∘ (fun _ : S 1 => (PUnit.unit : oS ι 1)) = id :=
      funext fun s => Subsingleton.elim _ _
    exact (Finsupp.mapDomain_id).symm.trans (congrArg (Finsupp.mapDomain · x) this.symm))
  -- the two carried maps on `Δ(ι)`
  let idMap : (Kh (ι := ι)).CarriedMap :=
    { f := fun _ => LinearMap.id
      carries := fun n σ _ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, _ => change _ ∈ ptCarrier (oS ι) 1; simp [ptCarrier]
        | n + 2, σ =>
          exact single_mem_supported ℤ 1 fun i => σ.2.monotone (Fin.zero_le i)
      chain := fun n x _ => rfl }
  let compMap : (Kh (ι := ι)).CarriedMap :=
    { f := fun n => φ.f n ∘ₗ ψ.f n
      carries := fun n σ _ => by
        match n, σ with
        | 0, σ => exact isEmptyElim (α := PEmpty) σ
        | 1, _ => change _ ∈ ptCarrier (oS ι) 1; simp [ptCarrier]
        | n + 2, σ =>
          change φ.f (n + 2) (ψ.f (n + 2) (single σ 1)) ∈ supported ℤ ℤ (inP (Ici (σ.1 0)) (n + 2))
          have hψσ : ψ.f (n + 2) (single σ 1) ∈ supported ℤ ℤ (Ec (σ.1 0) (n + 2)) :=
            ψ.carries (n + 2) σ (mem_univ _)
          refine map_mem_of_supported (φ.f (n + 2)) _ (fun s hs => ?_) _ hψσ
          have hsc : s ∈ gCov Ec (n + 2) := mem_iUnion.mpr ⟨_, hs⟩
          have h := φ.carries (n + 2) s hsc
          change _ ∈ gΦφ hE (n + 2) s (n + 2) at h
          rw [gΦφ_eq hE s hsc] at h
          exact supported_mono (inP_mono (Ici_subset_Ici.mpr (gθ_max hE s hsc _ hs)) _) h
      chain := fun n x _ => by
        change od ι n (φ.f (n + 1) (ψ.f (n + 1) x)) = φ.f n (ψ.f n (od ι n x))
        exact (φ.chain n _ (hψY (n + 1) x)).trans (congrArg (φ.f n) (ψ.chain n x (hall _ x))) }
  obtain ⟨hD, -, hDh⟩ := Carrier.exists_homotopy idMap compMap (fun x _ => by
    change x = φ.f 1 (ψ.f 1 x)
    rw [hψ1, hφ1 _ (by change _ ∈ supported ℤ ℤ (gCov Ec 1); rw [hcov1, supported_univ]; exact Submodule.mem_top)]
    change x = Finsupp.mapDomain _ (Finsupp.mapDomain _ x)
    rw [← Finsupp.mapDomain_comp]
    exact (Finsupp.mapDomain_id).symm.trans (congrArg (Finsupp.mapDomain · x) (funext fun _ => rfl)))
  intro m
  refine qisoAt_of_homotopy m φ.f ψ.f hY hD (fun z _ => hψY (m + 1) z) (fun w _ => hψY (m + 2) w)
    (fun z _ => ψ.chain m z (hall _ z)) (fun w _ => ψ.chain (m + 1) w (hall _ w)) (fun x hx => ?_)
    (fun _ _ => Submodule.mem_top) (fun z hz => hYh m z hz) (fun x _ => hDh m x (hall _ x))
  refine map_mem_of_supported (hY (m + 1)) _ (fun σ hσ => ?_) x hx
  have := hYc (m + 1) σ hσ
  match m, σ, hσ, this with
  | 0, _, _, this =>
    change _ ∈ ptCarrier S 2 at this
    simp only [ptCarrier, show ¬ (2 ≤ 1) by omega, ite_false, Submodule.mem_bot] at this
    rw [this]; exact zero_mem _
  | k + 1, σ, hσ, this =>
    change _ ∈ gΦY hE (k + 2) σ (k + 3) at this
    rw [gΦY_eq hE σ hσ] at this
    exact supported_mono (subset_iUnion (fun α => Ec α (k + 3)) _) this

end CDCompact.Nerve
