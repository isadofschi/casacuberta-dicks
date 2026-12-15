/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.J3.J3Base
import CDCompact.FiniteSimpleGroups.WitnessFree.Witness

/-!
# `J₃` in dimension `80`: no witness-free simple quotient of the members (witness data)

Part 3 of `J3/J3Four.lean`. In each member `KU j` (`≅ L₂(16):2`): `c` of order `4` (a word of `5`
letters in the `h_i`), inverted by one of the `h_i`; `r` of order `3` (`4` letters); `z = c²`.
`r` is a product of two conjugates of `z`, and `z` of two conjugates of `r^{±1}` (conjugators of
`≤ 9` letters in the `h_i`), so `H = ⟨z, r⟩` lies in the normal closures of `c²` and of `r` and dies
in every witness-free simple quotient (`killsWitnessFree_of_witness`). The generators of `KU j` are words in `z, r, r⁻¹` and
an outer involution `g` (one of the `h_i`), so `H ⊔ ⟨g⟩ = KU j` with `g² = 1`: `Wj.wit`, used with
`noWitnessFreeQuotient_of_killsWitnessFree` in `J3Four`.
-/

namespace CDCompact.J380

open TauCeti TauCeti.Sporadic

/-! ### `K1` -/

/-- The element `c` of order `4` of `K1` (h4 * h3 * h2 * h4 * h3). -/
@[irreducible] def c1 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x300605aeb8716f5540188037a769045dc8f427f6d71aca79a0cdcfd3bcb2b80baf006f4e12c1c99a18f86b6404523cce2a098211f7bd8924f74f6ee2e238d5996fc00d4cd75f5c93f32ff41212739711b514331deafed9984816a6f4f0842ae73a907bc490288aefaa909e200f3f63f4472c09c0d0a9bd8f7827e81b7d7454ef42e69b5d3a1e0335537ed375986891c8021f9bc05f8387aeefcdd8bbb730e7d1e012fd3c130b0180531b8418b0f573b79eb4ca60ccfbf515a38bb4fb81c85c98b5bd34d29296316eec90bd25496682bdd55a71d62a82be7a2ccf7547a3d940563d19326ab68ef53835eae24f935110545470b966aecbbfcb0b154f0e07ca6800554bbce056efb117d22013e702f8783bdf339191582845ab0bc55901f980c16b04e92ae488b3e9c7d26b0c5014b5dd1dc6dba9d0179b0a478d41f4cf4d10354c498caade5d008ac294040b7e65feae86d7d04eb9a24dc09a0e11ceaa298d4ecf56dfe960ce3eb8eb3dbb808339a6ed0ff475405fcc51adb5b17de22bd9a9a790798d0e1c10039fdad963574a965f28ae2aefdcf567c5242b409a166c78f71000165c3a779de26add183e115ca5a737c057dc85b34bfc292ea2701c9b83e5c6168c1141903b54ed22dce95879ebc3bf2f2bced2940892ff23af78ff11f5a7344d84caff3a89c222e56e884d1319ad6aaf268e23b9adc12d9d1622b9b248e206eb353caeed1bffc5123ea281e0cea9880a57f7c68e710f02eb8640fa0ed6fe1167b6038b213c8cc2b048357822cfe22f845bb53d6685898d12bd59c5bfad0b13f637c61feac0bddb5abb27de01d337af6981c136e0a45926afbbe2d702e979352e91c8e4eee5396b5976c54f4821d80a5d8e414ba89d13cf10f086d21d4bfb668f3308b71e12cecb0940562c8848be92b435401f4dd8141ab61614bba42ff7d4c1fdc24a53b85ba6af4eef5af9cb112b94f5642326aa2875f9caa0206488a0d16dea3d50a03b6dd2504fdd07e1aa3686d903f0d4b8537d0cf65688b57482e0cb03f145db7b0d1f7613d6b82ea80db5b73b2e523e5fa769773a6034028138b36db6b1539035e2b998f43d130bd04477c44ed5282c6af648462e9a447c0740c0414c
  ⟨m, m * m * m, by decide +kernel, by decide +kernel⟩

/-- The involution `z = c²` of `K1`. -/
@[irreducible] def z1 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0xb206431abf44e647e5aab2a79c49e3f27b3ebc4d6206e587b31eb66e7dcbd91392dc934fbb81e97ef8d684c5ee1d8750835fa93627be4e7877c44803d3d5fd217143e042fbd769d748254863c47d6dbe0bccedd0a4e769086b2661be0cb5ad492afb6a14bcecf8f8f4a90c1badd889c09a9173343d38ec459be8ed99c8c6aad5acd88c1e503eb0e11eaef10d6670ddde52cc5b67f83d6d20c4db75d67ae530585f93a64651b0dbfe3840a5565bf87fd0a8bdcee9cea577bdb73a632cc3fc52bfc7bccee9c80d89c627d147d2e57cfe8749fe7b4db249eec2d6ba3d07fe48c942a157a9bd38b4615d2907279d4d2bbf3c196e5c07a3e2d9115b755e0a0b2bc9d5f710d3cf0473f165cc17243763c2651c25cf9480d249b504a13760a2787a556a25e650d4dc9757609dac1c6b9a8c945f65a03a69047f501699d9dbd832d2759787521700fde2b20420acf1d4fb1bb2ba96a8cfb8ebd6f64e998351a2b606d63c599cea15bc292ea97717202f1647fc239b8fbd553d5add069124c0a1caef1549d480319965c8635ea98b39e7f375c1cf8d84d23970e6150c4c7acefb77ddbfbabf41e23dbc43de196a3be2e1e18acb53b7da7fdc030de7b6a4a1ff46adc76231d8c2cb9055e3ec286babadc2453c0a81bea36e58f6ba7f924b149d78bc92b4720f3862f7cd03056054f7de60434ea35eb63a8190ec58bccbd91a35f78c911cf1c5a58131a5a3ea0ec1cf720cb62fe924d3cb3ebf54860f74ea3e844f6c14e46dd68cd8390d17f86405da7135fcbea8b16ebaa8b70e20e2aad892efdf5834144db580324fb9d63469c02a6b892f9fa48915e9325655602413b863bcdc9b8ebdb1e51d3de10dbc77dc93dfb2927e09cf3b1d8f1df431effae13ade27bfdca0761c7df08c15dbc2207fa3cb32c73d05be55ad8abf4e152d7a746ad7adb75e6ec50aca3e77a7c5d16daa88c87982e81d0a9f86f27d6a80036c7cf75b298c86dd0a88e4be24280932a46e083a8438290eb6b6393239b76d000145a14c9001be7c5d293848634f3d56284efaee457c5ac8f5c006468131d235846141d4e0a5a308a2b7c0a73f52f0c1dda9e773ca68f7bf2aa16307d0f4a7a33ad10ef500ce46473a34
  ⟨m, m, by decide +kernel, by decide +kernel⟩

