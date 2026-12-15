/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.AlgebraicTopology.Cellular.Comparison
import CDCompact.Shared.AlgebraicTopology.Smith.Cellular

/-!
# Exactness of the augmented cellular complex versus acyclicity

For a CW complex `Y` and a commutative ring `k`, the augmented cellular complex `cd Y k`
(shifted indexing, `CDCompact.Smith.cd`) is exact exactly when `Y` is nonempty and its reduced
singular homology with coefficients in `k` vanishes (`CDCompact.Smith.exact_cd_iff`). The three
ranges of degrees are:

* cell degree `n + 1 ≥ 1`: through TauCeti's cellular–singular comparison
  (`exactAt_cd_succ_iff`);
* cell degree `0`: through the augmentation;
* the augmentation degree: a `0`-cell exists iff `Y` is nonempty.
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {Y : Set X} [CWComplex Y]
  (k : Type) [CommRing k]

/-- The short complex of the cellular differentials around degree `n + 1`. -/
noncomputable def cellSC (n : ℕ) : ShortComplex (ModuleCat k) :=
  ShortComplex.mk (cellularDifferential Y (ModuleCat.of k k) (n + 1))
    (cellularDifferential Y (ModuleCat.of k k) n)
    (cellularDifferential_comp_cellularDifferential Y (ModuleCat.of k k) n)

/-- The short complex of `cellularChainComplex` is isomorphic to `cellSC`. -/
noncomputable def scIso (n : ℕ) :
    (cellularChainComplex Y (ModuleCat.of k k)).sc' (n + 1 + 1) (n + 1) n ≅ cellSC (Y := Y) k n :=
  ShortComplex.isoMk (eqToIso (cellularChainComplex_X Y (ModuleCat.of k k) (n + 1 + 1)))
    (eqToIso (cellularChainComplex_X Y (ModuleCat.of k k) (n + 1)))
    (eqToIso (cellularChainComplex_X Y (ModuleCat.of k k) n))
    (by simp [cellSC, cellularChainComplex_d Y (ModuleCat.of k k) (n + 1)])
    (by simp [cellSC, cellularChainComplex_d Y (ModuleCat.of k k) n])

/-- The cellular differential in cellular coordinates is `cd`. -/
lemma cd_repr (n : ℕ) (x : (cellularChainGroup Y (ModuleCat.of k k) (n + 1) : ModuleCat k)) :
    cd Y k (n + 2) ((cellularChainBasis Y k (n + 1)).repr x) =
      (cellularChainBasis Y k n).repr (cellularDifferential Y (ModuleCat.of k k) n x) := by
  rw [cellularChainBasis_repr_differential]
  change linearCombination k (cellularBoundaryColumn Y k n) _ = _
  rw [linearCombination_apply]

/-- **Positive cell degrees.** -/
lemma exactAt_cd_succ_iff (n : ℕ) :
    ExactAt (C := fun m => cS Y m →₀ k) (cd Y k) (fun _ => ⊤) (n + 2) ↔
      (cellularChainComplex Y (ModuleCat.of k k)).ExactAt (n + 1) := by
  rw [HomologicalComplex.exactAt_iff' _ (n + 1 + 1) (n + 1) n (by simp) (by simp),
    ShortComplex.exact_iff_of_iso (scIso k n), ShortComplex.moduleCat_exact_iff]
  set e1 := (cellularChainBasis Y k (n + 1)).repr
  set e2 := (cellularChainBasis Y k (n + 2)).repr
  change _ ↔ ∀ x : (cellularChainGroup Y (ModuleCat.of k k) (n + 1) : ModuleCat k),
    cellularDifferential Y (ModuleCat.of k k) n x = 0 →
      ∃ y : (cellularChainGroup Y (ModuleCat.of k k) (n + 2) : ModuleCat k),
        cellularDifferential Y (ModuleCat.of k k) (n + 1) y = x
  constructor
  · intro h x hx
    obtain ⟨w, -, hw⟩ := h (e1 x) Submodule.mem_top
      (by rw [cd_repr, hx, map_zero])
    refine ⟨e2.symm w, e1.injective ?_⟩
    have := cd_repr k (n + 1) (e2.symm w)
    rw [LinearEquiv.apply_symm_apply] at this
    rw [← this]
    exact hw
  · intro h z _ hz
    obtain ⟨x, rfl⟩ := e1.surjective z
    rw [cd_repr, LinearEquiv.map_eq_zero_iff] at hz
    obtain ⟨y, hy⟩ := h x hz
    refine ⟨e2 y, Submodule.mem_top, ?_⟩
    have := cd_repr k (n + 1) y
    rw [hy] at this
    exact this

