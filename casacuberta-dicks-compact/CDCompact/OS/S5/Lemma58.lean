/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Cor57Acyclic
import CDCompact.OS.S5.Lemma510
import TauCeti.GroupTheory.GroupAction.Stabilizer.Basic

/-!
# [OS02, Lemma 5.8], chain level (the `G`-orbit case)

`CDCompact.osLemma58Perm`. Let `C` be the finite, augmented, graph-like,
`2`-dimensional H-universal `(G, F)`-complex given by `OSChain.InUPerm G F`, and `n > 1`.
Put `𝓗 = {Q | n ∣ |Q|}`, so that `F_{[n]} = F_{≥𝓗}` and `C^𝓗` is the set of cells whose
isotropy has order divisible by `n` (`OS5.famSub`).

* `C / G` is acyclic and `2`-dimensional (Prop. 5.6 for the trivial family,
  `orbit_exact_total`), so `∂ : C₂/G → C₁/G` is injective.
* For each prime power `p ^ k ∣ n`, `C^{[p^k]} / G` is acyclic ([OS02, Prop. 5.6],
  `oExact_famIn_top`). A `1`-cycle `z` of `C^𝓗 / G` bounds a unique `2`-chain `w` of `C / G`,
  which therefore lies in every `C^{[p^k]} / G`; as `n ∣ m` iff every prime power dividing `n`
  divides `m`, `w` lies in `C^𝓗 / G` (`exactAt_two_oFam`; this is the intersection clause of
  [OS02, Lemma 1.6]). So `H₁(C^𝓗/G) = 0`; `H_k = 0` for `k ≥ 2` by dimension.
* `H̃₀` of any graph-like complex is free (`free_hom_one_of_graphLike`: `H̃₀ ⊆ ℤ[π₀]`), and
  `C^𝓗 / G` is graph-like (`orbit_graphLike_subG`).
* Transfer: `C^𝓗 / G → Δ(F_{≥𝓗}) / G ← Δ((F₀)_{≥𝓗}) / G` are homology isomorphisms
  ([OS02, Cor. 5.7], `osCor57Chain`, `osCor57ChainF0` with Lemma 1.4 since `F_c ⊆ F₀`).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono)
open Finsupp Set MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5.L58

/-- The action on the cells of `subG` (the structure field, exposed as an instance). -/
local instance subGAct {G : Type} [Group G] (C : PermComplex.{0} G ℤ) (Y : ∀ n, Set (C.S n))
    (hinv : ∀ (g : G) n (s : C.S n), s ∈ Y n → g • s ∈ Y n) (hcl : FamClosed C.d Y) (n : ℕ) :
    MulAction G ((subG C Y hinv hcl).S n) := subActG C Y hinv n

/-! ### `H̃₀` of a graph-like complex is free -/

section Graph

variable {A : ℕ → Type} {d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)}

