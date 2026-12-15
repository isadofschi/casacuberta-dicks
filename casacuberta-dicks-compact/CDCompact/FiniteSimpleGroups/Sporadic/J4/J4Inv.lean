/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Base

/-!
# `J₄` in dimension `112`: the members are proper

Part 4 of `J4/J4Four.lean`: an invariant of each member, checked on its generators, which `a` or
`b` violates: `KU1` fixes the vector `vb` (`Pvb`, `S_b = Stab(vb)`); `KU2` centralizes the sextet
involution `Z`; `KU3` normalizes `V = Z(O₂(G₃))` (order `8`; `a V1 a⁻¹` does not commute with
`V1`, while `V` is abelian); `KU4` fixes the vector `u4` (`Pu4`).
-/

namespace CDCompact.J4112

open TauCeti TauCeti.Sporadic

/-- The single-row matrix of the fixed vector `vb`. -/
def Pvb : BitMatrix 112 := BitMatrix.ofNat 112 0x9c09e5fe4bfed644b4d37d9d5051

/-- The single-row matrix of the fixed vector `u4`. -/
def Pu4 : BitMatrix 112 := BitMatrix.ofNat 112 0xacb9830068fa148ce21aae3afb99

/-- A basis element `V1` of `V = Z(O₂(G₃))` (order `8`). -/
@[irreducible] def V1 : U :=
  ⟨BitMatrix.ofNat 112 0xb777d826bc9a33c37ceb297b659b3c545e980ce6c6f395dbc3966816d56b476130da473a4d706f88a65d59f68ad4672da5fa41fcaaba5b61fff27742354f1b8ac59d3f717d8b9dca1efb38b2c2ca5a7c28acb64346c7d127a0b7a1f31389e9cdfdfe3c0fd0bf8f1c3ff4208489fec9c1c3acd9e5dd2699ba601763efcc46ede032c6cc1c485094ab6d33cb0b5ff37c05468e89a44331816131ce9c6a0ab59817b4820088614bf7c38b7a4677bad28a9f8f64febb25341676c05fd50e09b5d25ff936ced364a4cf277f5679693d0e28352baa9c27144ebe3118cead90346d8d8c5f8ad7d6c63980ff8fb4f5085f9d11d363032f6ed6fcaac6a2b4bce25c84dee46c601f6f2b1345df8f0bcb7cc9cb34944a13e00eebac796e390ff07e70d9b20426299551374c4e71483f5373db4f6cf31af3ac37893c8ef7eac7e699e79dd50931074c101afed625657df2ef50e90fa4070d10aca498839e5477321c9d98456e8ae29c239d37a9c587e5053e05f8e5af46e4a0665c00077280a683fffd11dd2bfd8c15dd0db5d8d2ee39606f832b4e570b6964a2f7d5dd3f1967f28ae8d896ebd8d3dfb445a78ad185993e490346b942f31ad3d2ee98b0ffa898bf362bdc09e8c0c9058ffa2fdcaca8bf4433f49d315f37599f7181e6fed2939126bc9d20181fb26450e98bb59da0e77398af7098a7e3bb4a43a05098fd387f05e6187bab14cc7db1c4e109b987e9665592bfefd765ae16176956cfd81341f518256776fd1f70f67152200491bef33047ca79fd8178cd8f706f52621b6167d29eb99df3584242ddc6ed8d7ca918f5406659a6006624a645b8f28d3dd4d8e87aa6fb4a79e4eb22996db108d0c764267bc32b4e179a70320aaa7443a5eed998e654e5a8156c670fd180db6f7038b86bc91890667e21b8fab85b6aa9df749abf3d3df211fe7f923a448a1732ec206a37f39c0826eccea9fd3cf936593cf777f9eb2361d52ee4b6e09aa46db2528e41de160d3ed010822a5e994cc38a69023bf484abb6189fb063973c1a3585824f862c72f255312d7502542e1c889a0d57741f2ba52799f7f87e61e44f4e6e2e3756031f653552478672ad154af66e99508061f68e7be6a983d09f1bf8278a26a5fc7fde491e575567fa55a5d0ae356e8c47ddf9b77d0bb494c190f4f44de7cae032a09084e59c374c2170f8b27730588bce00fb22fbc146ac2ecda81ddfd95e6d4d9f7fc2265f05af3ae6834e5b331b109a216921be3d55325252f3cde05c26572ac4419018336afca210c647e8b79f480f1c3a431adbc317369f09c6e68ada67caecced63989ad2afdadd517b9bed3f6cf00caf4c9986f9abb24a7ec32a350631e1cacf53a565bdef81305c65ec7579ac05fc725e44dff30a3bec6301f1ffb3ab3b510080c99b237b5708cb05adba3c871c7d394530c46d412b5428da17ecbe93169d9191298435cb34fd0ff71e1c1e78bd9388c3ea1d9729d44616a5ac53462d7a8db7c8c911d1541ca9f0a1245f9be16ddb2019f976651af25ca296060d9314acc0ca2c3cf763f33f10240110c69436d52d32f9d7497283ef98ce10f768c275aefc6cd1f5b26d6be3e466d4bb1c4a207d0457c84dc5f9d5dda2e603ea703e0d9a68f3f2a2a7837eedc1c485f6073b2212fda8d91a5b9c8e1c4c54684ac64978b20b681d8fd98cc7c5eb5183b6b370a7707a0ba2a340debc12e2554e4f9247b51e5c1926ea2952e3b4c50de971327d05e50fcf5ce15736686b29f0fb101af2280cff5aa5df58dac60c2c50d37c73d354800cf177330981891acba34c0abedece86ed381abbcb7d502b1eaae9310422424352652b5e02f5a6195aa6337a6b219eed7315a7fb4d88b96fda3d27d4e6711f528298d9b31042d9c6e3ac30cb1d2731153a3d3140b22a5dbd82cac558dca991f1f9ddaf7a37d1e82d359f271439c8357b6843b4c01cb91e3a7e84a912c6bc4ef4f59f2d408bd870d0985cb2bde57bdacdd18944d177779e4789c0edc07b8fa3c3ff4bc9c4cb59ad7aef18259673bf61c1b775a4d8b3e7a3bd2406001a5463d76aa53988e66ec5d8bf90b307b654769bb7df8dd15d7ead09dce0fb3236fb12f2328d800691bfdd1861c3b7500ab1fb640ffa7a1273d8cec1e806dad926ce8ecd0c950886cb6e6b233fe0314af1fff26a376894d0784bfd99937f611092ce55d8e12e8fb98506e00ead0,
    BitMatrix.ofNat 112 0xb777d826bc9a33c37ceb297b659b3c545e980ce6c6f395dbc3966816d56b476130da473a4d706f88a65d59f68ad4672da5fa41fcaaba5b61fff27742354f1b8ac59d3f717d8b9dca1efb38b2c2ca5a7c28acb64346c7d127a0b7a1f31389e9cdfdfe3c0fd0bf8f1c3ff4208489fec9c1c3acd9e5dd2699ba601763efcc46ede032c6cc1c485094ab6d33cb0b5ff37c05468e89a44331816131ce9c6a0ab59817b4820088614bf7c38b7a4677bad28a9f8f64febb25341676c05fd50e09b5d25ff936ced364a4cf277f5679693d0e28352baa9c27144ebe3118cead90346d8d8c5f8ad7d6c63980ff8fb4f5085f9d11d363032f6ed6fcaac6a2b4bce25c84dee46c601f6f2b1345df8f0bcb7cc9cb34944a13e00eebac796e390ff07e70d9b20426299551374c4e71483f5373db4f6cf31af3ac37893c8ef7eac7e699e79dd50931074c101afed625657df2ef50e90fa4070d10aca498839e5477321c9d98456e8ae29c239d37a9c587e5053e05f8e5af46e4a0665c00077280a683fffd11dd2bfd8c15dd0db5d8d2ee39606f832b4e570b6964a2f7d5dd3f1967f28ae8d896ebd8d3dfb445a78ad185993e490346b942f31ad3d2ee98b0ffa898bf362bdc09e8c0c9058ffa2fdcaca8bf4433f49d315f37599f7181e6fed2939126bc9d20181fb26450e98bb59da0e77398af7098a7e3bb4a43a05098fd387f05e6187bab14cc7db1c4e109b987e9665592bfefd765ae16176956cfd81341f518256776fd1f70f67152200491bef33047ca79fd8178cd8f706f52621b6167d29eb99df3584242ddc6ed8d7ca918f5406659a6006624a645b8f28d3dd4d8e87aa6fb4a79e4eb22996db108d0c764267bc32b4e179a70320aaa7443a5eed998e654e5a8156c670fd180db6f7038b86bc91890667e21b8fab85b6aa9df749abf3d3df211fe7f923a448a1732ec206a37f39c0826eccea9fd3cf936593cf777f9eb2361d52ee4b6e09aa46db2528e41de160d3ed010822a5e994cc38a69023bf484abb6189fb063973c1a3585824f862c72f255312d7502542e1c889a0d57741f2ba52799f7f87e61e44f4e6e2e3756031f653552478672ad154af66e99508061f68e7be6a983d09f1bf8278a26a5fc7fde491e575567fa55a5d0ae356e8c47ddf9b77d0bb494c190f4f44de7cae032a09084e59c374c2170f8b27730588bce00fb22fbc146ac2ecda81ddfd95e6d4d9f7fc2265f05af3ae6834e5b331b109a216921be3d55325252f3cde05c26572ac4419018336afca210c647e8b79f480f1c3a431adbc317369f09c6e68ada67caecced63989ad2afdadd517b9bed3f6cf00caf4c9986f9abb24a7ec32a350631e1cacf53a565bdef81305c65ec7579ac05fc725e44dff30a3bec6301f1ffb3ab3b510080c99b237b5708cb05adba3c871c7d394530c46d412b5428da17ecbe93169d9191298435cb34fd0ff71e1c1e78bd9388c3ea1d9729d44616a5ac53462d7a8db7c8c911d1541ca9f0a1245f9be16ddb2019f976651af25ca296060d9314acc0ca2c3cf763f33f10240110c69436d52d32f9d7497283ef98ce10f768c275aefc6cd1f5b26d6be3e466d4bb1c4a207d0457c84dc5f9d5dda2e603ea703e0d9a68f3f2a2a7837eedc1c485f6073b2212fda8d91a5b9c8e1c4c54684ac64978b20b681d8fd98cc7c5eb5183b6b370a7707a0ba2a340debc12e2554e4f9247b51e5c1926ea2952e3b4c50de971327d05e50fcf5ce15736686b29f0fb101af2280cff5aa5df58dac60c2c50d37c73d354800cf177330981891acba34c0abedece86ed381abbcb7d502b1eaae9310422424352652b5e02f5a6195aa6337a6b219eed7315a7fb4d88b96fda3d27d4e6711f528298d9b31042d9c6e3ac30cb1d2731153a3d3140b22a5dbd82cac558dca991f1f9ddaf7a37d1e82d359f271439c8357b6843b4c01cb91e3a7e84a912c6bc4ef4f59f2d408bd870d0985cb2bde57bdacdd18944d177779e4789c0edc07b8fa3c3ff4bc9c4cb59ad7aef18259673bf61c1b775a4d8b3e7a3bd2406001a5463d76aa53988e66ec5d8bf90b307b654769bb7df8dd15d7ead09dce0fb3236fb12f2328d800691bfdd1861c3b7500ab1fb640ffa7a1273d8cec1e806dad926ce8ecd0c950886cb6e6b233fe0314af1fff26a376894d0784bfd99937f611092ce55d8e12e8fb98506e00ead0, by decide +kernel, by decide +kernel⟩

