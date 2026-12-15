/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.OrderComplex.VertexCarrier

/-!
# [OS02, Lemma 0.1], homology part, for abstract based complexes

Let `(S, d)` be an augmented based complex in shifted indexing (`S 0` empty, `S 1` a point,
`d ∘ d = 0`), `ι` a nonempty poset and `Ec : ι → (cell sets)` a covering of `Y = ⋃ Ec α`
(`gCov`) satisfying the hypotheses of [OS02, Lemma 0.1] (`GNerveCover`): each `Ec α` is a
subcomplex, `α ≤ β → Ec β ⊆ Ec α` ([OS02, 0.1(a)]), every cell of `Y` has a largest index
([OS02, 0.1(b)]), and every `Ec α` is acyclic. Then `Y` and the order complex `Δ(ι)` are exact in
the same degrees (`exactAt_gnerve`, `exactAt_gnerve_rev`).

The proof differs from [OS02] (Mayer–Vietoris induction over terminal subposets): it uses acyclic
carriers (`Carrier`):
* `ψ : Δ(ι) → Y`, carried by `a₀ < ⋯ < aₙ ↦ Ec a₀` (`gKψ`);
* `φ : Y → Δ(ι)`, carried by `σ ↦ Δ(ι_{≥ θ σ})`, where `θ σ` is the largest index containing
  `σ` (`gKφ`);
* `φ ∘ ψ ≃ id`, carried by the cones `Δ(ι_{≥ a₀})` (`Kh`), and `ψ ∘ φ ≃ id`, carried by
  `σ ↦ Ec (θ σ)` (`gKY`).

The CW case is `exactAt_nerve` (`OS/S0/NerveLemma01CW.lean`); the homology isomorphism itself is
`gnerve_qiso` (`OS/S0/NerveLemma01.lean`).
-/

open Finsupp CDCompact.Smith Set

namespace CDCompact.Nerve

variable {S : ℕ → Type} (d : ∀ m, (S (m + 1) →₀ ℤ) →ₗ[ℤ] (S m →₀ ℤ))
variable {ι : Type} [PartialOrder ι]

/-- The cells of the union of a covering. -/
def gCov (Ec : ι → ∀ m, Set (S m)) (m : ℕ) : Set (S m) := ⋃ α, Ec α m

/-- The hypotheses of the nerve lemma for a covering `Ec` of a subcomplex of `(S, d)`. -/
structure GNerveCover (Ec : ι → ∀ m, Set (S m)) : Prop where
  anti : ∀ {α β : ι}, α ≤ β → ∀ m, Ec β m ⊆ Ec α m
  one : ∀ α, Ec α 1 = univ
  closed : ∀ α m (σ : S (m + 1)), σ ∈ Ec α (m + 1) → d m (single σ 1) ∈ supported ℤ ℤ (Ec α m)
  max : ∀ n (s : S (n + 2)), s ∈ gCov Ec (n + 2) →
    ∃ α, s ∈ Ec α (n + 2) ∧ ∀ β, s ∈ Ec β (n + 2) → β ≤ α
  acyc : ∀ α m, ExactAt d (fun n => supported ℤ ℤ (Ec α n)) m

section GNerve

variable {d} (hS0 : IsEmpty (S 0))
variable (hdd : ∀ n x, d n (d (n + 1) x) = 0)
variable {Ec : ι → ∀ m, Set (S m)} (hE : GNerveCover d Ec)

/-! ### `ψ : Δ(ι) → S` -/

/-- The carrier of `ψ`. -/
noncomputable def gΦψ (Ec : ι → ∀ m, Set (S m)) : ∀ n, oS ι n → ∀ m, Submodule ℤ (S m →₀ ℤ)
  | 0, _ => fun _ => ⊥
  | 1, _ => ptCarrier S
  | _ + 2, σ => fun m => supported ℤ ℤ (Ec (σ.1 0) m)

include hS0 hE in
/-- The carrier for `ψ`. -/
noncomputable def gKψ : Carrier (oS ι) S where
  dS := od ι
  dT := d
  A := fun _ => univ
  Φ := gΦψ Ec
  dS_dS := od_od
  A_closed := fun _ _ _ => by rw [supported_univ]; exact Submodule.mem_top
  exact := fun n σ _ m => hE.acyc (σ.1 0) m
  mono := fun n σ _ τ hτ m hm => by
    match n, σ, τ with
    | 0, _, τ => exact isEmptyElim (α := PEmpty) τ
    | 1, σ, τ =>
      exact ptCarrier_le (M := S) hS0
        (by change supported ℤ ℤ (Ec _ 1) = ⊤; rw [hE.one, supported_univ]) m hm
    | n + 2, σ, τ =>
      have hτ' : τ ∈ (bdChain (σ : Chain ι (n + 1))).support := by
        rwa [od_two_single, one_smul] at hτ
      obtain ⟨i, rfl⟩ := mem_support_bdChain hτ'
      exact supported_mono (hE.anti (face_zero_ge σ i) m)