/-- The element `r` of order `3` of `K1` (h4 * h2 * h4 * h2). -/
@[irreducible] def r1 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x5bfd9d2e49f63c077443f315b84919d9a50f61a30386527a9853afe30417b571e8a10dce03b34501d5a06d160bb305923a9af1f84cd1b16f769d7d398b6b76a83b20ca0ca3d452d68ff4c79cf2c64578d3a4978cb6c42bdefe41db5b8b8e8e2bbba03dbcc773104f6fee070b37f0d86d94b86349a0246f5b2320013290203aa1c0a4ffd236df496b1f6a4ad10ea136b868e7a8c8b3333fe7b35f1aafa123ac23894ecefa8e2279960605bcf4f5f957beef79a51fa6b1c8d78af275c2f4855120e6f0824e7030f771474ffd9b5ea301d0e31d038c1aec43726f10bbb29d5599bd4083a984ad8a6f8d57be20815056d68450d53ffe6d64851d7dfcc7b279fc95d8d680a3cd8a385a1871a1b7ee2b988002d9e6be04d88f8a20a8b601d9f1c18cd0794df223ed9f0fb517f0df049bd5d7fbb7333aba809166c75aec61fa59dd55d837cbd036a5e1440e4738a194ed9193398f4ac70836058ddc55e59a0cab180aeef4b01c4db81a7f3626554d2d57a607722967f59ae2d8169d777a1b000fd1546abc398f60af8fc671ac8ddf6b4d872b17d1da4a9d15685a1f59ea2301fa83833a6f11032b0bc34a7eada0b50a796c88542e2429d008f8a5793d6c4ac74ef475e066797e2b63579ef65a2b02ef257e64999cbecec7dc7ed534f79b30983270ad10788bab3e7a1a9fcb216df82b8d691cfd1d78bb420cb3a2fe8b3ce6521bc1bde5c197f5d95c386b7812d2bc7d96e684bdba333d81b31bf6d95d394f9fed04c37e7dbb1a49d3d8bb8eba91f965a93b2b666fb050242d6003c857bfefa653da7cfb404311f123c5d36edeaddfe473c9da57520ee666a3d01af99b8d019e331c85f30b315d8fc175fb380e51e0a4656781bf382a8b481fb4dbbf5c746e7f22185090f5d6d28d5e6e29ffb956c98f71d487fb78103787489069dc99e5300d2739dd67227f0a41b34baf51cc1a8984a9afc6aa23c6f38963084e2a542ebed5742c1a42df905ca743da5864be5ed9d465ade88ea9551d9d7c24ecce80949d1dffaa772b14cef548f804a87c0c758b3dcfb402308585805821fa893dccb099cbe4caaf27477a5fce562d292066614dc285b868cc36d2620cb4c4ed6c29f5ae17a59ed3c1
  ⟨m, m * m, by decide +kernel, by decide +kernel⟩

theorem c1_eq : c1 = h4 * h3 * h2 * h4 * h3 := by decide +kernel

theorem z1_eq : z1 = c1 * c1 := by decide +kernel

theorem r1_eq : r1 = h4 * h2 * h4 * h2 := by decide +kernel

theorem c1_K : c1 ∈ KU1 := by
  rw [c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (h4_K1) (h3_K1)) (h2_K1)) (h4_K1)) (h3_K1)

theorem z1_K : z1 ∈ KU1 := by
  rw [z1_eq]
  exact mul_mem c1_K c1_K

theorem r1_K : r1 ∈ KU1 := by
  rw [r1_eq]
  exact mul_mem (mul_mem (mul_mem (h4_K1) (h2_K1)) (h4_K1)) (h2_K1)

namespace W1

def c : ↥KU1 := ⟨c1, c1_K⟩
def z : ↥KU1 := ⟨z1, z1_K⟩
def r : ↥KU1 := ⟨r1, r1_K⟩
/-- The involution `t = h3` inverting `c`. -/
def t : ↥KU1 := ⟨h3, h3_K1⟩
/-- The outer involution `g = h2`. -/
def g : ↥KU1 := ⟨h2, h2_K1⟩
theorem hc : c ^ 4 = 1 := by decide +kernel
theorem ht : t ^ 2 = 1 := by decide +kernel
theorem htc : t * c * t⁻¹ = c⁻¹ := by decide +kernel
theorem hr : r ^ 3 = 1 := by decide +kernel
theorem hz : c ^ 2 = z := by decide +kernel
theorem hg : g ^ 2 = 1 := by decide +kernel
/-- `H = ⟨z, r⟩` (`= L₂(16)`, not used). -/
def H : Subgroup ↥KU1 := Subgroup.closure {z, r}
abbrev NZ : Subgroup U := (Subgroup.normalClosure {z}).map KU1.subtype
abbrev NR : Subgroup U := (Subgroup.normalClosure {r}).map KU1.subtype
abbrev MU : Subgroup U := (H ⊔ Subgroup.closure {g}).map KU1.subtype
theorem z_NZ : z1 ∈ NZ := ⟨z, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem r_NR : r1 ∈ NR := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem z_M : z1 ∈ MU :=
  ⟨z, Subgroup.mem_sup_left (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem r_M : r1 ∈ MU :=
  ⟨r, Subgroup.mem_sup_left (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩
theorem g_M : h2 ∈ MU :=
  ⟨g, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_singleton _)), rfl⟩

theorem r_NZ_eq : r1 = ((h3 * h4 * h2 * h4 * h3 * h2 * h4 * h2) * z1 * (h3 * h4 * h2 * h4 * h3 * h2 * h4 * h2)⁻¹) * ((h3 * h2 * h4 * h2 * h4 * h3 * h2 * h4 * h2) * z1 * (h3 * h2 * h4 * h2 * h4 * h3 * h2 * h4 * h2)⁻¹) := by decide +kernel
theorem r_NZ : r1 ∈ NZ := by
  rw [r_NZ_eq]
  exact mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h3_K1) (h4_K1)) (h2_K1)) (h4_K1)) (h3_K1)) (h2_K1)) (h4_K1)) (h2_K1)) (z_NZ)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h3_K1) (h2_K1)) (h4_K1)) (h2_K1)) (h4_K1)) (h3_K1)) (h2_K1)) (h4_K1)) (h2_K1)) (z_NZ))

theorem z_NR_eq : z1 = ((h4 * h3 * h4 * h3) * r1⁻¹ * (h4 * h3 * h4 * h3)⁻¹) * ((h4 * h2 * h4 * h3) * r1 * (h4 * h2 * h4 * h3)⁻¹) := by decide +kernel
theorem z_NR : z1 ∈ NR := by
  rw [z_NR_eq]
  exact mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (h4_K1) (h3_K1)) (h4_K1)) (h3_K1)) (inv_mem r_NR)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (h4_K1) (h2_K1)) (h4_K1)) (h3_K1)) (r_NR))

theorem h3_top_eq : h3 = h2 * r1⁻¹ * z1 * r1 * z1 * r1⁻¹ * z1 * r1 * z1 * h2 * z1 * r1 * z1 * r1 * z1 * r1 := by decide +kernel
theorem h3_M : h3 ∈ MU := by
  rw [h3_top_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (g_M) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (g_M)) (z_M)) (r_M)) (z_M)) (r_M)) (z_M)) (r_M)

theorem h4_top_eq : h4 = h2 * z1 * h2 * r1 * z1 * r1⁻¹ * z1 * h2 * r1 * z1 * r1⁻¹ * z1 * h2 * r1 * z1 := by decide +kernel
theorem h4_M : h4 ∈ MU := by
  rw [h4_top_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (g_M) (z_M)) (g_M)) (r_M)) (z_M)) (inv_mem r_M)) (z_M)) (g_M)) (r_M)) (z_M)) (inv_mem r_M)) (z_M)) (g_M)) (r_M)) (z_M)

theorem H_le_z : H ≤ Subgroup.normalClosure {c ^ 2} := by
  rw [hz]
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact Subgroup.subset_normalClosure (Set.mem_singleton _)
  · exact Subgroup.mem_of_mem_map_subtype (x := r) r_NZ
