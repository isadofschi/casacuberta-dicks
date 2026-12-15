/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Defs
import CDCompact.FiniteSimpleGroups.PSL2.L2Basic
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.OS.S1.Defs
import CDCompact.OS.Defs
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S5.Prop54
import CDCompact.OS.S6.L2Families
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Connected

/-!
# Connectivity of order complexes and of their orbit images, chain level

* `not_nerveConnectedIn_of_split`: if a predicate `φ` is constant along comparable pairs of
  `S` and takes both values on `S`, then `Δ(S)` is not connected (a vertex difference is a
  `0`-cycle killed by no boundary: the sum of coefficients over `{φ}` vanishes on boundaries).
* `nerveOrbitImageConnected_of`: the image of `Δ(Q ∩ P)` in `Δ(P)/G` is connected if some
  `v₀ ∈ P ∩ Q` dominates a conjugate (in `Q`) of every `v ∈ P ∩ Q`.
-/

open Subgroup (conjugateBy)
open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve CDCompact.OS5

namespace CDCompact.RankOne

section Split

variable {α : Type} [PartialOrder α]

private lemma face_zero_val (σ : Chain α 1) : (σ.face 0).1 0 = σ.1 1 := rfl
private lemma face_one_val (σ : Chain α 1) : (σ.face 1).1 0 = σ.1 0 := rfl

/-- **Disconnection by a split predicate.** -/
theorem not_nerveConnectedIn_of_split (S : Set α) (φ : α → Prop) [DecidablePred φ]
    (hφ : ∀ a ∈ S, ∀ b ∈ S, a < b → (φ a ↔ φ b)) {a b : α} (ha : a ∈ S) (hb : b ∈ S)
    (hφa : φ a) (hφb : ¬ φ b) : ¬ NerveConnectedIn S := by
  intro hconn
  have hex := hconn 1 le_rfl
  let ψ : (Chain α 0 →₀ ℤ) →ₗ[ℤ] ℤ :=
    Finsupp.linearCombination ℤ (fun v : Chain α 0 => if φ (v.1 0) then (1 : ℤ) else 0)
  let z : Chain α 0 →₀ ℤ := single (Nerve.vtx a) 1 - single (Nerve.vtx b) 1
  have hz : z ∈ supported ℤ ℤ (inP S 2) :=
    Submodule.sub_mem _ (single_mem_supported ℤ _ fun _ => ha)
      (single_mem_supported ℤ _ fun _ => hb)
  have hdz : od α 1 z = 0 := by
    show od α 1 (single (Nerve.vtx a) 1 - single (Nerve.vtx b) 1) = 0
    rw [map_sub, od_one_single, od_one_single, sub_self]
  obtain ⟨w, hw, hdw⟩ := hex z hz hdz
  have hψz : ψ z = 1 := by
    show ψ (single (Nerve.vtx a) 1 - single (Nerve.vtx b) 1) = 1
    rw [map_sub]
    simp only [ψ, linearCombination_single, one_smul]
    rw [if_pos (show φ ((Nerve.vtx a).1 0) from hφa), if_neg (show ¬ φ ((Nerve.vtx b).1 0) from hφb)]
    norm_num
  have hψw : ψ (od α 2 w) = 0 := by
    have key : ∀ σ ∈ w.support, ψ (od α 2 (single σ (w σ))) = 0 := by
      intro σ hσ
      have hσS : ∀ i, σ.1 i ∈ S := (mem_supported ℤ w).mp hw hσ
      have hlt : σ.1 0 < σ.1 1 := σ.2 (by decide)
      have hiff := hφ _ (hσS 0) _ (hσS 1) hlt
      change ψ (od α (0 + 2) (single (σ : Chain α 1) (w σ))) = 0
      rw [od_two_single, map_zsmul, bdChain_one, map_sub]
      simp only [ψ, linearCombination_single, one_smul, face_zero_val, face_one_val]
      by_cases h0 : φ (σ.1 0)
      · have h1 := hiff.mp h0; simp [h0, h1]
      · have h1 : ¬ φ (σ.1 1) := fun h => h0 (hiff.mpr h); simp [h0, h1]
    calc ψ (od α 2 w) = ψ (od α 2 (w.sum single)) := by rw [Finsupp.sum_single]
      _ = w.sum (fun σ c => ψ (od α 2 (single σ c))) := by
          rw [map_finsuppSum, map_finsuppSum]
      _ = 0 := Finset.sum_eq_zero key
  rw [hdw, hψz] at hψw
  exact one_ne_zero hψw