/-! ### `φ : Y → Δ(ι)` -/

/-- The largest index of a cell of `Y`. -/
noncomputable def gθ {n : ℕ} (s : S (n + 2)) (hs : s ∈ gCov Ec (n + 2)) : ι :=
  Classical.choose (hE.max n s hs)

lemma gθ_mem {n : ℕ} (s : S (n + 2)) (hs : s ∈ gCov Ec (n + 2)) : s ∈ Ec (gθ hE s hs) (n + 2) :=
  (Classical.choose_spec (hE.max n s hs)).1

lemma gθ_max {n : ℕ} (s : S (n + 2)) (hs : s ∈ gCov Ec (n + 2)) (β : ι)
    (hβ : s ∈ Ec β (n + 2)) : β ≤ gθ hE s hs :=
  (Classical.choose_spec (hE.max n s hs)).2 β hβ

open Classical in
/-- The carrier of `φ`. -/
noncomputable def gΦφ : ∀ n, S n → ∀ m, Submodule ℤ (oS ι m →₀ ℤ)
  | 0, _ => fun _ => ⊥
  | 1, _ => ptCarrier (oS ι)
  | n + 2, s => fun m =>
    if h : s ∈ gCov Ec (n + 2) then supported ℤ ℤ (inP (Ici (gθ hE s h)) m) else ⊥

lemma gΦφ_eq {n : ℕ} (s : S (n + 2)) (hs : s ∈ gCov Ec (n + 2)) (m : ℕ) :
    gΦφ hE (n + 2) s m = supported ℤ ℤ (inP (Ici (gθ hE s hs)) m) := by
  simp only [gΦφ, hs, ↓reduceDIte]

include hE in
lemma g_single_mem_cov (n : ℕ) (σ : S (n + 1)) (hσ : σ ∈ gCov Ec (n + 1)) :
    d n (single σ 1) ∈ supported ℤ ℤ (gCov Ec n) := by
  obtain ⟨_, ⟨α, rfl⟩, hα⟩ := hσ
  exact supported_mono (subset_iUnion (fun α => Ec α n) α) (hE.closed α n σ hα)

include hS0 hdd in
/-- The carrier for `φ`. -/
noncomputable def gKφ : Carrier S (oS ι) where
  dS := d
  dT := od ι
  A := gCov Ec
  Φ := gΦφ hE
  dS_dS := hdd
  A_closed := fun n σ hσ => g_single_mem_cov hE n σ hσ
  exact := fun n σ hσ m => by
    have : (fun m => gΦφ hE (n + 2) σ m) = fun m => supported ℤ ℤ (inP (Ici (gθ hE σ hσ)) m) :=
      funext fun m => gΦφ_eq hE σ hσ m
    change ExactAt (od ι) (fun m => gΦφ hE (n + 2) σ m) m
    rw [this]
    exact exactAt_cone (a := gθ hE σ hσ) (Set.mem_Ici.mpr le_rfl) (fun _ h => h) m
  mono := fun n σ hσ τ hτ m hm => by
    match n, σ, τ with
    | 0, _, τ => exact hS0.elim τ
    | 1, σ, τ =>
      exact ptCarrier_le (M := oS ι) (inferInstanceAs (IsEmpty PEmpty))
        (by rw [show gΦφ hE 2 σ 1 = _ from gΦφ_eq hE σ hσ 1]; exact supported_univ) m hm
    | n + 2, σ, τ =>
      have hτE : τ ∈ Ec (gθ hE σ hσ) (n + 2) :=
        (mem_supported ℤ _).mp (hE.closed _ (n + 2) σ (gθ_mem hE σ hσ)) hτ
      have hτc : τ ∈ gCov Ec (n + 2) := mem_iUnion.mpr ⟨_, hτE⟩
      have hle : gθ hE σ hσ ≤ gθ hE τ hτc := gθ_max hE τ hτc _ hτE
      rw [gΦφ_eq hE τ hτc, gΦφ_eq hE σ hσ]
      exact supported_mono (inP_mono (Ici_subset_Ici.mpr hle) m)

/-! ### Assembly -/