/-- A basis element `V2` of `V = Z(O₂(G₃))` (order `8`). -/
@[irreducible] def V2 : U :=
  ⟨BitMatrix.ofNat 112 0xf92ef3b28a0223547ac0f2f732a4cf162c8fccc4f69ff5c796314e24c0e45b888a76d3764657f02b9dd0238a6b017da90643a443aa306d9dd9699c1b6021e672980875b3a60b3dde6cb789c7a18ece4f131e2f9d3af7c59395b206ffdc4b6dc1b280ac20bc00a2ea2fe64bc596ecf2413dac157dc636c11b1923909668dbfcc130191f72521ab3dcad28dc275bc8c2f108088ce5512a8ec87687dbb54b7a06b67e1c175bd5bd8f2c2a12be6a951bc8320a540ba8513699900f45ba4ba0d70b1ab30b6706b043802c83f4069329d9a77ba959cc124cc4e84ded69b33e4001c9e21542e1bc4aaf381e01df94eb4ca2ab0842087bcca8b474bb029ebcd55eda433a4b987a72bd071bd189349423db171c4d6bf3ab10da9324a2850b98262dc707d806fc411bb35f789d9b2e4a3c7ed17197d529037cf29ae4a8c7ec792767c3c84ca0cdfc35519425dcfe1348c88a8f22de12ba3c61e6dad2030ae8b95c2743d1d8c6d64acdfc0c6c84ade7f91be7474f30488093d3a139675b20869a80be06422c305496e621ca0f094ead7c83341f94533ea539ffdfbbfa7f73170197ba53938da4cdf6ae49ad7a9f73ef020158ccf5d8d67eef0e318bb90380653879343d40d996a65dfcc28a46a790984c8a5f9ef0ec26d8105ef4c89def43d2bceeb4eec69ce7a41d641f574f06fd4fb0542ad17585cd96c5cf44838d3de02ffb6b27c3abbb2007809ad3c0931f58e00b8a259c98d6a25611cad01a981ea3c8ff566754855de806604ea2314b78127b5f74a1c8be4487ab63bddd7762f4a8aa090aad50f248e1a2389e050e6bd588fd32c263f4b12483033e810a8ee91240731f2365afcce8ddeb7b9cfd1ea5c01e3de7ffe1dfa1e8db67955c2b31c3f9dbe08322cfd6c3df9691b3b71f72f0b6f695966a725be10c91858d4ee6633a9755c9fedf6581516c6f628d1141d2ab9a0f62c17392bcf2066b3abce0de5a023b719050c7e30e236677a7d5580187a623add1adea3dd9fddf9aa13e6c989f1bde56e0dca9dd2960307a07800f3a6d0cea8a7d726a2fc182cab28ccac5526d148a94ec18d2689e261ed9de791ca8ddd438aa5cbfd61357553102fad9dbc464cfc2c217fb20ed3bb37b8ded5f42e002486ab5d1e8b34925f42b78cd09659bb8a3ebf12e9f6ed5779a65f594efaf30925c81e2e332cfe2994b5138f734180b88208be923a4a9a6399dcf1d4c5b2d82fa9df29a1bc882bb5b1a366558a869cd2741051492a97a99415e3a526d3a5584cc9e1d29415f5275de15fe5f9941e241f8027c9b373e3a706a29ee2448e3a6fe19006585e4f85bed080af790c83a5e4e9fb7a1ab5434a906f398def0b89af5a86fccb20a13f15b900b9bc65143cc2aac4e48e71efee53dc6af105ee0d9871464b617ac18e6996a5a89f1795076f1f29243f2d62613ab3ee78d797a11cfd8eca9935b5274e3367107d26ef9aef885416abe0812362705cedf1bb9d4298df17126b2615d2224bc2946513e96d92c844f97e9e2dbabaaddbe0ee1ce0a10f2ca67d10b858dd13d8b30583aa9c6c74112febfcfd46d25efae8d0b2133d84705489356e3d05deebcbf849c88ec14aaec82548acc40f10bbf10e678bda8ad729d2cb09df24b554995f2fa73e65c62afa8f27ccbdb444c6879aa2037733753f8cff3f0e20fbd12377b44e1139e0df7e676b598675508bccbde92219f06fe14f51a414dd9800a875729b8304d9da14c204848d5c13f9b10c4f5590e9b3669fcf42cc680e3d05e0152b75f0c1a0f7a897f2d38b910b9504e79ba0679fdeb0f6d0814492f11157859dd91f21ad448577a2d56d6d7406a11d0cc190a19a0ef4b9cd400f2d2315b3557803f70e57550104cf089115339187ec7295962bd8f4838105a7681a1efe89e0a3dfde5801d6afef950e833880a8129e4a703e2cc1a0ddfe4ea00e57be93fea4b66b057c6e8cd15312dabc68e8c68afe26fb001b96fda907ab5fe154d003bd9494dab753c98dbc76b439acb4370ca9524d949237286bf89d1e56c01b255b039d8c3ec34b7bc84fdea2ddbcdeb3fa79ec503f071a21a73ad5741e1621fe8cf8b77eb4207f2cfa697eb721f56fcaa64c840913201835f44ec4b18c82c59af16a57837f4cbc7751b95d464f792bbb5f61766d0c3ce3fc307eb94edbbb2a03114105b3be625dc541381cc7a140070a7869f714b0e2e4d06fad917,
    BitMatrix.ofNat 112 0xf92ef3b28a0223547ac0f2f732a4cf162c8fccc4f69ff5c796314e24c0e45b888a76d3764657f02b9dd0238a6b017da90643a443aa306d9dd9699c1b6021e672980875b3a60b3dde6cb789c7a18ece4f131e2f9d3af7c59395b206ffdc4b6dc1b280ac20bc00a2ea2fe64bc596ecf2413dac157dc636c11b1923909668dbfcc130191f72521ab3dcad28dc275bc8c2f108088ce5512a8ec87687dbb54b7a06b67e1c175bd5bd8f2c2a12be6a951bc8320a540ba8513699900f45ba4ba0d70b1ab30b6706b043802c83f4069329d9a77ba959cc124cc4e84ded69b33e4001c9e21542e1bc4aaf381e01df94eb4ca2ab0842087bcca8b474bb029ebcd55eda433a4b987a72bd071bd189349423db171c4d6bf3ab10da9324a2850b98262dc707d806fc411bb35f789d9b2e4a3c7ed17197d529037cf29ae4a8c7ec792767c3c84ca0cdfc35519425dcfe1348c88a8f22de12ba3c61e6dad2030ae8b95c2743d1d8c6d64acdfc0c6c84ade7f91be7474f30488093d3a139675b20869a80be06422c305496e621ca0f094ead7c83341f94533ea539ffdfbbfa7f73170197ba53938da4cdf6ae49ad7a9f73ef020158ccf5d8d67eef0e318bb90380653879343d40d996a65dfcc28a46a790984c8a5f9ef0ec26d8105ef4c89def43d2bceeb4eec69ce7a41d641f574f06fd4fb0542ad17585cd96c5cf44838d3de02ffb6b27c3abbb2007809ad3c0931f58e00b8a259c98d6a25611cad01a981ea3c8ff566754855de806604ea2314b78127b5f74a1c8be4487ab63bddd7762f4a8aa090aad50f248e1a2389e050e6bd588fd32c263f4b12483033e810a8ee91240731f2365afcce8ddeb7b9cfd1ea5c01e3de7ffe1dfa1e8db67955c2b31c3f9dbe08322cfd6c3df9691b3b71f72f0b6f695966a725be10c91858d4ee6633a9755c9fedf6581516c6f628d1141d2ab9a0f62c17392bcf2066b3abce0de5a023b719050c7e30e236677a7d5580187a623add1adea3dd9fddf9aa13e6c989f1bde56e0dca9dd2960307a07800f3a6d0cea8a7d726a2fc182cab28ccac5526d148a94ec18d2689e261ed9de791ca8ddd438aa5cbfd61357553102fad9dbc464cfc2c217fb20ed3bb37b8ded5f42e002486ab5d1e8b34925f42b78cd09659bb8a3ebf12e9f6ed5779a65f594efaf30925c81e2e332cfe2994b5138f734180b88208be923a4a9a6399dcf1d4c5b2d82fa9df29a1bc882bb5b1a366558a869cd2741051492a97a99415e3a526d3a5584cc9e1d29415f5275de15fe5f9941e241f8027c9b373e3a706a29ee2448e3a6fe19006585e4f85bed080af790c83a5e4e9fb7a1ab5434a906f398def0b89af5a86fccb20a13f15b900b9bc65143cc2aac4e48e71efee53dc6af105ee0d9871464b617ac18e6996a5a89f1795076f1f29243f2d62613ab3ee78d797a11cfd8eca9935b5274e3367107d26ef9aef885416abe0812362705cedf1bb9d4298df17126b2615d2224bc2946513e96d92c844f97e9e2dbabaaddbe0ee1ce0a10f2ca67d10b858dd13d8b30583aa9c6c74112febfcfd46d25efae8d0b2133d84705489356e3d05deebcbf849c88ec14aaec82548acc40f10bbf10e678bda8ad729d2cb09df24b554995f2fa73e65c62afa8f27ccbdb444c6879aa2037733753f8cff3f0e20fbd12377b44e1139e0df7e676b598675508bccbde92219f06fe14f51a414dd9800a875729b8304d9da14c204848d5c13f9b10c4f5590e9b3669fcf42cc680e3d05e0152b75f0c1a0f7a897f2d38b910b9504e79ba0679fdeb0f6d0814492f11157859dd91f21ad448577a2d56d6d7406a11d0cc190a19a0ef4b9cd400f2d2315b3557803f70e57550104cf089115339187ec7295962bd8f4838105a7681a1efe89e0a3dfde5801d6afef950e833880a8129e4a703e2cc1a0ddfe4ea00e57be93fea4b66b057c6e8cd15312dabc68e8c68afe26fb001b96fda907ab5fe154d003bd9494dab753c98dbc76b439acb4370ca9524d949237286bf89d1e56c01b255b039d8c3ec34b7bc84fdea2ddbcdeb3fa79ec503f071a21a73ad5741e1621fe8cf8b77eb4207f2cfa697eb721f56fcaa64c840913201835f44ec4b18c82c59af16a57837f4cbc7751b95d464f792bbb5f61766d0c3ce3fc307eb94edbbb2a03114105b3be625dc541381cc7a140070a7869f714b0e2e4d06fad917, by decide +kernel, by decide +kernel⟩

