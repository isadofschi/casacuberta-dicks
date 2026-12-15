/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Base

/-!
# `Co₁` in dimension `24`: the triple intersections generate `Co1M`

Part 3 of `Co1/Co1Four.lean`: the generators `a, …, h` as words (`120`–`414` letters) in the `X`,
cut into literal intermediates of at most `41` letters, so `a, …, h ∈ SpU`, the join of the triple
intersections `⨅_{j ≠ i} KU j` (each `X_k` lies in `KU j` for `j ≠ lab k`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Co124

open TauCeti TauCeti.Sporadic

/-- The join of the triple intersections, on the packed side. -/
def SpU : Subgroup U := ⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), KU j

theorem X1_Sp : X1 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 0 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact absurd rfl hj
  · exact X1_K2
  · exact X1_K3
  · exact X1_K4

theorem X2_Sp : X2 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 0 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact absurd rfl hj
  · exact X2_K2
  · exact X2_K3
  · exact X2_K4

theorem X3_Sp : X3 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 0 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact absurd rfl hj
  · exact X3_K2
  · exact X3_K3
  · exact X3_K4

theorem X4_Sp : X4 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 0 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact absurd rfl hj
  · exact X4_K2
  · exact X4_K3
  · exact X4_K4

theorem X5_Sp : X5 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 1 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact X5_K1
  · exact absurd rfl hj
  · exact X5_K3
  · exact X5_K4

theorem X6_Sp : X6 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 1 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact X6_K1
  · exact absurd rfl hj
  · exact X6_K3
  · exact X6_K4

theorem X7_Sp : X7 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 1 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact X7_K1
  · exact absurd rfl hj
  · exact X7_K3
  · exact X7_K4

theorem X8_Sp : X8 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 2 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact X8_K1
  · exact X8_K2
  · exact absurd rfl hj
  · exact X8_K4

theorem X9_Sp : X9 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 2 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact X9_K1
  · exact X9_K2
  · exact absurd rfl hj
  · exact X9_K4

theorem X10_Sp : X10 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 2 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact X10_K1
  · exact X10_K2
  · exact absurd rfl hj
  · exact X10_K4

theorem X11_Sp : X11 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 3 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact X11_K1
  · exact X11_K2
  · exact X11_K3
  · exact absurd rfl hj