/-- Cellular exactness in positive degrees is vanishing of reduced singular homology. -/
lemma exactAt_cellular_succ_iff (n : ℕ) :
    (cellularChainComplex Y (ModuleCat.of k k)).ExactAt (n + 1) ↔
      Subsingleton ((reducedSingularHomologyFunctor (ModuleCat.of k k) (n + 1)).obj
        (TopCat.of Y)) := by
  rw [HomologicalComplex.exactAt_iff_isZero_homology,
    (cellularSingularHomologyIsoOfCWComplex Y (ModuleCat.of k k) (n + 1)).isZero_iff,
    ← ModuleCat.isZero_iff_subsingleton]
  rfl

/-- **Positive cell degrees**, in terms of reduced singular homology. -/
lemma exactAt_cd_succ_iff_reduced (n : ℕ) :
    ExactAt (C := fun m => cS Y m →₀ k) (cd Y k) (fun _ => ⊤) (n + 2) ↔
      Subsingleton ((reducedSingularHomologyFunctor (ModuleCat.of k k) (n + 1)).obj
        (TopCat.of Y)) :=
  (exactAt_cd_succ_iff k n).trans (exactAt_cellular_succ_iff k n)

/-! ### The augmentation degrees -/

omit [T2Space X] in
/-- A nonempty CW complex has a `0`-cell. -/
lemma nonempty_cell_zero_of_cell : ∀ (n : ℕ) (_ : cell Y n), Nonempty (cell Y 0)
  | 0, i => ⟨i⟩
  | n + 1, i => by
    obtain ⟨y, hy⟩ := RelCWComplex.nonempty_cellFrontier (C := Y) (Nat.succ_ne_zero n) i
    obtain ⟨I, hI⟩ := CWComplex.cellFrontier_subset_finite_closedCell n.succ i
    have := hI hy
    simp only [mem_iUnion] at this
    obtain ⟨m, hm, j, -, -⟩ := this
    exact nonempty_cell_zero_of_cell m j
  decreasing_by omega

lemma nonempty_iff_cell_zero : Y.Nonempty ↔ Nonempty (cell Y 0) := by
  constructor
  · rintro ⟨y, hy⟩
    rw [← CWComplex.union (C := Y)] at hy
    simp only [mem_iUnion] at hy
    obtain ⟨n, i, -⟩ := hy
    exact nonempty_cell_zero_of_cell n i
  · rintro ⟨v⟩
    exact ⟨_, closedCell_subset_complex 0 v (map_zero_mem_closedCell 0 v)⟩

lemma aug_basis (v : cell Y 0) :
    cellularAugmentation Y (ModuleCat.of k k) (cellularChainBasis Y k 0 v) = 1 := by
  rw [cellularChainBasis_apply, ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
    ι_cellularChainGroupIso_inv_comp_cellularAugmentation]
  rfl

lemma cd_one_repr (x : (cellularChainGroup Y (ModuleCat.of k k) 0 : ModuleCat k)) :
    cd Y k 1 ((cellularChainBasis Y k 0).repr x) =
      single PUnit.unit (cellularAugmentation Y (ModuleCat.of k k) x) := by
  have : (cd Y k 1).comp (cellularChainBasis Y k 0).repr.toLinearMap =
      (lsingle PUnit.unit).comp (cellularAugmentation Y (ModuleCat.of k k)).hom :=
    (cellularChainBasis Y k 0).ext fun v => by
      simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, Module.Basis.repr_self, lsingle_apply]
      rw [show cd Y k 1 (single v 1) = single PUnit.unit 1 from cd_one_single k v 1]
      rw [show (cellularAugmentation Y (ModuleCat.of k k)).hom (cellularChainBasis Y k 0 v) = 1
        from aug_basis k v]
  exact congrArg (fun g => g x) this