/-- A basis element `V3` of `V = Z(O₂(G₃))` (order `8`). -/
@[irreducible] def V3 : U :=
  ⟨BitMatrix.ofNat 112 0xdebb9b2e1137e6dab31324096e0e098728aba83bd7a6cfa7691b911318cac89047660bd077d69afa90e6574cc7c287431618298bae39edc40ed100a8fd92785bf7a47464e55fff28884e8c5fb0ce81a7b7aad8807754acbe8c9049133ce8821f7c99713f3565a83d180f6347e108f07e2748b9914bee342d77f017e4e9b6d0d59716966f288d9a5d0306f8f7f7f276d134ae03ae08d7932aea3e6e969363108582b3f633c2be86f69586fe884d9486dd2e7afa2529298c7d28aa7007c20da146494180db7f981cbaba3db29bc8ca5e2015096c3fb1b947cb612b9b027ce31da65ae3a313cee3f7c1174b69ac225b63a5951d8388e2cdbc4361ed667d9fd1e8f372a4af18779b5cd53a13aefb85535d35a3200cafd3c261647e98fb341880a7c521d2d4213b23f49ddb7670e50559236e93b7cb7d3a45a00ad7a44e5c16c7b4b4b82ebf71d69d8dedd3f8a9e4bf759b59d8bc2c3488dd09e86a83f2772ec3e342a4934f7b276ec57859350cd7d83bd845ee34db64083bc29a6f2f6124d3875a1c208984f248460bc0190a533fd13a2aa4c23832461924120b1e650d08d7b417f6d7597d4280f35c3cd3845083d6334c0545e45bf6ab8ff2548894405495d95eda8ded08506b065536fd5e6143156def848c16184410b701679f99e5991c704fb86bbb8fdec3526dd43747a3721336155fd27a038f4a3a3f6a72b2c11f8b5543e9881e5efee5e8dfc32e013ca58975e79f431e3e9d09773b7745ed39981c98c2e24d2363f0937c2273a6b3627d83e79a05689de1cc8fac28c5a37333530efe8f0b2e8fe4625668becc895b70ee7c754c095cd3e6f5492c7c84caa97fa3c68ea132b0f01f573f16145ea2cebcc09695154218b8aa089ad2734e722d3eb2a08914b96ac9c1e5eb6b9a68f751a850ffcf5cecdd77ab79cbdc6b72ca93a2eae2e69b81a1f70c8b24f6d74e18a895c1da795929e23737ed6d33a6e0eed06e385c1be0efaef7bfb6d9d4484feb7916156a748713686efcbcea12534d29dae97b3f940d629490b629f8c4293b0953f76627622e4a020517d7c45b4ddcf19977896d69545a90b94a4dc7e9315bd6686504d375f73cbd4fe23e61c70e94bfce82323fc47428a275fac0ac62877cf7e23f49884d24659e919ae5759bdd897afe93dabc0f982ad1f6b3fd2e72bc9c3a81aec0ae03fa20eac01b99b20e07df2d76478467cfd5acba80c5f60822fee292eb883eff95f0b76fe6991038b12faf186ce5920de46770b9bb7b53bcb9b16a6c57ca7c7433eadd8650460f3e2fbc06d32858f4e55d06d5d829de2f2f7385738a5cdae6432d07e744a762876c0598420995a51e5ab4b910691190eb69318ef5f14efc4dbae44eb3b3bcf25c50e702e7c534026b2dfe41c0d22b39495c9d9c3832221ae1f430b189b7ab4f29417fdcb25273c281de060b9cbdd729ae6fd6bd12ae345beb093443b558dcb3aa10a77dfbd1ed2cc9e62ac867810930bbafeb24c2225c0578999eee8a91d9f6195197b4221162ce916032eb450649112cdf50c3222c9d57b4f9722b93e8ee02159a5299bf76761d4cdaea84f9d8ed8aa9c897c30b04d407f2e905f8a56a724398f6d9eb9618f5ece7dccad2f6d335f68a25da1c242ab764238f1f22719c146dae9dfa6438bfd2552c2010e32b0bc8470fc86dc0fc1d5f3bd7457cffd59f0836b63ff07ea780cbcbabf3fe2cd817ec5830dc7ea1c4b0dad5d084ada03114ec16d2d4a4b33e0fd82c912465eeb693f8fa6e38e287b48f0d3910c423d45d5c88d7a05a544562ed57902ba91058b5a1c52e6c1dbc16f81d08f144281c444b559ceea25239b0775c6cd940ce480a9cd516f2bc29fb9d8b1f00a4a799d10647cc7ae85ff2c5a41ae62260f3c12fe446bed4eb4e7fc120692d856aa681d1c8fdde5ebfc1dc8a7d0c841a624b999236a803e32ee6625a471f3fa3efe63cd3f79ad935cd74a51fe5a8b6d4342f5649d8a4132197246cc0e4f4781d09de75c1a76a033ba3f102ca0eb5222fca8ac521036684f8ca99cd85811da69885d7eed77c1148c67b523c7fb004c340c0a4a582b4cb8dc46b5058401d9adb3be5c234fa9eea224f895cf36071399efd5c3cb9f0eaaea3c417c9c95fc9246553c2b4efb0b040e9792410b3c3db40b540919f207fc39f7dc55b787bcb3cbf5ccd4533c892d003be3b8c87939698012539f5c0b25b801e,
    BitMatrix.ofNat 112 0xdebb9b2e1137e6dab31324096e0e098728aba83bd7a6cfa7691b911318cac89047660bd077d69afa90e6574cc7c287431618298bae39edc40ed100a8fd92785bf7a47464e55fff28884e8c5fb0ce81a7b7aad8807754acbe8c9049133ce8821f7c99713f3565a83d180f6347e108f07e2748b9914bee342d77f017e4e9b6d0d59716966f288d9a5d0306f8f7f7f276d134ae03ae08d7932aea3e6e969363108582b3f633c2be86f69586fe884d9486dd2e7afa2529298c7d28aa7007c20da146494180db7f981cbaba3db29bc8ca5e2015096c3fb1b947cb612b9b027ce31da65ae3a313cee3f7c1174b69ac225b63a5951d8388e2cdbc4361ed667d9fd1e8f372a4af18779b5cd53a13aefb85535d35a3200cafd3c261647e98fb341880a7c521d2d4213b23f49ddb7670e50559236e93b7cb7d3a45a00ad7a44e5c16c7b4b4b82ebf71d69d8dedd3f8a9e4bf759b59d8bc2c3488dd09e86a83f2772ec3e342a4934f7b276ec57859350cd7d83bd845ee34db64083bc29a6f2f6124d3875a1c208984f248460bc0190a533fd13a2aa4c23832461924120b1e650d08d7b417f6d7597d4280f35c3cd3845083d6334c0545e45bf6ab8ff2548894405495d95eda8ded08506b065536fd5e6143156def848c16184410b701679f99e5991c704fb86bbb8fdec3526dd43747a3721336155fd27a038f4a3a3f6a72b2c11f8b5543e9881e5efee5e8dfc32e013ca58975e79f431e3e9d09773b7745ed39981c98c2e24d2363f0937c2273a6b3627d83e79a05689de1cc8fac28c5a37333530efe8f0b2e8fe4625668becc895b70ee7c754c095cd3e6f5492c7c84caa97fa3c68ea132b0f01f573f16145ea2cebcc09695154218b8aa089ad2734e722d3eb2a08914b96ac9c1e5eb6b9a68f751a850ffcf5cecdd77ab79cbdc6b72ca93a2eae2e69b81a1f70c8b24f6d74e18a895c1da795929e23737ed6d33a6e0eed06e385c1be0efaef7bfb6d9d4484feb7916156a748713686efcbcea12534d29dae97b3f940d629490b629f8c4293b0953f76627622e4a020517d7c45b4ddcf19977896d69545a90b94a4dc7e9315bd6686504d375f73cbd4fe23e61c70e94bfce82323fc47428a275fac0ac62877cf7e23f49884d24659e919ae5759bdd897afe93dabc0f982ad1f6b3fd2e72bc9c3a81aec0ae03fa20eac01b99b20e07df2d76478467cfd5acba80c5f60822fee292eb883eff95f0b76fe6991038b12faf186ce5920de46770b9bb7b53bcb9b16a6c57ca7c7433eadd8650460f3e2fbc06d32858f4e55d06d5d829de2f2f7385738a5cdae6432d07e744a762876c0598420995a51e5ab4b910691190eb69318ef5f14efc4dbae44eb3b3bcf25c50e702e7c534026b2dfe41c0d22b39495c9d9c3832221ae1f430b189b7ab4f29417fdcb25273c281de060b9cbdd729ae6fd6bd12ae345beb093443b558dcb3aa10a77dfbd1ed2cc9e62ac867810930bbafeb24c2225c0578999eee8a91d9f6195197b4221162ce916032eb450649112cdf50c3222c9d57b4f9722b93e8ee02159a5299bf76761d4cdaea84f9d8ed8aa9c897c30b04d407f2e905f8a56a724398f6d9eb9618f5ece7dccad2f6d335f68a25da1c242ab764238f1f22719c146dae9dfa6438bfd2552c2010e32b0bc8470fc86dc0fc1d5f3bd7457cffd59f0836b63ff07ea780cbcbabf3fe2cd817ec5830dc7ea1c4b0dad5d084ada03114ec16d2d4a4b33e0fd82c912465eeb693f8fa6e38e287b48f0d3910c423d45d5c88d7a05a544562ed57902ba91058b5a1c52e6c1dbc16f81d08f144281c444b559ceea25239b0775c6cd940ce480a9cd516f2bc29fb9d8b1f00a4a799d10647cc7ae85ff2c5a41ae62260f3c12fe446bed4eb4e7fc120692d856aa681d1c8fdde5ebfc1dc8a7d0c841a624b999236a803e32ee6625a471f3fa3efe63cd3f79ad935cd74a51fe5a8b6d4342f5649d8a4132197246cc0e4f4781d09de75c1a76a033ba3f102ca0eb5222fca8ac521036684f8ca99cd85811da69885d7eed77c1148c67b523c7fb004c340c0a4a582b4cb8dc46b5058401d9adb3be5c234fa9eea224f895cf36071399efd5c3cb9f0eaaea3c417c9c95fc9246553c2b4efb0b040e9792410b3c3db40b540919f207fc39f7dc55b787bcb3cbf5ccd4533c892d003be3b8c87939698012539f5c0b25b801e, by decide +kernel, by decide +kernel⟩

