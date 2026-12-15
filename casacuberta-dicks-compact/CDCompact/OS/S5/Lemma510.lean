/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Defs
import CDCompact.OS.S5.Prop513
import CDCompact.OS.S2.Lemma23Perm
import CDCompact.OS.S3.Examples.OSGraphOf
import CDCompact.Shared.AlgebraicTopology.Smith.Integral
import CDCompact.Shared.Algebra.ChainComplex.Exact
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Connected

/-!
# [OS02, Lemma 5.10], chain level

`CDCompact.osLemma510Perm`. Let `C` be a finite, augmented, `2`-dimensional
H-universal `(G, F)`-complex and `X_s = C^𝓗` its singular part (`OS5.famSub`, `𝓗 = F_{>1}`).
* `X_s ≃ Δ(F_{>1})` and `X_s/G ≃ Δ(F_{>1})/G` in homology (`canonFam_qisoAt`, `osCor57Chain`).
* (b) ⇒ (c): Smith's orbit theorem `orbitComplex_top_exact_int` on `Δ(F_{>1})`.
* (a) ⇒ (c): orbit cycles of `X_s` in degree `≥ 2` vanish (transfer to `⊥`, `orbit_exact_of_cyc`).
* (c) ⇒ (b): orbit counting (`orbitEuler_eq_one`, `card_orbit_split`) gives no free-cell
  contribution, so `χ(Δ(F_{>1})) = 1` (`stabEulerP_eq`); `G` is transitive on the components of
  the comparability graph (`trans_of_orbit_conn`), all with the same Euler sum, so there is one
  component (`zz_of_euler`, `exactAt_of_reflTransGen`). Then `H₁(X_s)` has rank `0`
  (`torsion_of_euler`) and is torsion free (`famSub_torsionFree`).
-/

open Subgroup (conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mul conjugateBy_one)
open Finsupp Set MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve Relation

namespace CDCompact.OS5.L510


section Components

variable {G : Type} [Group G] {P : Set (Subgroup G)} (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)

/-- The action of `g` on `↥P`. -/
@[reducible] def sm (g : G) (x : ↥P) : ↥P :=
  @HSMul.hSMul G _ _ (@instHSMul G _ (subAct P hP).toSMul) g x

lemma sm_le {g : G} {x y : ↥P} : sm hP g x ≤ sm hP g y ↔ x ≤ y := by
  change conjugateBy g x.1 ≤ conjugateBy g y.1 ↔ x.1 ≤ y.1
  exact (Subgroup.conjugateByOrderIso g).le_iff_le

lemma sm_lt {g : G} {x y : ↥P} : sm hP g x < sm hP g y ↔ x < y := subAct_smul_lt_iff P hP g x y

lemma sm_inv_sm (g : G) (x : ↥P) : sm hP g⁻¹ (sm hP g x) = x :=
  Subtype.ext (conjugateBy_inv_conjugateBy g x.1)

lemma sm_sm_inv (g : G) (x : ↥P) : sm hP g (sm hP g⁻¹ x) = x := by
  simpa using sm_inv_sm hP g⁻¹ x

lemma sm_mul (g h : G) (x : ↥P) : sm hP (g * h) x = sm hP g (sm hP h x) :=
  Subtype.ext (conjugateBy_mul g h x.1)

lemma sm_one (x : ↥P) : sm hP 1 x = x := Subtype.ext (conjugateBy_one x.1)

lemma zz_sm {g : G} {x y : ↥P} (h : ReflTransGen (SymmGen (· ≤ ·)) x y) :
    ReflTransGen (SymmGen (· ≤ ·)) (sm hP g x) (sm hP g y) := by
  induction h with
  | refl => exact ReflTransGen.refl
  | tail _ hbc ih =>
    refine ih.tail ?_
    rcases hbc with hbc | hbc
    · exact Or.inl ((sm_le hP).mpr hbc)
    · exact Or.inr ((sm_le hP).mpr hbc)

/-- `x` lies in the `G`-saturation of the component of `a`. -/
def InvC (a x : ↥P) : Prop := ∃ g : G, ReflTransGen (SymmGen (· ≤ ·)) (sm hP g x) a

lemma invC_sm (a : ↥P) (k : G) (x : ↥P) : InvC hP a (sm hP k x) ↔ InvC hP a x := by
  constructor
  · rintro ⟨g, hg⟩; exact ⟨g * k, by rw [sm_mul]; exact hg⟩
  · rintro ⟨g, hg⟩; exact ⟨g * k⁻¹, by rw [sm_mul, sm_inv_sm]; exact hg⟩

