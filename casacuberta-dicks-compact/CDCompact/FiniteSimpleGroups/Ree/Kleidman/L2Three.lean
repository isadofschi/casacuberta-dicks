/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Dispatch
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2ThreeArith
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2ThreePSL
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2ThreeConj
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L2ThreeWeyl

/-!
# `T ≅ L₂(3^k)` (`k ≥ 3` odd) is not the socle of a coatom

## Design

The proof splits into a `PSL₂` side, an ambient-free core and a Ree side.

* **`PSL₂` side** (`L2ThreePSL.lean`, proved): in `PSL(2, 𝔽)`, `|𝔽| = 3^k`, the unipotent
  subgroup `U_T = upperRightHom(𝔽)`, `h = diag(μ, μ⁻¹)`, `λ = μ²` (both of order
  `e = (3^k-1)/2`), the Weyl element `w`: `h ι(x) h⁻¹ = ι(λx)`, `w h w⁻¹ = h⁻¹`,
  `⟨U_T, U_T^w⟩ = PSL₂(𝔽)`, `C(h) ≤ ⟨h⟩` (`PSL2.L2Three.data`); and the case-(b) lemma
  `PSL2.L2Three.exists_orderOf_eq_four` (an outer involution normalizing `T` with `C(T) = 1`
  produces an element of order `4`, through `autPrimeIndexL2Sz` and `PGL₂(3^k)`).
