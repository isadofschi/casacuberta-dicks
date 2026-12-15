/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CFSG.Adapters.CatalogueFieldBridges.UnitarySU
import CFSG.LieType.Universal.Unitary.Clause0
import CFSG.LieType.Steinberg.CentralExt.SUThreeOrder
import CFSG.LinearAlgebra.LinearGroups.UnitaryScalarKernel
import CDCompact.FiniteSimpleGroups.PSL2.Basic

/-!
# `SU₃(q)` with the antidiagonal hermitian form: the shared model

Characteristic-free model of `SU₃(q)` and `PSU₃(q) = U₃(q)` used by the `U₃(q)` concretizations.

* `K` is a finite field with `|K| = q²`, `q = p^f`, `σ = (x ↦ x^q)` (`unitaryInvolution K p f`).
* `SUJ K p f = SU σ 3` (vendored AxiomMath/CFSG): `det A = 1` and `Āᵀ J A = J`, `J` the antidiagonal
  matrix. So `e₀, e₂` are isotropic with `h(e₀, e₂) = 1` and `h(e₁, e₁) = 1`.
* `PSUJ K p f = SUJ ⧸ Z(SUJ)` and `proj : SUJ →* PSUJ`.

Main results:
* `mem_center_iff`: the centre consists of the scalar matrices; `card_center`: `|Z| = gcd(3, q+1)`;
* `card_SUJ`: `|SU₃(q)| = q³(q²-1)(q³+1)`; `card_PSUJ`: `|PSU₃(q)| · gcd(3, q+1) = …`;
* `card_map_proj`: `|H Z/Z| · gcd(3, q+1) = |H|` for `Z ≤ H`;
* `exists_u3Group_equiv`: the TauCeti carrier `U3Group q hv` is isomorphic to
  `PSUJ (GaloisField p (2e)) p e` (`q = p^e ≠ 2`), via the vendored bridge
  `exists_twistedA_mulEquiv_centerQuotient_statedSU` and `equivStatedSU`;
* entry calculus: `unitary_entry` (the nine scalar equations of `Āᵀ J A = J`), `inv_entry`
  (`A⁻¹ = J Āᵀ J`), `mem_SUJ_of` (membership of an explicit matrix).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits

noncomputable section

namespace CDCompact.SU3

section Model

variable (K : Type) [Field K] [Finite K] (p f : ℕ) [Fact p.Prime] [CharP K p]

/-- `SU₃(q)` for the antidiagonal hermitian form `h(x, y) = Σ σ(xᵢ) y_{2-i}`. -/
abbrev SUJ : Subgroup (GL (Fin 3) K) := SU (unitaryInvolution K p f) 3

/-- `PSU₃(q) = SU₃(q) / Z`. -/
abbrev PSUJ : Type := SUJ K p f ⧸ Subgroup.center (SUJ K p f)

/-- The projection `SU₃(q) → PSU₃(q)`. -/
abbrev proj : SUJ K p f →* PSUJ K p f := QuotientGroup.mk' _

variable {K p f}

/-- The matrix of an element of `SUJ`. -/
abbrev mx (x : SUJ K p f) : Matrix (Fin 3) (Fin 3) K := ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)

theorem mx_mul (x y : SUJ K p f) : mx (x * y) = mx x * mx y := rfl

theorem mx_one : mx (1 : SUJ K p f) = 1 := rfl

theorem mx_injective : Function.Injective (mx (K := K) (p := p) (f := f)) :=
  fun _ _ h => Subtype.ext (Units.ext h)

theorem mx_mul_apply (x y : SUJ K p f) (i j : Fin 3) :
    mx (x * y) i j = mx x i 0 * mx y 0 j + mx x i 1 * mx y 1 j + mx x i 2 * mx y 2 j := by
  rw [mx_mul, Matrix.mul_apply, Fin.sum_univ_three]