theorem H_le_r : H ≤ Subgroup.normalClosure {r} := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact Subgroup.mem_of_mem_map_subtype (x := z) z_NR
  · exact Subgroup.subset_normalClosure (Set.mem_singleton _)
theorem kills : KillsWitnessFree H := killsWitnessFree_of_witness H c t r hc ht htc hr H_le_z H_le_r
theorem top : H ⊔ Subgroup.closure {g} = ⊤ := by
  have hle : KU1 ≤ MU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [g_M, h3_M, h4_M])
  exact eq_top_iff.2 fun x _ ↦ Subgroup.mem_of_mem_map_subtype (hle x.2)
theorem wit : ∃ (H : Subgroup ↥KU1) (g : ↥KU1), KillsWitnessFree H ∧ H ⊔ Subgroup.closure {g} = ⊤ ∧
    g ^ 2 ∈ H :=
  ⟨H, g, kills, top, by rw [hg]; exact one_mem _⟩

end W1

/-! ### `K2` -/

/-- The element `c` of order `4` of `K2` (h4 * h3 * h4 * h1 * h3). -/
@[irreducible] def c2 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x6844e49ff9261e72421d82fcc4880d6f5558e84a24dda898716dd23dcde4eb4244d382bbe1cdd3f1b5d9f1d719ddf2a4fd37ef1aed8ac532b00917f4298728e78c7ad9365b8ad1d8f98ce38b7c0764cac627d4aa004d83c3175fc095a84b7d95ee31415c2addbed5d114b7933acf34b22f57189466d61caf9966a5cbb28d8c918b1690a2297d27ac9888df2febcbfa4d1b19603819702ede9c70ebe637c7b074b8099ba122e64ad60be3700cec99a28f3ca78a05683a502b9dc1426d575e79febac076f9d5c0cdaa0a3a455d64e616f7bbc41c9616b310bf911477424c4143f5c95b70afa383674d2553a3b364c32efd67c5ab6eb7c5ca21fcf9234ef63e29cc782fdc907c0ff9d4550259fad8ffde2271635f3728842fbff81fe8231f3279f577a51de468db49e1b11cf2b8045eab6391eff00cc1886b0517348a55519439195cb8c399b7d24ac9f5938c26e28504d19f21341149649cd708772d665b7c811153f74857702ac23c8c508698c0680161c972df609687e7129ba929fc59abaf2567ec7c5a8a618160c4f019d8d215740054e0014456eb6be22f154b96d9c3456ca1800a0baf5e446e2deadeda4c3bc82e4df4bf984275ab48a4f15e80bcbd4459a1d1a64ffee81bf6745c1de59d188560c33a86bbced21cf375c606d0ecdee6b8a55f864231b8ad1927e371adc72d2ea755e2fe1bbe3f2ea843d87848c1381d5e7e542587b31a6afcd7aa1af77118626d3e042e3a811fd796e1fea5bd669d387bad924d9634ab48b78581374c1352626f550581951c83afc18886262c69228f87c70fd8a89bd35ca86acbd105917e35bcb77431618ecbed6a5558fc0db20027345b074d7c6f05f14901593b7a85d5c3d740d5c794d5eba3630d2de15f3a57c9b6e2c3ab7f6e364e8dde03276ac4d6e242b5d2c3d9fff914899eb2befa61df29174d29d8a337b5245bb30681eee1caa766ee0392283e21f4b743999b9dc0a245a4dc4154833df84cd3812ff28126909ed127c8bbf6d25b5901e9cf571197d87eabb107aa434abea0d9188f4e6fde0c6eec06e3b8211d45fa9991992ece5705445c1f9738912819e1d1a02c7fc9145bafe2d741aadb2269b87225841de5cb7bf843
  ⟨m, m * m * m, by decide +kernel, by decide +kernel⟩

/-- The involution `z = c²` of `K2`. -/
@[irreducible] def z2 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x5a68606ddfafab1c1b7ab96de561b27e915b3e9e6a219cd3477106ddb42a446e8f70a1f510734f7f53fbf0de221b8a06930ebf1b416983028047ed984287976b356dd345bf5d82312ab8ff107ce34780990a65cff4424650987a7ba3841ed5ea748453029cec2a67f228d25a57a697e829a946a2ecf47d6a894da2e5943d227aa8b958a0870c991cf33d8890dfaab7fb9dc22a00697553ddccfbd599f3070884499b067ba1fac4bcb15fad62810dda2c3d5d3eb714fd5e58d7a1371ffb0ae6f967b6532ce33ea829b9e301412eba571c68b6aed2f1aca995d9764f79be1dc84f2bc48f7aa34d47e2752c2e7b8e0b1d86629bcda1dc5aadc55d204989c68c6dbe3ab2245fd692be30a019ea86975266de6d694c3ce3199f1a5d8e63d78a7fb9d1c965cc4fb5cd6c2ab63cdaac0705263d8365b5da4871738c17f139c6ecc2d6770fb8ebdbe0659170a3bc4ff1981591aeb6685356b54773b91dadc35c1037a0be1f87e7dec984dad6f46e2d688e1607be8b3782d0d729b265982aa3cbf6cf76f45716696e3a82895714c6d51abc64a9c90a76f3bf704f70297c5bcd4cc123270afb626f82e7b92486059574cd4678dfbc07b0b05cf2f9e15b06e8a4b066458d830e705a00b7d961c5df1b107424a1876cbac1af5ea201c8181cefcede921b148f4539e3c777524ac264d303160e4c58d3ce844bc9bac48116cc7350cae86e526d139c167f7e24e0e42adcdb7d0e98e20dac7ff2cc9e0c0ee5a5b8301b022a1e0d967d2209d38056b0909166f8a10bb0e3b83ff5b46444f00b09bb2169d033bed512c4e6e8c9d80c27e26ccbea63ad667ac919cecc02f2b6d84e46b496579ce70b692655b5bc86e92109811d7efc9292644f565c544c4e7fdcb02e50f9fc087131ec848a1a912f1f9b152a37d7d9bda49bab40d1c9db7f31c225b6b171c7ccb733668f392deb6970ee055e474460dc81c9c445f35e79ed61b77f3080c4fad12f5f803767f5e7f415ac11157b5a2424bce895dd1e3efd246ba22ec3d0c577a86978ece003d8ee6660da813d6c51ea153890cf1ffc2fc8fdb19f3ddd4818ce5b5f7a09bec77ade81003ce6c2b045e837b51ecb7403957ef99a80f61495a87b958ff3
  ⟨m, m, by decide +kernel, by decide +kernel⟩

