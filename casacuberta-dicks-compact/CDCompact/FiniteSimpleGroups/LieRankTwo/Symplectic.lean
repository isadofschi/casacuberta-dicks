/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.PreData
import CDCompact.Shared.LinearAlgebra.Matrix.GeneralLinearGroup.ThreeBlock
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.RootGeneration
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Center

/-!
# Parabolic pre-data for `Sp_{2m}(K)`, `m ≥ 2`

We work in TauCeti's `GLSymplecticFin m K ≤ GL (Fin (m + m)) K`, coordinates `eᵢ = i`,
`fᵢ = m + i` (`finSumFinEquiv (Sum.inl i)`, `finSumFinEquiv (Sum.inr i)`), with root elements
* `x_{eᵢ-eⱼ}(a) = (1 + a E_{eᵢ,eⱼ})(1 - a E_{fⱼ,fᵢ})` (`differenceShortRootUnit`),
* `x_{2eᵢ}(a) = 1 + a E_{eᵢ,fᵢ}`, `x_{-2eᵢ}(a) = 1 + a E_{fᵢ,eᵢ}`.

Simple roots: `α₀ = e₀ - e₁, …, α_{m-2} = e_{m-2} - e_{m-1}`, and `2e_{m-1}`. We split them as
`J₁ = {α₀}`, `J₂ = the rest`, and use the two **maximal** parabolics containing the corresponding
standard ones, both stabilizers of isotropic subspaces, given by three-block level functions:
* container 0 (Siegel parabolic, stabilizer of `⟨e₀, …, e_{m-1}⟩`): level `0` on the `eᵢ`,
  `2` on the `fᵢ`; the radical is abelian;
* container 1 (stabilizer of the line `⟨e₀⟩`): level `0` on `e₀`, `2` on `f₀`, `1` elsewhere;
  the radical is a Heisenberg group (class 2).
`U`, `V`, `L` are the pullbacks to `Sp` of `threeBlockUnipotent c`, `threeBlockUnipotent
(Fin.rev ∘ c)`, `threeBlockLevi c`.

The four groups are `H₀ = ⟨x_{α₀}⟩`, `H₁ = ⟨x_{-α₀}⟩`, `H₂ = ⟨x_{αₖ}, x_{2e_{m-1}} | k ≥ 1⟩`,
`H₃ = ⟨x_{-αₖ}, x_{-2e_{m-1}} | k ≥ 1⟩`. Reading off the levels of the matrix entries:
`H₀ ≤ U₁ ⊓ L₀`, `H₁ ≤ V₁ ⊓ L₀`, `H₂ ≤ L₁ ⊓ (U₀ ⊔ L₀)`, `H₃ ≤ L₁ ⊓ (V₀ ⊔ L₀)`, which gives the
triple clause and `U ⊔ V ⊔ L ⊇ ⨆ H`. The `H`'s contain all simple root groups and their
negatives, hence generate `Sp_{2m}(K)` over a field (TauCeti `eq_top_of_adjacent_of_long`).
Generation `U ⊔ V = ⊤` is deferred to the simple quotient (`RankTwoPreData.toData`); for that
`symplecticPreData_nontrivial` gives an element of each `U` that is not central
(`x_{2e₀}(1)`).
-/

open Matrix Matrix.GeneralLinearGroup TauCeti TauCeti.GLSymplecticFin

namespace CDCompact.LieRankTwo

variable {m : ℕ} {K : Type} [Field K]

/-- Level function of the Siegel parabolic: `0` on the `eᵢ`, `2` on the `fᵢ`. -/
def siegelLevel (m : ℕ) (x : Fin (m + m)) : Fin 3 :=
  Sum.elim (fun _ => 0) (fun _ => 2) (finSumFinEquiv.symm x)

/-- Level function of the line stabilizer `⟨e₀⟩`: `0` on `e₀`, `2` on `f₀`, `1` elsewhere. -/
def lineLevel (m : ℕ) (x : Fin (m + m)) : Fin 3 :=
  Sum.elim (fun i : Fin m => if i.val = 0 then 0 else 1)
    (fun i : Fin m => if i.val = 0 then 2 else 1) (finSumFinEquiv.symm x)

