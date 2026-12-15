/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Small

/-!
# `U₃(2^k)`, `q = 2^k`: maximal solvable subgroups and the subgroups `gsK D`

Group-theoretic tools for the analysis of the even order maximal solvable subgroups of `U₃(q)`:
* generic conjugation and order helpers; `gsF`, the set of solvable subgroups (maximality in it
  is being a maximal solvable subgroup);
* `G` is not solvable, solvable coatoms are maximal solvable, existence of maximal solvable
  overgroups and of coatoms;
* the subgroups `gsK D = M2C × e⁻¹(D) ≤ M2` for `D ≤ L₂(q)` (`e : M2L ≃* PSL₂(q)` fixed), their
  orders, solvability, conjugation by `M2L`, and the elementwise lemmas.

The graph `Γ_x` of condition (1♮) for `F = SLV` is in `OS/S6/U3EvenRep/GammaSlvBase.lean`.
-/

open Subgroup (conjugateBy isCoatom_conjugateBy_iff isSolvable_conjugateBy_iff mem_conjugateBy)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

/-- A `Fintype` structure on `GaloisField 2 k` (local instance of the `GammaSlv*` files). -/
noncomputable def gsFT (k : ℕ) : Fintype (GaloisField 2 k) := Fintype.ofFinite _

/-- A `DecidableEq` structure on `GaloisField 2 k` (local instance of the `GammaSlv*` files). -/
noncomputable def gsDE (k : ℕ) : DecidableEq (GaloisField 2 k) := Classical.decEq _

attribute [local instance] gsFT gsDE

variable {G : Type} [Group G]

/-! ### Generic helpers -/

/-- The family `SLV`. -/
abbrev gsF : Set (Subgroup G) := {H : Subgroup G | Group.IsSolvable H}

lemma gs_two_mul_dvd {n p : ℕ} (hn : Even n) (hp : p ∣ n) (hpo : Odd p) : 2 * p ∣ n :=
  Nat.Coprime.mul_dvd_of_dvd_of_dvd (Nat.coprime_two_left.mpr hpo) (even_iff_two_dvd.mp hn) hp

lemma gs_mem_conjS_inv {g x : G} {H : Subgroup G} : x ∈ conjugateBy g⁻¹ H ↔ g * x * g⁻¹ ∈ H := by
  rw [mem_conjugateBy, inv_inv]

lemma gs_conj_mem_conjS {g x : G} {H : Subgroup G} : g * x * g⁻¹ ∈ conjugateBy g H ↔ x ∈ H := by
  rw [mem_conjugateBy]; simp [mul_assoc]

lemma gs_conjS_le_iff {g : G} {H K : Subgroup G} : conjugateBy g H ≤ K ↔ H ≤ conjugateBy g⁻¹ K := by
  constructor
  · intro h x hx
    exact gs_mem_conjS_inv.mpr (h (gs_conj_mem_conjS.mpr hx))
  · intro h x hx
    rw [mem_conjugateBy] at hx
    have := gs_mem_conjS_inv.mp (h hx)
    simpa [mul_assoc] using this

/-- In a group of odd order there is no element of even order. -/
lemma gs_eq_one_of_orderOf_dvd_two {x : G} {n : ℕ} (hn : Odd n) (h1 : orderOf x ∣ n)
    (h2 : orderOf x ∣ 2) : x = 1 := by
  have h3 : orderOf x ∣ Nat.gcd 2 n := Nat.dvd_gcd h2 h1
  rw [Nat.coprime_two_left.mpr hn] at h3
  exact orderOf_eq_one_iff.mp (Nat.dvd_one.mp h3)

lemma gs_eq_one_of_coprime {x : G} {a b : ℕ} (hab : Nat.Coprime a b) (ha : orderOf x ∣ a)
    (hb : orderOf x ∣ b) : x = 1 :=
  orderOf_eq_one_iff.mp (Nat.dvd_one.mp (hab ▸ Nat.dvd_gcd ha hb))

/-! ### Maximal solvable subgroups and coatoms -/

section Std

variable {k : ℕ} (S : U3EvenStd G k)
include S

lemma gs_F_card : Fintype.card (GaloisField 2 k) = 2 ^ k :=
  GaloisField.fintype_card 2 k (std_k_ne_zero S)

lemma gs_F_four : 4 ≤ Fintype.card (GaloisField 2 k) := (gs_F_card S) ▸ std_four_le S

