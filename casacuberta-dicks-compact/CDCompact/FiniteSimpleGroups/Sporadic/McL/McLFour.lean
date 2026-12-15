/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.Witness
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.M22Four
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Simple
import TauCeti.GroupTheory.SpecificGroups.Sporadic.McLaughlin.Basic
import CDCompact.Shared.GroupTheory.Perm.Diagonal
import CDCompact.FiniteSimpleGroups.Sporadic.MathieuCarriers
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation

/-!
# A four-subgroup family for `McL` ([AS, (6.13)])

`McL = ⟨McL.a, McL.b⟩ ≤ Perm (Fin 275)`: TauCeti's ATLAS permutation model of the McLaughlin
group (`TauCeti.Sporadic.McL`, onto which the presented carrier maps by `exists_surjective_McL`).

Construction from `M₂₂`: four conjugates `K i = g i K1 (g i)⁻¹` of a maximal
subgroup `K1 ≅ M₂₂` (orbits `22 + 77 + 176`) form a `FourSubgroupData McL`:
* `K1 ≅ M₂₂`: `K1 = ⟨iA, iB⟩` with `iA, iB` short words in `McL.a, McL.b` satisfying the three
  relators of TauCeti's presented `M₂₂`, which is simple (`m22CarrierIso`, `isSimpleGroup_M22`),
  so `K1 ≅ M22` (`Perm.nonempty_mulEquiv_range_of_isSimpleGroup`), of order `443520`, with no witness-free
  simple quotient;
* `K1` preserves its `22`-point orbit `O`, and `McL.a` or `McL.b` moves `g i O`, so `K i ≠ ⊤`;
* eight elements of the triple intersections (of orders `6, 24, 2, 8`) generate `McL.a` and
  `McL.b`.

Permutations are tables packed into one natural number (`look`), as in TauCeti's
`McLaughlin/Order.lean`; `A = McL.a` and `B = McL.b` are checked once, and every other check
uses the packed tables. Data: the words `iA, iB`, the conjugators and the words for the generators were found
with GAP.
All checks are `decide +kernel`.
-/

namespace CDCompact.McL275

open TauCeti TauCeti.Sporadic Equiv MulAction Mathieu.D22

/-- Entry `i` of a permutation table packed into `9`-bit fields (as in TauCeti's
`McLaughlin/Order.lean`): the kernel reads it by one shift, and `i` is used only once. -/
def look (t : ℕ) (i : Fin 275) : Fin 275 :=
  ⟨(t >>> (9 * i.val)) % 512 % 275, Nat.mod_lt _ (by decide)⟩

/-! ### The subgroup `K1 ≅ M₂₂` -/

