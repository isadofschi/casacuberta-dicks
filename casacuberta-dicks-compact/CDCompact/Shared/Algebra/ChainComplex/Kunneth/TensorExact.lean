/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.Tensor
import TauCeti.LinearAlgebra.FreeModule.PID

/-!
# Exactness of tensor products

* `exists_homotopy`: an exact chain-level complex `B` with `S 0 = ∅` has a contracting homotopy
  `h n : B_n → B_{n+1}` (`d ∘ h + h ∘ d = id`). Cycles are free (submodules of free ℤ-modules,
  TauCeti `Submodule.free_of_isPrincipalIdealRing`), so `d` onto the cycles has a section `s`.
  Then `h = s ∘ (id − s ∘ d)`. No finiteness is needed.
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

namespace CDCompact.Smith.PermComplex.Tensor

/-! ### Contracting homotopies of exact complexes (raw form) -/

section Raw

variable {S : ℕ → Type} {d : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)}

/-- The cycles at `S (n + 1)`. -/
noncomputable abbrev Zr (d : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)) (n : ℕ) :
    Submodule ℤ (S (n + 1) →₀ ℤ) := LinearMap.ker (d n)

/-- **Sections of `d` onto the cycles**, from exactness (raw complexes). -/
lemma exists_section_raw (dd : ∀ n x, d n (d (n + 1) x) = 0)
    (hex : ∀ m, ExactAt (C := fun n => S n →₀ ℤ) d (fun _ => ⊤) m) (n : ℕ) :
    ∃ s : Zr d n →ₗ[ℤ] (S (n + 2) →₀ ℤ), ∀ y, d (n + 1) (s y) = y := by
  let f : (S (n + 2) →₀ ℤ) →ₗ[ℤ] Zr d n :=
    (d (n + 1)).codRestrict (Zr d n) fun w => LinearMap.mem_ker.mpr (dd n w)
  have hf : Function.Surjective f := fun y => by
    obtain ⟨w, -, hw⟩ := hex n y.1 Submodule.mem_top (LinearMap.mem_ker.mp y.2)
    exact ⟨w, Subtype.ext hw⟩
  have : Module.Free ℤ (Zr d n) := Submodule.free_of_isPrincipalIdealRing _
  obtain ⟨s, hs⟩ := Module.projective_lifting_property f LinearMap.id hf
  exact ⟨s, fun y => congrArg Subtype.val (LinearMap.congr_fun hs y)⟩

/-- **Contracting homotopy** of an exact complex with `S 0 = ∅` (raw complexes). -/
theorem exists_homotopy_raw (dd : ∀ n x, d n (d (n + 1) x) = 0) (h0 : IsEmpty (S 0))
    (hex : ∀ m, ExactAt (C := fun n => S n →₀ ℤ) d (fun _ => ⊤) m) :
    ∃ h : ∀ n, (S n →₀ ℤ) →ₗ[ℤ] (S (n + 1) →₀ ℤ),
      ∀ n (x : S (n + 1) →₀ ℤ), d (n + 1) (h (n + 1) x) + h n (d n x) = x := by
  choose s hs using exists_section_raw dd hex
  have hz0 : ∀ x : S 1 →₀ ℤ, d 0 x = 0 := fun x =>
    Finsupp.ext fun a => (h0.false a).elim
  let p : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] Zr d n := fun n => match n with
    | 0 => LinearMap.codRestrict (Zr d 0) LinearMap.id fun x => LinearMap.mem_ker.mpr (hz0 x)
    | m + 1 => LinearMap.codRestrict (Zr d (m + 1))
        (LinearMap.id - (s m).comp ((d (m + 1)).codRestrict (Zr d m)
          fun w => LinearMap.mem_ker.mpr (dd m w)))
        fun x => by
          rw [LinearMap.mem_ker, LinearMap.sub_apply, map_sub, LinearMap.id_apply,
            LinearMap.comp_apply, hs]
          simp
  let h : ∀ n, (S n →₀ ℤ) →ₗ[ℤ] (S (n + 1) →₀ ℤ) := fun n => match n with
    | 0 => 0
    | m + 1 => (s m).comp (p m)
  refine ⟨h, fun n x => ?_⟩
  rcases n with _ | m
  · show d 1 (s 0 (p 0 x)) + 0 = x
    rw [hs, add_zero]
    rfl
  · show d (m + 2) (s (m + 1) (p (m + 1) x)) + s m (p m (d (m + 1) x)) = x
    rw [hs]
    have hp : (p m (d (m + 1) x) : S (m + 1) →₀ ℤ) = d (m + 1) x := by
      rcases m with _ | k
      · rfl
      · show d (k + 2) x - s k ⟨d (k + 1) (d (k + 2) x), _⟩ = d (k + 2) x
        have : (⟨d (k + 1) (d (k + 2) x), LinearMap.mem_ker.mpr (dd k _)⟩ : Zr d k) = 0 :=
          Subtype.ext (dd (k + 1) x)
        rw [this, map_zero, sub_zero]
    have hpe : p m (d (m + 1) x) = ⟨d (m + 1) x, LinearMap.mem_ker.mpr (dd m x)⟩ :=
      Subtype.ext hp
    rw [hpe]
    show (x - s m ⟨d (m + 1) x, _⟩) + s m ⟨d (m + 1) x, _⟩ = x
    rw [sub_add_cancel]