lemma gs_F_char : ringChar (GaloisField 2 k) = 2 :=
  ringChar_eq_of_card (p := 2) (gs_F_card S) (std_k_ne_zero S)

/-- The fixed isomorphism `e : M2L ≃* L₂(q)`. -/
noncomputable def gsE : S.M2L ≃* PSL(2, GaloisField 2 k) := S.M2L_iso.some

lemma gs_not_solvable_M2L : ¬ Group.IsSolvable S.M2L :=
  Group.not_isSolvable_of_mulEquiv (gsE S) (not_isSolvable_PSL _ (gs_F_four S))

/-- `G` is not solvable. -/
lemma gs_not_solvable_top : ¬ Group.IsSolvable (⊤ : Subgroup G) := fun h =>
  gs_not_solvable_M2L S (Subgroup.isSolvable_of_le le_top h)

lemma gs_ne_top {V : Subgroup G} (hV : Group.IsSolvable V) : V ≠ ⊤ := by
  rintro rfl; exact gs_not_solvable_top S hV

/-- A solvable coatom is maximal solvable. -/
lemma gs_max_of_coatom {M : Subgroup G} (hM : IsCoatom M) (hs : Group.IsSolvable M) :
    Maximal (· ∈ (gsF : Set (Subgroup G))) M := by
  refine ⟨hs, fun W hW hMW => ?_⟩
  rcases hMW.lt_or_eq with hlt | h
  · exact absurd (hM.2 W hlt) (gs_ne_top S hW)
  · exact h ▸ le_rfl

lemma gs_max_eq {V W : Subgroup G} (hV : Maximal (· ∈ (gsF : Set (Subgroup G))) V)
    (hW : Group.IsSolvable W) (hVW : V ≤ W) : W = V :=
  le_antisymm (hV.2 hW hVW) hVW

lemma gs_exists_max [Finite G] {H : Subgroup G} (hH : Group.IsSolvable H) :
    ∃ V, H ≤ V ∧ Maximal (· ∈ (gsF : Set (Subgroup G))) V := by
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  obtain ⟨L, hHL, hmax⟩ :=
    Finite.exists_le_maximal (p := fun T : Subgroup G => Group.IsSolvable T) hH
  exact ⟨L, hHL, hmax⟩

lemma gs_exists_coatom [Finite G] {H : Subgroup G} (hH : H ≠ ⊤) : ∃ M, IsCoatom M ∧ H ≤ M :=
  (eq_top_or_exists_le_coatom H).resolve_left hH

lemma gs_isSolvable_M1 (g : G) : Group.IsSolvable (conjugateBy g S.M1) :=
  isSolvable_conjugateBy_iff.mpr S.M1_solvable

lemma gs_isSolvable_M3 (g : G) : Group.IsSolvable (conjugateBy g S.M3) :=
  isSolvable_conjugateBy_iff.mpr S.M3_solvable

lemma gs_max_M1 (g : G) : Maximal (· ∈ (gsF : Set (Subgroup G))) (conjugateBy g S.M1) :=
  gs_max_of_coatom S (isCoatom_conjugateBy_iff.mpr S.M1_coatom) (gs_isSolvable_M1 S g)

lemma gs_max_M3 (g : G) : Maximal (· ∈ (gsF : Set (Subgroup G))) (conjugateBy g S.M3) :=
  gs_max_of_coatom S (isCoatom_conjugateBy_iff.mpr S.M3_coatom) (gs_isSolvable_M3 S g)

/-! ### The subgroups `gsK D = M2C × e⁻¹(D)` -/

/-- `π_L : M2 → L₂(q)`. -/
noncomputable def gsPL : S.M2 →* PSL(2, GaloisField 2 k) := (gsE S).toMonoidHom.comp (m2L S)

/-- `M2C × e⁻¹(D) ≤ M2`. -/
noncomputable def gsK (D : Subgroup PSL(2, GaloisField 2 k)) : Subgroup G :=
  (D.comap (gsPL S)).map S.M2.subtype

lemma mem_gsK {D : Subgroup PSL(2, GaloisField 2 k)} {z : G} :
    z ∈ gsK S D ↔ ∃ h : z ∈ S.M2, gsPL S ⟨z, h⟩ ∈ D := by
  constructor
  · rintro ⟨w, hw, rfl⟩
    exact ⟨w.2, hw⟩
  · rintro ⟨h, hz⟩
    exact ⟨⟨z, h⟩, hz, rfl⟩