/-- The element `r` of order `3` of `K2` (h3 * h1 * h3 * h1). -/
@[irreducible] def r2 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x10b80f06ac61c2e1ba11398694efa8fd979f74c64ab38701d1b8e85a406e0a0c24d64d1e727c6e1e15869d0283ce6c5cc956b72316c0ed53b54e1269c9118730e861f17f4c35bba94c3f3fdfa5cbc4bd1c9468175cb8195b1ac8ac6ea0aa6b922b307636b3533b86429832ea28802a8aeb9fa354ec8538045a4bf850f94f6d669e98dc489a1dbc18118ad1b6865cf68e26aa0a7606ecf0f7696f8df9e6cff78f23643918d0ddd9deacf3f359cea4e0652b82dbcfbac6df1474dd4a2b0adc861cbeca5ddc450925c7ff0873b468d3ab4c4f88b1846455127a8c3819b45189d1325af5128cee711d42b0f1b1bdc23d6f271f964bb9db611b9046f2fe33a3e96860d89cb3d408eab4c978704542d0a6c657f7584f233be9c465fb145c686a81ee9fc7249a1c38ca2e39b7662c842cc93af6fca1b70a5231e1adcd1b7758c4b0fd0d671882af4b321f6c5d501bcb6eaf3f8f7eab1d81da89951506d629d9a4856718e65a37a985649c92c0ab5a5bbfab7d30b71cec261da8ebf1db69c60a91dda0e7abfd39769e7aa900f221fb70a0e5f32d29c3e42b22ac947b3e300be1a7ae497e66a03411354658db7f2b3132111829c2701c8fcdef80e69c6239e3851ef57b3fac2e06a97eeb64000b3d92ac8451acddf6f69153217e818da48b8bcc751f77681dd878a81b8362fd3033c18c6f8ea5f8c1da3b1237c900e10a74c356fd097fe39de10b8853dc0ed8c413f3a42f9cd6ea8214bc556e2b5e544353869e2bd004cedcb253b9980ecdbf703649c5d7e79e4f425d0b8e5406774af188e561f9bd282504ddb25219dfb315ea487fbe5f860d26b0771d0e1f636e5d3bc94ae29ab02c1f7c6ee833f3e33fc31d7e43a0bd87f547abd842d684e63b24d848ff5adfab8f57d3a96cb6354060b04852644d10a35c7c714b68237ef68842aa176589256beab1ea2c84f29674bcae791846b847f4d1420bd277d7713d632823d827b37b5606aded7c942f1ca2f58fbe311f284035242f56b89ed2cd303f76cb383a487a27f6a021c5b431df1330cbb82a2cc749ca24e9e2e45d60196e57c56a24e7d88a4359c69d88c2d8e1d1ac50ac1f9bd4a316b9cd262d45e96e6fb6c029e769c9eaa45807
  ⟨m, m * m, by decide +kernel, by decide +kernel⟩

theorem c2_eq : c2 = h4 * h3 * h4 * h1 * h3 := by decide +kernel

theorem z2_eq : z2 = c2 * c2 := by decide +kernel

theorem r2_eq : r2 = h3 * h1 * h3 * h1 := by decide +kernel

theorem c2_K : c2 ∈ KU2 := by
  rw [c2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (h4_K2) (h3_K2)) (h4_K2)) (h1_K2)) (h3_K2)

theorem z2_K : z2 ∈ KU2 := by
  rw [z2_eq]
  exact mul_mem c2_K c2_K

theorem r2_K : r2 ∈ KU2 := by
  rw [r2_eq]
  exact mul_mem (mul_mem (mul_mem (h3_K2) (h1_K2)) (h3_K2)) (h1_K2)

namespace W2

def c : ↥KU2 := ⟨c2, c2_K⟩
def z : ↥KU2 := ⟨z2, z2_K⟩
def r : ↥KU2 := ⟨r2, r2_K⟩
/-- The involution `t = h4` inverting `c`. -/
def t : ↥KU2 := ⟨h4, h4_K2⟩
/-- The outer involution `g = h1`. -/
def g : ↥KU2 := ⟨h1, h1_K2⟩
theorem hc : c ^ 4 = 1 := by decide +kernel
theorem ht : t ^ 2 = 1 := by decide +kernel
theorem htc : t * c * t⁻¹ = c⁻¹ := by decide +kernel
theorem hr : r ^ 3 = 1 := by decide +kernel
theorem hz : c ^ 2 = z := by decide +kernel
theorem hg : g ^ 2 = 1 := by decide +kernel
/-- `H = ⟨z, r⟩` (`= L₂(16)`, not used). -/
def H : Subgroup ↥KU2 := Subgroup.closure {z, r}
abbrev NZ : Subgroup U := (Subgroup.normalClosure {z}).map KU2.subtype
abbrev NR : Subgroup U := (Subgroup.normalClosure {r}).map KU2.subtype
abbrev MU : Subgroup U := (H ⊔ Subgroup.closure {g}).map KU2.subtype
theorem z_NZ : z2 ∈ NZ := ⟨z, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem r_NR : r2 ∈ NR := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem z_M : z2 ∈ MU :=
  ⟨z, Subgroup.mem_sup_left (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem r_M : r2 ∈ MU :=
  ⟨r, Subgroup.mem_sup_left (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩
theorem g_M : h1 ∈ MU :=
  ⟨g, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_singleton _)), rfl⟩

theorem r_NZ_eq : r2 = ((h4 * h3 * h1 * h3 * h4 * h1 * h3 * h1) * z2 * (h4 * h3 * h1 * h3 * h4 * h1 * h3 * h1)⁻¹) * ((h4 * h1 * h3 * h1 * h3 * h4 * h1 * h3 * h1) * z2 * (h4 * h1 * h3 * h1 * h3 * h4 * h1 * h3 * h1)⁻¹) := by decide +kernel
theorem r_NZ : r2 ∈ NZ := by
  rw [r_NZ_eq]
  exact mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h4_K2) (h3_K2)) (h1_K2)) (h3_K2)) (h4_K2)) (h1_K2)) (h3_K2)) (h1_K2)) (z_NZ)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h4_K2) (h1_K2)) (h3_K2)) (h1_K2)) (h3_K2)) (h4_K2)) (h1_K2)) (h3_K2)) (h1_K2)) (z_NZ))

theorem z_NR_eq : z2 = ((h3 * h4 * h3 * h4) * r2⁻¹ * (h3 * h4 * h3 * h4)⁻¹) * ((h3 * h1 * h3 * h4) * r2 * (h3 * h1 * h3 * h4)⁻¹) := by decide +kernel
theorem z_NR : z2 ∈ NR := by
  rw [z_NR_eq]
  exact mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (h3_K2) (h4_K2)) (h3_K2)) (h4_K2)) (inv_mem r_NR)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (h3_K2) (h1_K2)) (h3_K2)) (h4_K2)) (r_NR))

theorem h3_top_eq : h3 = h1 * z2 * h1 * r2 * z2 * r2⁻¹ * z2 * h1 * r2 * z2 * r2⁻¹ * z2 * h1 * r2 * z2 := by decide +kernel
theorem h3_M : h3 ∈ MU := by
  rw [h3_top_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (g_M) (z_M)) (g_M)) (r_M)) (z_M)) (inv_mem r_M)) (z_M)) (g_M)) (r_M)) (z_M)) (inv_mem r_M)) (z_M)) (g_M)) (r_M)) (z_M)

theorem h4_top_eq : h4 = h1 * r2⁻¹ * z2 * r2 * z2 * r2⁻¹ * z2 * r2 * z2 * h1 * z2 * r2 * z2 * r2 * z2 * r2 := by decide +kernel
theorem h4_M : h4 ∈ MU := by
  rw [h4_top_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (g_M) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (g_M)) (z_M)) (r_M)) (z_M)) (r_M)) (z_M)) (r_M)

theorem H_le_z : H ≤ Subgroup.normalClosure {c ^ 2} := by
  rw [hz]
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact Subgroup.subset_normalClosure (Set.mem_singleton _)
  · exact Subgroup.mem_of_mem_map_subtype (x := r) r_NZ
theorem H_le_r : H ≤ Subgroup.normalClosure {r} := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact Subgroup.mem_of_mem_map_subtype (x := z) z_NR
  · exact Subgroup.subset_normalClosure (Set.mem_singleton _)
