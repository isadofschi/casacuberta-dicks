/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Defs
import CDCompact.Shared.Algebra.ChainComplex.Exact

/-!
# [OS02, Cor. 5.7], last clause: `Δ(F_{[q]})/G` is acyclic (chain level, under `𝒰`)

For a separating `F` with a bounded augmented H-universal `(G, F)`-complex `C` (here from
`OSChain.InUPerm G F`) and a prime power `q = p ^ k` dividing `|G|`:
* `F_{[q]} = F_{≥𝓗}` with `𝓗` the subgroups of order `q` (Sylow);
* `C^𝓗 / G` is exact by [OS02, Prop. 5.6] (`oExact_famIn_top`), every `p`-subgroup lying in `F`;
* the orbit complex of the sub-permutation complex `C^𝓗` (`famSub`) is the subcomplex of
  `C / G` on the orbits of `C^𝓗` (`subOrb`), hence exact;
* `C^𝓗 / G → Δ(F_{≥𝓗}) / G` is a homology isomorphism (`osCor57Chain`).

Also: separating families contain every subgroup `C ⊔ T` with `C` in the family and `T` a
`p`-subgroup normalizing `C` (`sup_mem_of_isPGroup`), in particular every `p`-subgroup.
-/

open Subgroup (card_conjugateBy conjugateBy)
open Finsupp Set MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve
open scoped Pointwise

namespace CDCompact.OS5

variable {G : Type} [Group G]

/-! ### Separating families and `p`-subgroups -/

/-- A separating family contains `C ⊔ T` for `C` in the family and a `p`-subgroup `T`
normalizing `C`. -/
theorem sup_mem_of_isPGroup [Finite G] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    {p : ℕ} [Fact p.Prime] {C T : Subgroup G} (hC : C ∈ F)
    (hT : T ≤ Subgroup.normalizer (C : Set G)) (hTp : IsPGroup p T) : C ⊔ T ∈ F := by
  set K := C ⊔ T with hK
  have hCK : C ≤ K := le_sup_left
  have hKN : K ≤ Subgroup.normalizer (C : Set G) := sup_le Subgroup.le_normalizer hT
  have hnorm : (C.subgroupOf K).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hCK).mpr hKN
  refine hF.ext_mem C hC K hCK hnorm ?_
  have hp : IsPGroup p (K ⧸ C.subgroupOf K) := by
    intro q
    induction q using QuotientGroup.induction_on with
    | H x =>
      have hx : (x : G) ∈ (T : Set G) * (C : Set G) := by
        rw [← Subgroup.coe_mul_of_left_le_normalizer_right T C hT, sup_comm]
        exact x.2
      obtain ⟨t, ht, c, hc, htc⟩ := hx
      obtain ⟨n, hn⟩ := hTp ⟨t, ht⟩
      refine ⟨n, ?_⟩
      have htK : t ∈ K := Subgroup.mem_sup_right ht
      have e : (x : K ⧸ C.subgroupOf K) = ((⟨t, htK⟩ : K) : K ⧸ C.subgroupOf K) := by
        rw [QuotientGroup.eq, Subgroup.mem_subgroupOf]
        simp only [Subgroup.coe_mul, Subgroup.coe_inv]
        rw [← htc, mul_inv_rev, inv_mul_cancel_right]
        exact inv_mem hc
      rw [e, ← QuotientGroup.mk_pow]
      have : (⟨t, htK⟩ : K) ^ p ^ n = 1 := by
        apply Subtype.ext
        have := congrArg Subtype.val hn
        simpa using this
      rw [this, QuotientGroup.mk_one]
  haveI := hp.isNilpotent
  infer_instance

/-- The trivial subgroup lies in a separating family. -/
lemma bot_mem_sep {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) : (⊥ : Subgroup G) ∈ F := by
  obtain ⟨K, hK⟩ := hF.nonempty
  exact hF.le_mem K hK ⊥ bot_le

/-- A separating family contains every `p`-subgroup. -/
theorem mem_of_isPGroup [Finite G] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    {p : ℕ} [Fact p.Prime] {T : Subgroup G} (hTp : IsPGroup p T) : T ∈ F := by
  have h := sup_mem_of_isPGroup hF (bot_mem_sep hF)
    (fun x _ => Subgroup.mem_normalizer_iff.mpr fun h => by simp [Subgroup.mem_bot]) hTp
  rwa [bot_sup_eq] at h

/-! ### Orbits of a sub-permutation complex -/

section SubOrb

variable (C : PermComplex.{0} G ℤ) (Y : ∀ n, Set (C.S n))
  (hinv : ∀ (g : G) n (s : C.S n), s ∈ Y n → g • s ∈ Y n) (hcl : FamClosed C.d Y)

/-- The action on the cells of `subG` (the structure field, exposed as an instance). -/
local instance subGAct (n : ℕ) : MulAction G ((subG C Y hinv hcl).S n) := subActG C Y hinv n

