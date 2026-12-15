/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.L2Class
import CDCompact.FiniteSimpleGroups.PSL2.L2Basic
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.OS.S1.Defs
import CDCompact.OS.Defs
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S5.Prop54
import CDCompact.OS.S5.Cor57
import CDCompact.OS.S5.Prop53
import CDCompact.OS.S3.Lemma31
import CDCompact.OS.S3.Examples.SLV
import CDCompact.OS.S6.L2Families

/-!
# [OS02, Lemma 6.3]: the abstract core

`Core63 G`: `G = L ⋊ A` with `A` of prime order, `S, T, B = S ⋊ T, N ≤ L` normalized by `A`,
`L₀ = C_L(A)`, the normalizers `N(A) = L₀ × A`, `N(T ⋊ A) = N ⋊ A`, `N(B ⋊ A) = B ⋊ A` (maximal),
the uniqueness of solvable overgroups (`solv_unique`), the Frobenius property of `B`, and the
counting inequality of [OS02, Lemma 5.2] in index form.

`Core63.not_inUPerm`: `(G, SLV) ∉ 𝒰` (chain level), by [OS02, Prop. 5.3] (`OS5.osProp53Perm`) with
`K₀ = B ⋊ A`, `K₁ = T ⋊ A`, `K₂ = A`. Condition (c): if `A < H ≤ T ⋊ A` and `H < H' < B ⋊ A`
with `H' ⊄ T ⋊ A`, then `H' ∩ S ≠ 1` (Frobenius), `H' ∩ T ≠ 1`; a critical `H'` would lie only in
the maximal member `B ⋊ A` (`solv_unique`), contradicting [OS02, Lemma 3.1(a)]; a conjugate of
`T ⋊ A` meets `L` in a `p'`-group; a conjugate of `A` is too small.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inf)
open CDCompact.OS5 CDCompact.OSChain

namespace CDCompact.RankOne

variable {G : Type} [Group G]

/-- The data of [OS02, Lemma 6.3] used by the proof. -/
structure Core63 (G : Type) [Group G] where
  L : Subgroup G
  A : Subgroup G
  S : Subgroup G
  T : Subgroup G
  B : Subgroup G
  N : Subgroup G
  L0 : Subgroup G
  L_normal : L.Normal
  L_inf_A : L ⊓ A = ⊥
  L_sup_A : L ⊔ A = ⊤
  A_prime : (Nat.card A).Prime
  B_le_L : B ≤ L
  N_le_L : N ≤ L
  S_le_B : S ≤ B
  T_le_B : T ≤ B
  S_inf_T : S ⊓ T = ⊥
  S_sup_T : S ⊔ T = B
  B_inf_N : B ⊓ N = T
  A_le_nrm_S : A ≤ Subgroup.normalizer (S : Set G)
  A_le_nrm_T : A ≤ Subgroup.normalizer (T : Set G)
  A_le_nrm_N : A ≤ Subgroup.normalizer (N : Set G)
  L0_eq : L ⊓ Subgroup.centralizer (A : Set G) = L0
  BA_coatom : IsCoatom (B ⊔ A)
  normalizer_BA : Subgroup.normalizer ((B ⊔ A : Subgroup G) : Set G) = B ⊔ A
  normalizer_TA : Subgroup.normalizer ((T ⊔ A : Subgroup G) : Set G) = N ⊔ A
  normalizer_A : Subgroup.normalizer (A : Set G) = L0 ⊔ A
  B_solvable : Group.IsSolvable B
  solv_unique : ∀ M : Subgroup G,
    Group.IsSolvable M → M ⊓ S ≠ ⊥ → M ⊓ T ≠ ⊥ → M ≤ B ⊔ A
  frobenius : ∀ X : Subgroup G, X ≤ B → X ⊓ S = ⊥ → X ⊓ T ≠ ⊥ → X ≤ T
  S_ne : S ≠ ⊥
  T_ne : T ≠ ⊥
  N_ne : N ≠ T
  coprime : (Nat.card S).Coprime (Nat.card T)
  count : T.index + (L0 ⊓ B).index + (L0 ⊓ N).index ≤ (L0 ⊓ T).index + L0.index + N.index

