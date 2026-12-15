/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.AlgebraicTopology.Cellular.Permutation
import TauCeti.AlgebraicTopology.Cellular.Augmentation
import CDCompact.Shared.AlgebraicTopology.Smith.Reorient
import CDCompact.Shared.AlgebraicTopology.Smith.Complex
import CDCompact.Shared.AlgebraicTopology.GCW.FixedSubcomplex

/-!
# Cellular chains of an admissible `G`-CW complex

Let `G` act admissibly on a CW complex `C`, and suppose the action carries characteristic maps
to characteristic maps (`CharEquivariant`). After `CDCompact.Smith.CWComplex.reparam` with
`reorientData` this can always be arranged. Then:

* each `g` is a cellular map (`isCellular_smul`);
* `g` permutes TauCeti's cellular basis vectors, with no signs (`smul_cellularChainBasis`);
* the boundary columns are equivariant (`cellularBoundaryColumn_smul`);
* the boundary column of a cell of a subcomplex is supported on the cells of the subcomplex
  (`support_cellularBoundaryColumn_subset`).
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
  {G : Type} [Group G] [MulAction G C] (hadm : IsAdmissibleAction G C)

/-- The action carries characteristic maps to characteristic maps. -/
def CharEquivariant : Prop :=
  ∀ (g : G) (n : ℕ) (j : cell C n) (x : Fin n → ℝ), x ∈ closedBall 0 1 →
    ∀ hxC : map n j x ∈ C, ((g • (⟨map n j x, hxC⟩ : C) : C) : X) = map n (cellSmul hadm g j) x

/-- Translation by `g` as a morphism of topological spaces. -/
def smulHom (g : G) : TopCat.of C ⟶ TopCat.of C :=
  TopCat.ofHom ⟨fun x => g • x, hadm.continuous_smul g⟩

variable {hadm}

lemma isCellular_smul (hc : CharEquivariant hadm) (g : G) : IsCellular C C (smulHom hadm g) :=
  isCellular_of_map_eq C C (fun x hx => by simp at hx)
    (fun n i => ⟨cellSmul hadm g i, fun x hx hxC => hc g n i x hx hxC⟩)

variable (k : Type) [Ring k]

/-- `g` sends the cellular basis vector of `j` to that of `g • j`. -/
lemma smul_cellularChainBasis (hc : CharEquivariant hadm) (g : G) {n : ℕ} (j : cell C n) :
    cellularChainGroupMap C C (isCellular_smul hc g) (ModuleCat.of k k) n
        (cellularChainBasis C k n j) = cellularChainBasis C k n (cellSmul hadm g j) :=
  cellularChainGroupMap_cellularChainBasis C C (isCellular_smul hc g) k
    (fun x hx hxC => hc g n j x hx hxC)

/-- In cellular coordinates, `g` acts by `mapDomain (g • ·)`. -/
lemma repr_smul (hc : CharEquivariant hadm) (g : G) {n : ℕ}
    (y : (cellularChainGroup C (ModuleCat.of k k) n : ModuleCat k)) :
    (cellularChainBasis C k n).repr
        (cellularChainGroupMap C C (isCellular_smul hc g) (ModuleCat.of k k) n y) =
      mapDomain (cellSmul hadm g) ((cellularChainBasis C k n).repr y) := by
  have : (cellularChainBasis C k n).repr.toLinearMap ∘ₗ
        (cellularChainGroupMap C C (isCellular_smul hc g) (ModuleCat.of k k) n).hom =
      lmapDomain k k (cellSmul hadm g) ∘ₗ (cellularChainBasis C k n).repr.toLinearMap :=
    (cellularChainBasis C k n).ext fun j => by
      simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, smul_cellularChainBasis k hc g j,
        Module.Basis.repr_self, lmapDomain_apply, mapDomain_single]
  exact congrArg (fun f => f y) this

