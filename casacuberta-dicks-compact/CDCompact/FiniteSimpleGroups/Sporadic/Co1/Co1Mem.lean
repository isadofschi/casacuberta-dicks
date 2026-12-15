/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Base

/-!
# `Co₁` in dimension `24`: the generators `X` lie in `Co1M`

Part 2 of `Co1/Co1Four.lean`: straight-line programs for `X1, …, X12` in the generators
`a, …, h` (words of `55`–`80` letters from `PreImagesRepresentative`), cut into literal
intermediates of at most `41` letters. Hence `KU j ≤ Co1M`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Co124

open TauCeti TauCeti.Sporadic

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X1c1 : U :=
  ⟨BitMatrix.ofNat 24 0xfc3c58b9b9ac87f0a66863352d472cc6f18d1a442af63247195d3d180212379c4b7d600f1b6aeed8976637b45d4bf3307e00773af469e54c904226fb6d772c5f9cfa7096e7bba81a,
    BitMatrix.ofNat 24 0x5c422234b5acf5b245b29242f0d122c868f12db9a00231ffbfb7f028af652250341ee590e37279464e0d289368d166c448babc4cec2e2b8004923548d03eecab9045f8a540c0f93f, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X2c1 : U :=
  ⟨BitMatrix.ofNat 24 0x6df204b0dab0e39f801639e6767daecd222ecb0d846f22cb0ac9cc63c4309fe0d183c1e5e435aff5bcb22776784e59bd62f4ee8d8ef4af6fcaa95f42b8360de02f501104a27bda0c,
    BitMatrix.ofNat 24 0x34a7e63c1d0baebf917beff4f5d57c52ddb8525e6534316eb4a9192a8e9ad27f4706ed3adb939f1d1dc6b3881101b97c2691604fb13638c3e94f743df280f078a6df4c91d7e40372, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X3c1 : U :=
  ⟨BitMatrix.ofNat 24 0x595f31fa6f37fcee870395409debc7c8866e1f7cc8c7c39651d89451359e75a417fa6b9edc80f3758f0617f40e81a0e04f127e714ef27b05537f3b64374f9ce5c9abea616ef77bcf,
    BitMatrix.ofNat 24 0xaf10831d490ab978a2c6a52f89c59f4141aac7749bc2e4e764e459af7da27191fc3fa16ad81d6423d2c1f17eaf12a852d559b57fafdcd276a8975627b9c59e77a2a5ea6a6edd2842, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X4c1 : U :=
  ⟨BitMatrix.ofNat 24 0x135712f91b8d35d642752c238bc935618ca0d3ddd110bf93c9007a401890b63c7f0bceece2b52254903ccf8b9132e64feb0bc43db6f9085a7aee242c5d0b4bab532c44ab1b020f6a,
    BitMatrix.ofNat 24 0xed7ae4a61c7e02e512bc993864999e38290533f79a4978d2d94c8ab20d869cb9ec78d9480d7827e0e801c53281a4fa1f0a55e40d25edd708f6d9a8f5b1c8ec3c556ed44ad40b5a6b, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X5c1 : U :=
  ⟨BitMatrix.ofNat 24 0x4f7c96afcb4093c000ff6f6d4f8e9b49075a022b69d2827e1fe120ad930477bbcce9b431f96d3fb421e58741636721c897b7c9aafa72225346ec97d18dbb2784eaa4a4e4b258c9f9,
    BitMatrix.ofNat 24 0xa1f896e11931d63fe1147a5e96157ef9b99b32fe46f4c331729eb221210d560ac14dbbe3e00359135492f2c30518b0a4d6e46ec799a2a06e16721a4357649539be539c0f395c175e, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X6c1 : U :=
  ⟨BitMatrix.ofNat 24 0xdb7320482127c8639b21f92bb99c6f7accf1116501019b02551364c91116fbcac25adf389c8decb7e3dd8758a250878add8bb7cf29afbade473ff81cc251b16b77fdf0f1ee5d6dec,
    BitMatrix.ofNat 24 0x83e4543f2f9938855a452542faa4e4f413947c0221678bb3dc8e784f16ee48d0e96fc561e301d55f3b1be1628a0a8fec69afe8051e9b1b2df9eacb97a6d02f730999dd2c1972dc01, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X7c1 : U :=
  ⟨BitMatrix.ofNat 24 0xbaa30fc63612a284f71dfa08ca85608871989c4f87f0cc68c67e22bd41e5cab470cafb5c9d09e623d3e4b5b5d5201190df06062aeeb368b40d2a00ac243fef6745c3e992f389167e,
    BitMatrix.ofNat 24 0x51c36743c208b19b98c5f42862e530d68b83236ef7644b99460eeb882e9bdaa609db5f8b0d359b68e5c21309366dcb2a631c91b92303a189a86412a8d4345de6b12bb9e3c58d2b5d, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X8c1 : U :=
  ⟨BitMatrix.ofNat 24 0x486cd32442e89f1298ca413b45bba78d095110fef5890efd657889629358fa935898bac792fae297f2405e623b93cc78ffe804f4fd66ef7f0d67128bb73ac5a9507186e41d0c9bb9,
    BitMatrix.ofNat 24 0x3dcb27a32c2c497477a4a6a1990d864e169a87b48abf3c6ae2cddc9720d0a640c7b478ad36f5040bb188c49bd6a5a20d3084364cb94cb36d9dcd103bdb890c79fe6e443a5f43122f, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X9c1 : U :=
  ⟨BitMatrix.ofNat 24 0x294ca49600969e009da9fb4b9501ef25db07a7589a8ffb41564dd4a104f667009cb4c9bf5f0614831350219d4a0eefea9a04c39aacbf016bb8b30b2f434c673cafb448107857ad0,
    BitMatrix.ofNat 24 0xcb35b6d4510dc443090dfc16e693fb4bddf26143edd02052a443094d5af620f709984ebffa32bfb4b3f71115c383ed0895cce0458025a06c4e9e40ee362d7dcedcce8f9c14f96226, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X10c1 : U :=
  ⟨BitMatrix.ofNat 24 0x24692138fa00da42edb7f8ed45182a56ef31a69deccab95051d1f3e272dddec23c50fde0271bc596b673b1bd71a333bc1c206c212902d604b706aa5f443cf888ac0a8760b74a0d9b,
    BitMatrix.ofNat 24 0x4187f17f6e3dfad6ce9837b02307dfd02b089e77b0691ecf5a55e02e6c4a84df7a2a97d211122124f450ca8582fd4b64a0a63d29016f7c32c8b3dcc172a2bfc85585fb4e7e90257b, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X11c1 : U :=
  ⟨BitMatrix.ofNat 24 0x489672794b60ebd81b33c6c4baeb822c1918b316a4c69371523c6ef258733780d13e1ffc00eaf2f282c80be5163ebe35495e8f67622d6322bbc837c99ec3e520e64dc052cefb2e34,
    BitMatrix.ofNat 24 0x98ad14f15b1a40a701544aab333fcd7ef4053b50b3900b56dc50dc0eac81463a668566f70b43122593dc267d24f82722a14c09cb77b416400aa9375cd65952149f576cbce6de3e77, by decide +kernel, by decide +kernel⟩