/-- The table of `McL.a`. -/
def A : Perm (Fin 275) where
  toFun := look 0x1ddc50804379504c270456d10100f0e0483a2ade87129b3ddc1b6a3417a917bb24f70179a541aaa72bf4ea4d1aa34b05929281dee44d4452679474394e696d91c26241628cf0fb568586efa7f0719a900c2e5ec72638c0282542865829805001f22358ae9941514c24022e52079760936929a660813c0fb0d6ea194ab36b02d42e630a78689c13b8c3ec010a59e45d70a49f0cc2337dd4802d2287e4343a99860e0d1b1028c3f90152457a991c0d5890f9db0339b220105318c95e820903db8422a8e4547a378b53eac2f959285c1122dd0e92b978ce267fb9c2e0327c2dd90c25ab893046d23cf844441a00e7e449d87b0602874cc3868811d69d199b856c617ad0c4d7189956e284d95188d85e16d2f074cac874ce7e20d84cb28b4970c56c9ae141035211e20c512fd610f208187636280096abe
  invFun := look 0x1ddc50804379504c270456d10100f0e0483a2ade87129b3ddc1b6a3417a917bb24f70179a541aaa72bf4ea4d1aa34b05929281dee44d4452679474394e696d91c26241628cf0fb568586efa7f0719a900c2e5ec72638c0282542865829805001f22358ae9941514c24022e52079760936929a660813c0fb0d6ea194ab36b02d42e630a78689c13b8c3ec010a59e45d70a49f0cc2337dd4802d2287e4343a99860e0d1b1028c3f90152457a991c0d5890f9db0339b220105318c95e820903db8422a8e4547a378b53eac2f959285c1122dd0e92b978ce267fb9c2e0327c2dd90c25ab893046d23cf844441a00e7e449d87b0602874cc3868811d69d199b856c617ad0c4d7189956e284d95188d85e16d2f074cac874ce7e20d84cb28b4970c56c9ae141035211e20c512fd610f208187636280096abe
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The table of `McL.b`. -/
def B : Perm (Fin 275) where
  toFun := look 0x40110f15202dc80a56b18cea00d1b1c2806bab982b64e0088f0d81c05e4af48a24f20527c1928e82b448defc5d0bdba5e69a084ce376080ae5564b49cf047512508fd52b9888df16010a02a643d532282d859023b3d1b8f6d807071d6072e0605a8767be9b4113588c802176bcdde541231c7ad14c03d6a6d262f4744d6196428774b14962924f801727c62254cc8e38adc3a082f9a43d0285b00f04e7290c3ea314b8062394f19578765c230fd0c478ac24681a27460db259d082607fc16210a22a6d9c3201be094f9842d158a84d2cdc451199c9acbe5d895983e653d002102d1219a0d4b82520a6612357eaa509745ca229bec70dc431c0c46435055a8851b22daae955a29ee22581f4263577161e03c49bf90637878fd8a2765ac8e7073fb78326354b640c46063da1d09681862275539083617
  invFun := look 0x3b80a690d825f878459a0105f0a3c8d4dc7da31f51235879b0ec1d2e8c062148299c4e593e620215888d66e360b6c58f06eb590f0d721660a826a049d238382e41cc4819545a3173b7958075d99492510b93dbecf5742832975190e028a209514c7d29bad327b49401525e2d0593a277c40a165d159001e5c01911af0f420f07f084d9fce4ff3316d9aab23a7d2cf10fa71ee453ba50847a170a9ed115e0dc60d90eb999304099e44c9862b1dea89501f0086e0a959263676b1951065b8cd1c7484a54fc34080d40c6c47ba07cbf6592d442270bbdc0b01da78b0d179a2148a737985b44a7e830ced543008dab50d1415a206429500390e0bc48732b9910271750f57ad33b34106cc0c394a4af5b0a168e242a3522c200c1c22be0032864a1129d5704c5530c900b874308c9060035e8d231bf89a9a
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The image of the presentation generator `a` of `M₂₂` (order `5`). -/
def iA : Perm (Fin 275) where
  toFun := look 0x1994a2007b6ca404273416d10840f0e87c383e0eac75e05416931c84452767e140f6c442a5430d2723f5e8820d2353444544155ae52c1a036478110180846f1e426242a124f0fe77a74ba567dbb46c2e068f5ecae388952c3079814c00005260f44f232d5d4cf5eb0d7e9054ba17699758d1a6c1473215e285a12dc4836c3b984f130a2095075b8983ea72b850243770a4956be5887594172db80863f5127e120e1a996082a01c394845800c514ac5c0e838cb35bc1eaa033808fa4d79020be428535118f92f3a54cd56e3e8825c6881c3c2d109bcc6e37fb9d007f119b8a30c431c946816d0e090594f445167e44a4572c50cb7cee8f11130da165842d36ce87b75ae62321b04f0d158b202d629969b29c04ac87cc67bacd4303762aa25064b9ccaa10351a5cc0c43804662f4a01876cd648c974cc
  invFun := look 0x548508179f8504c1919d0b074e051cc810c37c4a7b29b51dcf767978c9020db24e2ed619ad407269a899c1757ae4c4b229035c8ef2a295268a1d36c5c5f8711c42a316890c06656bc0b70a5c0c008003a23406aa8007078f45b28558dd5aa416eff588047a774dc2574a70d0791e3354b21ca784885966e74c186227d24a1c32704310da42018ba560be09b15e4077e2487cb41c2add465209e47e9e0592de6dc523b0905128100db047aaf5b4d51cbe20305091298f032b1386a2a3983c1ce237c49042b2a8b13ec13498da25c4588888e34bb4022d711c349af65e42cd83653275ac45702ecf8e8449a0bade440759506029d9f6464a33506ae04808f4c404330b02613a01f2a814a698cd8278dcaf104c9651c7570bac76f1460d1fc966ca55f41087a11960c7eafc3e6a2d019850c3f9b814c0
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The image of the presentation generator `b` of `M₂₂` (order `11`). -/
def iB : Perm (Fin 275) where
  toFun := look 0x181ef091400488045597ccb123b1150e6442b58e817888aa20d75637076ae4688c8c386a2f1803f453e1aacb7714cd61e87b64faaa2c1f8c4d25d9096e3d753806ab1431b4489400314e2b57abce1b077f2e859084020d30f081a58dc8c528154012699a45a19271c97e97643a170f67d874f68209904744c0a970d0a35b01910be318887cf90c384a8491e2bd60d1531a97a433c375b69e72a6de2473bb8e020e47361c8b4203fd6657181f2084d8105144c137c01d69c25809be39280d9f4032f1c1de2e39ba44d0b5cb41526750c14a4de6d26812103fac8bb0e79198a2920fa3c4a9d44a4490a863a5520e210b102281632b438c36103d4ecc27bd0f24a2c8d19233188a548087326440fd7e0580e7a308319ccf0509c6eed7616c162b45c28aa9f8615a0ce73ab28362f06868d8cd498c9085a
  invFun := look 0x421fefd739419a0f3004a20c866034b479619dd0a723f32c4823579a538ee88ac19e326713d12c432bac301738b6cc4b20609d16814310134da369611cfa4695dcc827e409daf35db81285e0e0740834760285ab3218eda43e1c0dce8f15aa8122f26fb28beb16ea8da0803e949b0954b3e074fb85b90ba441aa4d7e29521d4b6bd082309070451584cc55a30884d4019308c412520deec009bbc8ea182b5e0601632b078c729b89ca7a56880628f43c1c170131ad9a26639b05ac0574a4974a52e13a13044fb843f128519ca2a60b0005ee33e0382299751649a6b19adcf0a8378c13045443d60d0d48379547f78275b8977caa4d8f40c9a9b22e16008567b0419172c90a3f8550f0d18492d57b2787e2525ba15c3904819709b800894e7655af07a541b2100e1e0a86caa2810a897d0c341ba1cd3
  left_inv := by decide +kernel
  right_inv := by decide +kernel

theorem iA_eq : iA = B⁻¹ * A * B⁻¹ * A * B * A * B * A := by decide +kernel

theorem iB_eq : iB = A * B * A * B⁻¹ * B⁻¹ * A * B * A * B * A * B⁻¹ * A * B⁻¹ * B⁻¹ * A * B⁻¹ * B⁻¹ * A * B⁻¹ * B⁻¹ := by decide +kernel

theorem A_eq : A = McL.a := by decide +kernel

theorem B_eq : B = McL.b := by decide +kernel

theorem A_mem : A ∈ McL := A_eq ▸ McL.a_mem

theorem B_mem : B ∈ McL := B_eq ▸ McL.b_mem