end Split

section Orbit

variable {G : Type} [Group G]

lemma orbitD_single_omk (P : Set (Subgroup G)) (hP : IsConjClosed P) (n : ℕ)
    (s : (nerveC P hP).S (n + 1)) (c : ℤ) :
    (nerveC P hP).orbitD ⊤ n (single (omk ⊤ s) c) =
      proj ℤ ⊤ _ ((nerveC P hP).d n (single s c)) := by
  rw [← proj_single, orbitD_proj]

/-- The one-vertex chain of `P`. -/
abbrev pv (P : Set (Subgroup G)) {v : Subgroup G} (hv : v ∈ P) : Chain ↥P 0 := Nerve.vtx ⟨v, hv⟩

lemma omk_pv_cj (P : Set (Subgroup G)) (hP : IsConjClosed P) {v : Subgroup G} (hv : v ∈ P)
    (g : G) :
    omk (⊤ : Subgroup G) (S := (nerveC P hP).S 2) (pv P (hP v hv g)) =
      omk ⊤ (S := (nerveC P hP).S 2) (pv P hv) := by
  exact omk_eq_iff.mpr ⟨g, Subgroup.mem_top _, Subtype.ext (funext fun i => Subtype.ext rfl)⟩

/-- **Connectivity of the orbit image.** -/
theorem nerveOrbitImageConnected_of (P : Set (Subgroup G)) (hP : IsConjClosed P)
    (Q : Set (Subgroup G)) {v₀ : Subgroup G} (hv₀P : v₀ ∈ P) (hv₀Q : v₀ ∈ Q)
    (hreach : ∀ v ∈ P, v ∈ Q → ∃ g : G, conjugateBy g v ∈ Q ∧ conjugateBy g v ≤ v₀) :
    NerveOrbitImageConnected P hP Q := by

  set Q' : Set ↥P := {a | a.1 ∈ Q}
  let o₀ : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 2) := omk ⊤ (S := (nerveC P hP).S 2) (pv P hv₀P)
  have ho₀ : o₀ ∈ (nerveC P hP).oFam ⊤ (inP Q') 2 := ⟨pv P hv₀P, fun _ => hv₀Q, rfl⟩
  let u₀ : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 1) := omk ⊤ (S := (nerveC P hP).S 1) PUnit.unit
  have hsub : ∀ u : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 1), u = u₀ := by
    intro u
    induction u using Quotient.ind with
    | _ s => rfl
  have hd1 : ∀ (σ : (nerveC P hP).S 2) (c : ℤ), (nerveC P hP).orbitD ⊤ 1 (single (omk ⊤ σ) c) = single u₀ c := by
    intro σ c
    rw [orbitD_single_omk]
    show proj ℤ ⊤ _ (od ↥P 1 (single (σ : Chain ↥P 0) c)) = _
    erw [od_one_single, proj_single]
    rfl
  intro m hm
  interval_cases m
  · -- nonempty
    intro z _ _
    refine ⟨single o₀ (z u₀), single_mem_supported ℤ _ ho₀, ?_⟩
    refine (hd1 (pv P hv₀P) (z u₀)).trans ?_
    ext u
    rw [hsub u]
    simp
  · -- connected
    intro z hz hdz
    -- every vertex orbit of the image is joined to `o₀`
    have hjoin : ∀ o ∈ (nerveC P hP).oFam ⊤ (inP Q') 2, ∃ w ∈ supported ℤ ℤ ((nerveC P hP).oFam ⊤ (inP Q') 3),
        (nerveC P hP).orbitD ⊤ 2 w = single o 1 - single o₀ 1 := by
      rintro o ⟨σ, hσ, rfl⟩
      set a : ↥P := (σ : Chain ↥P 0).1 0
      have haQ : a.1 ∈ Q := hσ 0
      have hσa : (σ : Chain ↥P 0) = pv P a.2 :=
        Subtype.ext (funext fun i => match i with | ⟨0, _⟩ => rfl)
      obtain ⟨g, hgQ, hgle⟩ := hreach a.1 a.2 haQ
      have hbP : conjugateBy g a.1 ∈ P := hP a.1 a.2 g
      have ho : omk (⊤ : Subgroup G) (S := (nerveC P hP).S 2) σ = omk ⊤ (S := (nerveC P hP).S 2) (pv P hbP) := by
        rw [show σ = pv P a.2 from hσa, omk_pv_cj P hP a.2 g]
      rw [ho]
      rcases eq_or_lt_of_le hgle with heq | hlt
      · refine ⟨0, Submodule.zero_mem _, ?_⟩
        rw [map_zero]
        have : pv P hbP = pv P hv₀P := Subtype.ext (funext fun _ => Subtype.ext heq)
        rw [this, sub_self]
      · let e : Chain ↥P 1 := ⟨![⟨conjugateBy g a.1, hbP⟩, ⟨v₀, hv₀P⟩], by
          refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
          fin_cases i
          exact hlt⟩
        have he : (e : (nerveC P hP).S 3) ∈ inP Q' 3 := by
          intro i; fin_cases i
          · exact hgQ
          · exact hv₀Q
        refine ⟨single (omk ⊤ (S := (nerveC P hP).S 3) e) (-1), single_mem_supported ℤ _ ⟨e, he, rfl⟩, ?_⟩
        have h0 : e.face 0 = pv P hv₀P :=
          Subtype.ext (funext fun i => match i with | ⟨0, _⟩ => rfl)
        have h1 : e.face 1 = pv P hbP :=
          Subtype.ext (funext fun i => match i with | ⟨0, _⟩ => rfl)
        erw [orbitD_single_omk P hP 2]
        show proj ℤ ⊤ ((nerveC P hP).S 2) (od ↥P (0 + 2) (single e (-1))) = _
        rw [od_two_single, bdChain_one, h0, h1, smul_sub]
        erw [map_sub, map_zsmul, map_zsmul, proj_single, proj_single]
        simp only [neg_smul, one_smul, neg_sub_neg]
        rfl
    choose! w hw hdw using hjoin
    refine ⟨∑ o ∈ z.support, z o • w o, Submodule.sum_mem _ fun o ho =>
      Submodule.smul_mem _ _ (hw o ((mem_supported ℤ z).mp hz ho)), ?_⟩
    have hsum : ∑ o ∈ z.support, z o = 0 := by
      have h := congrArg (fun f => f u₀) hdz
      simp only at h
      have : (nerveC P hP).orbitD ⊤ 1 z = single u₀ (∑ o ∈ z.support, z o) := by
        conv_lhs => rw [← Finsupp.sum_single z]
        rw [map_finsuppSum]
        rw [Finsupp.sum, Finsupp.single_finsetSum]
        refine Finset.sum_congr rfl fun o _ => ?_
        induction o using Quotient.ind with
        | _ σ => exact hd1 σ (z _)
      rw [this] at h
      simpa using h
    rw [map_sum]
    simp only [map_zsmul]
    rw [Finset.sum_congr rfl fun o ho => by rw [hdw o ((mem_supported ℤ z).mp hz ho)]]
    simp only [smul_sub]
    rw [Finset.sum_sub_distrib]
    have e1 : ∑ o ∈ z.support, z o • single o (1 : ℤ) = z := by
      conv_rhs => rw [← Finsupp.sum_single z]
      simp [Finsupp.sum]
    have e2 : ∑ o ∈ z.support, z o • single o₀ (1 : ℤ) = 0 := by
      rw [← Finset.sum_smul, hsum, zero_smul]
    rw [e1, e2, sub_zero]

end Orbit

end CDCompact.RankOne
