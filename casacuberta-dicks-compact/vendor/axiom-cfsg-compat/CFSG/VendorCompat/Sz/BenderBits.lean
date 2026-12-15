/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, files
`CFSG/Holt/BenderBasic.lean`,
`CFSG/Goldschmidt/Steps/G32QSz8.lean`,
`CFSG/SignalizerFunctorTheorem/CatalogBridge/NearSz.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Extracted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): the declarations below are
copied unchanged into a standalone module with fewer imports.
-/
module

public import CFSG.Open.FusionDefs
public import CFSG.Open.Catalog
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingOddCore
public import CFSG.Dihedral.BrauerSuzuki.Helpers
public import CFSG.SignalizerFunctorTheorem.McBride.Models.NearSolvable.Orders
public import CFSG.SignalizerFunctorTheorem.McBride.Models.NearSolvable.Arith

/-! VENDOR shim: lemmas copied verbatim from AxiomMath/CFSG 965a077 (Apache-2.0) for
`LieType.SuzukiSubgroups.Bender`, whose upstream imports `Goldschmidt.Steps.G32QSz8`,
`Holt.BenderBasic` and `SignalizerFunctorTheorem.CatalogBridge.NearSz` pull in about 2700 modules
(Goldschmidt, Feit–Thompson, signalizer functor hubs) for these few elementary lemmas.
Sources: `Holt/BenderBasic.lean` (`CFSG.Holt`), `Goldschmidt/Steps/G32QSz8.lean`
(`CFSG.Goldschmidt.G32Q`), `SignalizerFunctorTheorem/CatalogBridge/NearSz.lean`. -/

public section

namespace CFSG.Holt

open MulAction CFSG.Open

variable {K : Type*} [Group K]

theorem exists_mem_ne_one_of_card_eq_four {V : Subgroup K} (hV : Nat.card V = 4) :
    ∃ v ∈ V, v ≠ 1 := by
  have hne : V ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hV
    omega
  obtain ⟨⟨v, hv⟩, hv1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hne
  exact ⟨v, hv, fun h => hv1 (Subtype.ext h)⟩

theorem isPGroup_of_sq_eq_one {V : Subgroup K} (hV2 : ∀ v ∈ V, v ^ 2 = 1) : IsPGroup 2 V :=
  fun v => ⟨1, by rw [pow_one]; exact Subtype.ext (hV2 v v.2)⟩

theorem false_of_fourGroup_le_isCyclic {V C : Subgroup K} (hV : Nat.card V = 4)
    (hV2 : ∀ v ∈ V, v ^ 2 = 1) [IsCyclic C] (hVC : V ≤ C) : False := by
  have : Finite V := Nat.finite_of_card_ne_zero (by rw [hV]; norm_num)
  let e := Subgroup.subgroupOfEquivOfLe hVC
  have : IsCyclic V := isCyclic_of_surjective e e.surjective
  exact CFSG.BenderSuzuki.noncyclic_of_card_four_and_sq_one hV
    (fun u => Subtype.ext (hV2 u u.2)) this

theorem not_forall_sylow_cyclic_or_quaternion {V : Subgroup K} (hV : Nat.card V = 4)
    (hV2 : ∀ v ∈ V, v ^ 2 = 1) :
    ¬ ∀ S : Sylow 2 K, IsCyclic (S : Subgroup K) ∨
      ∃ r : ℕ, 3 ≤ r ∧ Nonempty ((S : Subgroup K) ≃* QuaternionGroup (2 ^ (r - 2))) := by
  intro h
  obtain ⟨S, hVS⟩ := (isPGroup_of_sq_eq_one hV2).exists_le_sylow
  rcases h S with hcyc | ⟨r, -, ⟨e⟩⟩
  · exact false_of_fourGroup_le_isCyclic hV hV2 hVS
  · have : NeZero (2 ^ (r - 2)) := ⟨pow_ne_zero _ two_ne_zero⟩
    obtain ⟨v, hvV, hv1⟩ := exists_mem_ne_one_of_card_eq_four hV
    refine false_of_fourGroup_le_isCyclic (C := Subgroup.zpowers v) hV hV2 fun w hw => ?_
    by_cases hw1 : w = 1
    · rw [hw1]
      exact one_mem _
    · have hvw : (⟨w, hVS hw⟩ : (S : Subgroup K)) = ⟨v, hVS hvV⟩ :=
        CFSG.BrauerSuzuki.Helpers.unique_order_two_of_mulEquiv_quaternion e
          (by rw [Subgroup.orderOf_mk]; exact orderOf_eq_prime (hV2 w hw) hw1)
          (by rw [Subgroup.orderOf_mk]; exact orderOf_eq_prime (hV2 v hvV) hv1)
      rw [show w = v from congrArg Subtype.val hvw]
      exact Subgroup.mem_zpowers v

end CFSG.Holt

namespace CFSG.Goldschmidt.G32Q

open CFSG.Open

theorem fusionStronglyEmbedded_subgroupOf {Y : Type*} [Group Y] [Finite Y] {B M : Subgroup Y}
    (hB : fusionStronglyEmbedded B) (hMB : ¬ M ≤ B) {u : Y} (huM : u ∈ M) (huB : u ∈ B)
    (hu : orderOf u = 2) : fusionStronglyEmbedded (B.subgroupOf M) := by
  refine ⟨fun htop => hMB (Subgroup.subgroupOf_eq_top.mp htop), ?_, fun g hg => ?_⟩
  · have hmem : (⟨u, huM⟩ : M) ∈ B.subgroupOf M := huB
    have hdvd := Subgroup.orderOf_dvd_natCard _ hmem
    rw [Subgroup.orderOf_mk, hu] at hdvd
    exact even_iff_two_dvd.mpr hdvd
  · have hgB : (g : Y) ∉ B := hg
    refine (hB.2.2 (g : Y) hgB).of_dvd_nat ?_
    rw [← Subgroup.card_map_of_injective M.subtype_injective]
    apply Subgroup.card_dvd_of_le
    rintro _ ⟨y, ⟨hy1, hy2⟩, rfl⟩
    refine ⟨hy1, ?_⟩
    obtain ⟨z, hz, rfl⟩ := Subgroup.mem_map.mp hy2
    exact Subgroup.mem_map.mpr ⟨(z : Y), hz, by simp⟩

end CFSG.Goldschmidt.G32Q

namespace CFSG.SignalizerFunctorTheorem.CatalogBridge

open CFSG.Open
open scoped MatrixGroups

theorem not_three_dvd_two_pow (f : ℕ) : ¬ 3 ∣ 2 ^ f := fun h =>
  absurd (Nat.prime_three.dvd_of_dvd_pow h) (by norm_num)

theorem three_dvd_sq_sub_one_of_not_dvd {q : ℕ} (h : ¬ 3 ∣ q) : 3 ∣ q ^ 2 - 1 := by
  have h0 : 0 < q := Nat.pos_of_ne_zero (by rintro rfl; exact h (dvd_zero 3))
  have h1 : q ^ 2 % 3 = 1 := by
    have : q % 3 = 1 ∨ q % 3 = 2 := by omega
    rcases this with h | h <;> rw [Nat.pow_mod, h]
  have : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ h0
  omega

theorem three_dvd_card_psl2_two_pow {f : ℕ} (hf : f ≠ 0) :
    3 ∣ Nat.card PSL(2, GaloisField 2 f) := by
  rw [McBride.NearSolvable.card_psl2_even hf]
  exact (three_dvd_sq_sub_one_of_not_dvd (not_three_dvd_two_pow f)).mul_left _

theorem three_dvd_card_psu3 {f : ℕ} (hf : 1 ≤ f) : 3 ∣ Nat.card (PSU3 2 f) := by
  have h := McBride.NearSolvable.card_psu3_mul_gcd hf
  have hq := not_three_dvd_two_pow f
  have h1 := three_dvd_sq_sub_one_of_not_dvd hq
  generalize 2 ^ f = q at h hq h1
  rcases (Nat.dvd_prime Nat.prime_three).mp (Nat.gcd_dvd_left 3 (q + 1)) with hg | hg
  · rw [hg, mul_one] at h
    rw [h]
    exact (h1.mul_right _).mul_left _
  · have h3 : 3 ∣ q + 1 := by
      have := Nat.gcd_dvd_right 3 (q + 1)
      rwa [hg] at this
    have hq2 : q % 3 = 2 := by omega
    rw [hg] at h
    have h9 : 3 * 3 ∣ (q ^ 2 - 1) * (q ^ 3 + 1) :=
      mul_dvd_mul h1 (McBride.NearSolvable.three_dvd_cube_add_one hq2)
    have h9' : 3 * 3 ∣ Nat.card (PSU3 2 f) * 3 := by
      rw [h]
      exact h9.mul_left _
    exact Nat.dvd_of_mul_dvd_mul_right (by norm_num) h9'

end CFSG.SignalizerFunctorTheorem.CatalogBridge