theorem siegelLevel_inl (i : Fin m) :
    siegelLevel m ((finSumFinEquiv : Fin m ⊕ Fin m ≃ Fin (m + m)) (Sum.inl i)) = 0 := by
  simp only [siegelLevel, Equiv.symm_apply_apply, Sum.elim_inl]

theorem siegelLevel_inr (i : Fin m) :
    siegelLevel m ((finSumFinEquiv : Fin m ⊕ Fin m ≃ Fin (m + m)) (Sum.inr i)) = 2 := by
  simp only [siegelLevel, Equiv.symm_apply_apply, Sum.elim_inr]

theorem lineLevel_inl (i : Fin m) :
    lineLevel m ((finSumFinEquiv : Fin m ⊕ Fin m ≃ Fin (m + m)) (Sum.inl i)) =
      if i.val = 0 then 0 else 1 := by
  simp only [lineLevel, Equiv.symm_apply_apply, Sum.elim_inl]

theorem lineLevel_inr (i : Fin m) :
    lineLevel m ((finSumFinEquiv : Fin m ⊕ Fin m ≃ Fin (m + m)) (Sum.inr i)) =
      if i.val = 0 then 2 else 1 := by
  simp only [lineLevel, Equiv.symm_apply_apply, Sum.elim_inr]

/-- The two level functions: `0 ↦` Siegel, `1 ↦` line stabilizer. -/
def spLevel (m : ℕ) : Fin 2 → Fin (m + m) → Fin 3 := ![siegelLevel m, lineLevel m]

variable (K) in
/-- The radical `U_c ≤ Sp`. -/
def spU (c : Fin (m + m) → Fin 3) : Subgroup (GLSymplecticFin m K) :=
  (threeBlockUnipotent c).comap (GLSymplecticFin m K).subtype

variable (K) in
/-- The Levi subgroup `L_c ≤ Sp`. -/
def spL (c : Fin (m + m) → Fin 3) : Subgroup (GLSymplecticFin m K) :=
  (threeBlockLevi c).comap (GLSymplecticFin m K).subtype

/-! ### Root elements in the containers -/

section Membership

variable {c : Fin (m + m) → Fin 3}

theorem difference_mem_spU {i j : Fin m} (hij : i ≠ j) (a : K)
    (h1 : c (finSumFinEquiv (Sum.inl i)) < c (finSumFinEquiv (Sum.inl j)))
    (h2 : c (finSumFinEquiv (Sum.inr j)) < c (finSumFinEquiv (Sum.inr i))) :
    differenceShortRootUnit hij a ∈ spU K c := by
  rw [spU, Subgroup.mem_comap, Subgroup.coe_subtype, coe_differenceShortRootUnit]
  exact mul_mem (transvectionUnit_mem_threeBlockUnipotent _ _ h1)
    (transvectionUnit_mem_threeBlockUnipotent _ _ h2)

theorem difference_mem_spV {i j : Fin m} (hij : i ≠ j) (a : K)
    (h1 : c (finSumFinEquiv (Sum.inl j)) < c (finSumFinEquiv (Sum.inl i)))
    (h2 : c (finSumFinEquiv (Sum.inr i)) < c (finSumFinEquiv (Sum.inr j))) :
    differenceShortRootUnit hij a ∈ spU K (Fin.rev ∘ c) := by
  rw [spU, Subgroup.mem_comap, Subgroup.coe_subtype, coe_differenceShortRootUnit]
  exact mul_mem (transvectionUnit_mem_threeBlockUnipotent_rev _ _ h1)
    (transvectionUnit_mem_threeBlockUnipotent_rev _ _ h2)

theorem difference_mem_spL {i j : Fin m} (hij : i ≠ j) (a : K)
    (h1 : c (finSumFinEquiv (Sum.inl i)) = c (finSumFinEquiv (Sum.inl j)))
    (h2 : c (finSumFinEquiv (Sum.inr j)) = c (finSumFinEquiv (Sum.inr i))) :
    differenceShortRootUnit hij a ∈ spL K c := by
  rw [spL, Subgroup.mem_comap, Subgroup.coe_subtype, coe_differenceShortRootUnit]
  exact mul_mem (transvectionUnit_mem_threeBlockLevi _ _ h1)
    (transvectionUnit_mem_threeBlockLevi _ _ h2)

