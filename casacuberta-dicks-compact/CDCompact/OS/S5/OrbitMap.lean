/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Cone

/-!
# [OS02, Prop. 5.5], map form: equivariant homology isomorphisms induce them on orbits

For an equivariant chain map `φ : A → B` of bounded permutation complexes (with `A₀ = B₀ = ∅`)
that is a homology isomorphism in every degree, the induced map `φ / H` on `H`-orbit complexes
is a homology isomorphism in every degree (`orbit_qisoAt`), for any subgroup `H`.

Proof: the cone is exact (`coneC_exact`), hence its orbit complex is exact by Smith's theorem
(`oExact_of_fExact`). The `H`-orbits of `B_{n+1} ⊔ A_n` split as `B`-orbits ⊔ `A`-orbits
(`oinl`, `oinr`, `orbit_split_eq_zero`), and the orbit cone differential is the cone of `φ / H`.
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5

namespace EqChainMap

variable {G : Type} [Group G] {A B : PermComplex.{0} G ℤ} (φ : EqChainMap A B) (H : Subgroup G)

/-- The map induced on `H`-orbit chains. -/
noncomputable def fbar (n : ℕ) : (OrbitQ H (A.S n) →₀ ℤ) →ₗ[ℤ] (OrbitQ H (B.S n) →₀ ℤ) :=
  linearCombination ℤ fun q => proj ℤ H _ (φ.f n (single q.out 1))

lemma fbar_proj (n : ℕ) (x : A.S n →₀ ℤ) :
    φ.fbar H n (proj ℤ H _ x) = proj ℤ H _ (φ.f n x) := by
  have : φ.fbar H n ∘ₗ proj ℤ H _ = proj ℤ H _ ∘ₗ φ.f n := by
    refine Finsupp.lhom_ext fun s c => ?_
    simp only [LinearMap.comp_apply, proj_single, fbar, linearCombination_single]
    obtain ⟨k0, hk0, hout⟩ := exists_out (K := H) s
    rw [← hout, ← act_single, φ.equiv, proj_act_of_mem hk0]
    conv_rhs => rw [← Finsupp.smul_single_one s c, map_smul]
    rw [map_smul]
  exact congrArg (fun g => g x) this

/-- `B`-orbits inside cone orbits. -/
noncomputable def oinl (n : ℕ) (q : OrbitQ H (B.S (n + 1))) : OrbitQ H (φ.coneC.S (n + 1)) :=
  omk H (show φ.coneC.S (n + 1) from Sum.inl q.out)

/-- `A`-orbits inside cone orbits. -/
noncomputable def oinr (n : ℕ) (q : OrbitQ H (A.S n)) : OrbitQ H (φ.coneC.S (n + 1)) :=
  omk H (show φ.coneC.S (n + 1) from Sum.inr q.out)

lemma oinl_omk (n : ℕ) (b : B.S (n + 1)) :
    φ.oinl H n (omk H b) = omk H (show φ.coneC.S (n + 1) from Sum.inl b) := by
  obtain ⟨k0, hk0, hout⟩ := exists_out (K := H) b
  rw [oinl, ← hout]
  exact omk_smul_of_mem hk0 (show φ.coneC.S (n + 1) from Sum.inl b)

lemma oinr_omk (n : ℕ) (a : A.S n) :
    φ.oinr H n (omk H a) = omk H (show φ.coneC.S (n + 1) from Sum.inr a) := by
  obtain ⟨k0, hk0, hout⟩ := exists_out (K := H) a
  rw [oinr, ← hout]
  exact omk_smul_of_mem hk0 (show φ.coneC.S (n + 1) from Sum.inr a)