include hS0 hdd hE in
/-- **The nerve lemma for abstract based complexes.** If the chains of `Y = ⋃ Ec α` are exact
in degree `m`, so are the chains of the order complex `Δ(ι)`. -/
theorem exactAt_gnerve [Unique (S 1)] [Nonempty ι] (m : ℕ)
    (hY : ExactAt d (fun n => supported ℤ ℤ (gCov Ec n)) m) :
    ExactAt (C := fun n => oS ι n →₀ ℤ) (od ι) (fun _ => ⊤) m := by
  classical
  have hall : ∀ n (x : oS ι n →₀ ℤ), x ∈ supported ℤ ℤ (univ : Set (oS ι n)) := fun n x => by
    rw [supported_univ]; exact Submodule.mem_top
  have hcov1 : gCov Ec 1 = univ := by
    obtain ⟨α⟩ := ‹Nonempty ι›
    exact eq_univ_of_subset (subset_iUnion (fun α => Ec α 1) α) (hE.one α)
  -- `ψ`
  let fψ : (oS ι 1 →₀ ℤ) →ₗ[ℤ] (S 1 →₀ ℤ) := Finsupp.lmapDomain ℤ ℤ (fun _ => default)
  obtain ⟨ψ, hψ1⟩ := (gKψ hS0 hE).exists_carriedMap hS0 fψ
    (fun σ _ => by change _ ∈ ptCarrier S 1; simp [ptCarrier])
  -- `φ`
  let fφ : (S 1 →₀ ℤ) →ₗ[ℤ] (oS ι 1 →₀ ℤ) := Finsupp.lmapDomain ℤ ℤ (fun _ => PUnit.unit)
  obtain ⟨φ, hφ1⟩ := (gKφ hS0 hdd hE).exists_carriedMap (inferInstanceAs (IsEmpty PEmpty)) fφ
    (fun σ _ => by change _ ∈ ptCarrier (oS ι) 1; simp [ptCarrier])
  -- `ψ` lands in `Y`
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
  obtain ⟨h, -, hh⟩ := Carrier.exists_homotopy idMap compMap (fun x _ => by
    change x = φ.f 1 (ψ.f 1 x)
    rw [hψ1, hφ1]
    change x = Finsupp.mapDomain _ (Finsupp.mapDomain _ x)
    rw [← Finsupp.mapDomain_comp]
    exact (Finsupp.mapDomain_id).symm.trans (congrArg (Finsupp.mapDomain · x) (funext fun _ => rfl)))
  refine exactAt_transfer (PS := fun n => supported ℤ ℤ (gCov Ec n)) m ψ.f φ.f h hY
    (fun x _ => hψY _ x) (fun x _ => ψ.chain m x (hall _ x))
    (fun _ _ => Submodule.mem_top) (fun w hw => φ.chain (m + 1) w hw)
    (fun _ _ => Submodule.mem_top) (fun x _ => ?_)
  exact hh m x (hall _ x)

/-! ### The converse: exactness of `Δ(ι)` gives exactness of `Y` -/

open Classical in
/-- The carrier `σ ↦ Ec (θ σ)` on `Y`. -/
noncomputable def gΦY : ∀ n, S n → ∀ m, Submodule ℤ (S m →₀ ℤ)
  | 0, _ => fun _ => ⊥
  | 1, _ => ptCarrier S
  | n + 2, s => fun m => if h : s ∈ gCov Ec (n + 2) then supported ℤ ℤ (Ec (gθ hE s h) m) else ⊥

lemma gΦY_eq {n : ℕ} (s : S (n + 2)) (hs : s ∈ gCov Ec (n + 2)) (m : ℕ) :
    gΦY hE (n + 2) s m = supported ℤ ℤ (Ec (gθ hE s hs) m) := by
  simp only [gΦY, hs, ↓reduceDIte]

include hS0 hdd in
/-- The homotopy carrier on `Y`. -/
noncomputable def gKY : Carrier S S where
  dS := d
  dT := d
  A := gCov Ec
  Φ := gΦY hE
  dS_dS := hdd
  A_closed := fun n σ hσ => g_single_mem_cov hE n σ hσ
  exact := fun n σ hσ m => by
    have : (fun m => gΦY hE (n + 2) σ m) = fun m => supported ℤ ℤ (Ec (gθ hE σ hσ) m) :=
      funext fun m => gΦY_eq hE σ hσ m
    change ExactAt d (fun m => gΦY hE (n + 2) σ m) m
    rw [this]
    exact hE.acyc _ m
  mono := fun n σ hσ τ hτ m hm => by
    match n, σ, τ with
    | 0, _, τ => exact hS0.elim τ
    | 1, σ, τ =>
      exact ptCarrier_le (M := S) hS0
        (by rw [show gΦY hE 2 σ 1 = _ from gΦY_eq hE σ hσ 1, hE.one, supported_univ]) m hm
    | n + 2, σ, τ =>
      have hτE : τ ∈ Ec (gθ hE σ hσ) (n + 2) :=
        (mem_supported ℤ _).mp (hE.closed _ (n + 2) σ (gθ_mem hE σ hσ)) hτ
      have hτc : τ ∈ gCov Ec (n + 2) := mem_iUnion.mpr ⟨_, hτE⟩
      have hle : gθ hE σ hσ ≤ gθ hE τ hτc := gθ_max hE τ hτc _ hτE
      rw [gΦY_eq hE τ hτc, gΦY_eq hE σ hσ]
      exact supported_mono (hE.anti hle m)

