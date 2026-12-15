/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Dickson
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.ProjGenLinGroup.Card
import TauCeti.LinearAlgebra.Projectivization.PSL.Simple
import CDCompact.Shared.GroupTheory.Solvable

/-!
# `PSL₂(q)`: subfield subgroups and Dickson's theorem, overgroup form

`F` finite with `q = p^k` elements, `G = PSL(2, F)`,
`ι = h826_pslToPGL : PSL(2, F) ↪ PGL(2, F)` and `j_K = h826_pglMap : PGL(2, K) → PGL(2, F)` for a
subfield `K` (the maps of the vendored AxiomMath/CFSG Dickson classification).

* `PSL2.subfieldPow i = {x : x^{p^i} = x}` (the subfield `𝔽_{p^i}`) and
  `PSL2.eq_subfieldPow_of_card`: it is the only subfield with `p^i` elements;
* `PSL2.subfieldSubgroup K = ι⁻¹(j_K(PGL(2, K)))` (`G ∩ PGL₂(K)`) and `PSL2.G0 i` for
  `K = 𝔽_{p^i}`; `PSL2.card_G0_le`: `|G0 i| ≤ |PGL₂(p^i)|`;
* `PSL2.pglConj c`: the automorphism of `G` induced by conjugation with `c ∈ PGL(2, F)`
  (`ι(G)` is normal in `PGL(2, F)`);
* `PSL2.not_isSolvable_PSL`, `PSL2.not_isSolvable_PGL`: `PSL₂(q₀)`, `PGL₂(q₀)` are not solvable
  for `q₀ ≥ 4`;
* **`PSL2.overgroup`** (`L2Data.overgroup`, [Hu, II.8.27]): a proper subgroup `M` of `PSL₂(p^k)`
  containing a subgroup isomorphic to `PSL₂(p^j)` or `PGL₂(p^j)` (`p^j ≥ 4`) is carried by an
  automorphism of `G` (conjugation in `PGL₂(q)`) into `G0 i` for some `1 ≤ i ∣ k`, `i < k`,
  `p^i ≥ 4`, with index `1` or `2`. Proof: Sylow-`p` of `M` has order `≥ p^j ≥ 4`; the vendored
  Huppert II.8.23 / II.8.26 analysis leaves (by solvability and orders) only the subfield branches,
  which come with a `SubfieldConjugacyWitness`.
-/

open MulAction OnePoint Polynomial Matrix.ProjectiveSpecialLinearGroup
open CFSG.Glauberman.Dickson
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-! ### The subfield `𝔽_{p^i}` -/

/-- The subfield `{x : x^{p^i} = x}` of `F`, `p = char F`. -/
def subfieldPow (i : ℕ) : Subfield F :=
  haveI : Fact (ringChar F).Prime := ⟨CharP.char_is_prime F (ringChar F)⟩
  haveI := ringChar.charP F
  RingHom.eqLocusField (iterateFrobenius F (ringChar F) i) (RingHom.id F)

theorem mem_subfieldPow_iff {i : ℕ} {x : F} : x ∈ subfieldPow i ↔ x ^ (ringChar F ^ i) = x :=
  Iff.rfl

