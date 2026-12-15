/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyThree.Simple
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Conway.Three.Basic
import CDCompact.Shared.GroupTheory.Perm.Diagonal
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.CarriersM23M24
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.Witness
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation

/-!
# A four-subgroup family for `Co₃` ([AS, (6.5)])

`Co3 = ⟨Co3.a, Co3.b⟩ ≤ Perm (Fin 276)`: TauCeti's ATLAS permutation model of the third Conway
group (`TauCeti.Sporadic.Co3`, onto which the presented carrier maps by `exists_surjective_Co3`).

Construction from `M₂₃`: four conjugates `K i = g i K1 (g i)⁻¹` of a maximal
subgroup `K1 ≅ M₂₃` (orbits `23 + 253`) form a `FourSubgroupData Co3`:
* `K1 ≅ M₂₃`: `K1 = ψ.range = ⟨iA, iB⟩` with `iA, iB` short words in `Co3.a, Co3.b` satisfying
  the nine relators of TauCeti's presented `M₂₃`, which is simple (`nonempty_mulEquiv_M23`,
  `isSimpleGroup_M23`), so `K1 ≅ M23` (`Perm.nonempty_mulEquiv_range_of_isSimpleGroup`), of
  order `10200960`, with no witness-free simple quotient;
* `K1` preserves its `23`-point orbit `O`, and `Co3.a` or `Co3.b` moves `g i O`, so `K i ≠ ⊤`;
* elements of the triple intersections (of orders `4, 2, 2, 2`) generate `Co3.a` and `Co3.b`.

Permutations are tables packed into one natural number (`look`, `9`-bit fields), as in
`McL/McLFour.lean`; `A = Co3.a` and `B = Co3.b` are checked once, and every other check uses the
packed tables. Data: the words `iA, iB`, the conjugators, the five involutions `h k` of the triple
intersections and the words were found with GAP.
All checks are `decide +kernel`.
-/

namespace CDCompact.Co3276

open TauCeti TauCeti.Sporadic Equiv MulAction

/-- Entry `i` of a permutation table packed into `9`-bit fields: the kernel reads it by one
shift, and `i` is used only once. -/
def look (t : ℕ) (i : Fin 276) : Fin 276 :=
  ⟨(t >>> (9 * i.val)) % 512 % 276, Nat.mod_lt _ (by decide)⟩

/-! ### The subgroup `K1 ≅ M₂₃` -/