lemma oinl_injective (n : ℕ) : Function.Injective (φ.oinl H n) := by
  intro q q' h
  obtain ⟨k, hk, hkq⟩ := omk_eq_iff.mp h
  have : k • q'.out = q.out := Sum.inl_injective hkq
  rw [← Quotient.out_eq q, ← Quotient.out_eq q']
  exact (omk_eq_iff.mpr ⟨k, hk, this⟩)

lemma oinr_injective (n : ℕ) : Function.Injective (φ.oinr H n) := by
  intro q q' h
  obtain ⟨k, hk, hkq⟩ := omk_eq_iff.mp h
  have : k • q'.out = q.out := Sum.inr_injective hkq
  rw [← Quotient.out_eq q, ← Quotient.out_eq q']
  exact (omk_eq_iff.mpr ⟨k, hk, this⟩)

lemma oinl_ne_oinr (n : ℕ) (q : OrbitQ H (B.S (n + 1))) (q' : OrbitQ H (A.S n)) :
    φ.oinl H n q ≠ φ.oinr H n q' := by
  intro h
  obtain ⟨k, -, hk⟩ := omk_eq_iff.mp h
  cases hk

/-- Orbit chains of the two parts. -/
noncomputable def jB (n : ℕ) : (OrbitQ H (B.S (n + 1)) →₀ ℤ) →ₗ[ℤ]
    (OrbitQ H (φ.coneC.S (n + 1)) →₀ ℤ) := lmapDomain ℤ ℤ (φ.oinl H n)

noncomputable def jA (n : ℕ) : (OrbitQ H (A.S n) →₀ ℤ) →ₗ[ℤ]
    (OrbitQ H (φ.coneC.S (n + 1)) →₀ ℤ) := lmapDomain ℤ ℤ (φ.oinr H n)

lemma proj_ιB (n : ℕ) (u : B.S (n + 1) →₀ ℤ) :
    proj ℤ H (φ.coneC.S (n + 1)) (ιB A B n u) = φ.jB H n (proj ℤ H _ u) := by
  induction u using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single b c =>
    rw [ιB, lmapDomain_apply, mapDomain_single, proj_single, proj_single, jB, lmapDomain_apply,
      mapDomain_single, oinl_omk]

lemma proj_ιA (n : ℕ) (v : A.S n →₀ ℤ) :
    proj ℤ H (φ.coneC.S (n + 1)) (ιA A B n v) = φ.jA H n (proj ℤ H _ v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single a c =>
    rw [ιA, lmapDomain_apply, mapDomain_single, proj_single, proj_single, jA, lmapDomain_apply,
      mapDomain_single, oinr_omk]

lemma orbit_split_eq_zero {n : ℕ} {u : OrbitQ H (B.S (n + 1)) →₀ ℤ} {v : OrbitQ H (A.S n) →₀ ℤ}
    (h : φ.jB H n u + φ.jA H n v = 0) : u = 0 ∧ v = 0 := by
  constructor
  · ext q
    have := congrArg (fun x => x (φ.oinl H n q)) h
    simp only [jB, jA, lmapDomain_apply, Finsupp.add_apply, Finsupp.coe_zero, Pi.zero_apply] at this
    rwa [mapDomain_apply_of_injective (φ.oinl_injective H n),
      mapDomain_of_notMem_range _ _ (by rintro ⟨a, ha⟩; exact φ.oinl_ne_oinr H n q a ha.symm),
      add_zero] at this
  · ext q
    have := congrArg (fun x => x (φ.oinr H n q)) h
    simp only [jB, jA, lmapDomain_apply, Finsupp.add_apply, Finsupp.coe_zero, Pi.zero_apply] at this
    rwa [mapDomain_apply_of_injective (φ.oinr_injective H n),
      mapDomain_of_notMem_range _ _ (by rintro ⟨b, hb⟩; exact φ.oinl_ne_oinr H n b q hb),
      zero_add] at this


/-- The orbit cone differential on split chains. -/
lemma orbitD_cone (k : ℕ) (U : B.S (k + 2) →₀ ℤ) (V : A.S (k + 1) →₀ ℤ) :
    φ.coneC.orbitD H (k + 1) (proj ℤ H _ (ιB A B (k + 1) U + ιA A B (k + 1) V)) =
      φ.jB H k (proj ℤ H _ (B.d (k + 1) U + φ.f (k + 1) V)) - φ.jA H k (proj ℤ H _ (A.d k V)) := by
  rw [orbitD_proj]
  show proj ℤ H _ (φ.dC (k + 1) _) = _
  rw [map_add, φ.dC_succ_ιB, φ.dC_succ_ιA, ← add_sub_assoc, ← map_add, map_sub, proj_ιB, proj_ιA]

variable [Finite G]

/-- **[OS02, Prop. 5.5], map form**: an equivariant homology isomorphism of bounded permutation
complexes induces a homology isomorphism of `H`-orbit complexes. -/
theorem orbit_qisoAt {N : ℕ} (hA : A.Bounded N) (hB : B.Bounded N) (hB0 : IsEmpty (B.S 0))
    (hA0 : IsEmpty (A.S 0)) (hq : ∀ m, QIsoAt A.d B.d (fun _ => ⊤) (fun _ => ⊤) φ.f m)
    (m : ℕ) :
    QIsoAt (A.orbitD H) (B.orbitD H) (fun _ => ⊤) (fun _ => ⊤) (φ.fbar H) m := by
  -- the orbit cone is exact
  have hcb : φ.coneC.Bounded (N + 1) := by
    intro n hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have := hB (k + 1) (by omega)
    have := hA k (by omega)
    exact inferInstanceAs (IsEmpty (B.S (k + 1) ⊕ A.S k))
  have hFE : φ.coneC.FExact (fun _ => Set.univ) := by
    intro k
    simp only [supported_univ]
    exact φ.coneC_exact hA0 hq k
  have hOE := PermComplex.oExact_of_fExact (C := φ.coneC) hcb hB0 H (fun _ _ _ _ _ => trivial)
    (fun _ _ _ => by simp only [supported_univ]; exact Submodule.mem_top) hFE
  have hX : ∀ k, ExactAt (C := fun n => OrbitQ H (φ.coneC.S n) →₀ ℤ) (φ.coneC.orbitD H)
      (fun _ => ⊤) k := by
    intro k
    have := hOE k
    have hu : ∀ n, PermComplex.oFam φ.coneC H (fun _ => Set.univ) n = Set.univ := fun n =>
      Set.image_univ_of_surjective Quotient.mk_surjective
    simp only [hu, supported_univ] at this
    exact this
  constructor
  · -- surjectivity on homology
    intro yb _ hyb
    obtain ⟨y, rfl⟩ := proj_surjective (k := ℤ) (K := H) yb
    have hζ : φ.coneC.orbitD H m (proj ℤ H _ (ιB A B m y)) = 0 := by
      rw [orbitD_proj]
      rcases m with _ | k
      · show proj ℤ H _ (φ.dC 0 _) = 0
        rw [φ.dC_zero_ιB, ← orbitD_proj, hyb]
      · show proj ℤ H _ (φ.dC (k + 1) _) = 0
        rw [φ.dC_succ_ιB, φ.proj_ιB H, ← orbitD_proj, hyb, map_zero]
    obtain ⟨ω, -, hω⟩ := hX m _ Submodule.mem_top hζ
    obtain ⟨ω, rfl⟩ := proj_surjective (k := ℤ) (K := H) ω
    obtain ⟨u, v, rfl⟩ := exists_split (m + 1) ω
    rw [φ.orbitD_cone, φ.proj_ιB H] at hω
    have h0 : φ.jB H m (proj ℤ H _ (B.d (m + 1) u + φ.f (m + 1) v) - proj ℤ H _ y) +
        φ.jA H m (-proj ℤ H _ (A.d m v)) = 0 := by
      rw [map_sub, map_neg, ← hω]; abel
    obtain ⟨h1, h2⟩ := φ.orbit_split_eq_zero H h0
    rw [neg_eq_zero] at h2
    rw [sub_eq_zero] at h1
    refine ⟨proj ℤ H _ v, Submodule.mem_top, by rw [orbitD_proj, h2], proj ℤ H _ u,
      Submodule.mem_top, ?_⟩
    rw [orbitD_proj, φ.fbar_proj H, ← h1, map_add]
    abel
  · -- injectivity on homology
    intro xb _ hxb wb _ hfw
    obtain ⟨x, rfl⟩ := proj_surjective (k := ℤ) (K := H) xb
    obtain ⟨w, rfl⟩ := proj_surjective (k := ℤ) (K := H) wb
    have hζ : φ.coneC.orbitD H (m + 1) (proj ℤ H _ (ιB A B (m + 1) w + ιA A B (m + 1) (-x))) = 0 := by
      have e1 : proj ℤ H _ (B.d (m + 1) w + φ.f (m + 1) (-x)) = 0 := by
        rw [map_neg, ← sub_eq_add_neg, map_sub, ← orbitD_proj, ← φ.fbar_proj H, hfw, sub_self]
      have e2 : proj ℤ H _ (A.d m (-x)) = 0 := by
        rw [map_neg, map_neg, ← orbitD_proj, hxb, neg_zero]
      rw [φ.orbitD_cone, e1, e2, map_zero, map_zero, sub_zero]
    obtain ⟨Ω, -, hΩ⟩ := hX (m + 1) _ Submodule.mem_top hζ
    obtain ⟨Ω, rfl⟩ := proj_surjective (k := ℤ) (K := H) Ω
    obtain ⟨U, V, rfl⟩ := exists_split (m + 2) Ω
    rw [φ.orbitD_cone, map_add (proj ℤ H (φ.coneC.S (m + 2))), φ.proj_ιB H, φ.proj_ιA H, map_neg,
      map_neg] at hΩ
    have h0 : φ.jB H (m + 1) (proj ℤ H _ (B.d (m + 1 + 1) U + φ.f (m + 1 + 1) V) - proj ℤ H _ w) +
        φ.jA H (m + 1) (proj ℤ H _ x - proj ℤ H _ (A.d (m + 1) V)) = 0 := by
      rw [map_sub, map_sub, ← sub_eq_zero.mpr hΩ]; abel
    obtain ⟨-, h2⟩ := φ.orbit_split_eq_zero H h0
    rw [sub_eq_zero] at h2
    exact ⟨proj ℤ H _ V, Submodule.mem_top, by rw [orbitD_proj, ← h2]⟩

end EqChainMap

end CDCompact.OS5