lemma gsK_le_M2 (D : Subgroup PSL(2, GaloisField 2 k)) : gsK S D ≤ S.M2 :=
  Subgroup.map_subtype_le _

lemma gsK_mono {D D' : Subgroup PSL(2, GaloisField 2 k)} (h : D ≤ D') : gsK S D ≤ gsK S D' :=
  Subgroup.map_mono (Subgroup.comap_mono h)

/-- The decomposition of `c l` (`c ∈ M2C`, `l ∈ M2L`). -/
lemma gs_m2Equiv_symm {c l : G} (hc : c ∈ S.M2C) (hl : l ∈ S.M2L) (h : c * l ∈ S.M2) :
    (m2Equiv S).symm ⟨c * l, h⟩ = (⟨c, hc⟩, ⟨l, hl⟩) := by
  rw [MulEquiv.symm_apply_eq]
  exact Subtype.ext (m2Equiv_apply S (⟨c, hc⟩, ⟨l, hl⟩)).symm

lemma gs_m2L_mul {c l : G} (hc : c ∈ S.M2C) (hl : l ∈ S.M2L) (h : c * l ∈ S.M2) :
    m2L S ⟨c * l, h⟩ = ⟨l, hl⟩ := by
  show ((m2Equiv S).symm ⟨c * l, h⟩).2 = _
  rw [gs_m2Equiv_symm S hc hl h]

lemma gs_m2L_of_L {l : G} (hl : l ∈ S.M2L) (h : l ∈ S.M2) : m2L S ⟨l, h⟩ = ⟨l, hl⟩ := by
  have h' : 1 * l ∈ S.M2 := by rwa [one_mul]
  have := gs_m2L_mul S S.M2C.one_mem hl h'
  simp only [one_mul] at this
  exact this

lemma gs_m2L_of_C {c : G} (hc : c ∈ S.M2C) (h : c ∈ S.M2) : m2L S ⟨c, h⟩ = 1 := by
  have h' : c * 1 ∈ S.M2 := by rwa [mul_one]
  have := gs_m2L_mul S hc S.M2L.one_mem h'
  simp only [mul_one] at this
  rw [this]; rfl

lemma gs_gsPL_of_L {l : G} (hl : l ∈ S.M2L) (h : l ∈ S.M2) :
    gsPL S ⟨l, h⟩ = gsE S ⟨l, hl⟩ := by
  show gsE S (m2L S ⟨l, h⟩) = _
  rw [gs_m2L_of_L S hl h]

lemma gs_gsPL_mul {c l : G} (hc : c ∈ S.M2C) (hl : l ∈ S.M2L) (h : c * l ∈ S.M2) :
    gsPL S ⟨c * l, h⟩ = gsE S ⟨l, hl⟩ := by
  show gsE S (m2L S ⟨c * l, h⟩) = _
  rw [gs_m2L_mul S hc hl h]

lemma M2C_le_gsK (D : Subgroup PSL(2, GaloisField 2 k)) : S.M2C ≤ gsK S D := by
  intro c hc
  refine (mem_gsK S).mpr ⟨S.M2C_le hc, ?_⟩
  show gsE S (m2L S ⟨c, S.M2C_le hc⟩) ∈ D
  rw [gs_m2L_of_C S hc, map_one]
  exact D.one_mem

lemma mem_gsK_iff {D : Subgroup PSL(2, GaloisField 2 k)} {z : G} :
    z ∈ gsK S D ↔ ∃ c ∈ S.M2C, ∃ l, ∃ hl : l ∈ S.M2L, z = c * l ∧ gsE S ⟨l, hl⟩ ∈ D := by
  constructor
  · intro hz
    obtain ⟨h, hD⟩ := (mem_gsK S).mp hz
    obtain ⟨c, hc, l, hl, rfl⟩ := (mem_M2_iff S).mp h
    exact ⟨c, hc, l, hl, rfl, by rwa [gs_gsPL_mul S hc hl h] at hD⟩
  · rintro ⟨c, hc, l, hl, rfl, hD⟩
    have h : c * l ∈ S.M2 := S.M2.mul_mem (S.M2C_le hc) (S.M2L_le hl)
    exact (mem_gsK S).mpr ⟨h, by rwa [gs_gsPL_mul S hc hl h]⟩

