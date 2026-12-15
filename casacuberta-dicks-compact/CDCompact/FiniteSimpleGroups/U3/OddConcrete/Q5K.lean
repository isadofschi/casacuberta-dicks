/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q5Stab
import CDCompact.FiniteSimpleGroups.Data.RankOneData

/-!
# `U₃(5)`: the two `L₂(7)` and the data `U3Case5` on `Q = SU₃(5)/Z`

`K = ψ(K₀)` with `K₀ = ⟨kA 0, kA 1⟩ ≤ A₇` of order `168`; `σ₀ = Γ A0 ∈ 𝒢` and `K' = σ₀(K) = ψ(K₀'')`,
`K₀'' = ⟨k2A 0, k2A 1⟩` fixing the Fano plane `fano2`. No even permutation conjugates `K₀` into the
stabilizer of `fano2` (`decide`), so `K, K'` are not conjugate in `M`. `K_max`: index `15` and `A₇`
has no subgroup of index `3` or `5`.
-/

open Subgroup (conjugateBy)
open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix CFSG.Open
open CFSG.Alternating.Multipliers CFSG.LocalAnalysis.ComponentInitial

namespace CDCompact.U3OddConcrete.Q5

open CDCompact.RankOne

/-! ### A simple group has no small-index subgroups -/

theorem card_le_factorial_index {G : Type*} [Group G] [Finite G] [IsSimpleGroup G]
    {L : Subgroup G} (hL : L ≠ ⊤) : Nat.card G ≤ (L.index).factorial := by
  classical
  let φ := MulAction.toPermHom G (G ⧸ L)
  have hker : φ.ker ≤ L := by
    intro g hg
    have h := congrArg (fun π : Equiv.Perm (G ⧸ L) => π (QuotientGroup.mk 1)) (MonoidHom.mem_ker.mp hg)
    simp only [φ, MulAction.toPermHom_apply, MulAction.toPerm_apply, Equiv.Perm.coe_one, id_eq] at h
    have : (QuotientGroup.mk (g * 1) : G ⧸ L) = QuotientGroup.mk 1 := h
    rw [QuotientGroup.eq] at this
    simpa using this
  have hinj : Function.Injective φ := by
    rw [← MonoidHom.ker_eq_bot_iff]
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal φ.ker with h | h
    · exact h
    · exact absurd (top_le_iff.mp (h ▸ hker)) hL
  have : Finite (G ⧸ L) := inferInstance
  calc Nat.card G ≤ Nat.card (Equiv.Perm (G ⧸ L)) := Nat.card_le_card_of_injective _ hinj
    _ = (L.index).factorial := by rw [Nat.card_perm, Subgroup.index]

instance : IsSimpleGroup M := M_equiv.isSimpleGroup

theorem max_of_index15 {K H : Subgroup Q} (hKM : K ≤ M) (hK : Nat.card K = 168) (hKH : K < H)
    (hHM : H ≤ M) : H = M := by
  obtain ⟨a, ha⟩ := Subgroup.card_dvd_of_le hKH.le
  obtain ⟨b, hb⟩ := Subgroup.card_dvd_of_le hHM
  rw [card_M] at hb
  rw [hK] at ha
  have hab : a * b = 15 := by
    have : 168 * (a * b) = 168 * 15 := by rw [← mul_assoc, ← ha, ← hb]
    omega
  have ha1 : a ≠ 1 := by
    rintro rfl
    exact absurd (Subgroup.eq_of_le_of_card_ge hKH.le (by rw [ha, hK])).symm (ne_of_gt hKH)
  have hdvd : b ∈ Nat.divisors 15 := Nat.mem_divisors.mpr ⟨⟨a, by rw [← hab, mul_comm]⟩, by norm_num⟩
  rw [show Nat.divisors 15 = {1, 3, 5, 15} from by decide] at hdvd
  simp only [Finset.mem_insert, Finset.mem_singleton] at hdvd
  have hidx : (H.subgroupOf M).index = b := by
    have e1 := (H.subgroupOf M).index_mul_card
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hHM).toEquiv, card_M, hb] at e1
    have hpos : 0 < Nat.card H := Nat.card_pos
    exact Nat.eq_of_mul_eq_mul_right hpos (by rw [e1, mul_comm])
  have hne : b ≠ 1 → H.subgroupOf M ≠ ⊤ := by
    intro hb1 htop
    rw [← Subgroup.index_eq_one, hidx] at htop
    exact hb1 htop
  rcases hdvd with rfl | rfl | rfl | rfl
  · exact Subgroup.eq_of_le_of_card_ge hHM (by rw [card_M, hb, mul_one])
  · have := card_le_factorial_index (hne (by decide))
    rw [hidx, card_M] at this; exact absurd this (by decide)
  · have := card_le_factorial_index (hne (by decide))
    rw [hidx, card_M] at this; exact absurd this (by decide)
  · exact absurd (by omega : a = 1) ha1