theorem X12_Sp : X12 ∈ SpU :=
  Subgroup.mem_iSup_of_mem 3 <| Subgroup.mem_iInf.2 fun j ↦ Subgroup.mem_iInf.2 fun hj ↦ by
  fin_cases j
  · exact X12_K1
  · exact X12_K2
  · exact X12_K3
  · exact absurd rfl hj

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cac1 : U :=
  ⟨BitMatrix.ofNat 24 0xbfbf44aa96ede377db7b8899df80465196a00d32ebf350435b0e984136a28bd15c5d7b9610a23b73cd70b27fc92981d237a2aae97834d72146a032946e4edb62a2fd0fa5d3dbad0e,
    BitMatrix.ofNat 24 0x965430860033bb0a46b3b106650df0147d76c19a9d3d8b8ea54561782cec840f17c433e0f6d4613d32aae42c9f4c47a6cce81b188b3e78ba144857aa0758330df1bf96bb70d7d112, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cac2 : U :=
  ⟨BitMatrix.ofNat 24 0x50b3650982e51514eb321dd4a89b4081c737de80fa4b440e55a4528197eec4c95a60990d0851c9a387922de3344744a9933a55b7fae5cf5a3dd720f7b184d87267898c034b22aba4,
    BitMatrix.ofNat 24 0xb8d701e35a5adfc71ae152b5cad3b4eb0d6d5f6f73ec052e412d34bcd4cfe336592aa397cdb2459e6df0ec35b31c7c413137faf3b6bb2ae343d2e7f5a561f8049c0b18a77f273014, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cac3 : U :=
  ⟨BitMatrix.ofNat 24 0xe6a40a6cef06bd0a5a6b9b5eb7816ba6be3dfa5e119ad992e748954a72b992edcb77ee5146677a1516dbc522e3a1d7e7d03567f7d60f80cca71636217adbb3ddf9274daee2f3789,
    BitMatrix.ofNat 24 0x9a6cd84f9fae2222268e19827e1de10c3c66eb3e6b7ed9d206e31fe3effebec326654b619b5e9af5c87e1a957787235af3a9c9c5f8d91048aaa85a3bd745a9971f5e88574e52fe6d, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cac4 : U :=
  ⟨BitMatrix.ofNat 24 0xb7ea8bf66d401d6cbb08e4bbe88894b5709494b6c4e830d9cdc9a70db302544aa7850b708e2915b03d2142164e867fd552d3d54408efe36953dc38108bcacd23f5bdcb5f82fba152,
    BitMatrix.ofNat 24 0x5000b7cd51d940f1d8427ef10c195a3d57748821422e90973c01c597aa5bb61dccdcff145db8d735ddb55354d95f02975db46a7c7813b77a70d93baefad8203c8f3a452beab874c3, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cac5 : U :=
  ⟨BitMatrix.ofNat 24 0x802ff44c5b6fbdac536d9ff4b3abf482ae3f835a634cfd9860e4c78be45c796c470aa51091c9ea291a5ba63cecaa06a982b94d26f3cd4bea93fe09560e6d13313971a8f041f63691,
    BitMatrix.ofNat 24 0xaec516db54d797ed00ec4675757863f65f9b7dfcd681c188d5451622435f05de04a001a3f5a10fdad33d202e9abbc9da38bb87459ca6b64152b915401ebfeeedfd53affdea5b153f, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cac6 : U :=
  ⟨BitMatrix.ofNat 24 0xb5685359e62b4d85dc5c73f77ef93417b615a43190358da436966c2e18a2ce8d4a2de37f3e7b05c10916519ffa147fe8d7bf5b3f9324b5e805b2b5717e3d8db283e24234a34299bf,
    BitMatrix.ofNat 24 0xc1754bcb1171f5ba26a79c7790fbe912ba7b47a512652755b56d4799a0d3facdde2bea98bcdc27007b7d20457dcdc6676156042b3048f5333b59c23313d1ae74d23a334d26fac043, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cbc1 : U :=
  ⟨BitMatrix.ofNat 24 0x72a346f14ce42c1c711503c1f41af00393f21e7087f972f7095711930321bdfe321c8db532d86a9abb41a94d9de01ef183a0e3c13b674257aa6b12cd2d350ddc1a88e69a99b23910,
    BitMatrix.ofNat 24 0xa27bca23f8add2735b14a001c4a243f1b2f87e39dbeded32c150d41d946e599fa482a03cd19f31cbbff14bd9398b85fbdf4be52144e4c3bfe89bb418679e08d0b948b27c3226ac08, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cbc2 : U :=
  ⟨BitMatrix.ofNat 24 0x8d79b9bbcc09dfc68f7453be2293e1c5f56f1e0bca1416f9ffcd192d598dff3356312a2fb7113a1815ce6b2cd70bbee2a6b6f51775696702d445162433d3f9174860eaeb9c88296e,
    BitMatrix.ofNat 24 0xc0d91d5c85f4efbf5176b2d7ff71abb69f25c2a3bee362c2d131f0e6056b1472c159e5d8e0f5f7f312110f861cbdc78a77aa5b78a9799fb56f175d5b6c882d33bcb9cec0898f3f1c, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Ccc1 : U :=
  ⟨BitMatrix.ofNat 24 0x63b90cce31bdd789fddfc71a020ab2d499fd7543499e6adc74e453b0dbfe781f6a48299527edf2d15e4eb32bce843bc7e7c0ff468e5049ae7a95738379120bdb776428106393f632,
    BitMatrix.ofNat 24 0xc2e04c5c85f4754c09e98c8100e591f37f9876df02c263478f07cf697ba389579190bc45bd3e3ef2ed3b3d60e78c2685514b3660d8720f208c44497125f2219f7339e4a3106e4e31, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Ccc2 : U :=
  ⟨BitMatrix.ofNat 24 0x2b464065c1bda885160a7544ed1e82637cb33a74d8837b993a0dcd1e7e7ce2c5332b5dea842e1f6e7eddaa3d91188b06c68342060bcea0db066fcd06e13fc2e3276263d1f3fad109,
    BitMatrix.ofNat 24 0x32ebb8371730617f0851fb885380aa31f175919a43dcc69aa485326c85f058c49e3d6b428b02d741f630564cccb6293e160c25849c7731ffffbed613940434a873bc65eb8920246a, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Ccc3 : U :=
  ⟨BitMatrix.ofNat 24 0x11d9b1b17067a97714d0b3856f2c38daaa6c03d000dfb79c662f84f2868848da55b18d186504e9995e298870b2f0e1f824c4220815a2e03ca505882e91e670260d79ea02d82f4cce,
    BitMatrix.ofNat 24 0x9167033369d7c72ebab2259ae8e0fa780c6cfe681ce7d7310cddbed24bbe89b839c5292d806c2c1a38d50058043661027a1cc3aaaf1ac5bb41e6cf13458c442d6a18be37c2212839, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Ccc4 : U :=
  ⟨BitMatrix.ofNat 24 0x260152de30c22d7d3de8a00082499d5a132da09000c8c924c1e3ef328b990742c6ac6b5b2d80f4aa9108751d9469150e420e6feca22d2be9985662c1a56073ebfbb4a633f2053ec9,
    BitMatrix.ofNat 24 0xcd65f6cc7c3a1b8448ecf0c44d7f6a91d5f63f1aebf678b6b79cfe58cd84f07e10637d40ac8747baf9391cb5b2b44189b997b660637d7b44a0e5c745c42008c1b5b204aee4e3b11e, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Ccc5 : U :=
  ⟨BitMatrix.ofNat 24 0x276d65fed3cfa4a6159bebad77ef57576e7c99682061f4fa38aa7e852789044c2891249ae1cd3904fc0814fa56b6138cc60fcde9588a6b525a909a6c6709119dcefa119450b19fe2,
    BitMatrix.ofNat 24 0xf8d61e8757ce628bd087c5e549979b3927d508ed20d67bf8f254399fc0870c4db9afc4ad00ef8f8e176d591976c3866b2bf20e1a02d6539d20983b1679829f4b69f5e07955593f6, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Ccc6 : U :=
  ⟨BitMatrix.ofNat 24 0xbbaf1895c43aefff2898b5958a40d61ff09675fc9ffe719782b6e7383e3bde70b320d37f2e136ac49ad061fcc06552e76b73d5b322301c01228b031faf167bad37871658e6ef3abc,
    BitMatrix.ofNat 24 0xd7a0d48771a6669efb57d6f3b28b93ed5a6bd34885ed2ebcb87bbb858a585e8d90a8a38dcfd0bb868ea836d7de17437e4c155ac257566ac6adda1246be2ba81a3b287582f87159f0, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Ccc7 : U :=
  ⟨BitMatrix.ofNat 24 0x7f15ee33894135e5f1adcc31decd2f5d7ccf287f45f0beb0730d6720bfc8d317614e9865dc02020da7f2d41ef020cceef09d787359f9c92e58375d69a5225c49e22c54784e85fc52,
    BitMatrix.ofNat 24 0xf37cd248d07fd9069accc9a4710f65006aba280b510e5c77b3222a1d5a0e79253170178ca705bcbc7600396dd02a403698b39312693bc3a1fd6c7f06e1d2fffbc0ae3f65065f9683, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc1 : U :=
  ⟨BitMatrix.ofNat 24 0xff85c4e53799995526c3cfe9f6c2bd38c427e187226f699e8e648566c3809f7b1936fbbf902c3fec54f02d53e8a0741631f96e4b5f53964fb205f35a667064191d118dc324a16ba,
    BitMatrix.ofNat 24 0xecc7b8b0dbd4ea024eded210473c7d06342bbf15efe6d9cd74d717d64627604cf249cb12e4c6a7b7bdbb6fbaeb8154dfe75d4ef4d4d76d1eff40ab2c1fac1a5cc7e20c7a82b96872, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc2 : U :=
  ⟨BitMatrix.ofNat 24 0x74592a3f9c51f2abafd450d6b7b8087b4cda6afebdb2261ddcf4ff9db21cf28913b190607974572f70d852c613d382de6036097cc9954ae124023b19830fcd8fe950b6980dc0915e,
    BitMatrix.ofNat 24 0x9a0b8b1df57382b745342eee060d1dbbf41f892d7bd767eb6ffe1513f774cc57f5d040ea5491fc93813c27b35ce9c824744ff64c01b5094a8d38beaf6e5459c20b24096856593b1, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc3 : U :=
  ⟨BitMatrix.ofNat 24 0xfc348cc3ba729779085e1ed4ac606ddd07b16e2f394d1f55546f12cb9526aa081e458b239d21d63fe9d89c3f3f36fcc1757eaffabc15f69b1b72b917cc407d7c99d90ba371bf6e78,
    BitMatrix.ofNat 24 0xcfa2320d6cf317bb60233e72c727209ebb253cbecc2a9041a6cb96e341ed9056c015415e5a64197f59ef131e895ec83f07c8c909f9285c2a3582815b26f3bdf4a2d32914927d1009, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc4 : U :=
  ⟨BitMatrix.ofNat 24 0x71147f4d9ea226186994c1a62dd075bd2186e167dc24ddc0e040ab03ace94e8ea76d0b7f46260d03277c7247e5358f12fa62584b5ff82c3a3a62ce4146a67daa99a55882080cd6f6,
    BitMatrix.ofNat 24 0x868f79febbed757ecd34ecc80156dd272229124d39272aefa6b6f8096f08dc1bbd08b156a3c3130786c2bac8ba84b40120acdaf4694834c0b266170ad77fb8a1435a1b035bdcb5da, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc5 : U :=
  ⟨BitMatrix.ofNat 24 0x2b4e6b35e8d9f48e700f68b283d374d2e890eb380dee3be8a92d383912af001313c9fb390930cab0514081b53fdf2cda637f52ad859bdf5c843748a9a19fb5a98b5c03811a094e79,
    BitMatrix.ofNat 24 0x88aee99affe791d379451e30a8bb80bf74872eca9071ba86979599c49e17808d7896b3b9a79b1c9da0598d947dfa2ea163e891f464afe7c61b6a70d50dd2c4140e7555693dde308d, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc6 : U :=
  ⟨BitMatrix.ofNat 24 0x4dcc5e2b79524520ba5131eaeac81cf13cfaed2e20fb1eb70f91631cceb72e43449139afc39981013c7ded3646a057ee7bf1b8338b17faa3d1893c374b651f07da47f31e641c6bbb,
    BitMatrix.ofNat 24 0xe238d2db5151fe2bcc760fc6cca1063ac599735e1013b750fea40bce2b88b6c5ceaca115c37eb63cdd033a42ed6409b6adac7827dbe153b51693b91ddc7f00cc8a71d539250156a5, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc7 : U :=
  ⟨BitMatrix.ofNat 24 0xd46fbd2d8aef5e3ceacc831e29adde6233e73e6df33250a641439349bfbc61e8d55890f8e1324b14aef8d67a4c12e155d171be3be92774d9a21919c073d46131acd3010532912fec,
    BitMatrix.ofNat 24 0x486395248dc61ea797ebb846561938f122c0558d7e76f15bf3792368410249376309100e557f5fdd58b04ba2bcf0170b57a766308f09ed68f31be908f2fc01d7332fad3f1960795f, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc8 : U :=
  ⟨BitMatrix.ofNat 24 0xd1dc79625bcbb69a3aca8232f77e6cb8ef2f7cbc88975432cbe26f0a0a4af6d1f6740ca214e2e10786f3bc575298791e82869fc6e45360e6f5e35bd1bec0bccd3797fc71e01f75af,
    BitMatrix.ofNat 24 0x16b499cd9a9b1c21dd3701c3a53d5da02a2b918bc6e0821fea23a8928374b034de30e5dc2b2c841ae18d5caabc1b12b172f6fbb9ece43743b04caad1c864ab10d3d232f8ecff44f9, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc9 : U :=
  ⟨BitMatrix.ofNat 24 0xc81537c3be6e3351fc7fc758a278372672ee1193156908653e8bf2e7d28dab5cff5623271716672658e5498177051a8e61e01a810543f9dd23c460e78a3a40c9ec697b8542e3888,
    BitMatrix.ofNat 24 0x94b693763fad362872240a2626808f72a67333dea253b8003f666168eeb051e1aed1d72048e5870ebc7f45a94827bf86223483459b126399cb1ff32bbb37a70fa137d169af47fe8d, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cdc10 : U :=
  ⟨BitMatrix.ofNat 24 0xb6d942e7779af0186a8bfa25d2548ccc95d915debaddddd020ed164295f00a006a2c95ff2b74ed0e8f3c19d503ad57ac6d8cad5d2cae6568075c11d7287acf681fd58f652b3d7f09,
    BitMatrix.ofNat 24 0x14fb1c477b2105f7ebbcc886063213203ef619e0137078a7f9b3ca227a53b20ffce141fb340cab3cf526773ec33e7eed8ed581c22671f09133f8c00bcb8383443024e6c6c114455a, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cec1 : U :=
  ⟨BitMatrix.ofNat 24 0x3ea8577dff57d4ff57b1ebbc993f63bb26789310d6236ebce083dfbee86ec1e78b152c3dc790270ff473577c69d4058bb274780a82ea926d48575a277486525fe803c754335685a5,
    BitMatrix.ofNat 24 0x880e5b60ac00aa8ab2024f3ab2eaebea1510120ab2f06e028d070aae06de1b6a4dc8fc06893614fb6649207eb1ff2a9001ec08cc21f51b53b20f39226c7c58d756bdb77bb5de5e4d, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cec2 : U :=
  ⟨BitMatrix.ofNat 24 0x11fc415cc26168d0c8d3d3487a2c4196b71bf055e52db54088de46e51068c633d93341bb80f6a9774596ef5f53bfd4c3a2ce1367d5c743abf65ba1ac50f3a162117ad127d139a46c,
    BitMatrix.ofNat 24 0x14c88744efe0b67120198b76540c5f78ee29a189a0133ac81161044129bcc4d851cc694fe46c55374411f9d870563b63c26ef5f006f6997674c5e72128db6b4b9a6d4d0980f166aa, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cec3 : U :=
  ⟨BitMatrix.ofNat 24 0xe7665388922f2dca76d79bbbd59086e0d2261603326153bd4c5fba2512f210508d6b31ad46407f48796a871694cfc56f3873882ead42a97f8309e5bb08a585b1665bc4fc4960b6e,
    BitMatrix.ofNat 24 0x1df30d2db8088c3ea433067abccbcd83ebc4e72a97f693178a1ed5aad29c4114392da15a2ae74cb461f454b918c288eae48a58803e07e03155dad1f00c64ad5b3a51c1b33545808e, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc1 : U :=
  ⟨BitMatrix.ofNat 24 0x86cd85942d3c658bd3ffb22543cc33b0311ea1bcd6762b93ab2bb31268d9f56577107ca7d708aa2c6710d11a9841ffa584ef50e7aba9c00bccb878636db25063db33e1c25d945023,
    BitMatrix.ofNat 24 0x81c2cf0425b1e312195bc362e5e3469ad9df28b2ebe7e995894ce961fe47925368cbafa5a0fc642e85834eef0240d739d1ca5fae879d4777104f3c17828502d6ebc13f6a94929415, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc2 : U :=
  ⟨BitMatrix.ofNat 24 0x291199e42346940d94c5b20de5d22a480bd330694dd4fa9e43a5908ed5864ea79f3a9a7d78d024a63c6d0b621d71bfaf303ca3225c0784785fe8d01234213ee77ff9a3d28b475949,
    BitMatrix.ofNat 24 0x3e47d3a207c7bd1da0b3536357796b72f96acd7b70bc0507bbe3a826d3c917eb10650c6d7f35b70484fc9c899cabe4f44c1469fe9669dc2d069c85694da4e5df2965129daa85bcb0, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc3 : U :=
  ⟨BitMatrix.ofNat 24 0xd19fec07f8d7966faa086991407ab5645d5fcf2e8b874a0aa6f41aede62227978982d19d0409853c7ae0354ad0fc4e965bc076a10f5b802bf0dd476a051c6d835edca98ca69aaa0c,
    BitMatrix.ofNat 24 0x212c4ecd5964c4c4e9a46c1d37b69b069f7c6392e702f5e1b6099111721e4b1c0f03048e8071c93cf740b778925081eeeff0a59f158a4f03f8325e0352691e4911f533c66f70860b, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc4 : U :=
  ⟨BitMatrix.ofNat 24 0x7f4bcd773b810e2f8b04e663cc8625fef446327c8c217eaee372cef1b17099012ff5b79006509c8cd7c89694fa1c82c5910fb3466b1aa8b7dd4c7005761d2829fcbfc4dc3d7ce0a2,
    BitMatrix.ofNat 24 0x5e6f89c428da7ee5409d45cb070c1d96f9994561f6cecaaa64affb0d303e8ab268849eaa08b1d2cc09b599aa01feab94d914ef7e61e8647f2a395b1d2ee24594934ce83bbcc252fe, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc5 : U :=
  ⟨BitMatrix.ofNat 24 0x92bcb55c1d7ce2893ee2f4f31f499e1bc9154e1a719509481ad690a48df719b2eb8a3f049e853382d7f308d5ed858034cf79f958a4002cb217fa52fef9f3776e30f987b4445866bd,
    BitMatrix.ofNat 24 0xff6061b635da2af4e2bf1af058bfcb05dc50b944e23f78f593abe05c9752365fd2cd9832a074abf46493ac95e1160f0b34a127eb4ecd6d3d5230950c26eb590bc67aafb086278d48, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc6 : U :=
  ⟨BitMatrix.ofNat 24 0x49b3944e750e520360e4b8d45a946f4c4c2fd5545ce1ff2ab224599b360b22d50e31bc1960c0097d1365328a575ade470358286bb8e78f9f27c254940c678bc4526c0b782b960e65,
    BitMatrix.ofNat 24 0xa148b6cd59647249c48c281654f8fb0aed84879758dfeda0eef0c4f4f0844fd51b7755163aba92dae1cf272e6e85d05f79c2195abd0e1ea515b2af06ffc06d79afd841f5ef5ad88d, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc7 : U :=
  ⟨BitMatrix.ofNat 24 0x8596dade33ec37bfc3f5de9c8324df19bce47f397acc079c6c5037865e0d51213882dc8fefc29b9d2979e978af63877094d002251dfaf88dca252dff2a0edc19faf8ee4a8a774b4f,
    BitMatrix.ofNat 24 0x3722e45f04fb6fb0c2b823769073dc4f84a5ddb6a99bf1f1d4a2e8f249a7bb4526ee0bf718ea124e2468ce90b41d1b335d83f69155f8c7511b69fb857402f76b040d08650f3e4a8c, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc8 : U :=
  ⟨BitMatrix.ofNat 24 0xcd73211f63dcaee42c0adcc1f26d812f576d3527f026354993d8da6a9cb8c8f484bc082e53841afda524ced23f87db07382fc8c611e86d54cebd1e1964155bad0101e35bbad33297,
    BitMatrix.ofNat 24 0x4d54ad3424c0f21f80839192973c3fa52ab1491ab027d4a58e5a1184d3d404240d92d731708850c19241f0c6bb930df1d280050c669ca4dd172d368eeea1626104ef552cfb3984f3, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc9 : U :=
  ⟨BitMatrix.ofNat 24 0x5a11e33b71d0a991ce2d484770c59a766f34f29f027ad252ee6188685c16bcb0df6e0495a43be03b5e88ee23bfaab29b5bec833775396b61ce8fdd954d9a31f93a016d4943ed5625,
    BitMatrix.ofNat 24 0x3dc193d61a55533e34af5157fb4a40853f80d22f8321ea84e6230cc8465517619720f0ab954b7af736f6b7f6cb02c1ee2487478b4d2653ef25e63cc2ed5edac4dbb9d60228d838e8, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cfc10 : U :=
  ⟨BitMatrix.ofNat 24 0x872da642c795786774a58208bc6812792fc0c3bcbc54cb0c0fe973c75194848f526f9c0c77704d8eb57e86bae32ff81fbc64f78c99d303a42907631efc257aeea320f81d1af34041,
    BitMatrix.ofNat 24 0xf8f848f6fac09cc5b6062ea466c50d704a969e4391fc9efb89e1296674f6605b9be71d3432b9a54dc44fe25e9cb11064db6841654aeca0ff7a6b6ec59356269caa562364ccf50aeb, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cgc1 : U :=
  ⟨BitMatrix.ofNat 24 0x18392c4544a407dc05a3b3b03a327bccd04a54c494f07200f6994217c0f2fc83f8857ade45bce490e9d72529281e8858a1760f3647836c88d20b95a0a02971d8c116732564f159a4,
    BitMatrix.ofNat 24 0xeb988a5c85f4014747617f6c3419dbe7a10bed43f31cf1fba038faff3784beb3f7d709c700126fa918ba40a8e15202b94ff33a76af210673c799c5aa10c551f87ac78ec967ef65a8, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cgc2 : U :=
  ⟨BitMatrix.ofNat 24 0xf154a342a95ae5d32d9cfd0e358119610977d8e532ec580ebfc8b7d7292df0dcae32ad5476f27b8ba810e21d9b43a4780a49b94625ccf988c1ef69db9114eba0c81b518c1d7ea449,
    BitMatrix.ofNat 24 0xb48d314ff500d491047c4e46c7b6f4362972c616a48c87155dd173b7a8e2f76c94ef6cc49144c8b1cc1f2db4efed5bbad06350637e2eb08ffc02575bcfb2c0689e19b1da84671e77, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cgc3 : U :=
  ⟨BitMatrix.ofNat 24 0x4631e2df1070b9d78e5e7d76926fe08d4dfa80f7d97f1891b4cba5bf407d2aedc8be10e35e284321b6cc71abff7d7f34fd83e24e25ddf4ca39aeeec2577076fef787404dfee17cbf,
    BitMatrix.ofNat 24 0xac19806d3a8015028056542d3b3e19802f9dfab0407e85be268bc15eac550cdda3239e29f09a9f4e9d0dd98c01ebbc3db3710fdd5b20b8919aae07c49bc76e00b73885e15fde3a2a, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cgc4 : U :=
  ⟨BitMatrix.ofNat 24 0x14bc98d171d139ab294c78626eb16eb03f053e45fa6ce1fb6f979f00b1aaacc209d35cd56891eb773dce81134d06d4ef233ae9c6f060011998d78f7b4d5c888ae62febe11baa5b58,
    BitMatrix.ofNat 24 0x2b45fc77879dca704b9088ada095eb57bbc6a541b03a5c871fa085d88c5f6e8ed7b4d517bcc273ceecbbdab5d4c2ad2551ac428d28833e67ce546459f52efd3b5c8a9df311fe8c69, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Cgc5 : U :=
  ⟨BitMatrix.ofNat 24 0x4979e5c4b9f20cb29bff6f6d3edda8e89893710bc92d4828dac22003f13ec3bf8133405a42184e4b34213c4c4a5b35cd8e88096f13c3f65679ba80dde8250a791ac57da8998d152f,
    BitMatrix.ofNat 24 0x3899971fc4b9467eb4040810f98daa991a0e48de760901921da906f97ed37dfef2e2bc73fb3569e23fe4ff68ef30a7b6615ad3f55fc68939d83850cda59ae08c0c8b92527853d64a, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Chc1 : U :=
  ⟨BitMatrix.ofNat 24 0x4da20816052b8c06f4bac22c7ce4d3a0c3e871f3df4bd9840083e88e62746aa210fd4be3963d67394a73e76aed2681f25c1d48325fc5e2bc3aad9be9184795fa941e6f183b8a2757,
    BitMatrix.ofNat 24 0x5452086a6a698f2826fe11b87dfa43388f326d257fef408c975a2edffa2ed64b98b2646f39facf4527020dc0cabe3c9701f3cbad05fd845eadb96c0f0c8ee8e80425622146fa5163, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Chc2 : U :=
  ⟨BitMatrix.ofNat 24 0x3556d16e98f44404620bcec20ed316cf285c1ef612a6aca5acacecb8c16f4b55295aa1558c941e29ccf254f0831998d783f0499faa71d89beefd356d35ec027a2ef8e4416c8e5dc4,
    BitMatrix.ofNat 24 0xa64893266965d10d3cff133c447ee8d018c69bcb34c274e010b47f5751bc29156d4f32b54705c8a74413322367996c74754a8e5fcf969c397df4d8126ed11be22e36b2c35bef2b51, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Chc3 : U :=
  ⟨BitMatrix.ofNat 24 0x62d8e80a7e47b24aec8e2f1e60af258377788749f2cb3af6e54fbb8fb6b23d5bf290dbc2387cdfbd08bdadc510ea9b2e5e818704f92f89e52d3f2c713706338d118a3517f98af6ab,
    BitMatrix.ofNat 24 0x18cd82b51b49764a18ca0ba8ba099a84dbbbfa7632850bf6c43e8d2093771b140e2449e3f55428bdb84ac29a79b0adff0382405962692db4c23ce402fbc3b9e53074cfb1b4e62480, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Chc4 : U :=
  ⟨BitMatrix.ofNat 24 0xfe254cc9ee81a732e1af84f898d9524be75d4ff923fb84f54341a861f3fccf4799c064e5cbc7518cf5eeea3397eafb74228fe218560df3fc5869224d4656f2a171e10114bcc6b00,
    BitMatrix.ofNat 24 0x5d4d868ab37c1c98239f304d1cc82e50450d9f0dcbe170d8499af6bcadf636ab1f8c61e4ad3225c7f98e11db3cad9c2838b25ac8c56016d28bf88586833ded50f7f543cd22b6f82c, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `a, …, h` in `X`. -/