omit [Finite K] [Fact p.Prime] [CharP K p] in
theorem antidiag_three_apply (i j : Fin 3) :
    (antidiag 3 : Matrix (Fin 3) (Fin 3) K) i j = if j = Fin.rev i then 1 else 0 := rfl

omit [Finite K] [Fact p.Prime] [CharP K p] in
theorem gram_apply (σ : K ≃+* K) (A : Matrix (Fin 3) (Fin 3) K) (i j : Fin 3) :
    ((conjTr σ A * antidiag 3 * A : Matrix (Fin 3) (Fin 3) K)) i j =
      σ (A 0 i) * A 2 j + σ (A 1 i) * A 1 j + σ (A 2 i) * A 0 j := by
  simp only [Matrix.mul_apply, Fin.sum_univ_three, conjTr, Matrix.transpose_apply,
    Matrix.map_apply, antidiag_three_apply]
  simp [Fin.rev]
  ring

/-- The scalar equations of `Āᵀ J A = J`. -/
theorem unitary_entry_iff (A : Matrix (Fin 3) (Fin 3) K) :
    conjTr (unitaryInvolution K p f) A * antidiag 3 * A = antidiag 3 ↔
      ∀ i j : Fin 3, unitaryInvolution K p f (A 0 i) * A 2 j +
        unitaryInvolution K p f (A 1 i) * A 1 j + unitaryInvolution K p f (A 2 i) * A 0 j =
          if j = Fin.rev i then 1 else 0 := by
  constructor
  · intro h i j
    rw [← gram_apply, h, antidiag_three_apply]
  · intro h
    ext i j
    rw [gram_apply, h i j, antidiag_three_apply]

theorem unitary_entry (x : SUJ K p f) (i j : Fin 3) :
    unitaryInvolution K p f (mx x 0 i) * mx x 2 j + unitaryInvolution K p f (mx x 1 i) * mx x 1 j +
      unitaryInvolution K p f (mx x 2 i) * mx x 0 j = if j = Fin.rev i then 1 else 0 :=
  (unitary_entry_iff (mx x)).1 x.2.2 i j

theorem det_mx (x : SUJ K p f) : (mx x).det = 1 := x.2.1

/-- `A⁻¹ = J Āᵀ J` on `SUJ`. -/
theorem inv_entry (x : SUJ K p f) (i j : Fin 3) :
    mx x⁻¹ i j = unitaryInvolution K p f (mx x (Fin.rev j) (Fin.rev i)) := by
  have hx : conjTr (unitaryInvolution K p f) (mx x) * antidiag 3 * mx x = antidiag 3 := x.2.2
  have hinv : antidiag 3 * conjTr (unitaryInvolution K p f) (mx x) * antidiag 3 * mx x = 1 := by
    calc antidiag 3 * conjTr (unitaryInvolution K p f) (mx x) * antidiag 3 * mx x
        = antidiag 3 * (conjTr (unitaryInvolution K p f) (mx x) * antidiag 3 * mx x) := by
          simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hx, antidiag_mul_self]
  have h1 : mx x⁻¹ = antidiag 3 * conjTr (unitaryInvolution K p f) (mx x) * antidiag 3 := by
    have h2 : mx x * mx x⁻¹ = 1 := by rw [← mx_mul, mul_inv_cancel, mx_one]
    calc mx x⁻¹ = (antidiag 3 * conjTr (unitaryInvolution K p f) (mx x) * antidiag 3 * mx x) *
        mx x⁻¹ := by rw [hinv, Matrix.one_mul]
      _ = _ := by rw [Matrix.mul_assoc _ (mx x), h2, Matrix.mul_one]
  rw [h1]
  simp only [Matrix.mul_apply, Fin.sum_univ_three, conjTr, Matrix.transpose_apply,
    Matrix.map_apply, antidiag_three_apply]
  fin_cases i <;> fin_cases j <;> simp [Fin.rev]