/-! ### `K` and `K'` -/

/-- Generators of `K₀ ≅ L₂(7)` and of `K₀''` (the other class). -/
def kA (j : Fin 2) : alternatingGroup (Fin 7) := wordPerm (kword j)
def k2A (j : Fin 2) : alternatingGroup (Fin 7) := wordPerm (k2word j)

set_option maxRecDepth 100000 in
theorem kA_perm : ∀ j i, ((kA j : Equiv.Perm (Fin 7)) i) = kperm j i := by decide +kernel

/-- Codes of permutations. -/
def pcode (x : alternatingGroup (Fin 7)) : List (Fin 7) := List.ofFn fun i => (x : Equiv.Perm (Fin 7)) i

theorem pcode_injective : Function.Injective pcode := fun x y h =>
  Subtype.ext (Equiv.ext fun i => congrFun (List.ofFn_injective h) i)

noncomputable def K0 : Subgroup (alternatingGroup (Fin 7)) := Subgroup.closure (Set.range kA)
noncomputable def K2 : Subgroup (alternatingGroup (Fin 7)) := Subgroup.closure (Set.range k2A)

theorem pcode_one : pcode 1 = List.ofFn id := by
  show List.ofFn (fun i => ((1 : alternatingGroup (Fin 7)) : Equiv.Perm (Fin 7)) i) = List.ofFn id
  congr 1

/-! ### Non-conjugacy in `M` -/

/-- The Fano plane fixed by `K₀''` and the one fixed by `K₀`. -/
def fanoF : Finset (Finset (Fin 7)) := (fano2.map List.toFinset).toFinset
def fano1 : Finset (Finset (Fin 7)) :=
  (([[0, 1, 4], [2, 3, 4], [0, 3, 6], [4, 5, 6], [0, 2, 5], [1, 2, 6], [1, 3, 5]] :
    List (List (Fin 7))).map List.toFinset).toFinset

/-- The stabilizer of a set of lines in `S₇`. -/
def planeStab (F : Finset (Finset (Fin 7))) : Subgroup (Equiv.Perm (Fin 7)) where
  carrier := {σ | F.image (Finset.image σ) = F}
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_ofPred_eq] at ha hb ⊢
    rw [show (Finset.image ⇑(a * b) : Finset (Fin 7) → Finset (Fin 7)) =
        Finset.image a ∘ Finset.image b by
      funext s; rw [Function.comp_apply, Finset.image_image]; rfl,
      ← Finset.image_image, hb, ha]
  one_mem' := by
    simp only [Set.mem_ofPred_eq, Equiv.Perm.coe_one]
    rw [show (Finset.image (id : Fin 7 → Fin 7)) = (id : Finset (Fin 7) → Finset (Fin 7)) from
      funext fun _ => Finset.image_id, Finset.image_id]
  inv_mem' {a} ha := by
    simp only [Set.mem_ofPred_eq] at ha ⊢
    conv_lhs => rw [← ha]
    rw [Finset.image_image]
    rw [show (Finset.image ⇑a⁻¹ ∘ Finset.image ⇑a : Finset (Fin 7) → Finset (Fin 7)) = id by
      funext s; rw [Function.comp_apply, Finset.image_image]
      simp [Equiv.Perm.inv_def]]
    exact Finset.image_id