/-- An intermediate literal of the words for `X` in `a, …, h`. -/
@[irreducible] def X12c1 : U :=
  ⟨BitMatrix.ofNat 24 0x798d8b379b75005057d9e418c061ab5584e0e16ff5d6dd24e4e8a254971c7362811da3d5868c24ccd42dcffea8f81ff4f845d79b820402325cb7fa597007e1058218adabd083cb4b,
    BitMatrix.ofNat 24 0x4312d5dfcd5f7b952d0efeeb913f4dc2e03adb49c7b468f1f4797682e18f23559496144b48488a57e8e627a2efc4ce705db95c8cd01dd143ae7251cad7029c60299cb455881e0807, by decide +kernel, by decide +kernel⟩

theorem X1c1_eq : X1c1 = Cc⁻¹ * Cb * Cc * Ce * Cf * Ca⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd * Cc * Ce * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cb⁻¹ * Cc⁻¹ * Cb⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cg⁻¹ * Cf⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ := by decide +kernel

theorem X1_eq : X1 = X1c1 * Ce⁻¹ * Cg⁻¹ * Cf⁻¹ * Ch⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Cg⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cb⁻¹ * Ca⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cb⁻¹ * Cf⁻¹ * Ce⁻¹ * Ca⁻¹ := by decide +kernel