/-- `𝔽_{p^i}` is the only subfield with `p^i` elements (`i ≥ 1`). -/
theorem eq_subfieldPow_of_card {i : ℕ} (hi : i ≠ 0) (K : Subfield F)
    (hK : Nat.card K = ringChar F ^ i) : K = subfieldPow i := by
  classical
  have hp := (CharP.char_is_prime F (ringChar F)).one_lt
  have hn : 1 < ringChar F ^ i := Nat.one_lt_pow hi hp
  have hle : K ≤ subfieldPow i := by
    intro x hx
    rw [mem_subfieldPow_iff]
    have := Fintype.ofFinite K
    have h := FiniteField.pow_card (⟨x, hx⟩ : K)
    rw [Fintype.card_eq_nat_card, hK] at h
    exact congrArg Subtype.val h
  set P : F[X] := X ^ (ringChar F ^ i) - X
  have hP0 : P ≠ 0 := X_pow_sub_X_ne_zero hn
  have hsub : ((subfieldPow i : Subfield F) : Set F) ⊆ (P.roots.toFinset : Set F) := by
    intro x hx
    simp only [Finset.mem_coe, Multiset.mem_toFinset, mem_roots hP0, IsRoot, P, eval_sub,
      eval_pow, eval_X]
    rw [mem_subfieldPow_iff.mp hx, sub_self]
  have hcard : ((subfieldPow i : Subfield F) : Set F).ncard ≤ ringChar F ^ i := by
    calc ((subfieldPow i : Subfield F) : Set F).ncard ≤ (P.roots.toFinset : Set F).ncard :=
          Set.ncard_le_ncard hsub (Finset.finite_toSet _)
      _ = P.roots.toFinset.card := Set.ncard_coe_finset _
      _ ≤ Multiset.card P.roots := Multiset.toFinset_card_le _
      _ ≤ P.natDegree := card_roots' P
      _ = ringChar F ^ i := natDegree_X_pow_sub_X hn
  apply le_antisymm hle
  have hK' : ((K : Subfield F) : Set F).ncard = ringChar F ^ i := by
    rw [← hK, ← Nat.card_coe_set_eq]; rfl
  have := Set.eq_of_subset_of_ncard_le (s := (K : Set F))
    (t := ((subfieldPow i : Subfield F) : Set F)) hle
    (by rw [hK']; exact hcard) (Set.toFinite _)
  intro x hx
  have hx' : x ∈ ((subfieldPow i : Subfield F) : Set F) := hx
  rw [← this] at hx'
  exact hx'

/-! ### Subfield subgroups -/

/-- `G ∩ PGL₂(K)`: elements of `PSL₂(F)` whose image in `PGL₂(F)` comes from `PGL₂(K)`. -/
def subfieldSubgroup (K : Subfield F) : Subgroup PSL(2, F) :=
  (h826_pglMap K.subtype).range.comap h826_pslToPGL

/-- The subfield subgroup `G0 i = G ∩ PGL₂(p^i)`. -/
def G0 (i : ℕ) : Subgroup PSL(2, F) := subfieldSubgroup (subfieldPow i)

theorem mem_subfieldSubgroup_iff {K : Subfield F} {x : PSL(2, F)} :
    x ∈ subfieldSubgroup K ↔ ∃ y, h826_pglMap K.subtype y = h826_pslToPGL x := Iff.rfl

/-- `|G ∩ PGL₂(K)| ≤ |PGL₂(K)|`. -/
theorem card_subfieldSubgroup_le (K : Subfield F) :
    Nat.card (subfieldSubgroup K) ≤ Nat.card (Matrix.ProjGenLinGroup (Fin 2) K) := by
  have := Fintype.ofFinite K
  calc Nat.card (subfieldSubgroup K) = Nat.card ((subfieldSubgroup K).map h826_pslToPGL) :=
        (Subgroup.card_map_of_injective h826_pslToPGL_injective).symm
    _ ≤ Nat.card (h826_pglMap K.subtype).range :=
        Subgroup.card_le_of_le (Subgroup.map_comap_le _ _)
    _ ≤ Nat.card (Matrix.ProjGenLinGroup (Fin 2) K) := by
        exact Nat.card_le_card_of_surjective _ (h826_pglMap K.subtype).rangeRestrict_surjective

/-! ### Conjugation by `PGL₂(F)` -/

theorem pslToPGL_range_normal : (h826_pslToPGL (K := F)).range.Normal := by
  constructor
  rintro _ ⟨x, rfl⟩ c
  obtain ⟨A, rfl⟩ := mk_surjective x
  obtain ⟨C, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective c
  have hdet : ((C : Matrix (Fin 2) (Fin 2) F) * (A : Matrix (Fin 2) (Fin 2) F) *
      ((C⁻¹ : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F)).det = 1 := by
    rw [Matrix.det_mul, Matrix.det_mul, A.2, mul_one, ← Matrix.det_mul, ← Units.val_mul,
      mul_inv_cancel, Units.val_one, Matrix.det_one]
  refine ⟨mk ⟨_, hdet⟩, ?_⟩
  refine (h826_pslToPGL_mk (⟨_, hdet⟩ : SL(2, F))).trans ?_
  refine Eq.trans ?_ (congrArg (fun z => Matrix.ProjGenLinGroup.mk C * z *
    (Matrix.ProjGenLinGroup.mk C)⁻¹) (h826_pslToPGL_mk A).symm)
  rw [← map_inv, ← map_mul, ← map_mul]
  congr 1
  ext i j
  rfl

/-- The automorphism of `PSL₂(F)` induced by conjugation with `c ∈ PGL₂(F)`. -/
def pglConj (c : Matrix.ProjGenLinGroup (Fin 2) F) : PSL(2, F) ≃* PSL(2, F) :=
  haveI := pslToPGL_range_normal (F := F)
  (MonoidHom.ofInjective h826_pslToPGL_injective).trans
    ((MulAut.conjNormal c).trans (MonoidHom.ofInjective h826_pslToPGL_injective).symm)

theorem pslToPGL_pglConj (c : Matrix.ProjGenLinGroup (Fin 2) F) (x : PSL(2, F)) :
    h826_pslToPGL (pglConj c x) = c * h826_pslToPGL x * c⁻¹ := by
  haveI := pslToPGL_range_normal (F := F)
  have h := MonoidHom.apply_ofInjective_symm h826_pslToPGL_injective
    ((MulAut.conjNormal c) ((MonoidHom.ofInjective h826_pslToPGL_injective) x))
  rw [MulAut.conjNormal_apply, MonoidHom.ofInjective_apply] at h
  exact h

/-! ### Nonsolvability -/

theorem not_isSolvable_PSL (K : Type*) [Field K] [Fintype K] (hK : 4 ≤ Fintype.card K) :
    ¬ Group.IsSolvable PSL(2, K) := by
  have h4 : 4 ≤ Nat.card K := by rwa [Nat.card_eq_fintype_card]
  haveI : Group.IsPerfect SL(2, K) := (Group.isPerfect_def).mpr
    (Matrix.SpecialLinearGroup.commutator_eq_top_of_four_le_natCard h4)
  haveI := (Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard
    (ι := Fin 2) h4).toNontrivial
  exact Group.IsPerfect.not_isSolvable PSL(2, K)

theorem not_isSolvable_PGL (K : Type*) [Field K] [Fintype K] (hK : 4 ≤ Fintype.card K) :
    ¬ Group.IsSolvable (Matrix.ProjGenLinGroup (Fin 2) K) := by
  intro h
  exact not_isSolvable_PSL K hK
    (Group.isSolvable_of_isSolvable_injective (f := h826_pslToPGL) h826_pslToPGL_injective)

/-! ### Orders -/

theorem coprime_pow_pow_sub_one {p a b : ℕ} (hp : p.Prime) (ha : a ≠ 0) (hb : b ≠ 0) :
    Nat.Coprime (p ^ a) (p ^ b - 1) := by
  apply Nat.Coprime.pow_left
  rw [hp.coprime_iff_not_dvd]
  intro h
  have h1 : p ∣ p ^ b := dvd_pow_self p hb
  have hpb : 1 ≤ p ^ b := Nat.one_le_pow _ _ hp.pos
  have := Nat.dvd_sub h1 h
  rw [Nat.sub_sub_self hpb] at this
  exact hp.one_lt.ne' (Nat.dvd_one.mp this)

theorem card_PSL_galois (p m : ℕ) [Fact p.Prime] (hm : m ≠ 0) :
    Nat.card PSL(2, GaloisField p m) * Nat.gcd 2 (p ^ m - 1) = p ^ m * (p ^ (2 * m) - 1) := by
  classical
  letI := Fintype.ofFinite (GaloisField p m)
  have h := card_PSL (F := GaloisField p m)
  rw [GaloisField.fintype_card p m hm, ← pow_mul, mul_comm m 2] at h
  exact h

theorem card_PGL_of_card (K : Type*) [Field K] [Fintype K] {p m : ℕ}
    (hK : Fintype.card K = p ^ m) :
    Nat.card (Matrix.ProjGenLinGroup (Fin 2) K) = p ^ m * (p ^ (2 * m) - 1) := by
  rw [TauCeti.natCard_PGL_fin_two, hK]
  have h1 : 1 ≤ p ^ m ∨ p ^ m = 0 := by omega
  rcases h1 with h1 | h1
  · rw [show 2 * m = m * 2 by ring, pow_mul, Nat.mul_sub, mul_one, ← pow_succ']
  · rw [h1]; simp

/-- `p^j ∣ |H|` for `H ≅ PSL₂(p^j)` or `PGL₂(p^j)`. -/
theorem pow_dvd_card_of_iso {p j : ℕ} [hp : Fact p.Prime] (hj : j ≠ 0) {H : Type*} [Group H]
    (hH : Nonempty (H ≃* PSL(2, GaloisField p j)) ∨
      Nonempty (H ≃* Matrix.ProjGenLinGroup (Fin 2) (GaloisField p j))) :
    p ^ j ∣ Nat.card H := by
  classical
  rcases hH with hH | hH <;> obtain ⟨e⟩ := hH
  · rw [Nat.card_congr e.toEquiv]
    have h := card_PSL_galois p j hj
    have hcop : Nat.Coprime (p ^ j) (Nat.gcd 2 (p ^ j - 1)) :=
      Nat.Coprime.coprime_dvd_right (Nat.gcd_dvd_right _ _)
        (coprime_pow_pow_sub_one hp.out hj hj)
    exact hcop.dvd_of_dvd_mul_right ⟨_, h⟩
  · rw [Nat.card_congr e.toEquiv]
    letI := Fintype.ofFinite (GaloisField p j)
    rw [card_PGL_of_card (GaloisField p j) (GaloisField.fintype_card p j hj)]
    exact dvd_mul_right _ _

/-! ### Solvability of the small Dickson types -/

/-! ### Dickson, overgroup form -/

/-- **`L2Data.overgroup`** ([Hu, II.8.27]). -/
theorem overgroup {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k) {j : ℕ}
    (hj : 1 ≤ j) (hj4 : 4 ≤ p ^ j) (H M : Subgroup PSL(2, F)) (hHM : H ≤ M) (hM : M ≠ ⊤)
    (hH : Nonempty (H ≃* PSL(2, GaloisField p j)) ∨
      Nonempty (H ≃* Matrix.ProjGenLinGroup (Fin 2) (GaloisField p j))) :
    ∃ σ : PSL(2, F) ≃* PSL(2, F), ∃ i : ℕ, 1 ≤ i ∧ i ∣ k ∧ i < k ∧ 4 ≤ p ^ i ∧
      M.map σ.toMonoidHom ≤ G0 (F := F) i ∧
      (M.map σ.toMonoidHom = G0 i ∨ Nat.card (G0 (F := F) i) = 2 * Nat.card M) := by
  classical
  have hj0 : j ≠ 0 := by omega
  have hk : k ≠ 0 := by
    rintro rfl
    have := Fintype.one_lt_card (α := F)
    rw [hF, pow_zero] at this
    omega
  have hpF : ringChar F = p := ringChar_eq_of_card hF hk
  have hFn : Nat.card F = p ^ k := by rw [Nat.card_eq_fintype_card, hF]
  -- `M` is not solvable
  have hHns : ¬ Group.IsSolvable H := by
    letI := Fintype.ofFinite (GaloisField p j)
    have h4 : 4 ≤ Fintype.card (GaloisField p j) := by rw [GaloisField.fintype_card p j hj0]; exact hj4
    rcases hH with hH | hH <;> obtain ⟨e⟩ := hH
    · exact Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PSL _ h4)
    · exact Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PGL _ h4)
  have hMns : ¬ Group.IsSolvable M := fun h =>
    hHns (Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion hHM)
      (Subgroup.inclusion_injective hHM))
  -- `p^j ∣ |M|`
  have hpjM : p ^ j ∣ Nat.card M := by
    have h1 := pow_dvd_card_of_iso hj0 hH
    exact h1.trans (Subgroup.card_dvd_of_le hHM)
  -- Sylow `p` of `M`
  let P : Sylow p M := default
  obtain ⟨m, hPm⟩ := P.isPGroup'.exists_card_eq
  have hjm : p ^ j ∣ p ^ m := hPm ▸ P.pow_dvd_card_of_pow_dvd_card hpjM
  have hpm4 : 4 ≤ p ^ m := hj4.trans (Nat.le_of_dvd (pow_pos hp.out.pos m) hjm)
  have hP1 : Nat.card P ≠ 1 := by rw [hPm]; omega
  -- the subfield branch
  have key : ∃ m' : ℕ, m' ≠ 0 ∧ m' ∣ k ∧ Nonempty (SubfieldConjugacyWitness p m' M) ∧
      ((2 * m' ∣ k ∧ Nonempty (M ≃* Matrix.ProjGenLinGroup (Fin 2) (GaloisField p m'))) ∨
        Nonempty (M ≃* PSL(2, GaloisField p m'))) := by
    by_cases hN : Subgroup.normalizer (P : Set M) = (P : Subgroup M)
    · exfalso
      rcases huppert_II_8_23_dickson_case_p_part_normalizer_self hFn M P hPm (by omega) hN with
        ⟨-, hel⟩ | ⟨h2, -⟩ | ⟨h3, -⟩
      · apply hMns
        haveI : IsMulCommutative M := hel.toIsMulCommutative
        exact Group.isSolvable_of_comm fun a b => IsMulCommutative.is_comm.comm a b
      · omega
      · omega
    · rcases huppert_II_8_26_dickson_case_p_part_normalizer_large_with_subfield hFn M P hP1 hN
        with ⟨m', t, -, -, E, C, hE, hEel, -, hC, -, -, hEC⟩ | ⟨m', h3, -, ⟨e⟩⟩ |
          ⟨m', hm', hmf, he, hw⟩ | ⟨m', hm', hmf, he, hw⟩
      · exfalso
        apply hMns
        haveI : IsMulCommutative E := hEel.toIsMulCommutative
        exact Group.isSolvable_of_normal_comm_of_isCyclic (fun a b => IsMulCommutative.is_comm.comm a b) hC
          hEC
      · exfalso
        have hp3 : p = 3 := by
          rcases m' with _ | m'
          · simp at h3
          · have := (Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_three).mp
              (by rw [← h3]; exact dvd_pow_self p (Nat.succ_ne_zero m'))
            exact this
        subst hp3
        have h60 : Nat.card M = 60 := by
          rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup]; simp [Nat.factorial]
        rw [h60] at hpjM
        have h9 : 9 ∣ 3 ^ j := by
          have hj2 : 2 ≤ j := by
            by_contra h; push_neg at h
            interval_cases j; omega
          exact (pow_dvd_pow 3 hj2).trans (by norm_num)
        have := h9.trans hpjM
        omega
      · exact ⟨m', hm', (dvd_mul_left m' 2).trans hmf, hw, Or.inl ⟨hmf, he⟩⟩
      · exact ⟨m', hm', hmf, hw, Or.inr he⟩
  obtain ⟨m', hm', hmk, ⟨W⟩, hiso⟩ := key
  have hK : W.K = subfieldPow m' := eq_subfieldPow_of_card hm' W.K (by rw [W.card_eq, hpF])
  set X := p ^ m' * (p ^ (2 * m') - 1) with hX
  -- `|G0 m'| ≤ |PGL₂(p^m')|`
  have hG0le : Nat.card (G0 (F := F) m') ≤ X := by
    haveI : Fintype (subfieldPow (F := F) m') := Fintype.ofFinite _
    have := card_subfieldSubgroup_le (subfieldPow (F := F) m')
    rw [card_PGL_of_card (subfieldPow (F := F) m') (p := p) (m := m') (by
      rw [Fintype.card_eq_nat_card, ← hK, W.card_eq])] at this
    exact this
  -- `|M| · d = X` or `|M| = X`
  have hMX : (Nat.card M = X ∧ 2 * m' ∣ k) ∨
      Nat.card M * Nat.gcd 2 (p ^ m' - 1) = X := by
    rcases hiso with ⟨hmf, ⟨e⟩⟩ | he
    · left
      refine ⟨?_, hmf⟩
      rw [Nat.card_congr e.toEquiv]
      letI := Fintype.ofFinite (GaloisField p m')
      rw [card_PGL_of_card (GaloisField p m') (GaloisField.fintype_card p m' hm')]
    · right
      obtain ⟨e⟩ := he
      rw [Nat.card_congr e.toEquiv, card_PSL_galois p m' hm']
  have hMdvd : Nat.card M ∣ X := by
    rcases hMX with ⟨h, -⟩ | h
    · rw [h]
    · rw [← h]; exact dvd_mul_right _ _
  -- the containment
  have hle : M.map (pglConj W.conjugator).toMonoidHom ≤ G0 (F := F) m' := by
    rintro _ ⟨x, hx, rfl⟩
    show pglConj W.conjugator x ∈ subfieldSubgroup (subfieldPow m')
    rw [← hK]
    refine ⟨W.phi ⟨x, hx⟩, ?_⟩
    rw [W.map_phi, pslToPGL_pglConj]
  have hcardM : Nat.card (M.map (pglConj W.conjugator).toMonoidHom) = Nat.card M :=
    Subgroup.card_map_of_injective (MulEquiv.injective _)
  refine ⟨pglConj W.conjugator, m', Nat.one_le_iff_ne_zero.mpr hm', hmk, ?_, ?_, hle, ?_⟩
  · -- `m' < k`
    rcases hMX with ⟨-, h2⟩ | h
    · have := Nat.le_of_dvd (Nat.pos_of_ne_zero hk) h2
      omega
    · have hle' := Nat.le_of_dvd (Nat.pos_of_ne_zero hk) hmk
      rcases lt_or_eq_of_le hle' with hlt | heq
      · exact hlt
      · exfalso
        apply hM
        apply Subgroup.eq_top_of_card_eq
        have hG := card_PSL (F := F)
        rw [hF, ← pow_mul, mul_comm k 2, ← heq] at hG
        have hpos : 0 < Nat.gcd 2 (p ^ m' - 1) := Nat.gcd_pos_of_pos_left _ two_pos
        exact Nat.eq_of_mul_eq_mul_right hpos (h.trans hG.symm)
  · -- `4 ≤ p^m'`
    have h1 := hpjM.trans hMdvd
    have h2 := (coprime_pow_pow_sub_one hp.out hj0 (by omega : 2 * m' ≠ 0)).dvd_of_dvd_mul_right h1
    exact hj4.trans (Nat.le_of_dvd (pow_pos hp.out.pos _) h2)
  · -- index `1` or `2`
    have hdvd : Nat.card M ∣ Nat.card (G0 (F := F) m') :=
      hcardM ▸ Subgroup.card_dvd_of_le hle
    obtain ⟨c, hc⟩ := hdvd
    have hMpos : 0 < Nat.card M := Nat.card_pos
    have hc0 : 0 < c := by
      rcases Nat.eq_zero_or_pos c with h | h
      · rw [h, mul_zero] at hc
        exact absurd hc (Nat.card_pos (α := G0 (F := F) m')).ne'
      · exact h
    have hc2 : c ≤ 2 := by
      rcases hMX with ⟨h, -⟩ | h
      · have : Nat.card M * c ≤ Nat.card M * 1 := by rw [← hc, mul_one, h]; exact hG0le
        have := Nat.le_of_mul_le_mul_left this hMpos
        omega
      · have hd := gcd_two_le (p ^ m' - 1)
        have : Nat.card M * c ≤ Nat.card M * 2 := by
          rw [← hc]
          calc Nat.card (G0 (F := F) m') ≤ X := hG0le
            _ = Nat.card M * Nat.gcd 2 (p ^ m' - 1) := h.symm
            _ ≤ Nat.card M * 2 := Nat.mul_le_mul_left _ hd
        exact Nat.le_of_mul_le_mul_left this hMpos
    interval_cases c
    · left
      exact Subgroup.eq_of_le_of_card_ge hle (by rw [hcardM, hc, mul_one])
    · right
      rw [hc, mul_comm]

end PSL2

end
