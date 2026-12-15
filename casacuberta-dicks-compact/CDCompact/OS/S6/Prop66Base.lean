/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Prop64Restrict
import CDCompact.OS.S6.NerveConn
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# Tools for [OS02, Prop. 6.6]

* `NoU A`: no separating family of `A` is in `𝒰` (chain level). It transfers along isomorphisms
  (`noU_of_equiv`), forces membership (`mem_of_noU`: a subgroup `K` with `NoU K` lies in every
  `F` with `(G, F) ∈ 𝒰`) and passes to extensions with solvable quotient (`noU_of_normal`).
* parity from the order formulas with `d = (3, q+1)` (`even_of_u3d`, `odd_of_u3d`);
* `nerveOrbitImageConnected_of_linked`: the image of `Δ(Q ∩ P)` in `Δ(P)/G` is connected if every
  vertex is joined to `v₀` by comparabilities and conjugations inside `P ∩ Q`;
* `solvable_of_le_sup_zpowers`: members of `F` below `⟨c⟩ L` (`c` normalizing `L`) are solvable
  when the members below `L` are.
-/

open Subgroup (conjugateBy)
open scoped MatrixGroups
open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve CDCompact.OS5

namespace CDCompact.RankOne

/-! ### `NoU` -/

/-- No separating family of `A` is in `𝒰` (chain level). -/
def NoU (A : Type) [Group A] : Prop :=
  ∀ F : Set (Subgroup A), IsSeparatingFamily F → ¬ OSChain.InUPerm A F

lemma noU_of_equiv {A B : Type} [Group A] [Group B] (e : A ≃* B) (h : NoU B) : NoU A :=
  fun _ hF hU => h _ (sep_famEquiv e hF) (inUPerm_famEquiv e hU)

variable {G : Type} [Group G]

lemma mem_of_noU {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F)
    (K : Subgroup G) (hK : NoU K) : K ∈ F := by
  by_contra h
  exact hK _ (sep_famRes K hF h) (inUPerm_famRes K hF hU)

/-- A normal subgroup with `NoU` and solvable quotient gives `NoU`. -/
lemma noU_of_normal [Finite G] (U : Subgroup G) [U.Normal] (hQ : Group.IsSolvable (G ⧸ U))
    (hU : NoU U) : NoU G := by
  intro F hF hUF
  exact hF.top_notMem (top_mem_of_quot hF hQ (mem_of_noU hF hUF U hU))

/-! ### Parity -/

lemma u3d_dvd_three (q : ℕ) : u3d q ∣ 3 := Nat.gcd_dvd_left 3 (q + 1)

lemma u3d_pos (q : ℕ) : 0 < u3d q := Nat.gcd_pos_of_pos_left _ (by norm_num)

lemma u3d_odd (q : ℕ) : Odd (u3d q) := by
  rcases (Nat.dvd_prime Nat.prime_three).mp (u3d_dvd_three q) with h | h <;> rw [h] <;> decide

lemma even_of_u3d {n m q : ℕ} (h : n * u3d q = m) (hm : Even m) : Even n := by
  rw [← h] at hm
  rcases Nat.even_mul.mp hm with h | h
  · exact h
  · exact absurd h (Nat.not_even_iff_odd.mpr (u3d_odd q))

lemma odd_of_u3d {n m q : ℕ} (h : n * u3d q = m) (hm : Odd m) : Odd n :=
  (Nat.odd_mul.mp (h ▸ hm)).1

lemma odd_sq_sub_add {q : ℕ} (hq : Even q) : Odd (q ^ 2 - q + 1) := by
  have h2 : Even (q ^ 2) := (Nat.even_pow.mpr ⟨hq, two_ne_zero⟩)
  exact (Even.tsub h2 hq).add_one

/-! ### Connectivity of the orbit image along zigzags -/

section Orbit

/-- Comparability or conjugacy inside `P ∩ Q`. -/
def LinkStep (P Q : Set (Subgroup G)) (a b : Subgroup G) : Prop :=
  (a ∈ P ∧ a ∈ Q) ∧ (b ∈ P ∧ b ∈ Q) ∧ (a ≤ b ∨ b ≤ a ∨ ∃ g : G, b = conjugateBy g a)