theorem mem_planeStab {F : Finset (Finset (Fin 7))} {σ : Equiv.Perm (Fin 7)} :
    σ ∈ planeStab F ↔ F.image (Finset.image σ) = F := Iff.rfl

set_option maxRecDepth 100000 in
theorem k2A_mem' : ∀ j, fanoF.image (Finset.image ⇑((k2A j : alternatingGroup (Fin 7)) :
    Equiv.Perm (Fin 7))) = fanoF := by decide +kernel

theorem k2A_mem (j : Fin 2) : ((k2A j : alternatingGroup (Fin 7)) : Equiv.Perm (Fin 7)) ∈
    planeStab fanoF := k2A_mem' j

set_option maxRecDepth 100000 in
theorem kA_mem' : ∀ j, fano1.image (Finset.image ⇑((kA j : alternatingGroup (Fin 7)) :
    Equiv.Perm (Fin 7))) = fano1 := by decide +kernel

theorem kA_mem (j : Fin 2) : ((kA j : alternatingGroup (Fin 7)) : Equiv.Perm (Fin 7)) ∈
    planeStab fano1 := kA_mem' j

theorem K2_le : ∀ y ∈ K2, (y : Equiv.Perm (Fin 7)) ∈ planeStab fanoF := by
  intro y hy
  have : K2 ≤ (planeStab fanoF).comap (alternatingGroup (Fin 7)).subtype := by
    rw [K2, Subgroup.closure_le]
    rintro _ ⟨j, rfl⟩
    exact k2A_mem j
  exact this hy

set_option maxRecDepth 100000 in
/-- `K₀` fixes no other system of seven triples. -/
theorem orbit_big : ∀ t ∈ (Finset.univ : Finset (Fin 7)).powersetCard 3, t ∉ fano1 →
    8 ≤ (reach (fun (k : Fin 2) (s : Finset (Fin 7)) => s.image (kperm k)) {t} 10).card := by
  decide +kernel

theorem fano1_card : fano1.card = 7 := by decide

theorem unique_plane (S : Finset (Finset (Fin 7))) (hS : S.card = 7) (h3 : ∀ t ∈ S, t.card = 3)
    (hinv : ∀ k : Fin 2, ∀ t ∈ S, t.image (kperm k) ∈ S) : S = fano1 := by
  have hsub : S ⊆ fano1 := by
    intro t ht
    by_contra hn
    have hreach : reach (fun (k : Fin 2) (s : Finset (Fin 7)) => s.image (kperm k)) {t} 10 ⊆ S :=
      fun u hu => mem_of_mem_reach (P := (· ∈ S)) (by simpa using ht) (fun k s hs => hinv k s hs) 10 u hu
    have h1 := Finset.card_le_card hreach
    have h2 := orbit_big t (by rw [Finset.mem_powersetCard]; exact ⟨Finset.subset_univ _, h3 t ht⟩) hn
    omega
  exact Finset.eq_of_subset_of_card_le hsub (by rw [hS, fano1_card])

/-- A collineation of `fano1` fixing `0, 1, 2` is trivial. -/
def mkF (a b c d : Fin 7) : Fin 7 → Fin 7 := ![0, 1, 2, a, b, c, d]

set_option maxRecDepth 100000 in
theorem frame_ok : ∀ a b c d : Fin 7, fano1.image (Finset.image (mkF a b c d)) = fano1 →
    a = 3 ∧ b = 4 ∧ c = 5 ∧ d = 6 := by decide +kernel