end Raw

variable {G : Type} [Group G] {B : PermComplex.{0} G ℤ}

/-- **Contracting homotopy** of an exact chain-level complex with `S 0 = ∅`. -/
theorem exists_homotopy (h0 : IsEmpty (B.S 0))
    (hex : ∀ m, ExactAt (C := fun n => B.S n →₀ ℤ) B.d (fun _ => ⊤) m) :
    ∃ h : ∀ n, (B.S n →₀ ℤ) →ₗ[ℤ] (B.S (n + 1) →₀ ℤ),
      ∀ n (x : B.S (n + 1) →₀ ℤ), B.d (n + 1) (h (n + 1) x) + h n (B.d n x) = x :=
  exists_homotopy_raw B.dd h0 hex

/-! ### The homotopy on the tensor product -/

section Hom

variable (A B : PermComplex.{0} G ℤ) (h : ∀ n, (B.S n →₀ ℤ) →ₗ[ℤ] (B.S (n + 1) →₀ ℤ))

/-- `HT (a ⊗ b) = (-1)^i a ⊗ h b`. -/
noncomputable def HT : (TT A B →₀ ℤ) →ₗ[ℤ] (TT A B →₀ ℤ) :=
  linearCombination ℤ fun c =>
    ((-1 : ℤ) ^ c.1.1) • tensL A B c.1.1 (c.1.2 + 1) (single c.2.1 1) (h (c.1.2 + 2) (single c.2.2 1))

lemma HT_tensL (i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ) :
    HT A B h (tensL A B i j x y) = ((-1 : ℤ) ^ i) • tensL A B i (j + 1) x (h (j + 2) y) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx', smul_add]
  | single a m =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy', smul_add]
    | single b n =>
      rw [tensL_single, HT, linearCombination_single]
      have ha : single a m = m • single a (1 : ℤ) := by rw [smul_single_one]
      have hb : single b n = n • single b (1 : ℤ) := by rw [smul_single_one]
      rw [ha, hb]
      simp only [map_smul, LinearMap.smul_apply, smul_smul]
      ring_nf

variable {A B h}

/-- The homotopy identity on a cell `a ⊗ b` of bidegree `(i, 0)`, given `d (h b) = b`. -/
lemma dT_HT_single_zero (i : ℕ) (a : A.S (i + 2)) (b : B.S (0 + 2)) (n : ℤ)
    (hid : B.d (0 + 2) (h (0 + 2) (single b 1)) = single b 1) :
    dT A B (HT A B h (tensL A B i 0 (single a n) (single b 1))) +
      HT A B h (dT A B (tensL A B i 0 (single a n) (single b 1))) =
        tensL A B i 0 (single a n) (single b 1) := by
  rw [HT_tensL, map_smul, dT_tensL, dT_tensL, map_add, map_smul]
  have key : tensL A B i 0 (single a n) (B.d (0 + 2) (h (0 + 2) (single b 1))) =
      tensL A B i 0 (single a n) (single b 1) := by rw [hid]
  rcases i with _ | i
  · simp only [H, V, map_zero, smul_zero, zero_add, add_zero, pow_zero, one_smul]
    exact key
  · simp only [H, V, HT_tensL, map_zero, smul_zero, add_zero]
    rw [key, pow_succ]
    rcases neg_one_pow_eq_or ℤ i with hi | hi <;> rw [hi] <;> module