namespace Core63

variable (C : Core63 G)
include C

lemma L0_le_L : C.L0 ≤ C.L := C.L0_eq ▸ inf_le_left

lemma A_le_nrm_L0 : C.A ≤ Subgroup.normalizer (C.L0 : Set G) := by
  intro a ha
  rw [Subgroup.mem_normalizer_iff]
  intro h
  have hcomm : ∀ y ∈ C.L0, a * y = y * a := fun y hy => by
    rw [← C.L0_eq] at hy
    exact Subgroup.mem_centralizer_iff.mp hy.2 a ha
  constructor
  · intro hh
    rw [hcomm h hh, mul_inv_cancel_right]
    exact hh
  · intro hh
    have e : a * (a * h * a⁻¹) = a * h := by rw [hcomm _ hh]; group
    have e2 : a * h * a⁻¹ = h := mul_left_cancel e
    rwa [e2] at hh

lemma conj_mem_B {a : G} (ha : a ∈ C.A) {h : G} (hh : h ∈ C.B) : a * h * a⁻¹ ∈ C.B := by
  have hle : C.B ≤ C.B.comap (MulAut.conj a).toMonoidHom := by
    rw [← C.S_sup_T]
    refine sup_le (fun s hs => ?_) (fun t ht => ?_)
    · rw [C.S_sup_T]
      exact C.S_le_B ((Subgroup.mem_normalizer_iff.mp (C.A_le_nrm_S ha) s).mp hs)
    · rw [C.S_sup_T]
      exact C.T_le_B ((Subgroup.mem_normalizer_iff.mp (C.A_le_nrm_T ha) t).mp ht)
  exact hle hh

lemma A_le_nrm_B : C.A ≤ Subgroup.normalizer (C.B : Set G) := by
  intro a ha
  rw [Subgroup.mem_normalizer_iff]
  intro h
  refine ⟨C.conj_mem_B ha, fun hh => ?_⟩
  have := C.conj_mem_B (inv_mem ha) hh
  simpa [mul_assoc] using this

/-- `(X ⋊ A) ∩ L = X`. -/
lemma sup_inf_L {X : Subgroup G} (hX : X ≤ C.L) (hA : C.A ≤ Subgroup.normalizer (X : Set G)) : (X ⊔ C.A) ⊓ C.L = X := by
  refine le_antisymm (fun y ⟨hy, hyL⟩ => ?_) (le_inf le_sup_left hX)
  have hy' : y ∈ ((X ⊔ C.A : Subgroup G) : Set G) := hy
  rw [Subgroup.coe_mul_of_right_le_normalizer_left X C.A hA] at hy'
  obtain ⟨x, hx, a, ha, rfl⟩ := hy'
  have haL : a ∈ C.L := by
    have := C.L.mul_mem (C.L.inv_mem (hX hx)) hyL
    simpa using this
  have : a ∈ C.L ⊓ C.A := ⟨haL, ha⟩
  rw [C.L_inf_A, Subgroup.mem_bot] at this
  subst this
  simpa using hx

lemma sup_top {Y : Subgroup G} (hY : C.A ≤ Y) : Y ⊔ C.L = ⊤ :=
  top_le_iff.mp (C.L_sup_A ▸ sup_le le_sup_right (hY.trans le_sup_left))

