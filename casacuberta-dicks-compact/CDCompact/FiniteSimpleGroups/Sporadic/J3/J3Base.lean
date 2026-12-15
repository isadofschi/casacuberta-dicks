/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.J3.J3Model
import CDCompact.Shared.GroupTheory.Subgroup.Closure

/-!
# `J₃` in dimension `80`: the generators `X` of the four-subgroup family

Part 1 of `J3/J3Four.lean`: the four involutions `h1, …, h4` (literal packed matrices; words of
`21, 23, 23, 29` letters in `a, b`, so they lie in `J3M`), TauCeti's generators `a, b` as words of
`20` and `19` letters in the `h_i`, and the members `KU j = ⟨h_i : i ≠ j⟩`.

Data: generated tables (found with GAP).
-/

namespace CDCompact.J380

open TauCeti TauCeti.Sporadic

/-! ### The four involutions `X = {h1, h2, h3, h4}` -/

/-- The involution `h1` of the family (21 letters in `a, b`). -/
@[irreducible] def h1 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x3fc9992e709b61c1c1f64057ae4eafd91d8cd999fac8ff95d1b0ca8ad9b2bb84736162428460e6eeac1657033855c1f79caa8737bf5cde90197db22c765841999b6724f3f9f53105102add98a31c880074ef8fbaee497f9d9b64d5c0d63d8c0572b1da044ab739a39298a6b358a3f5ec3593a74b14f9ade5b2c0efb4065aea9ce0d0d8836345549411554ad0d6d3e47db355cc2482dcf3ccb9b27c34fdc8a8027228b15581b8fdb7dd16e2a4f0490c21ebb097772b791137d255c5ae9ad770cc9e5529829ffd823915da14ee236e12ce4811e103b9abf5cdcb5cc3c776a3f373c9d7a53ecdf38c7f7c328a0852af28f298f69e283010b50fc4dca48fe1b510997a5342cdab9c2646edf348bdc506bb505c949f99a8b7d08d07ac6c1b6a85d925faec77f855fa502c2ea913ad9807f54c41a338efde81755eaf636d75bb23c6bcf2021555e33497bcfd6efaecc293f3b865838fcb638b63901dbab86b18006f64afe761883df0d2223b00b49a69838565f3082d9840f2658b3d0f78c762afa80a6fe36f2192089a89ed93efca0333272897c8a4f67145b7ec26b5e65f8ce27e1e41245e84b8989840de64192e8f4e6fe857340ed4489150263f0bb17a95882c3141a8578410fcf3930c26135c2076960f07441995c5db0632551fe3f40206ff6456f012ba8ae62be75500b35a2eca53418bc39f055e3034d65af4ff289f7e1fa221be63be5f594435a015beebec89a170804943c5eed63f778e3f6969a1e5dfbae795f82c1efc176d82a184f8766b2f831ec6da743f2c3691e3eecc289639d13ab3750f450873269c0e54cf679177e7c303260317d0b56fbbb93e84f9d86ab12e3be16e8762dd4242c25dbf34c83e6ce33c0a2b27fdc0fa8e0d7a054bf3d23b09fd3f1a14d5ed673b0e32b2b4de2bece5341b1a568c010c313551e451454e0b074753f33a540ca1ed4140c06e2eef0e4e13dae025c1a13cd96c4b3ce492d47901f7085c49a22a87f7bfdefb111ecd6ad8b43eccc0f3052d091e8ed4395b087dd474872cf047a005858315201c74140d6ed3f7a61e9335faa0d8522192699f502e8a31cb80434037c7798f9bae79a3b87325782cb64d78d338f15c8fc07b1bb0fc
  ⟨m, m, by decide +kernel, by decide +kernel⟩