/-- Membership of an explicit matrix in `SUJ`. -/
theorem mem_SUJ_of (A : GL (Fin 3) K) (hdet : (A : Matrix (Fin 3) (Fin 3) K).det = 1)
    (h : ∀ i j : Fin 3, unitaryInvolution K p f ((A : Matrix (Fin 3) (Fin 3) K) 0 i) *
        (A : Matrix (Fin 3) (Fin 3) K) 2 j +
      unitaryInvolution K p f ((A : Matrix (Fin 3) (Fin 3) K) 1 i) *
        (A : Matrix (Fin 3) (Fin 3) K) 1 j +
      unitaryInvolution K p f ((A : Matrix (Fin 3) (Fin 3) K) 2 i) *
        (A : Matrix (Fin 3) (Fin 3) K) 0 j = if j = Fin.rev i then 1 else 0) :
    A ∈ SUJ K p f :=
  ⟨hdet, (unitary_entry_iff _).2 h⟩

/-! ### Centre and orders -/

variable (hF : Nat.card K = (p ^ f) ^ 2)
include hF

/-- The vendored isomorphism `SUJ ≃* StatedSU 3 q K` is conjugation by a Witt matrix. -/
theorem equivStatedSU_apply (x : SUJ K p f) :
    ((equivStatedSU hF 3 x : CFSG.Open.StatedSU 3 (p ^ f) K) : GL (Fin 3) K) =
      (exists_wittMatrix hF 3).choose * x * (exists_wittMatrix hF 3).choose⁻¹ := rfl

omit hF in
theorem scalar_commute (c : Kˣ) (g : GL (Fin 3) K) :
    g * Matrix.GeneralLinearGroup.scalar (Fin 3) c = Matrix.GeneralLinearGroup.scalar (Fin 3) c * g := by
  have : Matrix.GeneralLinearGroup.scalar (Fin 3) c ∈ Subgroup.center (GL (Fin 3) K) := by
    rw [Matrix.GeneralLinearGroup.center_eq_range_scalar]; exact ⟨c, rfl⟩
  exact (Subgroup.mem_center_iff.mp this g)

/-- The centre of `SU₃(q)` (`q ≠ 2`) consists of the scalar matrices. -/
theorem mem_center_iff (hq : p ^ f ≠ 2) {x : SUJ K p f} :
    x ∈ Subgroup.center (SUJ K p f) ↔
      ∃ c : Kˣ, (x : GL (Fin 3) K) = Matrix.GeneralLinearGroup.scalar (Fin 3) c := by
  set e := equivStatedSU hF 3
  have hne : ((3 : ℕ), p ^ f) ≠ (3, 2) := fun h => hq (Prod.mk.inj h).2
  have hZ := (isQuasisimple_statedSU_of_card (F := K) hF (n := 3) le_rfl hne).2
  have h1 : x ∈ Subgroup.center (SUJ K p f) ↔ e x ∈ Subgroup.center (CFSG.Open.StatedSU 3 (p ^ f) K) := by
    rw [← map_center_mulEquiv e, Subgroup.mem_map_equiv, MulEquiv.symm_apply_apply]
  rw [h1, hZ, Subgroup.mem_subgroupOf, CFSG.Open.StatedScalars, MonoidHom.mem_range,
    equivStatedSU_apply]
  set P := (exists_wittMatrix hF 3).choose
  constructor
  · rintro ⟨c, hc⟩
    refine ⟨c, ?_⟩
    calc (x : GL (Fin 3) K) = P⁻¹ * (P * x * P⁻¹) * P := by group
      _ = _ := by rw [← hc, mul_assoc, ← scalar_commute, ← mul_assoc, inv_mul_cancel, one_mul]
  · rintro ⟨c, hc⟩
    refine ⟨c, ?_⟩
    rw [hc, mul_assoc, ← scalar_commute c P⁻¹, ← mul_assoc, mul_inv_cancel, one_mul]