/-- **`H̃₀` of a graph-like based complex is free**: it embeds in `ℤ[π₀]`, `π₀` the quotient of
the vertices by the edge relation. -/
theorem free_hom_one_of_graphLike
    (hg : ∀ e : A 3, d 2 (single e 1) = 0 ∨
      ∃ v w : A 2, d 2 (single e 1) = single w 1 - single v 1) :
    Module.Free ℤ (Hom d (fun _ => ⊤) 1) := by
  classical
  set P : ∀ n, Submodule ℤ (A n →₀ ℤ) := fun _ => ⊤ with hPdef
  let r : A 2 → A 2 → Prop := fun v w => ∃ e : A 3, d 2 (single e 1) = single w 1 - single v 1
  let mk : A 2 → Quot r := Quot.mk r
  have hzero : ∀ y : A 3 →₀ ℤ, mapDomain mk (d 2 y) = 0 := by
    intro y
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, mapDomain_add, hx, hy, add_zero]
    | single e c =>
      rw [← smul_single_one, map_smul, mapDomain_smul]
      rcases hg e with h | ⟨v, w, h⟩
      · rw [h, mapDomain_zero, smul_zero]
      · rw [h, mapDomain_sub, mapDomain_single, mapDomain_single,
          show mk w = mk v from (Quot.sound ⟨e, h⟩).symm, sub_self, smul_zero]
  let B := LinearMap.range (d 2)
  have hrel : ∀ v w, Relation.EqvGen r v w → single v 1 - single w 1 ∈ B := by
    intro v w h
    induction h with
    | rel x y hxy =>
      obtain ⟨e, he⟩ := hxy
      exact ⟨-single e 1, by rw [map_neg, he, neg_sub]⟩
    | refl x => rw [sub_self]; exact zero_mem _
    | symm x y _ ih => rw [← neg_sub]; exact neg_mem ih
    | trans x y z _ _ ih1 ih2 =>
      rw [← sub_add_sub_cancel _ (single y (1 : ℤ)) _]; exact add_mem ih1 ih2
  let rep : Quot r → A 2 := fun q => q.out
  have hrep : ∀ v, single v (1 : ℤ) - single (rep (mk v)) 1 ∈ B := fun v =>
    hrel _ _ (Quot.eqvGen_exact (Quot.out_eq (mk v))).symm
  have hsub : ∀ z : A 2 →₀ ℤ, z - mapDomain (rep ∘ mk) z ∈ B := by
    intro z
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, add_sub_add_comm]; exact add_mem hx hy
    | single v c =>
      rw [mapDomain_single]
      have := B.smul_mem c (hrep v)
      rwa [smul_sub, smul_single_one, smul_single_one] at this
  let Θ : ↥(cyc d P 1) →ₗ[ℤ] (Quot r →₀ ℤ) := lmapDomain ℤ ℤ mk ∘ₗ (cyc d P 1).subtype
  have hker : LinearMap.ker Θ = (bdy d P 1).comap (cyc d P 1).subtype := by
    ext z
    rw [LinearMap.mem_ker, Submodule.mem_comap]
    constructor
    · intro h
      change mapDomain mk (z : A 2 →₀ ℤ) = 0 at h
      have h1 := hsub z
      rw [mapDomain_comp, h, mapDomain_zero, sub_zero] at h1
      obtain ⟨y, hy⟩ := h1
      exact ⟨y, Submodule.mem_top, hy⟩
    · rintro ⟨y, -, hy⟩
      change mapDomain mk (z : A 2 →₀ ℤ) = 0
      have hz : (z : A 2 →₀ ℤ) = d 2 y := hy.symm
      rw [hz]
      exact hzero y
  have e2 : Hom d P 1 ≃ₗ[ℤ] LinearMap.range Θ :=
    (Submodule.quotEquivOfEq _ _ hker.symm).trans Θ.quotKerEquivRange
  have := Submodule.free_of_isPrincipalIdealRing (LinearMap.range Θ)
  exact Module.Free.of_equiv e2.symm

end Graph

/-! ### The orbit complex of a sub-permutation complex of a graph-like complex is graph-like -/

section SubGraph

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ) (Y : ∀ n, Set (C.S n))
  (hinv : ∀ (g : G) n (s : C.S n), s ∈ Y n → g • s ∈ Y n) (hcl : FamClosed C.d Y)