/-- `V = Z(O₂(G₃))`, elementary abelian of order `8`. -/
abbrev VU : Subgroup U := Subgroup.closure ({V1, V2, V3} : Set U)

theorem V1_V : V1 ∈ VU := Subgroup.subset_closure (Set.mem_insert _ _)
theorem V2_V : V2 ∈ VU := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))
theorem V3_V : V3 ∈ VU :=
  Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))

theorem X4_inv1 : X4 ∈ fixL Pvb := by
  show Pvb * (X4 : BitMatrix 112) = Pvb
  decide +kernel

theorem X5_inv1 : X5 ∈ fixL Pvb := by
  show Pvb * (X5 : BitMatrix 112) = Pvb
  decide +kernel

theorem X6_inv1 : X6 ∈ fixL Pvb := by
  show Pvb * (X6 : BitMatrix 112) = Pvb
  decide +kernel

theorem X7_inv1 : X7 ∈ fixL Pvb := by
  show Pvb * (X7 : BitMatrix 112) = Pvb
  decide +kernel

theorem X8_inv1 : X8 ∈ fixL Pvb := by
  show Pvb * (X8 : BitMatrix 112) = Pvb
  decide +kernel

theorem X9_inv1 : X9 ∈ fixL Pvb := by
  show Pvb * (X9 : BitMatrix 112) = Pvb
  decide +kernel