@[irreducible] def Chc5 : U :=
  ⟨BitMatrix.ofNat 24 0x3ab2b9d43f97eb9ddceb4a777be1314e2f68914f9fa10b775f7472bb0447a3de6c25c9ce9c1eea8167800d139fb8ce1e6e96f9c9840a1459eeba2b0bd53d52b74f76f200778f46fd,
    BitMatrix.ofNat 24 0x1763cfc39560afc846236ef7f8bbc795663016ff512954625a1306622b4d3707cd34db580e5c0a037ed08ef6175efabbb86d51c1e43acb2aadda6eba5c50ea5e8919002476c0a20f, by decide +kernel, by decide +kernel⟩

theorem Cac1_eq : Cac1 = X5 * X6 * X7 * X9⁻¹ * X7 * X6 * X5 * X7 * X10 * X5 * X3 * X10 * X8 * X8 * X7 * X6 * X6 * X2 * X4 * X9 * X10 * X2 * X9 * X1 * X6 * X2 * X6⁻¹ * X5⁻¹ * X6 * X6 * X6 * X1 * X4 * X1⁻¹ * X4 * X8 * X9 * X9 * X11⁻¹ * X9⁻¹ := by decide +kernel

theorem Cac2_eq : Cac2 = Cac1 * X3⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X4 * X11⁻¹ * X1⁻¹ * X8⁻¹ * X1⁻¹ * X4⁻¹ * X3⁻¹ * X9⁻¹ * X3⁻¹ * X8 * X11⁻¹ * X4⁻¹ * X4⁻¹ * X3⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X4 * X10⁻¹ * X2⁻¹ * X4⁻¹ * X10⁻¹ := by decide +kernel