theorem orbit_graphLike_subG (hgl : C.GraphLike)
    (e : OrbitQ (⊤ : Subgroup G) ((subG C Y hinv hcl).S 3)) :
    (subG C Y hinv hcl).orbitD ⊤ 2 (single e 1) = 0 ∨
      ∃ v w : OrbitQ (⊤ : Subgroup G) ((subG C Y hinv hcl).S 2),
        (subG C Y hinv hcl).orbitD ⊤ 2 (single e 1) = single w 1 - single v 1 := by
  classical
  induction e using Quotient.ind with
  | _ a =>
  change (subG C Y hinv hcl).orbitD ⊤ 2 (single (omk ⊤ a) 1) = 0 ∨
    ∃ v w, (subG C Y hinv hcl).orbitD ⊤ 2 (single (omk ⊤ a) 1) = single w 1 - single v 1
  rw [← proj_single, orbitD_proj]
  obtain ⟨v, w, h⟩ := hgl a.1
  have hval : mapDomain Subtype.val ((subG C Y hinv hcl).d 2 (single a 1)) =
      single w 1 - single v 1 := by
    rw [← h, ← mapDomain_single (f := Subtype.val)]
    exact val_subD Y hcl 2 (single a 1)
  by_cases hvw : v = w
  · left
    have : (subG C Y hinv hcl).d 2 (single a 1) = 0 :=
      mapDomain_injective Subtype.val_injective (by rw [hval, hvw, sub_self, mapDomain_zero])
    rw [this, map_zero]
  · right
    have hmem : C.d 2 (single a.1 1) ∈ supported ℤ ℤ (Y 2) :=
      hcl 2 _ (single_mem_supported ℤ 1 a.2)
    rw [h] at hmem
    have hw : w ∈ Y 2 := (mem_supported ℤ _).mp hmem (by
      rw [Finset.mem_coe, Finsupp.mem_support_iff]; simp [hvw])
    have hv : v ∈ Y 2 := (mem_supported ℤ _).mp hmem (by
      rw [Finset.mem_coe, Finsupp.mem_support_iff]; simp [hvw])
    refine ⟨omk ⊤ (⟨v, hv⟩ : (subG C Y hinv hcl).S 2), omk ⊤ (⟨w, hw⟩ : (subG C Y hinv hcl).S 2), ?_⟩
    have : (subG C Y hinv hcl).d 2 (single a 1) =
        single (⟨w, hw⟩ : (subG C Y hinv hcl).S 2) 1 - single (⟨v, hv⟩ : (subG C Y hinv hcl).S 2) 1 :=
      mapDomain_injective Subtype.val_injective (by
        rw [hval, mapDomain_sub, mapDomain_single, mapDomain_single])
    rw [this, map_sub, proj_single, proj_single]

end SubGraph

/-! ### `H₁(C^{[n]} / G) = 0` -/

section Div

variable {G : Type} [Group G] [Finite G] {C : PermComplex.{0} G ℤ}

lemma mem_famIn_of_dvd {p k : ℕ} [Fact p.Prime] {n : ℕ} {s : C.S n}
    (h : p ^ k ∣ Nat.card (stabilizer G s)) :
    s ∈ C.famIn (fun _ => univ) {Q : Subgroup G | Nat.card Q = p ^ k} n := by
  obtain ⟨L, hL⟩ := Sylow.exists_subgroup_card_pow_prime (G := stabilizer G s) p h
  refine ⟨trivial, L.map (stabilizer G s).subtype, ?_, fun g hg => ?_⟩
  · show Nat.card (L.map _) = p ^ k
    rw [Subgroup.card_map_of_injective (stabilizer G s).subtype_injective, hL]
  · exact mem_stabilizer_iff.mp (Subgroup.map_subtype_le L hg)

omit [Finite G] in
lemma dvd_of_mem_famIn {p k n : ℕ} {s : C.S n}
    (h : s ∈ C.famIn (fun _ => univ) {Q : Subgroup G | Nat.card Q = p ^ k} n) :
    p ^ k ∣ Nat.card (stabilizer G s) := by
  obtain ⟨-, Q, hQ, hfix⟩ := h
  have hle : Q ≤ stabilizer G s := fun g hg => mem_stabilizer_iff.mpr (hfix g hg)
  have := Subgroup.card_dvd_of_le hle
  rwa [show Nat.card Q = p ^ k from hQ] at this

variable {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hA : C.IsAug) (hU : C.HUniv F)
  (hdim : C.DimLE 2)

include hF hA hU hdim in
/-- `C^{[p^k]} / G` is acyclic ([OS02, Prop. 5.6]). -/
lemma oExact_pow (p k : ℕ) [Fact p.Prime] :
    C.OExact ⊤ (C.famIn (fun _ => univ) {Q : Subgroup G | Nat.card Q = p ^ k}) :=
  oExact_famIn_top (C := C) (p := p) hdim hA.empty0
    (fun Q hQ => hU.2 Q (mem_of_isPGroup hF hQ)) _ (fun Q hQ => IsPGroup.of_card hQ)
    (fun Q hQ g => by
      show Nat.card (conjugateBy g Q) = p ^ k
      rw [card_conjugateBy]; exact hQ)