theorem X2c1_eq : X2c1 = Cc⁻¹ * Cf⁻¹ * Cb * Ca * Ce * Cc * Ca⁻¹ * Ce⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Cb⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ := by decide +kernel

theorem X2_eq : X2 = X2c1 * Cf⁻¹ * Cd⁻¹ * Cg⁻¹ * Cf⁻¹ * Cc⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Cg⁻¹ * Cf⁻¹ * Cg⁻¹ * Cb⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Cg⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Ch⁻¹ * Cb⁻¹ * Cc⁻¹ := by decide +kernel

theorem X3c1_eq : X3c1 = Ca⁻¹ * Ce * Cc * Cf * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cf⁻¹ * Cd⁻¹ * Cf⁻¹ * Cc⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Cc⁻¹ * Cb⁻¹ * Cc⁻¹ * Cb⁻¹ * Cd⁻¹ * Cf⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ := by decide +kernel

theorem X3_eq : X3 = X3c1 * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Cg⁻¹ * Cb⁻¹ * Cf⁻¹ * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Cg⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Ca⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cd⁻¹ * Cg⁻¹ * Cf⁻¹ * Cc⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Ce⁻¹ := by decide +kernel

theorem X4c1_eq : X4c1 = Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Cc⁻¹ * Cb⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Cc⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Cb⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Cd⁻¹ * Cg⁻¹ := by decide +kernel

theorem X4_eq : X4 = X4c1 * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cb⁻¹ * Ca⁻¹ * Cf⁻¹ * Ch⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cf⁻¹ * Ce⁻¹ * Ch⁻¹ * Ca⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cg⁻¹ := by decide +kernel

theorem X5c1_eq : X5c1 = Cc⁻¹ * Ca⁻¹ * Ce⁻¹ * Cf⁻¹ * Ca⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cd * Cc * Ce * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Cb⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cb⁻¹ * Cd⁻¹ * Cf⁻¹ * Cc⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ := by decide +kernel

theorem X5_eq : X5 = X5c1 * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Ch⁻¹ * Cf⁻¹ * Ce⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Cg⁻¹ * Cf⁻¹ * Cg⁻¹ * Cb⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ := by decide +kernel

theorem X6c1_eq : X6c1 = Ca * Cb * Cg * Cf * Cc * Cb * Ch * Cg * Cf * Ce * Cc * Ca * Ce * Cd * Cf * Ch * Cc * Cf * Cd * Cb * Cc * Cf * Cb * Cg * Cc * Cd * Cf * Ce * Cc * Cd * Cf * Cg * Cd * Cf * Cc * Ce * Cd * Cb * Cc * Cf := by decide +kernel

theorem X6_eq : X6 = X6c1 * Ce * Cc * Cb * Cc * Cd * Ce * Cf * Ce * Cf * Cc * Ce * Cf * Ce * Cf * Cc * Ce * Ca * Cf * Ce * Ca := by decide +kernel

theorem X7c1_eq : X7c1 = Ce * Cf * Cd * Cc * Ce * Cf * Ch * Cc * Cf * Cg * Cd * Cf * Ce * Cc * Cd * Cf * Ch * Ce * Cf * Ch * Cc * Ce * Cf * Cg * Ce * Cc * Cd * Cf * Cd * Cb * Cc * Ce * Cc * Cd * Cf * Cg * Ce * Cf * Cc * Ce := by decide +kernel

theorem X7_eq : X7 = X7c1 * Cf * Cc * Ce * Cc * Cd * Cf * Cc * Ce * Cc * Cf * Cd * Cc * Ce * Cf * Ce * Cf * Cc * Ce * Cc * Cf * Ce * Cf * Cc * Ce * Cb⁻¹ * Cc := by decide +kernel