/-- **Equivariance of the boundary columns.** -/
lemma cellularBoundaryColumn_smul (hc : CharEquivariant hadm) (g : G) (n : ℕ)
    (j : cell C (n + 1)) :
    cellularBoundaryColumn C k n (cellSmul hadm g j) =
      mapDomain (cellSmul hadm g) (cellularBoundaryColumn C k n j) := by
  rw [cellularBoundaryColumn_def, cellularBoundaryColumn_def,
    ← smul_cellularChainBasis k hc g j, ← repr_smul k hc g]
  congr 1
  exact ConcreteCategory.congr_hom
    (cellularChainGroupMap_comp_cellularDifferential C C (isCellular_smul hc g)
      (ModuleCat.of k k) n) _

/-! ### The augmented cellular complex in shifted indexing -/

section CellComplex

variable {Y : Set X} [CWComplex Y] (k : Type) [CommRing k]

/-- Shifted cells: degree `0` is empty, degree `1` is the augmentation point, and degree
`n + 2` holds the `n`-cells. -/
abbrev cS (Y : Set X) [CWComplex Y] : ℕ → Type
  | 0 => PEmpty
  | 1 => PUnit
  | n + 2 => cell Y n

/-- The augmented cellular differential in shifted indexing. -/
noncomputable abbrev cd (Y : Set X) [CWComplex Y] (k : Type) [CommRing k] :
    ∀ m, (cS Y (m + 1) →₀ k) →ₗ[k] (cS Y m →₀ k)
  | 0 => 0
  | 1 => linearCombination k (fun _ => single PUnit.unit 1)
  | n + 2 => linearCombination k (cellularBoundaryColumn Y k n)

/-- The boundary of a `1`-cell has coefficient sum zero. -/
lemma sum_cellularBoundaryColumn_zero (e : cell Y 1) :
    (cellularBoundaryColumn Y k 0 e).sum (fun _ a => a) = 0 := by
  have h1 := ConcreteCategory.congr_hom (cellularDifferential_comp_cellularAugmentation Y
    (ModuleCat.of k k)) (cellularChainBasis Y k 1 e)
  rw [ConcreteCategory.comp_apply, cellularDifferential_basis, map_finsuppSum] at h1
  have hv : ∀ v : cell Y 0, cellularAugmentation Y (ModuleCat.of k k)
      (cellularChainBasis Y k 0 v) = 1 := by
    intro v
    rw [cellularChainBasis_apply, ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply]
    rw [ι_cellularChainGroupIso_inv_comp_cellularAugmentation]
    rfl
  simp only [map_smul, hv, smul_eq_mul, mul_one] at h1
  simpa using h1

