/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Cor57Acyclic
import CDCompact.Shared.AlgebraicTopology.OrderComplex.MonotoneChains

/-!
# Edge classes and potentials in the orbit graph `Δ(P)/G` (for [OS02, Prop. 5.11])

For a conjugation-closed set `P` of subgroups, the orbit chain complex of `Δ(P)` (`nerveC P hP`,
orbits by `⊤`) has vertex orbits `vx a`, edge orbits `ed a b` (`a < b`, `0` if degenerate) and
triangle orbits `tr a b c`. Let `A = (edge chains) / (boundaries of triangles)`, and
`ε H K ∈ A` the class of the edge `H < K` (`0` unless `H, K ∈ P`, `H < K`). Then:

* `ε` is additive along chains (`ε_tri`) and conjugation invariant (`ε_conj`);
* **`H₁(Δ(P)/G) = 0` iff `ε` is a coboundary** of a conjugation invariant potential
  `π : Subgroup G → A` (`IsPot π P`); we use the direction `exact_two_of_pot`;
* connectivity is `vtx H - vtx H₀ ∈ range ∂` for all `H` (`exact_one_of_conn`, `exact_zero`);
* a conjugation-closed `Q ⊆ P` whose orbit complex is connected with `H₁ = 0` carries a potential
  for `ε` restricted to `Q` (`pot_of_sub`), and its vertices are connected in `Δ(P)/G`;
* if the image of `Δ(Q')` in `Δ(P)/G` is connected (`NerveOrbitImageConnected`), any
  conjugation-invariant function constant along edges of `Q'` is constant on `Q'`
  (`const_of_image`).
-/

open Subgroup (conjugateBy conjugateBy_lt_conjugateBy_iff)
open Finsupp Set MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5.P511

variable {G : Type} [Group G] (P : Set (Subgroup G)) (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)

/-- Orbit chains of `Δ(P)/G`. -/
abbrev OC (n : ℕ) : Type := OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S n) →₀ ℤ

/-- The orbit differential. -/
noncomputable abbrev oD (n : ℕ) : OC P hP (n + 1) →ₗ[ℤ] OC P hP n := (nerveC P hP).orbitD ⊤ n

/-- The one-vertex chain. -/
def c0 (a : ↥P) : Chain ↥P 0 :=
  ⟨![a], fun i j h => by fin_cases i; fin_cases j; exact absurd h (lt_irrefl _)⟩

/-- The one-vertex cell (typed as a cell of `nerveC`). -/
def v0 (a : ↥P) : (nerveC P hP).S 2 := c0 P a

private lemma strictMono_two {a b : ↥P} (h : a < b) : StrictMono ![a, b] := by
  refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
  fin_cases i; exact h

/-- The edge cell `a < b`. -/
def ch (a b : ↥P) (h : a < b) : (nerveC P hP).S 3 := (⟨![a, b], strictMono_two P h⟩ : Chain ↥P 1)

/-- The edge chain (`0` unless `a < b`). -/
noncomputable def e1 (a b : ↥P) : (nerveC P hP).S 3 →₀ ℤ := nd₁ a b

/-- The triangle chain. -/
noncomputable def t2 (a b c : ↥P) : (nerveC P hP).S 4 →₀ ℤ := nd₂ a b c

lemma e1_of_lt {a b : ↥P} (h : a < b) : e1 P hP a b = single (ch P hP a b h) 1 :=
  nd₁_of_lt h (strictMono_two P h)

lemma e1_self (a : ↥P) : e1 P hP a a = 0 := nd₁_self a

lemma e1_of_not_lt {a b : ↥P} (h : ¬ a < b) : e1 P hP a b = 0 := by
  unfold e1 nd₁
  exact dif_neg h

lemma d_t2 {a b c : ↥P} (hab : a ≤ b) (hbc : b ≤ c) :
    (nerveC P hP).d 3 (t2 P hP a b c) = e1 P hP b c - e1 P hP a c + e1 P hP a b :=
  od_nd₂ hab hbc