/-- The table of `Co3.a`. -/
def A : Perm (Fin 276) where
  toFun := look 0x2bc49643a70a8c36133fb7404d4773016e6b1bb19cef340afd1eaf4b39226c917a21a6b82c168a0e944b6542a552434eec145b113023423d944d7611496c1a662560eef38175e20d562c04042812347c8c4b8d8c08629b3da43d131e154612298e163c029ed0e002742860de13a719cc54f9958ef5333a0504064044ec3315c3c30247e188d51181bdc323136930d2386b441fa3948b8d62db80935b0e20629c928e28874201c5eaf1005f05c3150df783b166a0482b842e08481d963f1696db47c338c8e41e1a83e0cf83411126a94e965e5007c804bc5456ad010d538c148efb651b828944530dfc552185da2791a095cc7e0b248e6484d92d7c6c75aadca2e4d2d608dc87298ac5c3a9199a747d2649e411d848087d750b044ed6807c06853d19054ff4f05610b95d0281283252ec0c82071bc52f4
  invFun := look 0x7cc493892510add47a5ead8de0d6c9849c2d4db3d165808115229f2608cae604d389580080165aa776c41c30761986de0aa808f462fa472221e703c2d2142c461a5dc897024ca1087ab148217632c44adb3692df0a756c0960e62337dd1067f0d4fe7e0302c18f482b745c523ac451ad27e1c8a6d319304b879430a9d8eb87385da745783cb6b21b8bc44e565bedb4482e8e91e737ea119ccc7391ddef65cb2028e304011fe7d858f038685d04c80c274a944e241c9949ed7011292e34822752a5f33aad5c125f27980c93e155ac28353c8b4f3898a4885463b7906f110add14961b01d0a38268997e5e21b4040a83633588bc0fc41209481b28c63f5219930b57b8c0d61a5184402a959b0c7ca072064e2d10b191048086b7132a1210ec1c49860794c813100da8873d828125137015761d0ac24acb8
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The table of `Co3.b`. -/
def B : Perm (Fin 276) where
  toFun := look 0x2dae4608b43894da2485b248a2103b548c85600f9b899433f8145d5c0a56a6a7b308c2f431b4c0c227793cf63653ba08712679b1f0a808b8a1468590408ee97eb58de964f8f4a01e70425823c5f1e528143d0349c6e639594076212387e261c25c10714e249d4cc4e96974b4478e4a4ff5fb69e6655d8a8fa1644848b908692dc5a582ab44f8054d910f0d8738d52a7e26be462cd59bde1ae5881c0061b7612534db6b964ce333fa419ca25094552377712004e656295ba8a0ec4cc05735a3082f253198567219291a88d3b979f864642a876233a0bd070749c4400172fb841c182a40d602c5e415470480a2204d94f1a55c1a098e816288043d3001402b432b10e055dac439ada1caf3a929f50c62bc0c427683d480c66187c12f1830317afb41205c6de0794c68e46fa11222e2593156047588194cb
  invFun := look 0x373a0a48b1b0a51a2485b85a4a42a05c8c44251048637583f9b65d0a09524e5473dc3cf4569a03022779dc5a8701ae5b8ea4b9d1180c08b889cd305840e301422b8809841b6a0c617928d3c1f739f520b800006145b63870462c0dbd9a30357b3c2a4755ad624fb510a9f2b447b7c6049140f4647302968f2e47599ce462229f0f6c56b8fd6ebb4da1600355f3612acd29ae8127e59b08c06a881c14e4287bfe080a2a84c24333fa51529d76b2d9c992fb104e5715991788a6cb221ae635be07ce040999585c79885ea6d27979f8a589ad904a0363193e4b072c4f4d5773252606038990c766ec16129a74b0cd21d60c09acd02c8e964bf3c3b12c0d4018d23112b021424832aa9f438103021d0c2c3c210020d350de2f440f0624c282a05ccc1da99c6de0793594161cbf432bd83bc53804449d46851
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The image of the presentation generator `a` of `M₂₃` (order `2`). -/
def iA : Perm (Fin 276) where
  toFun := look 0x643a96310763e8c10c859394662259420a9a131a5d27824bf908fc66439748c61239a8f41938098f07797d430f44c4a02b95f15cd41671b8992f21cb797843050f43a352aab82ef5341147e1a4baa4fcfb288d1c313638bcb048443dd3c4a1439c5cdd02be5d0143e2a924b45982e22861c358c62b4e2d99c0c01a04c82184a75da2341b0544ab4dc106e9667a612a90072d4329447bd8daf845a29d6c31b2c088fd4f8ed4c803fb34f2b716800fb00278b0406c329708e702016d1a7435b9604d309198e6a556c203d0d77178ba72370a826c573071ae07268c197063bc28a6f183b01fec438919a4856e06c7c6f68905b41f410e9beaf4ca1db0ca19bcc1252632f4f676561684abf0140c52245008948751e185b2562134122066ab9010b82c99c221007a4c02a85936c62152a06176045389c1a7a
  invFun := look 0x643a96310763e8c10c859394662259420a9a131a5d27824bf908fc66439748c61239a8f41938098f07797d430f44c4a02b95f15cd41671b8992f21cb797843050f43a352aab82ef5341147e1a4baa4fcfb288d1c313638bcb048443dd3c4a1439c5cdd02be5d0143e2a924b45982e22861c358c62b4e2d99c0c01a04c82184a75da2341b0544ab4dc106e9667a612a90072d4329447bd8daf845a29d6c31b2c088fd4f8ed4c803fb34f2b716800fb00278b0406c329708e702016d1a7435b9604d309198e6a556c203d0d77178ba72370a826c573071ae07268c197063bc28a6f183b01fec438919a4856e06c7c6f68905b41f410e9beaf4ca1db0ca19bcc1252632f4f676561684abf0140c52245008948751e185b2562134122066ab9010b82c99c221007a4c02a85936c62152a06176045389c1a7a
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The image of the presentation generator `b` of `M₂₃` (order `4`). -/
def iB : Perm (Fin 276) where
  toFun := look 0x7f9d62270198c024475d2e0b45609b3c1a66150559d0f89c2562e82806cf2fa043a4909b17c18b6396080128af55025ec51230d5ca1f68b006c316f80d96f847311ad0e45408761a11109ea3766c05e4cc683bdaa3c5035df821362707a8639bb5640242b09c2a713a657ea12a2f5cec6122ec56971d209dc813a1c972066926a184502c1c3d0b171bd56777b991004b3b20c80a6131f9f24d1fac0d0d85497c187c4916516553d84526523fa886878698c8530a349893ca43d02912914208d6a1c4b41178164aa40c3127127d5ae6828a1d6c847c34c66a079ad8afb51b243a435f390b8e35a3f4288c6a13e00c3543d1940e272d808f06ea94928d209f4a688798f9d84a0c40cc0fe5b840bc2d59a6040da1601c886d6e130ca5d0b99db2c738c21b65770161e2ae059b9d4ac00c404a386f0653a87
  invFun := look 0x7f982220680360aca14e1d1fc124f3c8b666153599c41898a08cc5283e11adc4bba5a23e17b341a38652a57c2d2c825ecfc58971ca4a2417d720f6f80c6e1b088802a886336592433ba8dc6cb834059ecc6e8f49c580a2c0a2da202e9dee25a92d64655742d4b0a138e8d24711af5fa8a76030ba084cbad0e3f5c2406c70279e968c72f1c402c27a2896c225619cc6ed3ea0cd8622bb6c684440b5cda3000301766b492a950953da3864843f9bdf2784c24e24a75fa9827104d02838c329150e6890b41032962a9c8c22943094304978c25040e0842100b3189f1d0fb210ed181a4a0b06af58639d401d263486691458b982c86aaade00468385cc79879d9c10e79a6c481f56c0cea5a5ba3c0aaf3534d8821722749a687d350042b0b992044583c34fc26298f20a85059b9d4f70f2913e396f2f00eee
  left_inv := by decide +kernel
  right_inv := by decide +kernel