theorem X8c1_eq : X8c1 = Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Ca⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cb⁻¹ * Cd⁻¹ * Cc⁻¹ * Cf⁻¹ * Cc⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cg⁻¹ := by decide +kernel

theorem X8_eq : X8 = X8c1 * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Ch⁻¹ * Cf⁻¹ * Ca⁻¹ * Cd⁻¹ * Ce⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cf⁻¹ * Ce⁻¹ * Ca⁻¹ * Cc⁻¹ * Cb⁻¹ * Ch⁻¹ := by decide +kernel

theorem X9c1_eq : X9c1 = Ce⁻¹ * Cf⁻¹ * Ca⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Cc⁻¹ * Cb⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Cb⁻¹ * Cf⁻¹ * Cc⁻¹ * Cb⁻¹ * Cf⁻¹ * Cc⁻¹ * Cd⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ := by decide +kernel

theorem X9_eq : X9 = X9c1 * Cg⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Ch⁻¹ * Cf⁻¹ * Ce⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Ch⁻¹ * Cf⁻¹ := by decide +kernel

theorem X10c1_eq : X10c1 = Ca⁻¹ * Ce * Ca * Cb * Cc⁻¹ * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cb⁻¹ * Cd⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Cg⁻¹ * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Ce⁻¹ * Ca⁻¹ * Cc⁻¹ * Ch⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ := by decide +kernel

theorem X10_eq : X10 = X10c1 * Cf⁻¹ * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Cg⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cb⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Ch⁻¹ * Cf⁻¹ * Ce⁻¹ := by decide +kernel

theorem X11c1_eq : X11c1 = Cc⁻¹ * Cb * Cc * Ce * Ca⁻¹ * Ce⁻¹ * Cf⁻¹ * Cc⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cd⁻¹ * Cc⁻¹ * Cb⁻¹ * Cc⁻¹ * Cb⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Cc⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Cg⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cg⁻¹ * Cf⁻¹ * Cc⁻¹ * Cd⁻¹ := by decide +kernel

theorem X11_eq : X11 = X11c1 * Cf⁻¹ * Ce⁻¹ * Cc⁻¹ * Cb⁻¹ * Cf⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Ca⁻¹ * Cc⁻¹ * Ce⁻¹ * Cf⁻¹ * Cg⁻¹ * Ch⁻¹ * Cf⁻¹ * Cd⁻¹ * Ce⁻¹ * Cc⁻¹ * Cd⁻¹ * Cf⁻¹ * Ce⁻¹ * Cg⁻¹ * Cf⁻¹ * Cc⁻¹ * Cd⁻¹ * Ch⁻¹ := by decide +kernel

theorem X12c1_eq : X12c1 = Cf * Ca * Ch * Ce * Cc * Cf * Ch * Cb * Cg * Cf * Ch * Cg * Cf * Ce * Cc * Ca * Ce * Cd * Cf * Ch * Cb * Cc * Cd * Cf * Ce * Cc * Cd * Cf * Cg * Cd * Cf * Cc * Ce * Cc * Cd * Cf * Cg * Cd * Cb * Cc := by decide +kernel

theorem X12_eq : X12 = X12c1 * Cf * Cc * Ce * Cc * Cd * Cc * Cf * Cb * Cc * Cd * Cc * Ce * Cc * Cf * Ce * Cc * Cf * Ce * Cc * Cb * Cc⁻¹ * Cf⁻¹ * Ce⁻¹ * Cc := by decide +kernel

theorem X1c1_J : X1c1 ∈ Co1M := by
  rw [X1c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Cc_mem) (Cb_mem)) (Cc_mem)) (Ce_mem)) (Cf_mem)) (inv_mem Ca_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (Cd_mem)) (Cc_mem)) (Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)

theorem X1_J : X1 ∈ Co1M := by
  rw [X1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1c1_J) (inv_mem Ce_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cb_mem)) (inv_mem Ca_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cb_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Ca_mem)