theorem positiveLong_mem_spU (i : Fin m) (a : K)
    (h : c (finSumFinEquiv (Sum.inl i)) < c (finSumFinEquiv (Sum.inr i))) :
    positiveLongRootTransvectionUnit i a ∈ spU K c := by
  rw [spU, Subgroup.mem_comap, Subgroup.coe_subtype, coe_positiveLongRootTransvectionUnit]
  exact transvectionUnit_mem_threeBlockUnipotent _ _ h

theorem positiveLong_mem_spL (i : Fin m) (a : K)
    (h : c (finSumFinEquiv (Sum.inl i)) = c (finSumFinEquiv (Sum.inr i))) :
    positiveLongRootTransvectionUnit i a ∈ spL K c := by
  rw [spL, Subgroup.mem_comap, Subgroup.coe_subtype, coe_positiveLongRootTransvectionUnit]
  exact transvectionUnit_mem_threeBlockLevi _ _ h

theorem negativeLong_mem_spV (i : Fin m) (a : K)
    (h : c (finSumFinEquiv (Sum.inl i)) < c (finSumFinEquiv (Sum.inr i))) :
    negativeLongRootTransvectionUnit i a ∈ spU K (Fin.rev ∘ c) := by
  rw [spU, Subgroup.mem_comap, Subgroup.coe_subtype, coe_negativeLongRootTransvectionUnit]
  exact transvectionUnit_mem_threeBlockUnipotent_rev _ _ h

theorem negativeLong_mem_spL (i : Fin m) (a : K)
    (h : c (finSumFinEquiv (Sum.inl i)) = c (finSumFinEquiv (Sum.inr i))) :
    negativeLongRootTransvectionUnit i a ∈ spL K c := by
  rw [spL, Subgroup.mem_comap, Subgroup.coe_subtype, coe_negativeLongRootTransvectionUnit]
  exact transvectionUnit_mem_threeBlockLevi _ _ h.symm

end Membership

/-! ### The four groups -/

/-- The coordinate `0`. -/
def i0 (hm : 2 ≤ m) : Fin m := ⟨0, by omega⟩
/-- The coordinate `1`. -/
def i1 (hm : 2 ≤ m) : Fin m := ⟨1, by omega⟩
/-- The last coordinate `m - 1`. -/
def iLast (hm : 2 ≤ m) : Fin m := ⟨m - 1, by omega⟩

theorem i0_val (hm : 2 ≤ m) : (i0 hm).val = 0 := rfl
theorem i1_val (hm : 2 ≤ m) : (i1 hm).val = 1 := rfl

section Groups

variable (hm : 2 ≤ m)

theorem i0_ne_i1 : i0 hm ≠ i1 hm := Fin.ne_of_val_ne (by rw [i0_val, i1_val]; decide)

theorem iLast_val_ne_zero : (iLast hm).val ≠ 0 := by
  show m - 1 ≠ 0
  omega

variable (K)

/-- `H₀ = ⟨x_{e₀-e₁}⟩`. -/
def spH0 : Subgroup (GLSymplecticFin m K) :=
  Subgroup.closure (Set.range (differenceShortRootUnit (i0_ne_i1 hm) : K → _))

/-- `H₁ = ⟨x_{e₁-e₀}⟩`. -/
def spH1 : Subgroup (GLSymplecticFin m K) :=
  Subgroup.closure (Set.range (differenceShortRootUnit (i0_ne_i1 hm).symm : K → _))

/-- `H₂ = ⟨x_{eₖ-e_{k+1}} (k ≥ 1), x_{2e_{m-1}}⟩`. -/
def spH2 : Subgroup (GLSymplecticFin m K) :=
  Subgroup.closure ({g | ∃ (i j : Fin m) (hij : i ≠ j) (a : K), 1 ≤ i.val ∧
      i.val + 1 = j.val ∧ g = differenceShortRootUnit hij a} ∪
    Set.range (positiveLongRootTransvectionUnit (iLast hm)))

/-- `H₃ = ⟨x_{e_{k+1}-eₖ} (k ≥ 1), x_{-2e_{m-1}}⟩`. -/
def spH3 : Subgroup (GLSymplecticFin m K) :=
  Subgroup.closure ({g | ∃ (i j : Fin m) (hij : i ≠ j) (a : K), 1 ≤ j.val ∧
      j.val + 1 = i.val ∧ g = differenceShortRootUnit hij a} ∪
    Set.range (negativeLongRootTransvectionUnit (iLast hm)))

