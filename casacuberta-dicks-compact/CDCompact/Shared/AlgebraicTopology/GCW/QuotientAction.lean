/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.FixedSubcomplex

/-!
# The action of `G/N` on the fixed subcomplex `C^N`

For a normal subgroup `N` and an admissible action of `G` on a CW complex `C`, the fixed set
`E = C^N` is a subcomplex (`CDCompact.fixedSubcomplex`), `G` preserves it, and the induced action
of `G ⧸ N` on `E` is again admissible. Fixed point freeness and the dimension bound pass to it.
This is used for the action of `G/N` on `X^N` in the proof of the main theorem.

Also: `IsAdmissibleAction.restrict` (restriction to a subgroup), `fixedSet_subgroupOf`,
`fixedSet_top_subgroup`, and `mem_fixedSet_comap` (a point of `C^N` fixed by `M̄ ≤ G ⧸ N` is fixed
by its preimage).
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]
  {C : Set X} [CWComplex C] [MulAction G C]

section

variable (hadm : IsAdmissibleAction G C) (N : Subgroup G)

/-- The fixed subcomplex `C^N` as a set (carrying the subcomplex CW structure). -/
abbrev fixedSub : Set X := (fixedSubcomplex hadm N : Set X)

variable {hadm N}

/-- A point of `C^N` regarded as a point of `C`. -/
def toC (z : fixedSub hadm N) : C := ⟨z.1, fixedSet_subset N C z.2⟩

@[simp] lemma coe_toC (z : fixedSub hadm N) : ((toC z : C) : X) = z := rfl

lemma toC_fixed (z : fixedSub hadm N) : ∀ n ∈ N, n • toC z = toC z := by
  obtain ⟨y, hy, hyz⟩ := z.2
  have : toC z = y := Subtype.ext hyz.symm
  rw [this]; exact hy

lemma continuous_toC : Continuous (toC : fixedSub hadm N → C) :=
  continuous_subtype_val.subtype_mk _

variable [hN : N.Normal]

omit [TopologicalSpace X] [T2Space X] [CWComplex C] in
lemma smul_fixed (g : G) {y : C} (hy : ∀ n ∈ N, n • y = y) : ∀ n ∈ N, n • (g • y) = g • y := by
  intro n hn
  have hconj : g⁻¹ * n * g ∈ N := by
    simpa using hN.conj_mem n hn g⁻¹
  calc n • (g • y) = g • ((g⁻¹ * n * g) • y) := by simp [mul_smul]
    _ = g • y := by rw [hy _ hconj]

/-- `G` acts on `C^N`. -/
instance mulActionFixedSub : MulAction G (fixedSub hadm N) where
  smul g z := ⟨((g • toC z : C) : X), ⟨g • toC z, smul_fixed g (toC_fixed z), rfl⟩⟩
  one_smul z := Subtype.ext (by
    show ((1 • toC z : C) : X) = z
    simp)
  mul_smul g h z := Subtype.ext (by
    show (((g * h) • toC z : C) : X) = ((g • toC ⟨((h • toC z : C) : X), _⟩ : C) : X)
    rw [mul_smul]; rfl)

@[simp] lemma coe_smul_fixedSub (g : G) (z : fixedSub hadm N) :
    ((g • z : fixedSub hadm N) : X) = ((g • toC z : C) : X) := rfl

lemma toC_smul (g : G) (z : fixedSub hadm N) : toC (g • z) = g • toC z := rfl

/-- The action of `G` on `C^N` as a homomorphism to permutations, trivial on `N`. -/
def toPermFixedSub : G →* Equiv.Perm (fixedSub hadm N) := MulAction.toPermHom G _

lemma le_ker_toPermFixedSub : N ≤ (toPermFixedSub (hadm := hadm) (N := N)).ker := by
  intro n hn
  rw [MonoidHom.mem_ker]
  ext z
  show ((n • toC z : C) : X) = z
  rw [toC_fixed z n hn]; rfl

/-- **The action of `G ⧸ N` on `C^N`.** -/
instance mulActionQuotientFixedSub : MulAction (G ⧸ N) (fixedSub hadm N) :=
  MulAction.compHom _ (QuotientGroup.lift N (toPermFixedSub (hadm := hadm) (N := N)) (le_ker_toPermFixedSub (hadm := hadm)))

@[simp] lemma mk_smul_fixedSub (g : G) (z : fixedSub hadm N) :
    ((g : G ⧸ N) • z : fixedSub hadm N) = (g • z : fixedSub hadm N) := by
  change (QuotientGroup.lift N (toPermFixedSub (hadm := hadm) (N := N))
    (le_ker_toPermFixedSub (hadm := hadm)) (g : G ⧸ N)) • z = g • z
  rw [QuotientGroup.lift_mk]; rfl

omit [N.Normal] in
/-- A cell of the subcomplex `C^N`, as a cell of `C`. -/
def cellC {n : ℕ} (i : cell (fixedSub hadm N) n) : cell C n :=
  (show (fixedSubcomplex hadm N).I n from i).1

omit [N.Normal] in
lemma cellC_mem {n : ℕ} (i : cell (fixedSub hadm N) n) : cellC i ∈ fixedCells (C := C) N n :=
  (show (fixedSubcomplex hadm N).I n from i).2

omit [N.Normal] in
@[simp] lemma openCell_fixedSub {n : ℕ} (i : cell (fixedSub hadm N) n) :
    openCell (C := fixedSub hadm N) n i = openCell n (cellC i) := rfl