theorem kills : KillsWitnessFree H := killsWitnessFree_of_witness H c t r hc ht htc hr H_le_z H_le_r
theorem top : H ⊔ Subgroup.closure {g} = ⊤ := by
  have hle : KU2 ≤ MU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [g_M, h3_M, h4_M])
  exact eq_top_iff.2 fun x _ ↦ Subgroup.mem_of_mem_map_subtype (hle x.2)
theorem wit : ∃ (H : Subgroup ↥KU2) (g : ↥KU2), KillsWitnessFree H ∧ H ⊔ Subgroup.closure {g} = ⊤ ∧
    g ^ 2 ∈ H :=
  ⟨H, g, kills, top, by rw [hg]; exact one_mem _⟩

end W2

/-! ### `K3` -/

/-- The element `c` of order `4` of `K3` (h2 * h4 * h1 * h2 * h1). -/
@[irreducible] def c3 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x9c20c5b00e8cbfaec206a7b47685bdd08c60a4496311b3fa90cf52d53a67fff3c4ff4237df815a8c96e36b03d3ed3764e27ded12a4a9e63bdd99cec01c19eb7494b4581d72f9572ab75c9c8b82b9b43e71966fc81883b057d3f788e0684a64b70a6b29de9492c5065c9638b30c47d9ab550a00a08f06524253554dc079beae41c19e46f1754f8844fcf37d9055f70b11c5dc31e20fcf132f7630f80c06a3f86b4c451d8debc3133fc668a366edc32cd9317b5a81037d522863edeeebfd5a1e28a7e091e78bd8f1baedef5dfa7bab8b7aa40ade2344a7bde0a609e8070b5ff3439321719b3fd0da04c06a0ad43d93519e53f30eb7600a80481951b060bca86090959acaed44672bce6509ef609835695bb18ec31418fd6d55b291366c5c662cbe36c067236409a82cc0f904661fd412174a30875291b6ea696dd1e7fc2c8ef07f5c1472d5ce59b8f56e1e8fc806e52d82e48b50f499d28f1ce19dea18e7305d33919084eae96b0f775fe75f94418a1ef4ae9f24a480a4005f8b8a77f680d095c23066315d2b48ea2bc3aec003036cf30475796bd545839a94db8695c32981e8f4a55c3765bc1af3a846cac3d4b24099edb80d73a8a0a96d7ba8ac41cf7efd43bd684d96ced26875d658abcefae5ab70c63a35e6a2dd4987cccd983b3280185a71095fa4015508e768ffb54d4d3d9cb0dda4e7643c6b72a936cbbcea97dd2c5f710d000e226ffde90cec6c42598f924e3932a5cab7bdddef76ec4fb70cd7a5a3859b813b1ab335645f4d0e3c82528158ecb2b876ef280f0ed10c0f59b2d63a1450b49d83ddcc969f489b526c3ead1e9d4052f5c1d50fded0cd036178acebf58519d5ea9b29e28960fc73df4269c52710c91fe30a4d197bf96230719a64a64ce860fb15669fae7fb46cc2ab9096c5d635da6edcd68d1cf9e33ad52afda60139ea1273360ddd15038f368987ac3d62a02ed3f881439e9ddd148e1a3ecf8d44661e8df91e804b53be6072d2fba231bcc0e105c7242ae227a43cb4eec26876bd634aedad58494605d137ec6883c37a20b33dc78cc41efca3d9d13ff2e1734fa941a41a414555c399ae2816dfefa04e325abadaa8e5c35914c104de30a03ff2777ee8f6
  ⟨m, m * m * m, by decide +kernel, by decide +kernel⟩

/-- The involution `z = c²` of `K3`. -/
@[irreducible] def z3 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x6ab3b5d43e57280d873a66e9d25d9e32fc32f963ff59eaebfcc33e3fa006763ebce30302c02c5699522fdda938a3ce829152e1815befea04c890217a95dfd477e9433e83b57edff8d6c35a41797ce641de479e9ea28292db16e9c24776d6cd35438c257c10dd4d494af9a9c4ef458ed6abc86f825b61c24d9c9721164943fbff880c3dfc9c9bf6cbc4ec933fd1e71ec737fe3498080ea1b1b0da3f510daf93e98d11dd62add63b726e990febdd637ff53ef6684b35c65d0a176d7cd9f5531a1c0c82c0f3c3cb2735fc15bf828bb816ed4b73c43119f2692c885897736ea3ef689d5291e99d3b9ef4a3de4f3f5cb9c4106f38df4bf842701adcb69f82d9adb6e0be506fb569da3c58669447c589a2af6cef691bb2542f668c10b8410f99830d7110e6c33a6f748c33ead4911aaabe1ff32190896947d7a6ab560e65ffb87022bca60bb70d14482cc24cc9b1231366a1d56d00c6b4927ab4209aca7411e9e774d25688575a06a2683ad7ab7d777a5e804cb694923236aff5f033964f1856d4e56543f51a05dbc25378411ce81b69eb45959c30ae3aea7a505edd409087bacefd941c2d5fe09f7619624e3fd94335775e4dda53f42a7b330bea5d4417aa1439363599b615f2d69311d5ca3cbcc72488cfe5620991b7ae6b1d0532e49d857eb68b541176f3e608275b285f323e2086a465077e98f132395b284202562bfda281a4dc29e8072a8b3baca671489456120ba791a05a21969514cde4b6518fe424ba0b5e042ea9c0f6ddf4d932c72f1e67f5ae57204cc102ef12057ac6db76301c705961fcc630587d8ebf17dd845c383eb550852f5f1ee90fe03dfa7678e937eb6a8592c8ff3c4ff2b5a0779d50ed9356ab58b80b4f1eb5471609c218209ba89cc5a0579885f35fb01fa943e15c241fd12b63ee216f9a0cc0d852ae0ce5359135fdb25a7f19e02237a06b651afaab969973cd8f5962542fe0fff4b82db9336bb4874161e89bff0ba00e76e979e6643626099f0c9489df47f96b33e60c4219bcb41fb2d50c97a17d5bc782279b0e7e9c3c12fa1d139bb0865bb3808362b52d09a0e67434ddebde293b9e755476d7795c5ba57869dc9fd6b2138829ca43ed7f86f4502c3b
  ⟨m, m, by decide +kernel, by decide +kernel⟩

