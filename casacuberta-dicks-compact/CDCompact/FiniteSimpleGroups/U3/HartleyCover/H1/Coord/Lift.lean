/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Coord.Place

/-!
# (H1) steps 2–4: the lift `ρ` of a placed `Φ` and the coordinates `α`, `B`

`Φ : SU₃(q₀) →* PSU₃(q)` placed (`Placed`). Since `proj` is injective on `Q` (`proj_injOn_unip`),
`Φ|Q₀` lifts to `lift hP : Q₀ → Q` (`lift_mul`). Coordinates: `cA hP u = ρ(u)₀₁`, `cB hP u = ρ(u)₀₂`.
* `cA` depends only on `u₀₁` (`cA_eq_α`), `α hP` is additive, `α hP 1 ≠ 0`;
* `cB (u v) = cB u + cB v + cA u · σ(cA v)` (`cB_mul`);
* torus: `Φ(h₀(λ)) = proj h(μ)` and `ρ(h₀ u h₀⁻¹) = h ρ(u) h⁻¹` (`exists_torus_lift`);
* `Φ(J₀) = proj Y` with `Y = antidiag(e, 1, e⁻¹)`, `e = α(1)·σ(α(1))` (`exists_W`; trace lemma: `t(e) t⁻(e')`
  has order 3 mod `Z` only for `e e' = 1`, and `J₀ = t₀(1) t₀⁻(1) t₀(1)`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)

local notation "σ" => unitaryInvolution K 2 k

/-! ### Unipotent and torus coordinates (any `K`) -/

include hF in
theorem mx_eq_uMat {x : SUJ K 2 k} (hx : x ∈ unip K 2 k) :
    mx x = uMat k (mx x 0 1) (mx x 0 2) := by
  have := congrArg mx (eq_uElt_of_mem_unip hF hx)
  rwa [mx_uElt] at this

include hF in
theorem unip_mul_01 {x y : SUJ K 2 k} (hx : x ∈ unip K 2 k) (hy : y ∈ unip K 2 k) :
    mx (x * y) 0 1 = mx x 0 1 + mx y 0 1 := by
  have e := congrFun (congrFun (show mx (x * y) = _ by
    rw [mx_mul, mx_eq_uMat hF hx, mx_eq_uMat hF hy, uMat_mul]) 0) 1
  rw [e]; simp [uMat]

include hF in
theorem unip_mul_02 {x y : SUJ K 2 k} (hx : x ∈ unip K 2 k) (hy : y ∈ unip K 2 k) :
    mx (x * y) 0 2 = mx x 0 2 + mx y 0 2 + mx x 0 1 * σ (mx y 0 1) := by
  have e := congrFun (congrFun (show mx (x * y) = _ by
    rw [mx_mul, mx_eq_uMat hF hx, mx_eq_uMat hF hy, uMat_mul]) 0) 2
  rw [e]; simp [uMat]

theorem conj_mem_unip_of_borel {s : SUJ K 2 k} (hs : s ∈ borel K 2 k) {v : SUJ K 2 k}
    (hv : v ∈ unip K 2 k) : s * v * s⁻¹ ∈ unip K 2 k := by
  have := (unip_normal_borel (K := K) (p := 2) (f := k)).conj_mem ⟨v, unip_le_borel hv⟩
    (by rwa [Subgroup.mem_subgroupOf]) ⟨s, hs⟩
  rwa [Subgroup.mem_subgroupOf] at this