/-- `Y ≤ M2` lies in `M2C × π_L(Y)`. -/
lemma le_gsK {Y : Subgroup G} (hY : Y ≤ S.M2) :
    Y ≤ gsK S ((Y.subgroupOf S.M2).map (gsPL S)) := fun y hy =>
  (mem_gsK S).mpr ⟨hY hy, ⟨⟨y, hY hy⟩, hy, rfl⟩⟩

lemma gs_comap_eq (D : Subgroup PSL(2, GaloisField 2 k)) :
    D.comap (gsPL S) =
      ((⊤ : Subgroup S.M2C).prod (D.map (gsE S).symm.toMonoidHom)).map (m2Equiv S).toMonoidHom := by
  ext w
  rw [Subgroup.mem_comap, Subgroup.mem_map_equiv, Subgroup.mem_prod]
  simp only [Subgroup.mem_top, true_and]
  rw [Subgroup.mem_map_equiv, MulEquiv.symm_symm]
  rfl

lemma card_gsK (D : Subgroup PSL(2, GaloisField 2 k)) :
    Nat.card (gsK S D) = Nat.card S.M2C * Nat.card D := by
  rw [gsK, Subgroup.card_map_of_injective S.M2.subtype_injective, gs_comap_eq,
    Subgroup.card_map_of_injective (m2Equiv S).injective,
    Nat.card_congr (Subgroup.prodEquiv _ _).toEquiv, Nat.card_prod, Subgroup.card_top,
    Subgroup.card_map_of_injective (gsE S).symm.injective]

lemma isSolvable_gsK {D : Subgroup PSL(2, GaloisField 2 k)} (hD : Group.IsSolvable D) :
    Group.IsSolvable (gsK S D) := by
  have := isSolvable_M2C S
  set DL : Subgroup S.M2L := D.map (gsE S).symm.toMonoidHom
  have hDLs : Group.IsSolvable DL :=
    Group.isSolvable_of_surjective (f := (D.equivMapOfInjective _ (gsE S).symm.injective).toMonoidHom)
      (MulEquiv.surjective _)
  have hP : Group.IsSolvable ↥((⊤ : Subgroup S.M2C).prod DL) :=
    Group.isSolvable_of_surjective (f := (Subgroup.prodEquiv _ _).symm.toMonoidHom)
      (MulEquiv.surjective _)
  have hK0s : Group.IsSolvable (D.comap (gsPL S)) := by
    rw [gs_comap_eq]
    exact Group.isSolvable_of_surjective
      (f := (m2Equiv S).toMonoidHom.subgroupMap ((⊤ : Subgroup S.M2C).prod DL))
      ((m2Equiv S).toMonoidHom.subgroupMap_surjective _)
  exact Group.isSolvable_of_surjective (f := S.M2.subtype.subgroupMap _)
    (S.M2.subtype.subgroupMap_surjective _)

/-- Conjugation by `l ∈ M2L` moves `gsK D` to `gsK (e(l) D e(l)⁻¹)`. -/
lemma gsK_conj_L {l : G} (hl : l ∈ S.M2L) (D : Subgroup PSL(2, GaloisField 2 k)) :
    conjugateBy l (gsK S D) = gsK S (conjugateBy (gsE S ⟨l, hl⟩) D) := by
  ext z
  rw [mem_conjugateBy, mem_gsK_iff, mem_gsK_iff]
  constructor
  · rintro ⟨c, hc, m, hm, hz, hD⟩
    refine ⟨c, hc, l * m * l⁻¹, S.M2L.mul_mem (S.M2L.mul_mem hl hm) (S.M2L.inv_mem hl), ?_, ?_⟩
    · have hcl : c * l = l * c := (S.M2C_comm c hc l hl)
      calc z = l * (l⁻¹ * z * l) * l⁻¹ := by group
        _ = l * (c * m) * l⁻¹ := by rw [hz]
        _ = c * (l * m * l⁻¹) := by
          rw [← mul_assoc, ← mul_assoc, ← hcl]; group
    · rw [mem_conjugateBy]
      have : (gsE S ⟨l, hl⟩)⁻¹ * gsE S ⟨l * m * l⁻¹, S.M2L.mul_mem (S.M2L.mul_mem hl hm)
          (S.M2L.inv_mem hl)⟩ * gsE S ⟨l, hl⟩ = gsE S ⟨m, hm⟩ := by
        rw [← map_inv, ← map_mul, ← map_mul]
        congr 1
        ext; simp [mul_assoc]
      rw [this]; exact hD
  · rintro ⟨c, hc, m, hm, hz, hD⟩
    refine ⟨c, hc, l⁻¹ * m * l, S.M2L.mul_mem (S.M2L.mul_mem (S.M2L.inv_mem hl) hm) hl, ?_, ?_⟩
    · have hcl : c * l⁻¹ = l⁻¹ * c := (S.M2C_comm c hc l⁻¹ (S.M2L.inv_mem hl))
      rw [hz, ← mul_assoc, ← mul_assoc, ← hcl]; group
    · rw [mem_conjugateBy] at hD
      have : gsE S ⟨l⁻¹ * m * l, S.M2L.mul_mem (S.M2L.mul_mem (S.M2L.inv_mem hl) hm) hl⟩ =
          (gsE S ⟨l, hl⟩)⁻¹ * gsE S ⟨m, hm⟩ * gsE S ⟨l, hl⟩ := by
        rw [← map_inv, ← map_mul, ← map_mul]
        rfl
      rw [this]; exact hD