include hS0 hdd hE in
/-- **The nerve lemma, converse direction.** If the order complex `Δ(ι)` is exact in degree `m`,
so are the chains of `Y = ⋃ Ec α`. -/
theorem exactAt_gnerve_rev [Unique (S 1)] [Nonempty ι] (m : ℕ)
    (hΔ : ExactAt (C := fun n => oS ι n →₀ ℤ) (od ι) (fun _ => ⊤) m) :
    ExactAt d (fun n => supported ℤ ℤ (gCov Ec n)) m := by
  classical
  have hall : ∀ n (x : oS ι n →₀ ℤ), x ∈ supported ℤ ℤ (univ : Set (oS ι n)) := fun n x => by
    rw [supported_univ]; exact Submodule.mem_top
  have hcov1 : gCov Ec 1 = univ := by
    obtain ⟨α⟩ := ‹Nonempty ι›
    exact eq_univ_of_subset (subset_iUnion (fun α => Ec α 1) α) (hE.one α)
  let fψ : (oS ι 1 →₀ ℤ) →ₗ[ℤ] (S 1 →₀ ℤ) := Finsupp.lmapDomain ℤ ℤ (fun _ => default)
  obtain ⟨ψ, hψ1⟩ := (gKψ hS0 hE).exists_carriedMap hS0 fψ
    (fun σ _ => by change _ ∈ ptCarrier S 1; simp [ptCarrier])
  let fφ : (S 1 →₀ ℤ) →ₗ[ℤ] (oS ι 1 →₀ ℤ) := Finsupp.lmapDomain ℤ ℤ (fun _ => PUnit.unit)
  obtain ⟨φ, hφ1⟩ := (gKφ hS0 hdd hE).exists_carriedMap (inferInstanceAs (IsEmpty PEmpty)) fφ
    (fun σ _ => by change _ ∈ ptCarrier (oS ι) 1; simp [ptCarrier])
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
  let idMap : (gKY hS0 hdd hE).CarriedMap :=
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
  let compMap : (gKY hS0 hdd hE).CarriedMap :=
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
  obtain ⟨h, hhc, hh⟩ := Carrier.exists_homotopy idMap compMap (fun x _ => by
    change x = ψ.f 1 (φ.f 1 x)
    rw [hψ1, hφ1]
    change x = Finsupp.mapDomain _ (Finsupp.mapDomain _ x)
    rw [← Finsupp.mapDomain_comp]
    have : (fun _ : oS ι 1 => (default : S 1)) ∘ (fun _ : S 1 => (PUnit.unit : oS ι 1)) = id :=
      funext fun s => Subsingleton.elim _ _
    exact (Finsupp.mapDomain_id).symm.trans (congrArg (Finsupp.mapDomain · x) this.symm))
  refine exactAt_transfer (PS := fun _ => ⊤) m φ.f ψ.f h hΔ
    (fun _ _ => Submodule.mem_top) (fun x hx => φ.chain m x hx)
    (fun w _ => hψY _ w) (fun w _ => ψ.chain (m + 1) w (hall _ w))
    (fun x hx => ?_) (fun x hx => hh m x hx)
  refine map_mem_of_supported (h (m + 1)) _ (fun σ hσ => ?_) x hx
  have := hhc (m + 1) σ hσ
  match m, σ, hσ, this with
  | 0, _, _, this =>
    change _ ∈ ptCarrier S 2 at this
    simp only [ptCarrier, show ¬ (2 ≤ 1) by omega, ite_false, Submodule.mem_bot] at this
    rw [this]; exact zero_mem _
  | k + 1, σ, hσ, this =>
    change _ ∈ gΦY hE (k + 2) σ (k + 3) at this
    rw [gΦY_eq hE σ hσ] at this
    exact supported_mono (subset_iUnion (fun α => Ec α (k + 3)) _) this

end GNerve

end CDCompact.Nerve