/-- The element `r` of order `3` of `K3` (h4 * h2 * h4 * h2). -/
@[irreducible] def r3 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x5bfd9d2e49f63c077443f315b84919d9a50f61a30386527a9853afe30417b571e8a10dce03b34501d5a06d160bb305923a9af1f84cd1b16f769d7d398b6b76a83b20ca0ca3d452d68ff4c79cf2c64578d3a4978cb6c42bdefe41db5b8b8e8e2bbba03dbcc773104f6fee070b37f0d86d94b86349a0246f5b2320013290203aa1c0a4ffd236df496b1f6a4ad10ea136b868e7a8c8b3333fe7b35f1aafa123ac23894ecefa8e2279960605bcf4f5f957beef79a51fa6b1c8d78af275c2f4855120e6f0824e7030f771474ffd9b5ea301d0e31d038c1aec43726f10bbb29d5599bd4083a984ad8a6f8d57be20815056d68450d53ffe6d64851d7dfcc7b279fc95d8d680a3cd8a385a1871a1b7ee2b988002d9e6be04d88f8a20a8b601d9f1c18cd0794df223ed9f0fb517f0df049bd5d7fbb7333aba809166c75aec61fa59dd55d837cbd036a5e1440e4738a194ed9193398f4ac70836058ddc55e59a0cab180aeef4b01c4db81a7f3626554d2d57a607722967f59ae2d8169d777a1b000fd1546abc398f60af8fc671ac8ddf6b4d872b17d1da4a9d15685a1f59ea2301fa83833a6f11032b0bc34a7eada0b50a796c88542e2429d008f8a5793d6c4ac74ef475e066797e2b63579ef65a2b02ef257e64999cbecec7dc7ed534f79b30983270ad10788bab3e7a1a9fcb216df82b8d691cfd1d78bb420cb3a2fe8b3ce6521bc1bde5c197f5d95c386b7812d2bc7d96e684bdba333d81b31bf6d95d394f9fed04c37e7dbb1a49d3d8bb8eba91f965a93b2b666fb050242d6003c857bfefa653da7cfb404311f123c5d36edeaddfe473c9da57520ee666a3d01af99b8d019e331c85f30b315d8fc175fb380e51e0a4656781bf382a8b481fb4dbbf5c746e7f22185090f5d6d28d5e6e29ffb956c98f71d487fb78103787489069dc99e5300d2739dd67227f0a41b34baf51cc1a8984a9afc6aa23c6f38963084e2a542ebed5742c1a42df905ca743da5864be5ed9d465ade88ea9551d9d7c24ecce80949d1dffaa772b14cef548f804a87c0c758b3dcfb402308585805821fa893dccb099cbe4caaf27477a5fce562d292066614dc285b868cc36d2620cb4c4ed6c29f5ae17a59ed3c1
  ⟨m, m * m, by decide +kernel, by decide +kernel⟩

theorem c3_eq : c3 = h2 * h4 * h1 * h2 * h1 := by decide +kernel

theorem z3_eq : z3 = c3 * c3 := by decide +kernel

theorem r3_eq : r3 = h4 * h2 * h4 * h2 := by decide +kernel

theorem c3_K : c3 ∈ KU3 := by
  rw [c3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (h2_K3) (h4_K3)) (h1_K3)) (h2_K3)) (h1_K3)

theorem z3_K : z3 ∈ KU3 := by
  rw [z3_eq]
  exact mul_mem c3_K c3_K

theorem r3_K : r3 ∈ KU3 := by
  rw [r3_eq]
  exact mul_mem (mul_mem (mul_mem (h4_K3) (h2_K3)) (h4_K3)) (h2_K3)

namespace W3

def c : ↥KU3 := ⟨c3, c3_K⟩
def z : ↥KU3 := ⟨z3, z3_K⟩
def r : ↥KU3 := ⟨r3, r3_K⟩
/-- The involution `t = h1` inverting `c`. -/
def t : ↥KU3 := ⟨h1, h1_K3⟩
/-- The outer involution `g = h4`. -/
def g : ↥KU3 := ⟨h4, h4_K3⟩
theorem hc : c ^ 4 = 1 := by decide +kernel
theorem ht : t ^ 2 = 1 := by decide +kernel
theorem htc : t * c * t⁻¹ = c⁻¹ := by decide +kernel
theorem hr : r ^ 3 = 1 := by decide +kernel
theorem hz : c ^ 2 = z := by decide +kernel
theorem hg : g ^ 2 = 1 := by decide +kernel
/-- `H = ⟨z, r⟩` (`= L₂(16)`, not used). -/
def H : Subgroup ↥KU3 := Subgroup.closure {z, r}
abbrev NZ : Subgroup U := (Subgroup.normalClosure {z}).map KU3.subtype
abbrev NR : Subgroup U := (Subgroup.normalClosure {r}).map KU3.subtype
abbrev MU : Subgroup U := (H ⊔ Subgroup.closure {g}).map KU3.subtype
theorem z_NZ : z3 ∈ NZ := ⟨z, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem r_NR : r3 ∈ NR := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem z_M : z3 ∈ MU :=
  ⟨z, Subgroup.mem_sup_left (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem r_M : r3 ∈ MU :=
  ⟨r, Subgroup.mem_sup_left (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩
theorem g_M : h4 ∈ MU :=
  ⟨g, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_singleton _)), rfl⟩

theorem r_NZ_eq : r3 = ((h4 * h1 * h2 * h4 * h2 * h4 * h1 * h2 * h4) * z3 * (h4 * h1 * h2 * h4 * h2 * h4 * h1 * h2 * h4)⁻¹) * ((h1 * h2 * h4 * h2 * h4 * h1 * h2 * h4) * z3 * (h1 * h2 * h4 * h2 * h4 * h1 * h2 * h4)⁻¹) := by decide +kernel
theorem r_NZ : r3 ∈ NZ := by
  rw [r_NZ_eq]
  exact mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h4_K3) (h1_K3)) (h2_K3)) (h4_K3)) (h2_K3)) (h4_K3)) (h1_K3)) (h2_K3)) (h4_K3)) (z_NZ)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h1_K3) (h2_K3)) (h4_K3)) (h2_K3)) (h4_K3)) (h1_K3)) (h2_K3)) (h4_K3)) (z_NZ))

theorem z_NR_eq : z3 = ((h2 * h4 * h2 * h1) * r3 * (h2 * h4 * h2 * h1)⁻¹) * ((h2 * h1 * h2 * h1) * r3⁻¹ * (h2 * h1 * h2 * h1)⁻¹) := by decide +kernel
theorem z_NR : z3 ∈ NR := by
  rw [z_NR_eq]
  exact mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (h2_K3) (h4_K3)) (h2_K3)) (h1_K3)) (r_NR)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (h2_K3) (h1_K3)) (h2_K3)) (h1_K3)) (inv_mem r_NR))

theorem h1_top_eq : h1 = h4 * r3⁻¹ * z3 * r3 * z3 * r3⁻¹ * z3 * r3 * z3 * h4 * z3 * r3 * z3 * r3 * z3 * r3 := by decide +kernel
theorem h1_M : h1 ∈ MU := by
  rw [h1_top_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (g_M) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (g_M)) (z_M)) (r_M)) (z_M)) (r_M)) (z_M)) (r_M)

theorem h2_top_eq : h2 = h4 * z3 * h4 * r3⁻¹ * z3 * r3 * z3 * h4 * r3⁻¹ * z3 * r3 * z3 * h4 * r3⁻¹ * z3 := by decide +kernel
theorem h2_M : h2 ∈ MU := by
  rw [h2_top_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (g_M) (z_M)) (g_M)) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (g_M)) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (g_M)) (inv_mem r_M)) (z_M)

theorem H_le_z : H ≤ Subgroup.normalClosure {c ^ 2} := by
  rw [hz]
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact Subgroup.subset_normalClosure (Set.mem_singleton _)
  · exact Subgroup.mem_of_mem_map_subtype (x := r) r_NZ
theorem H_le_r : H ≤ Subgroup.normalClosure {r} := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact Subgroup.mem_of_mem_map_subtype (x := z) z_NR
  · exact Subgroup.subset_normalClosure (Set.mem_singleton _)
theorem kills : KillsWitnessFree H := killsWitnessFree_of_witness H c t r hc ht htc hr H_le_z H_le_r
theorem top : H ⊔ Subgroup.closure {g} = ⊤ := by
  have hle : KU3 ≤ MU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [h1_M, h2_M, g_M])
  exact eq_top_iff.2 fun x _ ↦ Subgroup.mem_of_mem_map_subtype (hle x.2)
theorem wit : ∃ (H : Subgroup ↥KU3) (g : ↥KU3), KillsWitnessFree H ∧ H ⊔ Subgroup.closure {g} = ⊤ ∧
    g ^ 2 ∈ H :=
  ⟨H, g, kills, top, by rw [hg]; exact one_mem _⟩