include hF hA hU hdim in
/-- `C / G` is acyclic. -/
lemma orbit_exact_total (m : ℕ) :
    ExactAt (C := fun k => OrbitQ (⊤ : Subgroup G) (C.S k) →₀ ℤ) (C.orbitD ⊤) (fun _ => ⊤) m := by
  have := Fact.mk Nat.prime_two
  have h := oExact_pow hF hA hU hdim 2 0 m
  have e : ∀ k, C.oFam ⊤ (C.famIn (fun _ => univ) {Q : Subgroup G | Nat.card Q = 2 ^ 0}) k =
      univ := by
    intro k
    refine eq_univ_of_forall fun q => ?_
    induction q using Quotient.ind with
    | _ s => exact ⟨s, mem_famIn_of_dvd (by simp), rfl⟩
  simp only [e, supported_univ] at h
  exact h

include hF hA hU hdim in
lemma orbitD_three_inj (x : OrbitQ (⊤ : Subgroup G) (C.S 4) →₀ ℤ) (hx : C.orbitD ⊤ 3 x = 0) :
    x = 0 := by
  obtain ⟨w, -, hw⟩ := orbit_exact_total hF hA hU hdim 3 x Submodule.mem_top hx
  have : w = 0 := by ext q; exact ((hdim 5 le_rfl).false q.out).elim
  rw [← hw, this, map_zero]