* **Arithmetic** (`L2ThreeArith.lean`, proved): Lemma D′ and the case-(c) Galois-conjugacy step
  `exists_eq_pow_of_intertwine` (minimal polynomial of `λ` over `𝔽₃` has the `k` distinct roots
  `α^(3^t)`; no irreducibility of `U_T` is needed: the trichotomy is just "`c ∘ ι = 0`, or
  `b ∘ ι = 0`, or both nonzero").
* **Ree side** (`reeWP5LocalExt`, this file, from `reeWP5ConjStd` and `reeWP5WeylStd`): Ward's 3-local data in Axiom's coordinates on `reeGamma K m` (`K = GaloisField 3 (2m+1)`, transported to
  TauCeti's `ReeGroup m hv` by `ree_equiv_gamma`):
  - `P` = `G2.reeFixedPosUnipotent K m` (coordinates `smallReeCoord m K t b c`),
    `P₁ = smallReeU1 = {(0, b, c)}`, `Z = smallReeZ1 = {(0, 0, c)}`, `F = {(0, b, 0)}`;
  - the torus `T₀ = G2.reeFixedTorus K m = {smallReeTorusElt m K s}` acting on `(t, b, c)` by
    `(s^(2·3^m-1) t, s^(1-3^m) b, s^(3^m) c)` (`smallReeTorusElt_conj_smallReeCoord`);
  - `J = smallReeTorusElt m K (-1)` (`= smallReeH m K (-1)`, the JT involution `t`), which
    centralizes `F` and inverts `Z` (the formula at `s = -1`);
  - step 1 (TI Sylow `3`, `N(P) = P T₀`, Schur–Zassenhaus/Hall conjugacy in `N(P)`) and step 2
    (elements of order `3` of `P` lie in `P₁`) put `U ≤ P₁` and `h ∈ T₀` after one conjugation;
  - step 4 (`J^w = J` for every `w` inverting `h`): JT Theorem A (`jt_theoremA_of_ne_two`,
    `C(h) ≤ C(J)` for `1 ≠ h ∈ C(J)` of order prime to `6`) plus: every involution of
    `C(h) ≤ ⟨J⟩ × L`, `L ≅ PSL₂(q)`, is `J`, since an involution `ℓ ∈ L` has `|C_L(ℓ)| = q+1`
    (`q ≡ 3 (4)`) and `gcd(e, q+1) = 1`.
  The statement of `reeWP5LocalExt` is ambient-free in its conclusion: coordinates `b, c` on `U`,
  the involution `J`, the torus parameter `s`.
* **Core** (this file): `reeSocleL2ThreeCase`, from `reeWP5LocalExt`.
  - (a) `c ∘ ι = 0`: `J` centralizes `U_T` and `U_T^w`, hence `T`; contradiction with `C(T) = 1`.
  - (b) `b ∘ ι = 0`: `J` inverts `U_T` and `U_T^w`, so normalizes `T`; `J ∉ T` (`C_T(h) = ⟨h⟩` has
    odd order); `exists_orderOf_eq_four` gives an element of order `4`, but every `2`-element of
    `²G₂(q)` has order `≤ 2` (`ReeAx.sq_eq_one_of_isPGroup`).
  - (c) both nonzero: `s^(1-3^m) = (s^(3^m))^(3^t)`, so `e ∣ 1 - 3^m - 3^(m+t)`, contradicting
    Lemma D′.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeStdProof
open Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

namespace CDCompact.ReeKleidman

section Local

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.Ree.ReeTag

/-- **Ree side** (from `reeWP5ConjStd` and `reeWP5WeylStd`).
Let `U ≤ ²G₂(q)` be a nontrivial subgroup of exponent `3` normalized by `h ≠ 1` of odd order
prime to `3`. Then (after conjugating `U ≤ P₁`, `h ∈ T₀` in Axiom's coordinates) there are an
involution `J` commuting with `h` and with every element inverting `h`, additive coordinates `b, c` on `U` (`P₁ = F × Z`), with `J`
centralizing `{c = 0}` and inverting `{b = 0}`, and a torus parameter `s` (`|s| = |h|`) through
which `h` acts by `s^(1-3^m)` on `b` and `s^(3^m)` on `c`. -/
theorem reeWP5LocalExt :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) (U : Subgroup (ReeGroup m hv))
      (h : ReeGroup m hv),
      U ≠ ⊥ → (∀ u ∈ U, u ^ 3 = 1) → (∀ u ∈ U, h * u * h⁻¹ ∈ U) → h ≠ 1 → Odd (orderOf h) →
      ¬ 3 ∣ orderOf h →
      ∃ (J : ReeGroup m hv) (b c : ReeGroup m hv → GaloisField 3 (2 * m + 1))
        (s : (GaloisField 3 (2 * m + 1))ˣ),
        J ≠ 1 ∧ J * J = 1 ∧ J * h = h * J ∧
        (∀ x : ReeGroup m hv, x * h * x⁻¹ = h⁻¹ → x * J = J * x) ∧
        (∀ u ∈ U, ∀ v ∈ U, b (u * v) = b u + b v ∧ c (u * v) = c u + c v) ∧
        (∀ u ∈ U, c u = 0 → J * u = u * J) ∧
        (∀ u ∈ U, b u = 0 → J * u * J⁻¹ = u⁻¹) ∧
        (∀ u ∈ U, b (h * u * h⁻¹) =
          ((s ^ (1 - (3 ^ m : ℤ)) : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1)) *
            b u) ∧
        (∀ u ∈ U, c (h * u * h⁻¹) = (s : GaloisField 3 (2 * m + 1)) ^ 3 ^ m * c u) ∧
        orderOf s = orderOf h := by
  intro m hv U h hU1 hU3 hUn hh1 hho hh3
  classical
  haveI := charP_gf m
  have hm := one_le_of_valid hv
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  obtain ⟨e⟩ := ree_equiv_gamma m hv
  -- conjugate into standard position
  obtain ⟨g, s, hgh, hgU⟩ := reeWP5ConjStd m hm (U.map e.toMonoidHom) (e h)
    (by
      intro hb
      apply hU1
      rw [eq_bot_iff]
      intro u hu
      have : e u ∈ U.map e.toMonoidHom := ⟨u, hu, rfl⟩
      rw [hb, Subgroup.mem_bot] at this
      exact Subgroup.mem_bot.mpr (by simpa using congrArg e.symm this))
    (by rintro _ ⟨u, hu, rfl⟩; rw [MulEquiv.coe_toMonoidHom, ← map_pow, hU3 u hu, map_one])
    (by
      rintro _ ⟨u, hu, rfl⟩
      refine ⟨h * u * h⁻¹, hUn u hu, ?_⟩
      simp only [MulEquiv.coe_toMonoidHom, map_mul, map_inv])
    (by rwa [MulEquiv.orderOf_eq])
  -- the embedding `ψ x = g e(x) g⁻¹` into `ModGL`
  let ψ : ReeGroup m hv →* ModGL G2.tag (GaloisField 3 (2 * m + 1)) :=
    (G2.reeGamma (GaloisField 3 (2 * m + 1)) m).subtype.comp
      ((MulAut.conj g).toMonoidHom.comp e.toMonoidHom)
  have hψ : ∀ x, ψ x = ((g * e x * g⁻¹ : G2.reeGamma (GaloisField 3 (2 * m + 1)) m) :
      ModGL G2.tag (GaloisField 3 (2 * m + 1))) := fun x => rfl
  have hψinj : Function.Injective ψ :=
    Subtype.val_injective.comp ((MulAut.conj g).injective.comp e.injective)
  have hψh : ψ h = tE m _ s := by rw [hψ]; exact hgh
  have hψU : ∀ u ∈ U, ψ u ∈ smallReeU1 m (GaloisField 3 (2 * m + 1)) := fun u hu => by
    rw [hψ]; exact hgU _ ⟨u, hu, rfl⟩
  -- `J`
  let J₀ : G2.reeGamma (GaloisField 3 (2 * m + 1)) m := ⟨_, tE_mem hK (-1)⟩
  let J := e.symm (g⁻¹ * J₀ * g)
  have hψJ : ψ J = tE m _ (-1) := by
    rw [hψ]
    have : g * e J * g⁻¹ = J₀ := by simp only [J, MulEquiv.apply_symm_apply]; group
    rw [this]
  -- `s`
  have hso : orderOf s = orderOf h := by
    rw [← orderOf_injective (torusHom m _) torusHom_injective s,
      ← orderOf_injective ψ hψinj h, hψh, torusHom_apply]
  have hs1 : s ≠ 1 := by
    rintro rfl
    apply hh1
    apply hψinj
    rw [hψh, map_one]; exact tE_one
  have hU1coord : ∀ u ∈ U, ψ u = cE m _ (crd m _ (ψ u)).1 (crd m _ (ψ u)).2 := by
    intro u hu
    obtain ⟨b, c, hbc⟩ := hψU u hu
    have hbc' : ψ u = cE m _ b c := hbc
    rw [hbc', crd_coord hK]
  -- the coordinate functions
  refine ⟨J, fun x => (crd m _ (ψ x)).1, fun x => (crd m _ (ψ x)).2, s, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, hso⟩
  · -- `J ≠ 1`
    intro hJ
    have := congrArg ψ hJ
    rw [hψJ, map_one] at this
    exact charThree_neg_one_ne_one (torusHom_injective (K := GaloisField 3 (2 * m + 1)) (m := m)
      (by rw [torusHom_apply, this, map_one]))
  · -- `J * J = 1`
    apply hψinj
    rw [map_mul, hψJ, map_one, tE_mul, neg_one_mul, neg_neg, tE_one]
  · -- `J h = h J`
    apply hψinj
    rw [map_mul, map_mul, hψJ, hψh, tE_mul, tE_mul, mul_comm (-1 : (GaloisField 3 (2 * m + 1))ˣ) s]
  · -- elements inverting `h` commute with `J`
    intro x hx
    apply hψinj
    have hodd : Odd (orderOf s) := by rw [hso]; exact hho
    have hx' : ψ x * ψ h * (ψ x)⁻¹ = (ψ h)⁻¹ := by
      rw [← map_mul, ← map_inv, ← map_mul, hx, map_inv]
    have := reeWP5WeylStd m hm s hs1 hodd (g * e x * g⁻¹) (by rw [← hψ x, ← hψh]; exact hx')
    rw [map_mul, map_mul, hψJ, hψ x]
    exact this
  · -- additivity
    intro u hu v hv
    show (crd m _ (ψ (u * v))).1 = (crd m _ (ψ u)).1 + (crd m _ (ψ v)).1 ∧
      (crd m _ (ψ (u * v))).2 = (crd m _ (ψ u)).2 + (crd m _ (ψ v)).2
    rw [map_mul, hU1coord u hu, hU1coord v hv, cE_mul, crd_coord hK, crd_coord hK,
      crd_coord hK]
    exact ⟨rfl, rfl⟩
  · -- `c = 0`: `J` centralizes
    intro u hu hc
    apply hψinj
    change (crd m _ (ψ u)).2 = 0 at hc
    rw [map_mul, map_mul, hψJ, hU1coord u hu, hc]
    have := tE_conj hK (-1) (crd m _ (ψ u)).1 0
    rw [neg_one_zpow_one_sub, Units.val_one, one_mul, mul_zero] at this
    conv_rhs => rw [← this]
    group
  · -- `b = 0`: `J` inverts
    intro u hu hb
    apply hψinj
    change (crd m _ (ψ u)).1 = 0 at hb
    rw [map_mul, map_mul, map_inv, hψJ, map_inv, hU1coord u hu, hb, tE_conj hK (-1),
      neg_one_pow_three_pow, mul_zero, neg_one_mul]
    symm
    apply inv_eq_of_mul_eq_one_right
    rw [cE_mul, add_zero, add_neg_cancel]
    exact cE_zero
  · -- `h` on `b`
    intro u hu
    show (crd m _ (ψ (h * u * h⁻¹))).1 = _ * (crd m _ (ψ u)).1
    rw [map_mul, map_mul, map_inv, hψh, hU1coord u hu, tE_conj hK, crd_coord hK, crd_coord hK]
  · -- `h` on `c`
    intro u hu
    show (crd m _ (ψ (h * u * h⁻¹))).2 = _ * (crd m _ (ψ u)).2
    rw [map_mul, map_mul, map_inv, hψh, hU1coord u hu, tE_conj hK, crd_coord hK, crd_coord hK]


end Local

section Core

variable {G : Type} [Group G] [Finite G]

/-- No element of order `4` in `²G₂(q)`. -/
lemma ReeAx.not_orderOf_eq_four {m : ℕ} (hA : ReeAx G m) (x : G) : orderOf x ≠ 4 := by
  intro hx
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hp : IsPGroup 2 (Subgroup.zpowers x) := by
    apply IsPGroup.of_card (n := 2)
    rw [Nat.card_zpowers, hx]; norm_num
  have h2 := ReeAx.sq_eq_one_of_isPGroup hA _ hp x (Subgroup.mem_zpowers x)
  have := orderOf_dvd_of_pow_eq_one h2
  rw [hx] at this
  omega

end Core

/-- A socle `T ≅ L₂(3^k)` (`k ≥ 3` odd) does not occur (by contradiction with
`C(T) = 1`, from the Ree-side `reeWP5LocalExt`). -/
theorem reeSocleL2ThreeCase :
    ∀ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) (M T : Subgroup (ReeGroup m hv)), IsCoatom M →
      Subgroup.IsNonLocalIn M → T ≤ M → (T.subgroupOf M).Normal → IsSimpleGroup T →
      Subgroup.centralizer (T : Set (ReeGroup m hv)) = ⊥ → M = Subgroup.normalizer (T : Set (ReeGroup m hv)) →
      ∀ k : ℕ, Odd k → 3 ≤ k → Nonempty (T ≃* PSL(2, GaloisField 3 k)) →
        IsReeSubfieldType m M := by
  intro m hv M T _ _ _ _ hTs hC _ k hk hk3 ⟨φ⟩
  exfalso
  classical
  set G := ReeGroup m hv
  have hA : ReeAx G m := reeAx m hv
  have := hA.finite
  set F := GaloisField 3 k
  letI : Fintype F := Fintype.ofFinite F
  have hF : Fintype.card F = 3 ^ k := GaloisField.fintype_card 3 k (by omega)
  haveI : IsSimpleGroup PSL(2, F) := φ.symm.isSimpleGroup
  obtain ⟨he2, he13, heo, he3⟩ := PSL2.L2Three.e_facts hk hk3
  obtain ⟨lam, h₀, w₀, hlam, hh₀, hconj₀, hw₀, hww₀, hgen₀, hcent₀⟩ :=
    PSL2.L2Three.data (F := F) hk hk3 hF
  -- transport to `G`
  set f : PSL(2, F) →* G := T.subtype.comp φ.symm.toMonoidHom
  have hfinj : Function.Injective f := Subtype.val_injective.comp φ.symm.injective
  set ι : F → G := fun x => f (upperRightHom x)
  set hG := f h₀
  set wG := f w₀
  have hι_add : ∀ x y, ι (x + y) = ι x * ι y := fun x y => by
    simp only [ι, AddChar.map_add_eq_mul, map_mul]
  have hι_inj : Function.Injective ι :=
    hfinj.comp (PSL2.upperRightHom_injective' (F := F))
  have hι_zero : ι 0 = 1 := by simp [ι]
  have hιT : ∀ x, ι x ∈ T := fun x => (φ.symm (upperRightHom x)).2
  have hwT : wG ∈ T := (φ.symm w₀).2
  have hconj : ∀ x, hG * ι x * hG⁻¹ = ι (lam * x) := fun x => by
    simp only [hG, ι, ← map_mul, ← map_inv, hconj₀]
  have hw : wG * hG * wG⁻¹ = hG⁻¹ := by simp only [hG, wG, ← map_mul, ← map_inv, hw₀]
  have hho : orderOf hG = (3 ^ k - 1) / 2 := by rw [orderOf_injective f hfinj, hh₀]
  have hgen : ∀ H : Subgroup G, (∀ x, ι x ∈ H) → (∀ x, wG * ι x * wG⁻¹ ∈ H) → T ≤ H := by
    intro H h1 h2 t ht
    have hle : Subgroup.closure (Set.range (fun x : F => upperRightHom x) ∪
        Set.range (fun x : F => w₀ * upperRightHom x * w₀⁻¹)) ≤ H.comap f := by
      rw [Subgroup.closure_le]
      rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
      · exact h1 x
      · show f (w₀ * upperRightHom x * w₀⁻¹) ∈ H
        simpa only [map_mul, map_inv] using h2 x
    rw [hgen₀] at hle
    have := hle (Subgroup.mem_top (φ ⟨t, ht⟩))
    simpa [f] using this
  have hJT : ∀ J : G, J ≠ 1 → J * J = 1 → J * hG = hG * J → J ∉ T := by
    intro J hJ1 hJ2 hJh hJT
    set t := φ ⟨J, hJT⟩
    have ht : f t = J := by simp [f, t]
    have htc : t * h₀ = h₀ * t := hfinj (by simp only [map_mul, ht]; exact hJh)
    obtain ⟨i, hi⟩ := hcent₀ t htc
    have ht2 : t * t = 1 := hfinj (by simp only [map_mul, ht, hJ2, map_one])
    have hod : orderOf t ∣ (3 ^ k - 1) / 2 := by
      rw [← hi, ← hh₀]; exact orderOf_dvd_of_pow_eq_one (by
        rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, pow_orderOf_eq_one,
          one_zpow])
    have hod2 : orderOf t ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact ht2)
    have h1 : orderOf t = 1 := by
      have := Nat.dvd_gcd hod hod2
      rw [Nat.Coprime.gcd_eq_one (Nat.coprime_two_right.mpr heo |>.symm |>.symm)] at this
      · exact Nat.dvd_one.mp this
    rw [orderOf_eq_one_iff] at h1
    exact hJ1 (by rw [← ht, h1, map_one])
  -- the subgroup `U_T`
  set U : Subgroup G := (f.comp (upperRightHom (R := F)).toMonoidHom).range
  have hmemU : ∀ u, u ∈ U ↔ ∃ x, ι x = u := fun u => by
    constructor
    · rintro ⟨a, rfl⟩; exact ⟨a.toAdd, rfl⟩
    · rintro ⟨x, rfl⟩; exact ⟨Multiplicative.ofAdd x, rfl⟩
  have hU1 : U ≠ ⊥ := by
    intro hb
    have := (hmemU (ι 1)).mpr ⟨1, rfl⟩
    rw [hb, Subgroup.mem_bot, ← hι_zero] at this
    exact one_ne_zero (hι_inj this)
  have hU3 : ∀ u ∈ U, u ^ 3 = 1 := by
    intro u hu
    obtain ⟨x, rfl⟩ := (hmemU u).mp hu
    have h3 : x + x + x = 0 := by
      have : (3 : F) = 0 := by exact_mod_cast CharP.cast_eq_zero F 3
      calc x + x + x = 3 * x := by ring
        _ = 0 := by rw [this, zero_mul]
    rw [pow_succ, sq, ← hι_add, ← hι_add, h3, hι_zero]
  have hUn : ∀ u ∈ U, hG * u * hG⁻¹ ∈ U := by
    intro u hu
    obtain ⟨x, rfl⟩ := (hmemU u).mp hu
    rw [hconj]; exact (hmemU _).mpr ⟨_, rfl⟩
  have hG1 : hG ≠ 1 := by
    intro h1; rw [h1, orderOf_one] at hho; omega
  have hGo : Odd (orderOf hG) := by rw [hho]; exact heo
  have hG3 : ¬ 3 ∣ orderOf hG := by rw [hho]; exact he3
  obtain ⟨J, b, c, s, hJ1, hJ2, hJh, hJw, hadd, hcJ, hbJ, hbh, hch, hs⟩ :=
    reeWP5LocalExt m hv U hG hU1 hU3 hUn hG1 hGo hG3
  have hwJ : wG * J = J * wG := hJw wG hw
  have hwJ' : J * wG⁻¹ = wG⁻¹ * J := by
    calc J * wG⁻¹ = wG⁻¹ * (wG * J) * wG⁻¹ := by group
      _ = wG⁻¹ * (J * wG) * wG⁻¹ := by rw [hwJ]
      _ = wG⁻¹ * J := by group
  have hιU : ∀ x, ι x ∈ U := fun x => (hmemU _).mpr ⟨x, rfl⟩
  -- the coordinate maps on `𝔽`
  let fb : F →+ GaloisField 3 (2 * m + 1) := AddMonoidHom.mk' (fun x => b (ι x)) (fun x y => by
    show b (ι (x + y)) = b (ι x) + b (ι y)
    rw [hι_add]; exact (hadd _ (hιU x) _ (hιU y)).1)
  let fc : F →+ GaloisField 3 (2 * m + 1) := AddMonoidHom.mk' (fun x => c (ι x)) (fun x y => by
    show c (ι (x + y)) = c (ι x) + c (ι y)
    rw [hι_add]; exact (hadd _ (hιU x) _ (hιU y)).2)
  have hfb_apply : ∀ x, fb x = b (ι x) := fun x => rfl
  have hfc_apply : ∀ x, fc x = c (ι x) := fun x => rfl
  by_cases hc0 : fc = 0
  · -- case (a): `J` centralizes `T`
    have hc : ∀ x, c (ι x) = 0 := fun x => by rw [← hfc_apply, hc0]; rfl
    have hle : T ≤ Subgroup.centralizer ({J} : Set G) := by
      apply hgen
      · intro x
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        rw [Set.mem_singleton_iff.mp hy]
        exact hcJ _ (hιU x) (hc x)
      · intro x
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        rw [Set.mem_singleton_iff.mp hy]
        have h1 := hcJ _ (hιU x) (hc x)
        calc J * (wG * ι x * wG⁻¹) = (J * wG) * ι x * wG⁻¹ := by group
          _ = wG * (J * ι x) * wG⁻¹ := by rw [← hwJ]; group
          _ = wG * ι x * (J * wG⁻¹) := by rw [h1]; group
          _ = wG * ι x * wG⁻¹ * J := by rw [hwJ']; group
    have : J ∈ Subgroup.centralizer (T : Set G) := by
      rw [Subgroup.mem_centralizer_iff]
      intro t ht
      have := Subgroup.mem_centralizer_iff.mp (hle ht) J rfl
      exact this.symm
    rw [hC, Subgroup.mem_bot] at this
    exact hJ1 this
  by_cases hb0 : fb = 0
  · -- case (b): `J` normalizes `T`, giving an element of order `4`
    have hb : ∀ x, b (ι x) = 0 := fun x => by rw [← hfb_apply, hb0]; rfl
    have hinv : ∀ x, J * ι x * J⁻¹ = ι (-x) := fun x => by
      rw [hbJ _ (hιU x) (hb x)]
      symm
      apply eq_inv_of_mul_eq_one_left
      rw [← hι_add, neg_add_cancel, hι_zero]
    have hle : T ≤ T.comap (MulAut.conj J).toMonoidHom := by
      apply hgen
      · intro x
        show (MulAut.conj J) (ι x) ∈ T
        rw [MulAut.conj_apply, hinv]; exact hιT _
      · intro x
        show (MulAut.conj J) (wG * ι x * wG⁻¹) ∈ T
        have : J * (wG * ι x * wG⁻¹) * J⁻¹ = wG * (J * ι x * J⁻¹) * wG⁻¹ := by
          calc J * (wG * ι x * wG⁻¹) * J⁻¹ = (J * wG) * ι x * (J * wG)⁻¹ := by group
            _ = (wG * J) * ι x * (wG * J)⁻¹ := by rw [hwJ]
            _ = wG * (J * ι x * J⁻¹) * wG⁻¹ := by group
        rw [MulAut.conj_apply, this, hinv]
        exact T.mul_mem (T.mul_mem hwT (hιT _)) (T.inv_mem hwT)
    have hJTn : ∀ t ∈ T, J * t * J⁻¹ ∈ T := fun t ht => by
      have := hle ht
      rwa [Subgroup.mem_comap, MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at this
    obtain ⟨x, hx⟩ := PSL2.L2Three.exists_orderOf_eq_four hk hk3 T φ hC J hJTn
      (hJT J hJ1 hJ2 hJh) hJ2
    exact ReeAx.not_orderOf_eq_four hA x hx
  · -- case (c): Galois conjugacy contradicts Lemma D′
    have hk2 : 2 ≤ k := by omega
    set α : GaloisField 3 (2 * m + 1) := (s : GaloisField 3 (2 * m + 1)) ^ 3 ^ m
    set β : GaloisField 3 (2 * m + 1) :=
      ((s ^ (1 - (3 ^ m : ℤ)) : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1))
    have hso : orderOf s = (3 ^ k - 1) / 2 := by rw [hs, hho]
    have hα : orderOf α = (3 ^ k - 1) / 2 := by
      have : α = ((s ^ 3 ^ m : (GaloisField 3 (2 * m + 1))ˣ) : GaloisField 3 (2 * m + 1)) := by
        simp [α]
      rw [this, orderOf_units, Nat.Coprime.orderOf_pow, hso]
      rw [hso]
      exact Nat.Coprime.pow_right _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr he3).symm
    have hfc : ∀ x, fc (lam * x) = α * fc x := fun x => by
      rw [hfc_apply, hfc_apply, ← hconj]
      exact hch _ (hιU x)
    have hfb : ∀ x, fb (lam * x) = β * fb x := fun x => by
      rw [hfb_apply, hfb_apply, ← hconj]
      exact hbh _ (hιU x)
    obtain ⟨t, -, ht⟩ := L2Three.exists_eq_pow_of_intertwine hk2 hF lam α β hα fc fb hfc hfb hc0 hb0
    have hu : s ^ (1 - (3 ^ m : ℤ)) = s ^ ((3 ^ (m + t) : ℕ) : ℤ) := by
      apply Units.ext
      rw [zpow_natCast, Units.val_pow_eq_pow_val]
      change β = _
      rw [ht, pow_add, pow_mul]
    have h1 : s ^ ((1 - (3 ^ m : ℤ)) - ((3 ^ (m + t) : ℕ) : ℤ)) = 1 := by
      rw [zpow_sub, hu, mul_inv_cancel]
    have hd := orderOf_dvd_iff_zpow_eq_one.mpr h1
    rw [hso] at hd
    apply L2Three.not_dvd_one_sub_pow_sub_pow hk2 m (m + t)
    simpa using hd

end CDCompact.ReeKleidman