/-- A `G`-orbit of cells of `Y` as a `G`-orbit of cells of `C`. -/
noncomputable def subOrb (n : ℕ) (q : OrbitQ (⊤ : Subgroup G) ((subG C Y hinv hcl).S n)) :
    OrbitQ (⊤ : Subgroup G) (C.S n) :=
  omk ⊤ (q.out : C.S n)

lemma subOrb_omk {n : ℕ} (s : (subG C Y hinv hcl).S n) :
    subOrb C Y hinv hcl n (omk ⊤ s) = omk ⊤ (s : C.S n) := by
  obtain ⟨k, -, hout⟩ := exists_out (K := (⊤ : Subgroup G)) s
  rw [subOrb, ← hout]
  exact omk_smul_of_mem (Subgroup.mem_top k) (s : C.S n)

lemma subOrb_injective (n : ℕ) : Function.Injective (subOrb C Y hinv hcl n) := by
  intro q q' h
  induction q using Quotient.ind with
  | _ a =>
    induction q' using Quotient.ind with
    | _ b =>
      change subOrb C Y hinv hcl n (omk ⊤ a) = subOrb C Y hinv hcl n (omk ⊤ b) at h
      rw [subOrb_omk, subOrb_omk] at h
      obtain ⟨k, -, hk⟩ := omk_eq_iff.mp h
      exact omk_eq_iff.mpr ⟨k, Subgroup.mem_top k, Subtype.ext hk⟩

lemma subOrb_range (n : ℕ) : range (subOrb C Y hinv hcl n) = C.oFam ⊤ Y n := by
  ext t
  constructor
  · rintro ⟨q, rfl⟩
    induction q using Quotient.ind with
    | _ a => exact ⟨a.1, a.2, (subOrb_omk C Y hinv hcl a).symm⟩
  · rintro ⟨s, hs, rfl⟩
    exact ⟨omk ⊤ (⟨s, hs⟩ : (subG C Y hinv hcl).S n), subOrb_omk C Y hinv hcl _⟩

lemma subOrb_proj (n : ℕ) (y : (subG C Y hinv hcl).S n →₀ ℤ) :
    mapDomain (subOrb C Y hinv hcl n) (Smith.proj ℤ ⊤ _ y) =
      Smith.proj ℤ ⊤ (C.S n) (mapDomain Subtype.val y) := by
  rw [Smith.proj, Smith.proj, lmapDomain_apply, lmapDomain_apply, ← mapDomain_comp,
    ← mapDomain_comp]
  congr 1
  funext s
  exact subOrb_omk C Y hinv hcl s

lemma subOrb_comm (n : ℕ) (x : OrbitQ (⊤ : Subgroup G) ((subG C Y hinv hcl).S (n + 1)) →₀ ℤ) :
    C.orbitD ⊤ n (mapDomain (subOrb C Y hinv hcl (n + 1)) x) =
      mapDomain (subOrb C Y hinv hcl n) ((subG C Y hinv hcl).orbitD ⊤ n x) := by
  obtain ⟨y, rfl⟩ := proj_surjective (k := ℤ) (K := (⊤ : Subgroup G)) x
  rw [orbitD_proj, subOrb_proj, subOrb_proj, orbitD_proj]
  congr 1
  exact (val_subD Y hcl n y).symm

/-- **The orbit complex of `Y` is exact if `Y / G ⊆ C / G` is.** -/
theorem orbit_exact_subG (h : C.OExact ⊤ Y) (m : ℕ) :
    ExactAt (C := fun n => OrbitQ (⊤ : Subgroup G) ((subG C Y hinv hcl).S n) →₀ ℤ)
      ((subG C Y hinv hcl).orbitD ⊤) (fun _ => ⊤) m :=
  ChainComplex.exactAt_of_injective_of_range (subOrb C Y hinv hcl) (subOrb_injective C Y hinv hcl)
    (subOrb_comm C Y hinv hcl) (fun n => (subOrb_range C Y hinv hcl n).symm) (h m)

end SubOrb

/-- The orbit map of an equivariant chain map is a chain map. -/
lemma EqChainMap.fbar_comm {A B : PermComplex.{0} G ℤ} (φ : EqChainMap A B) (H : Subgroup G)
    (n : ℕ) (x : OrbitQ H (A.S (n + 1)) →₀ ℤ) :
    B.orbitD H n (φ.fbar H (n + 1) x) = φ.fbar H n (A.orbitD H n x) := by
  obtain ⟨y, rfl⟩ := proj_surjective (k := ℤ) (K := H) x
  rw [φ.fbar_proj, orbitD_proj, orbitD_proj, φ.fbar_proj, φ.comm]

/-! ### The main result -/