theorem KU1_le_inv : KU1 ≤ fixL Pvb :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X4_inv1, X5_inv1, X6_inv1, X7_inv1, X8_inv1, X9_inv1])

theorem X1_inv2 : X1 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X1 * Z = Z * X1 by decide +kernel)

theorem X2_inv2 : X2 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X2 * Z = Z * X2 by decide +kernel)

theorem X3_inv2 : X3 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X3 * Z = Z * X3 by decide +kernel)

theorem X6_inv2 : X6 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X6 * Z = Z * X6 by decide +kernel)

theorem X7_inv2 : X7 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X7 * Z = Z * X7 by decide +kernel)

theorem X8_inv2 : X8 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X8 * Z = Z * X8 by decide +kernel)

theorem X9_inv2 : X9 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X9 * Z = Z * X9 by decide +kernel)

theorem KU2_le_inv : KU2 ≤ Subgroup.centralizer {Z} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv2, X2_inv2, X3_inv2, X6_inv2, X7_inv2, X8_inv2, X9_inv2])

theorem X1_inv3 : X1 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl)
    · rw [show X1 * V1 * X1⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X1 * V2 * X1⁻¹ = V2 by decide +kernel]
      exact V2_V
    · rw [show X1 * V3 * X1⁻¹ = V2 * V3 by decide +kernel]
      exact mul_mem (V2_V) (V3_V)
  · rintro _ (rfl | rfl | rfl)
    · rw [show X1⁻¹ * V1 * X1 = V1 by decide +kernel]
      exact V1_V
    · rw [show X1⁻¹ * V2 * X1 = V2 by decide +kernel]
      exact V2_V
    · rw [show X1⁻¹ * V3 * X1 = V2 * V3 by decide +kernel]
      exact mul_mem (V2_V) (V3_V)