/-- Membership in `McL` of a word in `A, B`. -/
local macro "P_mem" : tactic => `(tactic| simp only [mul_mem_cancel_right A_mem,
  mul_mem_cancel_right B_mem, mul_mem_cancel_right (inv_mem A_mem),
  mul_mem_cancel_right (inv_mem B_mem), A_mem, B_mem, inv_mem A_mem, inv_mem B_mem, one_mem])

theorem iA_memP : iA ∈ McL := by
  rw [iA_eq]
  P_mem

theorem iB_memP : iB ∈ McL := by
  rw [iB_eq]
  P_mem

/-- The images of the presentation generators of `M₂₂`. -/
def imgM (i : Fin SporadicName.M22.presentation.generatorCount) : Perm (Fin 275) :=
  if (i : ℕ) = 0 then iA else iB

/-- **The three relators of `M₂₂` hold for `iA, iB`.** -/
theorem relatorsM : ∀ t ∈ SporadicName.M22.presentation.transcribed,
    FreeGroup.lift imgM t.toFreeGroup = 1 := by
  suffices key : ∀ Q : GroupPresentation, Q = m22Presentation → ∀ t ∈ Q.transcribed,
      FreeGroup.lift (fun i : Fin Q.generatorCount ↦ if (i : ℕ) = 0 then iA else iB)
        t.toFreeGroup = 1 from
    key _ SporadicName.presentation_M22
  rintro Q rfl
  simp only [m22Presentation_transcribed, List.mem_cons, List.not_mem_nil, or_false,
    forall_eq_or_imp, forall_eq, Relator.lift_toFreeGroup, Relator.eval_mul, Relator.eval_pow,
    Relator.eval_inv, Relator.eval_gen, one_ne_zero, ↓reduceIte]
  decide +kernel

/-- The presented `M₂₂` mapped into `Perm (Fin 275)`. -/
def ψ : SporadicName.M22.Group →* Perm (Fin 275) :=
  SporadicName.M22.presentation.homEquiv.symm ⟨imgM, relatorsM⟩

/-- The subgroup `K1 ≅ M₂₂`: the image of `ψ`. -/
def K1 : Subgroup (Perm (Fin 275)) := ψ.range

theorem K1_eq : K1 = Subgroup.closure {iA, iB} := by
  rw [K1, ψ, GroupPresentation.range_homEquiv_symm]
  have h : SporadicName.M22.presentation.generatorCount = 2 := by
    rw [SporadicName.presentation_M22]
    simp
  congr 1
  ext σ
  simp only [Set.mem_range, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨i, rfl⟩
    by_cases hi : (i : ℕ) = 0 <;> simp [imgM, hi]
  · rintro (rfl | rfl)
    · exact ⟨⟨0, by omega⟩, by simp [imgM]⟩
    · exact ⟨⟨1, by omega⟩, by simp [imgM]⟩

theorem iA_mem : iA ∈ K1 := K1_eq ▸ Subgroup.subset_closure (by simp)

theorem iB_mem : iB ∈ K1 := K1_eq ▸ Subgroup.subset_closure (by simp)

/-- Membership in `K1` of a word in `iA, iB`. -/
local macro "k_mem" : tactic => `(tactic| simp only [mul_mem_cancel_right iA_mem,
  mul_mem_cancel_right iB_mem, mul_mem_cancel_right (inv_mem iA_mem),
  mul_mem_cancel_right (inv_mem iB_mem), iA_mem, iB_mem, inv_mem iA_mem, inv_mem iB_mem, one_mem])

theorem K1_ne_bot : K1 ≠ ⊥ := by
  intro h
  have : iB ∈ (⊥ : Subgroup (Perm (Fin 275))) := h ▸ iB_mem
  rw [Subgroup.mem_bot] at this
  revert this
  decide +kernel

/-- **`K1 ≅ M₂₂`**: the presented `M₂₂` is simple (it is the simple permutation model, by
`m22CarrierIso` and `isSimpleGroup_M22`), so its nontrivial image `K1` is isomorphic to it. -/
theorem nonempty_K1_equiv : Nonempty (K1 ≃* M22) := by
  obtain ⟨e22⟩ := m22CarrierIso
  have : IsSimpleGroup M22 := TauCeti.Sporadic.isSimpleGroup_M22
  have : IsSimpleGroup SporadicName.M22.Group := e22.isSimpleGroup
  obtain ⟨eK⟩ := Perm.nonempty_mulEquiv_range_of_isSimpleGroup ψ K1_ne_bot
  exact ⟨eK.symm.trans e22⟩

theorem K1_le_P : K1 ≤ McL := by
  rw [K1_eq, Subgroup.closure_le]
  rintro x (rfl | rfl)
  exacts [iA_memP, iB_memP]

/-! ### The `22`-point orbit of `K1` -/

/-- Membership in the `22`-point orbit `O` of `K1`. -/
def inO (x : Fin 275) : Bool :=
  [4, 8, 12, 15, 30, 40, 47, 54, 68, 76, 82, 89, 106, 146, 168, 178, 205, 231, 232, 268, 269,
    271].contains x.val

/-- The permutations preserving `O` setwise. -/
def stabO : Subgroup (Perm (Fin 275)) where
  carrier := {σ | ∀ x, inO (σ x) = inO x}
  mul_mem' {σ τ} hσ hτ x := by
    have h1 : ∀ x, inO (σ x) = inO x := hσ
    have h2 : ∀ x, inO (τ x) = inO x := hτ
    rw [Perm.mul_apply, h1, h2]
  one_mem' _ := rfl
  inv_mem' {σ} hσ x := by
    have h1 : ∀ x, inO (σ x) = inO x := hσ
    rw [← h1 (σ⁻¹ x)]
    simp

theorem K1_le_stabO : K1 ≤ stabO := by
  rw [K1_eq, Subgroup.closure_le]
  rintro x (rfl | rfl)
  · show ∀ y, inO (iA y) = inO y
    decide +kernel
  · show ∀ y, inO (iB y) = inO y
    decide +kernel

/-! ### The four subgroups -/

/-- `g0 = 1`. -/
def g0 : Perm (Fin 275) := 1

/-- The conjugator `g1`, a word in `A, B`. -/
def g1 : Perm (Fin 275) := A * B⁻¹ * A * B * B

/-- The conjugator `g2`, a word in `A, B`. -/
def g2 : Perm (Fin 275) := B⁻¹ * A * B⁻¹ * B⁻¹ * A * B

/-- The conjugator `g3`, a word in `A, B`. -/
def g3 : Perm (Fin 275) := A * B⁻¹ * A * B * A * B⁻¹ * A * B⁻¹ * A