lemma relIndex_L {Y : Subgroup G} (hY : C.A ≤ Y) : C.L.relIndex Y = Nat.card C.A := by
  haveI := C.L_normal
  have h1 : C.L.relIndex Y = C.L.index := by
    rw [← Subgroup.relIndex_sup_right, C.sup_top hY, Subgroup.relIndex_top_right]
  have h2 : C.L.relIndex C.A = C.L.index := by
    rw [← Subgroup.relIndex_sup_right, C.sup_top le_rfl, Subgroup.relIndex_top_right]
  have h3 := Subgroup.relIndex_mul_card C.L C.A
  rw [C.L_inf_A, Subgroup.card_bot, mul_one] at h3
  rw [h1, ← h2, h3]

lemma card_eq {Y : Subgroup G} (hY : C.A ≤ Y) : Nat.card Y = Nat.card ↥(Y ⊓ C.L) * Nat.card C.A := by
  have h := Subgroup.relIndex_mul_card C.L Y
  rw [C.relIndex_L hY, inf_comm] at h
  rw [← h, mul_comm]

variable [Finite G]

lemma index_inf {Y : Subgroup G} (hY : C.A ≤ Y) : (Y ⊓ C.L).index = Y.index * Nat.card C.A := by
  have h1 := Subgroup.index_mul_card Y
  have h2 := Subgroup.index_mul_card (Y ⊓ C.L)
  rw [C.card_eq hY] at h1
  have hpos : 0 < Nat.card ↥(Y ⊓ C.L) := Nat.card_pos
  apply Nat.eq_of_mul_eq_mul_right hpos
  rw [h2, ← h1]
  ring

lemma index_L : C.L.index = Nat.card C.A := by
  rw [← Subgroup.relIndex_top_right]
  exact C.relIndex_L le_top

lemma card_A_lt_index_B : Nat.card C.A < C.B.index := by
  have h := Subgroup.relIndex_mul_index C.B_le_L
  rw [C.index_L] at h
  have hne : C.B.relIndex C.L ≠ 1 := by
    rw [Ne, Subgroup.relIndex_eq_one]
    intro hLB
    have : C.B = C.L := le_antisymm C.B_le_L hLB
    exact C.BA_coatom.1 (by rw [this, C.L_sup_A])
  have hne0 : C.B.relIndex C.L ≠ 0 := by
    intro h0
    rw [h0, zero_mul] at h
    exact Subgroup.index_ne_zero_of_finite h.symm
  have hr : 0 < Nat.card C.A := Nat.card_pos
  rw [← h]
  have : 2 ≤ C.B.relIndex C.L := by omega
  nlinarith

lemma BA_solvable : Group.IsSolvable ↥(C.B ⊔ C.A) := by
  refine Subgroup.isSolvable_of_le_normalizer le_sup_left
    (sup_le Subgroup.le_normalizer C.A_le_nrm_B) C.B_solvable fun hN => ?_
  apply Group.isSolvable_of_prime_card
  have hc := Subgroup.card_quotient_subgroupOf_mul_card (A := C.B ⊔ C.A) (H := C.B) le_sup_left
  rw [C.card_eq le_sup_right, C.sup_inf_L C.B_le_L C.A_le_nrm_B] at hc
  have hpos : 0 < Nat.card C.B := Nat.card_pos
  have : Nat.card (↥(C.B ⊔ C.A) ⧸ C.B.subgroupOf (C.B ⊔ C.A)) = Nat.card C.A := by
    apply Nat.eq_of_mul_eq_mul_right hpos
    rw [hc, mul_comm]
  rw [this]
  exact C.A_prime

lemma top_not_solvable : ¬ Group.IsSolvable (⊤ : Subgroup G) := by
  intro h
  have := C.solv_unique ⊤ h (by rw [top_inf_eq]; exact C.S_ne) (by rw [top_inf_eq]; exact C.T_ne)
  exact C.BA_coatom.1 (top_le_iff.mp this)

lemma not_solvable : ¬ Group.IsSolvable G := fun h =>
  C.top_not_solvable (Group.isSolvable_of_mulEquiv Subgroup.topEquiv h)

lemma sep : IsSeparatingFamily (SLV G) := isSeparatingFamily_SLV C.not_solvable