theorem X2c1_J : X2c1 ∈ Co1M := by
  rw [X2c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Cc_mem) (inv_mem Cf_mem)) (Cb_mem)) (Ca_mem)) (Ce_mem)) (Cc_mem)) (inv_mem Ca_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)

theorem X2_J : X2 ∈ Co1M := by
  rw [X2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2c1_J) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Ch_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)

theorem X3c1_J : X3c1 ∈ Co1M := by
  rw [X3c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Ca_mem) (Ce_mem)) (Cc_mem)) (Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)

theorem X3_J : X3 ∈ Co1M := by
  rw [X3_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X3c1_J) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)) (inv_mem Cb_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Ca_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)

theorem X4c1_J : X4c1 ∈ Co1M := by
  rw [X4c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Cc_mem) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)

theorem X4_J : X4 ∈ Co1M := by
  rw [X4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X4c1_J) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Ca_mem)) (inv_mem Cf_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Ch_mem)) (inv_mem Ca_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cg_mem)

theorem X5c1_J : X5c1 ∈ Co1M := by
  rw [X5c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Cc_mem) (inv_mem Ca_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Ca_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (Cd_mem)) (Cc_mem)) (Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)

theorem X5_J : X5 ∈ Co1M := by
  rw [X5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X5c1_J) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)

theorem X6c1_J : X6c1 ∈ Co1M := by
  rw [X6c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ca_mem) (Cb_mem)) (Cg_mem)) (Cf_mem)) (Cc_mem)) (Cb_mem)) (Ch_mem)) (Cg_mem)) (Cf_mem)) (Ce_mem)) (Cc_mem)) (Ca_mem)) (Ce_mem)) (Cd_mem)) (Cf_mem)) (Ch_mem)) (Cc_mem)) (Cf_mem)) (Cd_mem)) (Cb_mem)) (Cc_mem)) (Cf_mem)) (Cb_mem)) (Cg_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Ce_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Cg_mem)) (Cd_mem)) (Cf_mem)) (Cc_mem)) (Ce_mem)) (Cd_mem)) (Cb_mem)) (Cc_mem)) (Cf_mem)

theorem X6_J : X6 ∈ Co1M := by
  rw [X6_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X6c1_J) (Ce_mem)) (Cc_mem)) (Cb_mem)) (Cc_mem)) (Cd_mem)) (Ce_mem)) (Cf_mem)) (Ce_mem)) (Cf_mem)) (Cc_mem)) (Ce_mem)) (Cf_mem)) (Ce_mem)) (Cf_mem)) (Cc_mem)) (Ce_mem)) (Ca_mem)) (Cf_mem)) (Ce_mem)) (Ca_mem)

theorem X7c1_J : X7c1 ∈ Co1M := by
  rw [X7c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Ce_mem) (Cf_mem)) (Cd_mem)) (Cc_mem)) (Ce_mem)) (Cf_mem)) (Ch_mem)) (Cc_mem)) (Cf_mem)) (Cg_mem)) (Cd_mem)) (Cf_mem)) (Ce_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Ch_mem)) (Ce_mem)) (Cf_mem)) (Ch_mem)) (Cc_mem)) (Ce_mem)) (Cf_mem)) (Cg_mem)) (Ce_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Cd_mem)) (Cb_mem)) (Cc_mem)) (Ce_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Cg_mem)) (Ce_mem)) (Cf_mem)) (Cc_mem)) (Ce_mem)

theorem X7_J : X7 ∈ Co1M := by
  rw [X7_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X7c1_J) (Cf_mem)) (Cc_mem)) (Ce_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Cc_mem)) (Ce_mem)) (Cc_mem)) (Cf_mem)) (Cd_mem)) (Cc_mem)) (Ce_mem)) (Cf_mem)) (Ce_mem)) (Cf_mem)) (Cc_mem)) (Ce_mem)) (Cc_mem)) (Cf_mem)) (Ce_mem)) (Cf_mem)) (Cc_mem)) (Ce_mem)) (inv_mem Cb_mem)) (Cc_mem)