/-- `g i` conjugates `K1` to `K i`. -/
def g : Fin 4 → Perm (Fin 275) := ![g0, g1, g2, g3]

theorem g_mem (i : Fin 4) : g i ∈ McL := by
  fin_cases i
  · exact one_mem _
  · show g1 ∈ McL
    unfold g1
    P_mem
  · show g2 ∈ McL
    unfold g2
    P_mem
  · show g3 ∈ McL
    unfold g3
    P_mem

/-- `A = McL.a` or `B = McL.b` moves the set `g i O`. -/
theorem moves : ∀ i : Fin 4, (¬ ∀ x, inO ((g i)⁻¹ (A x)) = inO ((g i)⁻¹ x)) ∨
    (¬ ∀ x, inO ((g i)⁻¹ (B x)) = inO ((g i)⁻¹ x)) := by
  decide +kernel

/-- The conjugate `g i K1 (g i)⁻¹`. -/
def Kp (i : Fin 4) : Subgroup (Perm (Fin 275)) := K1.map (MulAut.conj (g i)).toMonoidHom

theorem Kp_le (i : Fin 4) : Kp i ≤ McL := by
  rintro _ ⟨k, hk, rfl⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  exact mul_mem (mul_mem (g_mem i) (K1_le_P hk)) (inv_mem (g_mem i))

theorem mem_Kp (j : Fin 4) {w : Perm (Fin 275)} (hw : w ∈ K1) : g j * w * (g j)⁻¹ ∈ Kp j :=
  ⟨w, hw, by simp [MulAut.conj_apply]⟩

theorem Kp_pres (i : Fin 4) : ∀ k ∈ Kp i, ∀ x, inO ((g i)⁻¹ (k x)) = inO ((g i)⁻¹ x) := by
  rintro _ ⟨w, hw, rfl⟩ x
  have := K1_le_stabO hw ((g i)⁻¹ x)
  simpa [MulAut.conj_apply, Perm.mul_apply] using this

/-- The four subgroups of `McL`. -/
def K (i : Fin 4) : Subgroup McL := (Kp i).subgroupOf McL

/-- `K i ≅ M₂₂`. -/
noncomputable def equivM22 (i : Fin 4) : K i ≃* M22 :=
  (Subgroup.subgroupOfEquivOfLe (Kp_le i)).trans
    ((K1.equivMapOfInjective _ fun _ _ h ↦ (MulAut.conj (g i)).injective h).symm.trans
      nonempty_K1_equiv.some)

theorem noWitnessFreeQuotient_K (i : Fin 4) :
    ∀ (N : Subgroup (K i)) [N.Normal], ¬ IsWitnessFreeSimple (K i ⧸ N) :=
  noWitnessFreeQuotient_of_mulEquiv (equivM22 i).symm CDCompact.Mathieu.noWitnessFreeQuotient_M22

theorem K_ne_top (i : Fin 4) : K i ≠ ⊤ := by
  intro h
  rcases moves i with hA | hB
  · have : (⟨A, A_mem⟩ : McL) ∈ K i := h ▸ Subgroup.mem_top _
    rw [K, Subgroup.mem_subgroupOf] at this
    exact hA (Kp_pres i _ this)
  · have : (⟨B, B_mem⟩ : McL) ∈ K i := h ▸ Subgroup.mem_top _
    rw [K, Subgroup.mem_subgroupOf] at this
    exact hB (Kp_pres i _ this)

/-! ### The triple intersections generate `McL` -/

/-- The join of the triple intersections, inside `Perm (Fin 275)`. -/
def Sp : Subgroup (Perm (Fin 275)) := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map McL.subtype

theorem mem_Sp {h : Perm (Fin 275)} (i : Fin 4) (hK : ∀ j, j ≠ i → h ∈ Kp j) : h ∈ Sp := by
  obtain ⟨j, hj⟩ : ∃ j : Fin 4, j ≠ i := ⟨i + 1, by fin_cases i <;> decide⟩
  exact ⟨⟨h, Kp_le j (hK j hj)⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hji ↦ Subgroup.mem_subgroupOf.2 (hK j hji)), rfl⟩