theorem Cac3_eq : Cac3 = Cac2 * X2⁻¹ * X11⁻¹ * X12⁻¹ * X9⁻¹ * X11⁻¹ * X10⁻¹ * X11⁻¹ * X4⁻¹ * X11⁻¹ * X8 * X11⁻¹ * X9⁻¹ * X3⁻¹ * X9⁻¹ * X4 * X10⁻¹ * X2⁻¹ * X4⁻¹ * X10⁻¹ * X2⁻¹ * X8⁻¹ * X3⁻¹ * X1 * X3 * X4⁻¹ * X12⁻¹ * X12⁻¹ * X10⁻¹ * X12⁻¹ * X1⁻¹ * X6⁻¹ * X6⁻¹ * X10⁻¹ * X5 * X10 * X5⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ := by decide +kernel

theorem Cac4_eq : Cac4 = Cac3 * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X6⁻¹ * X12⁻¹ * X5⁻¹ * X6⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X7⁻¹ * X10⁻¹ * X7⁻¹ * X12⁻¹ * X5⁻¹ * X6⁻¹ * X7⁻¹ * X1 * X12 * X10 * X12 * X12 * X4 * X3⁻¹ * X1⁻¹ * X3 * X8 * X2 * X10 * X4 := by decide +kernel

theorem Cac5_eq : Cac5 = Cac4 * X2 * X10 * X4⁻¹ * X9 * X3 * X9 * X11 * X8⁻¹ * X11 * X4 * X11 * X10 * X11 * X9 * X12 * X11 * X2 * X10 * X4 * X2 * X10 * X4⁻¹ * X2 * X4 * X8 * X2 * X2 * X4 * X8 * X2 * X11 * X8⁻¹ * X2 * X4 * X8 * X2 * X11 * X8⁻¹ * X3 * X4 := by decide +kernel

theorem Cac6_eq : Cac6 = Cac5 * X4 * X11 * X8⁻¹ * X3 * X9 * X3 * X4 * X1 * X8 * X1 * X11 * X4⁻¹ * X2 * X4 * X8 * X2 * X3 * X9 * X11 * X9⁻¹ * X9⁻¹ * X8⁻¹ * X4⁻¹ * X1 * X4⁻¹ * X1⁻¹ * X6⁻¹ * X6⁻¹ * X6⁻¹ * X5 * X6 * X2⁻¹ * X6⁻¹ * X1⁻¹ * X9⁻¹ * X2⁻¹ * X10⁻¹ * X9⁻¹ * X4⁻¹ * X2⁻¹ := by decide +kernel

theorem Ca_eq : Ca = Cac6 * X6⁻¹ * X6⁻¹ * X7⁻¹ * X8⁻¹ * X8⁻¹ * X10⁻¹ * X3⁻¹ * X5⁻¹ * X10⁻¹ * X7⁻¹ * X5⁻¹ * X6⁻¹ * X7⁻¹ * X9 * X7⁻¹ * X6⁻¹ * X5⁻¹ := by decide +kernel

theorem Cbc1_eq : Cbc1 = X9 * X3 * X9⁻¹ * X3⁻¹ * X9⁻¹ * X8 * X11⁻¹ * X3⁻¹ * X9⁻¹ * X4⁻¹ * X4⁻¹ * X3⁻¹ * X8 * X11⁻¹ * X3⁻¹ * X9⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X1 * X3 * X11⁻¹ * X10⁻¹ * X12⁻¹ * X1⁻¹ * X2⁻¹ * X4⁻¹ * X6⁻¹ * X5 * X6 * X10⁻¹ * X5⁻¹ * X10 * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ := by decide +kernel

theorem Cbc2_eq : Cbc2 = Cbc1 * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12 * X12 * X6⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X6⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X10⁻¹ * X6⁻¹ * X10⁻¹ * X10⁻¹ * X8⁻¹ * X10⁻¹ * X5 * X10 * X5⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X12⁻¹ * X5⁻¹ * X12⁻¹ * X6⁻¹ * X8 := by decide +kernel

theorem Cb_eq : Cb = Cbc2 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X7⁻¹ * X7⁻¹ * X9⁻¹ * X10⁻¹ * X12⁻¹ * X7⁻¹ * X10⁻¹ * X12⁻¹ * X10⁻¹ * X4 * X2 * X1 * X12 * X10 * X11 * X3⁻¹ * X1⁻¹ * X2 * X4 * X8 * X2 * X9 * X3 * X11 * X8⁻¹ * X3 * X4 * X4 * X9 * X3 * X11 * X8⁻¹ * X9 * X3 * X9 * X3⁻¹ * X9⁻¹ := by decide +kernel

theorem Ccc1_eq : Ccc1 = X8 * X12 * X10 * X11 * X1 * X4 * X8 * X2 * X10 * X4 * X2 * X10 * X4⁻¹ * X11 * X8⁻¹ * X11 * X8⁻¹ * X11 * X8⁻¹ * X2 * X4 * X8 * X2 * X11 * X8⁻¹ * X9 * X8 * X11⁻¹ * X3 * X9 * X3⁻¹ * X9⁻¹ * X5 * X6 * X10⁻¹ * X5⁻¹ * X10 * X12⁻¹ * X12⁻¹ * X6⁻¹ := by decide +kernel

theorem Ccc2_eq : Ccc2 = Ccc1 * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12 * X12 * X6⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X6⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X10⁻¹ * X6⁻¹ * X10⁻¹ * X10⁻¹ * X8⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ := by decide +kernel

theorem Ccc3_eq : Ccc3 = Ccc2 * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X7⁻¹ * X5⁻¹ * X10⁻¹ * X12⁻¹ * X7⁻¹ := by decide +kernel

theorem Ccc4_eq : Ccc4 = Ccc3 * X10⁻¹ * X11⁻¹ * X9⁻¹ * X7⁻¹ * X12⁻¹ * X1 * X4 * X1 * X12 * X4⁻¹ * X12⁻¹ * X9⁻¹ * X3⁻¹ * X8 * X9 * X11⁻¹ * X8 * X11⁻¹ * X8 * X11⁻¹ * X4⁻¹ * X4⁻¹ * X8 * X11⁻¹ * X4 * X10⁻¹ * X2⁻¹ * X4⁻¹ * X10⁻¹ * X2⁻¹ * X8⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X1 * X2⁻¹ * X12⁻¹ * X11⁻¹ * X10⁻¹ := by decide +kernel

theorem Ccc5_eq : Ccc5 = Ccc4 * X4⁻¹ * X11⁻¹ * X2⁻¹ * X12 * X7 * X9 * X11 * X10 * X7 * X12 * X10 * X5 * X7 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X6 * X12 * X12 * X5 * X12 * X12 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 := by decide +kernel