end W3

/-! ### `K4` -/

/-- The element `c` of order `4` of `K4` (h2 * h1 * h3 * h2 * h1). -/
@[irreducible] def c4 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x461a132119eb94931284708dccbeaaae115ddbdc56c188fe6f787651d39a45f369d5561ab98467425161d11dd3df0a1e90ab13aaac2bff78d8715f03d64ef46726c51b25e238854c98a8260656105d101a0f8ab7067efb455ca448b247ac8aa57d41aaae58f426fda10dc227045a9af426568627666d1c76d9f29e6a27cfd3c1aea79d6d5aac7d1726bc72f8c5379f5f2849b553887ddffc8a69b0411171253c147145f320003ee1424d424cf3a50cb06d37afc3f47f0becdf8d7a68033f28ffd890a447c195363987897d4ce6b775dcfd480780862f761ce1c1e00bd6ad2d553f662222100301b94cf1e39cdfaab93b71a399c760aa21446862ca8c1e243a0fa265536dd270a47c8a10357a02546a4c511ddd64876cb495f6af4ae31b4b6358b9cee9f1fab51ede654f34596cdeba86a995f90fa952866b82ffe17921304808f97606fc1ee6d4a4cde0dbf1be8d974668fa5e9ae27708936df00b9071f3b79c5ed5da73bb7892851938e37e3067f87219c165d4219ca6a4f59feb89f201ce172a9ad6918471fe3a5e6a880085fa405034b0a20f6dd5cfe79a05d6733543ea8617302a8f63b37e12ce7c35c18cdd639582643b4cc0152dac3c7846301c041abcbe9b941c6cd1294cf47eac2be6e21949404068a156e9674fe0c4a7f97fcddd9fc6cb3ca1eb1c24550c3a24cfebf66fa3f3c6f539ade8b60871cbd98e62397ac90b09086a6e6ecd521540b0d1ae8770df1d643d4c345b366b1994b9b8703c2a81a89a9000a2ee2a3417d6a3b75bd53733c9a3a74fe704ada568c60f86d7c07c67328d69f2e07426478dcc9465ea1f5e409f1a8204137652e6463a83ba990307c7436c07b1b6807a500925e841bf1328c87c25f731b31c0483d325f39c40feee14bb47fa84cd25f5ebfebf3956fc43cd4a784ed88b3d486291d900348a7c07e433d99bda7c1775cb23810f0baf6511317479f8ca19d8d25c6f2b23d96ff543a638f3cfe19d6953f49529ddf624045abf211994bf965af2dcb2096ef9dde5b8c4cdd9d81cc9cadce1f7ad48df2cae3917e3c44074d0d529fcb344eb899db96a8916c509424788767db549aa8c944ad34c0076e8213d0a507c146344ebd4b1b3f07d
  ⟨m, m * m * m, by decide +kernel, by decide +kernel⟩

/-- The involution `z = c²` of `K4`. -/
@[irreducible] def z4 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x130d110c08b0e5d473ca348b78f4360ce312d512b1acac1c08fcce4e7d1d3c03c200b568c035535cf981e4fa53c5fabfe04c92ea7f61558b63c75af588243eca0827497583630dc5db38dcab7814591d6da546ce1635662349bc33390df875c6eec6893d18d933bc9810208aca167cf43f14ac7ce425f266c507078aa0b972a89e4208ceb1a1f646206ea05925b25e542a37e0955d7fbbd85af32a16d56bfebcae0038087cf62c57fcfce03fed22380c7a42f37609fa6d3f90a49f48710ec9fa86e01bf730cfeeeac2b86499ba0d288e2fcf005530e0362c8733ab6567c8d92764aa8fb8af07ad787b72f52c05e5f3e17b21cd66b86c7650790e5f3cb46fe44ba51856db05da6b2df4ae63154f3894db43243c23265df52eda16dbc021f57f2e8058de66c3effd32d5d28b88bf785ddc0a9a77e811171257d4d00f691c5b724ab81fca8ed67c609d4f29b52d6fdce3d6b8c21ec453c8ec4215c8bb4906b95e0ac2893e709dfbb18b28e0553070a71cd639d00a7ca5914a357460cde8ae02410a8a2bb5c4ea99b6d244f0f18980ec9c25cd918f475fdd82e02cb272bc2cb31993e43142a1d497159f7a35c00168f45253ac546945e8d7b134ff134b9de3b3de6101d5e6d2e865c0e8678b194432af7a7fec6a5150b2f7aed8a96b170fcacca8ec5f85a1d0de848fd05005331250a66e45dc592c5b40bdd4eb3ecf056f8dd7bf1a7c4abc26dbf94b170bd5350a3645f50b1d003760f095c338f50a010a9191c481a5c1a9f44db067ec0ae5357c61843796a6468b6634692a5a90c039f5fddecb397d26bed32b07a5928ba990518ad0ce7a53b46ca1b3052f64c30f73a48f3977c79d55984c1bc66d118bd140a302cdb1ffdb68d18aafb775aaf6cdc119eb7d044d037cdc13c0a6d835d41750131be89bc6dd39350dcfaaaf9b9fd8460465e305fd66f603ac7dc105c99a29b9b85833c52192c24caa3c2f954b97d35acb309922fffb75750bf07ad2fd6b944d88aa7e14387c96e816ee2fef56c8e85d27ea21c157dc3531417bb2213fe25728f270502b18f71d9cc3332820200536f07148b5de1809c0b19db9db9db16d5b44c3a530c5a4433326fd543156e787d9eb81c831dd50
  ⟨m, m, by decide +kernel, by decide +kernel⟩

/-- The element `r` of order `3` of `K4` (h3 * h1 * h3 * h1). -/
@[irreducible] def r4 : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x10b80f06ac61c2e1ba11398694efa8fd979f74c64ab38701d1b8e85a406e0a0c24d64d1e727c6e1e15869d0283ce6c5cc956b72316c0ed53b54e1269c9118730e861f17f4c35bba94c3f3fdfa5cbc4bd1c9468175cb8195b1ac8ac6ea0aa6b922b307636b3533b86429832ea28802a8aeb9fa354ec8538045a4bf850f94f6d669e98dc489a1dbc18118ad1b6865cf68e26aa0a7606ecf0f7696f8df9e6cff78f23643918d0ddd9deacf3f359cea4e0652b82dbcfbac6df1474dd4a2b0adc861cbeca5ddc450925c7ff0873b468d3ab4c4f88b1846455127a8c3819b45189d1325af5128cee711d42b0f1b1bdc23d6f271f964bb9db611b9046f2fe33a3e96860d89cb3d408eab4c978704542d0a6c657f7584f233be9c465fb145c686a81ee9fc7249a1c38ca2e39b7662c842cc93af6fca1b70a5231e1adcd1b7758c4b0fd0d671882af4b321f6c5d501bcb6eaf3f8f7eab1d81da89951506d629d9a4856718e65a37a985649c92c0ab5a5bbfab7d30b71cec261da8ebf1db69c60a91dda0e7abfd39769e7aa900f221fb70a0e5f32d29c3e42b22ac947b3e300be1a7ae497e66a03411354658db7f2b3132111829c2701c8fcdef80e69c6239e3851ef57b3fac2e06a97eeb64000b3d92ac8451acddf6f69153217e818da48b8bcc751f77681dd878a81b8362fd3033c18c6f8ea5f8c1da3b1237c900e10a74c356fd097fe39de10b8853dc0ed8c413f3a42f9cd6ea8214bc556e2b5e544353869e2bd004cedcb253b9980ecdbf703649c5d7e79e4f425d0b8e5406774af188e561f9bd282504ddb25219dfb315ea487fbe5f860d26b0771d0e1f636e5d3bc94ae29ab02c1f7c6ee833f3e33fc31d7e43a0bd87f547abd842d684e63b24d848ff5adfab8f57d3a96cb6354060b04852644d10a35c7c714b68237ef68842aa176589256beab1ea2c84f29674bcae791846b847f4d1420bd277d7713d632823d827b37b5606aded7c942f1ca2f58fbe311f284035242f56b89ed2cd303f76cb383a487a27f6a021c5b431df1330cbb82a2cc749ca24e9e2e45d60196e57c56a24e7d88a4359c69d88c2d8e1d1ac50ac1f9bd4a316b9cd262d45e96e6fb6c029e769c9eaa45807
  ⟨m, m * m, by decide +kernel, by decide +kernel⟩