/-- The involution `h2` of the family (23 letters in `a, b`). -/
@[irreducible] def h2 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0xe8deba66f8fa2a77e8060ec4b8f27a3eab768f427a5ccc103c28c8699ab13b7c8d6d5ba5bd7bfef984f34b1769cd178957caa6f980d71464dfec5311e6eb6a6f2bf7fb82d43ae55352e3ab542af66f009dc632801fb77211b191980dad7e9c788292df92a58f9ca56b5477a41658463d048209dd9a126f08fefe0e79ee8bb874d4c8b740f90f435e79546bd8b27b09793361ceb034e185e4c80a04a2d2cf33cda96d91dfbc0de42bbce95013c34b260ab5f8917459d757fc447d8e45aab58fca4bf9f8af5374bfde469a825a339cba152eba486737c7a0451fd7cd0c56c1e86474cf73ec6a0bf022c70c966086a7dab0d726e3956b5003561800cf0f59a2f989bc675db8db63621f7e388f8508d0dcb86693242bc80531dbf6b6bf3d0a0f3d43f69c934d4afff62acf18a9b8464ae94eea1dc7f909cea4833721f5078dceba7621781d1f6842116ed9c6ab4abc667ab6cf004dc2419bc9c0d6a8302ebbcaeb51f98773978b668dce7e9aedef50e002ce55783886cd441b454f99f87edebe890b8a08ffc6e387d1c75041a15d329e1e08f23724f6407527355664b83149ea728b0c2c58afbf416e9ece9e638c33c6f42a43328818c8a9a9fd703339211453205075cf3b5382f4fd93469a7dcb9cdf294767e0c24c6e76f64fe4bc9a7da7402fb02f1b3a119f2679643d4ede200766b27ec1f32a695b0c20bf129b10908bed8945918b51435052631abe5b976822661742afa55e30abc017084d1e46cb4b01fe043959659335ff31fadc45766bad9370596e2882192455e5e141f7f68aeebea4cbdcb7f72ef176eef6f6b77110530585acfb78f51048f2ef672aede705fbd35d868a75da720c704058161bcdc95cd642d7e4a779eac2ac198ab31824d3ed5611fcfe9888b3834326bbcfbc2913ac1718a23517dd326b3dea069b4429767832af7ce61b7c0c15ac29e015a55dc9cd6c83dfe1b6fa6ae00d3083c20b776e744df2b2f09848924345e4b60dc298872384eeb5d9b562bc28d43b9be8afe4315275787bb0982886d5e16610eb976b9ff94ec6bf788255da9b12c04ea31f7b184546e40f9d399d88258adb6e49195d25ba964ab2c72e0067d29413f10303a83be3f657ab
  ⟨m, m, by decide +kernel, by decide +kernel⟩

/-- The involution `h3` of the family (23 letters in `a, b`). -/
@[irreducible] def h3 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x8a5771dffef92d82c26939ac7d6f1659cabbedc8608eb43efa6e89bb8c47018ee576e74d6e028b12858f3fa4479e4c1f48697f205adff815871a8f4cb677c2e3767c0ef21139652c8896392feeea7b76497a74d7f7708332321e7497277802795be0e1881d9ecbd4d3b29a0985dd91382ab25e07e52162c285c160a56e589641bfd6eab2807d7ed4c5971e9b14c5238615a231131fda7db33ba0c3daba07ccd5e8dc89f8d84d1832d92d642dbbb544206bb6c052c050b7f85b3ff988f3d3497f0834f85eb49a8e04f5e7ec119c6a34c239c2156d48ad96680e846d8b7eb7ea1a7b273458d467acb9469539c45063617b903914bb11d05746fa3c014f1b46bbd364ef3fd6b41c30ecabcb3e0b0e336d593ca954cf5f2668264068bf6c50f2462b5d47de5eeead2f49e120e124120ab04bcab66e47192c8afb6489e81ffbcb85027f544d91da877b6bd3b75461257102614d4fec39379b33a744479a86e37336d180f1b45d8917a4021ae202fd20b76057adb4d69255793c1d209b2dd1f5d9693c84fbf5a382d9969c87f4f07db0da7687c65af9a4d0c6f34333e3f5413aff69c65cce531b20f1c3aaeb9f3cdc71a74b86e10624197cd34564c1d2df281e99ce5f3c8c619a36c3cf100b0904d33e2db27f96437a6f759bda35f8ed8a53b248240fc7b59595a5bbcfa5eb2e8519f1018d59eac4ffbdfc9d10b1c2e877c7b803c65385fb836ebc7f25bbe3116910d4e832c834cda256d72ffc7953bbce0d17395f3fd5db3bdd03328cb3efd46a589cfdccc11a81f01235c65113bdfa77f36779e93f8eba1055f560a254e8f963493c888edd6023ffa0d732814030046e284ea4c6fce14c4f76571b949cfe37582bb94808ee6e700f5812a4b0a24eed35b382fec6ff4839a8054947af989989c20bdfc32751814df5144b194f28ace220a910508d5a594bf0481ce397e3e723e62f1e8396c7afb483c0d2a15775474112d8d190e663cac92c9cbd50464a68ceb8925369ae5a9910aed793522cc440dee24e484cc228c0368fcccec44c1b900fde56ce7df159ad060aff77655ed42ea17b10673cc941088d7a8fe88d5727b0ec747ddfa553a7176a4af92d5a7fe399ca5e20b5c70bce
  ⟨m, m, by decide +kernel, by decide +kernel⟩