lemma TA_lt_BA : C.T ⊔ C.A < C.B ⊔ C.A := by
  refine lt_of_le_of_ne (sup_le_sup_right C.T_le_B _) fun h => C.S_ne ?_
  have hTB : C.T = C.B := by
    rw [← C.sup_inf_L (C.T_le_B.trans C.B_le_L) C.A_le_nrm_T, h,
      C.sup_inf_L C.B_le_L C.A_le_nrm_B]
  rw [eq_bot_iff, ← C.S_inf_T]
  exact le_inf le_rfl (hTB ▸ C.S_le_B)

lemma A_lt_TA : C.A < C.T ⊔ C.A := by
  refine lt_of_le_of_ne le_sup_right fun h => C.T_ne ?_
  rw [eq_bot_iff, ← C.L_inf_A]
  exact le_inf (C.T_le_B.trans C.B_le_L) (h ▸ le_sup_left)

lemma isMaxIn : IsMaxIn (SLV G) (C.B ⊔ C.A) := by
  refine ⟨C.BA_solvable, fun K hK hle => ?_⟩
  rcases C.BA_coatom.le_iff.mp hle with h | h
  · subst h
    exact absurd hK C.top_not_solvable
  · exact h

lemma data53 : Data53 (SLV G) (C.B ⊔ C.A) (C.T ⊔ C.A) C.A where
  hF := C.sep
  h01 := C.TA_lt_BA
  h12 := C.A_lt_TA
  hmax := C.isMaxIn

lemma inf_distrib_L (Y Z : Subgroup G) : (Y ⊓ Z) ⊓ C.L = (Y ⊓ C.L) ⊓ (Z ⊓ C.L) := by
  ext x
  simp only [Subgroup.mem_inf]
  tauto

lemma countIneq : Coset.CountIneq (Ns (C.B ⊔ C.A) (C.T ⊔ C.A) C.A) := by
  have hN0 : Ns (C.B ⊔ C.A) (C.T ⊔ C.A) C.A 0 = C.L0 ⊔ C.A := C.normalizer_A
  have hN1 : Ns (C.B ⊔ C.A) (C.T ⊔ C.A) C.A 1 = C.N ⊔ C.A := C.normalizer_TA
  have hN2 : Ns (C.B ⊔ C.A) (C.T ⊔ C.A) C.A 2 = C.B ⊔ C.A := C.normalizer_BA
  have i0 := C.sup_inf_L C.L0_le_L C.A_le_nrm_L0
  have i1 := C.sup_inf_L C.N_le_L C.A_le_nrm_N
  have i2 := C.sup_inf_L C.B_le_L C.A_le_nrm_B
  unfold Coset.CountIneq CosetComplex.Triangle CosetComplex.triangleSubgroup
    CosetComplex.supSubgroup
  simp only [CosetComplex.edgeSubgroup, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons, ← Subgroup.index_eq_card]
  rw [hN0, hN1, hN2]
  have e0 := C.index_inf (Y := C.L0 ⊔ C.A) le_sup_right
  have e1 := C.index_inf (Y := C.N ⊔ C.A) le_sup_right
  have e2 := C.index_inf (Y := C.B ⊔ C.A) le_sup_right
  have e01 := C.index_inf (Y := (C.L0 ⊔ C.A) ⊓ (C.N ⊔ C.A)) (le_inf le_sup_right le_sup_right)
  have e02 := C.index_inf (Y := (C.L0 ⊔ C.A) ⊓ (C.B ⊔ C.A)) (le_inf le_sup_right le_sup_right)
  have e12 := C.index_inf (Y := (C.N ⊔ C.A) ⊓ (C.B ⊔ C.A)) (le_inf le_sup_right le_sup_right)
  have eT := C.index_inf (Y := (C.L0 ⊔ C.A) ⊓ (C.N ⊔ C.A) ⊓ (C.B ⊔ C.A))
    (le_inf (le_inf le_sup_right le_sup_right) le_sup_right)
  rw [i0] at e0
  rw [i1] at e1
  rw [i2] at e2
  rw [C.inf_distrib_L, i0, i1] at e01
  rw [C.inf_distrib_L, i0, i2] at e02
  rw [C.inf_distrib_L, i1, i2] at e12
  rw [C.inf_distrib_L, C.inf_distrib_L, i0, i1, i2] at eT
  have hNB : C.N ⊓ C.B = C.T := by rw [inf_comm, C.B_inf_N]
  have hL0NB : C.L0 ⊓ C.N ⊓ C.B = C.L0 ⊓ C.T := by rw [inf_assoc, hNB]
  rw [hNB] at e12
  rw [hL0NB] at eT
  have hG : C.L0 ⊔ C.A ⊔ (C.N ⊔ C.A) ⊔ (C.B ⊔ C.A) = ⊤ := by
    rcases C.BA_coatom.le_iff.mp (le_sup_right : C.B ⊔ C.A ≤ C.L0 ⊔ C.A ⊔ (C.N ⊔ C.A) ⊔ _)
      with h | h
    · exact h
    · exfalso
      have hN : C.N ≤ C.B := by
        rw [← i2, ← h]
        exact le_inf (le_sup_left.trans (le_sup_right.trans le_sup_left)) C.N_le_L
      exact C.N_ne (by rw [← C.B_inf_N]; exact (inf_eq_right.mpr hN).symm)
  rw [hG, Subgroup.index_top]
  have hr : 0 < Nat.card C.A := Nat.card_pos
  have hc := C.count
  have hB := C.card_A_lt_index_B
  apply Nat.lt_of_mul_lt_mul_right (a := Nat.card C.A)
  simp only [add_mul, one_mul]
  linarith