theorem eq_one_of_fix {σ : Equiv.Perm (Fin 7)} (hσ : σ ∈ planeStab fano1) (h0 : σ 0 = 0)
    (h1 : σ 1 = 1) (h2 : σ 2 = 2) : σ = 1 := by
  have hf : ⇑σ = mkF (σ 3) (σ 4) (σ 5) (σ 6) := by
    funext i; fin_cases i <;> simp [mkF, h0, h1, h2]
  have h := frame_ok (σ 3) (σ 4) (σ 5) (σ 6) (by rw [← hf]; exact hσ)
  ext i; fin_cases i <;> simp [h0, h1, h2, h.1, h.2.1, h.2.2.1, h.2.2.2]

theorem card_planeStab_le : Nat.card (planeStab fano1) ≤ 210 := by
  let f : planeStab fano1 → {p : Fin 7 × Fin 7 × Fin 7 // p.1 ≠ p.2.1 ∧ p.1 ≠ p.2.2 ∧ p.2.1 ≠ p.2.2} :=
    fun σ => ⟨((σ : Equiv.Perm (Fin 7)) 0, (σ : Equiv.Perm (Fin 7)) 1, (σ : Equiv.Perm (Fin 7)) 2),
      (σ : Equiv.Perm (Fin 7)).injective.ne (by decide),
      (σ : Equiv.Perm (Fin 7)).injective.ne (by decide),
      (σ : Equiv.Perm (Fin 7)).injective.ne (by decide)⟩
  have hf : Function.Injective f := by
    intro σ σ' h
    simp only [f, Subtype.mk.injEq, Prod.mk.injEq] at h
    obtain ⟨e0, e1, e2⟩ := h
    have hν := eq_one_of_fix (σ := (σ' : Equiv.Perm (Fin 7))⁻¹ * σ)
      ((planeStab fano1).mul_mem ((planeStab fano1).inv_mem σ'.2) σ.2)
      (by rw [Equiv.Perm.mul_apply, e0]; simp)
      (by rw [Equiv.Perm.mul_apply, e1]; simp)
      (by rw [Equiv.Perm.mul_apply, e2]; simp)
    exact Subtype.ext (inv_mul_eq_one.mp hν).symm
  calc Nat.card (planeStab fano1)
      ≤ Nat.card {p : Fin 7 × Fin 7 × Fin 7 // p.1 ≠ p.2.1 ∧ p.1 ≠ p.2.2 ∧ p.2.1 ≠ p.2.2} :=
        Nat.card_le_card_of_injective f hf
    _ = 210 := by rw [Nat.card_eq_fintype_card]; decide +kernel

/-- Elements of `K₀` of orders `7`, `3`, and a dihedral subgroup of order `8`. -/
def e7 : alternatingGroup (Fin 7) := kA 0 * kA 1
def da : alternatingGroup (Fin 7) := kA 0 * kA 1 * kA 0 * kA 1 * kA 1
def dg : Fin 2 → alternatingGroup (Fin 7) := ![da, kA 0]

set_option maxRecDepth 100000 in
theorem orders_ok : e7 ^ 7 = 1 ∧ e7 ≠ 1 ∧ kA 1 ^ 3 = 1 ∧ kA 1 ≠ 1 := by decide +kernel

/-- The tables of `dg`. -/
def dtab : Fin 2 → Fin 7 → Fin 7 := ![![5, 2, 1, 4, 0, 3, 6], ![3, 2, 1, 0, 4, 5, 6]]

set_option maxRecDepth 100000 in
theorem dtab_ok : ∀ k i, ((dg k : alternatingGroup (Fin 7)) : Equiv.Perm (Fin 7)) i = dtab k i := by
  decide +kernel

theorem dg_fun (k : Fin 2) : (⇑((dg k : alternatingGroup (Fin 7)) : Equiv.Perm (Fin 7)) : Fin 7 → Fin 7) =
    dtab k := funext (dtab_ok k)

local notation "RD" => reach (fun (k : Fin 2) (L : List (Fin 7)) => List.map (dtab k) L)
  ({List.ofFn id} : Finset (List (Fin 7))) 6

set_option maxRecDepth 100000 in
theorem RD_ok : (∀ k, ∀ b ∈ RD, List.map (dtab k) b ∈ RD) ∧ (RD).card = 8 := by decide +kernel

set_option maxRecDepth 100000 in
theorem card_D : Nat.card (Subgroup.closure (Set.range dg)) = 8 := by
  have := card_closure_eq' pcode pcode_injective dg
    (fun (k : Fin 2) (L : List (Fin 7)) => List.map (dtab k) L)
    (fun k x => by
      simp only [pcode, List.map_ofFn, ← dg_fun k]
      congr 1)
    (List.ofFn id) pcode_one 6 RD_ok.1
  rw [this.1]
  exact RD_ok.2

theorem mem_K0_of_word {x : alternatingGroup (Fin 7)} (hx : x ∈ Subgroup.closure (Set.range kA)) :
    x ∈ K0 := hx

theorem kA_mem_K0 (j : Fin 2) : kA j ∈ K0 := Subgroup.subset_closure ⟨j, rfl⟩

theorem card_K0 : Nat.card K0 = 168 := by
  have h7 : 7 ∣ Nat.card K0 := by
    have ho : orderOf e7 = 7 := orderOf_eq_prime orders_ok.1 orders_ok.2.1
    have := Subgroup.orderOf_dvd_natCard K0 (K0.mul_mem (kA_mem_K0 0) (kA_mem_K0 1))
    rwa [show orderOf (kA 0 * kA 1) = 7 from ho] at this
  have h3 : 3 ∣ Nat.card K0 := by
    have ho : orderOf (kA 1) = 3 := orderOf_eq_prime orders_ok.2.2.1 orders_ok.2.2.2
    have := Subgroup.orderOf_dvd_natCard K0 (kA_mem_K0 1)
    rwa [ho] at this
  have h8 : 8 ∣ Nat.card K0 := by
    rw [← card_D]
    apply Subgroup.card_dvd_of_le
    rw [Subgroup.closure_le]
    rintro _ ⟨k, rfl⟩
    fin_cases k
    · exact K0.mul_mem (K0.mul_mem (K0.mul_mem (K0.mul_mem (kA_mem_K0 0) (kA_mem_K0 1))
        (kA_mem_K0 0)) (kA_mem_K0 1)) (kA_mem_K0 1)
    · exact kA_mem_K0 0
  have h168 : 168 ∣ Nat.card K0 := by
    have h56 : 56 ∣ Nat.card K0 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num) h7 h8
    exact Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 56 3) h56 h3
  have hle : K0.map (alternatingGroup (Fin 7)).subtype ≤ planeStab fano1 := by
    rw [Subgroup.map_le_iff_le_comap, K0, Subgroup.closure_le]
    rintro _ ⟨j, rfl⟩
    exact kA_mem j
  have h210 : Nat.card K0 ≤ 210 := by
    rw [← Subgroup.card_map_of_injective (alternatingGroup (Fin 7)).subtype_injective]
    exact (Subgroup.card_le_of_le hle).trans card_planeStab_le
  have hpos : 0 < Nat.card K0 := Nat.card_pos
  obtain ⟨c, hc⟩ := h168
  rcases c with _ | _ | c
  · omega
  · omega
  · omega


theorem planeStab_eq : planeStab fano1 = K0.map (alternatingGroup (Fin 7)).subtype := by
  have hle : K0.map (alternatingGroup (Fin 7)).subtype ≤ planeStab fano1 := by
    rw [Subgroup.map_le_iff_le_comap, K0, Subgroup.closure_le]
    rintro _ ⟨j, rfl⟩
    exact kA_mem j
  have hK : Nat.card (K0.map (alternatingGroup (Fin 7)).subtype) = 168 := by
    rw [Subgroup.card_map_of_injective (alternatingGroup (Fin 7)).subtype_injective, card_K0]
  obtain ⟨k, hk⟩ := Subgroup.card_dvd_of_le hle
  have hle2 := card_planeStab_le
  rw [hK] at hk
  have hpos : 0 < Nat.card (planeStab fano1) := Nat.card_pos
  have hk1 : k = 1 := by
    rcases k with _ | _ | k
    · omega
    · rfl
    · nlinarith
  exact (Subgroup.eq_of_le_of_card_ge hle (by rw [hk, hK, hk1])).symm

/-- `K = ψ(K₀)`. -/
noncomputable def KK : Subgroup Q := K0.map ψ

theorem card_KK : Nat.card KK = 168 := by
  rw [KK, Subgroup.card_map_of_injective ψ_injective, card_K0]

theorem KK_le : KK ≤ M := Subgroup.map_le_range _ _

/-! ### `σ₀ = Γ A0` -/

theorem A0_ok : A0.det ≠ 0 ∧ (A0.map cj25)ᵀ * A0 = 1 := by
  refine ⟨by rw [Matrix.det_fin_three]; decide +kernel, by decide +kernel⟩

noncomputable def A0GU : GU5 :=
  ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero A0 A0_ok.1, by
    change conjTr σ25 A0 * A0 = 1
    rw [conjTr, map_σ25]; exact A0_ok.2⟩

noncomputable def σ0 : MulAut Q := Γ A0GU

theorem A0_conj : ∀ j, ∃ k : Fin 3, A0 * wordMat (kword j) = zMat k * wordMat (k2word j) * A0 := by
  decide +kernel

theorem σ0_ψ (j : Fin 2) : σ0 (ψ (kA j)) = ψ (k2A j) := by
  obtain ⟨k, hk⟩ := A0_conj j
  rw [kA, k2A, ψ_wordPerm, ψ_wordPerm, σ0, Γ_mk]
  have : conjSU A0GU (wordSU (kword j)) = zSU k * wordSU (k2word j) := by
    apply val_injective
    dsimp only
    rw [val_mul, wordSU_val]
    change A0 * ((wordSU (kword j) : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *
      (((A0GU : GL (Fin 3) K)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = _
    rw [wordSU_val, hk]
    simp only [zSU, toSU_val, Matrix.mul_assoc]
    have hA0 : A0 * (((A0GU : GL (Fin 3) K)⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = 1 := by
      change ((A0GU : GL (Fin 3) K) * (A0GU : GL (Fin 3) K)⁻¹).val = 1
      rw [mul_inv_cancel, Units.val_one]
    rw [hA0, Matrix.mul_one]
  rw [this, map_mul, mk_zSU, one_mul]

/-- `K' = σ₀(K)`. -/
noncomputable def KK' : Subgroup Q := KK.map σ0.toMonoidHom

theorem KK'_eq : KK' = K2.map ψ := by
  rw [KK', KK, K0, K2, MonoidHom.map_closure, MonoidHom.map_closure, MonoidHom.map_closure,
    ← Set.range_comp, ← Set.range_comp, ← Set.range_comp]
  congr 2
  funext j
  exact σ0_ψ j

theorem card_KK' : Nat.card KK' = 168 := by
  rw [KK', Subgroup.card_map_of_injective (f := σ0.toMonoidHom) σ0.injective, card_KK]

theorem KK'_le : KK' ≤ M := KK'_eq ▸ Subgroup.map_le_range _ _

theorem pi0_ok : fano1.image (Finset.image (Equiv.swap (5 : Fin 7) 6)) = fanoF := by decide +kernel

theorem fanoF_ok : fanoF.card = 7 ∧ ∀ t ∈ fanoF, t.card = 3 := by decide +kernel

theorem not_conj : ¬ ∃ m ∈ M, conjugateBy m KK = KK' := by
  rintro ⟨m, ⟨τ, rfl⟩, h⟩
  set t : Equiv.Perm (Fin 7) := (τ : Equiv.Perm (Fin 7)) with ht
  have key : ∀ j, ((τ * kA j * τ⁻¹ : alternatingGroup (Fin 7)) : Equiv.Perm (Fin 7)) ∈
      planeStab fanoF := by
    intro j
    have hmem : ψ τ * ψ (kA j) * (ψ τ)⁻¹ ∈ KK' := by
      rw [← h]
      exact ⟨ψ (kA j), ⟨kA j, Subgroup.subset_closure ⟨j, rfl⟩, rfl⟩, rfl⟩
    rw [KK'_eq] at hmem
    obtain ⟨y, hy, hye⟩ := hmem
    rw [← map_inv, ← map_mul, ← map_mul] at hye
    rw [← ψ_injective hye]
    exact K2_le y hy
  have hconj : ∀ j, (⇑((τ * kA j * τ⁻¹ : alternatingGroup (Fin 7)) : Equiv.Perm (Fin 7)) :
      Fin 7 → Fin 7) = t ∘ kperm j ∘ ⇑t⁻¹ := by
    intro j; funext i
    simp [t, Equiv.Perm.mul_apply, kA_perm]
  -- `S = τ⁻¹(fanoF)` is `K₀`-invariant, hence `= fano1`
  set S := fanoF.image (Finset.image ⇑t⁻¹)
  have himg : Function.Injective (Finset.image ⇑t⁻¹) := Finset.image_injective t⁻¹.injective
  have hS : S = fano1 := by
    refine unique_plane S ?_ ?_ ?_
    · rw [Finset.card_image_of_injective _ himg, fanoF_ok.1]
    · intro u hu
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hu
      rw [Finset.card_image_of_injective _ t⁻¹.injective, fanoF_ok.2 v hv]
    · intro k u hu
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hu
      have hk := key k
      rw [mem_planeStab, hconj k] at hk
      have hv' : v.image (t ∘ kperm k ∘ ⇑t⁻¹) ∈ fanoF := by
        rw [← hk]; exact Finset.mem_image_of_mem _ hv
      refine Finset.mem_image.mpr ⟨_, hv', ?_⟩
      rw [Finset.image_image, Finset.image_image]
      congr 1
      funext i
      simp
  -- `ν = t⁻¹ · (5 6)` preserves `fano1`, hence is even; but `t` is even
  have hν : t⁻¹ * Equiv.swap (5 : Fin 7) 6 ∈ planeStab fano1 := by
    rw [mem_planeStab]
    rw [show (Finset.image ⇑(t⁻¹ * Equiv.swap (5 : Fin 7) 6) : Finset (Fin 7) → Finset (Fin 7)) =
        Finset.image ⇑t⁻¹ ∘ Finset.image ⇑(Equiv.swap (5 : Fin 7) 6) by
      funext u; rw [Function.comp_apply, Finset.image_image]; rfl,
      ← Finset.image_image, pi0_ok]
    exact hS
  rw [planeStab_eq] at hν
  obtain ⟨u, -, hu⟩ := hν
  have hsu := Equiv.Perm.mem_alternatingGroup.mp u.2
  rw [show ((alternatingGroup (Fin 7)).subtype u : Equiv.Perm (Fin 7)) = u from rfl] at hu
  rw [hu, Equiv.Perm.sign_mul, Equiv.Perm.sign_inv, Equiv.Perm.sign_swap (by decide),
    Equiv.Perm.mem_alternatingGroup.mp τ.2] at hsu
  exact absurd hsu (by decide)

/-- **`U3Case5` on `SU₃(5)/Z`.** -/
noncomputable def u3Case5Q : U3Case5 Q where
  𝒢 := calG
  inn_le := inn_le
  M := M
  K := KK
  K' := KK'
  M_coatom := isCoatom_M
  M_iso := ⟨M_equiv⟩
  K_lt := lt_of_le_of_ne KK_le fun h => by
    have := card_KK; rw [h, card_M] at this; omega
  K'_lt := lt_of_le_of_ne KK'_le fun h => by
    have := card_KK'; rw [h, card_M] at this; omega
  K_max H h1 h2 := max_of_index15 KK_le card_KK h1 h2
  K'_max H h1 h2 := max_of_index15 KK'_le card_KK' h1 h2
  stab := stab
  orbit := ⟨σ0, ⟨A0GU, rfl⟩, rfl⟩
  not_conj_M := not_conj

end CDCompact.U3OddConcrete.Q5