omit hF in
/-- A scalar matrix lies in `SU₃(q)` iff `c³ = 1 = c^{q+1}`. -/
theorem scalar_mem_SUJ_iff (c : Kˣ) :
    Matrix.GeneralLinearGroup.scalar (Fin 3) c ∈ SUJ K p f ↔
      c ^ 3 = 1 ∧ c ^ (p ^ f + 1) = 1 := by
  rw [mem_SU, unitary_entry_iff, Matrix.GeneralLinearGroup.coe_scalar]
  simp only [Matrix.scalar_apply, Matrix.det_diagonal, Fin.prod_univ_three, Matrix.diagonal_apply,
    unitaryInvolution_apply]
  constructor
  · rintro ⟨h3, h⟩
    refine ⟨Units.ext (by simpa [pow_three, mul_assoc] using h3), Units.ext ?_⟩
    have := h 0 2
    simp [Fin.rev] at this
    rw [Units.val_pow_eq_pow_val, pow_succ, Units.val_one, this]
  · rintro ⟨h3, hq⟩
    have h3' : (c : K) ^ 3 = 1 := by rw [← Units.val_pow_eq_pow_val, h3, Units.val_one]
    have hq' : (c : K) ^ p ^ f * c = 1 := by
      rw [← pow_succ, ← Units.val_pow_eq_pow_val, hq, Units.val_one]
    refine ⟨by rw [← h3']; ring, fun i j => ?_⟩
    fin_cases i <;> fin_cases j <;> simp [Fin.rev, hq', (Fact.out : p.Prime).ne_zero]

/-- `|Z(SU₃(q))| = gcd(3, q+1)` (`q ≠ 2`). -/
theorem card_center (hq : p ^ f ≠ 2) :
    Nat.card (Subgroup.center (SUJ K p f)) = Nat.gcd 3 (p ^ f + 1) := by
  set e := equivStatedSU hF 3
  have hne : ((3 : ℕ), p ^ f) ≠ (3, 2) := fun h => hq (Prod.mk.inj h).2
  have hZ := (isQuasisimple_statedSU_of_card (F := K) hF (n := 3) le_rfl hne).2
  rw [← Subgroup.card_map_of_injective (f := e.toMonoidHom) e.injective, map_center_mulEquiv, hZ]
  exact (CFSG.LinearGroups.unitary_scalar_kernel (Fact.out : p.Prime) hF (n := 3) (by norm_num)).2.2

/-- `|SU₃(q)| = q³(q²-1)(q³+1)`. -/
theorem card_SUJ :
    Nat.card (SUJ K p f) = (p ^ f) ^ 3 * ((p ^ f) ^ 2 - 1) * ((p ^ f) ^ 3 + 1) :=
  CFSG.LieType.Steinberg.card_SU_three hF

/-- `|PSU₃(q)| · gcd(3, q+1) = q³(q²-1)(q³+1)`. -/
theorem card_PSUJ (hq : p ^ f ≠ 2) :
    Nat.card (PSUJ K p f) * Nat.gcd 3 (p ^ f + 1) =
      (p ^ f) ^ 3 * ((p ^ f) ^ 2 - 1) * ((p ^ f) ^ 3 + 1) := by
  rw [← card_center hF hq, ← card_SUJ hF]
  exact (Subgroup.card_eq_card_quotient_mul_card_subgroup _).symm

/-- `|H Z / Z| · gcd(3, q+1) = |H|` for `Z ≤ H`. -/
theorem card_map_proj (hq : p ^ f ≠ 2) {H : Subgroup (SUJ K p f)}
    (hH : Subgroup.center (SUJ K p f) ≤ H) :
    Nat.card (H.map (proj K p f)) * Nat.gcd 3 (p ^ f + 1) = Nat.card H := by
  have hk : Nat.card (proj K p f).ker = Nat.gcd 3 (p ^ f + 1) := by
    rw [QuotientGroup.ker_mk', card_center hF hq]
  rw [← hk]
  exact Subgroup.card_map_mul_card_ker _ (by rwa [QuotientGroup.ker_mk'])

end Model

/-! ### The carrier -/

/-- **Carrier transport, any field**: for any finite field `K` with `|K| = q²` (`q = p^e ≠ 2`), TauCeti's
carrier of `²A₂(q)` is `PSU₃(q)` in the antidiagonal model over `K`. -/
theorem exists_u3Group_equiv_of_field (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
    (hq : q.p ^ q.exponent ≠ 2) (K : Type) [Field K] [Finite K] [CharP K q.p]
    (hF : Nat.card K = (q.p ^ q.exponent) ^ 2) :
    haveI : Fact q.p.Prime := ⟨q.prime_p⟩
    Nonempty (RankOne.U3Group q hv ≃* PSUJ K q.p q.exponent) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  let : Fintype K := Fintype.ofFinite K
  have hcard : Fintype.card K = (q.p ^ q.exponent) ^ 2 := by
    rw [← Nat.card_eq_fintype_card, hF]
  have hne : ((3 : ℕ), q.p ^ q.exponent) ≠ (3, 2) := fun h => hq (Prod.mk.inj h).2
  obtain ⟨q', hv', hp', hc', ⟨e⟩⟩ :=
    CFSG.Adapters.CatalogueFieldBridges.exists_twistedA_mulEquiv_centerQuotient_statedSU
      (m := 3) hcard le_rfl hne
  have hchar : ringChar K = q.p := ringChar.eq K q.p
  have hq' : q' = q := by
    have hp : q'.p = q.p := hp'.trans hchar
    refine PrimePower.ext hp ?_
    rw [PrimePower.card_def, hp] at hc'
    exact Nat.pow_right_injective q.prime_p.two_le hc'
  subst hq'
  let e₂ := equivStatedSU hF 3
  let e₃ : PSUJ K q'.p q'.exponent ≃*
      ↥(CFSG.Open.StatedSU 3 (q'.p ^ q'.exponent) K) ⧸
        Subgroup.center ↥(CFSG.Open.StatedSU 3 (q'.p ^ q'.exponent) K) :=
    QuotientGroup.congr _ _ e₂ (map_center_mulEquiv e₂)
  exact ⟨(e₃.trans e).symm⟩

/-- **Carrier transport**: TauCeti's carrier of `²A₂(q)` (`q = p^e ≠ 2`) is `PSU₃(q)` in the
antidiagonal model over `GaloisField p (2e)`. -/
theorem exists_u3Group_equiv (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
    (hq : q.p ^ q.exponent ≠ 2) :
    haveI : Fact q.p.Prime := ⟨q.prime_p⟩
    Nonempty (RankOne.U3Group q hv ≃*
      PSUJ (GaloisField q.p (2 * q.exponent)) q.p q.exponent) := by
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  have he := q.exponent_pos
  have hF : Nat.card (GaloisField q.p (2 * q.exponent)) = (q.p ^ q.exponent) ^ 2 := by
    rw [GaloisField.card _ _ (by omega), ← pow_mul, mul_comm]
  exact exists_u3Group_equiv_of_field q hv hq _ hF

/-- `PSU₃(q)` (`q ≠ 2`) is simple. -/
theorem isSimpleGroup_PSUJ {K : Type} [Field K] [Finite K] {p f : ℕ} [Fact p.Prime] [CharP K p]
    (hF : Nat.card K = (p ^ f) ^ 2) (hq : p ^ f ≠ 2) : IsSimpleGroup (PSUJ K p f) := by
  have hne : ((3 : ℕ), p ^ f) ≠ (3, 2) := fun h => hq (Prod.mk.inj h).2
  have hQ := isQuasisimple_statedSU_of_card (F := K) hF (n := 3) le_rfl hne
  have : IsSimpleGroup (↥(CFSG.Open.StatedSU 3 (p ^ f) K) ⧸
      Subgroup.center ↥(CFSG.Open.StatedSU 3 (p ^ f) K)) := hQ.1.2.1
  let e₂ := equivStatedSU hF 3
  let e₃ : PSUJ K p f ≃* ↥(CFSG.Open.StatedSU 3 (p ^ f) K) ⧸
      Subgroup.center ↥(CFSG.Open.StatedSU 3 (p ^ f) K) :=
    QuotientGroup.congr _ _ e₂ (map_center_mulEquiv e₂)
  exact e₃.isSimpleGroup

/-! ### Images in a quotient -/

section Quot

variable {G : Type*} [Group G] {X : Type*} [Group X]

/-- `|f A| = |A|` when `A ∩ ker f = 1`. -/
theorem card_map_of_inf_ker {G' : Type*} [Group G'] (f : G →* G') {A : Subgroup G}
    (hA : A ⊓ f.ker = ⊥) : Nat.card (A.map f) = Nat.card A := by
  refine (Nat.card_congr (Equiv.ofBijective (f.subgroupMap A)
    ⟨fun x y hxy => ?_, MonoidHom.subgroupMap_surjective f A⟩)).symm
  have h1 : f x = f y := congrArg Subtype.val hxy
  have h2 : (x : G)⁻¹ * y ∈ A ⊓ f.ker :=
    ⟨A.mul_mem (A.inv_mem x.2) y.2, show _ ∈ f.ker by rw [MonoidHom.mem_ker, map_mul, map_inv, h1, inv_mul_cancel]⟩
  rw [hA, Subgroup.mem_bot, inv_mul_eq_one] at h2
  exact Subtype.ext h2

variable (N : Subgroup G) [N.Normal]

theorem ker_subgroupMap_mk (H : Subgroup G) :
    ((QuotientGroup.mk' N).subgroupMap H).ker = N.subgroupOf H := by
  ext x
  rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf, Subtype.ext_iff, MonoidHom.subgroupMap_apply_coe,
    OneMemClass.coe_one, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]

/-- A homomorphism on `H ≥ N` trivial on `N` descends to `H N / N`. -/
def descend (H : Subgroup G) (ρ : H →* X) (hρ : N.subgroupOf H ≤ ρ.ker) :
    H.map (QuotientGroup.mk' N) →* X :=
  (QuotientGroup.lift _ ρ (by rwa [ker_subgroupMap_mk])).comp
    (QuotientGroup.quotientKerEquivOfSurjective _
      (MonoidHom.subgroupMap_surjective (QuotientGroup.mk' N) H)).symm.toMonoidHom

theorem descend_apply (H : Subgroup G) (ρ : H →* X) (hρ : N.subgroupOf H ≤ ρ.ker) (h : H) :
    descend N H ρ hρ ((QuotientGroup.mk' N).subgroupMap H h) = ρ h := by
  simp only [descend, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
  rw [show (QuotientGroup.quotientKerEquivOfSurjective _
      (MonoidHom.subgroupMap_surjective (QuotientGroup.mk' N) H)).symm
      ((QuotientGroup.mk' N).subgroupMap H h) = (h : H ⧸ ((QuotientGroup.mk' N).subgroupMap H).ker)
    from (MulEquiv.symm_apply_eq _).2 rfl]
  rfl

theorem descend_surjective (H : Subgroup G) (ρ : H →* X) (hρ : N.subgroupOf H ≤ ρ.ker)
    (hs : Function.Surjective ρ) : Function.Surjective (descend N H ρ hρ) := by
  intro x
  obtain ⟨h, rfl⟩ := hs x
  exact ⟨_, descend_apply N H ρ hρ h⟩

/-- Every element of `H N / N` is the image of some `h ∈ H`. -/
theorem exists_subgroupMap_eq (H : Subgroup G) (y : H.map (QuotientGroup.mk' N)) :
    ∃ h : H, (QuotientGroup.mk' N).subgroupMap H h = y :=
  MonoidHom.subgroupMap_surjective _ H y

end Quot

end CDCompact.SU3