/-- `F_{[p^k]} = F_{≥𝓗}` for `𝓗` the subgroups of order `p ^ k`. -/
lemma famDiv_eq_famGe [Finite G] (F : Set (Subgroup G)) (p k : ℕ) [Fact p.Prime] :
    famDiv F (p ^ k) = famGe F {Q | Nat.card Q = p ^ k} := by
  ext K
  constructor
  · rintro ⟨hK, hdvd⟩
    obtain ⟨L, hL⟩ := Sylow.exists_subgroup_card_pow_prime (G := K) p hdvd
    refine ⟨hK, L.map K.subtype, ?_, Subgroup.map_subtype_le L⟩
    show Nat.card (L.map K.subtype) = p ^ k
    rw [Subgroup.card_map_of_injective K.subtype_injective, hL]
  · rintro ⟨hK, H, hH, hHK⟩
    refine ⟨hK, ?_⟩
    have := Subgroup.card_dvd_of_le hHK
    rwa [show Nat.card H = p ^ k from hH] at this

/-- **[OS02, Cor. 5.7]**, chain level, under `𝒰`. Let `F` be
separating with `(G, F) ∈ 𝒰`, `p` a prime and `p ^ k ∣ |G|`. Then `Δ(F_{[p^k]})/G` is acyclic.

[OS02] prove this for every separating `F`, using a finite-dimensional H-universal
`(G, F)`-complex from [OS02, Prop. 1.8] for general `d`; chain level, such a complex is available
here only under `𝒰` (`OSChain.InUPerm`).

**[OS02, Cor. 5.7], acyclicity of `Δ(F_{[q]})/G`, chain level, under `𝒰`.** -/
theorem osCor57AcyclicPerm :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      OSChain.InUPerm G F → ∀ p k : ℕ, p.Prime → p ^ k ∣ Nat.card G →
      ∀ hP : IsConjClosed (famDiv F (p ^ k)), NerveOrbitAcyclic (famDiv F (p ^ k)) hP := by
  intro G _ _ F hF hU p k hp hdvd hP
  have := Fact.mk hp
  obtain ⟨C, hA, -, -, hdim, hUF⟩ := hU
  set 𝓗 : Set (Subgroup G) := {Q | Nat.card Q = p ^ k} with h𝓗
  obtain ⟨H₀, hH₀⟩ := Sylow.exists_subgroup_card_pow_prime (G := G) p hdvd
  have hH₀F : H₀ ∈ F := mem_of_isPGroup hF (IsPGroup.of_card hH₀)
  have hne : (famGe F 𝓗).Nonempty := ⟨H₀, hH₀F, H₀, hH₀, le_rfl⟩
  suffices ∀ (P : Set (Subgroup G)) (hP : IsConjClosed P), P = famGe F 𝓗 → NerveOrbitAcyclic P hP
    from this _ hP (famDiv_eq_famGe F p k)
  rintro P hP rfl
  intro m
  have hq := osCor57Chain hA hUF 𝓗 hP hdim hne ⊤ m
  -- `C^𝓗 / G` is exact
  have hY : ∀ n, gCov (famCov C F 𝓗) n = C.famIn (fun _ => univ) 𝓗 n := by
    intro n
    match n with
    | 0 => ext s; exact (hA.empty0.false s).elim
    | 1 =>
      ext s
      constructor
      · intro _
        refine ⟨trivial, H₀, hH₀, ?_⟩
        have : s ∈ C.FixOf (H₀ : Set G) 1 := by rw [fixOf_one hA]; trivial
        exact this
      · intro _
        refine mem_iUnion.mpr ⟨⟨H₀, hH₀F, H₀, hH₀, le_rfl⟩, ?_⟩
        change s ∈ C.FixOf _ 1
        rw [fixOf_one hA]; trivial
    | n + 2 =>
      ext s
      rw [mem_gCov_famCov hUF 𝓗 n s]
      constructor
      · rintro ⟨-, Q, hQ, hQs⟩
        exact ⟨trivial, Q, hQ, fun h hh => mem_stabilizer_iff.mp (hQs hh)⟩
      · rintro ⟨-, Q, hQ, hQs⟩
        exact ⟨hUF.1 n s, Q, hQ, fun h hh => mem_stabilizer_iff.mpr (hQs h hh)⟩
  have hOE : C.OExact ⊤ (gCov (famCov C F 𝓗)) := by
    have := oExact_famIn_top (C := C) (p := p) hdim hA.empty0
      (fun Q hQ => hUF.2 Q (mem_of_isPGroup hF hQ)) 𝓗 (fun Q hQ => IsPGroup.of_card hQ)
      (fun Q hQ g => by
        show Nat.card (conjugateBy g Q) = p ^ k
        rw [card_conjugateBy]; exact hQ)
    have e : gCov (famCov C F 𝓗) = C.famIn (fun _ => univ) 𝓗 := funext hY
    rw [e]
    exact this
  have hsub := orbit_exact_subG C (gCov (famCov C F 𝓗)) (fun g => famCov_inv hA hUF 𝓗 hP g)
    (famCov_closed hA hUF 𝓗) hOE m
  refine (exactAt_iff_of_qisoAt hq (fun _ _ => Submodule.mem_top) (fun _ _ => Submodule.mem_top)
    (fun x _ => EqChainMap.fbar_comm _ ⊤ m x)
    (fun v _ => EqChainMap.fbar_comm _ ⊤ (m + 1) v)).mp hsub

end CDCompact.OS5
