/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.ClassicalGroups.Unitary.Generation
import CFSG.ClassicalGroups.Unitary.Action

/-!
# The transitive-overgroup lemma (TOL) for `SU₃`

Setting: a field `K` with an involution `σ`, the identity hermitian form `herm σ` on `K³`, the
group `SUid σ 3` (AxiomMath/CFSG, vendored) acting on the isotropic points `isoPts σ 3`.
Fix a hyperbolic frame `(a, e, b)` (`Frame`). For `g` fixing the point `⟨a⟩` write
`g a = λ a`, `μ = herm(e, g e)`; then `μ = σλ/λ` (determinant). The unipotent radical `Q` of
the stabilizer consists of the `g` with `g a = a`, `g e = e + x a` (`IsQ g x`), and its centre
is the transvection group at `a` (`g a = a`, `g e = e`).

**TOL** (`eq_or_top_of_le`). Let `X ≤ H ≤ SU₃`, `X` transitive on the isotropic points, and
`u₀ ∈ X` with `IsQ u₀ x₀`, `x₀ ≠ 0`.
* If `H` contains a nontrivial transvection at `a` then (transitivity, and the trace-zero group
  is cyclic, e.g. `q` prime) `H` contains every transvection, so `H = SU₃` (`T_eq_top`).
* Otherwise the elements of `H` fixing `a` and `e` are trivial, `H_⟨a⟩ ∩ Q` is abelian with
  `x`-values on the line `x₀ · Fix σ`, and `λ²/σλ ∈ Fix σ` on `H_⟨a⟩`; so
  `|H| ≤ |Ω| · N₁ · N₂` with `N₁ = #{x | σx·x₀ = σx₀·x}`, `N₂ = #{λ ≠ 0 | λ²/σλ ∈ Fix σ}`.
So if `|X| ≥ |Ω| · N₁ · N₂` then `H = X` or `H = ⊤`.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix

namespace CDCompact.U3OddConcrete

variable {K : Type} [Field K] {σ : K ≃+* K}

/-- A hyperbolic frame `(a, e, b)` of `K³` for `herm σ`: `a, b` isotropic, `herm(a,b) = 1`,
`e ⊥ a, b`, `herm(e,e) = 1`, with the coordinate expansion and an invertible frame matrix. -/
structure Frame (σ : K ≃+* K) where
  a : Fin 3 → K
  e : Fin 3 → K
  b : Fin 3 → K
  haa : herm σ a a = 0
  hbb : herm σ b b = 0
  hab : herm σ a b = 1
  hba : herm σ b a = 1
  hee : herm σ e e = 1
  hae : herm σ a e = 0
  hea : herm σ e a = 0
  hbe : herm σ b e = 0
  heb : herm σ e b = 0
  expand : ∀ v, v = herm σ b v • a + herm σ e v • e + herm σ a v • b
  hdet : (Matrix.of fun i j => ![a, e, b] j i).det ≠ 0

namespace Frame

variable (F : Frame σ)

theorem a_ne_zero : F.a ≠ 0 := by
  intro h; have := F.hab; rw [h, herm_zero_left] at this; exact zero_ne_one this

/-- `g` lies in the unipotent radical at `a` with parameter `x`. -/
def IsQ (g : SUid σ 3) (x : K) : Prop := g • F.a = F.a ∧ g • F.e = F.e + x • F.a

/-- The determinant of a matrix that is triangular in the frame. -/
theorem det_eq_of_frame {A : Matrix (Fin 3) (Fin 3) K} {l α μ β γ δ : K}
    (ha : A *ᵥ F.a = l • F.a) (he : A *ᵥ F.e = α • F.a + μ • F.e)
    (hb : A *ᵥ F.b = β • F.a + γ • F.e + δ • F.b) : A.det = l * μ * δ := by
  set P : Matrix (Fin 3) (Fin 3) K := Matrix.of fun i j => ![F.a, F.e, F.b] j i with hP
  set T : Matrix (Fin 3) (Fin 3) K := !![l, α, β; 0, μ, γ; 0, 0, δ] with hT
  have hAP : A * P = P * T := by
    ext i j
    have h1 := congrFun ha i
    have h2 := congrFun he i
    have h3 := congrFun hb i
    simp only [mulVec, dotProduct, Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul] at h1 h2 h3
    fin_cases j
    · simp [hP, hT, Matrix.mul_apply, Fin.sum_univ_three]; linear_combination h1
    · simp [hP, hT, Matrix.mul_apply, Fin.sum_univ_three]; linear_combination h2
    · simp [hP, hT, Matrix.mul_apply, Fin.sum_univ_three]; linear_combination h3
  have := congrArg Matrix.det hAP
  rw [det_mul, det_mul, mul_comm] at this
  have hTd : T.det = l * μ * δ := by simp [hT, Matrix.det_fin_three]
  rw [← hTd]
  exact mul_left_cancel₀ F.hdet this