lemma d_e1 {a b : ↥P} (h : a < b) :
    (nerveC P hP).d 2 (e1 P hP a b) = single (v0 P hP b) 1 - single (v0 P hP a) 1 := by
  rw [e1_of_lt P hP h]
  change od ↥P 2 (single (⟨![a, b], strictMono_two P h⟩ : Chain ↥P 1) 1) =
    (single (c0 P b) 1 : Chain ↥P 0 →₀ ℤ) - single (c0 P a) 1
  rw [od_two_single, one_smul, bdChain, Fin.sum_univ_two]
  have e0 : Chain.face (⟨![a, b], strictMono_two P h⟩ : Chain ↥P 1) 0 = c0 P b := by
    apply Subtype.ext; funext k; fin_cases k; rfl
  have e1' : Chain.face (⟨![a, b], strictMono_two P h⟩ : Chain ↥P 1) 1 = c0 P a := by
    apply Subtype.ext; funext k; fin_cases k; rfl
  rw [e0, e1']
  simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul, neg_one_smul]
  abel

/-- The augmentation cell. -/
def u1 : (nerveC P hP).S 1 := PUnit.unit

lemma d_v0 (a : ↥P) :
    (nerveC P hP).d 1 (single (v0 P hP a) 1) = single (u1 P hP) 1 :=
  od_one_single (c0 P a) 1

/-- A vertex orbit. -/
noncomputable def vx (a : ↥P) : OC P hP 2 := Smith.proj ℤ ⊤ _ (single (v0 P hP a) 1)

/-- An edge orbit (`0` unless `a < b`). -/
noncomputable def ed (a b : ↥P) : OC P hP 3 := Smith.proj ℤ ⊤ _ (e1 P hP a b)

/-- A triangle orbit. -/
noncomputable def tr (a b c : ↥P) : OC P hP 4 := Smith.proj ℤ ⊤ _ (t2 P hP a b c)

/-- The augmentation orbit. -/
noncomputable def pt : OC P hP 1 :=
  Smith.proj ℤ ⊤ _ (single (u1 P hP) 1)

lemma pt_ne : pt P hP ≠ 0 := by
  rw [pt, Smith.proj_single]
  exact Finsupp.single_ne_zero.mpr one_ne_zero

lemma vx_ne (a : ↥P) : vx P hP a ≠ 0 := by
  rw [vx, Smith.proj_single]
  exact Finsupp.single_ne_zero.mpr one_ne_zero

lemma ed_self (a : ↥P) : ed P hP a a = 0 := by
  rw [ed, e1_self, map_zero]

lemma oD_tr {a b c : ↥P} (hab : a ≤ b) (hbc : b ≤ c) :
    oD P hP 3 (tr P hP a b c) = ed P hP b c - ed P hP a c + ed P hP a b := by
  rw [tr, oD, orbitD_proj, d_t2 P hP hab hbc, map_add, map_sub]
  rfl

lemma oD_ed {a b : ↥P} (hab : a ≤ b) : oD P hP 2 (ed P hP a b) = vx P hP b - vx P hP a := by
  rcases hab.lt_or_eq with h | rfl
  · rw [ed, oD, orbitD_proj, d_e1 P hP h, map_sub]
    rfl
  · rw [ed_self, map_zero, sub_self]

lemma oD_vx (a : ↥P) : oD P hP 1 (vx P hP a) = pt P hP := by
  rw [vx, oD, orbitD_proj, d_v0]
  rfl

/-- Conjugation of a subgroup in `P`. -/
def cjP (g : G) (a : ↥P) : ↥P := ⟨conjugateBy g a.1, hP a.1 a.2 g⟩

lemma v0_cjP (g : G) (a : ↥P) : v0 P hP (cjP P hP g a) = g • v0 P hP a := by
  apply Subtype.ext
  funext k
  fin_cases k
  rfl

lemma vx_cjP (g : G) (a : ↥P) : vx P hP (cjP P hP g a) = vx P hP a := by
  rw [vx, vx, v0_cjP, Smith.proj_single, Smith.proj_single, omk_smul_of_mem (Subgroup.mem_top g)]

