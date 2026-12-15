/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Complex

/-!
# Orbit complexes and the orbit half of Smith theory for `p`-groups

For a cellular `G`-chain complex `C` and a subgroup `K`, the *orbit complex*
`CDCompact.Smith.PermComplex.orbitComplex C K` is the complex `k[S n / K]` of `K`-coinvariants.
It is a cellular chain complex for the normalizer of `K`. Its differential is induced through
the projection `π_K : k[S] → k[S/K]`.

## Main results

* `CDCompact.Smith.PermComplex.orbitComplex_bot_exact`: the orbit complex for `⊥` is exact when
  `C` is.
* `CDCompact.Smith.PermComplex.orbitComplex_step`: let `g` normalize `K` with `g ^ p ∈ K`, and
  let `K' = ⟨K, g⟩`. If the orbit complex for `K` is exact (characteristic `p`), so is the one
  for `K'`. The proof sends the cyclic quotient lemma `quotient_step` for `g` on `k[S/K]` along
  `k[S/K] → k[S/K']`, whose kernel lies in `(1 - g) k[S/K]`.
* `CDCompact.Smith.PermComplex.orbitComplex_pGroup`: **orbit half of Smith's theorem for
  `p`-groups.** If `C` is exact and bounded over a field of characteristic `p`, then for every
  `p`-subgroup `P` the coinvariant complex `k[S/P]` is exact.
-/

namespace CDCompact.Smith

open Finsupp

universe u v w

section OrbitSpace

variable {G : Type v} [Group G] {S : Type u} [MulAction G S] (K : Subgroup G)

/-- The orbit set `S / K`. -/
abbrev OrbitQ (K : Subgroup G) (S : Type u) [MulAction G S] : Type u :=
  Quotient (MulAction.orbitRel K S)

variable {K}

/-- The class of `s` in `S / K`. -/
abbrev omk (K : Subgroup G) (s : S) : OrbitQ K S := Quotient.mk _ s

lemma omk_eq_iff {a b : S} : omk K a = omk K b ↔ ∃ k ∈ K, k • b = a := by
  rw [Quotient.eq]
  change a ∈ MulAction.orbit K b ↔ _
  rw [MulAction.mem_orbit_iff]
  constructor
  · rintro ⟨⟨k, hk⟩, h⟩; exact ⟨k, hk, h⟩
  · rintro ⟨k, hk, h⟩; exact ⟨⟨k, hk⟩, h⟩

lemma omk_smul_of_mem {k : G} (hk : k ∈ K) (s : S) : omk K (k • s) = omk K s :=
  omk_eq_iff.mpr ⟨k, hk, rfl⟩

lemma exists_out (s : S) : ∃ k ∈ K, k • s = (omk K s).out :=
  omk_eq_iff.mp (Quotient.out_eq _)

