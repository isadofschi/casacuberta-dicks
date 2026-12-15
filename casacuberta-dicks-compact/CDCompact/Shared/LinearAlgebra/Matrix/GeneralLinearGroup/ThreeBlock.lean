/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Nilpotent
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Transvection

/-!
# Three-block parabolics of `GL_n`

Fix a "level" function `c : ι → Fin 3` on the coordinates; it cuts `K^ι` into three coordinate
blocks `B₀, B₁, B₂`. Inside `GL ι K`:
* `threeBlockUnipotent c` is the group of block-upper-unitriangular matrices: `g = 1 + N` with
  `N i j = 0` whenever `c j ≤ c i`. It is the unipotent radical of the stabilizer of the flag
  `B₀ ⊆ B₀ ⊕ B₁`. It is **nilpotent of class ≤ 2**: the "first superdiagonal block part" of `N`
  (entries with `c j = c i + 1`) is a homomorphism to the additive group of matrices, and its
  kernel `{1 + N | N supported on B₀ × B₂}` is central (`N M = M N = 0` there, since three strict
  level jumps are impossible). This is Mathlib's `isNilpotent_of_ker_le_center`.
* `threeBlockLevi c` is the group of block-diagonal matrices (with block-diagonal inverse); it
  normalizes `threeBlockUnipotent c` and the opposite radical `threeBlockUnipotent (Fin.rev ∘ c)`.
* a transvection `E_{ij}(a)` lies in `threeBlockUnipotent c` if `c i < c j`, and in
  `threeBlockLevi c` if `c i = c j`.

The matrix calculus uses the predicate `IsLevelUpper c d N` (`N i j = 0` unless
`c j ≥ c i + d`), which is additive in `d` under multiplication, and `IsBlockDiag c`.

Used for the parabolics of the symplectic groups (the Siegel parabolic, with `B₁ = ∅`, and the
stabilizer of an isotropic line, whose radical is a Heisenberg group).
-/

open Matrix

namespace Matrix.GeneralLinearGroup

variable {ι K : Type*} [CommRing K]

/-! ### Matrix predicates -/

/-- `N` lives at least `d` levels above the block diagonal: `N i j = 0` unless `c j ≥ c i + d`. -/
def IsLevelUpper (c : ι → Fin 3) (d : ℕ) (N : Matrix ι ι K) : Prop :=
  ∀ i j, (c j : ℕ) < c i + d → N i j = 0

/-- `M` is block diagonal for the levels `c`. -/
def IsBlockDiag (c : ι → Fin 3) (M : Matrix ι ι K) : Prop :=
  ∀ i j, c i ≠ c j → M i j = 0

namespace IsLevelUpper

variable {c : ι → Fin 3} {d e : ℕ} {N M : Matrix ι ι K}

theorem zero : IsLevelUpper c d (0 : Matrix ι ι K) := fun _ _ _ => rfl

theorem add (hN : IsLevelUpper c d N) (hM : IsLevelUpper c d M) : IsLevelUpper c d (N + M) :=
  fun i j h => by rw [Matrix.add_apply, hN i j h, hM i j h, add_zero]

theorem neg (hN : IsLevelUpper c d N) : IsLevelUpper c d (-N) :=
  fun i j h => by rw [Matrix.neg_apply, hN i j h, neg_zero]

theorem mono (hde : d ≤ e) (hN : IsLevelUpper c e N) : IsLevelUpper c d N :=
  fun i j h => hN i j (by omega)

theorem mul [Fintype ι] (hN : IsLevelUpper c d N) (hM : IsLevelUpper c e M) :
    IsLevelUpper c (d + e) (N * M) := by
  intro i j h
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  by_cases hk : (c k : ℕ) < c i + d
  · rw [hN i k hk, zero_mul]
  · rw [hM k j (by omega), mul_zero]

theorem eq_zero (hd : 3 ≤ d) (hN : IsLevelUpper c d N) : N = 0 := by
  ext i j
  exact hN i j (by have := (c j).isLt; omega)

end IsLevelUpper

namespace IsBlockDiag