/-- `gsK (lDl⁻¹)` is a conjugate of `gsK D`. -/
lemma gsK_conj (l : PSL(2, GaloisField 2 k)) (D : Subgroup PSL(2, GaloisField 2 k)) :
    ∃ g : G, gsK S (conjugateBy l D) = conjugateBy g (gsK S D) := by
  refine ⟨((gsE S).symm l : G), ?_⟩
  rw [gsK_conj_L S ((gsE S).symm l).2]
  simp

/-- An element of `gsK D` of order prime to `|D|` lies in `M2C`. -/
lemma gs_mem_C_of_coprime {D : Subgroup PSL(2, GaloisField 2 k)} {z : G} (hz : z ∈ gsK S D)
    (hcop : Nat.Coprime (orderOf z) (Nat.card D)) : z ∈ S.M2C := by
  obtain ⟨h, hD⟩ := (mem_gsK S).mp hz
  have h1 : orderOf (gsPL S ⟨z, h⟩) ∣ orderOf z := by
    have := orderOf_map_dvd (gsPL S) (⟨z, h⟩ : S.M2)
    rwa [Subgroup.orderOf_mk] at this
  have h2 : orderOf (gsPL S ⟨z, h⟩) ∣ Nat.card D := by
    have := Subgroup.orderOf_dvd_natCard D hD
    exact this
  have h3 := gs_eq_one_of_coprime hcop h1 h2
  have h4 : m2L S ⟨z, h⟩ = 1 := (gsE S).injective (by rw [map_one]; exact h3)
  have := m2C_mul_m2L S ⟨z, h⟩
  rw [h4] at this
  simp only [OneMemClass.coe_one, mul_one] at this
  rw [← this]; exact (m2C S ⟨z, h⟩).2

/-- Odd order elements of `gsK (l N l⁻¹)` lie in `gsK (l T l⁻¹)`. -/
lemma gs_mem_T_of_odd {l : PSL(2, GaloisField 2 k)} {z : G}
    (hz : z ∈ gsK S (conjugateBy l (monomial (GaloisField 2 k)))) (hodd : Odd (orderOf z)) :
    z ∈ gsK S (conjugateBy l (splitTorus (GaloisField 2 k))) := by
  obtain ⟨h, hD⟩ := (mem_gsK S).mp hz
  refine (mem_gsK S).mpr ⟨h, ?_⟩
  rw [mem_conjugateBy] at hD ⊢
  set u := l⁻¹ * gsPL S ⟨z, h⟩ * l
  by_contra hT
  have hu := mul_self_of_mem_monomial (gs_F_four S) hD hT
  have h1 : orderOf u ∣ orderOf z := by
    have e1 : orderOf u = orderOf (gsPL S ⟨z, h⟩) := by
      have := orderOf_conj l⁻¹ (gsPL S ⟨z, h⟩)
      rwa [inv_inv] at this
    rw [e1]
    have := orderOf_map_dvd (gsPL S) (⟨z, h⟩ : S.M2)
    rwa [Subgroup.orderOf_mk] at this
  have h2 : orderOf u ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact hu)
  have := gs_eq_one_of_orderOf_dvd_two hodd h1 h2
  exact hT (this ▸ (splitTorus _).one_mem)

end Std

end CDCompact.U3EvenRep