theorem diag_entry (t : Kˣ) (x : SUJ K 2 k) (i j : Fin 3) (d : Fin 3 → K) (d' : Fin 3 → K)
    (y z : SUJ K 2 k) (hy : mx y = Matrix.diagonal d) (hz : mx z = Matrix.diagonal d') :
    mx (y * x * z) i j = d i * mx x i j * d' j := by
  rw [mx_mul, mx_mul, hy, hz, Matrix.mul_diagonal, Matrix.diagonal_mul]

include hF in
theorem conjD_01 (t : Kˣ) (x : SUJ K 2 k) :
    mx (diagElt hF t * x * (diagElt hF t)⁻¹) 0 1 = t * t / σ t * mx x 0 1 := by
  rw [← diagElt_inv, diag_entry t x 0 1 _ _ _ _ (mx_diagElt hF t) (mx_diagElt hF t⁻¹)]
  have ht := t.ne_zero
  have hs : σ (t : K) ≠ 0 := (map_ne_zero _).mpr ht
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Units.val_inv_eq_inv_val,
    map_inv₀]
  field_simp

include hF in
theorem conjD_02 (t : Kˣ) (x : SUJ K 2 k) :
    mx (diagElt hF t * x * (diagElt hF t)⁻¹) 0 2 = t * σ t * mx x 0 2 := by
  rw [← diagElt_inv, diag_entry t x 0 2 _ _ _ _ (mx_diagElt hF t) (mx_diagElt hF t⁻¹)]
  have ht := t.ne_zero
  have hs : σ (t : K) ≠ 0 := (map_ne_zero _).mpr ht
  simp only [Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons,
    Units.val_inv_eq_inv_val, map_inv₀, inv_inv]
  ring

include hF in
theorem proj_injOn_unip (hk : 2 ≤ k) {x y : SUJ K 2 k} (hx : x ∈ unip K 2 k)
    (hy : y ∈ unip K 2 k) (h : proj K 2 k x = proj K 2 k y) : x = y := by
  have hz : x⁻¹ * y ∈ unip K 2 k ⊓ Subgroup.center (SUJ K 2 k) := by
    refine Subgroup.mem_inf.2 ⟨Subgroup.mul_mem _ (Subgroup.inv_mem _ hx) hy, ?_⟩
    rw [← ker_proj, MonoidHom.mem_ker, map_mul, map_inv, h, inv_mul_cancel]
  rw [unip_inf_center hF (two_pow_ne_two hk), Subgroup.mem_bot] at hz
  exact inv_mul_eq_one.1 hz

theorem add_eq_zero_iff_eq' {a b : K} : a + b = 0 ↔ a = b := by
  rw [add_eq_zero_iff_eq_neg, CharTwo.neg_eq]

/-! ### The lift of a placed `Φ` -/

variable {K₀ : Type} [Field K₀] [Finite K₀] [CharP K₀ 2] {f : ℕ}
variable (hF₀ : Nat.card K₀ = (2 ^ f) ^ 2)

local notation "σ₀" => unitaryInvolution K₀ 2 f

variable {Φ : SUJ K₀ 2 f →* PSUJ K 2 k}

open Classical in
/-- The lift `ρ : Q₀ → Q` of `Φ`. -/
def lift (hP : Placed K₀ f Φ) (u : SUJ K₀ 2 f) : SUJ K 2 k :=
  if h : u ∈ unip K₀ 2 f then (Subgroup.mem_map.1 (hP.hunip u h)).choose else 1

theorem lift_spec (hP : Placed K₀ f Φ) {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f) :
    lift hP u ∈ unip K 2 k ∧ proj K 2 k (lift hP u) = Φ u := by
  rw [lift, dif_pos hu]; exact (Subgroup.mem_map.1 (hP.hunip u hu)).choose_spec

variable (hk : 2 ≤ k)

include hF hk in
theorem lift_mul (hP : Placed K₀ f Φ) {u v : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f)
    (hv : v ∈ unip K₀ 2 f) : lift hP (u * v) = lift hP u * lift hP v := by
  have h1 := lift_spec hP (Subgroup.mul_mem _ hu hv)
  refine proj_injOn_unip hF hk h1.1
    (Subgroup.mul_mem _ (lift_spec hP hu).1 (lift_spec hP hv).1) ?_
  rw [h1.2, map_mul, map_mul, (lift_spec hP hu).2, (lift_spec hP hv).2]

include hF hk in
theorem lift_one (hP : Placed K₀ f Φ) : lift hP 1 = 1 := by
  have h1 := lift_spec hP (Subgroup.one_mem (unip K₀ 2 f))
  exact proj_injOn_unip hF hk h1.1 (Subgroup.one_mem _) (by rw [h1.2, map_one, map_one])

/-- `ρ(u)₀₁`. -/
def cA (hP : Placed K₀ f Φ) (u : SUJ K₀ 2 f) : K := mx (lift hP u) 0 1

/-- `ρ(u)₀₂`. -/
def cB (hP : Placed K₀ f Φ) (u : SUJ K₀ 2 f) : K := mx (lift hP u) 0 2

include hF hk in
theorem cA_mul (hP : Placed K₀ f Φ) {u v : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f)
    (hv : v ∈ unip K₀ 2 f) : cA hP (u * v) = cA hP u + cA hP v := by
  rw [cA, lift_mul hF hk hP hu hv, unip_mul_01 hF (lift_spec hP hu).1 (lift_spec hP hv).1]; rfl

include hF hk in
theorem cB_mul (hP : Placed K₀ f Φ) {u v : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f)
    (hv : v ∈ unip K₀ 2 f) : cB hP (u * v) = cB hP u + cB hP v + cA hP u * σ (cA hP v) := by
  rw [cB, lift_mul hF hk hP hu hv, unip_mul_02 hF (lift_spec hP hu).1 (lift_spec hP hv).1]; rfl

include hF hk hF₀ in
theorem cA_eq_zero (hP : Placed K₀ f Φ) {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f)
    (h0 : mx u 0 1 = 0) : cA hP u = 0 := by
  have hu2 : u ^ 2 = 1 := (sq_eq_one_of_mem_unip_iff hF₀ hu).2 h0
  have : lift hP u ^ 2 = 1 := by
    rw [pow_two, ← lift_mul hF hk hP hu hu, ← pow_two, hu2, lift_one hF hk hP]
  exact (sq_eq_one_of_mem_unip_iff hF (lift_spec hP hu).1).1 this

include hF hk hF₀ in
theorem eq_zero_of_cA (hf : 2 ≤ f) (hP : Placed K₀ f Φ) {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f)
    (h0 : cA hP u = 0) : mx u 0 1 = 0 := by
  have hl : lift hP u ^ 2 = 1 := (sq_eq_one_of_mem_unip_iff hF (lift_spec hP hu).1).2 h0
  have hz : u ^ 2 ∈ unip K₀ 2 f ⊓ Subgroup.center (SUJ K₀ 2 f) := by
    refine Subgroup.mem_inf.2 ⟨(unip K₀ 2 f).pow_mem hu 2, ?_⟩
    rw [← hP.hker, MonoidHom.mem_ker, map_pow, ← (lift_spec hP hu).2, ← map_pow, hl, map_one]
  rw [unip_inf_center hF₀ (two_pow_ne_two hf), Subgroup.mem_bot] at hz
  exact (sq_eq_one_of_mem_unip_iff hF₀ hu).1 hz

/-! ### `α`: the `(0,1)` coordinate as a function of `u₀₁` -/

include hF₀ in
theorem exists_tr_one : ∃ ω : K₀, ω + σ₀ ω = 1 :=
  exists_add_unitaryInvolution_eq hF₀ (map_one _)

/-- A trace-one element `ω + σ₀ω = 1`. -/
def omg0 : K₀ := (exists_tr_one hF₀).choose

theorem uA_cond (a : K₀) :
    omg0 hF₀ * (σ₀ a * a) + σ₀ (omg0 hF₀ * (σ₀ a * a)) + σ₀ a * a = 0 := by
  have hω := (exists_tr_one hF₀).choose_spec
  have h2 : (2 : K₀) = 0 := CharTwo.two_eq_zero
  rw [map_mul, map_mul, σσ a hF₀]
  rw [omg0]
  linear_combination (σ₀ a * a) * hω + (σ₀ a * a) * h2

/-- `u₀(a, ω·N₀(a)) ∈ Q₀`. -/
def uA (a : K₀) : SUJ K₀ 2 f := uElt hF₀ (uA_cond hF₀ a)

theorem uA_mem (a : K₀) : uA hF₀ a ∈ unip K₀ 2 f := uElt_mem_unip hF₀ _

@[simp] theorem uA_01 (a : K₀) : mx (uA hF₀ a) 0 1 = a := by simp [uA, uMat]

/-- `α(a) = ρ(u₀(a, ·))₀₁`. -/
def α (hP : Placed K₀ f Φ) (a : K₀) : K := cA hP (uA hF₀ a)

include hF hk in
theorem cA_eq_α (hP : Placed K₀ f Φ) {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f) :
    cA hP u = α hF₀ hP (mx u 0 1) := by
  have hm := Subgroup.mul_mem _ hu (uA_mem hF₀ (mx u 0 1))
  have h0 : mx (u * uA hF₀ (mx u 0 1)) 0 1 = 0 := by
    rw [unip_mul_01 hF₀ hu (uA_mem hF₀ _), uA_01]; exact CharTwo.add_self_eq_zero _
  have := cA_eq_zero hF hF₀ hk hP hm h0
  rw [cA_mul hF hk hP hu (uA_mem hF₀ _)] at this
  exact add_eq_zero_iff_eq'.1 this

include hF hk in
theorem α_add (hP : Placed K₀ f Φ) (a b : K₀) :
    α hF₀ hP (a + b) = α hF₀ hP a + α hF₀ hP b := by
  have hm := Subgroup.mul_mem _ (uA_mem hF₀ a) (uA_mem hF₀ b)
  have := cA_eq_α hF hF₀ hk hP hm
  rw [unip_mul_01 hF₀ (uA_mem hF₀ a) (uA_mem hF₀ b), uA_01, uA_01,
    cA_mul hF hk hP (uA_mem hF₀ a) (uA_mem hF₀ b)] at this
  exact this.symm

include hF hk in
theorem α_one_ne (hf : 2 ≤ f) (hP : Placed K₀ f Φ) : α hF₀ hP 1 ≠ 0 := by
  intro h
  have := eq_zero_of_cA hF hF₀ hk hf hP (uA_mem hF₀ 1) h
  rw [uA_01] at this
  exact one_ne_zero this

include hF hk in
/-- `B(u²) = N(α(u₀₁))` (G0.5). -/
theorem cB_sq (hP : Placed K₀ f Φ) {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f) :
    cB hP (u * u) = α hF₀ hP (mx u 0 1) * σ (α hF₀ hP (mx u 0 1)) := by
  rw [cB_mul hF hk hP hu hu, ← cA_eq_α hF hF₀ hk hP hu, CharTwo.add_self_eq_zero, zero_add]

/-! ### The torus -/

include hF hk in
theorem exists_torus_lift (hP : Placed K₀ f Φ) (l : K₀ˣ) :
    ∃ μ : Kˣ, ∀ u ∈ unip K₀ 2 f, lift hP (diagElt hF₀ l * u * (diagElt hF₀ l)⁻¹) =
      diagElt hF μ * lift hP u * (diagElt hF μ)⁻¹ := by
  obtain ⟨y, hy, hye⟩ := Subgroup.mem_map.1 (hP.htorus _ (diagElt_mem_torus hF₀ l))
  refine ⟨Units.mk0 _ (torus_00_ne hy), fun u hu => ?_⟩
  rw [← eq_diagElt_of_mem_torus hF hy]
  have hD : diagElt hF₀ l ∈ borel K₀ 2 f := torus_le_borel (diagElt_mem_torus hF₀ l)
  have hc := conj_mem_unip_of_borel hD hu
  refine proj_injOn_unip hF hk (lift_spec hP hc).1
    (conj_mem_unip_of_borel (torus_le_borel hy) (lift_spec hP hu).1) ?_
  rw [(lift_spec hP hc).2, map_mul, map_mul, map_inv, map_mul, map_mul, map_inv,
    (lift_spec hP hu).2, hye]

include hF hk in
theorem exists_torus_coord (hP : Placed K₀ f Φ) (l : K₀ˣ) :
    ∃ μ : Kˣ, ∀ u ∈ unip K₀ 2 f,
      cA hP (diagElt hF₀ l * u * (diagElt hF₀ l)⁻¹) = μ * μ / σ μ * cA hP u ∧
      cB hP (diagElt hF₀ l * u * (diagElt hF₀ l)⁻¹) = μ * σ μ * cB hP u := by
  obtain ⟨μ, hμ⟩ := exists_torus_lift hF hF₀ hk hP l
  exact ⟨μ, fun u hu => ⟨by rw [cA, hμ u hu, conjD_01]; rfl, by rw [cB, hμ u hu, conjD_02]; rfl⟩⟩

include hF hk in
/-- `α(λ²/σ₀λ · a) = m · α(a)`. -/
theorem α_torus (hP : Placed K₀ f Φ) (l : K₀ˣ) :
    ∃ m : K, ∀ a, α hF₀ hP (l * l / σ₀ l * a) = m * α hF₀ hP a := by
  obtain ⟨μ, hμ⟩ := exists_torus_coord hF hF₀ hk hP l
  refine ⟨μ * μ / σ μ, fun a => ?_⟩
  have hc := conj_mem_unip_of_borel (torus_le_borel (diagElt_mem_torus hF₀ l)) (uA_mem hF₀ a)
  show _ = _ * cA hP (uA hF₀ a)
  rw [← (hμ _ (uA_mem hF₀ a)).1, cA_eq_α hF hF₀ hk hP hc, conjD_01, uA_01]

end CDCompact.HartleyCover