variable {c : ι → Fin 3} {d : ℕ} {L L' N : Matrix ι ι K}

theorem one [DecidableEq ι] : IsBlockDiag c (1 : Matrix ι ι K) :=
  fun _ _ h => Matrix.one_apply_ne (fun hij => h (congrArg c hij))

theorem add (hL : IsBlockDiag c L) (hL' : IsBlockDiag c L') : IsBlockDiag c (L + L') :=
  fun i j h => by rw [Matrix.add_apply, hL i j h, hL' i j h, add_zero]

theorem mul [Fintype ι] (hL : IsBlockDiag c L) (hL' : IsBlockDiag c L') :
    IsBlockDiag c (L * L') := by
  intro i j h
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  by_cases hk : c i = c k
  · rw [hL' k j (by rw [← hk]; exact h), mul_zero]
  · rw [hL i k hk, zero_mul]

theorem mul_levelUpper [Fintype ι] (hL : IsBlockDiag c L) (hN : IsLevelUpper c d N) :
    IsLevelUpper c d (L * N) := by
  intro i j h
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  by_cases hk : c i = c k
  · rw [hN k j (by rw [← hk]; exact h), mul_zero]
  · rw [hL i k hk, zero_mul]

theorem levelUpper_mul [Fintype ι] (hL : IsBlockDiag c L) (hN : IsLevelUpper c d N) :
    IsLevelUpper c d (N * L) := by
  intro i j h
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  by_cases hk : c k = c j
  · rw [hN i k (by rw [hk]; exact h), zero_mul]
  · rw [hL k j hk, mul_zero]

theorem rev_iff {M : Matrix ι ι K} : IsBlockDiag (Fin.rev ∘ c) M ↔ IsBlockDiag c M := by
  simp only [IsBlockDiag, Function.comp_apply, ne_eq, Fin.rev_inj]

end IsBlockDiag

theorem isLevelUpper_single [DecidableEq ι] {c : ι → Fin 3} {d : ℕ} {i j : ι} (a : K)
    (h : (c i : ℕ) + d ≤ c j) :
    IsLevelUpper c d (Matrix.single i j a) := by
  intro k l hkl
  rw [Matrix.single_apply]
  split_ifs with hh
  · obtain ⟨rfl, rfl⟩ := hh
    omega
  · rfl

theorem isBlockDiag_single [DecidableEq ι] {c : ι → Fin 3} {i j : ι} (a : K) (h : c i = c j) :
    IsBlockDiag c (Matrix.single i j a) := by
  intro k l hkl
  rw [Matrix.single_apply]
  split_ifs with hh
  · obtain ⟨rfl, rfl⟩ := hh
    exact (hkl h).elim
  · rfl

/-! ### The unipotent radical -/

variable [Fintype ι] [DecidableEq ι]

/-- The three-block unipotent radical: `g = 1 + N` with `N i j = 0` whenever `c j ≤ c i`. -/
def threeBlockUnipotent (c : ι → Fin 3) : Subgroup (GL ι K) where
  carrier := {g | IsLevelUpper c 1 ((g : Matrix ι ι K) - 1)}
  mul_mem' {g h} hg hh := by
    change IsLevelUpper c 1 ((g : Matrix ι ι K) - 1) at hg
    change IsLevelUpper c 1 ((h : Matrix ι ι K) - 1) at hh
    have e : ((g * h : GL ι K) : Matrix ι ι K) - 1 =
        ((g : Matrix ι ι K) - 1) * ((h : Matrix ι ι K) - 1) + ((g : Matrix ι ι K) - 1) +
          ((h : Matrix ι ι K) - 1) := by
      rw [Units.val_mul]; noncomm_ring
    show IsLevelUpper c 1 _
    rw [e]
    exact (((IsLevelUpper.mul hg hh).mono (by norm_num)).add hg).add hh
  one_mem' := by
    show IsLevelUpper c 1 _
    rw [Units.val_one, sub_self]
    exact IsLevelUpper.zero
  inv_mem' {g} hg := by
    change IsLevelUpper c 1 ((g : Matrix ι ι K) - 1) at hg
    show IsLevelUpper c 1 _
    set N := (g : Matrix ι ι K) - 1 with hNdef
    have hN3 : N * N * N = 0 := ((hg.mul hg).mul hg).eq_zero (by norm_num)
    have hg' : (g : Matrix ι ι K) = 1 + N := by rw [hNdef]; abel
    have h1 : (g : Matrix ι ι K) * (1 - N + N * N) = 1 := by
      rw [hg']
      have : (1 + N) * (1 - N + N * N) = 1 + N * N * N := by noncomm_ring
      rw [this, hN3, add_zero]
    have key : ((g⁻¹ : GL ι K) : Matrix ι ι K) = 1 - N + N * N := by
      calc ((g⁻¹ : GL ι K) : Matrix ι ι K)
          = ((g⁻¹ : GL ι K) : Matrix ι ι K) * ((g : Matrix ι ι K) * (1 - N + N * N)) := by
            rw [h1, Matrix.mul_one]
        _ = 1 - N + N * N := by
            rw [← Matrix.mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one,
              Matrix.one_mul]
    have e : (1 - N + N * N) - 1 = -N + N * N := by abel
    rw [key, e]
    exact hg.neg.add ((hg.mul hg).mono (by norm_num))

theorem mem_threeBlockUnipotent {c : ι → Fin 3} {g : GL ι K} :
    g ∈ threeBlockUnipotent c ↔ IsLevelUpper c 1 ((g : Matrix ι ι K) - 1) :=
  Iff.rfl

/-- The part of `N` exactly one level above the block diagonal. -/
def levelOnePart (c : ι → Fin 3) (N : Matrix ι ι K) : Matrix ι ι K :=
  Matrix.of fun i j => if (c j : ℕ) = c i + 1 then N i j else 0

omit [Fintype ι] [DecidableEq ι] in
theorem levelOnePart_add (c : ι → Fin 3) (N M : Matrix ι ι K) :
    levelOnePart c (N + M) = levelOnePart c N + levelOnePart c M := by
  ext i j
  simp only [levelOnePart, Matrix.of_apply, Matrix.add_apply]
  split_ifs <;> simp

omit [Fintype ι] [DecidableEq ι] in
theorem levelOnePart_eq_zero {c : ι → Fin 3} {N : Matrix ι ι K} (hN : IsLevelUpper c 2 N) :
    levelOnePart c N = 0 := by
  ext i j
  simp only [levelOnePart, Matrix.of_apply, Matrix.zero_apply]
  split_ifs with h
  · exact hN i j (by omega)
  · rfl

/-- The homomorphism `1 + N ↦ (level-one part of N)` into the additive group of matrices. -/
def levelOneHom (c : ι → Fin 3) :
    threeBlockUnipotent (K := K) c →* Multiplicative (Matrix ι ι K) where
  toFun g := Multiplicative.ofAdd (levelOnePart c (((g : GL ι K) : Matrix ι ι K) - 1))
  map_one' := by
    show Multiplicative.ofAdd (levelOnePart c ((1 : Matrix ι ι K) - 1)) = 1
    rw [sub_self, levelOnePart_eq_zero IsLevelUpper.zero]
    rfl
  map_mul' g h := by
    have hg : IsLevelUpper c 1 (((g : GL ι K) : Matrix ι ι K) - 1) :=
      mem_threeBlockUnipotent.mp g.2
    have hh : IsLevelUpper c 1 (((h : GL ι K) : Matrix ι ι K) - 1) :=
      mem_threeBlockUnipotent.mp h.2
    have e : (((g * h : threeBlockUnipotent c) : GL ι K) : Matrix ι ι K) - 1 =
        ((((g : GL ι K) : Matrix ι ι K) - 1) * (((h : GL ι K) : Matrix ι ι K) - 1)) +
          ((((g : GL ι K) : Matrix ι ι K) - 1) + (((h : GL ι K) : Matrix ι ι K) - 1)) := by
      rw [Subgroup.coe_mul, Units.val_mul]; noncomm_ring
    show Multiplicative.ofAdd (levelOnePart c
        ((((g * h : threeBlockUnipotent c) : GL ι K) : Matrix ι ι K) - 1)) =
      Multiplicative.ofAdd (levelOnePart c (((g : GL ι K) : Matrix ι ι K) - 1)) *
        Multiplicative.ofAdd (levelOnePart c (((h : GL ι K) : Matrix ι ι K) - 1))
    rw [e, levelOnePart_add, levelOnePart_eq_zero (hg.mul hh), zero_add, levelOnePart_add,
      ofAdd_add]

/-- **The three-block unipotent radical is nilpotent** (class `≤ 2`). -/
theorem isNilpotent_threeBlockUnipotent (c : ι → Fin 3) :
    Group.IsNilpotent (threeBlockUnipotent (K := K) c) := by
  refine Subgroup.isNilpotent_of_ker_le_center (levelOneHom c) ?_
  intro g hg
  have hg1 : IsLevelUpper c 1 (((g : GL ι K) : Matrix ι ι K) - 1) :=
    mem_threeBlockUnipotent.mp g.2
  have hg0 : levelOnePart c (((g : GL ι K) : Matrix ι ι K) - 1) = 0 := by
    have h' : Multiplicative.ofAdd (levelOnePart c (((g : GL ι K) : Matrix ι ι K) - 1)) = 1 :=
      (MonoidHom.mem_ker).mp hg
    exact ofAdd_eq_one.mp h'
  have hg2 : IsLevelUpper c 2 (((g : GL ι K) : Matrix ι ι K) - 1) := by
    intro i j hij
    by_cases h : (c j : ℕ) < c i + 1
    · exact hg1 i j h
    · have := congrFun (congrFun hg0 i) j
      simp only [levelOnePart, Matrix.of_apply, Matrix.zero_apply] at this
      split_ifs at this with hc
      · exact this
      · omega
  rw [Subgroup.mem_center_iff]
  intro h
  have hh : IsLevelUpper c 1 (((h : GL ι K) : Matrix ι ι K) - 1) :=
    mem_threeBlockUnipotent.mp h.2
  have z1 := (hh.mul hg2).eq_zero (by norm_num)
  have z2 := (hg2.mul hh).eq_zero (by norm_num)
  apply Subtype.ext
  apply Units.ext
  rw [Subgroup.coe_mul, Subgroup.coe_mul, Units.val_mul, Units.val_mul]
  set G' := ((g : GL ι K) : Matrix ι ι K)
  set H' := ((h : GL ι K) : Matrix ι ι K)
  calc H' * G' = (H' - 1) * (G' - 1) + H' + G' - 1 := by noncomm_ring
    _ = (G' - 1) * (H' - 1) + G' + H' - 1 := by rw [z1, z2]; abel
    _ = G' * H' := by noncomm_ring

/-- A subgroup pulled back from `threeBlockUnipotent c` along an injective homomorphism is
nilpotent. -/
theorem isNilpotent_comap_threeBlockUnipotent {G : Type*} [Group G] (f : G →* GL ι K)
    (hf : Function.Injective f) (c : ι → Fin 3) :
    Group.IsNilpotent ((threeBlockUnipotent (K := K) c).comap f) := by
  have := isNilpotent_threeBlockUnipotent (K := K) c
  refine Subgroup.isNilpotent_of_ker_le_center (f.subgroupComap _) ?_
  intro x hx
  have : x = 1 := by
    apply Subtype.ext
    apply hf
    have h1 : f (x : G) = 1 := congrArg Subtype.val ((MonoidHom.mem_ker).mp hx)
    rw [h1, OneMemClass.coe_one, map_one]
  rw [this]
  exact Subgroup.one_mem _

/-! ### The Levi subgroup -/

/-- The block-diagonal subgroup (both `g` and `g⁻¹` block diagonal). -/
def threeBlockLevi (c : ι → Fin 3) : Subgroup (GL ι K) where
  carrier := {g | IsBlockDiag c (g : Matrix ι ι K) ∧ IsBlockDiag c ((g⁻¹ : GL ι K) : Matrix ι ι K)}
  mul_mem' {g h} hg hh := by
    refine ⟨?_, ?_⟩
    · rw [Units.val_mul]; exact hg.1.mul hh.1
    · show IsBlockDiag c (((h⁻¹ : GL ι K) : Matrix ι ι K) * ((g⁻¹ : GL ι K) : Matrix ι ι K))
      exact hh.2.mul hg.2
  one_mem' := by
    refine ⟨?_, ?_⟩
    · rw [Units.val_one]; exact IsBlockDiag.one
    · rw [inv_one, Units.val_one]; exact IsBlockDiag.one
  inv_mem' {g} hg := ⟨hg.2, by rw [inv_inv]; exact hg.1⟩

theorem mem_threeBlockLevi {c : ι → Fin 3} {g : GL ι K} :
    g ∈ threeBlockLevi c ↔
      IsBlockDiag c (g : Matrix ι ι K) ∧ IsBlockDiag c ((g⁻¹ : GL ι K) : Matrix ι ι K) :=
  Iff.rfl

theorem threeBlockLevi_rev (c : ι → Fin 3) :
    threeBlockLevi (K := K) (Fin.rev ∘ c) = threeBlockLevi c := by
  ext g
  simp only [mem_threeBlockLevi, IsBlockDiag.rev_iff]

theorem conj_mem_threeBlockUnipotent {c : ι → Fin 3} {l g : GL ι K}
    (hl : l ∈ threeBlockLevi c) (hg : g ∈ threeBlockUnipotent c) :
    l * g * l⁻¹ ∈ threeBlockUnipotent c := by
  rw [mem_threeBlockUnipotent] at hg ⊢
  have h2 : (l : Matrix ι ι K) * ((l⁻¹ : GL ι K) : Matrix ι ι K) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have e : ((l * g * l⁻¹ : GL ι K) : Matrix ι ι K) - 1 =
      (l : Matrix ι ι K) * ((g : Matrix ι ι K) - 1) * ((l⁻¹ : GL ι K) : Matrix ι ι K) := by
    rw [Units.val_mul, Units.val_mul, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, h2]
  rw [e]
  exact hl.2.levelUpper_mul (hl.1.mul_levelUpper hg)

theorem threeBlockLevi_le_normalizer (c : ι → Fin 3) :
    threeBlockLevi (K := K) c ≤
      Subgroup.normalizer ((threeBlockUnipotent c : Subgroup (GL ι K)) : Set (GL ι K)) := by
  intro l hl
  rw [Subgroup.mem_normalizer_iff]
  intro g
  refine ⟨conj_mem_threeBlockUnipotent hl, fun h => ?_⟩
  have := conj_mem_threeBlockUnipotent (inv_mem hl) h
  simpa [mul_assoc] using this

theorem threeBlockLevi_le_normalizer_rev (c : ι → Fin 3) :
    threeBlockLevi (K := K) c ≤
      Subgroup.normalizer
        ((threeBlockUnipotent (Fin.rev ∘ c) : Subgroup (GL ι K)) : Set (GL ι K)) := by
  rw [← threeBlockLevi_rev]
  exact threeBlockLevi_le_normalizer _

/-- Pulling back: the Levi subgroup normalizes the radical inside any group mapping to `GL`. -/
theorem comap_threeBlockLevi_le_normalizer {G : Type*} [Group G] (f : G →* GL ι K)
    (c : ι → Fin 3) :
    (threeBlockLevi (K := K) c).comap f ≤
      Subgroup.normalizer (((threeBlockUnipotent (K := K) c).comap f : Subgroup G) : Set G) :=
  (Subgroup.comap_mono (threeBlockLevi_le_normalizer c)).trans (Subgroup.le_normalizer_comap f)

theorem comap_threeBlockLevi_le_normalizer_rev {G : Type*} [Group G] (f : G →* GL ι K)
    (c : ι → Fin 3) :
    (threeBlockLevi (K := K) c).comap f ≤
      Subgroup.normalizer
        (((threeBlockUnipotent (K := K) (Fin.rev ∘ c)).comap f : Subgroup G) : Set G) :=
  (Subgroup.comap_mono (threeBlockLevi_le_normalizer_rev c)).trans
    (Subgroup.le_normalizer_comap f)

/-! ### Transvections -/

theorem transvectionUnit_mem_threeBlockUnipotent {c : ι → Fin 3} {i j : ι} (hij : i ≠ j) (a : K)
    (h : c i < c j) : TauCeti.transvectionUnit hij a ∈ threeBlockUnipotent c := by
  rw [mem_threeBlockUnipotent, TauCeti.coe_transvectionUnit_eq_one_add_single, add_sub_cancel_left]
  exact isLevelUpper_single a (by rw [Fin.lt_def] at h; omega)

theorem transvectionUnit_mem_threeBlockUnipotent_rev {c : ι → Fin 3} {i j : ι} (hij : i ≠ j)
    (a : K) (h : c j < c i) : TauCeti.transvectionUnit hij a ∈ threeBlockUnipotent (Fin.rev ∘ c) :=
  transvectionUnit_mem_threeBlockUnipotent hij a (by simpa [Function.comp_apply] using h)

theorem transvectionUnit_mem_threeBlockLevi {c : ι → Fin 3} {i j : ι} (hij : i ≠ j) (a : K)
    (h : c i = c j) : TauCeti.transvectionUnit hij a ∈ threeBlockLevi c := by
  refine ⟨?_, ?_⟩
  · rw [TauCeti.coe_transvectionUnit_eq_one_add_single]
    exact IsBlockDiag.one.add (isBlockDiag_single a h)
  · rw [TauCeti.transvectionUnit_inv, TauCeti.coe_transvectionUnit_eq_one_add_single]
    exact IsBlockDiag.one.add (isBlockDiag_single (-a) h)

end Matrix.GeneralLinearGroup