theorem X8c1_J : X8c1 ∈ Co1M := by
  rw [X8c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Cc_mem) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Ca_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cg_mem)

theorem X8_J : X8 ∈ Co1M := by
  rw [X8_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X8c1_J) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Ca_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Ca_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Ch_mem)

theorem X9c1_J : X9c1 ∈ Co1M := by
  rw [X9c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Ce_mem) (inv_mem Cf_mem)) (inv_mem Ca_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)

theorem X9_J : X9 ∈ Co1M := by
  rw [X9_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X9c1_J) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)

theorem X10c1_J : X10c1 ∈ Co1M := by
  rw [X10c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Ca_mem) (Ce_mem)) (Ca_mem)) (Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cd_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Ca_mem)) (inv_mem Cc_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)

theorem X10_J : X10 ∈ Co1M := by
  rw [X10_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X10c1_J) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)

theorem X11c1_J : X11c1 ∈ Co1M := by
  rw [X11c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Cc_mem) (Cb_mem)) (Cc_mem)) (Ce_mem)) (inv_mem Ca_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cd_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)

theorem X11_J : X11 ∈ Co1M := by
  rw [X11_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X11c1_J) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cb_mem)) (inv_mem Cf_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Ca_mem)) (inv_mem Cc_mem)) (inv_mem Ce_mem)) (inv_mem Cf_mem)) (inv_mem Cg_mem)) (inv_mem Ch_mem)) (inv_mem Cf_mem)) (inv_mem Cd_mem)) (inv_mem Ce_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (inv_mem Cg_mem)) (inv_mem Cf_mem)) (inv_mem Cc_mem)) (inv_mem Cd_mem)) (inv_mem Ch_mem)

theorem X12c1_J : X12c1 ∈ Co1M := by
  rw [X12c1_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Cf_mem) (Ca_mem)) (Ch_mem)) (Ce_mem)) (Cc_mem)) (Cf_mem)) (Ch_mem)) (Cb_mem)) (Cg_mem)) (Cf_mem)) (Ch_mem)) (Cg_mem)) (Cf_mem)) (Ce_mem)) (Cc_mem)) (Ca_mem)) (Ce_mem)) (Cd_mem)) (Cf_mem)) (Ch_mem)) (Cb_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Ce_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Cg_mem)) (Cd_mem)) (Cf_mem)) (Cc_mem)) (Ce_mem)) (Cc_mem)) (Cd_mem)) (Cf_mem)) (Cg_mem)) (Cd_mem)) (Cb_mem)) (Cc_mem)

theorem X12_J : X12 ∈ Co1M := by
  rw [X12_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X12c1_J) (Cf_mem)) (Cc_mem)) (Ce_mem)) (Cc_mem)) (Cd_mem)) (Cc_mem)) (Cf_mem)) (Cb_mem)) (Cc_mem)) (Cd_mem)) (Cc_mem)) (Ce_mem)) (Cc_mem)) (Cf_mem)) (Ce_mem)) (Cc_mem)) (Cf_mem)) (Ce_mem)) (Cc_mem)) (Cb_mem)) (inv_mem Cc_mem)) (inv_mem Cf_mem)) (inv_mem Ce_mem)) (Cc_mem)

theorem KU1_le_J : KU1 ≤ Co1M :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X5_J, X6_J, X7_J, X8_J, X9_J, X10_J, X11_J, X12_J])

theorem KU2_le_J : KU2 ≤ Co1M :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_J, X2_J, X3_J, X4_J, X8_J, X9_J, X10_J, X11_J, X12_J])

theorem KU3_le_J : KU3 ≤ Co1M :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_J, X2_J, X3_J, X4_J, X5_J, X6_J, X7_J, X11_J, X12_J])

theorem KU4_le_J : KU4 ≤ Co1M :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_J, X2_J, X3_J, X4_J, X5_J, X6_J, X7_J, X8_J, X9_J, X10_J])

theorem KU_le (j : Fin 4) : KU j ≤ Co1M := by
  fin_cases j
  exacts [KU1_le_J, KU2_le_J, KU3_le_J, KU4_le_J]

end CDCompact.Co124