/-- The homotopy identity on a cell `a ⊗ b` of bidegree `(i, j + 1)`, given
`d (h b) + h (d b) = b`. -/
lemma dT_HT_single_succ (i j : ℕ) (a : A.S (i + 2)) (b : B.S (j + 1 + 2)) (n : ℤ)
    (hb : B.d (j + 3) (h (j + 3) (single b 1)) + h (j + 2) (B.d (j + 2) (single b 1)) =
      single b 1) :
    dT A B (HT A B h (tensL A B i (j + 1) (single a n) (single b 1))) +
      HT A B h (dT A B (tensL A B i (j + 1) (single a n) (single b 1))) =
        tensL A B i (j + 1) (single a n) (single b 1) := by
  rw [HT_tensL, map_smul, dT_tensL, dT_tensL, map_add, map_smul]
  have hid : B.d (j + 3) (h (j + 3) (single b 1)) =
      single b 1 - h (j + 2) (B.d (j + 2) (single b 1)) := eq_sub_of_add_eq hb
  have key : tensL A B i (j + 1) (single a n) (B.d (j + 3) (h (j + 3) (single b 1))) =
      tensL A B i (j + 1) (single a n) (single b 1) -
        tensL A B i (j + 1) (single a n) (h (j + 2) (B.d (j + 2) (single b 1))) := by
    rw [hid, map_sub]
  rcases i with _ | i
  · simp only [H, V, HT_tensL, map_zero, zero_add, pow_zero, one_smul]
    rw [key]
    abel
  · simp only [H, V, HT_tensL]
    rw [key, pow_succ]
    rcases neg_one_pow_eq_or ℤ i with hi | hi <;> rw [hi] <;> module

/-- The homotopy identity, as a submodule of chains. -/
noncomputable def htpyOK (A B : PermComplex.{0} G ℤ) (h : ∀ n, (B.S n →₀ ℤ) →ₗ[ℤ] (B.S (n + 1) →₀ ℤ)) :
    Submodule ℤ (TT A B →₀ ℤ) :=
  LinearMap.ker (dT A B ∘ₗ HT A B h + HT A B h ∘ₗ dT A B - LinearMap.id)

lemma mem_htpyOK {z : TT A B →₀ ℤ} :
    z ∈ htpyOK A B h ↔ dT A B (HT A B h z) + HT A B h (dT A B z) = z := by
  simp [htpyOK, sub_eq_zero]


/-- **`dT ∘ HT + HT ∘ dT = id` on chains whose `B`-components lie in a family `PB`** with
`PB 1 = ∅`, closed under `d`, on which `h` is a homotopy. -/
theorem dT_HT_of_mem (PB : ∀ n, Set (B.S n)) (hPB1 : IsEmpty ↥(PB 1))
    (hPBcl : ∀ n, ∀ c ∈ PB (n + 1), B.d n (single c 1) ∈ supported ℤ ℤ (PB n))
    (hh : ∀ n (x : B.S (n + 1) →₀ ℤ), x ∈ supported ℤ ℤ (PB (n + 1)) →
      B.d (n + 1) (h (n + 1) x) + h n (B.d n x) = x)
    (z : TT A B →₀ ℤ) (hz : z ∈ supported ℤ ℤ {c : TT A B | c.2.2 ∈ PB (c.1.2 + 2)}) :
    dT A B (HT A B h z) + HT A B h (dT A B z) = z := by
  rw [← mem_htpyOK]
  have : supported ℤ ℤ {c : TT A B | c.2.2 ∈ PB (c.1.2 + 2)} ≤ htpyOK A B h := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨⟨⟨i, j⟩, a, b⟩, hb, rfl⟩
    change b ∈ PB (j + 2) at hb
    rw [SetLike.mem_coe, mem_htpyOK]
    beta_reduce
    have hc : single (⟨(i, j), a, b⟩ : TT A B) 1 = tensL A B i j (single a 1) (single b 1) := by
      rw [tensL_single, mul_one]
    rw [hc]
    rcases j with _ | j
    · refine dT_HT_single_zero i a b 1 ?_
      have := hh 1 (single b 1) (single_mem_supported ℤ 1 hb)
      have h0 : B.d 1 (single b 1) = 0 := by
        have hm := hPBcl 1 b hb
        rw [mem_supported] at hm
        ext t
        by_contra ht
        exact hPB1.false ⟨t, hm (Finsupp.mem_support_iff.mpr ht)⟩
      rwa [h0, map_zero, add_zero] at this
    · exact dT_HT_single_succ i j a b 1 (hh (j + 2) (single b 1) (single_mem_supported ℤ 1 hb))
  exact this hz