theorem Ccc6_eq : Ccc6 = Ccc5 * X6 * X6 * X6 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X8 * X10 * X10 * X6 * X10 * X9 * X10 * X11 * X8⁻¹ * X6 * X9 * X10 * X11 * X8⁻¹ * X12 * X6 * X12⁻¹ * X12⁻¹ * X10 * X12 * X8⁻¹ * X11⁻¹ := by decide +kernel

theorem Ccc7_eq : Ccc7 = Ccc6 * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X10⁻¹ * X5 * X10 * X6⁻¹ * X5⁻¹ * X9 * X3 * X9⁻¹ * X3⁻¹ * X11 * X8⁻¹ * X9⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X8 * X11⁻¹ * X8 * X11⁻¹ * X8 * X11⁻¹ * X4 * X10⁻¹ * X2⁻¹ * X4⁻¹ * X10⁻¹ := by decide +kernel

theorem Cc_eq : Cc = Ccc7 * X2⁻¹ * X8⁻¹ * X4⁻¹ * X1⁻¹ * X11⁻¹ * X10⁻¹ * X12⁻¹ * X8⁻¹ := by decide +kernel

theorem Cdc1_eq : Cdc1 = X2 * X11 * X9 * X1 * X12 * X10 * X11 * X2 * X11 * X8⁻¹ * X11 * X8⁻¹ * X11 * X8⁻¹ * X2 * X4 * X8 * X2 * X3 * X9 * X3 * X4 * X4 * X11 * X8⁻¹ * X3⁻¹ * X9 * X3 * X11 * X4 * X11 * X10 * X11 * X9 * X12 * X11 * X2 * X10 * X4 * X2 := by decide +kernel

theorem Cdc2_eq : Cdc2 = Cdc1 * X10 * X4⁻¹ * X2 * X4 * X8 * X2 * X2 * X4 * X8 * X2 * X11 * X8⁻¹ * X2 * X4 * X8 * X2 * X11 * X8⁻¹ * X3 * X4 * X4 * X11 * X8⁻¹ * X3 * X9 * X3 * X9 * X3⁻¹ * X9⁻¹ * X12 * X5 * X7 * X10 * X7 * X12 * X10 * X5 * X6 * X7 * X12 := by decide +kernel

theorem Cdc3_eq : Cdc3 = Cdc2 * X12 * X12 * X6 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X6 * X6 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 := by decide +kernel

theorem Cdc4_eq : Cdc4 = Cdc3 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 := by decide +kernel

theorem Cdc5_eq : Cdc5 = Cdc4 * X6 * X6 * X6 * X6⁻¹ * X6⁻¹ * X6⁻¹ * X5 * X6 * X10⁻¹ * X5⁻¹ * X10 * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12 * X12 * X6⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X6⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X10⁻¹ := by decide +kernel

theorem Cdc6_eq : Cdc6 = Cdc5 * X6⁻¹ * X10⁻¹ * X10⁻¹ * X8⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X12⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X6⁻¹ * X12⁻¹ * X9⁻¹ * X7⁻¹ * X10⁻¹ * X12⁻¹ * X7⁻¹ * X5⁻¹ * X10⁻¹ := by decide +kernel

theorem Cdc7_eq : Cdc7 = Cdc6 * X12⁻¹ * X6⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ := by decide +kernel

theorem Cdc8_eq : Cdc8 = Cdc7 * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ := by decide +kernel

theorem Cdc9_eq : Cdc9 = Cdc8 * X10⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X12⁻¹ * X7⁻¹ * X6⁻¹ * X5⁻¹ * X10⁻¹ * X12⁻¹ * X7⁻¹ * X10⁻¹ * X7⁻¹ * X5⁻¹ * X12⁻¹ * X9 * X3 * X9⁻¹ * X3⁻¹ * X9⁻¹ * X3⁻¹ * X8 * X11⁻¹ * X4⁻¹ * X4⁻¹ * X3⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X2⁻¹ * X8⁻¹ := by decide +kernel

theorem Cdc10_eq : Cdc10 = Cdc9 * X4⁻¹ * X2⁻¹ * X4 * X10⁻¹ * X2⁻¹ * X4⁻¹ * X10⁻¹ * X2⁻¹ * X11⁻¹ * X12⁻¹ * X9⁻¹ * X11⁻¹ * X10⁻¹ * X11⁻¹ * X4⁻¹ * X11⁻¹ * X3⁻¹ * X9⁻¹ * X3 * X8 * X11⁻¹ * X4⁻¹ * X4⁻¹ * X3⁻¹ * X9⁻¹ * X3⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X8 * X11⁻¹ * X8 * X11⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X11⁻¹ * X10⁻¹ * X12⁻¹ := by decide +kernel

theorem Cd_eq : Cd = Cdc10 * X1⁻¹ * X9⁻¹ * X11⁻¹ * X2⁻¹ := by decide +kernel

theorem Cec1_eq : Cec1 = X10⁻¹ * X5 * X10 * X5⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X12⁻¹ * X7⁻¹ * X12⁻¹ * X10⁻¹ * X11⁻¹ * X7⁻¹ * X10⁻¹ * X8⁻¹ * X11⁻¹ * X6⁻¹ * X9 * X3 * X9⁻¹ * X3⁻¹ * X9⁻¹ * X3⁻¹ * X1 * X4 := by decide +kernel

theorem Cec2_eq : Cec2 = Cec1 * X1⁻¹ * X4 * X8 * X9 * X11⁻¹ * X4⁻¹ * X4⁻¹ * X3⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X4 * X10⁻¹ * X2⁻¹ * X4⁻¹ * X10⁻¹ * X2⁻¹ * X11⁻¹ * X12⁻¹ * X9⁻¹ * X11⁻¹ * X10⁻¹ * X11⁻¹ * X4⁻¹ * X11⁻¹ * X3⁻¹ * X9⁻¹ := by decide +kernel

theorem Cec3_eq : Cec3 = Cec2 * X8 * X11⁻¹ * X3 * X9 * X8 * X11⁻¹ * X8 * X11⁻¹ * X3⁻¹ * X9⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X8 * X11⁻¹ * X8 * X11⁻¹ * X1 * X12⁻¹ * X1⁻¹ * X10⁻¹ * X12⁻¹ * X8⁻¹ * X12⁻¹ * X2⁻¹ * X6 * X11 * X8 * X10 * X7 * X11 * X10 * X12 * X7 * X12 * X12 * X9 * X10 * X11 := by decide +kernel

theorem Ce_eq : Ce = Cec3 * X8⁻¹ * X9 * X10 * X11 * X8⁻¹ * X12 * X6 * X12 * X12 * X5 * X12 * X12 * X5 * X6 * X5 * X10⁻¹ * X5⁻¹ * X10 := by decide +kernel

theorem Cfc1_eq : Cfc1 = X11 * X8 * X7 * X10 * X11 * X9 * X7 * X10 * X7 * X12 * X12 * X9 * X10 * X11 * X8⁻¹ * X9 * X10 * X11 * X8⁻¹ * X12 * X5 * X6 * X12 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X6 * X10 := by decide +kernel

theorem Cfc2_eq : Cfc2 = Cfc1 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X6 * X6 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X6 * X6 * X6 * X4 * X12 * X10 * X12 * X2 * X1⁻¹ := by decide +kernel

theorem Cfc3_eq : Cfc3 = Cfc2 * X2 * X4 * X8 * X2 * X9 * X3 * X4 * X4 * X9 * X3 * X11 * X8⁻¹ * X4 * X4 * X4 * X1 * X8 * X1 * X11 * X4⁻¹ * X2 * X4 * X8 * X2 * X3 * X9 * X11 * X9⁻¹ * X9⁻¹ * X8⁻¹ * X4⁻¹ * X1 * X4⁻¹ * X1⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ := by decide +kernel

theorem Cfc4_eq : Cfc4 = Cfc3 * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 := by decide +kernel

theorem Cfc5_eq : Cfc5 = Cfc4 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X5 * X12⁻¹ * X6⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X8 * X10⁻¹ * X9⁻¹ := by decide +kernel

theorem Cfc6_eq : Cfc6 = Cfc5 * X11⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 := by decide +kernel

theorem Cfc7_eq : Cfc7 = Cfc6 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ := by decide +kernel

theorem Cfc8_eq : Cfc8 = Cfc7 * X12⁻¹ * X12⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X5⁻¹ * X6⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X6⁻¹ * X12⁻¹ * X7⁻¹ * X10⁻¹ * X7⁻¹ * X8⁻¹ * X10⁻¹ * X12⁻¹ * X1 * X4 * X1⁻¹ * X4 * X8 * X9 * X9 * X11⁻¹ * X9⁻¹ * X3⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X4 * X11⁻¹ * X1⁻¹ * X8⁻¹ * X1⁻¹ * X4⁻¹ := by decide +kernel

theorem Cfc9_eq : Cfc9 = Cfc8 * X4⁻¹ * X4⁻¹ * X8 * X11⁻¹ * X3⁻¹ * X9⁻¹ * X4⁻¹ * X4⁻¹ * X3⁻¹ * X9⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X1 * X2⁻¹ * X12⁻¹ * X10⁻¹ * X12⁻¹ * X4⁻¹ * X6⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X6⁻¹ := by decide +kernel

theorem Cfc10_eq : Cfc10 = Cfc9 * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X8 := by decide +kernel

theorem Cf_eq : Cf = Cfc10 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X12⁻¹ * X7⁻¹ * X10⁻¹ * X7⁻¹ * X9⁻¹ * X11⁻¹ * X10⁻¹ * X7⁻¹ * X8⁻¹ * X11⁻¹ := by decide +kernel