lemma cjP_lt_iff (g : G) (a b : ↥P) : cjP P hP g a < cjP P hP g b ↔ a < b := by
  change conjugateBy g a.1 < conjugateBy g b.1 ↔ a.1 < b.1
  exact conjugateBy_lt_conjugateBy_iff

lemma ed_cjP (g : G) (a b : ↥P) : ed P hP (cjP P hP g a) (cjP P hP g b) = ed P hP a b := by
  by_cases h : a < b
  · have h' : cjP P hP g a < cjP P hP g b := (cjP_lt_iff P hP g a b).mpr h
    rw [ed, ed, e1_of_lt P hP h, e1_of_lt P hP h', Smith.proj_single, Smith.proj_single]
    have : ch P hP _ _ h' = g • ch P hP a b h := by
      apply Subtype.ext
      funext k
      fin_cases k <;> rfl
    rw [this, omk_smul_of_mem (Subgroup.mem_top g)]
  · have h' : ¬ cjP P hP g a < cjP P hP g b := fun h' => h ((cjP_lt_iff P hP g a b).mp h')
    rw [ed, ed, e1_of_not_lt P hP h, e1_of_not_lt P hP h']

/-! ### Single orbits -/

lemma v0_out (o : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 2)) : v0 P hP (o.out.1 0) = o.out := by
  apply Subtype.ext
  funext k
  fin_cases k
  rfl

lemma single_vertex (o : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 2)) :
    single o (1 : ℤ) = vx P hP (o.out.1 0) := by
  rw [vx, Smith.proj_single, v0_out]
  exact congrArg (fun q => single q (1 : ℤ)) (Quotient.out_eq o).symm

lemma single_omk_edge (σ : (nerveC P hP).S 3) :
    single (omk ⊤ σ) (1 : ℤ) = ed P hP (σ.1 0) (σ.1 1) := by
  have h : σ.1 0 < σ.1 1 := σ.2 (by decide)
  rw [ed, e1_of_lt P hP h, Smith.proj_single]
  have : ch P hP _ _ h = σ := by
    apply Subtype.ext
    funext k
    fin_cases k <;> rfl
  rw [this]

lemma single_edge (o : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 3)) :
    o.out.1 0 < o.out.1 1 ∧ single o (1 : ℤ) = ed P hP (o.out.1 0) (o.out.1 1) := by
  refine ⟨o.out.2 (by decide), ?_⟩
  rw [← single_omk_edge]
  exact congrArg (fun q => single q (1 : ℤ)) (Quotient.out_eq o).symm

/-! ### Edge classes -/

/-- Edge chains modulo boundaries of triangles. -/
abbrev Aq : Type := OC P hP 3 ⧸ LinearMap.range (oD P hP 3)

/-- The quotient map. -/
noncomputable abbrev mq : OC P hP 3 →ₗ[ℤ] Aq P hP := (LinearMap.range (oD P hP 3)).mkQ

open Classical in
/-- The class of the edge `H < K` (`0` unless `H, K ∈ P` and `H < K`). -/
noncomputable def ε (H K : Subgroup G) : Aq P hP :=
  if h : H ∈ P ∧ K ∈ P then mq P hP (ed P hP ⟨H, h.1⟩ ⟨K, h.2⟩) else 0

open Classical in
/-- The vertex `[H]` (`0` unless `H ∈ P`). -/
noncomputable def vtx (H : Subgroup G) : OC P hP 2 :=
  if h : H ∈ P then vx P hP ⟨H, h⟩ else 0

variable {P hP}

lemma ε_mk {H K : Subgroup G} (hH : H ∈ P) (hK : K ∈ P) :
    ε P hP H K = mq P hP (ed P hP ⟨H, hH⟩ ⟨K, hK⟩) := by
  rw [ε, dif_pos ⟨hH, hK⟩]

lemma vtx_mk {H : Subgroup G} (hH : H ∈ P) : vtx P hP H = vx P hP ⟨H, hH⟩ := by
  rw [vtx, dif_pos hH]

lemma ε_self (H : Subgroup G) : ε P hP H H = 0 := by
  unfold ε
  split_ifs
  · rw [ed_self, map_zero]
  · rfl