/-- The normalizer of `K` acts on `S / K`. -/
instance normalizerAction :
    MulAction (Subgroup.normalizer (K : Set G)) (OrbitQ K S) where
  smul h := Quotient.map (fun s => (h : G) • s) (fun a b hab => by
    obtain ⟨k, hk, rfl⟩ := omk_eq_iff.mp (Quotient.sound hab)
    apply Quotient.exact
    refine omk_eq_iff.mpr ⟨(h : G) * k * (h : G)⁻¹, ?_, ?_⟩
    · exact (Subgroup.mem_normalizer_iff.mp h.2 k).mp hk
    · simp [mul_smul])
  one_smul q := by
    induction q using Quotient.ind
    exact congrArg (Quotient.mk _) (one_smul G _)
  mul_smul h h' q := by
    induction q using Quotient.ind
    exact congrArg (Quotient.mk _) (mul_smul (h : G) (h' : G) _)

lemma smul_omk (h : Subgroup.normalizer (K : Set G)) (s : S) :
    h • omk K s = omk K ((h : G) • s) := rfl

/-- The projection `k[S] → k[S/K]`. -/
noncomputable def proj (k : Type w) [CommRing k] (K : Subgroup G) (S : Type u)
    [MulAction G S] : (S →₀ k) →ₗ[k] (OrbitQ K S →₀ k) :=
  Finsupp.lmapDomain k k (omk K)

variable {k : Type w} [CommRing k]

@[simp] lemma proj_single (s : S) (c : k) : proj k K S (single s c) = single (omk K s) c := by
  simp [proj]

lemma proj_surjective : Function.Surjective (proj k K S) := by
  intro y
  refine ⟨y.mapDomain (fun q => q.out), ?_⟩
  simp only [proj, lmapDomain_apply, ← mapDomain_comp]
  have : (omk K ∘ fun q : OrbitQ K S => q.out) = id := by
    funext q; exact Quotient.out_eq q
  rw [this, mapDomain_id]

lemma proj_act_of_mem {k0 : G} (hk : k0 ∈ K) (x : S →₀ k) :
    proj k K S (act k k0 x) = proj k K S x := by
  have : proj k K S ∘ₗ act k k0 = proj k K S :=
    Finsupp.lhom_ext fun s c => by simp [act_single, omk_smul_of_mem hk]
  exact congrArg (fun f => f x) this

lemma proj_act (h : Subgroup.normalizer (K : Set G)) (x : S →₀ k) :
    proj k K S (act k (h : G) x) = act k h (proj k K S x) := by
  have : proj k K S ∘ₗ act k (h : G) = act k h ∘ₗ proj k K S :=
    Finsupp.lhom_ext fun s c => by simp [act_single, smul_omk]
  exact congrArg (fun f => f x) this

/-- An element of `K` acts trivially on `S / K`. -/
lemma smul_omk_of_mem (h : Subgroup.normalizer (K : Set G)) (hK : (h : G) ∈ K) (q : OrbitQ K S) :
    h • q = q := by
  induction q using Quotient.ind with
  | _ s => exact omk_smul_of_mem hK s

/-- The orbits of `⊤` are the orbits of `G`. -/
lemma card_orbitQ_top (Y : Type u) [MulAction G Y] :
    Nat.card (OrbitQ (⊤ : Subgroup G) Y) = Nat.card (MulAction.orbitRel.Quotient G Y) := by
  refine Nat.card_congr (Quotient.congr (Equiv.refl Y) fun a b => ?_)
  simp only [Equiv.refl_apply, MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
  exact ⟨fun ⟨k, hk⟩ => ⟨k.1, hk⟩, fun ⟨g, hg⟩ => ⟨⟨g, Subgroup.mem_top g⟩, hg⟩⟩

end OrbitSpace

namespace PermComplex

variable {G : Type v} [Group G] {k : Type w} [CommRing k] (C : PermComplex.{u} G k)
  (K : Subgroup G)

/-- The induced differential on `k[S/K]`. -/
noncomputable def orbitD (n : ℕ) : (OrbitQ K (C.S (n + 1)) →₀ k) →ₗ[k] (OrbitQ K (C.S n) →₀ k) :=
  Finsupp.linearCombination k (fun q => proj k K (C.S n) (C.d n (single q.out 1)))

variable {C K}

lemma orbitD_proj (n : ℕ) (x : C.S (n + 1) →₀ k) :
    C.orbitD K n (proj k K _ x) = proj k K _ (C.d n x) := by
  have : C.orbitD K n ∘ₗ proj k K _ = proj k K _ ∘ₗ C.d n := by
    refine Finsupp.lhom_ext fun s c => ?_
    simp only [LinearMap.comp_apply, proj_single, orbitD, linearCombination_single]
    obtain ⟨k0, hk0, hout⟩ := exists_out (K := K) s
    rw [← hout, ← act_single, C.equivariant, proj_act_of_mem hk0]
    conv_rhs => rw [← Finsupp.smul_single_one s c, map_smul]
    rw [map_smul]
  exact congrArg (fun f => f x) this

variable (C K)

/-- **The orbit complex** `k[S/K]`, a cellular chain complex for the normalizer of `K`. -/
noncomputable abbrev orbitComplex : PermComplex.{u} (Subgroup.normalizer (K : Set G)) k where
  S n := OrbitQ K (C.S n)
  d := C.orbitD K
  dd n y := by
    obtain ⟨x, rfl⟩ := proj_surjective (k := k) (K := K) y
    rw [orbitD_proj, orbitD_proj, C.dd, map_zero]
  equivariant n h y := by
    obtain ⟨x, rfl⟩ := proj_surjective (k := k) (K := K) y
    rw [← proj_act, orbitD_proj, orbitD_proj, C.equivariant, proj_act]
  stab n h q hq := by
    obtain ⟨s, rfl⟩ := Quotient.mk_surjective q
    obtain ⟨k0, hk0, hks⟩ := omk_eq_iff.mp hq.symm
    -- `k0 h` fixes `s`
    have hfix : ((k0 * (h : G)) • s) = s := by
      rw [mul_smul]; exact hks
    have hsupp := C.stab n _ s hfix
    have : single (omk K s) (1 : k) = proj k K _ (single s 1) := (proj_single s 1).symm
    change C.orbitD K n (single (omk K s) 1) ∈ _
    rw [this, orbitD_proj]
    refine map_mem_of_supported (X := {t | (k0 * (h : G)) • t = t}) _ _ (fun t ht => ?_) _ hsupp
    rw [proj_single]
    refine single_mem_supported k _ ?_
    show h • omk K t = omk K t
    rw [smul_omk]
    have ht' : k0 • (h : G) • t = t := by rw [← mul_smul]; exact ht
    have : (h : G) • t = k0⁻¹ • t := eq_inv_smul_iff.mpr ht'
    rw [this, omk_smul_of_mem (K.inv_mem hk0)]

variable {C K}

@[simp] lemma orbitComplex_d (n : ℕ) : (C.orbitComplex K).d n = C.orbitD K n := rfl

lemma orbitComplex_bounded {N : ℕ} (hb : C.Bounded N) : (C.orbitComplex K).Bounded N := by
  intro n hn
  have := hb n hn
  exact ⟨fun q => isEmptyElim q.out⟩

/-- Exactness passes along a surjective chain map whose kernel is "exact in `C`". -/
lemma exact_of_proj {E : ℕ → Type*} [∀ n, AddCommGroup (E n)] [∀ n, Module k (E n)]
    {D : ℕ → Type*} [∀ n, AddCommGroup (D n)] [∀ n, Module k (D n)]
    {dD : ∀ n, D (n + 1) →ₗ[k] D n} {dE : ∀ n, E (n + 1) →ₗ[k] E n}
    (ψ : ∀ n, D n →ₗ[k] E n) (hsurj : ∀ n, Function.Surjective (ψ n))
    (hcomm : ∀ n x, dE n (ψ (n + 1) x) = ψ n (dD n x))
    (hlift : ∀ m (x : D (m + 1)), ψ m (dD m x) = 0 →
      ∃ u, ψ (m + 1) (x - dD (m + 1) u) = 0) (m : ℕ) :
    ExactAt dE (fun _ => ⊤) m := by
  intro z _ hz
  obtain ⟨x, rfl⟩ := hsurj _ z
  rw [hcomm] at hz
  obtain ⟨u, hu⟩ := hlift m x hz
  refine ⟨ψ (m + 2) u, Submodule.mem_top, ?_⟩
  rw [hcomm]
  rw [map_sub, sub_eq_zero] at hu
  exact hu.symm

theorem orbitComplex_bot_exact (hC : C.Exact) : (C.orbitComplex ⊥).Exact := by
  intro m
  refine exact_of_proj (D := fun n => C.S n →₀ k) (dD := C.d) (fun n => proj k ⊥ (C.S n))
    (fun n => proj_surjective) (fun n x => orbitD_proj n x) (fun m x hx => ?_) m
  have hinj : Function.Injective (proj k (⊥ : Subgroup G) (C.S m)) := by
    apply Finsupp.mapDomain_injective
    intro a b hab
    obtain ⟨k0, hk0, rfl⟩ := omk_eq_iff.mp hab
    rw [Subgroup.mem_bot.mp hk0, one_smul]
  have hdx : C.d m x = 0 := hinj (by rw [hx, map_zero])
  obtain ⟨u, -, hu⟩ := hC m x Submodule.mem_top hdx
  exact ⟨u, by rw [hu, sub_self, map_zero]⟩

end PermComplex

/-- `τ (∑_{i<j} g^i x) = x - g^j x`. -/
lemma tau_geom {G : Type v} [Group G] {S : Type u} [MulAction G S] {k : Type w} [CommRing k]
    (g : G) (x : S →₀ k) (j : ℕ) :
    tau k g (∑ i ∈ Finset.range j, act k (g ^ i) x) = x - act k (g ^ j) x := by
  rw [map_sum]
  have : ∀ i ∈ Finset.range j,
      tau k g (act k (g ^ i) x) = act k (g ^ i) x - act k (g ^ (i + 1)) x := by
    intro i _
    rw [tau_apply, ← act_mul, ← pow_succ']
  rw [Finset.sum_congr rfl this, Finset.sum_range_sub' (fun i => act k (g ^ i) x), pow_zero,
    act_one]

namespace PermComplex

variable {G : Type v} [Group G] {k : Type w} [CommRing k] {C : PermComplex.{u} G k}

section Step

variable {K K' : Subgroup G} {g : G}

/-- The map `S/K → S/K'` for `K ≤ K'`. -/
def qmap (hKK' : K ≤ K') {S : Type u} [MulAction G S] : OrbitQ K S → OrbitQ K' S :=
  Quotient.map id (fun a b hab => by
    obtain ⟨k0, hk0, rfl⟩ := omk_eq_iff.mp (Quotient.sound hab)
    exact Quotient.exact (omk_eq_iff.mpr ⟨k0, hKK' hk0, rfl⟩))

lemma qmap_omk (hKK' : K ≤ K') {S : Type u} [MulAction G S] (s : S) :
    qmap hKK' (omk K s) = omk K' s := rfl

/-- Orbits of the trivial subgroup are points. -/
lemma proj_bot_injective {S : Type u} [MulAction G S] :
    Function.Injective (proj ℤ (⊥ : Subgroup G) S) := by
  refine Finsupp.mapDomain_injective fun a b h => ?_
  obtain ⟨k, hk, hkb⟩ := omk_eq_iff.mp h
  rw [Subgroup.mem_bot] at hk
  subst hk
  simpa using hkb.symm

lemma mapDomain_qmap_proj (hKK' : K ≤ K') {S : Type u} [MulAction G S] (y : S →₀ ℤ) :
    Finsupp.mapDomain (qmap hKK') (proj ℤ K S y) = proj ℤ K' S y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, Finsupp.mapDomain_add, hx, hy, map_add]
  | single s c => rw [proj_single, Finsupp.mapDomain_single, qmap_omk, proj_single]

/-- The elements of `G` acting on `S / K` through powers of `g`. -/
def powSubgroup (hgN : g ∈ Subgroup.normalizer (K : Set G)) {p : ℕ} (hp0 : 0 < p) (hgp : g ^ p ∈ K)
    (S : Type u) [MulAction G S] : Subgroup G where
  carrier := {x | ∀ t : S, ∃ j : ℕ, omk K (x • t) = omk K (g ^ j • t)}
  one_mem' := fun t => ⟨0, by simp⟩
  mul_mem' := by
    intro x y hx hy t
    obtain ⟨j, hj⟩ := hy t
    obtain ⟨i, hi⟩ := hx (y • t)
    refine ⟨i + j, ?_⟩
    have e1 : ∀ (m : ℕ) (u : S), omk K (g ^ m • u) =
        (⟨g, hgN⟩ : Subgroup.normalizer (K : Set G)) ^ m • omk K u := by
      intro m u; rw [smul_omk]; rfl
    rw [mul_smul, hi, e1, hj, ← e1, ← mul_smul, ← pow_add]
  inv_mem' := by
    intro x hx t
    obtain ⟨j, hj⟩ := hx (x⁻¹ • t)
    rw [smul_inv_smul] at hj
    refine ⟨(p - 1) * j, ?_⟩
    have e1 : ∀ (m : ℕ) (u : S), omk K (g ^ m • u) =
        (⟨g, hgN⟩ : Subgroup.normalizer (K : Set G)) ^ m • omk K u := by
      intro m u; rw [smul_omk]; rfl
    have hpj : omk K (g ^ (p * j) • (x⁻¹ • t)) = omk K (x⁻¹ • t) := by
      rw [pow_mul]
      exact omk_smul_of_mem (K.pow_mem hgp j) _
    rw [← hpj, show p * j = (p - 1) * j + j by
        rw [← Nat.add_one_mul, Nat.sub_add_cancel hp0], pow_add, mul_smul, e1, ← hj, ← e1]


lemma le_powSubgroup (hgN : g ∈ Subgroup.normalizer (K : Set G)) {p : ℕ} (hp0 : 0 < p)
    (hgp : g ^ p ∈ K) (S : Type u) [MulAction G S] :
    K ⊔ Subgroup.zpowers g ≤ powSubgroup hgN hp0 hgp S := by
  refine sup_le (fun x hx t => ⟨0, by rw [pow_zero, one_smul]; exact omk_smul_of_mem hx t⟩) ?_
  rw [Subgroup.zpowers_le]
  exact fun t => ⟨1, by rw [pow_one]⟩

/-- **Orbit half, one step.** If `g` normalizes `K`, `g ^ p ∈ K` and `K' = ⟨K, g⟩`, exactness of
`k[S/K]` gives exactness of `k[S/K']` (characteristic `p`). -/
theorem orbitComplex_step {p : ℕ} [CharP k p] (hp : p.Prime) {N : ℕ} (hb : C.Bounded N)
    (hgN : g ∈ Subgroup.normalizer (K : Set G)) (hgp : g ^ p ∈ K) (hKK' : K ≤ K')
    (hgK' : g ∈ K') (hgen : K' ≤ K ⊔ Subgroup.zpowers g)
    (hex : (C.orbitComplex K).Exact) : (C.orbitComplex K').Exact := by
  set D := C.orbitComplex K
  let g' : Subgroup.normalizer (K : Set G) := ⟨g, hgN⟩
  let ψ : ∀ n, (OrbitQ K (C.S n) →₀ k) →ₗ[k] (OrbitQ K' (C.S n) →₀ k) :=
    fun n => Finsupp.lmapDomain k k (qmap hKK')
  have hψπ : ∀ n x, ψ n (proj k K (C.S n) x) = proj k K' (C.S n) x := by
    intro n x
    simp only [ψ, proj, lmapDomain_apply, ← mapDomain_comp]
    rfl
  have hsurj : ∀ n, Function.Surjective (ψ n) := by
    intro n z
    obtain ⟨x, rfl⟩ := proj_surjective (k := k) (K := K') z
    exact ⟨_, hψπ n x⟩
  have hcomm : ∀ n y, (C.orbitComplex K').d n (ψ (n + 1) y) = ψ n (D.d n y) := by
    intro n y
    obtain ⟨x, rfl⟩ := proj_surjective (k := k) (K := K) y
    simp only [D]
    rw [hψπ, orbitD_proj, orbitD_proj, hψπ]
  have hψτ : ∀ n y, ψ n (tau k g' y) = 0 := by
    intro n y
    obtain ⟨x, rfl⟩ := proj_surjective (k := k) (K := K) y
    rw [tau_apply, map_sub, ← proj_act, hψπ, hψπ]
    change proj k K' _ x - proj k K' _ (act k g x) = 0
    rw [proj_act_of_mem hgK', sub_self]
  -- the kernel of `ψ` lies in `τ k[S/K]`
  have hker : ∀ n y, ψ n y = 0 → ∃ v, y = tau k g' v := by
    intro n y hy
    let rep : OrbitQ K' (C.S n) → OrbitQ K (C.S n) := fun b => omk K b.out
    let φ := Finsupp.lmapDomain k k rep
    have hbasis : ∀ q : OrbitQ K (C.S n), ∃ j : ℕ, rep (qmap hKK' q) = g' ^ j • q := by
      intro q
      obtain ⟨s, rfl⟩ := Quotient.mk_surjective q
      obtain ⟨k', hk', hout⟩ := exists_out (K := K') s
      obtain ⟨j, hj⟩ := le_powSubgroup hgN hp.pos hgp (C.S n) (hgen hk') s
      refine ⟨j, ?_⟩
      change omk K (omk K' s).out = _
      rw [← hout, hj, smul_omk]
      rfl
    have hmem : ∀ z, z - φ (ψ n z) ∈ LinearMap.range (tau k g') := by
      intro z
      have hz : z ∈ supported k k (Set.univ : Set (OrbitQ K (C.S n))) := by
        rw [supported_univ]; exact Submodule.mem_top
      refine map_mem_of_supported (LinearMap.id - φ ∘ₗ ψ n) _ (fun q _ => ?_) z hz
      obtain ⟨j, hj⟩ := hbasis q
      refine ⟨∑ i ∈ Finset.range j, act k (g' ^ i) (single q 1), ?_⟩
      rw [tau_geom, act_single]
      simp [φ, ψ, hj]
    obtain ⟨v, hv⟩ := hmem y
    rw [hy, map_zero, sub_zero] at hv
    exact ⟨v, hv.symm⟩
  -- assemble
  intro m
  refine exact_of_proj ψ hsurj hcomm (fun m x hx => ?_) m
  obtain ⟨y, hy⟩ := hker m _ hx
  have hDex : D.FixExact ∅ := fixExact_empty_iff.mpr hex
  have huniv : ∀ n (z : OrbitQ K (C.S n) →₀ k), z ∈ supported k k (D.FixOf ∅ n) := by
    intro n z; rw [fixOf_empty, supported_univ]; exact Submodule.mem_top
  obtain ⟨u, -, v, -, hxuv⟩ := quotient_step (C := D) (K := ∅) (g := g') hp
    (orbitComplex_bounded hb) (fun n s _ => by rw [fixOf_empty]; trivial)
    (fun n q _ => smul_omk_of_mem _ (by simpa using hgp) q) hDex m x (huniv _ x) y (huniv _ y) hy
  refine ⟨u, ?_⟩
  rw [hxuv, add_sub_cancel_left, hψτ]

end Step

/-- **Orbit half of Smith's theorem for `p`-groups**. If `C` is exact
and bounded over `k` of characteristic `p`, then for every subgroup `P` of order `p ^ m` the
coinvariant complex `k[S/P]` is exact. -/
theorem orbitComplex_pGroup [Finite G] {p : ℕ} [CharP k p] (hp : p.Prime) {N : ℕ}
    (hb : C.Bounded N) (hC : C.Exact) {P : Subgroup G} {m : ℕ} (hP : Nat.card P = p ^ m) :
    (C.orbitComplex P).Exact := by
  have : Fact p.Prime := ⟨hp⟩
  have key : ∀ n ≤ m, ∃ K : Subgroup G, K ≤ P ∧ Nat.card K = p ^ n ∧
      (C.orbitComplex K).Exact := by
    intro n
    induction n with
    | zero => intro _; exact ⟨⊥, bot_le, by simp, orbitComplex_bot_exact hC⟩
    | succ n ih =>
      intro hn
      obtain ⟨K, hKP, hK, hKex⟩ := ih (by omega)
      obtain ⟨K', hK', hKK', hK'P⟩ := Sylow.exists_subgroup_card_pow_prime_le_le hp (n := n + 1)
        (H := K) (L := P) (by rw [hK]; exact pow_dvd_pow p (Nat.le_succ n))
        (by rw [hP]; exact pow_dvd_pow p hn) hKP
      obtain ⟨g, hgK', hgN, hgp, hgen⟩ := exists_step_elem hp hKK' hK hK'
      exact ⟨K', hK'P, hK', orbitComplex_step hp hb hgN hgp hKK' hgK' hgen hKex⟩
  obtain ⟨K, hKP, hK, hKex⟩ := key m le_rfl
  have : K = P := Subgroup.eq_of_le_of_card_ge hKP (by rw [hK, hP])
  rwa [← this]

end PermComplex

end CDCompact.Smith