/-- An element of the triple intersection omitting `K 0`. -/
def h1 : Perm (Fin 275) where
  toFun := look 0x19df909463690b0c0416220b6403487ae68182deceb7fb011f11780b974f87bc0548cb07b4486fb4b3b958ec803a5d43a73c11023f3c2f020be290055a2316c39848611025aad413419e4074c0510ecc7a2fcbab3312d18a5c09b64e0fe6538096e248be5402c36c2116c6642c962882507dbaed362a84e19418914af50681138b93d8ccb6a13ca6852cf0bbbcf8182f9a976567ea38c90f5aa28feb066b621a4f538d9cb07448c400954f84536e33b818ea743998424c1358a16eab37a483668890e4ca8d1ab1ce4604997992c44e91c3b0a2ba40aa1a29b7ca23742080984d5eabc4a0a2d118060578908603c720be0a401c3a0cc3b28208c6154f008fc411f3e9b6b80b079326e54b4c92a66e35c424e570a8b21c3495150944b8ac68ce619c4f4e179831460e81121ad0b681d888a2228c9bc7d
  invFun := look 0x19df909463690b0c0416220b6403487ae68182deceb7fb011f11780b974f87bc0548cb07b4486fb4b3b958ec803a5d43a73c11023f3c2f020be290055a2316c39848611025aad413419e4074c0510ecc7a2fcbab3312d18a5c09b64e0fe6538096e248be5402c36c2116c6642c962882507dbaed362a84e19418914af50681138b93d8ccb6a13ca6852cf0bbbcf8182f9a976567ea38c90f5aa28feb066b621a4f538d9cb07448c400954f84536e33b818ea743998424c1358a16eab37a483668890e4ca8d1ab1ce4604997992c44e91c3b0a2ba40aa1a29b7ca23742080984d5eabc4a0a2d118060578908603c720be0a401c3a0cc3b28208c6154f008fc411f3e9b6b80b079326e54b4c92a66e35c424e570a8b21c3495150944b8ac68ce619c4f4e179831460e81121ad0b681d888a2228c9bc7d
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h1_Sp : h1 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h1 = g 1 * (iB * iA * iA * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iA * iA * iB * iB) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h1 = g 2 * (iB * iA * iB⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB * iB * iB * iA * iB * iB * iA) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h1 = g 3 * (iB * iA * iB * iB * iB * iA⁻¹ * iB⁻¹ * iB⁻¹ * iA * iA * iB * iA * iA) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 0`. -/
def h2 : Perm (Fin 275) where
  toFun := look 0x2e886cb599a6166d86be116a63dc1936cc671f960c72fba1e4126c8b8210a22971eab507bf4e2205c3498a842d3a94afe73b99ca444f360ce89450250c6311b19f6e23a1ad1aab033b8141a3cc0c630488184a85680369da88619380a6a1e1f4a6ad3c44972ef5b8c1e81b8781163014e8b178ac6a2a870951f421d22141a8938571538d5ea182a69323d0407d5025498e8668c24239aa9084b7dc0c405b742eec51a08c01e004097c2b839e99ebb3b8c852d708901e23f00862186c6b3021c1570998ca646e11d94817f84c0ef6063ac4e585032072c95e948a05127b08384c25838508f310d9eee48890848723829d30bf0ea48aaa91b9185a34489d99ab606be86aae3e27cea492c80928416d88948f04b200764d5a3402c6e42864d0142f3f0e6f9799285e5b43b45bc972eb4d82b201898de7f
  invFun := look 0x2e886cb599a6166d86be116a63dc1936cc671f960c72fba1e4126c8b8210a22971eab507bf4e2205c3498a842d3a94afe73b99ca444f360ce89450250c6311b19f6e23a1ad1aab033b8141a3cc0c630488184a85680369da88619380a6a1e1f4a6ad3c44972ef5b8c1e81b8781163014e8b178ac6a2a870951f421d22141a8938571538d5ea182a69323d0407d5025498e8668c24239aa9084b7dc0c405b742eec51a08c01e004097c2b839e99ebb3b8c852d708901e23f00862186c6b3021c1570998ca646e11d94817f84c0ef6063ac4e585032072c95e948a05127b08384c25838508f310d9eee48890848723829d30bf0ea48aaa91b9185a34489d99ab606be86aae3e27cea492c80928416d88948f04b200764d5a3402c6e42864d0142f3f0e6f9799285e5b43b45bc972eb4d82b201898de7f
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h2_Sp : h2 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h2 = g 1 * (iB⁻¹ * iA * iB * iA * iA * iB⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB * iB * iA * iB) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h2 = g 2 * (iA * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h2 = g 3 * (iA * iA * iB * iA * iA * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA * iB * iA) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 1`. -/
def h3 : Perm (Fin 275) where
  toFun := look 0x4241439741703c283d804f03e51a39ccc56ec2ca2a76db041a621c2e522653410128327ac44f827393480ab46114cb10f73a41fb05132f174be5602428bf580f05477092f52e2961a256ce1383621afe2ebfda03a322b9be370d0595e9b6e001f0994f325f4353728534884503d62ca6631957046a0fce22f0ea55bc6d8412462a0790193a1c252d50c5b7dbb1f88287148ece4419f4fcc08933c2a9640b8816424e3cc86a97bb5c8a302d34cf28b3601e061919bbc8eb325a8948ce529a85a037184dac177b298370028041e82c644099b0a17158226737831888431b1d0ea8752316ee5400620c922697db24f76c1c1cb878a6220d580811b4e02f32da23b0415cd293120815ab23a1508c850fbac4a4130964c08f119e9e02127089dc7533234aa73860f4904415a7cd64c7c80954363faedd234
  invFun := look 0x22de4397424d9a0f8116224a31f115c8ac3a9686e6065331ca954bae40ebd3f98de65d4127c7619390547e961112c030f73c14909033a19a03462a9606bf7f8d482ce3f19470ab3d3b862c9451b0b2af192c1745b272ba085169badfc8c6e381ace201385f43c24b4534ec380a162db60b1852df56815004c80188d66d839b96ca0052ed3a83602d5783a6aa214cf516111f2e60e418244a3c2cda4b426a64485047a510e4701a351cf185868f3096c2442827083bd52cf29add4877049a85af72a04df0c727bf03e1d210cd970e4c1ec3ce91715822267524a025f2005c860837a6d440d38894fa0c40a1040f6554201cda1832220fb62011700039bd1427c5415cd25c05b65a90c7838c422b0d858302a11c354e9c30b0ce8463230912dd3335caa5e590f5fa5242c45bc2f3b279da363401a14be
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h3_Sp : h3 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h3 = g 0 * (iA * iB * iA * iB * iB * iB * iB * iB * iA * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h3 = g 2 * (iA * iB * iA * iB * iA * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA * iB * iA * iB * iA⁻¹) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h3 = g 3 * (iA⁻¹ * iB⁻¹ * iA⁻¹ * iB * iB * iA * iB⁻¹ * iA⁻¹ * iB * iA⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 1`. -/
def h4 : Perm (Fin 275) where
  toFun := look 0x1d91acb2907d50363dba9a61d13bb8f2cc56935d8fb16bb552d7103e986657bc39ea024a3f062a380b8118ef5094cd64473c156c9071af023063812d9cca2836832757935a0ed848a25fa10560a59ac04f1096adf2431074880d39531042f9f5f0862e8cd723541308e6375501162bf62a59569b8196da2591f1f9d22547adcf82e09441c86067b41323f53946226e203a2129d780012afe8912868c615b8a04ff6ca88b40d341888aeb219e1cc073622da82a64ad1e2c804bcc3014529a9b603132ed7a8030a989e4158384cc2c5982e1a6f500f57467850315c69318890a1e0081492160ba917c9285b71381b60a5c1cb823abc0c743903c78d22a8e4e24e2615d0823120e1bab26a9508c872e0c0db007b0bc390849be506211db1d1c777a028bc9a86158c90f40a7cb0083d0c914283f84dbc15
  invFun := look 0x22d2a9e063d8b20f2194d221c6ab81ccc055a15de2042231a2f2803e834bd7b87dea133735ce28f76419fd013e4294a92739e5849d71a18bcee64004524234b6906d47e3584e75848d1529a4db759b0488370e6700b2215ec67cad87ecc58114cae233155723c5139592722d8a1625f1d14606cf56acdfb0d4b988d64678209d6570532d20415604132c11f2b91af30d911a6e45185622ed3b015a4c4122f09a2d0cadc166401a997ca18581e0a7a0a449b0385a8dc62df2c2504277749a8a07f2a175f00d279f8c69c5f84576235520550091703866267543d2cdb308c2042f6f22892c71d894fae83db28c0934c29cac350bb14642a5a43170895d019e2220f281fe5c439d19c048399d482b1613830fb87132101d2030db26d23920006c0127dc2d01b0f500522d048de083c0e494b2343d0968e
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h4_Sp : h4 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h4 = g 0 * (iA⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB⁻¹) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h4 = g 2 * (iA⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB * iB * iA * iB * iA * iB) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h4 = g 3 * (iA * iB⁻¹ * iA * iB * iA⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA * iB * iB * iA * iB⁻¹ * iA) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 1`. -/
def h5 : Perm (Fin 275) where
  toFun := look 0x30d2a6687bd85e0f123a5a62a20bb9c8aa0a214a2f0651c060f247ae4ecf87bc3892325bbf0910057419be964029614e873a40770571b89a0e07692dba2d583687cd46bb5938d8849149ce1608a410b32ebfd748c189c80a378911d9e5b348d0ca864f325f4b87985caa88660a162db453bcd83f3bc10441e0c829d4a410250c8a0312ecf2d54c045329b41bb222a22011122e67d8551ac80d2bcfab421af204424b9b902eb34049120d159e13a7a55be4ea1d19b182cfe04a08daad299a97e7f134417aa12e27c46272804196636002c9858171596a5435832025f163449a596f0e9eaf161095a49243a120e93563641c3572928261c620d878be39bd18efd8695db84f3dc219cb23019c8d0b30aa430a30faa0e8380da2d4e215b1c51d031c9f9345e860f4f8522d298decd038098a04018180200
  invFun := look 0x30d2a6687bd85e0f123a5a62a20bb9c8aa0a214a2f0651c060f247ae4ecf87bc3892325bbf0910057419be964029614e873a40770571b89a0e07692dba2d583687cd46bb5938d8849149ce1608a410b32ebfd748c189c80a378911d9e5b348d0ca864f325f4b87985caa88660a162db453bcd83f3bc10441e0c829d4a410250c8a0312ecf2d54c045329b41bb222a22011122e67d8551ac80d2bcfab421af204424b9b902eb34049120d159e13a7a55be4ea1d19b182cfe04a08daad299a97e7f134417aa12e27c46272804196636002c9858171596a5435832025f163449a596f0e9eaf161095a49243a120e93563641c3572928261c620d878be39bd18efd8695db84f3dc219cb23019c8d0b30aa430a30faa0e8380da2d4e215b1c51d031c9f9345e860f4f8522d298decd038098a04018180200
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h5_Sp : h5 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h5 = g 0 * (iA * iB⁻¹ * iA * iB * iB * iA * iA * iB * iB * iB * iA * iA) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h5 = g 2 * (iB * iB * iA * iA * iB⁻¹ * iB⁻¹ * iA * iB * iA⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h5 = g 3 * (iA * iB * iB * iA * iA * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iA * iB * iB * iA * iB * iA⁻¹) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 2`. -/
def h6 : Perm (Fin 275) where
  toFun := look 0x3741d10223a410284b94176fd1c41936eb038a878c72f8c610fc451fdb051340256e9e79a995e1c6215cf2ec8212e1ccd7399154b35a841c27d6c972242331b19bef91eab88ed36a281905562975d05a659bca8d1803699eef3613890275822568bc84a1972887aa31c6bd7201144bf78b595a2203394f6a80b3c8d2183e2c50ad23f3d0e21782a653474859c92a2521079223002a38c4b63c3ed7cb81dae9428415a08c03a7d27dc0a3549ddda8b3d0c8529808a593a416508492c3161654af733850cae66da3402817f8999cde2db30d45877029a0c90d931f10a27b0840527510cdac16a9182b0f2524ce01f12065af0143a0035071b8d86a34199d9fc90178005a6b41c08eb0c60179283f6e2b0dc4d2024816f0298e47ca44e29c8a6601048e6e207c441a0c0e959ed0d81aad1eb20184cc22e
  invFun := look 0x3741d10223a410284b94176fd1c41936eb038a878c72f8c610fc451fdb051340256e9e79a995e1c6215cf2ec8212e1ccd7399154b35a841c27d6c972242331b19bef91eab88ed36a281905562975d05a659bca8d1803699eef3613890275822568bc84a1972887aa31c6bd7201144bf78b595a2203394f6a80b3c8d2183e2c50ad23f3d0e21782a653474859c92a2521079223002a38c4b63c3ed7cb81dae9428415a08c03a7d27dc0a3549ddda8b3d0c8529808a593a416508492c3161654af733850cae66da3402817f8999cde2db30d45877029a0c90d931f10a27b0840527510cdac16a9182b0f2524ce01f12065af0143a0035071b8d86a34199d9fc90178005a6b41c08eb0c60179283f6e2b0dc4d2024816f0298e47ca44e29c8a6601048e6e207c441a0c0e959ed0d81aad1eb20184cc22e
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h6_Sp : h6 ∈ Sp := by
  refine mem_Sp 2 fun j hj ↦ ?_
  fin_cases j
  · rw [show h6 = g 0 * (iA * iA * iB * iA * iA * iB * iB * iA * iB * iA * iB * iA * iB) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h6 = g 1 * (iA * iB * iA⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA * iA * iB⁻¹) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h6 = g 3 * (iB⁻¹ * iA * iA * iB⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA * iA * iB * iB * iB) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 3`. -/
def h7 : Perm (Fin 275) where
  toFun := look 0x2f960f4061cc106a1594c32ae0d190f2774130890514988400ca18804e4a07fa99a89c798b0fa4e4791d8a748312d4a2874411b25b19a18b8b64a1bd82f72fbada6dd27b59a4494031d10544dbd43ce685b853e905a16a0af1138ec7e255d345f0bc6587cb04355b81c6d572010cb1102bf5669852060410d0b9fe143a4f2881a573f1e0948b14a107aac848916a6c6e39d4e9d77888d2af88119f3120e0392ed750bf804e50915482913b319da16661819e8e280c12c8c6f229be6d048d91adb30bed62da11c39e42a01b4186fc568dd9aea5eb89922674c3200624d20604595cb219cb8770506a448098d88106c20d327126adc16133d14868154a8740e89540b884675d9ecea9203179543c16bb2063905130710708a1d0ac03e28c8a6e193d83640079587d0f54afdf42f33174e0b2343c0d708
  invFun := look 0x221608b06189505265a952e000e3ad8ae61093486517ba095c5c3302512bd6e0499d107998588024791cf2226d160a6e74933100b35a95994b6369bdb09334191ca3f4235968f56cb557c5e3a924b2775dbf0aa4a691e9da412ec09ba1805448aebc15afc96481d3812ac756810cb1146420b6985b894162f48bd9d2ab0b28906f864a8d20f46793c7aac429c466df7f8a0f8c8779d0d2704e1b860d10d388329a1f40c9cd35327de217150de0a9e821ec52ec873e478056f050d89400c311a031601d630621140ce766d8980ce17231898b950038fcd0850da00736bbc0761e75275a901772282a445c0b4fa1060835322461290401d2d1a88a357184df672040b846f28598136e861951809631a39fca95d334648708c1e12aa539e068461c1fc364007a19430f1c87cd70d1889d5eb22fa05f4fd
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h7_Sp : h7 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h7 = g 0 * (iA⁻¹ * iB⁻¹ * iA * iA * iB * iB * iA * iB⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h7 = g 1 * (iA * iB⁻¹ * iA * iA * iB * iA * iA * iB⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h7 = g 2 * (iB⁻¹ * iA * iB * iB * iB * iA * iB * iA * iB * iB * iA * iB) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj

/-- An element of the triple intersection omitting `K 3`. -/
def h8 : Perm (Fin 275) where
  toFun := look 0xf0807c0618a1ae841a96120030168eb042307460ee7f9b95c5c7dbe970a049bc9801779bd9880b5b40136221bba8a70c351dc0cad4aa19948f5bb7920dc211e84e9d278b9a41861b552c556289498cc50b84bcc15a1919ef1698c990f55d090aebc06afd72f96fbbd6ac759810ca10463f5c8ac3692404084e186146c51a8996f813059b0a776a1132980cb45c63a7b8d916dd701d036af48a0886713db890a9a85a28405d33950831043b6852787306a0a8e28121100537bf956a435b9c22633f8c562c6344394d0716b2500fc2dc18b24b5e839a07e748a08e736b8e470cd2c0fd547228c0c684444b6cfb11250ac7b1209a509c4d75a486a4519b08cd0117b58be121f070f2526ca7d9cbe01bb028810507a042a469d92ed47a2782a211d8b0d2b007959770f7807c02a803b94e0b211aa41308
  invFun := look 0xf0807c0618a1ae841a96120030168eb042307460ee7f9b95c5c7dbe970a049bc9801779bd9880b5b40136221bba8a70c351dc0cad4aa19948f5bb7920dc211e84e9d278b9a41861b552c556289498cc50b84bcc15a1919ef1698c990f55d090aebc06afd72f96fbbd6ac759810ca10463f5c8ac3692404084e186146c51a8996f813059b0a776a1132980cb45c63a7b8d916dd701d036af48a0886713db890a9a85a28405d33950831043b6852787306a0a8e28121100537bf956a435b9c22633f8c562c6344394d0716b2500fc2dc18b24b5e839a07e748a08e736b8e470cd2c0fd547228c0c684444b6cfb11250ac7b1209a509c4d75a486a4519b08cd0117b58be121f070f2526ca7d9cbe01bb028810507a042a469d92ed47a2782a211d8b0d2b007959770f7807c02a803b94e0b211aa41308
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h8_Sp : h8 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h8 = g 0 * (iB * iA * iB * iA * iB * iB * iB * iB * iA⁻¹ * iB⁻¹ * iB⁻¹ * iA * iB * iB * iB) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h8 = g 1 * (iB * iB * iB * iB * iB * iA * iB * iA⁻¹ * iA⁻¹ * iB⁻¹ * iA⁻¹ * iB * iA⁻¹ * iB⁻¹ * iA) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h8 = g 2 * (iA * iB * iA * iB⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹ * iB⁻¹ * iB⁻¹ * iA⁻¹ * iB⁻¹) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj

theorem A_eq_h : A = h3 * h7⁻¹ * h4⁻¹ * h4⁻¹ * h6⁻¹ * h7⁻¹ * h4⁻¹ * h3⁻¹ * h7⁻¹ * h4 * h6⁻¹ * h3⁻¹ * h1 * h7⁻¹ * h6⁻¹ * h5⁻¹ * h6⁻¹ * h3⁻¹ * h6⁻¹ * h7⁻¹ * h6⁻¹ * h3⁻¹ * h7⁻¹ * h4⁻¹ * h3⁻¹ * h7⁻¹ * h5⁻¹ * h6⁻¹ * h1⁻¹ * h3⁻¹ * h2⁻¹ * h7⁻¹ * h6⁻¹ * h5⁻¹ * h6⁻¹ * h3⁻¹ * h6⁻¹ * h7⁻¹ * h6⁻¹ * h3⁻¹ * h7⁻¹ * h4⁻¹ * h3⁻¹ * h7⁻¹ * h5⁻¹ * h6⁻¹ * h1⁻¹ * h3⁻¹ * h2⁻¹ * h1⁻¹ * h1⁻¹ * h7⁻¹ * h6⁻¹ * h5⁻¹ * h8⁻¹ * h4⁻¹ * h6⁻¹ * h8⁻¹ * h4⁻¹ * h4⁻¹ * h6⁻¹ * h1⁻¹ * h7 * h4⁻¹ * h7 * h6⁻¹ * h7⁻¹ * h6⁻¹ * h5⁻¹ * h6⁻¹ * h3⁻¹ * h6⁻¹ * h7⁻¹ * h6⁻¹ * h3⁻¹ * h7⁻¹ * h4⁻¹ * h3⁻¹ * h7⁻¹ * h5⁻¹ * h6⁻¹ * h1⁻¹ * h3⁻¹ * h2⁻¹ * h3 * h2 * h4⁻¹ * h7⁻¹ * h6⁻¹ * h5⁻¹ * h6⁻¹ * h3⁻¹ * h6⁻¹ * h7⁻¹ * h6⁻¹ * h3⁻¹ * h7⁻¹ * h4⁻¹ * h3⁻¹ * h7⁻¹ * h5⁻¹ * h6⁻¹ * h1⁻¹ * h3⁻¹ * h2⁻¹ * h1⁻¹ * h1⁻¹ * h7⁻¹ * h6⁻¹ * h5⁻¹ * h8⁻¹ * h4⁻¹ * h6⁻¹ * h8⁻¹ * h4⁻¹ * h4⁻¹ * h6⁻¹ * h1⁻¹ * h7 * h4⁻¹ * h7 * h6⁻¹ * h7⁻¹ * h6⁻¹ * h5⁻¹ * h6⁻¹ * h3⁻¹ * h6⁻¹ * h7⁻¹ * h6⁻¹ * h3⁻¹ * h7⁻¹ * h4⁻¹ * h3⁻¹ * h7⁻¹ * h5⁻¹ * h6⁻¹ * h1⁻¹ * h3⁻¹ * h2⁻¹ * h3 * h2 * h4⁻¹ * h7⁻¹ * h6⁻¹ * h5⁻¹ * h6⁻¹ * h3⁻¹ * h6⁻¹ * h7⁻¹ * h6⁻¹ * h3⁻¹ * h7⁻¹ * h4⁻¹ * h3⁻¹ * h7⁻¹ * h5⁻¹ * h6⁻¹ * h1⁻¹ * h3⁻¹ * h2⁻¹ * h4⁻¹ := by
  decide +kernel

theorem B_eq_h : B = h7⁻¹ * h6 * h1 * h7 * h2⁻¹ * h8⁻¹ * h4⁻¹ * h8⁻¹ * h1⁻¹ * h4 * h6⁻¹ * h5 * h4⁻¹ * h2 * h7⁻¹ * h6⁻¹ * h4⁻¹ * h6⁻¹ * h7 * h2⁻¹ * h8⁻¹ * h4⁻¹ * h8⁻¹ * h6⁻¹ * h2⁻¹ * h8⁻¹ * h4⁻¹ * h8⁻¹ * h4 * h6⁻¹ * h1⁻¹ * h3⁻¹ * h7⁻¹ * h6⁻¹ * h4⁻¹ * h6⁻¹ * h7 * h2⁻¹ * h8⁻¹ * h4⁻¹ * h8⁻¹ * h6⁻¹ * h2⁻¹ * h8⁻¹ * h4⁻¹ * h8⁻¹ * h4 * h6⁻¹ * h1⁻¹ * h3 * h4⁻¹ * h7⁻¹ * h6⁻¹ * h4⁻¹ * h6⁻¹ * h7 * h2⁻¹ * h8⁻¹ * h4⁻¹ * h8⁻¹ * h6⁻¹ * h2⁻¹ * h8⁻¹ * h4⁻¹ * h8⁻¹ * h4 * h6⁻¹ * h1⁻¹ * h3 := by
  decide +kernel


set_option maxRecDepth 20000 in
/-- **The triple intersections generate `McL`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hS : ∀ h ∈ ({h1, h2, h3, h4, h5, h6, h7, h8} : Set (Perm (Fin 275))), h ∈ Sp := by
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
    rintro h (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [h1_Sp, h2_Sp, h3_Sp, h4_Sp, h5_Sp, h6_Sp, h7_Sp, h8_Sp]
  have m1 := hS h1 (by simp)
  have m2 := hS h2 (by simp)
  have m3 := hS h3 (by simp)
  have m4 := hS h4 (by simp)
  have m5 := hS h5 (by simp)
  have m6 := hS h6 (by simp)
  have m7 := hS h7 (by simp)
  have m8 := hS h8 (by simp)
  have hPle : McL ≤ Sp := by
    rw [McL_def, Subgroup.closure_le]
    rintro _ (rfl | rfl)
    · rw [SetLike.mem_coe, ← A_eq, A_eq_h]
      repeat' with_reducible (first | exact m1 | exact m2 | exact m3 | exact m4 | exact m5 | exact m6 | exact m7 | exact m8 | apply mul_mem | apply inv_mem)
    · rw [SetLike.mem_coe, ← B_eq, B_eq_h]
      repeat' with_reducible (first | exact m1 | exact m2 | exact m3 | exact m4 | exact m5 | exact m6 | exact m7 | exact m8 | apply mul_mem | apply inv_mem)
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hPle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`McL` carries a four-subgroup family** ([AS, (6.13)]): four conjugates of a maximal
`M₂₂` (orbits `22 + 77 + 176` on `275` points). -/
noncomputable def fourSubgroupData : FourSubgroupData McL where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.McL275