lemma exactAt_cd_zero_iff [Nontrivial k] :
    ExactAt (C := fun m => cS Y m →₀ k) (cd Y k) (fun _ => ⊤) 0 ↔ Nonempty (cell Y 0) := by
  constructor
  · intro h
    by_contra hne
    rw [not_nonempty_iff] at hne
    obtain ⟨w, -, hw⟩ := h (single PUnit.unit (1 : k)) Submodule.mem_top rfl
    have hw0 : w = 0 := by ext v; exact isEmptyElim (α := cell Y 0) v
    rw [hw0, map_zero] at hw
    have := congrArg (fun z : PUnit →₀ k => z PUnit.unit) hw
    simp at this
  · rintro ⟨v⟩ z _ _
    refine ⟨single v (z PUnit.unit), Submodule.mem_top, ?_⟩
    rw [show cd Y k 1 (single v (z PUnit.unit)) = single PUnit.unit (z PUnit.unit) from
      cd_one_single k v _]
    ext
    simp

/-- The short complex `C₁ → C₀ → k` of the augmentation, on the cellular chain groups. -/
noncomputable def augSC : ShortComplex (ModuleCat k) :=
  ShortComplex.mk (cellularDifferential Y (ModuleCat.of k k) 0)
    (cellularAugmentation Y (ModuleCat.of k k))
    (cellularDifferential_comp_cellularAugmentation Y (ModuleCat.of k k))

lemma augSC_exact_iff :
    (augSC (Y := Y) k).Exact ↔ ExactAt (C := fun m => cS Y m →₀ k) (cd Y k) (fun _ => ⊤) 1 := by
  rw [ShortComplex.moduleCat_exact_iff]
  set e0 := (cellularChainBasis Y k 0).repr
  set e1 := (cellularChainBasis Y k 1).repr
  change (∀ x : (cellularChainGroup Y (ModuleCat.of k k) 0 : ModuleCat k),
    cellularAugmentation Y (ModuleCat.of k k) x = 0 →
      ∃ y : (cellularChainGroup Y (ModuleCat.of k k) 1 : ModuleCat k),
        cellularDifferential Y (ModuleCat.of k k) 0 y = x) ↔ _
  constructor
  · intro h z _ hz
    obtain ⟨x, rfl⟩ := e0.surjective z
    rw [cd_one_repr, single_eq_zero] at hz
    obtain ⟨y, hy⟩ := h x hz
    refine ⟨e1 y, Submodule.mem_top, ?_⟩
    have := cd_repr k 0 y
    rw [hy] at this
    exact this
  · intro h x hx
    obtain ⟨w, -, hw⟩ := h (e0 x) Submodule.mem_top (by rw [cd_one_repr, hx, single_zero])
    refine ⟨e1.symm w, e0.injective ?_⟩
    have := cd_repr k 0 (e1.symm w)
    rw [LinearEquiv.apply_symm_apply] at this
    rw [← this]
    exact hw