include hF hA hU hdim in
/-- **`H₁(C^{[n]} / G) = 0`** (the intersection clause of [OS02, Lemma 1.6] for the
`C^{[p^k]} / G`, inside the `2`-dimensional acyclic `C / G`). -/
theorem exactAt_two_oFam (n : ℕ) :
    ExactAt (C.orbitD ⊤) (fun k => supported ℤ ℤ
      (C.oFam ⊤ (gCov (famCov C F {Q : Subgroup G | n ∣ Nat.card Q})) k)) 2 := by
  classical
  intro z hz hdz
  obtain ⟨w, -, hw⟩ := orbit_exact_total hF hA hU hdim 2 z Submodule.mem_top hdz
  refine ⟨w, ?_, hw⟩
  rw [mem_supported]
  intro q hq
  have hpk : ∀ p k : ℕ, p.Prime → p ^ k ∣ n →
      p ^ k ∣ Nat.card (stabilizer G (q.out : C.S 4)) := by
    intro p k hp hpkn
    have := Fact.mk hp
    have hz' : z ∈ supported ℤ ℤ
        (C.oFam ⊤ (C.famIn (fun _ => univ) {Q : Subgroup G | Nat.card Q = p ^ k}) 3) := by
      refine supported_mono ?_ hz
      rintro _ ⟨s, hs, rfl⟩
      refine ⟨s, mem_famIn_of_dvd ?_, rfl⟩
      obtain ⟨-, Q, hQ, hQs⟩ := (mem_gCov_famCov hU _ 1 s).mp hs
      exact (hpkn.trans hQ).trans (Subgroup.card_dvd_of_le hQs)
    obtain ⟨w', hw', hw'z⟩ := oExact_pow hF hA hU hdim p k 2 z hz' hdz
    have hww : w' = w := sub_eq_zero.mp (orbitD_three_inj hF hA hU hdim (w' - w)
      (by rw [map_sub, hw'z, hw, sub_self]))
    subst hww
    obtain ⟨t, ht, htq⟩ := (mem_supported ℤ _).mp hw' hq
    obtain ⟨k0, -, hk0⟩ := exists_out (K := (⊤ : Subgroup G)) t
    rw [← htq, ← hk0, TauCeti.card_stabilizer_smul]
    exact dvd_of_mem_famIn ht
  have hdvd : n ∣ Nat.card (stabilizer G (q.out : C.S 4)) :=
    (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr fun p k hp h => hpk p k hp h
  refine ⟨q.out, ?_, Quotient.out_eq q⟩
  exact (mem_gCov_famCov hU _ 2 _).mpr ⟨hU.1 2 _, _, hdvd, le_rfl⟩

variable (n : ℕ)
  (hP : ∀ H ∈ famGe F {Q : Subgroup G | n ∣ Nat.card Q}, ∀ g : G,
    conjugateBy g H ∈ famGe F {Q : Subgroup G | n ∣ Nat.card Q})

include hF hdim in
/-- **`C^{[n]} / G` is exact in degrees `≥ 1`** (reduced homology). -/
theorem famSub_orbit_exact_ge2 (m : ℕ) (hm : 2 ≤ m) :
    ExactAt (C := fun k => OrbitQ (⊤ : Subgroup G)
        ((famSub hA hU {Q : Subgroup G | n ∣ Nat.card Q} hP).S k) →₀ ℤ)
      ((famSub hA hU {Q : Subgroup G | n ∣ Nat.card Q} hP).orbitD ⊤) (fun _ => ⊤) m := by
  have h : ExactAt (C.orbitD ⊤) (fun k => supported ℤ ℤ
      (C.oFam ⊤ (gCov (famCov C F {Q : Subgroup G | n ∣ Nat.card Q})) k)) m := by
    rcases Nat.eq_or_lt_of_le hm with rfl | hlt
    · exact exactAt_two_oFam hF hA hU hdim n
    · exact exactAt_supported_of_ge (A := fun k => OrbitQ (⊤ : Subgroup G) (C.S k))
        (d := C.orbitD ⊤) (orbit_exact_total hF hA hU hdim)
        (fun k hk => ⟨fun q => ((hdim k hk).false q.out).elim⟩) _ m (by omega)
  exact ChainComplex.exactAt_of_injective_of_range (subOrb C _ _ _) (subOrb_injective C _ _ _)
    (subOrb_comm C _ _ _) (fun k => (subOrb_range C _ _ _ k).symm) h

omit [Finite G] in
/-- **`H̃₀(C^{[n]} / G)` is free** (graph-like). -/
theorem famSub_orbit_free (hgl : C.GraphLike) :
    Module.Free ℤ (Hom (A := fun k => OrbitQ (⊤ : Subgroup G)
        ((famSub hA hU {Q : Subgroup G | n ∣ Nat.card Q} hP).S k))
      ((famSub hA hU {Q : Subgroup G | n ∣ Nat.card Q} hP).orbitD ⊤) (fun _ => ⊤) 1) :=
  free_hom_one_of_graphLike (A := fun k => OrbitQ (⊤ : Subgroup G)
      ((famSub hA hU {Q : Subgroup G | n ∣ Nat.card Q} hP).S k))
    (d := (famSub hA hU {Q : Subgroup G | n ∣ Nat.card Q} hP).orbitD ⊤)
    (orbit_graphLike_subG C _ _ _ hgl)

end Div

end CDCompact.OS5.L58

namespace CDCompact

open OS5 OS5.L58

/-- **[OS02, Lemma 5.8]** (the `G`-orbit case), chain level. Let `F` be
separating with `(G, F) ∈ 𝒰` and `F_c ⊆ F₀ ⊆ F` a subfamily. Then for every `n > 1`,
`Δ((F₀)_{[n]})/G` is homologically `0`-dimensional.

**[OS02, Lemma 5.8]** (the `G`-orbit case), chain level. -/
theorem osLemma58Perm :
    ∀ (G : Type) [Group G] [Finite G] (F F₀ : Set (Subgroup G)), IsSeparatingFamily F →
      OSChain.InUPerm G F → IsConjClosed F₀ → OSChain.Fc F ⊆ F₀ → F₀ ⊆ F →
      ∀ n : ℕ, 1 < n → ∀ hP : IsConjClosed (famDiv F₀ n),
        NerveOrbitHomDimLE (famDiv F₀ n) hP 0 := by
  intro G _ _ F F₀ hF hU hF₀ hc hsub n _hn hP
  obtain ⟨C, hA, -, hgl, hdim, hUF⟩ := hU
  set 𝓗 : Set (Subgroup G) := {Q | n ∣ Nat.card Q} with h𝓗
  have e𝓗 : ∀ F' : Set (Subgroup G), famDiv F' n = famGe F' 𝓗 := by
    intro F'
    ext K
    constructor
    · rintro ⟨hK, hd⟩; exact ⟨hK, K, hd, le_rfl⟩
    · rintro ⟨hK, H, hH, hHK⟩
      exact ⟨hK, (show n ∣ Nat.card H from hH).trans (Subgroup.card_dvd_of_le hHK)⟩
  have hPF : ∀ H ∈ famGe F 𝓗, ∀ g : G, conjugateBy g H ∈ famGe F 𝓗 := by
    rintro H ⟨hH, Q, hQ, hQH⟩ g
    refine ⟨hF.conj_mem H hH g, conjugateBy g Q, ?_, conjugateBy_mono hQH⟩
    show n ∣ Nat.card (conjugateBy g Q)
    rw [card_conjugateBy]; exact hQ
  suffices ∀ (P : Set (Subgroup G)) (hP : IsConjClosed P), P = famGe F₀ 𝓗 →
      NerveOrbitHomDimLE P hP 0 from this _ hP (e𝓗 F₀)
  rintro P hP rfl
  by_cases hne : (famGe F 𝓗).Nonempty
  · have hup : ∀ H ∈ F, H ∉ F₀ →
        ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m := by
      intro H hH hH0
      by_contra hcr
      exact hH0 (hc ⟨hH, hcr⟩)
    have q1 := fun m => osCor57Chain hA hUF 𝓗 hPF hdim hne ⊤ m
    have q2 := fun m => osCor57ChainF0 𝓗 hsub hup hP hPF ⊤ m
    refine ⟨fun j hj => ?_, ?_⟩
    · have hY := famSub_orbit_exact_ge2 hF hA hUF hdim n hPF (j + 1) (by omega)
      exact (exactAt_iff_of_qisoAt (q2 (j + 1)) (fun _ _ => Submodule.mem_top)
        (fun _ _ => Submodule.mem_top) (fun x _ => EqChainMap.fbar_comm _ ⊤ (j + 1) x)
        (fun v _ => EqChainMap.fbar_comm _ ⊤ (j + 1 + 1) v)).mpr
        ((exactAt_iff_of_qisoAt (q1 (j + 1)) (fun _ _ => Submodule.mem_top)
          (fun _ _ => Submodule.mem_top) (fun x _ => EqChainMap.fbar_comm _ ⊤ (j + 1) x)
          (fun v _ => EqChainMap.fbar_comm _ ⊤ (j + 1 + 1) v)).mp hY)
    · have e1 := homEquivOfQIsoAt _ (q1 1) (fun _ _ => Submodule.mem_top)
        (fun _ _ => Submodule.mem_top) (fun x _ => EqChainMap.fbar_comm _ ⊤ 1 x)
        (fun v _ => EqChainMap.fbar_comm _ ⊤ 2 v)
      have e2 := homEquivOfQIsoAt _ (q2 1) (fun _ _ => Submodule.mem_top)
        (fun _ _ => Submodule.mem_top) (fun x _ => EqChainMap.fbar_comm _ ⊤ 1 x)
        (fun v _ => EqChainMap.fbar_comm _ ⊤ 2 v)
      have := famSub_orbit_free hA hUF n hPF hgl
      exact Module.Free.of_equiv (e1.trans e2.symm)
  · have hemp : ∀ H, H ∉ famGe F₀ 𝓗 := fun H hH => hne ⟨H, famGe_mono hsub 𝓗 hH⟩
    have hz : ∀ k (x : OrbitQ (⊤ : Subgroup G) ((nerveC (famGe F₀ 𝓗) hP).S (k + 2)) →₀ ℤ),
        x = 0 := by
      intro k x
      ext q
      exact (hemp _ ((show Chain ↥(famGe F₀ 𝓗) k from q.out).1 0).2).elim
    refine ⟨fun j _ => fun z _ _ => ⟨0, Submodule.mem_top, by rw [map_zero]; exact (hz j z).symm⟩,
      ?_⟩
    have := (exactAt_iff_subsingleton (A := fun k => OrbitQ (⊤ : Subgroup G)
      ((nerveC (famGe F₀ 𝓗) hP).S k))
      (d := (nerveC (famGe F₀ 𝓗) hP).orbitD ⊤) (P := fun _ => ⊤) 1).mp
      (fun z _ _ => ⟨0, Submodule.mem_top, by rw [map_zero]; exact (hz 0 z).symm⟩)
    infer_instance

end CDCompact