/-- The involution `h4` of the family (29 letters in `a, b`). -/
@[irreducible] def h4 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0xe71c808c6c9607a14939bae736f54dc5def8d21c760c08d7888960d176854b7c01de5c500cc0c60503e680dff967dc7ce9d04e93114f7aac34d5a4fb65e80f75c2b9a4e32bb842e0fe4cc43c7a5ba04bb0807e61ac064f50d1a616134802c60aed3d7cab32b35c32cc4af5847a3a63f6dea1098c0b4e598156e566e126ae114f252658a135d751fb4e50111293661a35d2d6ab875264135c0a30d77d7d8cfbb7d48b839118073c506dcb22298d74fa5291e280523967231475128e48e6af39ef4c9c253c1d0d3f411dfef242e8dccbeb0a7a77d0cf9450664db1a5d6faed6f3071819bb6b1edc8fd2a9e518941ce314c069d402673a83d6097260f008c775e0a36d44f356734c646a6c2039e2c32f18a9aa0e12fb5441b6e1cce387ad2cf0011488e17a57b4ba1f405e7810ed730dff1490dbd5d16110f670697874ca0841c9ee4d4d999e15a32475f1f58d4763e366cb2c1c989f199a54fa17c75ce6d0819e77a24e8d605bdf6219904ed77ea3df3162e433e96cdde99001cec94caf15e280abf493e688118060edafd1dcf6f3501f6d1721313132daa65d0434d7690139190bd0b627c71392d7b236e7f1df05b99d9b14de59e16831976d01bb1807cea36adf992cdcd825675b0d651da02c1dce2c9509c6f4aa377da60351a57155b713d22b9b4c9c482ac558f077e36d6cd9d0bb9cf751c1405fd73e4218440506631a6a4e471dc6bb8e8da4e19814c44351c0f440698b5ec9f1b1ef268145576b7fe0043b9c5b0d070085cf2e6e27a2f49c802e11aff3c4cd9eb2e796b824c5b68ced464769162fcd5ea2cbfc84e5a538100ee7dfac38bc9e44e6f132150cbd36e50854fff55b43a354f9d8046b1a7e69612eea7360bca3fe3502748775fa24503cc72942ce990c638976193c0cba12211e69c137538b7576110957a94abf1caa582918acbc32eec6e2630e1632d60d73dcabad6ee4310389443502cf3623395639628ae7a266fda34c8eee12b7088185e0a65f79dceca3a3c87c3ca97b62c8dd11b0feb3968309d721064f870a3607dd618195c63934f850f8c3e66e5d17b6a7e2fbff33a293500d36092d61a9241c4fa7c41e77e2fe14df38c28085a86823c89766305
  ⟨m, m, by decide +kernel, by decide +kernel⟩

theorem h1_eq : h1 = pA * pB * pA * pB * pA * pB * pA * pB⁻¹ * pA * pB⁻¹ * pA * pB * pA⁻¹ * pB * pA⁻¹ * pB⁻¹ * pA⁻¹ * pB⁻¹ * pA⁻¹ * pB⁻¹ * pA⁻¹ := by decide +kernel

theorem h1_mem : h1 ∈ J3M := by
  rw [h1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (pA_mem) (pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (pB_mem)) (inv_mem pA_mem)) (pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)

theorem h2_eq : h2 = pB * pA * pB * pA * pB * pA * pB⁻¹ * pA * pB * pA * pB * pA * pB⁻¹ * pA⁻¹ * pB⁻¹ * pA⁻¹ * pB * pA⁻¹ * pB⁻¹ * pA⁻¹ * pB⁻¹ * pA⁻¹ * pB⁻¹ := by decide +kernel

theorem h2_mem : h2 ∈ J3M := by
  rw [h2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (pB_mem) (pA_mem)) (pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)

theorem h3_eq : h3 = pB * pA * pB⁻¹ * pA * pB * pA * pB * pA * pB⁻¹ * pA * pB⁻¹ * pA * pB * pA⁻¹ * pB * pA⁻¹ * pB⁻¹ * pA⁻¹ * pB⁻¹ * pA⁻¹ * pB * pA⁻¹ * pB⁻¹ := by decide +kernel

theorem h3_mem : h3 ∈ J3M := by
  rw [h3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (pB_mem) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (pB_mem)) (inv_mem pA_mem)) (pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)

theorem h4_eq : h4 = pA * pB * pA * pB⁻¹ * pA * pB⁻¹ * pA * pB⁻¹ * pA * pB⁻¹ * pA * pB * pA * pB * pA * pB⁻¹ * pA⁻¹ * pB⁻¹ * pA⁻¹ * pB * pA⁻¹ * pB * pA⁻¹ * pB * pA⁻¹ * pB * pA⁻¹ * pB⁻¹ * pA⁻¹ := by decide +kernel