/-- The four groups `H₀, H₁, H₂, H₃`. -/
def spH : Fin 4 → Subgroup (GLSymplecticFin m K) :=
  ![spH0 K hm, spH1 K hm, spH2 K hm, spH3 K hm]

variable {K}

theorem spH0_le_U1 : spH0 K hm ≤ spU K (lineLevel m) := by
  rw [spH0, Subgroup.closure_le]
  rintro _ ⟨a, rfl⟩
  exact difference_mem_spU _ a
    (by simp only [lineLevel_inl, i0_val, i1_val, one_ne_zero, ↓reduceIte]; decide)
    (by simp only [lineLevel_inr, i0_val, i1_val, one_ne_zero, ↓reduceIte]; decide)

theorem spH0_le_L0 : spH0 K hm ≤ spL K (siegelLevel m) := by
  rw [spH0, Subgroup.closure_le]
  rintro _ ⟨a, rfl⟩
  exact difference_mem_spL _ a (by simp only [siegelLevel_inl]) (by simp only [siegelLevel_inr])

theorem spH1_le_V1 : spH1 K hm ≤ spU K (Fin.rev ∘ lineLevel m) := by
  rw [spH1, Subgroup.closure_le]
  rintro _ ⟨a, rfl⟩
  exact difference_mem_spV _ a
    (by simp only [lineLevel_inl, i0_val, i1_val, one_ne_zero, ↓reduceIte]; decide)
    (by simp only [lineLevel_inr, i0_val, i1_val, one_ne_zero, ↓reduceIte]; decide)

theorem spH1_le_L0 : spH1 K hm ≤ spL K (siegelLevel m) := by
  rw [spH1, Subgroup.closure_le]
  rintro _ ⟨a, rfl⟩
  exact difference_mem_spL _ a (by simp only [siegelLevel_inl]) (by simp only [siegelLevel_inr])

theorem spH2_le_L1 : spH2 K hm ≤ spL K (lineLevel m) := by
  rw [spH2, Subgroup.closure_le]
  rintro _ (⟨i, j, hij, a, hi, hj, rfl⟩ | ⟨a, rfl⟩)
  · have hi' : i.val ≠ 0 := by omega
    have hj' : j.val ≠ 0 := by omega
    exact difference_mem_spL _ a (by simp only [lineLevel_inl, hi', hj', ↓reduceIte])
      (by simp only [lineLevel_inr, hi', hj', ↓reduceIte])
  · exact positiveLong_mem_spL _ a
      (by simp only [lineLevel_inl, lineLevel_inr, iLast_val_ne_zero hm, ↓reduceIte])

theorem spH2_le_UL0 : spH2 K hm ≤ spU K (siegelLevel m) ⊔ spL K (siegelLevel m) := by
  rw [spH2, Subgroup.closure_le]
  rintro _ (⟨i, j, hij, a, hi, hj, rfl⟩ | ⟨a, rfl⟩)
  · exact Subgroup.mem_sup_right
      (difference_mem_spL _ a (by simp only [siegelLevel_inl]) (by simp only [siegelLevel_inr]))
  · exact Subgroup.mem_sup_left
      (positiveLong_mem_spU _ a (by simp only [siegelLevel_inl, siegelLevel_inr]; decide))

theorem spH3_le_L1 : spH3 K hm ≤ spL K (lineLevel m) := by
  rw [spH3, Subgroup.closure_le]
  rintro _ (⟨i, j, hij, a, hi, hj, rfl⟩ | ⟨a, rfl⟩)
  · have hi' : i.val ≠ 0 := by omega
    have hj' : j.val ≠ 0 := by omega
    exact difference_mem_spL _ a (by simp only [lineLevel_inl, hi', hj', ↓reduceIte])
      (by simp only [lineLevel_inr, hi', hj', ↓reduceIte])
  · exact negativeLong_mem_spL _ a
      (by simp only [lineLevel_inl, lineLevel_inr, iLast_val_ne_zero hm, ↓reduceIte])