variable {F}

theorem smul_def' (g : SUid σ 3) (v : Fin 3 → K) :
    g • v = ((g : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *ᵥ v := rfl

theorem det_one (g : SUid σ 3) : ((g : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K).det = 1 :=
  ((mem_SUid_iff σ).mp g.2).1

section Stab

variable {g : SUid σ 3} {l : K} (hl : g • F.a = l • F.a)
include hl

theorem l_ne_zero : l ≠ 0 := by
  rintro rfl
  rw [zero_smul] at hl
  exact F.a_ne_zero ((smul_eq_zero_iff_eq g).mp hl)

theorem herm_a_ge : herm σ F.a (g • F.e) = 0 := by
  have h := herm_smul_smul σ g F.a F.e
  rw [hl, herm_smul_left, F.hae] at h
  exact (mul_eq_zero.mp h).resolve_left ((map_ne_zero σ).mpr (l_ne_zero hl))

theorem herm_a_gb : σ l * herm σ F.a (g • F.b) = 1 := by
  have h := herm_smul_smul σ g F.a F.b
  rwa [hl, herm_smul_left, F.hab] at h

theorem ge_eq : g • F.e = herm σ F.b (g • F.e) • F.a + herm σ F.e (g • F.e) • F.e := by
  conv_lhs => rw [F.expand (g • F.e)]
  rw [herm_a_ge hl, zero_smul, add_zero]

theorem det_rel : l * herm σ F.e (g • F.e) * herm σ F.a (g • F.b) = 1 := by
  rw [← det_one g]
  symm
  exact F.det_eq_of_frame hl (ge_eq hl) (F.expand (g • F.b))

/-- `μ = σλ/λ`. -/
theorem mu_eq : herm σ F.e (g • F.e) = σ l / l := by
  have h1 := herm_a_gb hl
  have h2 := det_rel hl
  have hl0 := l_ne_zero hl
  field_simp
  linear_combination σ l * h2 - l * herm σ F.e (g • F.e) * h1

end Stab

theorem isQ_of_fix {g : SUid σ 3} (hga : g • F.a = F.a) : F.IsQ g (herm σ F.b (g • F.e)) := by
  have hl : g • F.a = (1 : K) • F.a := by rw [one_smul, hga]
  refine ⟨hga, ?_⟩
  have h := ge_eq hl
  rw [mu_eq hl, map_one, div_one, one_smul] at h
  exact h.trans (add_comm _ _)

theorem gb_of_isQ {g : SUid σ 3} {x : K} (hg : F.IsQ g x) :
    g • F.b = herm σ F.b (g • F.b) • F.a + (-σ x) • F.e + F.b := by
  have hl : g • F.a = (1 : K) • F.a := by rw [one_smul, hg.1]
  have hδ : herm σ F.a (g • F.b) = 1 := by simpa using herm_a_gb hl
  have hγ : herm σ F.e (g • F.b) = -σ x := by
    have h := herm_smul_smul σ g F.e F.b
    rw [hg.2, F.heb, herm_add_left, herm_smul_left, hδ] at h
    linear_combination h
  conv_lhs => rw [F.expand (g • F.b)]
  rw [hγ, hδ, one_smul]

theorem isQ_mul {u v : SUid σ 3} {x y : K} (hu : F.IsQ u x) (hv : F.IsQ v y) :
    F.IsQ (u * v) (x + y) := by
  refine ⟨by rw [mul_smul, hv.1, hu.1], ?_⟩
  rw [mul_smul, hv.2, smul_add, hu.2, smul_comm u y F.a, hu.1, add_smul]
  abel

/-- Commuting elements of `Q` have `𝔽_q`-proportional parameters. -/
theorem rel_of_comm {u v : SUid σ 3} {x y : K} (hu : F.IsQ u x) (hv : F.IsQ v y)
    (h : u * v = v * u) : σ y * x = σ x * y := by
  have h1 := congrArg (fun g : SUid σ 3 => herm σ F.b (g • F.b)) h
  simp only [mul_smul] at h1
  rw [gb_of_isQ hv, gb_of_isQ hu] at h1
  simp only [smul_add, smul_comm u _ F.a, smul_comm u _ F.e, smul_comm v _ F.a,
    smul_comm v _ F.e, hu.1, hu.2, hv.1, hv.2] at h1
  rw [gb_of_isQ hu, gb_of_isQ hv] at h1
  simp only [herm_add_right, herm_smul_right, F.hba, F.hbe, F.hbb] at h1
  linear_combination -h1

/-- An element fixing `a` and `e` is a transvection at `a`. -/
theorem smul_of_fix {h : SUid σ 3} (ha : h • F.a = F.a) (he : h • F.e = F.e) (v : Fin 3 → K) :
    h • v = v + (herm σ F.b (h • F.b) * herm σ F.a v) • F.a := by
  have hQ : F.IsQ h 0 := ⟨ha, by rw [zero_smul, add_zero, he]⟩
  have hb := gb_of_isQ hQ
  rw [map_zero, neg_zero, zero_smul, add_zero] at hb
  set β := herm σ F.b v
  set γ := herm σ F.e v
  set δ := herm σ F.a v
  have hv : v = β • F.a + γ • F.e + δ • F.b := F.expand v
  set c := herm σ F.b (h • F.b)
  calc h • v = h • (β • F.a + γ • F.e + δ • F.b) := congrArg _ hv
    _ = β • F.a + γ • F.e + δ • (c • F.a + F.b) := by
      rw [smul_add, smul_add, smul_comm h β F.a, smul_comm h γ F.e, smul_comm h δ F.b, ha, he, hb]
    _ = (β • F.a + γ • F.e + δ • F.b) + (c * δ) • F.a := by module
    _ = v + (c * δ) • F.a := by rw [← hv]

theorem trace_zero_of_fix {h : SUid σ 3} (ha : h • F.a = F.a) (he : h • F.e = F.e)
    (hσ : ∀ c, σ (σ c) = c) : herm σ F.b (h • F.b) + σ (herm σ F.b (h • F.b)) = 0 := by
  have h1 := herm_smul_smul σ h F.b F.b
  rw [smul_of_fix ha he F.b] at h1
  simp only [herm_add_left, herm_add_right, herm_smul_left, herm_smul_right, F.hab, F.hba,
    F.haa, F.hbb, map_mul, map_one] at h1
  have := herm_conj σ hσ F.a F.b
  linear_combination h1

section NT

variable {H : Subgroup (SUid σ 3)}
  (NT : ∀ h ∈ H, h • F.a = F.a → h • F.e = F.e → h = 1)
include NT

theorem eq_of_isQ {u v : SUid σ 3} {x : K} (hu : u ∈ H) (hv : v ∈ H) (hux : F.IsQ u x)
    (hvx : F.IsQ v x) : u = v := by
  have hw := NT (v⁻¹ * u) (H.mul_mem (H.inv_mem hv) hu)
    (by rw [mul_smul, hux.1, inv_smul_eq_iff, hvx.1])
    (by rw [mul_smul, hux.2, inv_smul_eq_iff, hvx.2])
  rw [inv_mul_eq_one] at hw
  exact hw.symm

theorem comm_of_isQ {u v : SUid σ 3} {x y : K} (hu : u ∈ H) (hv : v ∈ H) (hux : F.IsQ u x)
    (hvy : F.IsQ v y) : u * v = v * u :=
  eq_of_isQ NT (H.mul_mem hu hv) (H.mul_mem hv hu) (isQ_mul hux hvy)
    (by rw [add_comm]; exact isQ_mul hvy hux)

end NT

/-- Conjugating `Q` by an element of the stabilizer of `⟨a⟩` scales the parameter by `λ/μ`. -/
theorem isQ_conj {g u : SUid σ 3} {l x : K} (hl : g • F.a = l • F.a) (hu : F.IsQ u x) :
    F.IsQ (g * u * g⁻¹) (l * x / herm σ F.e (g • F.e)) := by
  have hl0 := l_ne_zero hl
  have hμ0 : herm σ F.e (g • F.e) ≠ 0 := by
    rw [mu_eq hl]; exact div_ne_zero ((map_ne_zero σ).mpr hl0) hl0
  set μ := herm σ F.e (g • F.e)
  set α := herm σ F.b (g • F.e)
  have hge : g • F.e = α • F.a + μ • F.e := ge_eq hl
  have hginv : g⁻¹ • F.a = l⁻¹ • F.a := by
    rw [inv_smul_eq_iff, smul_comm g l⁻¹ F.a, hl, smul_smul, inv_mul_cancel₀ hl0, one_smul]
  have hwa : (g * u * g⁻¹) • F.a = F.a := by
    rw [mul_smul, mul_smul, hginv, smul_comm u l⁻¹ F.a, hu.1, smul_comm g l⁻¹ F.a, hl, smul_smul,
      inv_mul_cancel₀ hl0, one_smul]
  refine ⟨hwa, ?_⟩
  have key : (g * u * g⁻¹) • (g • F.e) = g • F.e + (x * l) • F.a := by
    rw [mul_smul, mul_smul, inv_smul_smul, hu.2, smul_add, smul_comm g x F.a, hl, smul_smul]
  rw [hge, smul_add, smul_comm (g * u * g⁻¹) α F.a, smul_comm (g * u * g⁻¹) μ F.e, hwa] at key
  have key2 : μ • ((g * u * g⁻¹) • F.e) = μ • (F.e + (l * x / μ) • F.a) := by
    rw [smul_add, smul_smul, mul_div_cancel₀ _ hμ0, mul_comm l x]
    have := congrArg (fun v => v - α • F.a) key
    simp only [add_sub_cancel_left] at this
    rw [this]; abel
  exact smul_right_injective _ hμ0 key2

/-! ### The point `⟨a⟩` and its stabilizer -/

/-- The isotropic point `⟨a⟩`. -/
noncomputable def ptA (F : Frame σ) : isoPts σ 3 := pt F.a F.a_ne_zero F.haa

theorem exists_of_stab {g : SUid σ 3} (hg : g • F.ptA = F.ptA) : ∃ l : K, g • F.a = l • F.a := by
  rw [ptA, smul_pt, pt_eq_pt_iff] at hg
  obtain ⟨c, hc⟩ := hg
  exact ⟨c, hc.symm⟩

theorem stab_of_smul {g : SUid σ 3} {l : K} (hl : g • F.a = l • F.a) : g • F.ptA = F.ptA := by
  rw [ptA, smul_pt]
  exact pt_eq_pt_of_smul _ _ _ _ l hl

/-- `λ(g) = herm(b, g a)`, the eigenvalue of `g` on `a`. -/
noncomputable def lam (F : Frame σ) (g : SUid σ 3) : K := herm σ F.b (g • F.a)

theorem smul_a_eq {g : SUid σ 3} (hg : g • F.ptA = F.ptA) : g • F.a = F.lam g • F.a := by
  obtain ⟨l, hl⟩ := exists_of_stab hg
  rw [lam, hl, herm_smul_right, F.hba, mul_one]

theorem lam_ne_zero {g : SUid σ 3} (hg : g • F.ptA = F.ptA) : F.lam g ≠ 0 :=
  l_ne_zero (smul_a_eq hg)

/-- `λ` as a homomorphism on a stabilizer. -/
noncomputable def lamHom (F : Frame σ) (H : Subgroup (SUid σ 3)) :
    MulAction.stabilizer H F.ptA →* Kˣ where
  toFun g := Units.mk0 (F.lam (g : H)) (lam_ne_zero (g := ((g : H) : SUid σ 3)) g.2)
  map_one' := by ext; simp [lam, F.hba]
  map_mul' g h := by
    ext
    have hg := smul_a_eq (g := ((g : H) : SUid σ 3)) g.2
    have hh := smul_a_eq (g := ((h : H) : SUid σ 3)) h.2
    set lg := F.lam ((g : H) : SUid σ 3)
    set lh := F.lam ((h : H) : SUid σ 3)
    change herm σ F.b ((((g : H) : SUid σ 3) * ((h : H) : SUid σ 3)) • F.a) = lg * lh
    rw [mul_smul, hh, smul_comm ((g : H) : SUid σ 3) lh F.a, hg, smul_smul, herm_smul_right,
      F.hba, mul_one, mul_comm]

variable [Finite K]

instance : Finite (SUid σ 3) := inferInstance

/-- **Counting the stabilizer** of `⟨a⟩` in a subgroup without nontrivial transvections at `a`
that contains `u₀ ∈ Q`, `x₀ ≠ 0`. -/
theorem card_stab_le (H : Subgroup (SUid σ 3))
    (NT : ∀ h ∈ H, h • F.a = F.a → h • F.e = F.e → h = 1) {u₀ : SUid σ 3} {x₀ : K}
    (hu₀ : u₀ ∈ H) (hx₀ : x₀ ≠ 0) (hQ : F.IsQ u₀ x₀) :
    Nat.card (MulAction.stabilizer H F.ptA) ≤
      Nat.card {x : K // σ x * x₀ = σ x₀ * x} *
        Nat.card {l : Kˣ // σ ((l : K) ^ 2 / σ l) = (l : K) ^ 2 / σ l} := by
  classical
  set S := MulAction.stabilizer H F.ptA
  set φ := lamHom F H
  have hcard : Nat.card S = Nat.card φ.ker * Nat.card φ.range := by
    rw [← Nat.card_congr (QuotientGroup.quotientKerEquivRange φ).toEquiv, mul_comm]
    exact (Subgroup.card_eq_card_quotient_mul_card_subgroup φ.ker)
  have hN : σ x₀ * x₀ ≠ 0 := mul_ne_zero ((map_ne_zero σ).mpr hx₀) hx₀
  rw [hcard]
  apply Nat.mul_le_mul
  · -- the kernel embeds into the line `x₀ · Fix σ`
    have hker : ∀ g : φ.ker, ((g : S) : SUid σ 3) • F.a = F.a := by
      intro g
      have h1 : φ (g : S) = 1 := g.2
      have h2 := smul_a_eq (g := (((g : S) : H) : SUid σ 3)) (g : S).2
      have h3 : F.lam (((g : S) : H) : SUid σ 3) = 1 := by
        have := congrArg Units.val h1; simpa [φ, lamHom] using this
      rw [h2, h3, one_smul]
    let f : φ.ker → {x : K // σ x * x₀ = σ x₀ * x} := fun g =>
      ⟨herm σ F.b (((g : S) : SUid σ 3) • F.e), by
        have hq := isQ_of_fix (hker g)
        have hc := comm_of_isQ NT (((g : S) : H)).2 hu₀ hq hQ
        exact (rel_of_comm hq hQ hc).symm⟩
    refine Nat.card_le_card_of_injective f fun g h hgh => ?_
    have hgh' : herm σ F.b (((g : S) : SUid σ 3) • F.e) =
        herm σ F.b (((h : S) : SUid σ 3) • F.e) := congrArg Subtype.val hgh
    have := eq_of_isQ NT (((g : S) : H)).2 (((h : S) : H)).2 (isQ_of_fix (hker g))
      (by rw [hgh']; exact isQ_of_fix (hker h))
    exact Subtype.ext (Subtype.ext (Subtype.ext this))
  · -- the image of `λ` satisfies `λ²/σλ ∈ Fix σ`
    let f : φ.range → {l : Kˣ // σ ((l : K) ^ 2 / σ l) = (l : K) ^ 2 / σ l} := fun r =>
      ⟨r, by
        obtain ⟨g, hg⟩ := r.2
        set gg : SUid σ 3 := ((g : H) : SUid σ 3)
        have hl := smul_a_eq (g := gg) g.2
        have hr : (r : Kˣ) = φ g := hg.symm
        have hrv : ((r : Kˣ) : K) = F.lam gg := by rw [hr]; rfl
        rw [hrv]
        set l := F.lam gg
        have hl0 := lam_ne_zero (g := gg) g.2
        have hw := isQ_conj hl hQ
        rw [mu_eq hl] at hw
        have hwH : gg * u₀ * gg⁻¹ ∈ H :=
          H.mul_mem (H.mul_mem (g : H).2 hu₀) (H.inv_mem (g : H).2)
        have hc := rel_of_comm hw hQ (comm_of_isQ NT hwH hu₀ hw hQ)
        have hσl : σ l ≠ 0 := (map_ne_zero σ).mpr hl0
        have hx : l * x₀ / (σ l / l) = l ^ 2 / σ l * x₀ := by field_simp
        rw [hx, map_mul] at hc
        have := mul_right_cancel₀ hN (by linear_combination -hc :
          σ (l ^ 2 / σ l) * (σ x₀ * x₀) = l ^ 2 / σ l * (σ x₀ * x₀))
        exact this⟩
    refine Nat.card_le_card_of_injective f fun r s hrs => ?_
    have h' : ((r : Kˣ) : K) = ((s : Kˣ) : K) := congrArg (fun z => ((z.1 : Kˣ) : K)) hrs
    exact Subtype.ext (Units.ext h')

end Frame

end CDCompact.U3OddConcrete