lemma ε_tri {H K L : Subgroup G} (hH : H ∈ P) (hK : K ∈ P) (hL : L ∈ P) (hHK : H ≤ K)
    (hKL : K ≤ L) : ε P hP H L = ε P hP H K + ε P hP K L := by
  rw [ε_mk hH hL, ε_mk hH hK, ε_mk hK hL]
  have h := oD_tr P hP (a := ⟨H, hH⟩) (b := ⟨K, hK⟩) (c := ⟨L, hL⟩) hHK hKL
  have h0 : mq P hP (oD P hP 3 (tr P hP ⟨H, hH⟩ ⟨K, hK⟩ ⟨L, hL⟩)) = 0 :=
    (Submodule.Quotient.mk_eq_zero _).mpr ⟨_, rfl⟩
  rw [h, map_add, map_sub] at h0
  rw [← sub_eq_zero]
  rw [← neg_eq_zero, ← h0]
  abel

lemma ε_conj {H K : Subgroup G} (hH : H ∈ P) (hK : K ∈ P) (g : G) :
    ε P hP (conjugateBy g H) (conjugateBy g K) = ε P hP H K := by
  rw [ε_mk (hP H hH g) (hP K hK g), ε_mk hH hK]
  exact congrArg _ (ed_cjP P hP g ⟨H, hH⟩ ⟨K, hK⟩)

lemma vtx_conj {H : Subgroup G} (hH : H ∈ P) (g : G) : vtx P hP (conjugateBy g H) = vtx P hP H := by
  rw [vtx_mk (hP H hH g), vtx_mk hH]
  exact vx_cjP P hP g ⟨H, hH⟩

lemma oD_ed' {H K : Subgroup G} (hH : H ∈ P) (hK : K ∈ P) (h : H ≤ K) :
    oD P hP 2 (ed P hP ⟨H, hH⟩ ⟨K, hK⟩) = vtx P hP K - vtx P hP H := by
  rw [oD_ed P hP (show (⟨H, hH⟩ : ↥P) ≤ ⟨K, hK⟩ from h), vtx_mk hH, vtx_mk hK]

/-- `vtx H - vtx K` is a boundary when `H ≤ K` (both in `P`). -/
lemma conn_le {H K : Subgroup G} (hH : H ∈ P) (hK : K ∈ P) (h : H ≤ K) :
    vtx P hP H - vtx P hP K ∈ LinearMap.range (oD P hP 2) :=
  ⟨-ed P hP ⟨H, hH⟩ ⟨K, hK⟩, by rw [map_neg, oD_ed' hH hK h, neg_sub]⟩

/-! ### Potentials -/

variable (P hP) in
/-- `π` is a conjugation-invariant potential for `ε` on `R`. -/
def IsPot (π : Subgroup G → Aq P hP) (R : Set (Subgroup G)) : Prop :=
  (∀ H ∈ R, ∀ g : G, conjugateBy g H ∈ R → π (conjugateBy g H) = π H) ∧
    ∀ H K, H ∈ R → K ∈ R → H ≤ K → ε P hP H K = π K - π H

/-- **`H₁(Δ(P)/G) = 0` from a potential.** -/
theorem exact_two_of_pot {π : Subgroup G → Aq P hP} (hπ : IsPot P hP π P) :
    ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S n) →₀ ℤ)
      ((nerveC P hP).orbitD ⊤) (fun _ => ⊤) 2 := by
  set Ψ : OC P hP 2 →ₗ[ℤ] Aq P hP :=
    linearCombination ℤ (fun o => π (o.out.1 0).1) with hΨ
  have hΨvx : ∀ a : ↥P, Ψ (vx P hP a) = π a.1 := by
    intro a
    rw [vx, Smith.proj_single, hΨ, linearCombination_single, one_smul]
    obtain ⟨k, -, hk⟩ := exists_out (K := (⊤ : Subgroup G)) (v0 P hP a)
    rw [← hk]
    exact hπ.1 a.1 a.2 k (hP a.1 a.2 k)
  have key : ∀ x : OC P hP 3, mq P hP x = Ψ (oD P hP 2 x) := by
    intro x
    have : mq P hP = Ψ ∘ₗ oD P hP 2 := by
      refine Finsupp.lhom_ext fun o c => ?_
      rw [← smul_single_one o c, map_zsmul, map_zsmul]
      congr 1
      obtain ⟨hlt, he⟩ := single_edge P hP o
      rw [he, LinearMap.comp_apply, oD_ed P hP hlt.le, map_sub, hΨvx, hΨvx]
      rw [← ε_mk (P := P) (hP := hP) (o.out.1 0).2 (o.out.1 1).2]
      exact hπ.2 _ _ (o.out.1 0).2 (o.out.1 1).2 hlt.le
    rw [this]; rfl
  intro z _ hz
  have : mq P hP z = 0 := by rw [key]; change Ψ (oD P hP 2 z) = 0; rw [hz, map_zero]
  obtain ⟨w, hw⟩ := (Submodule.Quotient.mk_eq_zero _).mp this
  exact ⟨w, Submodule.mem_top, hw⟩