theorem spH3_le_VL0 :
    spH3 K hm ≤ spU K (Fin.rev ∘ siegelLevel m) ⊔ spL K (siegelLevel m) := by
  rw [spH3, Subgroup.closure_le]
  rintro _ (⟨i, j, hij, a, hi, hj, rfl⟩ | ⟨a, rfl⟩)
  · exact Subgroup.mem_sup_right
      (difference_mem_spL _ a (by simp only [siegelLevel_inl]) (by simp only [siegelLevel_inr]))
  · exact Subgroup.mem_sup_left
      (negativeLong_mem_spV _ a (by simp only [siegelLevel_inl, siegelLevel_inr]; decide))

/-- **The four groups generate `Sp_{2m}(K)`.** -/
theorem iSup_spH : (⨆ k, spH K hm k) = ⊤ := by
  have mem : ∀ (k : Fin 4) {g : GLSymplecticFin m K}, g ∈ spH K hm k → g ∈ ⨆ k, spH K hm k :=
    fun k _ h => Subgroup.mem_iSup_of_mem k h
  apply eq_top_of_adjacent_of_long _ (iLast hm)
  · intro i j hij a hadj
    rcases hadj with h | h
    · by_cases hi : i.val = 0
      · have e : differenceShortRootUnit hij a = differenceShortRootUnit (i0_ne_i1 hm) a :=
          differenceShortRootUnit_congr _ _ (Fin.ext (by show i.val = 0; exact hi))
            (Fin.ext (by show j.val = 1; omega)) a
        rw [e]
        exact mem 0 (show _ ∈ spH0 K hm from Subgroup.subset_closure ⟨a, rfl⟩)
      · refine mem 2 (show _ ∈ spH2 K hm from Subgroup.subset_closure ?_)
        exact Or.inl ⟨i, j, hij, a, by omega, h, rfl⟩
    · by_cases hj : j.val = 0
      · have e : differenceShortRootUnit hij a = differenceShortRootUnit (i0_ne_i1 hm).symm a :=
          differenceShortRootUnit_congr _ _ (Fin.ext (by show i.val = 1; omega))
            (Fin.ext (by show j.val = 0; exact hj)) a
        rw [e]
        exact mem 1 (show _ ∈ spH1 K hm from Subgroup.subset_closure ⟨a, rfl⟩)
      · refine mem 3 (show _ ∈ spH3 K hm from Subgroup.subset_closure ?_)
        exact Or.inl ⟨i, j, hij, a, by omega, h, rfl⟩
  · intro a
    exact mem 2 (show _ ∈ spH2 K hm from Subgroup.subset_closure (Or.inr ⟨a, rfl⟩))
  · intro a
    exact mem 3 (show _ ∈ spH3 K hm from Subgroup.subset_closure (Or.inr ⟨a, rfl⟩))

end Groups

/-! ### The pre-data -/