theorem c4_eq : c4 = h2 * h1 * h3 * h2 * h1 := by decide +kernel

theorem z4_eq : z4 = c4 * c4 := by decide +kernel

theorem r4_eq : r4 = h3 * h1 * h3 * h1 := by decide +kernel

theorem c4_K : c4 ∈ KU4 := by
  rw [c4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (h2_K4) (h1_K4)) (h3_K4)) (h2_K4)) (h1_K4)

theorem z4_K : z4 ∈ KU4 := by
  rw [z4_eq]
  exact mul_mem c4_K c4_K

theorem r4_K : r4 ∈ KU4 := by
  rw [r4_eq]
  exact mul_mem (mul_mem (mul_mem (h3_K4) (h1_K4)) (h3_K4)) (h1_K4)

namespace W4

def c : ↥KU4 := ⟨c4, c4_K⟩
def z : ↥KU4 := ⟨z4, z4_K⟩
def r : ↥KU4 := ⟨r4, r4_K⟩
/-- The involution `t = h2` inverting `c`. -/
def t : ↥KU4 := ⟨h2, h2_K4⟩
/-- The outer involution `g = h3`. -/
def g : ↥KU4 := ⟨h3, h3_K4⟩
theorem hc : c ^ 4 = 1 := by decide +kernel
theorem ht : t ^ 2 = 1 := by decide +kernel
theorem htc : t * c * t⁻¹ = c⁻¹ := by decide +kernel
theorem hr : r ^ 3 = 1 := by decide +kernel
theorem hz : c ^ 2 = z := by decide +kernel
theorem hg : g ^ 2 = 1 := by decide +kernel
/-- `H = ⟨z, r⟩` (`= L₂(16)`, not used). -/
def H : Subgroup ↥KU4 := Subgroup.closure {z, r}
abbrev NZ : Subgroup U := (Subgroup.normalClosure {z}).map KU4.subtype
abbrev NR : Subgroup U := (Subgroup.normalClosure {r}).map KU4.subtype
abbrev MU : Subgroup U := (H ⊔ Subgroup.closure {g}).map KU4.subtype
theorem z_NZ : z4 ∈ NZ := ⟨z, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem r_NR : r4 ∈ NR := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem z_M : z4 ∈ MU :=
  ⟨z, Subgroup.mem_sup_left (Subgroup.subset_closure (Set.mem_insert _ _)), rfl⟩
theorem r_M : r4 ∈ MU :=
  ⟨r, Subgroup.mem_sup_left (Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))), rfl⟩
theorem g_M : h3 ∈ MU :=
  ⟨g, Subgroup.mem_sup_right (Subgroup.subset_closure (Set.mem_singleton _)), rfl⟩

theorem r_NZ_eq : r4 = ((h3 * h2 * h1 * h3 * h1 * h3 * h2 * h1 * h3) * z4 * (h3 * h2 * h1 * h3 * h1 * h3 * h2 * h1 * h3)⁻¹) * ((h2 * h1 * h3 * h1 * h3 * h2 * h1 * h3) * z4 * (h2 * h1 * h3 * h1 * h3 * h2 * h1 * h3)⁻¹) := by decide +kernel
theorem r_NZ : r4 ∈ NZ := by
  rw [r_NZ_eq]
  exact mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h3_K4) (h2_K4)) (h1_K4)) (h3_K4)) (h1_K4)) (h3_K4)) (h2_K4)) (h1_K4)) (h3_K4)) (z_NZ)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (h2_K4) (h1_K4)) (h3_K4)) (h1_K4)) (h3_K4)) (h2_K4)) (h1_K4)) (h3_K4)) (z_NZ))

theorem z_NR_eq : z4 = ((h1 * h3 * h1 * h2) * r4 * (h1 * h3 * h1 * h2)⁻¹) * ((h1 * h2 * h1 * h2) * r4⁻¹ * (h1 * h2 * h1 * h2)⁻¹) := by decide +kernel
theorem z_NR : z4 ∈ NR := by
  rw [z_NR_eq]
  exact mul_mem (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (h1_K4) (h3_K4)) (h1_K4)) (h2_K4)) (r_NR)) (Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (h1_K4) (h2_K4)) (h1_K4)) (h2_K4)) (inv_mem r_NR))

theorem h1_top_eq : h1 = h3 * z4 * h3 * r4⁻¹ * z4 * r4 * z4 * h3 * r4⁻¹ * z4 * r4 * z4 * h3 * r4⁻¹ * z4 := by decide +kernel
theorem h1_M : h1 ∈ MU := by
  rw [h1_top_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (g_M) (z_M)) (g_M)) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (g_M)) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (g_M)) (inv_mem r_M)) (z_M)

theorem h2_top_eq : h2 = h3 * r4⁻¹ * z4 * r4 * z4 * r4⁻¹ * z4 * r4 * z4 * h3 * z4 * r4 * z4 * r4 * z4 * r4 := by decide +kernel
theorem h2_M : h2 ∈ MU := by
  rw [h2_top_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (g_M) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (inv_mem r_M)) (z_M)) (r_M)) (z_M)) (g_M)) (z_M)) (r_M)) (z_M)) (r_M)) (z_M)) (r_M)

theorem H_le_z : H ≤ Subgroup.normalClosure {c ^ 2} := by
  rw [hz]
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact Subgroup.subset_normalClosure (Set.mem_singleton _)
  · exact Subgroup.mem_of_mem_map_subtype (x := r) r_NZ
theorem H_le_r : H ≤ Subgroup.normalClosure {r} := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ (rfl | rfl)
  · exact Subgroup.mem_of_mem_map_subtype (x := z) z_NR
  · exact Subgroup.subset_normalClosure (Set.mem_singleton _)
theorem kills : KillsWitnessFree H := killsWitnessFree_of_witness H c t r hc ht htc hr H_le_z H_le_r
theorem top : H ⊔ Subgroup.closure {g} = ⊤ := by
  have hle : KU4 ≤ MU := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [h1_M, h2_M, g_M])
  exact eq_top_iff.2 fun x _ ↦ Subgroup.mem_of_mem_map_subtype (hle x.2)
theorem wit : ∃ (H : Subgroup ↥KU4) (g : ↥KU4), KillsWitnessFree H ∧ H ⊔ Subgroup.closure {g} = ⊤ ∧
    g ^ 2 ∈ H :=
  ⟨H, g, kills, top, by rw [hg]; exact one_mem _⟩

end W4

end CDCompact.J380