/-- **`dT ∘ HT + HT ∘ dT = id`.** -/
theorem dT_HT (hB1 : IsEmpty (B.S 1))
    (hh : ∀ n (x : B.S (n + 1) →₀ ℤ), B.d (n + 1) (h (n + 1) x) + h n (B.d n x) = x)
    (z : TT A B →₀ ℤ) : dT A B (HT A B h z) + HT A B h (dT A B z) = z :=
  dT_HT_of_mem (fun _ => Set.univ) ⟨fun c => hB1.false c.1⟩
    (fun n c _ => by rw [supported_univ]; exact Submodule.mem_top)
    (fun n x _ => hh n x) z (by
      rw [show {c : TT A B | c.2.2 ∈ (Set.univ : Set (B.S (c.1.2 + 2)))} = Set.univ from
        Set.eq_univ_of_forall fun _ => trivial, supported_univ]; exact Submodule.mem_top)

end Hom

/-! ### Exactness -/

variable (A : PermComplex.{0} G ℤ)

lemma HT_mem_Q (h : ∀ n, (B.S n →₀ ℤ) →ₗ[ℤ] (B.S (n + 1) →₀ ℤ)) (k : ℕ) (z : TT A B →₀ ℤ)
    (hz : z ∈ supported ℤ ℤ (Q A B k)) : HT A B h z ∈ supported ℤ ℤ (Q A B (k + 1)) := by
  have : supported ℤ ℤ (Q A B k) ≤ (supported ℤ ℤ (Q A B (k + 1))).comap (HT A B h) := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨⟨⟨i, j⟩, a, b⟩, hc, rfl⟩
    change i + j = k at hc
    show HT A B h (single (mk A B i j a b) 1) ∈ supported ℤ ℤ (Q A B (k + 1))
    rw [show single (mk A B i j a b) (1 : ℤ) = tensL A B i j (single a 1) (single b 1) by
      rw [tensL_single, mul_one], HT_tensL]
    refine Submodule.smul_mem _ _ ?_
    have := tensL_mem_Q A B i (j + 1) (single a 1) (h (j + 2) (single b 1))
    rwa [show i + (j + 1) = k + 1 by omega] at this
  exact this hz

/-- **Tensoring with an exact complex gives an exact complex** (`B` with `S 0 = S 1 = ∅`). -/
theorem tensorC_exact (hB0 : IsEmpty (B.S 0)) (hB1 : IsEmpty (B.S 1))
    (hex : ∀ m, ExactAt (C := fun n => B.S n →₀ ℤ) B.d (fun _ => ⊤) m) (m : ℕ) :
    ExactAt (C := fun n => (tensorC A B).S n →₀ ℤ) (tensorC A B).d (fun _ => ⊤) m := by
  obtain ⟨h, hh⟩ := exists_homotopy hB0 hex
  -- exactness of `dT` on the graded pieces
  have hT : ExactAt (C := fun _ => TT A B →₀ ℤ) (fun _ => dT A B)
      (fun n => supported ℤ ℤ (Pg A B n)) m := by
    intro z hz hdz
    refine ⟨HT A B h z, ?_, ?_⟩
    · rcases m with _ | k
      · have hz0 : z = 0 := by
          ext c
          by_contra hc
          exact (mem_supported ℤ z).mp hz (Finsupp.mem_support_iff.mpr hc)
        rw [hz0, map_zero]; exact zero_mem _
      · exact HT_mem_Q A h k z hz
    · have := dT_HT hB1 hh z
      change dT A B z = 0 at hdz
      rw [hdz, map_zero, add_zero] at this
      exact this
  have hiff := Comb.exactAt_iff_of_injective (dA := (tensorC A B).d) (dB := fun _ => dT A B)
    (fun n => (Subtype.val : (tensorC A B).S n → TT A B)) (fun _ => Subtype.val_injective)
    (fun n x => dT_comm A B n x) (fun _ => Set.univ) m
  simp only [supported_univ] at hiff
  refine hiff.mpr ?_
  convert hT using 3 with n
  ext c
  constructor
  · rintro ⟨x, -, rfl⟩; exact x.2
  · intro hc; exact ⟨⟨c, hc⟩, trivial, rfl⟩

end CDCompact.Smith.PermComplex.Tensor