theorem iA_eq : iA = B * B := by decide +kernel

theorem iB_eq : iB = A * B * A * B * B * A⁻¹ * B * B * A⁻¹ * B * B * A * B * A⁻¹ := by decide +kernel

theorem A_eq : A = Co3.a := by decide +kernel

theorem B_eq : B = Co3.b := by decide +kernel

theorem A_mem : A ∈ Co3 := A_eq ▸ Co3.a_mem

theorem B_mem : B ∈ Co3 := B_eq ▸ Co3.b_mem

/-- Membership in `Co3` of a word in `A, B`. -/
local macro "P_mem" : tactic => `(tactic| simp only [mul_mem_cancel_right A_mem,
  mul_mem_cancel_right B_mem, mul_mem_cancel_right (inv_mem A_mem),
  mul_mem_cancel_right (inv_mem B_mem), A_mem, B_mem, inv_mem A_mem, inv_mem B_mem, one_mem])

theorem iA_memP : iA ∈ Co3 := by
  rw [iA_eq]
  P_mem

theorem iB_memP : iB ∈ Co3 := by
  rw [iB_eq]
  P_mem

/-- The images of the presentation generators of `M₂₃`. -/
def imgM (i : Fin SporadicName.M23.presentation.generatorCount) : Perm (Fin 276) :=
  if (i : ℕ) = 0 then iA else iB

set_option maxHeartbeats 1000000 in
/-- **The nine relators of `M₂₃` hold for `iA, iB`.** -/
theorem relatorsM : ∀ t ∈ SporadicName.M23.presentation.transcribed,
    FreeGroup.lift imgM t.toFreeGroup = 1 := by
  suffices key : ∀ Q : GroupPresentation, Q = m23Presentation → ∀ t ∈ Q.transcribed,
      FreeGroup.lift (fun i : Fin Q.generatorCount ↦ if (i : ℕ) = 0 then iA else iB)
        t.toFreeGroup = 1 from
    key _ SporadicName.presentation_M23
  rintro Q rfl
  simp only [m23Presentation_transcribed, List.mem_cons, List.not_mem_nil, or_false,
    forall_eq_or_imp, forall_eq, Relator.lift_toFreeGroup, Relator.eval_mul, Relator.eval_pow,
    Relator.eval_inv, Relator.eval_comm, Relator.eval_gen, one_ne_zero, ↓reduceIte]
  decide +kernel

/-- The presented `M₂₃` mapped into `Perm (Fin 276)`. -/
def ψ : SporadicName.M23.Group →* Perm (Fin 276) :=
  SporadicName.M23.presentation.homEquiv.symm ⟨imgM, relatorsM⟩

/-- The subgroup `K1 ≅ M₂₃`: the image of `ψ`. -/
def K1 : Subgroup (Perm (Fin 276)) := ψ.range

theorem K1_eq : K1 = Subgroup.closure {iA, iB} := by
  rw [K1, ψ, GroupPresentation.range_homEquiv_symm]
  have h : SporadicName.M23.presentation.generatorCount = 2 := by
    rw [SporadicName.presentation_M23]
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
  have : iB ∈ (⊥ : Subgroup (Perm (Fin 276))) := h ▸ iB_mem
  rw [Subgroup.mem_bot] at this
  revert this
  decide +kernel

/-- **`K1 ≅ M₂₃`**: the presented `M₂₃` is simple (it is the simple permutation model, by
`nonempty_mulEquiv_M23` and `isSimpleGroup_M23`), so its nontrivial image `K1` is isomorphic
to it. -/
theorem nonempty_K1_equiv : Nonempty (K1 ≃* M23) := by
  obtain ⟨e23⟩ := nonempty_mulEquiv_M23
  have : IsSimpleGroup M23 := TauCeti.Sporadic.isSimpleGroup_M23
  have : IsSimpleGroup SporadicName.M23.Group := e23.isSimpleGroup
  obtain ⟨eK⟩ := Perm.nonempty_mulEquiv_range_of_isSimpleGroup ψ K1_ne_bot
  exact ⟨eK.symm.trans e23⟩

theorem K1_le_P : K1 ≤ Co3 := by
  rw [K1_eq, Subgroup.closure_le]
  rintro x (rfl | rfl)
  exacts [iA_memP, iB_memP]

/-! ### The `23`-point orbit of `K1` -/

/-- Membership in the `23`-point orbit `O` of `K1`. -/
def inO (x : Fin 276) : Bool :=
  [4, 11, 36, 45, 46, 51, 56, 57, 62, 65, 120, 123, 127, 155, 175,
    178, 189, 223, 236, 240, 244, 256, 271].contains x.val

/-- The permutations preserving `O` setwise. -/
def stabO : Subgroup (Perm (Fin 276)) where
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

/-- The conjugator `g0`, a word in `A, B`. -/
def g0 : Perm (Fin 276) := 1
/-- The conjugator `g1`, a word in `A, B`. -/
def g1 : Perm (Fin 276) := A⁻¹ * B⁻¹ * A * B⁻¹
/-- The conjugator `g2`, a word in `A, B`. -/
def g2 : Perm (Fin 276) := B * A * B * B * A⁻¹ * B * B * A⁻¹ * B
/-- The conjugator `g3`, a word in `A, B`. -/
def g3 : Perm (Fin 276) := A * B * B * A⁻¹ * B * B * A * B⁻¹ * A

/-- `g i` conjugates `K1` to `K i`. -/
def g : Fin 4 → Perm (Fin 276) := ![g0, g1, g2, g3]

theorem g_mem (i : Fin 4) : g i ∈ Co3 := by
  fin_cases i
  · show g0 ∈ Co3
    unfold g0
    P_mem
  · show g1 ∈ Co3
    unfold g1
    P_mem
  · show g2 ∈ Co3
    unfold g2
    P_mem
  · show g3 ∈ Co3
    unfold g3
    P_mem

/-- `A = Co3.a` or `B = Co3.b` moves the set `g i O`. -/
theorem moves : ∀ i : Fin 4, (¬ ∀ x, inO ((g i)⁻¹ (A x)) = inO ((g i)⁻¹ x)) ∨
    (¬ ∀ x, inO ((g i)⁻¹ (B x)) = inO ((g i)⁻¹ x)) := by
  decide +kernel

/-- The conjugate `g i K1 (g i)⁻¹`. -/
def Kp (i : Fin 4) : Subgroup (Perm (Fin 276)) := K1.map (MulAut.conj (g i)).toMonoidHom

theorem Kp_le (i : Fin 4) : Kp i ≤ Co3 := by
  rintro _ ⟨k, hk, rfl⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  exact mul_mem (mul_mem (g_mem i) (K1_le_P hk)) (inv_mem (g_mem i))

theorem mem_Kp (j : Fin 4) {w : Perm (Fin 276)} (hw : w ∈ K1) : g j * w * (g j)⁻¹ ∈ Kp j :=
  ⟨w, hw, by simp [MulAut.conj_apply]⟩

theorem Kp_pres (i : Fin 4) : ∀ k ∈ Kp i, ∀ x, inO ((g i)⁻¹ (k x)) = inO ((g i)⁻¹ x) := by
  rintro _ ⟨w, hw, rfl⟩ x
  have := K1_le_stabO hw ((g i)⁻¹ x)
  simpa [MulAut.conj_apply, Perm.mul_apply] using this

/-- The four subgroups of `Co3`. -/
def K (i : Fin 4) : Subgroup Co3 := (Kp i).subgroupOf Co3

/-- `K i ≅ M₂₃`. -/
noncomputable def equivM23 (i : Fin 4) : K i ≃* M23 :=
  (Subgroup.subgroupOfEquivOfLe (Kp_le i)).trans
    ((K1.equivMapOfInjective _ fun _ _ h ↦ (MulAut.conj (g i)).injective h).symm.trans
      nonempty_K1_equiv.some)

theorem noWitnessFreeQuotient_K (i : Fin 4) :
    ∀ (N : Subgroup (K i)) [N.Normal], ¬ IsWitnessFreeSimple (K i ⧸ N) :=
  noWitnessFreeQuotient_of_mulEquiv (equivM23 i).symm CDCompact.Mathieu.noWitnessFreeQuotient_M23

theorem K_ne_top (i : Fin 4) : K i ≠ ⊤ := by
  intro h
  rcases moves i with hA | hB
  · have : (⟨A, A_mem⟩ : Co3) ∈ K i := h ▸ Subgroup.mem_top _
    rw [K, Subgroup.mem_subgroupOf] at this
    exact hA (Kp_pres i _ this)
  · have : (⟨B, B_mem⟩ : Co3) ∈ K i := h ▸ Subgroup.mem_top _
    rw [K, Subgroup.mem_subgroupOf] at this
    exact hB (Kp_pres i _ this)

/-! ### The triple intersections generate `Co3` -/

/-- The join of the triple intersections, inside `Perm (Fin 276)`. -/
def Sp : Subgroup (Perm (Fin 276)) := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map Co3.subtype

theorem mem_Sp {h : Perm (Fin 276)} (i : Fin 4) (hK : ∀ j, j ≠ i → h ∈ Kp j) : h ∈ Sp := by
  obtain ⟨j, hj⟩ : ∃ j : Fin 4, j ≠ i := ⟨i + 1, by fin_cases i <;> decide⟩
  exact ⟨⟨h, Kp_le j (hK j hj)⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hji ↦ Subgroup.mem_subgroupOf.2 (hK j hji)), rfl⟩

/-- An element of the triple intersection omitting `K 0`. -/
def h1 : Perm (Fin 276) where
  toFun := look 0x1e11c166548274550c094148b078408e14501a408186926b1cc811333194a331b9042eb9553c9e21877871da1f159c5603a701f5ca5971b8812e750138fea85db3506822015d62b269b4884a9679f9b4b436b2862947f3e90ac42f0f8d6c012af908956d8b9e8b8161440acc59b51aae9512ac5a89573cda0dc08205f25551abceadf3126e1c794f0e51c0e340ed78c81a9d1170f47a646422489cd58040410d8abd6cb614c066eb39cc5f0009d38783b9594292451b9d419039c9960a609aa009707bee20fd0127cc2603e30c48360a969c8586b1d948210b1496d0424379fe4c0e804264f8900e124443345ecd70db0835134b3a1342f7b97127037c235921e1c2e95ab775c3452283d0997e5d83230a820760c096ee1f8f4e0f07a94cb61424c2df8a733a601b01889b1c28737a016a882318c947b
  invFun := look 0x1e11c166548274550c094148b078408e14501a408186926b1cc811333194a331b9042eb9553c9e21877871da1f159c5603a701f5ca5971b8812e750138fea85db3506822015d62b269b4884a9679f9b4b436b2862947f3e90ac42f0f8d6c012af908956d8b9e8b8161440acc59b51aae9512ac5a89573cda0dc08205f25551abceadf3126e1c794f0e51c0e340ed78c81a9d1170f47a646422489cd58040410d8abd6cb614c066eb39cc5f0009d38783b9594292451b9d419039c9960a609aa009707bee20fd0127cc2603e30c48360a969c8586b1d948210b1496d0424379fe4c0e804264f8900e124443345ecd70db0835134b3a1342f7b97127037c235921e1c2e95ab775c3452283d0997e5d83230a820760c096ee1f8f4e0f07a94cb61424c2df8a733a601b01889b1c28737a016a882318c947b
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h1_Sp : h1 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h1 = g 1 * (iA * iB * iA * iB⁻¹ * iA * iB * iB * iA * iB * iA * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iB * iA * iB * iA * iB⁻¹ * iA * iB * iB) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h1 = g 2 * (iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB * iB) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h1 = g 3 * (iA * iB * iB * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB * iA) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 0`. -/
def h2 : Perm (Fin 276) where
  toFun := look 0x6aa8908e407a44fb0c5907072460188ddcfe2fb0012743d4107e57383e82c6b7600892ac6cbc9daeb51c15e2f7783a936e8520a9cb1030b8818556fb5cfe8c5da99e6756f04626123c34932d006989022f082e1927b28318b6c449b0867025e05016bf6dae912ca108f52e383bc2c789e23aad14f45720d522236b68a6e777c4904a03f2c1169c74915a20e5a9c84a00619a61c67301083adc4eab57287442182b11552859a806ea7e1a34643fcf2d359959b10016a58e2fb038ed4e0a7c0a5240548064b21b20b39c68f818d4ba3662968ca4c7e1d9c02c5294834c7241004e5819005ea4f57c21344421a38c64e7e8f96cb1370ea12b40f970bc7c6092c621e660b8e6540c398d428268992a24832a16e201b8c11b0a32144cc2b09be50abe0bb51accb87a619ee15e9b2020437818d00883bd89494
  invFun := look 0x6aa8908e407a44fb0c5907072460188ddcfe2fb0012743d4107e57383e82c6b7600892ac6cbc9daeb51c15e2f7783a936e8520a9cb1030b8818556fb5cfe8c5da99e6756f04626123c34932d006989022f082e1927b28318b6c449b0867025e05016bf6dae912ca108f52e383bc2c789e23aad14f45720d522236b68a6e777c4904a03f2c1169c74915a20e5a9c84a00619a61c67301083adc4eab57287442182b11552859a806ea7e1a34643fcf2d359959b10016a58e2fb038ed4e0a7c0a5240548064b21b20b39c68f818d4ba3662968ca4c7e1d9c02c5294834c7241004e5819005ea4f57c21344421a38c64e7e8f96cb1370ea12b40f970bc7c6092c621e660b8e6540c398d428268992a24832a16e201b8c11b0a32144cc2b09be50abe0bb51accb87a619ee15e9b2020437818d00883bd89494
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h2_Sp : h2 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h2 = g 1 * (iA * iB * iA * iB * iB * iA * iB * iA * iB * iA * iB * iB * iA * iB * iB * iA * iB * iA * iB * iB * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h2 = g 2 * (iA * iB * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB⁻¹ * iA) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h2 = g 3 * (iB⁻¹ * iA * iB⁻¹ * iA * iB * iB * iA * iB * iA * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iB * iA * iB * iA * iB) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 1`. -/
def h3 : Perm (Fin 276) where
  toFun := look 0x380b0a0fa2083d7eac25b348ae74584db4cb3e2c40d007fa51549e67c411a181925deaf40909dda33773bde2b23bb3886e88418010e4159e8e4026f97dba8c2a4154aa11a2181a534d0515a8e7dbaa141a820715cb41e9d18a6a42885666686af8f658511b172815ba10aac860bb2045c1f325a30c55bf4e67528a8db267532edb06f0bbf00a5b4db4c02157b1211efe07158c6464ab41f2dc8392840881435986b61b889703b1208c99035eb886a397599550c654b849313501b85eba30b10b20352300ec1d48988d6e66f178bab04e168d2bc1b2496adb6a1494f11061009a7d85a28e29623a4212447490a1e4e0fabd8e1940078f00b4195cf2d7783dc6230368b85b1271894528779098547f3f20984891f8e8c8ca0b33078f84f86d30d2833cc22008724daa4f1c02812e503c053a04343813210
  invFun := look 0x380b0a0fa2083d7eac25b348ae74584db4cb3e2c40d007fa51549e67c411a181925deaf40909dda33773bde2b23bb3886e88418010e4159e8e4026f97dba8c2a4154aa11a2181a534d0515a8e7dbaa141a820715cb41e9d18a6a42885666686af8f658511b172815ba10aac860bb2045c1f325a30c55bf4e67528a8db267532edb06f0bbf00a5b4db4c02157b1211efe07158c6464ab41f2dc8392840881435986b61b889703b1208c99035eb886a397599550c654b849313501b85eba30b10b20352300ec1d48988d6e66f178bab04e168d2bc1b2496adb6a1494f11061009a7d85a28e29623a4212447490a1e4e0fabd8e1940078f00b4195cf2d7783dc6230368b85b1271894528779098547f3f20984891f8e8c8ca0b33078f84f86d30d2833cc22008724daa4f1c02812e503c053a04343813210
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h3_Sp : h3 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h3 = g 0 * (iB * iA * iB⁻¹ * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB * iA * iB⁻¹) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h3 = g 2 * (iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB * iA * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB⁻¹) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h3 = g 3 * (iA * iB⁻¹ * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB * iA) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 2`. -/
def h4 : Perm (Fin 276) where
  toFun := look 0x5e3656710023e1903b7ebe814d33083209055383446bd7fb3e168a4a428ef0e1b8c880df0801586f022135daec2e08006b75a281224e52a01aacc7a3706ade6d822243108a0dc2d4841808e017f2259ae031b28d30d141ad8ac4789e8a08b4d2fa0113521c82c71742651ee788ac8d83a57aa860211a2b8241d81861c6bb4b04cc4e6001d44e293dafd6c984328d2afb0a8a9ca2b5a8883c7c603f19c3643a5d0a826b21102e2121c0a68c4db08a40b7c8bd3c660bae9707e0f9b804b1631a99268279d0344a65a860ed228968b6eb2e978960621158aa193e9e4bec133b91dc4c2c990920f688b012ef2195c5af50a0cc7a3c862c072387ba21baab1f3d9b0ad3b0b882464824938c74e86c4a7f80a3958ea37a35501c13194a8a639ae5263f512a5aef32403a05063c4248ada03961e50f749b5a09f
  invFun := look 0x5e3656710023e1903b7ebe814d33083209055383446bd7fb3e168a4a428ef0e1b8c880df0801586f022135daec2e08006b75a281224e52a01aacc7a3706ade6d822243108a0dc2d4841808e017f2259ae031b28d30d141ad8ac4789e8a08b4d2fa0113521c82c71742651ee788ac8d83a57aa860211a2b8241d81861c6bb4b04cc4e6001d44e293dafd6c984328d2afb0a8a9ca2b5a8883c7c603f19c3643a5d0a826b21102e2121c0a68c4db08a40b7c8bd3c660bae9707e0f9b804b1631a99268279d0344a65a860ed228968b6eb2e978960621158aa193e9e4bec133b91dc4c2c990920f688b012ef2195c5af50a0cc7a3c862c072387ba21baab1f3d9b0ad3b0b882464824938c74e86c4a7f80a3958ea37a35501c13194a8a639ae5263f512a5aef32403a05063c4248ada03961e50f749b5a09f
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h4_Sp : h4 ∈ Sp := by
  refine mem_Sp 2 fun j hj ↦ ?_
  fin_cases j
  · rw [show h4 = g 0 * (iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h4 = g 1 * (iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB⁻¹) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h4 = g 3 * (iA * iB⁻¹ * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB * iA * iB * iA) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element of the triple intersection omitting `K 3`. -/
def h5 : Perm (Fin 276) where
  toFun := look 0x108a8b6f33da45780656275a6308341ddc7e0a23097003627c902c08881246d7bb30eeb2883c88af00741534ec75a708ed073a884cd925388181812379bac050a4dc8366b9c16eb984b1034e86794000f63404d920f3116908d253218e6dc3e97c170d412e9a8176aad9146324bd0cc954d9352f0b13a0ce28f35b0d4aa44c399b6a07f09614ea57bb4a2a3568dd60816d3e61c35542383b020e2d42487443082ac5552ed28443fc117e6a8782874397a86cb8746087d52d6039b9f0ff539f02ccb2f2c4b2565a31c02225f19cba7588b18ca4c2a19056572994932ce1f9015c5880b8d66fd74879e28021908704e278f87a191d9e4f0414b3612029168246308010b866fc2ac48682855b953cdf0198226fa391191a8b3b34478e05c1a50b0365225f605643bc1ae15e9e8640837c302004118bcc2cd
  invFun := look 0x108a8b6f33da45780656275a6308341ddc7e0a23097003627c902c08881246d7bb30eeb2883c88af00741534ec75a708ed073a884cd925388181812379bac050a4dc8366b9c16eb984b1034e86794000f63404d920f3116908d253218e6dc3e97c170d412e9a8176aad9146324bd0cc954d9352f0b13a0ce28f35b0d4aa44c399b6a07f09614ea57bb4a2a3568dd60816d3e61c35542383b020e2d42487443082ac5552ed28443fc117e6a8782874397a86cb8746087d52d6039b9f0ff539f02ccb2f2c4b2565a31c02225f19cba7588b18ca4c2a19056572994932ce1f9015c5880b8d66fd74879e28021908704e278f87a191d9e4f0414b3612029168246308010b866fc2ac48682855b953cdf0198226fa391191a8b3b34478e05c1a50b0365225f605643bc1ae15e9e8640837c302004118bcc2cd
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem h5_Sp : h5 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h5 = g 0 * (iB * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB⁻¹) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h5 = g 1 * (iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB * iA * iB) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h5 = g 2 * (iA * iB * iA * iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iB * iA * iB⁻¹ * iA * iB * iA * iB * iA * iB⁻¹ * iA) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj

theorem A_eq_h : A = h1 * h4 * h3 * h1 * h5 * h1 * h3 * h1 * h3⁻¹ * h5⁻¹ * h2⁻¹ * h3⁻¹ * h4⁻¹ * h3⁻¹ * h5⁻¹ * h4⁻¹ * h2⁻¹ * h3⁻¹ * h3⁻¹ * h4⁻¹ * h1⁻¹ * h2⁻¹ * h5⁻¹ * h1⁻¹ * h3⁻¹ * h5 * h4 * h2 * h4 * h1 * h5 * h1 * h5 * h4 * h2⁻¹ * h3⁻¹ * h4⁻¹ * h2⁻¹ * h4⁻¹ * h2⁻¹ * h3⁻¹ * h5⁻¹ * h3⁻¹ * h2⁻¹ * h4⁻¹ * h2 * h4 * h5 * h4⁻¹ * h2⁻¹ * h4⁻¹ * h2⁻¹ * h3⁻¹ * h2⁻¹ * h4⁻¹ * h2⁻¹ * h4⁻¹ * h3 * h2⁻¹ := by
  decide +kernel

theorem B_eq_h : B = h3 * h5 * h4 * h2 * h4 * h1 * h4⁻¹ * h2⁻¹ * h4⁻¹ * h2⁻¹ * h5⁻¹ * h4⁻¹ * h5⁻¹ * h4⁻¹ * h3⁻¹ * h4 * h2 * h3 * h2⁻¹ * h5 * h4 * h2 * h4 * h3 * h4 * h3 * h2⁻¹ * h4⁻¹ * h1⁻¹ * h5⁻¹ * h1⁻¹ * h3 * h4 * h5 * h3 * h1 * h5 * h1 * h4 * h3 * h2 * h4 * h5 * h3⁻¹ * h1⁻¹ * h5⁻¹ * h3⁻¹ * h4⁻¹ * h1⁻¹ * h4⁻¹ * h1⁻¹ * h2⁻¹ * h5⁻¹ * h4⁻¹ * h3⁻¹ * h1⁻¹ * h2⁻¹ * h4⁻¹ * h5⁻¹ * h4⁻¹ * h3⁻¹ * h1⁻¹ * h5⁻¹ * h4⁻¹ * h3⁻¹ * h3⁻¹ * h5⁻¹ * h4 * h3 * h5 * h2 * h4 * h5⁻¹ * h3⁻¹ * h2⁻¹ * h5 * h4 * h5 * h3 * h1 * h5 * h1 * h5 * h4 * h5⁻¹ * h4⁻¹ * h2⁻¹ * h4⁻¹ * h3⁻¹ * h2⁻¹ * h3⁻¹ * h5⁻¹ * h4⁻¹ * h2⁻¹ * h4⁻¹ * h5⁻¹ * h3⁻¹ * h3⁻¹ * h4⁻¹ * h2⁻¹ * h4⁻¹ * h3⁻¹ := by
  decide +kernel


set_option maxRecDepth 20000 in
/-- **The triple intersections generate `Co3`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have m1 := h1_Sp
  have m2 := h2_Sp
  have m3 := h3_Sp
  have m4 := h4_Sp
  have m5 := h5_Sp
  have hPle : Co3 ≤ Sp := by
    rw [Co3_def, Subgroup.closure_le]
    rintro _ (rfl | rfl)
    · rw [SetLike.mem_coe, ← A_eq, A_eq_h]
      repeat' with_reducible (first | exact m1 | exact m2 | exact m3 | exact m4 | exact m5 | apply mul_mem | apply inv_mem)
    · rw [SetLike.mem_coe, ← B_eq, B_eq_h]
      repeat' with_reducible (first | exact m1 | exact m2 | exact m3 | exact m4 | exact m5 | apply mul_mem | apply inv_mem)
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hPle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`Co3` carries a four-subgroup family** ([AS, (6.5)]): four conjugates of a maximal
`M₂₃` (orbits `23 + 253` on `276` points). -/
noncomputable def fourSubgroupData : FourSubgroupData Co3 where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.Co3276