theorem h4_mem : h4 ∈ J3M := by
  rw [h4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (pA_mem) (pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (inv_mem pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (pB_mem)) (pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)) (pB_mem)) (inv_mem pA_mem)) (pB_mem)) (inv_mem pA_mem)) (pB_mem)) (inv_mem pA_mem)) (pB_mem)) (inv_mem pA_mem)) (inv_mem pB_mem)) (inv_mem pA_mem)

/-! ### `a, b` as words in `X` -/

theorem pA_eqX : pA = h3 * h4 * h2 * h4 * h1 * h3 * h2 * h1 * h3 * h2 * h4 * h3 * h4 * h3 * h2 * h4 * h3 * h2 * h4 * h3 := by decide +kernel

theorem pB_eqX : pB = h2 * h4 * h2 * h4 * h3 * h1 * h3 * h1 * h2 * h4 * h1 * h2 * h4 * h3 * h4 * h3 * h1 * h3 * h1 := by decide +kernel

theorem pA_mem_of {S : Subgroup U} (h1_S : h1 ∈ S) (h2_S : h2 ∈ S) (h3_S : h3 ∈ S)
    (h4_S : h4 ∈ S) : pA ∈ S := by
  rw [pA_eqX]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h3_S) (h4_S)) (h2_S)) (h4_S)) (h1_S)) (h3_S)) (h2_S)) (h1_S)) (h3_S)) (h2_S)) (h4_S)) (h3_S)) (h4_S)) (h3_S)) (h2_S)) (h4_S)) (h3_S)) (h2_S)) (h4_S)) (h3_S)

theorem pB_mem_of {S : Subgroup U} (h1_S : h1 ∈ S) (h2_S : h2 ∈ S) (h3_S : h3 ∈ S)
    (h4_S : h4 ∈ S) : pB ∈ S := by
  rw [pB_eqX]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h2_S) (h4_S)) (h2_S)) (h4_S)) (h3_S)) (h1_S)) (h3_S)) (h1_S)) (h2_S)) (h4_S)) (h1_S)) (h2_S)) (h4_S)) (h3_S)) (h4_S)) (h3_S)) (h1_S)) (h3_S)) (h1_S)

/-! ### The members `KU j = ⟨h_i : i ≠ j⟩` -/

/-- The member `K1` (`≅ L₂(16):2`, the stabilizer of a point of the `6156`-point action;
not used): generated by the `h_i`, `i ≠ 1`. -/
def KU1 : Subgroup U := Subgroup.closure {h2, h3, h4}

theorem h2_K1 : h2 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem h3_K1 : h3 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem h4_K1 : h4 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))

theorem KU1_le : KU1 ≤ J3M :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [h2_mem, h3_mem, h4_mem])

/-- The member `K2` (`≅ L₂(16):2`, the stabilizer of a point of the `6156`-point action;
not used): generated by the `h_i`, `i ≠ 2`. -/
def KU2 : Subgroup U := Subgroup.closure {h1, h3, h4}

theorem h1_K2 : h1 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem h3_K2 : h3 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem h4_K2 : h4 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))

theorem KU2_le : KU2 ≤ J3M :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [h1_mem, h3_mem, h4_mem])

/-- The member `K3` (`≅ L₂(16):2`, the stabilizer of a point of the `6156`-point action;
not used): generated by the `h_i`, `i ≠ 3`. -/
def KU3 : Subgroup U := Subgroup.closure {h1, h2, h4}

theorem h1_K3 : h1 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem h2_K3 : h2 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem h4_K3 : h4 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))

theorem KU3_le : KU3 ≤ J3M :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [h1_mem, h2_mem, h4_mem])

/-- The member `K4` (`≅ L₂(16):2`, the stabilizer of a point of the `6156`-point action;
not used): generated by the `h_i`, `i ≠ 4`. -/
def KU4 : Subgroup U := Subgroup.closure {h1, h2, h3}

theorem h1_K4 : h1 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem h2_K4 : h2 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem h3_K4 : h3 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))

theorem KU4_le : KU4 ≤ J3M :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [h1_mem, h2_mem, h3_mem])

/-- The four members. -/
def KU : Fin 4 → Subgroup U := ![KU1, KU2, KU3, KU4]

theorem KU_le (j : Fin 4) : KU j ≤ J3M := by
  fin_cases j
  exacts [KU1_le, KU2_le, KU3_le, KU4_le]

end CDCompact.J380