/-- **Naturality of boundary columns** for a map carrying characteristic maps to characteristic
maps through `σ`. -/
lemma cellularBoundaryColumn_map {Y' : Set X} [CWComplex Y'] {f : TopCat.of Y ⟶ TopCat.of Y'}
    (hf : IsCellular Y Y' f) (σ : ∀ n, cell Y n → cell Y' n)
    (hσ : ∀ n (i : cell Y n), ∀ x ∈ closedBall (0 : Fin n → ℝ) 1, ∀ hx : map n i x ∈ Y,
      (f ⟨map n i x, hx⟩).1 = map n (σ n i) x) (n : ℕ) (j : cell Y (n + 1)) :
    cellularBoundaryColumn Y' k n (σ (n + 1) j) =
      mapDomain (σ n) (cellularBoundaryColumn Y k n j) := by
  have hb : ∀ m (i : cell Y m), cellularChainGroupMap Y Y' hf (ModuleCat.of k k) m
      (cellularChainBasis Y k m i) = cellularChainBasis Y' k m (σ m i) := fun m i =>
    cellularChainGroupMap_cellularChainBasis Y Y' hf k (hσ m i)
  have hrepr : ∀ y, (cellularChainBasis Y' k n).repr
      (cellularChainGroupMap Y Y' hf (ModuleCat.of k k) n y) =
      mapDomain (σ n) ((cellularChainBasis Y k n).repr y) := by
    have : (cellularChainBasis Y' k n).repr.toLinearMap ∘ₗ
          (cellularChainGroupMap Y Y' hf (ModuleCat.of k k) n).hom =
        lmapDomain k k (σ n) ∘ₗ (cellularChainBasis Y k n).repr.toLinearMap :=
      (cellularChainBasis Y k n).ext fun i => by
        simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, hb,
          Module.Basis.repr_self, lmapDomain_apply, mapDomain_single]
    exact fun y => congrArg (fun g => g y) this
  rw [cellularBoundaryColumn_def, cellularBoundaryColumn_def, ← hb, ← hrepr]
  congr 1
  exact ConcreteCategory.congr_hom
    (cellularChainGroupMap_comp_cellularDifferential Y Y' hf (ModuleCat.of k k) n) _

/-- The inclusion of a subcomplex. -/
def inclHom (E : CWComplex.Subcomplex Y) : TopCat.of (E : Set X) ⟶ TopCat.of Y :=
  TopCat.ofHom ⟨fun x => ⟨x.1, RelCWComplex.Subcomplex.subset_complex E x.2⟩,
    continuous_subtype_val.subtype_mk _⟩

lemma isCellular_inclHom (E : CWComplex.Subcomplex Y) : IsCellular (E : Set X) Y (inclHom E) :=
  isCellular_of_map_eq _ _ (fun x hx => by simp at hx)
    (fun n i => ⟨i.1, fun x _ _ => rfl⟩)

/-- **Columns of a subcomplex**: the boundary column of a cell of `E`, computed in `Y`, is the
column computed in `E`. In particular it is supported on the cells of `E`. -/
lemma cellularBoundaryColumn_subcomplex (E : CWComplex.Subcomplex Y) (n : ℕ)
    (j : cell (E : Set X) (n + 1)) :
    cellularBoundaryColumn Y k n j.1 =
      mapDomain Subtype.val (cellularBoundaryColumn (E : Set X) k n j) :=
  cellularBoundaryColumn_map k (isCellular_inclHom E) (fun _ i => i.1)
    (fun _ _ _ _ _ => rfl) n j

lemma support_cellularBoundaryColumn_subset (E : CWComplex.Subcomplex Y) (n : ℕ)
    {j : cell Y (n + 1)} (hj : j ∈ E.I (n + 1)) :
    ↑(cellularBoundaryColumn Y k n j).support ⊆ E.I n := by
  classical
  have := cellularBoundaryColumn_subcomplex k E n ⟨j, hj⟩
  simp only at this
  rw [this]
  intro i hi
  obtain ⟨i', -, rfl⟩ := Finset.mem_image.mp (mapDomain_support (Finset.mem_coe.mp hi))
  exact i'.2

end CellComplex

/-! ### The cellular `G`-chain complex -/

section Perm

variable (k : Type) [CommRing k]

lemma cd_zero (x : cS C 1 →₀ k) : cd C k 0 x = 0 := rfl

lemma cd_one_single (v : cell C 0) (c : k) :
    cd C k 1 (single v c) = single PUnit.unit c := by
  change linearCombination k _ (single v c) = _
  rw [linearCombination_single, smul_single_one]

lemma cd_succ_succ_single (n : ℕ) (j : cell C (n + 1)) (c : k) :
    cd C k (n + 2) (single j c) = c • cellularBoundaryColumn C k n j := by
  change linearCombination k (cellularBoundaryColumn C k n) (single j c) = _
  rw [linearCombination_single]

lemma cd_cd (m : ℕ) (x : cS C (m + 2) →₀ k) : cd C k m (cd C k (m + 1) x) = 0 := by
  match m with
  | 0 => rfl
  | 1 =>
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single e c =>
      change cd C k 1 (cd C k 2 (single e c)) = 0
      rw [show cd C k 2 (single e c) = _ from cd_succ_succ_single k 0 e c, map_smul]
      have : cd C k 1 (cellularBoundaryColumn C k 0 e) =
          single PUnit.unit ((cellularBoundaryColumn C k 0 e).sum fun _ a => a) := by
        change linearCombination k (fun _ => single PUnit.unit (1 : k)) _ = _
        rw [linearCombination_apply, Finsupp.sum, Finsupp.sum, ← Finset.sum_smul, smul_single_one]
      rw [this, sum_cellularBoundaryColumn_zero, single_zero, smul_zero]
  | n + 2 =>
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single e c =>
      change cd C k (n + 2) (cd C k (n + 3) (single e c)) = 0
      rw [show cd C k (n + 3) (single e c) = _ from cd_succ_succ_single k (n + 1) e c, map_smul]
      have : cd C k (n + 2) (cellularBoundaryColumn C k (n + 1) e) =
          (cellularBoundaryColumn C k (n + 1) e).sum
            (fun i a => a • cellularBoundaryColumn C k n i) := by
        change linearCombination k _ _ = _
        rw [linearCombination_apply]
      rw [this, cellularBoundaryColumn_sum_smul, smul_zero]

variable {k}

/-- The trivial action on a type. -/
@[instance_reducible] def trivAction (T : Type) : MulAction G T where
  smul _ x := x
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

variable (hadm) in
/-- The action on shifted cells: trivial in degrees `0` and `1`, the cell action above. -/
@[instance_reducible] noncomputable def cSAction : ∀ m, MulAction G (cS C m)
  | 0 => trivAction PEmpty
  | 1 => trivAction PUnit
  | n + 2 => cellAction hadm n

lemma mem_fixedCells_iff {h : G} {n : ℕ} {i : cell C n} :
    i ∈ fixedCells (Subgroup.zpowers h) n ↔ cellSmul hadm h i = i := by
  constructor
  · intro hi
    exact cellSmul_eq hadm fun x hx => by rw [hi h (Subgroup.mem_zpowers h) x hx]; exact hx
  · intro hi h' hh' x hx
    letI := cellAction hadm n
    have hst : h ∈ MulAction.stabilizer G i := hi
    have : h' ∈ MulAction.stabilizer G i :=
      (Subgroup.zpowers_le.mpr hst) hh'
    have hst' : cellSmul hadm h' i = i := this
    exact hadm.fix_of_smul_openCell h' n i x hx
      (by have h2 := cellSmul_spec hadm h' i x hx; rw [hst'] at h2; exact h2)

variable (k) (hadm) in
/-- **The cellular `G`-chain complex** of an admissible `G`-CW complex whose action carries
characteristic maps to characteristic maps. -/
noncomputable abbrev cellPermComplex (hc : CharEquivariant hadm) : PermComplex.{0} G k where
  S := cS C
  mulAction := cSAction hadm
  d := cd C k
  dd := cd_cd k
  equivariant m g x := by
    letI : ∀ m, MulAction G (cS C m) := cSAction hadm
    match m with
    | 0 => rfl
    | 1 =>
      induction x using Finsupp.induction_linear with
      | zero => simp
      | add x y hx hy => simp only [map_add, hx, hy]
      | single v c =>
        change cd C k 1 (act k g (single v c)) = act k g (cd C k 1 (single v c))
        rw [act_single, cd_one_single, cd_one_single, act_single]
    | n + 2 =>
      induction x using Finsupp.induction_linear with
      | zero => simp
      | add x y hx hy => simp only [map_add, hx, hy]
      | single j c =>
        change cd C k (n + 2) (act k g (single j c)) = act k g (cd C k (n + 2) (single j c))
        rw [act_single, cd_succ_succ_single, cd_succ_succ_single, map_smul]
        congr 1
        exact cellularBoundaryColumn_smul k hc g n j
  stab m h s hs := by
    match m with
    | 0 => exact Submodule.zero_mem _
    | 1 =>
      rw [show cd C k 1 (single s 1) = single PUnit.unit 1 from cd_one_single k s 1]
      exact single_mem_supported k _ rfl
    | n + 2 =>
      rw [show cd C k (n + 2) (single s 1) = _ from cd_succ_succ_single k n s 1, one_smul,
        mem_supported]
      have hsfix : s ∈ (fixedSubcomplex hadm (Subgroup.zpowers h)).I (n + 1) :=
        mem_fixedCells_iff.mpr hs
      intro t ht
      have := support_cellularBoundaryColumn_subset k (fixedSubcomplex hadm (Subgroup.zpowers h))
        n hsfix ht
      exact mem_fixedCells_iff.mp this

end Perm

end CDCompact.Smith