/-- Exactness at the augmentation (nonempty). -/
theorem exact_zero_of_mem {H₀ : Subgroup G} (h₀ : H₀ ∈ P) :
    ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S n) →₀ ℤ)
      ((nerveC P hP).orbitD ⊤) (fun _ => ⊤) 0 := by
  intro z _ _
  refine ⟨z (omk ⊤ (u1 P hP)) • vx P hP ⟨H₀, h₀⟩, Submodule.mem_top, ?_⟩
  rw [map_zsmul]
  change _ • oD P hP 1 _ = _
  rw [oD_vx, pt, Smith.proj_single, smul_single_one]
  ext q
  have : q = omk ⊤ (u1 P hP) := by
    induction q using Quotient.ind with
    | _ u => rfl
  subst this
  rw [single_eq_same]

/-- Exactness at the vertices from connectivity to a base vertex. -/
theorem exact_one_of_conn {H₀ : Subgroup G} (h₀ : H₀ ∈ P)
    (hconn : ∀ H ∈ P, vtx P hP H - vtx P hP H₀ ∈ LinearMap.range (oD P hP 2)) :
    ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S n) →₀ ℤ)
      ((nerveC P hP).orbitD ⊤) (fun _ => ⊤) 1 := by
  set aug : OC P hP 2 →ₗ[ℤ] ℤ := linearCombination ℤ (fun _ => 1) with haug
  have hdec : ∀ z : OC P hP 2, z - aug z • vtx P hP H₀ ∈ LinearMap.range (oD P hP 2) := by
    intro z
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy =>
      have := add_mem hx hy
      rw [map_add, add_smul]
      convert this using 1; abel
    | single o c =>
      have ha : aug (single o c) = c := by simp [haug]
      rw [ha, ← smul_single_one o c, ← smul_sub]
      refine Submodule.smul_mem _ c ?_
      rw [single_vertex P hP o]
      have e : vx P hP (o.out.1 0) = vtx P hP (o.out.1 0).1 := (vtx_mk (o.out.1 0).2).symm
      rw [e]
      exact hconn _ (o.out.1 0).2
  have hs1 : ∀ o, oD P hP 1 (single o 1) = pt P hP := fun o => by
    rw [single_vertex P hP o, oD_vx]
  have ha1 : ∀ o, aug (single o 1) = 1 := fun o => by
    simp [haug]
  have hD1 : ∀ z : OC P hP 2, oD P hP 1 z = aug z • pt P hP := by
    intro z
    have : oD P hP 1 = (LinearMap.smulRight aug (pt P hP)) := by
      refine Finsupp.lhom_ext fun o c => ?_
      rw [← smul_single_one o c, map_zsmul, map_zsmul, hs1 o, LinearMap.smulRight_apply, ha1 o,
        one_smul]
    rw [this]; rfl
  intro z _ hz
  have ha : aug z = 0 := by
    rw [hD1] at hz
    by_contra hne
    exact pt_ne P hP ((smul_eq_zero.mp hz).resolve_left hne)
  obtain ⟨w, hw⟩ := hdec z
  rw [ha, zero_smul, sub_zero] at hw
  exact ⟨w, Submodule.mem_top, hw⟩

end CDCompact.OS5.P511