theorem Cgc1_eq : Cgc1 = X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X6⁻¹ * X6⁻¹ * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ := by decide +kernel

theorem Cgc2_eq : Cgc2 = Cgc1 * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12⁻¹ * X5 * X12⁻¹ * X5⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X9⁻¹ * X7⁻¹ * X5⁻¹ * X10⁻¹ * X7⁻¹ * X12⁻¹ * X10⁻¹ * X7⁻¹ * X9 * X3 * X9⁻¹ * X3⁻¹ * X1 * X4 * X1 * X12 * X4⁻¹ * X12⁻¹ * X11 := by decide +kernel

theorem Cgc3_eq : Cgc3 = Cgc2 * X8⁻¹ * X4⁻¹ * X4⁻¹ * X8 * X11⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X8 * X11⁻¹ * X8 * X11⁻¹ * X8 * X11⁻¹ * X4 * X10⁻¹ * X2⁻¹ * X4⁻¹ * X10⁻¹ * X2⁻¹ * X8⁻¹ * X10⁻¹ * X2⁻¹ * X10⁻¹ * X9⁻¹ * X1⁻¹ * X10⁻¹ * X11⁻¹ * X8 * X11⁻¹ * X3⁻¹ * X8 * X11⁻¹ * X4⁻¹ * X4⁻¹ * X3⁻¹ * X9⁻¹ * X2⁻¹ * X8⁻¹ := by decide +kernel

theorem Cgc4_eq : Cgc4 = Cgc3 * X4⁻¹ * X2⁻¹ * X4 * X10⁻¹ * X2⁻¹ * X4⁻¹ * X10⁻¹ * X2⁻¹ * X8⁻¹ * X2⁻¹ * X11⁻¹ * X9⁻¹ * X10⁻¹ * X11⁻¹ * X9⁻¹ * X1⁻¹ * X7 * X10 * X12 * X7 * X10 * X5 * X7 * X9 * X12 * X9 * X10 * X11 * X8⁻¹ * X5 * X6 * X12 * X5 * X12 * X5⁻¹ * X12 * X10 * X12 * X8⁻¹ * X11⁻¹ := by decide +kernel

theorem Cgc5_eq : Cgc5 = Cgc4 * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X6 * X6 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 * X6 * X12 * X12 * X10 * X12 * X8⁻¹ * X11⁻¹ * X12 * X9 * X10 * X11 * X8⁻¹ * X12 * X12 * X5 := by decide +kernel

theorem Cg_eq : Cg = Cgc5 * X6 * X12 * X12 * X6 * X6 := by decide +kernel

theorem Chc1_eq : Chc1 = X8 * X2 * X1 * X6 * X10 * X1⁻¹ * X7 * X10 * X5 * X3 * X10 * X8 * X8 * X7 * X6 * X2 * X4 * X9 * X10 * X2 * X9 * X1 * X6 * X2 * X2 * X4 * X9 * X10 * X2 * X9 * X1 * X6 * X2 * X2 * X4 * X9 * X10 * X2 * X9 * X1 := by decide +kernel

theorem Chc2_eq : Chc2 = Chc1 * X6 * X2 * X6 * X2 * X4 * X9 * X10 * X2 * X9 * X1 * X6 * X2 * X5 * X6 * X9 * X3 * X9⁻¹ * X3⁻¹ * X1 * X4 * X1 * X12 * X4⁻¹ * X12⁻¹ * X9⁻¹ * X3⁻¹ * X4 * X4 * X8 * X11⁻¹ * X8 * X11⁻¹ * X3⁻¹ * X2⁻¹ * X8⁻¹ * X4⁻¹ * X2⁻¹ * X8 * X11⁻¹ * X3⁻¹ := by decide +kernel

theorem Chc3_eq : Chc3 = Chc2 * X1 * X11⁻¹ * X9⁻¹ * X10⁻¹ * X12⁻¹ * X10⁻¹ * X1⁻¹ * X2⁻¹ * X6⁻¹ * X5 * X6 * X10⁻¹ * X5⁻¹ * X10 * X12⁻¹ * X12⁻¹ * X6⁻¹ * X5⁻¹ * X12⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X11 * X8 * X12⁻¹ * X10⁻¹ * X12 * X12 * X6⁻¹ * X12⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X6⁻¹ * X8 * X11⁻¹ := by decide +kernel

theorem Chc4_eq : Chc4 = Chc3 * X10⁻¹ * X9⁻¹ * X10⁻¹ * X6⁻¹ * X10⁻¹ * X10⁻¹ * X8⁻¹ * X5 * X6 * X10⁻¹ * X5⁻¹ * X10 * X12⁻¹ * X12⁻¹ * X12⁻¹ * X5⁻¹ * X8 * X11⁻¹ * X10⁻¹ * X9⁻¹ * X12⁻¹ * X7⁻¹ * X10⁻¹ * X7⁻¹ * X11⁻¹ * X10⁻¹ * X6⁻¹ * X10⁻¹ * X2 * X1 * X10 * X12 * X10 * X9 * X11 * X1⁻¹ * X3 * X11 * X8⁻¹ * X2 := by decide +kernel

theorem Chc5_eq : Chc5 = Chc4 * X4 * X8 * X2 * X3 * X11 * X8⁻¹ * X11 * X8⁻¹ * X4⁻¹ * X4⁻¹ * X3 * X9 * X12 * X4 * X12⁻¹ * X1⁻¹ * X4⁻¹ * X1⁻¹ * X3 * X9 * X3⁻¹ * X9⁻¹ * X6⁻¹ * X5⁻¹ * X2⁻¹ * X6⁻¹ * X1⁻¹ * X9⁻¹ * X2⁻¹ * X10⁻¹ * X9⁻¹ * X4⁻¹ * X2⁻¹ * X6⁻¹ * X2⁻¹ * X6⁻¹ * X1⁻¹ * X9⁻¹ * X2⁻¹ * X10⁻¹ := by decide +kernel

theorem Ch_eq : Ch = Chc5 * X9⁻¹ * X4⁻¹ * X2⁻¹ * X2⁻¹ * X6⁻¹ * X1⁻¹ * X9⁻¹ * X2⁻¹ * X10⁻¹ * X9⁻¹ * X4⁻¹ * X2⁻¹ * X2⁻¹ * X6⁻¹ * X1⁻¹ * X9⁻¹ * X2⁻¹ * X10⁻¹ * X9⁻¹ * X4⁻¹ * X2⁻¹ * X6⁻¹ * X7⁻¹ * X8⁻¹ * X8⁻¹ * X10⁻¹ * X3⁻¹ * X5⁻¹ * X10⁻¹ * X7⁻¹ * X1 * X10⁻¹ * X6⁻¹ * X1⁻¹ * X2⁻¹ * X8⁻¹ := by decide +kernel

theorem Cac1_Sp : Cac1 ∈ SpU := by
  rw [Cac1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X5_Sp) (X6_Sp)) (X7_Sp)) (inv_mem X9_Sp)) (X7_Sp)) (X6_Sp)) (X5_Sp)) (X7_Sp)) (X10_Sp)) (X5_Sp)) (X3_Sp)) (X10_Sp)) (X8_Sp)) (X8_Sp)) (X7_Sp)) (X6_Sp)) (X6_Sp)) (X2_Sp)) (X4_Sp)) (X9_Sp)) (X10_Sp)) (X2_Sp)) (X9_Sp)) (X1_Sp)) (X6_Sp)) (X2_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (X6_Sp)) (X6_Sp)) (X6_Sp)) (X1_Sp)) (X4_Sp)) (inv_mem X1_Sp)) (X4_Sp)) (X8_Sp)) (X9_Sp)) (X9_Sp)) (inv_mem X11_Sp)) (inv_mem X9_Sp)

theorem Cac2_Sp : Cac2 ∈ SpU := by
  rw [Cac2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cac1_Sp) (inv_mem X3_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X4_Sp)) (inv_mem X11_Sp)) (inv_mem X1_Sp)) (inv_mem X8_Sp)) (inv_mem X1_Sp)) (inv_mem X4_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (inv_mem X3_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X10_Sp)

theorem Cac3_Sp : Cac3 ∈ SpU := by
  rw [Cac3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cac2_Sp) (inv_mem X2_Sp)) (inv_mem X11_Sp)) (inv_mem X12_Sp)) (inv_mem X9_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X3_Sp)) (X1_Sp)) (X3_Sp)) (inv_mem X4_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X1_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X10_Sp)) (X5_Sp)) (X10_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)

theorem Cac4_Sp : Cac4 ∈ SpU := by
  rw [Cac4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cac3_Sp) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (inv_mem X6_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X7_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (inv_mem X6_Sp)) (inv_mem X7_Sp)) (X1_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (X12_Sp)) (X4_Sp)) (inv_mem X3_Sp)) (inv_mem X1_Sp)) (X3_Sp)) (X8_Sp)) (X2_Sp)) (X10_Sp)) (X4_Sp)

theorem Cac5_Sp : Cac5 ∈ SpU := by
  rw [Cac5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cac4_Sp) (X2_Sp)) (X10_Sp)) (inv_mem X4_Sp)) (X9_Sp)) (X3_Sp)) (X9_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X11_Sp)) (X4_Sp)) (X11_Sp)) (X10_Sp)) (X11_Sp)) (X9_Sp)) (X12_Sp)) (X11_Sp)) (X2_Sp)) (X10_Sp)) (X4_Sp)) (X2_Sp)) (X10_Sp)) (inv_mem X4_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X3_Sp)) (X4_Sp)