/-- **Cell degree `0`.** For a complex with a `0`-cell, exactness at the `0`-chains is the
vanishing of reduced `H₀`. -/
lemma exactAt_cd_one_iff (hne : Nonempty (cell Y 0)) :
    ExactAt (C := fun m => cS Y m →₀ k) (cd Y k) (fun _ => ⊤) 1 ↔
      Subsingleton ((reducedSingularHomologyFunctor (ModuleCat.of k k) 0).obj (TopCat.of Y)) := by
  obtain ⟨v⟩ := hne
  set K := cellularChainComplex Y (ModuleCat.of k k)
  set φ : K.X 0 ⟶ ModuleCat.of k k :=
    eqToHom (cellularChainComplex_X Y (ModuleCat.of k k) 0) ≫
      cellularAugmentation Y (ModuleCat.of k k)
  have hφ : K.d 1 0 ≫ φ = 0 := by simp [φ, K]
  have hepi : Epi φ := by
    rw [ModuleCat.epi_iff_surjective]
    intro c
    refine ⟨c • cellularChainBasis Y k 0 v, ?_⟩
    change cellularAugmentation Y (ModuleCat.of k k) _ = c
    rw [map_smul, aug_basis, smul_eq_mul, mul_one]
  have hiso := ChainComplex.isIso_descOpcycles_iff K φ hφ
  have hdesc := descOpcycles_cellularAugmentation Y (ModuleCat.of k k)
  -- the short complex `K₁ → K₀ → k` is `augSC`
  have hsc : (ShortComplex.mk _ _ hφ).Exact ↔ (augSC (Y := Y) k).Exact :=
    ShortComplex.exact_iff_of_iso (ShortComplex.isoMk
      (eqToIso (cellularChainComplex_X Y (ModuleCat.of k k) 1))
      (eqToIso (cellularChainComplex_X Y (ModuleCat.of k k) 0)) (Iso.refl _)
      (by simp [augSC, K, cellularChainComplex_d Y (ModuleCat.of k k) 0])
      (by simp [augSC, φ]))
  rw [← augSC_exact_iff, ← hsc]
  have hε : IsIso ((TopCat.of Y).singularHomology₀ε (ModuleCat.of k k)) ↔
      (ShortComplex.mk _ _ hφ).Exact := by
    rw [← isIso_comp_left_iff (K.isoHomologyι₀.inv ≫
      (cellularSingularHomologyIsoOfCWComplex Y (ModuleCat.of k k) 0).hom), Category.assoc,
      ← hdesc, hiso]
    exact ⟨fun h => h.1, fun h => ⟨h, hepi⟩⟩
  rw [← hε, isIso_iff_mono_and_epi]
  have hεepi : Epi ((TopCat.of Y).singularHomology₀ε (ModuleCat.of k k)) := by
    have h1 : K.pOpcycles 0 ≫ K.descOpcycles φ 1 (by simp) hφ = φ :=
      K.p_descOpcycles φ 1 (by simp) hφ
    have h2 : K.descOpcycles φ 1 (by simp) hφ = K.isoHomologyι₀.inv ≫
        (cellularSingularHomologyIsoOfCWComplex Y (ModuleCat.of k k) 0).hom ≫
          (TopCat.of Y).singularHomology₀ε (ModuleCat.of k k) := hdesc
    rw [h2] at h1
    have : Epi ((K.pOpcycles 0 ≫ K.isoHomologyι₀.inv ≫
        (cellularSingularHomologyIsoOfCWComplex Y (ModuleCat.of k k) 0).hom) ≫
          (TopCat.of Y).singularHomology₀ε (ModuleCat.of k k)) := by
      simp only [Category.assoc]; rw [h1]; exact hepi
    exact epi_of_epi (K.pOpcycles 0 ≫ K.isoHomologyι₀.inv ≫
      (cellularSingularHomologyIsoOfCWComplex Y (ModuleCat.of k k) 0).hom) _
  rw [Preadditive.mono_iff_isZero_kernel' _ (Limits.kernelIsKernel _), ModuleCat.isZero_iff_subsingleton]
  exact ⟨fun h => h.1, fun h => ⟨h, hεepi⟩⟩

/-- `Y` is nonempty with vanishing reduced singular homology with coefficients in `k`. For
`k = ℤ` this is `CDCompact.IsAcyclic`. -/
def IsAcyclicOver (k : Type) [CommRing k] (Y : Set X) : Prop :=
  Y.Nonempty ∧ ∀ q : ℕ,
    Subsingleton ((reducedSingularHomologyFunctor (ModuleCat.of k k) q).obj (TopCat.of Y))

omit [T2Space X] in
lemma isAcyclicOver_int_iff (Y : Set X) : IsAcyclicOver ℤ Y ↔ IsAcyclic Y := Iff.rfl

/-- **The augmented cellular complex is exact iff the complex is `k`-acyclic.** -/
theorem exact_cd_iff [Nontrivial k] :
    (∀ m, ExactAt (C := fun m => cS Y m →₀ k) (cd Y k) (fun _ => ⊤) m) ↔ IsAcyclicOver k Y := by
  constructor
  · intro h
    have hne : Nonempty (cell Y 0) := (exactAt_cd_zero_iff k).mp (h 0)
    refine ⟨nonempty_iff_cell_zero.mpr hne, fun q => ?_⟩
    cases q with
    | zero => exact (exactAt_cd_one_iff k hne).mp (h 1)
    | succ n => exact (exactAt_cd_succ_iff_reduced k n).mp (h (n + 2))
  · rintro ⟨hne, hq⟩ m
    have hne' := nonempty_iff_cell_zero.mp hne
    match m with
    | 0 => exact (exactAt_cd_zero_iff k).mpr hne'
    | 1 => exact (exactAt_cd_one_iff k hne').mpr (hq 0)
    | n + 2 => exact (exactAt_cd_succ_iff_reduced k n).mpr (hq (n + 1))

end CDCompact.Smith