lemma cj_inf_L (g : G) (X : Subgroup G) : conjugateBy g X ⊓ C.L = conjugateBy g (X ⊓ C.L) := by
  haveI := C.L_normal
  rw [conjugateBy_inf, Subgroup.conjugateBy_eq_of_mem_normalizer (H := C.L) (g := g)
    (by rw [Subgroup.normalizer_eq_top]; trivial)]

lemma cond53c : Cond53c (SLV G) (C.B ⊔ C.A) (C.T ⊔ C.A) C.A := by
  intro H H' _ hH' hAH hHT hHH' hH'B
  -- `H ∩ T ≠ 1`
  have hHTne : H ⊓ C.T ≠ ⊥ := by
    intro h0
    refine hAH.ne (le_antisymm hAH.le fun x hx => ?_)
    have hx' : x ∈ ((C.A ⊔ C.T : Subgroup G) : Set G) := by rw [sup_comm]; exact hHT hx
    rw [Subgroup.coe_mul_of_left_le_normalizer_right C.A C.T C.A_le_nrm_T] at hx'
    obtain ⟨a, ha, t, ht, rfl⟩ := hx'
    have htH : t ∈ H := by
      have := H.mul_mem (H.inv_mem (hAH.le ha)) hx
      simpa using this
    have : t ∈ H ⊓ C.T := ⟨htH, ht⟩
    rw [h0, Subgroup.mem_bot] at this
    subst this
    simpa using ha
  have hH'T : H' ⊓ C.T ≠ ⊥ := fun h => hHTne (eq_bot_iff.mpr (h ▸ inf_le_inf_right _ hHH'.le))
  by_contra hne
  -- `H' ∩ S ≠ 1` (Frobenius)
  have hH'S : H' ⊓ C.S ≠ ⊥ := by
    intro h0
    have hX : H' ⊓ C.B ≤ C.T := by
      refine C.frobenius _ inf_le_right (eq_bot_iff.mpr ?_) ?_
      · rw [← h0]
        exact inf_le_inf inf_le_left le_rfl
      · intro h1
        apply hHTne
        rw [eq_bot_iff, ← h1]
        exact le_inf (le_inf (inf_le_left.trans hHH'.le) (inf_le_right.trans C.T_le_B))
          inf_le_right
    apply hne
    intro x hx
    have hx' : x ∈ ((C.A ⊔ C.B : Subgroup G) : Set G) := by rw [sup_comm]; exact hH'B.le hx
    rw [Subgroup.coe_mul_of_left_le_normalizer_right C.A C.B C.A_le_nrm_B] at hx'
    obtain ⟨a, ha, b, hb, rfl⟩ := hx'
    have hbH : b ∈ H' := by
      have := H'.mul_mem (H'.inv_mem ((hAH.le.trans hHH'.le) ha)) hx
      simpa using this
    exact (sup_comm C.T C.A ▸ Subgroup.mul_mem_sup ha (hX ⟨hbH, hb⟩) :)
  rcases hH' with (⟨hsol, hcrit⟩ | ⟨g, rfl⟩) | ⟨g, rfl⟩
  · -- critical: contradiction with [OS02, Lemma 3.1(a)]
    apply hcrit
    refine fun m => osLemma31aChain G (SLV G)
      (fun H H' H'' _ h'' hH hH' => C.sep.le_mem H'' h'' H' hH') H' hsol ?_ m
    rintro ⟨𝓜, hmax, hsInf⟩
    have hall : C.B ⊔ C.A ≤ sInf 𝓜 := by
      refine le_sInf fun M hM => ?_
      have hle : H' ≤ M := hsInf ▸ sInf_le hM
      have hMB := C.solv_unique M (hmax M hM).1
        (fun h => hH'S (eq_bot_iff.mpr (h ▸ inf_le_inf_right _ hle)))
        (fun h => hH'T (eq_bot_iff.mpr (h ▸ inf_le_inf_right _ hle)))
      exact (hmax M hM).2 C.BA_solvable hMB
    exact hH'B.not_ge (hsInf ▸ hall)
  · -- a conjugate of `T ⋊ A` meets `L` in a `p'`-group
    apply hH'S
    have hle : conjugateBy g (C.T ⊔ C.A) ⊓ C.S ≤ conjugateBy g C.T := by
      have : conjugateBy g (C.T ⊔ C.A) ⊓ C.L = conjugateBy g C.T := by
        rw [C.cj_inf_L, C.sup_inf_L (C.T_le_B.trans C.B_le_L) C.A_le_nrm_T]
      rw [← this]
      exact inf_le_inf le_rfl (C.S_le_B.trans C.B_le_L)
    have d1 : Nat.card ↥(conjugateBy g (C.T ⊔ C.A) ⊓ C.S) ∣ Nat.card C.S :=
      Subgroup.card_dvd_of_le inf_le_right
    have d2 : Nat.card ↥(conjugateBy g (C.T ⊔ C.A) ⊓ C.S) ∣ Nat.card C.T := by
      have := Subgroup.card_dvd_of_le hle
      rwa [card_conjugateBy] at this
    exact Subgroup.card_eq_one.mp
      (Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left d1 C.coprime) d2)
  · -- a conjugate of `A` is too small
    have hle : C.A ≤ conjugateBy g C.A := hAH.le.trans hHH'.le
    have heq : C.A = conjugateBy g C.A := Subgroup.eq_of_le_of_card_ge hle (by rw [card_conjugateBy])
    have hlt : C.A < conjugateBy g C.A := hAH.trans_le hHH'.le
    rw [← heq] at hlt
    exact lt_irrefl _ hlt

/-- **[OS02, Lemma 6.3], abstract core**: `(G, SLV) ∉ 𝒰` at chain level. -/
theorem not_inUPerm : ¬ InUPerm G (SLV G) :=
  osProp53Perm C.data53 C.countIneq C.cond53c

end Core63

end CDCompact.RankOne