theorem Cac6_Sp : Cac6 ∈ SpU := by
  rw [Cac6_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cac5_Sp) (X4_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X3_Sp)) (X9_Sp)) (X3_Sp)) (X4_Sp)) (X1_Sp)) (X8_Sp)) (X1_Sp)) (X11_Sp)) (inv_mem X4_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X3_Sp)) (X9_Sp)) (X11_Sp)) (inv_mem X9_Sp)) (inv_mem X9_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (X1_Sp)) (inv_mem X4_Sp)) (inv_mem X1_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (X5_Sp)) (X6_Sp)) (inv_mem X2_Sp)) (inv_mem X6_Sp)) (inv_mem X1_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)

theorem Ca_Sp : Ca ∈ SpU := by
  rw [Ca_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cac6_Sp) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X7_Sp)) (inv_mem X8_Sp)) (inv_mem X8_Sp)) (inv_mem X10_Sp)) (inv_mem X3_Sp)) (inv_mem X5_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (inv_mem X5_Sp)) (inv_mem X6_Sp)) (inv_mem X7_Sp)) (X9_Sp)) (inv_mem X7_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)

theorem Cbc1_Sp : Cbc1 ∈ SpU := by
  rw [Cbc1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X9_Sp) (X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (inv_mem X3_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X1_Sp)) (X3_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X1_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X6_Sp)) (X5_Sp)) (X6_Sp)) (inv_mem X10_Sp)) (inv_mem X5_Sp)) (X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)

theorem Cbc2_Sp : Cbc2 ∈ SpU := by
  rw [Cbc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cbc1_Sp) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (X12_Sp)) (X12_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X6_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X10_Sp)) (inv_mem X10_Sp)) (inv_mem X8_Sp)) (inv_mem X10_Sp)) (X5_Sp)) (X10_Sp)) (inv_mem X5_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (X8_Sp)

theorem Cb_Sp : Cb ∈ SpU := by
  rw [Cb_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cbc2_Sp) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X7_Sp)) (inv_mem X7_Sp)) (inv_mem X9_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (X4_Sp)) (X2_Sp)) (X1_Sp)) (X12_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X3_Sp)) (inv_mem X1_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X9_Sp)) (X3_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X3_Sp)) (X4_Sp)) (X4_Sp)) (X9_Sp)) (X3_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X9_Sp)) (X3_Sp)) (X9_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)

theorem Ccc1_Sp : Ccc1 ∈ SpU := by
  rw [Ccc1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X8_Sp) (X12_Sp)) (X10_Sp)) (X11_Sp)) (X1_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X10_Sp)) (X4_Sp)) (X2_Sp)) (X10_Sp)) (inv_mem X4_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X9_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X3_Sp)) (X9_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (X5_Sp)) (X6_Sp)) (inv_mem X10_Sp)) (inv_mem X5_Sp)) (X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)

theorem Ccc2_Sp : Ccc2 ∈ SpU := by
  rw [Ccc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ccc1_Sp) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (X12_Sp)) (X12_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X6_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X10_Sp)) (inv_mem X10_Sp)) (inv_mem X8_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)

theorem Ccc3_Sp : Ccc3 ∈ SpU := by
  rw [Ccc3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ccc2_Sp) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X7_Sp)) (inv_mem X5_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)

theorem Ccc4_Sp : Ccc4 ∈ SpU := by
  rw [Ccc4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ccc3_Sp) (inv_mem X10_Sp)) (inv_mem X11_Sp)) (inv_mem X9_Sp)) (inv_mem X7_Sp)) (inv_mem X12_Sp)) (X1_Sp)) (X4_Sp)) (X1_Sp)) (X12_Sp)) (inv_mem X4_Sp)) (inv_mem X12_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (X8_Sp)) (X9_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X1_Sp)) (inv_mem X2_Sp)) (inv_mem X12_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)

theorem Ccc5_Sp : Ccc5 ∈ SpU := by
  rw [Ccc5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ccc4_Sp) (inv_mem X4_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (X12_Sp)) (X7_Sp)) (X9_Sp)) (X11_Sp)) (X10_Sp)) (X7_Sp)) (X12_Sp)) (X10_Sp)) (X5_Sp)) (X7_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X12_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)

theorem Ccc6_Sp : Ccc6 ∈ SpU := by
  rw [Ccc6_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ccc5_Sp) (X6_Sp)) (X6_Sp)) (X6_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X8_Sp)) (X10_Sp)) (X10_Sp)) (X6_Sp)) (X10_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X6_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)

theorem Ccc7_Sp : Ccc7 ∈ SpU := by
  rw [Ccc7_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ccc6_Sp) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (inv_mem X10_Sp)) (X5_Sp)) (X10_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (X9_Sp)) (X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (inv_mem X9_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X10_Sp)

theorem Cc_Sp : Cc ∈ SpU := by
  rw [Cc_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ccc7_Sp) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X1_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X8_Sp)

theorem Cdc1_Sp : Cdc1 ∈ SpU := by
  rw [Cdc1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2_Sp) (X11_Sp)) (X9_Sp)) (X1_Sp)) (X12_Sp)) (X10_Sp)) (X11_Sp)) (X2_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X3_Sp)) (X9_Sp)) (X3_Sp)) (X4_Sp)) (X4_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (inv_mem X3_Sp)) (X9_Sp)) (X3_Sp)) (X11_Sp)) (X4_Sp)) (X11_Sp)) (X10_Sp)) (X11_Sp)) (X9_Sp)) (X12_Sp)) (X11_Sp)) (X2_Sp)) (X10_Sp)) (X4_Sp)) (X2_Sp)

theorem Cdc2_Sp : Cdc2 ∈ SpU := by
  rw [Cdc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc1_Sp) (X10_Sp)) (inv_mem X4_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X3_Sp)) (X4_Sp)) (X4_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X3_Sp)) (X9_Sp)) (X3_Sp)) (X9_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (X12_Sp)) (X5_Sp)) (X7_Sp)) (X10_Sp)) (X7_Sp)) (X12_Sp)) (X10_Sp)) (X5_Sp)) (X6_Sp)) (X7_Sp)) (X12_Sp)

theorem Cdc3_Sp : Cdc3 ∈ SpU := by
  rw [Cdc3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc2_Sp) (X12_Sp)) (X12_Sp)) (X6_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X6_Sp)) (X6_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)

theorem Cdc4_Sp : Cdc4 ∈ SpU := by
  rw [Cdc4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc3_Sp) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)

theorem Cdc5_Sp : Cdc5 ∈ SpU := by
  rw [Cdc5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc4_Sp) (X6_Sp)) (X6_Sp)) (X6_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (X5_Sp)) (X6_Sp)) (inv_mem X10_Sp)) (inv_mem X5_Sp)) (X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (X12_Sp)) (X12_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X6_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X10_Sp)

theorem Cdc6_Sp : Cdc6 ∈ SpU := by
  rw [Cdc6_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc5_Sp) (inv_mem X6_Sp)) (inv_mem X10_Sp)) (inv_mem X10_Sp)) (inv_mem X8_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X9_Sp)) (inv_mem X7_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)) (inv_mem X5_Sp)) (inv_mem X10_Sp)

theorem Cdc7_Sp : Cdc7 ∈ SpU := by
  rw [Cdc7_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc6_Sp) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)

theorem Cdc8_Sp : Cdc8 ∈ SpU := by
  rw [Cdc8_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc7_Sp) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)

theorem Cdc9_Sp : Cdc9 ∈ SpU := by
  rw [Cdc9_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc8_Sp) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (X9_Sp)) (X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (inv_mem X3_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)

theorem Cdc10_Sp : Cdc10 ∈ SpU := by
  rw [Cdc10_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cdc9_Sp) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X11_Sp)) (inv_mem X12_Sp)) (inv_mem X9_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (X3_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)

theorem Cd_Sp : Cd ∈ SpU := by
  rw [Cd_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (Cdc10_Sp) (inv_mem X1_Sp)) (inv_mem X9_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)

theorem Cec1_Sp : Cec1 ∈ SpU := by
  rw [Cec1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X10_Sp) (X5_Sp)) (X10_Sp)) (inv_mem X5_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X11_Sp)) (inv_mem X7_Sp)) (inv_mem X10_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (inv_mem X6_Sp)) (X9_Sp)) (X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (X1_Sp)) (X4_Sp)

theorem Cec2_Sp : Cec2 ∈ SpU := by
  rw [Cec2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cec1_Sp) (inv_mem X1_Sp)) (X4_Sp)) (X8_Sp)) (X9_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (inv_mem X3_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X11_Sp)) (inv_mem X12_Sp)) (inv_mem X9_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)

theorem Cec3_Sp : Cec3 ∈ SpU := by
  rw [Cec3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cec2_Sp) (X8_Sp)) (inv_mem X11_Sp)) (X3_Sp)) (X9_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X1_Sp)) (inv_mem X12_Sp)) (inv_mem X1_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X8_Sp)) (inv_mem X12_Sp)) (inv_mem X2_Sp)) (X6_Sp)) (X11_Sp)) (X8_Sp)) (X10_Sp)) (X7_Sp)) (X11_Sp)) (X10_Sp)) (X12_Sp)) (X7_Sp)) (X12_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)

theorem Ce_Sp : Ce ∈ SpU := by
  rw [Ce_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cec3_Sp) (inv_mem X8_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X5_Sp)) (inv_mem X10_Sp)) (inv_mem X5_Sp)) (X10_Sp)

theorem Cfc1_Sp : Cfc1 ∈ SpU := by
  rw [Cfc1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X11_Sp) (X8_Sp)) (X7_Sp)) (X10_Sp)) (X11_Sp)) (X9_Sp)) (X7_Sp)) (X10_Sp)) (X7_Sp)) (X12_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X6_Sp)) (X10_Sp)