variable (K) in
/-- **Parabolic pre-data for `Sp_{2m}(K)`**, `m ≥ 2`, any field. -/
def symplecticPreData (hm : 2 ≤ m) : RankTwoPreData (GLSymplecticFin m K) where
  U i := spU K (spLevel m i)
  V i := spU K (Fin.rev ∘ spLevel m i)
  L i := spL K (spLevel m i)
  nilpotent_U i := isNilpotent_comap_threeBlockUnipotent (GLSymplecticFin m K).subtype
    (Subgroup.subtype_injective _) _
  nilpotent_V i := isNilpotent_comap_threeBlockUnipotent (GLSymplecticFin m K).subtype
    (Subgroup.subtype_injective _) _
  L_le_normalizer_U i := comap_threeBlockLevi_le_normalizer (GLSymplecticFin m K).subtype _
  L_le_normalizer_V i := comap_threeBlockLevi_le_normalizer_rev (GLSymplecticFin m K).subtype _
  sup_U_V_L i := by
    rw [eq_top_iff, ← iSup_spH (K := K) hm]
    refine iSup_le fun k => ?_
    fin_cases i
    · fin_cases k
      · exact (spH0_le_L0 hm).trans le_sup_right
      · exact (spH1_le_L0 hm).trans le_sup_right
      · exact (spH2_le_UL0 hm).trans (sup_le_sup_right le_sup_left _)
      · exact (spH3_le_VL0 hm).trans (sup_le_sup_right le_sup_right _)
    · fin_cases k
      · exact (spH0_le_U1 hm).trans (le_sup_left.trans le_sup_left)
      · exact (spH1_le_V1 hm).trans (le_sup_right.trans le_sup_left)
      · exact (spH2_le_L1 hm).trans le_sup_right
      · exact (spH3_le_L1 hm).trans le_sup_right
  H := spH K hm
  triple_le k := by
    fin_cases k
    · -- omit `H₀`: `H₁, H₂, H₃ ≤ V₁ ⊔ L₁`
      refine ⟨1, Or.inr (iSup₂_le fun j hj => ?_)⟩
      fin_cases j
      · exact absurd rfl hj
      · exact (spH1_le_V1 hm).trans le_sup_left
      · exact (spH2_le_L1 hm).trans le_sup_right
      · exact (spH3_le_L1 hm).trans le_sup_right
    · -- omit `H₁`: `H₀, H₂, H₃ ≤ U₁ ⊔ L₁`
      refine ⟨1, Or.inl (iSup₂_le fun j hj => ?_)⟩
      fin_cases j
      · exact (spH0_le_U1 hm).trans le_sup_left
      · exact absurd rfl hj
      · exact (spH2_le_L1 hm).trans le_sup_right
      · exact (spH3_le_L1 hm).trans le_sup_right
    · -- omit `H₂`: `H₀, H₁, H₃ ≤ V₀ ⊔ L₀`
      refine ⟨0, Or.inr (iSup₂_le fun j hj => ?_)⟩
      fin_cases j
      · exact (spH0_le_L0 hm).trans le_sup_right
      · exact (spH1_le_L0 hm).trans le_sup_right
      · exact absurd rfl hj
      · exact spH3_le_VL0 hm
    · -- omit `H₃`: `H₀, H₁, H₂ ≤ U₀ ⊔ L₀`
      refine ⟨0, Or.inl (iSup₂_le fun j hj => ?_)⟩
      fin_cases j
      · exact (spH0_le_L0 hm).trans le_sup_right
      · exact (spH1_le_L0 hm).trans le_sup_right
      · exact spH2_le_UL0 hm
      · exact absurd rfl hj
  iSup_H := iSup_spH hm

/-- `x_{2e₀}(1)` lies in both radicals `U₀`, `U₁`. -/
theorem positiveLong_mem_symplecticPreData_U (hm : 2 ≤ m) (i : Fin 2) :
    positiveLongRootTransvectionUnit (i0 hm) (1 : K) ∈ (symplecticPreData K hm).U i := by
  fin_cases i
  · exact positiveLong_mem_spU (c := siegelLevel m) _ _
      (by simp only [siegelLevel_inl, siegelLevel_inr]; decide)
  · exact positiveLong_mem_spU (c := lineLevel m) _ _
      (by simp only [lineLevel_inl, lineLevel_inr, i0_val, ↓reduceIte]; decide)

/-- `x_{2e₀}(1)` is not central in `Sp_{2m}(K)`. -/
theorem positiveLong_not_mem_center (hm : 2 ≤ m) :
    positiveLongRootTransvectionUnit (i0 hm) (1 : K) ∉ Subgroup.center (GLSymplecticFin m K) := by
  rw [mem_center_iff]
  rintro ⟨a, ha, -⟩
  have hne : (finSumFinEquiv : Fin m ⊕ Fin m ≃ Fin (m + m)) (Sum.inl (i0 hm)) ≠
      (finSumFinEquiv : Fin m ⊕ Fin m ≃ Fin (m + m)) (Sum.inr (i0 hm)) :=
    fun h => by simpa using finSumFinEquiv.injective h
  have := congrFun (congrFun ha ((finSumFinEquiv : Fin m ⊕ Fin m ≃ Fin (m + m)) (Sum.inl (i0 hm))))
    ((finSumFinEquiv : Fin m ⊕ Fin m ≃ Fin (m + m)) (Sum.inr (i0 hm)))
  rw [coe_positiveLongRootTransvectionUnit, coe_transvectionUnit_eq_one_add_single,
    Matrix.add_apply, Matrix.one_apply_ne hne, Matrix.single_apply_same, zero_add,
    Matrix.scalar_apply, Matrix.diagonal_apply_ne _ hne] at this
  exact one_ne_zero this

end CDCompact.LieRankTwo