theorem X2_inv3 : X2 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl)
    · rw [show X2 * V1 * X2⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X2 * V2 * X2⁻¹ = V2 by decide +kernel]
      exact V2_V
    · rw [show X2 * V3 * X2⁻¹ = V3 by decide +kernel]
      exact V3_V
  · rintro _ (rfl | rfl | rfl)
    · rw [show X2⁻¹ * V1 * X2 = V1 by decide +kernel]
      exact V1_V
    · rw [show X2⁻¹ * V2 * X2 = V2 by decide +kernel]
      exact V2_V
    · rw [show X2⁻¹ * V3 * X2 = V3 by decide +kernel]
      exact V3_V

theorem X3_inv3 : X3 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl)
    · rw [show X3 * V1 * X3⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X3 * V2 * X3⁻¹ = V2 * V3 by decide +kernel]
      exact mul_mem (V2_V) (V3_V)
    · rw [show X3 * V3 * X3⁻¹ = V1 * V3 by decide +kernel]
      exact mul_mem (V1_V) (V3_V)
  · rintro _ (rfl | rfl | rfl)
    · rw [show X3⁻¹ * V1 * X3 = V1 by decide +kernel]
      exact V1_V
    · rw [show X3⁻¹ * V2 * X3 = V1 * V2 * V3 by decide +kernel]
      exact mul_mem (mul_mem (V1_V) (V2_V)) (V3_V)
    · rw [show X3⁻¹ * V3 * X3 = V1 * V3 by decide +kernel]
      exact mul_mem (V1_V) (V3_V)