theorem Cfc2_Sp : Cfc2 ∈ SpU := by
  rw [Cfc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc1_Sp) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X6_Sp)) (X6_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X6_Sp)) (X6_Sp)) (X6_Sp)) (X4_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (X2_Sp)) (inv_mem X1_Sp)

theorem Cfc3_Sp : Cfc3 ∈ SpU := by
  rw [Cfc3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc2_Sp) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X9_Sp)) (X3_Sp)) (X4_Sp)) (X4_Sp)) (X9_Sp)) (X3_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X4_Sp)) (X4_Sp)) (X4_Sp)) (X1_Sp)) (X8_Sp)) (X1_Sp)) (X11_Sp)) (inv_mem X4_Sp)) (X2_Sp)) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X3_Sp)) (X9_Sp)) (X11_Sp)) (inv_mem X9_Sp)) (inv_mem X9_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (X1_Sp)) (inv_mem X4_Sp)) (inv_mem X1_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)

theorem Cfc4_Sp : Cfc4 ∈ SpU := by
  rw [Cfc4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc3_Sp) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)

theorem Cfc5_Sp : Cfc5 ∈ SpU := by
  rw [Cfc5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc4_Sp) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (X5_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)

theorem Cfc6_Sp : Cfc6 ∈ SpU := by
  rw [Cfc6_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc5_Sp) (inv_mem X11_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)

theorem Cfc7_Sp : Cfc7 ∈ SpU := by
  rw [Cfc7_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc6_Sp) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)

theorem Cfc8_Sp : Cfc8 ∈ SpU := by
  rw [Cfc8_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc7_Sp) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (inv_mem X6_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (inv_mem X8_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (X1_Sp)) (X4_Sp)) (inv_mem X1_Sp)) (X4_Sp)) (X8_Sp)) (X9_Sp)) (X9_Sp)) (inv_mem X11_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X4_Sp)) (inv_mem X11_Sp)) (inv_mem X1_Sp)) (inv_mem X8_Sp)) (inv_mem X1_Sp)) (inv_mem X4_Sp)

theorem Cfc9_Sp : Cfc9 ∈ SpU := by
  rw [Cfc9_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc8_Sp) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X1_Sp)) (inv_mem X2_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X4_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)

theorem Cfc10_Sp : Cfc10 ∈ SpU := by
  rw [Cfc10_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc9_Sp) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (X8_Sp)

theorem Cf_Sp : Cf ∈ SpU := by
  rw [Cf_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cfc10_Sp) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (inv_mem X9_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)

theorem Cgc1_Sp : Cgc1 ∈ SpU := by
  rw [Cgc1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X6_Sp) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)

theorem Cgc2_Sp : Cgc2 ∈ SpU := by
  rw [Cgc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cgc1_Sp) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (X5_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (inv_mem X9_Sp)) (inv_mem X7_Sp)) (inv_mem X5_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (X9_Sp)) (X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (X1_Sp)) (X4_Sp)) (X1_Sp)) (X12_Sp)) (inv_mem X4_Sp)) (inv_mem X12_Sp)) (X11_Sp)

theorem Cgc3_Sp : Cgc3 ∈ SpU := by
  rw [Cgc3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cgc2_Sp) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X1_Sp)) (inv_mem X10_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)

theorem Cgc4_Sp : Cgc4 ∈ SpU := by
  rw [Cgc4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cgc3_Sp) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X4_Sp)) (inv_mem X10_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X2_Sp)) (inv_mem X11_Sp)) (inv_mem X9_Sp)) (inv_mem X10_Sp)) (inv_mem X11_Sp)) (inv_mem X9_Sp)) (inv_mem X1_Sp)) (X7_Sp)) (X10_Sp)) (X12_Sp)) (X7_Sp)) (X10_Sp)) (X5_Sp)) (X7_Sp)) (X9_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X5_Sp)) (X12_Sp)) (inv_mem X5_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)

theorem Cgc5_Sp : Cgc5 ∈ SpU := by
  rw [Cgc5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cgc4_Sp) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X6_Sp)) (X6_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X10_Sp)) (X12_Sp)) (inv_mem X8_Sp)) (inv_mem X11_Sp)) (X12_Sp)) (X9_Sp)) (X10_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X12_Sp)) (X12_Sp)) (X5_Sp)

theorem Cg_Sp : Cg ∈ SpU := by
  rw [Cg_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cgc5_Sp) (X6_Sp)) (X12_Sp)) (X12_Sp)) (X6_Sp)) (X6_Sp)

theorem Chc1_Sp : Chc1 ∈ SpU := by
  rw [Chc1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X8_Sp) (X2_Sp)) (X1_Sp)) (X6_Sp)) (X10_Sp)) (inv_mem X1_Sp)) (X7_Sp)) (X10_Sp)) (X5_Sp)) (X3_Sp)) (X10_Sp)) (X8_Sp)) (X8_Sp)) (X7_Sp)) (X6_Sp)) (X2_Sp)) (X4_Sp)) (X9_Sp)) (X10_Sp)) (X2_Sp)) (X9_Sp)) (X1_Sp)) (X6_Sp)) (X2_Sp)) (X2_Sp)) (X4_Sp)) (X9_Sp)) (X10_Sp)) (X2_Sp)) (X9_Sp)) (X1_Sp)) (X6_Sp)) (X2_Sp)) (X2_Sp)) (X4_Sp)) (X9_Sp)) (X10_Sp)) (X2_Sp)) (X9_Sp)) (X1_Sp)

theorem Chc2_Sp : Chc2 ∈ SpU := by
  rw [Chc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Chc1_Sp) (X6_Sp)) (X2_Sp)) (X6_Sp)) (X2_Sp)) (X4_Sp)) (X9_Sp)) (X10_Sp)) (X2_Sp)) (X9_Sp)) (X1_Sp)) (X6_Sp)) (X2_Sp)) (X5_Sp)) (X6_Sp)) (X9_Sp)) (X3_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (X1_Sp)) (X4_Sp)) (X1_Sp)) (X12_Sp)) (inv_mem X4_Sp)) (inv_mem X12_Sp)) (inv_mem X9_Sp)) (inv_mem X3_Sp)) (X4_Sp)) (X4_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X3_Sp)

theorem Chc3_Sp : Chc3 ∈ SpU := by
  rw [Chc3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Chc2_Sp) (X1_Sp)) (inv_mem X11_Sp)) (inv_mem X9_Sp)) (inv_mem X10_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (inv_mem X1_Sp)) (inv_mem X2_Sp)) (inv_mem X6_Sp)) (X5_Sp)) (X6_Sp)) (inv_mem X10_Sp)) (inv_mem X5_Sp)) (X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (X11_Sp)) (X8_Sp)) (inv_mem X12_Sp)) (inv_mem X10_Sp)) (X12_Sp)) (X12_Sp)) (inv_mem X6_Sp)) (inv_mem X12_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X6_Sp)) (X8_Sp)) (inv_mem X11_Sp)

theorem Chc4_Sp : Chc4 ∈ SpU := by
  rw [Chc4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Chc3_Sp) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X10_Sp)) (inv_mem X10_Sp)) (inv_mem X8_Sp)) (X5_Sp)) (X6_Sp)) (inv_mem X10_Sp)) (inv_mem X5_Sp)) (X10_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X12_Sp)) (inv_mem X5_Sp)) (X8_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X12_Sp)) (inv_mem X7_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (inv_mem X11_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X10_Sp)) (X2_Sp)) (X1_Sp)) (X10_Sp)) (X12_Sp)) (X10_Sp)) (X9_Sp)) (X11_Sp)) (inv_mem X1_Sp)) (X3_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X2_Sp)

theorem Chc5_Sp : Chc5 ∈ SpU := by
  rw [Chc5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Chc4_Sp) (X4_Sp)) (X8_Sp)) (X2_Sp)) (X3_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (X11_Sp)) (inv_mem X8_Sp)) (inv_mem X4_Sp)) (inv_mem X4_Sp)) (X3_Sp)) (X9_Sp)) (X12_Sp)) (X4_Sp)) (inv_mem X12_Sp)) (inv_mem X1_Sp)) (inv_mem X4_Sp)) (inv_mem X1_Sp)) (X3_Sp)) (X9_Sp)) (inv_mem X3_Sp)) (inv_mem X9_Sp)) (inv_mem X6_Sp)) (inv_mem X5_Sp)) (inv_mem X2_Sp)) (inv_mem X6_Sp)) (inv_mem X1_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (inv_mem X6_Sp)) (inv_mem X2_Sp)) (inv_mem X6_Sp)) (inv_mem X1_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X10_Sp)

theorem Ch_Sp : Ch ∈ SpU := by
  rw [Ch_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Chc5_Sp) (inv_mem X9_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (inv_mem X2_Sp)) (inv_mem X6_Sp)) (inv_mem X1_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (inv_mem X2_Sp)) (inv_mem X6_Sp)) (inv_mem X1_Sp)) (inv_mem X9_Sp)) (inv_mem X2_Sp)) (inv_mem X10_Sp)) (inv_mem X9_Sp)) (inv_mem X4_Sp)) (inv_mem X2_Sp)) (inv_mem X6_Sp)) (inv_mem X7_Sp)) (inv_mem X8_Sp)) (inv_mem X8_Sp)) (inv_mem X10_Sp)) (inv_mem X3_Sp)) (inv_mem X5_Sp)) (inv_mem X10_Sp)) (inv_mem X7_Sp)) (X1_Sp)) (inv_mem X10_Sp)) (inv_mem X6_Sp)) (inv_mem X1_Sp)) (inv_mem X2_Sp)) (inv_mem X8_Sp)

end CDCompact.Co124