/-- **The orbit space is connected ⇒ `G` is transitive on components.** -/
theorem trans_of_orbit_conn
    (hconn : ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S n) →₀ ℤ)
      ((nerveC P hP).orbitD ⊤) (fun _ => ⊤) 1) (a b : ↥P) : InvC hP a b := by
  classical
  let f : ↥P → ℤ := fun x => if InvC hP a x then 1 else 0
  have hfinv : ∀ k x, f (sm hP k x) = f x := fun k x => by
    simp only [f, invC_sm]
  have hfedge : ∀ x y : ↥P, x < y → f x = f y := by
    intro x y hxy
    have hiff : InvC hP a x ↔ InvC hP a y := by
      constructor
      · rintro ⟨g, hg⟩
        exact ⟨g, (_root_.symm (zz_sm hP (g := g) (ReflTransGen.single (Or.inl hxy.le)))).trans hg⟩
      · rintro ⟨g, hg⟩
        exact ⟨g, (zz_sm hP (g := g) (ReflTransGen.single (Or.inl hxy.le))).trans hg⟩
    simp only [f, hiff]
  let Ψ : (OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S 2) →₀ ℤ) →ₗ[ℤ] ℤ :=
    linearCombination ℤ (fun q => f ((q.out : Chain ↥P 0).1 0))
  have hΨ : ∀ x : Chain ↥P 0 →₀ ℤ, Ψ (proj ℤ ⊤ ((nerveC P hP).S 2) x) = vfun f x := by
    intro x
    have : Ψ ∘ₗ proj ℤ ⊤ ((nerveC P hP).S 2) = vfun f := by
      refine Finsupp.lhom_ext fun s c => ?_
      simp only [LinearMap.comp_apply, proj_single, Ψ, linearCombination_single, vfun]
      obtain ⟨k0, -, hk0⟩ := exists_out (K := (⊤ : Subgroup G)) s
      rw [← hk0]
      exact (congrArg (c • ·) (hfinv k0 _)).trans ((smul_eq_mul _ _).trans (vfun_single' f s c).symm)
    exact congrArg (fun g => g x) this
  let z : (nerveC P hP).S 2 →₀ ℤ :=
    single (Nerve.vtx a : Chain ↥P 0) 1 - single (Nerve.vtx b : Chain ↥P 0) 1
  have hz : (nerveC P hP).orbitD ⊤ 1 (proj ℤ ⊤ _ z) = 0 := by
    rw [orbitD_proj]
    change proj ℤ ⊤ _ (od ↥P 1 (single (Nerve.vtx a) 1 - single (Nerve.vtx b) 1)) = 0
    rw [map_sub, od_one_single, od_one_single, sub_self, map_zero]
  obtain ⟨w, -, hw⟩ := hconn _ Submodule.mem_top hz
  obtain ⟨w', rfl⟩ := proj_surjective (k := ℤ) (K := (⊤ : Subgroup G)) w
  rw [orbitD_proj] at hw
  have h1 := congrArg Ψ hw
  have e1 : Ψ (proj ℤ ⊤ ((nerveC P hP).S 2) ((nerveC P hP).d 2 w')) = 0 :=
    (hΨ _).trans (vfun_od f hfedge w')
  have e2 : Ψ (proj ℤ ⊤ ((nerveC P hP).S 2) z) = f a - f b := by
    refine (hΨ z).trans ?_
    change vfun f (single (Nerve.vtx a) 1 - single (Nerve.vtx b) 1) = _
    rw [map_sub, vfun_single, vfun_single, one_mul, one_mul]
  rw [e1, e2] at h1
  have ha : f a = 1 := if_pos ⟨1, by rw [sm_one]⟩
  by_contra hb
  have : f b = 0 := if_neg hb
  rw [ha, this] at h1
  norm_num at h1

end Components

section Euler

variable {G : Type} [Group G] [Finite G] {P : Set (Subgroup G)} (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)

/-- Conjugation identifies upper sets. -/
def upIso (g : G) (x : ↥P) : {y : ↥P // x < y} ≃o {y : ↥P // sm hP g x < y} where
  toFun y := ⟨sm hP g y.1, (sm_lt hP).mpr y.2⟩
  invFun y := ⟨sm hP g⁻¹ y.1, by
    have := (sm_lt hP (g := g⁻¹)).mpr y.2; rwa [sm_inv_sm] at this⟩
  left_inv y := Subtype.ext (sm_inv_sm hP g y.1)
  right_inv y := Subtype.ext (sm_sm_inv hP g y.1)
  map_rel_iff' {a b} := by
    change sm hP g a.1 ≤ sm hP g b.1 ↔ a.1 ≤ b.1
    exact sm_le hP

/-- **Euler characteristic `1` and transitivity on components force connectivity.** -/
theorem zz_of_euler (htr : ∀ a b : ↥P, InvC hP a b) (he : posetEuler ↥P = 1) :
    ∀ x y : ↥P, ReflTransGen (SymmGen (· ≤ ·)) x y := by
  classical
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  have : Fintype ↥P := Fintype.ofFinite _
  let S : Setoid ↥P := ⟨ReflTransGen (SymmGen (· ≤ ·)),
    ⟨fun _ => ReflTransGen.refl, fun h => _root_.symm h, ReflTransGen.trans⟩⟩
  let Q := Quotient S
  have : Fintype Q := Fintype.ofFinite _
  let f : ↥P → ℤ := fun x => 1 - posetEuler {y : ↥P // x < y}
  have hfinv : ∀ g x, f (sm hP g x) = f x := fun g x => by
    simp only [f, posetEuler_congr (upIso hP g x)]
  let s : Q → ℤ := fun q => ∑ x ∈ Finset.univ.filter (fun x => Quotient.mk S x = q), f x
  have hs : ∀ a b : ↥P, s (Quotient.mk S b) = s (Quotient.mk S a) := by
    intro a b
    obtain ⟨g, hg⟩ := htr a b
    refine Finset.sum_nbij' (sm hP g) (sm hP g⁻¹) ?_ ?_ ?_ ?_ ?_
    · intro x hx
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Quotient.eq] at hx ⊢
      exact (zz_sm hP hx).trans hg
    · intro x hx
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Quotient.eq] at hx ⊢
      have := zz_sm hP (g := g⁻¹) (hx.trans (_root_.symm hg))
      rwa [sm_inv_sm] at this
    · intro x _; exact sm_inv_sm hP g x
    · intro x _; exact sm_sm_inv hP g x
    · intro x _; exact (hfinv g x).symm
  have hsum : posetEuler ↥P = ∑ q : Q, s q := by
    rw [posetEuler_eq_sum_above, finsum_eq_sum_of_fintype]
    exact (Finset.sum_fiberwise Finset.univ (Quotient.mk S) f).symm
  rcases isEmpty_or_nonempty ↥P with hP0 | ⟨⟨a⟩⟩
  · rw [hsum] at he
    have : IsEmpty Q := ⟨fun q => isEmptyElim q.out⟩
    simp at he
  have hconst : ∀ q : Q, s q = s (Quotient.mk S a) := by
    intro q; induction q using Quotient.ind with | _ b => exact hs a b
  rw [hsum, Finset.sum_congr rfl fun q _ => hconst q, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul] at he
  have hQ : (Fintype.card Q : ℤ) = 1 :=
    Int.eq_one_of_mul_eq_one_right (by positivity) he
  have hQ' : Fintype.card Q ≤ 1 := by exact_mod_cast hQ.le
  have hsub := Fintype.card_le_one_iff_subsingleton.mp hQ'
  intro x y
  exact Quotient.exact (Subsingleton.elim (Quotient.mk S x) (Quotient.mk S y))

end Euler
section Xs

variable {G : Type} [Group G] [Finite G]

/-- Orbits of the cells of a permutation complex under `G`. -/
abbrev OQ (D : PermComplex.{0} G ℤ) (n : ℕ) : Type := OrbitQ (⊤ : Subgroup G) (D.S n)

lemma fbar_comm {A B : PermComplex.{0} G ℤ} (φ : EqChainMap A B) (H : Subgroup G) (n : ℕ)
    (x : OrbitQ H (A.S (n + 1)) →₀ ℤ) :
    B.orbitD H n (φ.fbar H (n + 1) x) = φ.fbar H n (A.orbitD H n x) := by
  obtain ⟨y, rfl⟩ := proj_surjective (k := ℤ) (K := H) x
  rw [EqChainMap.fbar_proj, orbitD_proj, orbitD_proj, EqChainMap.fbar_proj, φ.comm]

lemma orbit_exact_zero_nonempty {P : Set (Subgroup G)} (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)
    (h : ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((nerveC P hP).S n) →₀ ℤ)
      ((nerveC P hP).orbitD ⊤) (fun _ => ⊤) 0) : P.Nonempty := by
  by_contra hne
  have hemp : IsEmpty (Chain ↥P 0) := ⟨fun σ => hne ⟨_, (σ.1 0).2⟩⟩
  let u : (nerveC P hP).S 1 := PUnit.unit
  obtain ⟨w, -, hw⟩ := h (single (omk ⊤ u) 1) Submodule.mem_top
    (by ext q; exact (q.out : PEmpty).elim)
  have : w = 0 := by ext q; exact hemp.elim (q.out : Chain ↥P 0)
  rw [this, map_zero] at hw
  have h1 := congrArg (fun x => x (omk ⊤ u)) hw
  simp at h1

variable {C : PermComplex.{0} G ℤ} (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F)
  (𝓗 : Set (Subgroup G)) (hP : ∀ H ∈ famGe F 𝓗, ∀ g : G, conjugateBy g H ∈ famGe F 𝓗)

include hA hU in
/-- `C^𝓗` and `Δ(F_{≥𝓗})` are exact in the same degrees. -/
theorem famSub_exact_iff (hne : (famGe F 𝓗).Nonempty) (m : ℕ) :
    ExactAt (C := fun n => (famSub hA hU 𝓗 hP).S n →₀ ℤ) (famSub hA hU 𝓗 hP).d (fun _ => ⊤) m ↔
      ExactAt (C := fun n => oS ↥(famGe F 𝓗) n →₀ ℤ) (od ↥(famGe F 𝓗)) (fun _ => ⊤) m :=
  exactAt_iff_of_qisoAt (canonFam_qisoAt hA hU 𝓗 hP hne m)
    (fun _ _ => Submodule.mem_top) (fun _ _ => Submodule.mem_top)
    (fun x _ => (canonFam hA hU 𝓗 hP).comm m x) (fun v _ => (canonFam hA hU 𝓗 hP).comm (m + 1) v)

include hA hU in
/-- `C^𝓗/G` and `Δ(F_{≥𝓗})/G` are exact in the same degrees. -/
theorem famSub_orbit_exact_iff {N : ℕ} (hb : C.Bounded N) (hne : (famGe F 𝓗).Nonempty)
    (m : ℕ) :
    ExactAt (C := fun n => OQ (famSub hA hU 𝓗 hP) (n) →₀ ℤ)
      ((famSub hA hU 𝓗 hP).orbitD ⊤) (fun _ => ⊤) m ↔
      ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((nerveC (famGe F 𝓗) hP).S n) →₀ ℤ)
        ((nerveC (famGe F 𝓗) hP).orbitD ⊤) (fun _ => ⊤) m :=
  exactAt_iff_of_qisoAt (osCor57Chain hA hU 𝓗 hP hb hne ⊤ m)
    (fun _ _ => Submodule.mem_top) (fun _ _ => Submodule.mem_top)
    (fun x _ => fbar_comm _ ⊤ m x) (fun v _ => fbar_comm _ ⊤ (m + 1) v)

lemma cyc4_zero (hex : C.Exact) (hdim : C.DimLE 2) (z : C.S 4 →₀ ℤ) (hz : C.d 3 z = 0) :
    z = 0 := by
  obtain ⟨w, -, hw⟩ := hex 3 z Submodule.mem_top hz
  have : w = 0 := by ext s; exact ((hdim 5 le_rfl).false s).elim
  rw [← hw, this, map_zero]

include hA hU in
lemma val_famSub_d (n : ℕ) (x : (famSub hA hU 𝓗 hP).S (n + 1) →₀ ℤ) :
    mapDomain Subtype.val ((famSub hA hU 𝓗 hP).d n x) = C.d n (mapDomain Subtype.val x) :=
  val_subD _ (famCov_closed hA hU 𝓗) n x

include hA hU in
/-- Cycles of `C^𝓗` in degree `≥ 2` vanish. -/
lemma famSub_cyc_zero (hex : C.Exact) (hdim : C.DimLE 2) (k : ℕ) (hk : 3 ≤ k)
    (x : (famSub hA hU 𝓗 hP).S (k + 1) →₀ ℤ) (hx : (famSub hA hU 𝓗 hP).d k x = 0) : x = 0 := by
  rcases Nat.eq_or_lt_of_le hk with rfl | hlt
  · refine mapDomain_injective Subtype.val_injective ?_
    rw [mapDomain_zero]
    refine cyc4_zero hex hdim _ ?_
    rw [← val_famSub_d hA hU 𝓗 hP, hx, mapDomain_zero]
  · ext s; exact ((hdim (k + 1) (by omega)).false s.1).elim

include hA hU in
theorem famSub_exact_ge3 (hex : C.Exact) (hdim : C.DimLE 2) (m : ℕ) (hm : 3 ≤ m) :
    ExactAt (C := fun n => (famSub hA hU 𝓗 hP).S n →₀ ℤ) (famSub hA hU 𝓗 hP).d
      (fun _ => ⊤) m := by
  intro z _ hz
  rw [famSub_cyc_zero hA hU 𝓗 hP hex hdim m hm z hz]
  exact ⟨0, Submodule.mem_top, map_zero _⟩

/-- Orbit cycles vanish where cycles vanish (transfer to `⊥`). -/
theorem orbit_exact_of_cyc (D : PermComplex.{0} G ℤ) (m : ℕ)
    (hcyc : ∀ x : D.S (m + 1) →₀ ℤ, D.d m x = 0 → x = 0) :
    ExactAt (C := fun n => OQ D n →₀ ℤ) (D.orbitD ⊤) (fun _ => ⊤) m := by
  classical
  letI : Fintype (G ⧸ (⊥ : Subgroup G)) := Fintype.ofFinite _
  intro z _ hz
  have htr : D.orbitD ⊥ m (D.tr ⊥ (m + 1) z) = 0 := by rw [← tr_orbitD, hz, map_zero]
  obtain ⟨x, hx⟩ := proj_surjective (k := ℤ) (K := (⊥ : Subgroup G)) (D.tr ⊥ (m + 1) z)
  rw [← hx, orbitD_proj] at htr
  have hdx : D.d m x = 0 := proj_bot_injective (by rw [htr, map_zero])
  have h0 : D.tr ⊥ (m + 1) z = 0 := by rw [← hx, hcyc x hdx, map_zero]
  have := toTop_tr (C := D) (P := ⊥) (m + 1) z
  rw [h0, map_zero] at this
  have hc : (Fintype.card (G ⧸ (⊥ : Subgroup G)) : ℤ) ≠ 0 := by
    exact_mod_cast Fintype.card_ne_zero
  have hz0 : z = 0 := (smul_eq_zero.mp this.symm).resolve_left hc
  rw [hz0]
  exact ⟨0, Submodule.mem_top, map_zero _⟩

include hA hU in
theorem famSub_orbit_exact_ge3 (hex : C.Exact) (hdim : C.DimLE 2) (m : ℕ) (hm : 3 ≤ m) :
    ExactAt (C := fun n => OQ (famSub hA hU 𝓗 hP) (n) →₀ ℤ)
      ((famSub hA hU 𝓗 hP).orbitD ⊤) (fun _ => ⊤) m :=
  orbit_exact_of_cyc _ m (famSub_cyc_zero hA hU 𝓗 hP hex hdim m hm)

include hA hU in
/-- **Torsion in `H₁(C^𝓗)` vanishes** (`C` acyclic and `2`-dimensional). -/
theorem famSub_torsionFree (hex : C.Exact) (hdim : C.DimLE 2)
    (z : (famSub hA hU 𝓗 hP).S 3 →₀ ℤ) (hz : (famSub hA hU 𝓗 hP).d 2 z = 0) (a : ℤ) (ha : a ≠ 0)
    (w : (famSub hA hU 𝓗 hP).S 4 →₀ ℤ) (hw : (famSub hA hU 𝓗 hP).d 3 w = a • z) :
    ∃ u, (famSub hA hU 𝓗 hP).d 3 u = z := by
  classical
  set Y := gCov (famCov C F 𝓗)
  have hz' : C.d 2 (mapDomain Subtype.val z) = 0 := by
    rw [← val_famSub_d hA hU 𝓗 hP, hz, mapDomain_zero]
  obtain ⟨u, -, hu⟩ := hex 2 _ Submodule.mem_top hz'
  have hw' : C.d 3 (mapDomain Subtype.val w) = a • mapDomain Subtype.val z := by
    rw [← val_famSub_d hA hU 𝓗 hP, hw, mapDomain_smul]
  have hau : a • u = mapDomain Subtype.val w := by
    have := cyc4_zero hex hdim (a • u - mapDomain Subtype.val w)
      (by rw [map_sub, map_zsmul, hu, hw', sub_self])
    exact sub_eq_zero.mp this
  have husupp : u ∈ supported ℤ ℤ (Y 4) := by
    rw [mem_supported]
    intro s hs
    have h1 : (a • u) s ≠ 0 := by
      rw [Finsupp.smul_apply, smul_eq_mul]
      exact mul_ne_zero ha (Finsupp.mem_support_iff.mp hs)
    rw [hau] at h1
    exact (mem_supported ℤ _).mp (val_mem_supported' Y w) (Finsupp.mem_support_iff.mpr h1)
  refine ⟨u.subtypeDomain (· ∈ Y 4), mapDomain_injective Subtype.val_injective ?_⟩
  rw [val_famSub_d hA hU 𝓗 hP, mapDomain_subtypeDomain_subtype husupp, hu]

end Xs
section Count

variable {G : Type} [Group G] [Finite G]

variable {C : PermComplex.{0} G ℤ} (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F)
  (𝓗 : Set (Subgroup G)) (hP : ∀ H ∈ famGe F 𝓗, ∀ g : G, conjugateBy g H ∈ famGe F 𝓗)

include hU in
lemma mem_Y_iff (h𝓗 : famGe F 𝓗 = famAbove F ⊥) (n : ℕ) (s : C.S (n + 2)) :
    s ∈ gCov (famCov C F 𝓗) (n + 2) ↔ stabilizer G s ≠ ⊥ := by
  rw [mem_gCov_famCov hU, h𝓗]
  exact ⟨fun h => h.2.ne', fun h => ⟨hU.1 n s, bot_lt_iff_ne_bot.mpr h⟩⟩

include hU in
lemma card_split (hfin : C.IsFin) (h𝓗 : famGe F 𝓗 = famAbove F ⊥) (n : ℕ) :
    (Nat.card (C.S (n + 2)) : ℤ) =
      Nat.card ↥(gCov (famCov C F 𝓗) (n + 2)) + OSChain.stabCountP C n ⊥ := by
  classical
  have : Fintype (C.S (n + 2)) := @Fintype.ofFinite _ (hfin (n + 2))
  have e : OSChain.stabCountP C n ⊥ =
      Nat.card {s : C.S (n + 2) // ¬ s ∈ gCov (famCov C F 𝓗) (n + 2)} :=
    Nat.card_congr (Equiv.subtypeEquivRight fun s => by
      rw [mem_Y_iff hU 𝓗 h𝓗, not_not])
  rw [e]
  change (Nat.card (C.S (n + 2)) : ℤ) = Nat.card {s // s ∈ gCov (famCov C F 𝓗) (n + 2)} + _
  simp only [Nat.card_eq_fintype_card]
  rw [Fintype.card_subtype_compl]
  have := Fintype.card_subtype_le (fun s : C.S (n + 2) => s ∈ gCov (famCov C F 𝓗) (n + 2))
  omega

include hA hU in
lemma card_orbit_split (hfin : C.IsFin) (h𝓗 : famGe F 𝓗 = famAbove F ⊥) (n : ℕ) :
    (Nat.card (orbitRel.Quotient G (C.S (n + 2))) : ℚ) =
      Nat.card (OQ (famSub hA hU 𝓗 hP) ((n + 2))) +
        (OSChain.stabCountP C n ⊥ : ℚ) / Nat.card G := by
  classical
  have : Fintype (C.S (n + 2)) := @Fintype.ofFinite _ (hfin (n + 2))
  set Y := gCov (famCov C F 𝓗) (n + 2)
  letI : MulAction G ((famSub hA hU 𝓗 hP).S (n + 2)) := (famSub hA hU 𝓗 hP).mulAction (n + 2)
  have : Fintype ((famSub hA hU 𝓗 hP).S (n + 2)) := Fintype.ofFinite _
  rw [card_orbitQ_top, MulAction.card_orbits_eq_sum_one_div_index_univ, MulAction.card_orbits_eq_sum_one_div_index_univ]
  have hstab : ∀ i : (famSub hA hU 𝓗 hP).S (n + 2), stabilizer G i = stabilizer G i.1 := by
    intro i; ext g
    simp only [mem_stabilizer_iff]
    exact Subtype.ext_iff
  simp only [hstab]
  rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (· ∈ Y)]
  congr 1
  · exact (Finset.sum_subtype _ (fun x => by simp [Y]) (fun s => 1 / ((stabilizer G s).index : ℚ)))
  · have hterm : ∀ s ∈ Finset.univ.filter (fun s => ¬ s ∈ Y),
        1 / ((stabilizer G s).index : ℚ) = 1 / (Nat.card G : ℚ) := by
      intro s hs
      have : stabilizer G s = ⊥ := by
        by_contra h
        exact (Finset.mem_filter.mp hs).2 ((mem_Y_iff hU 𝓗 h𝓗 n s).mpr h)
      rw [this, Subgroup.index_bot]
    rw [Finset.sum_congr rfl hterm, Finset.sum_const, nsmul_eq_mul, mul_one_div]
    congr 1
    have e : OSChain.stabCountP C n ⊥ = (Finset.univ.filter (fun s => ¬ s ∈ Y)).card := by
      rw [OSChain.stabCountP, Nat.card_eq_fintype_card, Fintype.card_subtype]
      congr 1
      ext s
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      rw [mem_Y_iff hU 𝓗 h𝓗, not_not]
    rw [e]

end Count
section Main

variable {G : Type} [Group G] [Finite G]

lemma famGe_famAbove_bot (F : Set (Subgroup G)) :
    famGe F (famAbove F ⊥) = famAbove F ⊥ := by
  ext K
  exact ⟨fun ⟨hK, _, ⟨_, hbH⟩, hHK⟩ => ⟨hK, lt_of_lt_of_le hbH hHK⟩,
    fun ⟨hK, hb⟩ => ⟨hK, K, ⟨hK, hb⟩, le_rfl⟩⟩

lemma bot_mem_of_sep {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) : (⊥ : Subgroup G) ∈ F := by
  obtain ⟨H, hH⟩ := hF.nonempty
  exact hF.le_mem H hH ⊥ bot_le

lemma exact_of_huniv {C : PermComplex.{0} G ℤ} {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hU : C.HUniv F) : C.Exact := by
  have h := hU.2 ⊥ (bot_mem_of_sep hF)
  have hfix : ∀ n, C.FixOf ((⊥ : Subgroup G) : Set G) n = Set.univ := fun n => by
    ext s
    simp only [FixOf, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
    intro g hg
    rw [SetLike.mem_coe, Subgroup.mem_bot] at hg
    rw [hg, one_smul]
  intro m
  have := h m
  simp only [hfix, supported_univ] at this
  exact this

variable {C : PermComplex.{0} G ℤ} (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F)
  (𝓗 : Set (Subgroup G)) (hP : ∀ H ∈ famGe F 𝓗, ∀ g : G, conjugateBy g H ∈ famGe F 𝓗)

include hA hU in
lemma card_Y1 (hne : (famGe F 𝓗).Nonempty) :
    Nat.card ((famSub hA hU 𝓗 hP).S 1) = 1 ∧
      Nat.card (OQ (famSub hA hU 𝓗 hP) (1)) = 1 := by
  obtain ⟨u, hu⟩ := hA.point
  have hsub : Subsingleton ((famSub hA hU 𝓗 hP).S 1) :=
    ⟨fun a b => Subtype.ext ((hu a.1).trans (hu b.1).symm)⟩
  have hnon : Nonempty ((famSub hA hU 𝓗 hP).S 1) := by
    obtain ⟨K, hK⟩ := hne
    refine ⟨⟨u, Set.mem_iUnion.mpr ⟨⟨K, hK⟩, ?_⟩⟩⟩
    change u ∈ C.FixOf _ 1
    rw [fixOf_one hA]; trivial
  have hsubQ : Subsingleton (OQ (famSub hA hU 𝓗 hP) (1)) :=
    ⟨fun a b => Quotient.inductionOn₂ a b fun x y => congrArg _ (Subsingleton.elim x y)⟩
  have hnonQ : Nonempty (OQ (famSub hA hU 𝓗 hP) (1)) :=
    ⟨@omk G _ _ ((famSub hA hU 𝓗 hP).mulAction 1) ⊤ hnon.some⟩
  exact ⟨Nat.card_eq_one_iff_unique.mpr ⟨hsub, hnon⟩, Nat.card_eq_one_iff_unique.mpr ⟨hsubQ, hnonQ⟩⟩

include hA hU in
/-- **[OS02, Lemma 5.10], core**, for `P = F_{≥𝓗} = F_{>1}`. -/
theorem lemma510_core (hF : IsSeparatingFamily F) (hfin : C.IsFin) (hdim : C.DimLE 2)
    (h𝓗 : famGe F 𝓗 = famAbove F ⊥) :
    (NerveOrbitConnH1 (famGe F 𝓗) hP ↔ NerveAcyclicIn (famGe F 𝓗)) ∧
      (NerveAcyclicIn (famGe F 𝓗) ↔ NerveOrbitAcyclic (famGe F 𝓗) hP) := by
  classical
  set P := famGe F 𝓗 with hPdef
  have hbot := bot_mem_of_sep hF
  have hex := exact_of_huniv hF hU
  have hb : C.Bounded 5 := hdim
  have : ∀ n, Finite (C.S n) := hfin
  -- (b) ⇒ (c): Smith's orbit theorem
  have bc : NerveAcyclicIn P → NerveOrbitAcyclic P hP := fun h m =>
    orbitComplex_top_exact_int (C := nerveC P hP) ⟨fun x => (x : PEmpty).elim⟩
      (nerveC_bounded P hP) (fun k => (exactAt_inP_iff_subtype P k).mp (h k)) m
  -- (a) ⇒ (c): higher orbit homology of `C^𝓗 / G` vanishes
  have ac : NerveOrbitConnH1 P hP → NerveOrbitAcyclic P hP := by
    intro h m
    by_cases hm : m ≤ 2
    · exact h m hm
    have hne := orbit_exact_zero_nonempty hP (h 0 (by norm_num))
    exact (famSub_orbit_exact_iff hA hU 𝓗 hP hb hne m).mp
      (famSub_orbit_exact_ge3 hA hU 𝓗 hP hex hdim m (by omega))
  -- (c) ⇒ (b): Euler characteristic and components
  have cb : NerveOrbitAcyclic P hP → NerveAcyclicIn P := by
    intro hc
    have hne := orbit_exact_zero_nonempty hP (hc 0)
    have hDo : ∀ m, ExactAt (C := fun n => OQ (famSub hA hU 𝓗 hP) (n) →₀ ℤ)
        ((famSub hA hU 𝓗 hP).orbitD ⊤) (fun _ => ⊤) m :=
      fun m => (famSub_orbit_exact_iff hA hU 𝓗 hP hb hne m).mpr (hc m)
    have hD0 : IsEmpty ((famSub hA hU 𝓗 hP).S 0) := ⟨fun s => hA.empty0.false s.1⟩
    have hD5 : IsEmpty ((famSub hA hU 𝓗 hP).S 5) := ⟨fun s => (hb 5 le_rfl).false s.1⟩
    obtain ⟨hc1, hco1⟩ := card_Y1 hA hU 𝓗 hP hne
    -- orbit count of `C^𝓗`
    have hK4 : ∑ n ∈ Finset.range 3, (-1 : ℤ) ^ n *
        (Nat.card (OQ (famSub hA hU 𝓗 hP) ((n + 2))) : ℤ) = 1 := by
      have h := euler_eq_zero (A := fun n => OQ (famSub hA hU 𝓗 hP) (n)) ((famSub hA hU 𝓗 hP).orbitD ⊤)
        ((famSub hA hU 𝓗 hP).orbitComplex ⊤).dd hDo ⟨fun q => hD0.false q.out⟩ (N := 5)
        ⟨fun q => hD5.false q.out⟩
      have e0 : Nat.card (OQ (famSub hA hU 𝓗 hP) (0)) = 0 :=
        @Nat.card_of_isEmpty _ ⟨fun q => hD0.false q.out⟩
      have e5 : Nat.card (OQ (famSub hA hU 𝓗 hP) (5)) = 0 :=
        @Nat.card_of_isEmpty _ ⟨fun q => hD5.false q.out⟩
      simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h ⊢
      rw [e0, e5, hco1] at h
      norm_num at h ⊢
      linarith
    have hK5 := OSChain.orbitEuler_eq_one hA hfin (N := 3) hdim hF hU
    have hK6 := card_orbit_split hA hU 𝓗 hP hfin h𝓗
    have hG : (Nat.card G : ℚ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    have hstab : ∑ n ∈ Finset.range 3, (-1 : ℤ) ^ n * (OSChain.stabCountP C n ⊥ : ℤ) = 0 := by
      set a := fun n => (Nat.card (OQ (famSub hA hU 𝓗 hP) (n + 2)) : ℚ) with ha
      set s := fun n => (OSChain.stabCountP C n ⊥ : ℚ) with hs
      set g := (Nat.card G : ℚ) with hg
      have h4 : (∑ n ∈ Finset.range 3, (-1 : ℚ) ^ n * a n) = 1 := by
        simp only [ha]; exact_mod_cast hK4
      have h5 : (∑ n ∈ Finset.range 3, (-1 : ℚ) ^ n * (a n + s n / g)) = 1 := by
        simp only [ha, hs, hg]; refine Eq.trans ?_ hK5
        exact Finset.sum_congr rfl fun n _ => by rw [hK6 n]
      simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h4 h5
      have key : (s 0 - s 1 + s 2) / g = 0 := by
        have : (s 0 - s 1 + s 2) / g =
            ((0 : ℚ) + (-1) ^ 0 * (a 0 + s 0 / g) + (-1) ^ 1 * (a 1 + s 1 / g) +
              (-1) ^ 2 * (a 2 + s 2 / g)) -
            ((0 : ℚ) + (-1) ^ 0 * a 0 + (-1) ^ 1 * a 1 + (-1) ^ 2 * a 2) := by ring
        rw [this, h4, h5, sub_self]
      have hq : s 0 - s 1 + s 2 = 0 := by
        rcases div_eq_zero_iff.mp key with h | h
        · exact h
        · exact absurd h hG
      have hz : ((OSChain.stabCountP C 0 ⊥ : ℤ) - OSChain.stabCountP C 1 ⊥ +
          OSChain.stabCountP C 2 ⊥) = 0 := by
        have : ((((OSChain.stabCountP C 0 ⊥ : ℤ) - OSChain.stabCountP C 1 ⊥ +
            OSChain.stabCountP C 2 ⊥) : ℤ) : ℚ) = 0 := by push_cast; exact hq
        exact_mod_cast this
      simp only [Finset.sum_range_succ, Finset.sum_range_zero]
      linear_combination hz
    have hpe : posetEuler ↥P = 1 := by
      have := OSChain.stabEulerP_eq hA hfin (N := 3) hdim hU ⊥ hbot
      rw [hstab] at this
      rw [h𝓗]; linarith
    have hzz := zz_of_euler hP (trans_of_orbit_conn hP (hc 1)) hpe
    have hN01 := exactAt_of_reflTransGen ⟨⟨_, hne.some_mem⟩⟩ hzz
    have hD01 : ∀ m ≤ 1, ExactAt (C := fun n => (famSub hA hU 𝓗 hP).S n →₀ ℤ) (famSub hA hU 𝓗 hP).d (fun _ => ⊤) m :=
      fun m hm => (famSub_exact_iff hA hU 𝓗 hP hne m).mpr (hN01 m hm)
    have hD3 := famSub_exact_ge3 hA hU 𝓗 hP hex hdim
    -- cell count of `C^𝓗`
    have hK1 : ∑ n ∈ Finset.range 3, (-1 : ℤ) ^ n * (Nat.card (C.S (n + 2)) : ℤ) = 1 := by
      have h := OSChain.euler_fixOf C hA hfin (N := 3) hdim _ (hU.2 ⊥ hbot)
      have hfix : ∀ n, Nat.card (C.FixOf ((⊥ : Subgroup G) : Set G) (n + 2)) =
          Nat.card (C.S (n + 2)) := fun n => by
        refine Nat.card_congr ((Equiv.subtypeEquivRight fun s => ?_).trans (Equiv.Set.univ _))
        simp only [Set.mem_univ, iff_true]
        intro g hg
        rw [SetLike.mem_coe, Subgroup.mem_bot] at hg
        rw [hg, one_smul]
      simpa only [hfix] using h
    have hK2 := card_split hU 𝓗 hfin h𝓗
    have hχ : ∑ k ∈ Finset.range (5 + 1), (-1 : ℤ) ^ k * (Nat.card ((famSub hA hU 𝓗 hP).S k) : ℤ) = 0 := by
      have e0 : Nat.card ((famSub hA hU 𝓗 hP).S 0) = 0 := @Nat.card_of_isEmpty _ hD0
      have e5 : Nat.card ((famSub hA hU 𝓗 hP).S 5) = 0 := @Nat.card_of_isEmpty _ hD5
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, hK2] at hstab hK1 ⊢
      rw [e0, e5, hc1]
      change _ + _ + (-1 : ℤ) ^ 2 * (Nat.card ↥(gCov (famCov C F 𝓗) (0 + 2)) : ℤ) +
        (-1 : ℤ) ^ 3 * (Nat.card ↥(gCov (famCov C F 𝓗) (1 + 2)) : ℤ) +
        (-1 : ℤ) ^ 4 * (Nat.card ↥(gCov (famCov C F 𝓗) (2 + 2)) : ℤ) + _ = 0
      norm_num at hstab hK1 ⊢
      linarith
    have hD2 : ExactAt (C := fun n => (famSub hA hU 𝓗 hP).S n →₀ ℤ) (famSub hA hU 𝓗 hP).d (fun _ => ⊤) 2 := by
      intro z _ hz
      obtain ⟨a, ha, w, hw⟩ := ChainComplex.torsion_of_euler (A := (famSub hA hU 𝓗 hP).S) (famSub hA hU 𝓗 hP).d hD0 hD5 (famSub hA hU 𝓗 hP).dd 2 (by norm_num)
        (fun m hm => by
          rcases Nat.lt_or_ge m 2 with h | h
          · exact hD01 m (by omega)
          · exact hD3 m (by omega)) hχ z hz
      obtain ⟨u, hu⟩ := famSub_torsionFree hA hU 𝓗 hP hex hdim z hz a ha w hw
      exact ⟨u, Submodule.mem_top, hu⟩
    intro m
    refine (exactAt_inP_iff_subtype P m).mpr ((famSub_exact_iff hA hU 𝓗 hP hne m).mp ?_)
    rcases Nat.lt_or_ge m 2 with h | h
    · exact hD01 m (by omega)
    rcases Nat.eq_or_lt_of_le h with rfl | h
    · exact hD2
    · exact hD3 m (by omega)
  exact ⟨⟨fun h => cb (ac h), fun h m _ => bc h m⟩, ⟨bc, cb⟩⟩

end Main

end CDCompact.OS5.L510

namespace CDCompact

open OS5 OS5.L510 in
/-- **[OS02, Lemma 5.10]**, chain level. Let `F` be separating with
`(G, F) ∈ 𝒰`. Then the following are equivalent: (a) `Δ(F_{>1})/G` is connected with
`H₁ = 0`; (b) `Δ(F_{>1})` is acyclic; (c) `Δ(F_{>1})/G` is acyclic. (Stated as
(a) ↔ (b) and (b) ↔ (c).)

**[OS02, Lemma 5.10]**, chain level. -/
theorem osLemma510Perm :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      OSChain.InUPerm G F → ∀ hP : IsConjClosed (famAbove F ⊥),
        (NerveOrbitConnH1 (famAbove F ⊥) hP ↔ NerveAcyclicIn (famAbove F ⊥)) ∧
        (NerveAcyclicIn (famAbove F ⊥) ↔ NerveOrbitAcyclic (famAbove F ⊥) hP) := by
  intro G _ _ F hF ⟨C, hA, hfin, _, hdim, hU⟩
  have e : famAbove F ⊥ = famGe F (famAbove F ⊥) := (famGe_famAbove_bot F).symm
  rw [e]
  intro hP
  exact lemma510_core hA hU _ hP hF hfin hdim (famGe_famAbove_bot F)

end CDCompact