/-- A cell of `C^N` is moved by `G` onto a cell of `C^N`. -/
lemma exists_fixedCell_image (g : G) {n : ℕ} (i : cell (fixedSub hadm N) n) :
    ∃ j : cell (fixedSub hadm N) n, ∀ z : fixedSub hadm N,
      (z : X) ∈ openCell n i → ((g • z : fixedSub hadm N) : X) ∈ openCell n j := by
  obtain ⟨j, hj⟩ := hadm.smul_openCell g n (cellC i)
  -- a point of the open cell of `i`, which lies in `C^N`
  have hx0 : map (C := C) n (cellC i) 0 ∈ fixedSet N C :=
    closedCell_subset_fixedSet hadm N (cellC_mem i)
      (openCell_subset_closedCell n _ (map_zero_mem_openCell n _))
  let z0 : fixedSub hadm N := ⟨_, hx0⟩
  have hz0 : ((toC z0 : C) : X) ∈ openCell n (cellC i) := map_zero_mem_openCell n _
  have hjfix : j ∈ fixedCells (C := C) N n :=
    mem_fixedCells_of_mem hadm N (hj _ hz0) (smul_fixed g (toC_fixed z0))
  exact ⟨(⟨j, hjfix⟩ : (fixedSubcomplex hadm N).I n), fun z hz => hj (toC z) hz⟩

/-- **The action of `G ⧸ N` on `C^N` is admissible.** -/
theorem isAdmissibleAction_quotient :
    IsAdmissibleAction (G ⧸ N) (fixedSub hadm N) where
  continuous_smul q := by
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    simp only [mk_smul_fixedSub]
    exact (continuous_subtype_val.comp ((hadm.continuous_smul g).comp continuous_toC)).subtype_mk _
  smul_openCell q n i := by
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    obtain ⟨j, hj⟩ := exists_fixedCell_image (hadm := hadm) g i
    exact ⟨j, fun z hz => by rw [mk_smul_fixedSub]; exact hj z hz⟩
  fix_of_smul_openCell q n i z hz hqz := by
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    rw [mk_smul_fixedSub] at hqz ⊢
    have h := hadm.fix_of_smul_openCell g n (cellC i) (toC z) hz hqz
    exact Subtype.ext
      (show ((g • toC z : C) : X) = ((toC z : C) : X) from congrArg Subtype.val h)

/-- Fixed point freeness passes from `G` on `C` to `G ⧸ N` on `C^N`. -/
theorem fixedPointFree_quotient (hfree : FixedPointFree G C) :
    FixedPointFree (G ⧸ N) (fixedSub hadm N) := by
  intro z
  obtain ⟨g, hg⟩ := hfree (toC z)
  refine ⟨g, fun h => hg ?_⟩
  rw [mk_smul_fixedSub] at h
  have h' := congrArg Subtype.val h
  exact Subtype.ext h'

end

/-- The dimension bound passes to subcomplexes. -/
theorem dimLE_subcomplex {d : ℕ} (hdim : DimLE C d) (E : CWComplex.Subcomplex C) :
    DimLE (E : Set X) d :=
  fun n hn => ⟨fun i => (hdim n hn).false (show E.I n from i).1⟩

section Restrict

variable {X : Type} [TopologicalSpace X]

/-- An admissible action restricts to an admissible action of any subgroup. -/
theorem IsAdmissibleAction.restrict {G : Type*} [Group G] {C : Set X} [CWComplex C]
    [MulAction G C] (hadm : IsAdmissibleAction G C) (K : Subgroup G) :
    IsAdmissibleAction K C where
  continuous_smul k := hadm.continuous_smul k
  smul_openCell k n i := hadm.smul_openCell k n i
  fix_of_smul_openCell k n i x := hadm.fix_of_smul_openCell k n i x

omit [TopologicalSpace X] in
theorem fixedSet_subgroupOf {G : Type*} [Group G] {C : Set X} [MulAction G C]
    {H K : Subgroup G} (hHK : H ≤ K) : fixedSet (H.subgroupOf K) C = fixedSet H C := by
  ext z
  simp only [fixedSet, mem_image, mem_ofPred_eq]
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨y, fun h hh => hy ⟨h, hHK hh⟩ (Subgroup.mem_subgroupOf.mpr hh), rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨y, fun k hk => hy k (Subgroup.mem_subgroupOf.mp hk), rfl⟩

omit [TopologicalSpace X] in
theorem fixedSet_top_subgroup {G : Type*} [Group G] {C : Set X} [MulAction G C]
    (H : Subgroup G) : fixedSet (⊤ : Subgroup H) C = fixedSet H C := by
  rw [← Subgroup.subgroupOf_self]
  exact fixedSet_subgroupOf le_rfl

end Restrict

section Comap

variable {X : Type} [TopologicalSpace X] [T2Space X]
variable {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
  {hadm : IsAdmissibleAction G C} {N : Subgroup G} [N.Normal]

/-- A point of `C^N` fixed by a subgroup `M̄ ≤ G ⧸ N` is fixed by its preimage in `G`. -/
lemma mem_fixedSet_comap {Mbar : Subgroup (G ⧸ N)} {z : X}
    (hz : z ∈ fixedSet Mbar (fixedSub hadm N)) :
    z ∈ fixedSet (Mbar.comap (QuotientGroup.mk' N)) C := by
  obtain ⟨y, hy, rfl⟩ := hz
  refine ⟨toC y, fun g hg => ?_, rfl⟩
  have := hy (g : G ⧸ N) hg
  rw [mk_smul_fixedSub] at this
  exact Subtype.ext (congrArg Subtype.val this : ((g • y : fixedSub hadm N) : X) = y)

end Comap

end CDCompact