theorem X4_inv3 : X4 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl)
    · rw [show X4 * V1 * X4⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X4 * V2 * X4⁻¹ = V1 * V2 * V3 by decide +kernel]
      exact mul_mem (mul_mem (V1_V) (V2_V)) (V3_V)
    · rw [show X4 * V3 * X4⁻¹ = V1 * V3 by decide +kernel]
      exact mul_mem (V1_V) (V3_V)
  · rintro _ (rfl | rfl | rfl)
    · rw [show X4⁻¹ * V1 * X4 = V1 by decide +kernel]
      exact V1_V
    · rw [show X4⁻¹ * V2 * X4 = V2 * V3 by decide +kernel]
      exact mul_mem (V2_V) (V3_V)
    · rw [show X4⁻¹ * V3 * X4 = V1 * V3 by decide +kernel]
      exact mul_mem (V1_V) (V3_V)

theorem X5_inv3 : X5 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl)
    · rw [show X5 * V1 * X5⁻¹ = V3 by decide +kernel]
      exact V3_V
    · rw [show X5 * V2 * X5⁻¹ = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X5 * V3 * X5⁻¹ = V2 * V3 by decide +kernel]
      exact mul_mem (V2_V) (V3_V)
  · rintro _ (rfl | rfl | rfl)
    · rw [show X5⁻¹ * V1 * X5 = V1 * V2 * V3 by decide +kernel]
      exact mul_mem (mul_mem (V1_V) (V2_V)) (V3_V)
    · rw [show X5⁻¹ * V2 * X5 = V1 * V3 by decide +kernel]
      exact mul_mem (V1_V) (V3_V)
    · rw [show X5⁻¹ * V3 * X5 = V1 by decide +kernel]
      exact V1_V