/-- **Connectivity of the orbit image along zigzags.** -/
theorem nerveOrbitImageConnected_of_linked (P : Set (Subgroup G)) (hP : IsConjClosed P)
    (Q : Set (Subgroup G)) {v₀ : Subgroup G} (hv₀P : v₀ ∈ P) (hv₀Q : v₀ ∈ Q)
    (hreach : ∀ v ∈ P, v ∈ Q → Relation.ReflTransGen (LinkStep P Q) v v₀) :
    NerveOrbitImageConnected P hP Q := by
  set Q' : Set ↥P := {a | a.1 ∈ Q}
  let o₀ : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 2) :=
    omk ⊤ (S := (nerveC P hP).S 2) (pv P hv₀P)
  have ho₀ : o₀ ∈ (nerveC P hP).oFam ⊤ (inP Q') 2 := ⟨pv P hv₀P, fun _ => hv₀Q, rfl⟩
  let u₀ : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 1) := omk ⊤ (S := (nerveC P hP).S 1) PUnit.unit
  have hsub : ∀ u : OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 1), u = u₀ := by
    intro u
    induction u using Quotient.ind with
    | _ s => rfl
  have hd1 : ∀ (σ : (nerveC P hP).S 2) (c : ℤ),
      (nerveC P hP).orbitD ⊤ 1 (single (omk ⊤ σ) c) = single u₀ c := by
    intro σ c
    rw [orbitD_single_omk]
    show proj ℤ ⊤ _ (od ↥P 1 (single (σ : Chain ↥P 0) c)) = _
    erw [od_one_single, proj_single]
    rfl
  -- an edge `a < b` inside `Q`
  have hedge : ∀ {a b : Subgroup G} (haP : a ∈ P) (hbP : b ∈ P), a ∈ Q → b ∈ Q → a < b →
      ∃ w ∈ supported ℤ ℤ ((nerveC P hP).oFam ⊤ (inP Q') 3),
        (nerveC P hP).orbitD ⊤ 2 w = single (omk ⊤ (S := (nerveC P hP).S 2) (pv P hbP)) 1 -
          single (omk ⊤ (S := (nerveC P hP).S 2) (pv P haP)) 1 := by
    intro a b haP hbP haQ hbQ hlt
    let e : Chain ↥P 1 := ⟨![⟨a, haP⟩, ⟨b, hbP⟩], by
      refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
      fin_cases i
      exact hlt⟩
    have he : (e : (nerveC P hP).S 3) ∈ inP Q' 3 := by
      intro i; fin_cases i
      · exact haQ
      · exact hbQ
    refine ⟨single (omk ⊤ (S := (nerveC P hP).S 3) e) 1,
      single_mem_supported ℤ _ ⟨e, he, rfl⟩, ?_⟩
    have h0 : e.face 0 = pv P hbP :=
      Subtype.ext (funext fun i => match i with | ⟨0, _⟩ => rfl)
    have h1 : e.face 1 = pv P haP :=
      Subtype.ext (funext fun i => match i with | ⟨0, _⟩ => rfl)
    erw [orbitD_single_omk P hP 2]
    show proj ℤ ⊤ ((nerveC P hP).S 2) (od ↥P (0 + 2) (single e 1)) = _
    rw [od_two_single, bdChain_one, h0, h1, one_smul]
    erw [map_sub, proj_single, proj_single]
  -- every vertex of the image is joined to `o₀`
  have hJ : ∀ a : Subgroup G, Relation.ReflTransGen (LinkStep P Q) a v₀ → ∀ haP : a ∈ P,
      ∃ w ∈ supported ℤ ℤ ((nerveC P hP).oFam ⊤ (inP Q') 3),
        (nerveC P hP).orbitD ⊤ 2 w =
          single (omk ⊤ (S := (nerveC P hP).S 2) (pv P haP)) 1 - single o₀ 1 := by
    intro a ha
    induction ha using Relation.ReflTransGen.head_induction_on with
    | refl => intro _; exact ⟨0, Submodule.zero_mem _, by rw [map_zero, sub_self]⟩
    | head hstep _ ih =>
      rename_i a' b'
      intro haP
      obtain ⟨⟨-, haQ⟩, ⟨hbP, hbQ⟩, hab | hba | ⟨g, rfl⟩⟩ := hstep
      · obtain ⟨w, hw, hdw⟩ := ih hbP
        rcases eq_or_lt_of_le hab with rfl | hlt
        · exact ⟨w, hw, hdw⟩
        · obtain ⟨w', hw', hdw'⟩ := hedge haP hbP haQ hbQ hlt
          refine ⟨w - w', Submodule.sub_mem _ hw hw', ?_⟩
          rw [map_sub, hdw, hdw']
          abel
      · obtain ⟨w, hw, hdw⟩ := ih hbP
        rcases eq_or_lt_of_le hba with rfl | hlt
        · exact ⟨w, hw, hdw⟩
        · obtain ⟨w', hw', hdw'⟩ := hedge hbP haP hbQ haQ hlt
          refine ⟨w + w', Submodule.add_mem _ hw hw', ?_⟩
          rw [map_add, hdw, hdw']
          abel
      · obtain ⟨w, hw, hdw⟩ := ih hbP
        refine ⟨w, hw, ?_⟩
        rw [hdw, omk_pv_cj P hP haP g]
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
    have hjoin : ∀ o ∈ (nerveC P hP).oFam ⊤ (inP Q') 2,
        ∃ w ∈ supported ℤ ℤ ((nerveC P hP).oFam ⊤ (inP Q') 3),
          (nerveC P hP).orbitD ⊤ 2 w = single o 1 - single o₀ 1 := by
      rintro o ⟨σ, hσ, rfl⟩
      set a : ↥P := (σ : Chain ↥P 0).1 0
      have haQ : a.1 ∈ Q := hσ 0
      have hσa : (σ : Chain ↥P 0) = pv P a.2 :=
        Subtype.ext (funext fun i => match i with | ⟨0, _⟩ => rfl)
      have := hJ a.1 (hreach a.1 a.2 haQ) a.2
      rw [show σ = pv P a.2 from hσa]
      exact this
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

/-! ### Solvability below `⟨c⟩ L` -/

/-- Members of `F` below `⟨c⟩ L` are solvable if those below `L` are (`c` normalizes `L`). -/
lemma solvable_of_le_sup_zpowers [Finite G] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (L : Subgroup G) {c : G} (hc : c ∈ Subgroup.normalizer (L : Set G))
    (hres : ∀ Y ∈ F, Y ≤ L → Group.IsSolvable Y) {H : Subgroup G} (hH : H ∈ F)
    (hHK : H ≤ Subgroup.zpowers c ⊔ L) : Group.IsSolvable H := by
  haveI hN := Subgroup.normal_subgroupOf_zpowers_sup L hc
  haveI hQ := Subgroup.isSolvable_quotient_zpowers_sup L hc hN
  set A : Subgroup H := L.subgroupOf H
  have hA : Group.IsSolvable A := by
    have h1 : A.map H.subtype = L ⊓ H := Subgroup.subgroupOf_map_subtype L H
    have h2 : Group.IsSolvable ↥(L ⊓ H) :=
      hres _ (hF.le_mem H hH _ inf_le_right) inf_le_left
    rw [← h1] at h2
    exact (Subgroup.isSolvable_map_iff_of_injective H.subtype_injective A).mp h2
  exact Group.isSolvable_of_ker_le_range A.subtype
    ((QuotientGroup.mk' (L.subgroupOf (Subgroup.zpowers c ⊔ L))).comp (Subgroup.inclusion hHK))
    (by
      intro y hy
      rw [MonoidHom.mem_ker, MonoidHom.comp_apply, QuotientGroup.mk'_apply,
        QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf] at hy
      exact ⟨⟨y, Subgroup.mem_subgroupOf.mpr hy⟩, rfl⟩)

end CDCompact.RankOne