theorem X8_inv3 : X8 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl)
    · rw [show X8 * V1 * X8⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X8 * V2 * X8⁻¹ = V1 * V2 * V3 by decide +kernel]
      exact mul_mem (mul_mem (V1_V) (V2_V)) (V3_V)
    · rw [show X8 * V3 * X8⁻¹ = V3 by decide +kernel]
      exact V3_V
  · rintro _ (rfl | rfl | rfl)
    · rw [show X8⁻¹ * V1 * X8 = V1 by decide +kernel]
      exact V1_V
    · rw [show X8⁻¹ * V2 * X8 = V1 * V2 * V3 by decide +kernel]
      exact mul_mem (mul_mem (V1_V) (V2_V)) (V3_V)
    · rw [show X8⁻¹ * V3 * X8 = V3 by decide +kernel]
      exact V3_V

theorem X9_inv3 : X9 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl)
    · rw [show X9 * V1 * X9⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X9 * V2 * X9⁻¹ = V3 by decide +kernel]
      exact V3_V
    · rw [show X9 * V3 * X9⁻¹ = V2 * V3 by decide +kernel]
      exact mul_mem (V2_V) (V3_V)
  · rintro _ (rfl | rfl | rfl)
    · rw [show X9⁻¹ * V1 * X9 = V1 by decide +kernel]
      exact V1_V
    · rw [show X9⁻¹ * V2 * X9 = V2 * V3 by decide +kernel]
      exact mul_mem (V2_V) (V3_V)
    · rw [show X9⁻¹ * V3 * X9 = V2 by decide +kernel]
      exact V2_V

theorem KU3_le_inv : KU3 ≤ Subgroup.normalizer (VU : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv3, X2_inv3, X3_inv3, X4_inv3, X5_inv3, X8_inv3, X9_inv3])

theorem X1_inv4 : X1 ∈ fixL Pu4 := by
  show Pu4 * (X1 : BitMatrix 112) = Pu4
  decide +kernel

theorem X2_inv4 : X2 ∈ fixL Pu4 := by
  show Pu4 * (X2 : BitMatrix 112) = Pu4
  decide +kernel

theorem X3_inv4 : X3 ∈ fixL Pu4 := by
  show Pu4 * (X3 : BitMatrix 112) = Pu4
  decide +kernel

theorem X4_inv4 : X4 ∈ fixL Pu4 := by
  show Pu4 * (X4 : BitMatrix 112) = Pu4
  decide +kernel

theorem X5_inv4 : X5 ∈ fixL Pu4 := by
  show Pu4 * (X5 : BitMatrix 112) = Pu4
  decide +kernel

theorem X6_inv4 : X6 ∈ fixL Pu4 := by
  show Pu4 * (X6 : BitMatrix 112) = Pu4
  decide +kernel

theorem X7_inv4 : X7 ∈ fixL Pu4 := by
  show Pu4 * (X7 : BitMatrix 112) = Pu4
  decide +kernel

theorem KU4_le_inv : KU4 ≤ fixL Pu4 :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv4, X2_inv4, X3_inv4, X4_inv4, X5_inv4, X6_inv4, X7_inv4])

theorem pA_notin1 : J4.packedA ∉ fixL Pvb := by
  show ¬ (Pvb * (J4.packedA : BitMatrix 112) = Pvb)
  decide +kernel

theorem pA_notin2 : J4.packedA ∉ Subgroup.centralizer {Z} := fun h ↦
  absurd (Subgroup.mem_centralizer_singleton_iff.1 h) (show ¬ (J4.packedA * Z = Z * J4.packedA) by decide +kernel)

theorem pA_notin4 : J4.packedA ∉ fixL Pu4 := by
  show ¬ (Pu4 * (J4.packedA : BitMatrix 112) = Pu4)
  decide +kernel

theorem pA_notin3 : J4.packedA ∉ Subgroup.normalizer (VU : Set U) := by
  intro h
  have h1 : J4.packedA * V1 * J4.packedA⁻¹ ∈ VU := (Subgroup.mem_normalizer_iff.1 h V1).1 V1_V
  have h2 : VU ≤ Subgroup.centralizer {V1} := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl) <;>
      exact Subgroup.mem_centralizer_singleton_iff.2 (by show _ * _ = _ * _; decide +kernel))
  exact absurd (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))
    (show ¬ (J4.packedA * V1 * J4.packedA⁻¹ * V1 = V1 * (J4.packedA * V1 * J4.packedA⁻¹)) by decide +kernel)

theorem KU1_ne : ¬ (J4.packedA ∈ KU1 ∧ J4.packedB ∈ KU1) := fun h ↦
  pA_notin1 (KU1_le_inv h.1)

theorem KU2_ne : ¬ (J4.packedA ∈ KU2 ∧ J4.packedB ∈ KU2) := fun h ↦
  pA_notin2 (KU2_le_inv h.1)

theorem KU3_ne : ¬ (J4.packedA ∈ KU3 ∧ J4.packedB ∈ KU3) := fun h ↦
  pA_notin3 (KU3_le_inv h.1)

theorem KU4_ne : ¬ (J4.packedA ∈ KU4 ∧ J4.packedB ∈ KU4) := fun h ↦
  pA_notin4 (KU4_le_inv h.1)

theorem KU_ne (j : Fin 4) : ¬ (J4.packedA ∈ KU j ∧ J4.packedB ∈ KU j) := by
  fin_cases j
  exacts [KU1_ne, KU2_ne, KU3_ne, KU4_ne]

end CDCompact.J4112
