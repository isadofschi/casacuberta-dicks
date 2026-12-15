/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Model
import CDCompact.Shared.GroupTheory.Subgroup.Closure

/-!
# `Co₁` in dimension `24`: framework and the generators `X` of the four-subgroup family

Part 1 of `Co1/Co1Four.lean` (see its docstring). Everything is computed in the group
`U = (BitMatrix 24)ˣ` of TauCeti's packed invertible matrices over `𝔽₂`, where the kernel
evaluates products (`decide +kernel`). This module holds:
* the row-stabilizer subgroups `fixL` and the witness data (`Witness`, `TopWitness`);
* the twelve generators `X1, …, X12` of the triple intersections (literal packed matrices, with
  their inverses) and the members `KU j = ⟨X_k : lab k ≠ j⟩`;
* the `2A` involution `Z` (used for `K2 ≠ ⊤`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Co124

open TauCeti TauCeti.Sporadic

/-- The packed matrices `u` with `m * u = m`: for `m` with one nonzero row `v`, the stabilizer
of the row vector `v`. -/
def fixL (m : BitMatrix 24) : Subgroup U where
  carrier := {u | m * (u : BitMatrix 24) = m}
  mul_mem' {u v} hu hv := by
    change m * ((u : BitMatrix 24) * (v : BitMatrix 24)) = m
    change m * (u : BitMatrix 24) = m at hu
    change m * (v : BitMatrix 24) = m at hv
    rw [← mul_assoc, hu, hv]
  one_mem' := by simp
  inv_mem' {u} hu := by
    change m * (u : BitMatrix 24) = m at hu
    change m * ((u⁻¹ : U) : BitMatrix 24) = m
    calc m * ↑u⁻¹ = m * ↑u * ↑u⁻¹ := by rw [hu]
      _ = m := by rw [mul_assoc, Units.mul_inv, mul_one]

/-- The data of `killsWitnessFree_of_witness`: `H` lies in the normal closures of `c²` and of `r`, where
`c⁴ = 1`, the involution `t` inverts `c`, and `r³ = 1`. -/
def Witness {K : Type} [Group K] (H : Subgroup K) : Prop :=
  ∃ c t r : K, c ^ 4 = 1 ∧ t ^ 2 = 1 ∧ t * c * t⁻¹ = c⁻¹ ∧ r ^ 3 = 1 ∧
    H ≤ Subgroup.normalClosure {c ^ 2} ∧ H ≤ Subgroup.normalClosure {r}

/-- The data of `noWitnessFreeQuotient_of_killsWitnessFree₂` (with `killsWitnessFree_of_witness`): a witnessed `H` and a
metacyclic top `⟨x, y⟩` (`x^m, y^n, y x y⁻¹ x^{-k} ∈ H`, `m n < 60`). -/
def TopWitness (K : Type) [Group K] : Prop :=
  ∃ (H : Subgroup K) (x y : K) (m n k : ℕ), Witness H ∧ H ⊔ Subgroup.closure {x, y} = ⊤ ∧
    x ^ m ∈ H ∧ y ^ n ∈ H ∧ y * x * y⁻¹ * (x ^ k)⁻¹ ∈ H ∧ m * n < 60 ∧ 0 < m ∧ 0 < n

/-! ### The generators `X` and the `2A` involution `Z` -/

/-- The generator `X1` of the triple intersection `H1`. -/
@[irreducible] def X1 : U :=
  ⟨BitMatrix.ofNat 24 0x1d7000400000114ce46b34a4ce3660a83ce43debd492d730d92f70d9ef706a2a84ac2ce41177e90b28e4fb9884106b849838c0f73b0dcf1c5dc9842d10aa8cba4c79223a86b66c7c,
    BitMatrix.ofNat 24 0x1d7000400000114ce46b34a4ce3660a83ce43debd492d730d92f70d9ef706a2a84ac2ce41177e90b28e4fb9884106b849838c0f73b0dcf1c5dc9842d10aa8cba4c79223a86b66c7c, by decide +kernel, by decide +kernel⟩

/-- The generator `X2` of the triple intersection `H1`. -/
@[irreducible] def X2 : U :=
  ⟨BitMatrix.ofNat 24 0x27bb7c29784042e3f4421e19e7a1e9762a3bdf2905cfcff5417367585ef916a077540de5ad11900f16c01dbd62a67d13972db85567be4447c03b8b3f5e202042bad69fc0b4eca8f2,
    BitMatrix.ofNat 24 0xa8b20c932379e1bd12ba871a730c3136fc1f12f0e4626216258a17ef68c1e1318d68bfdf2caf976c5e4c8a416d176e84415c13fa9a319f952c50186e6c24f863644f0383250fe062, by decide +kernel, by decide +kernel⟩

/-- The generator `X3` of the triple intersection `H1`. -/
@[irreducible] def X3 : U :=
  ⟨BitMatrix.ofNat 24 0xfd3730419730b1ccc9b503942555f417e2331f2cc993e688e66697482f5ded293dd084bbd44966fcf27c0a8ee13ac5503a96e14653d578b00a109a534a746e77bbd5f1b2c6fa5d6f,
    BitMatrix.ofNat 24 0xfd3730419730b1ccc9b503942555f417e2331f2cc993e688e66697482f5ded293dd084bbd44966fcf27c0a8ee13ac5503a96e14653d578b00a109a534a746e77bbd5f1b2c6fa5d6f, by decide +kernel, by decide +kernel⟩

/-- The generator `X4` of the triple intersection `H1`. -/
@[irreducible] def X4 : U :=
  ⟨BitMatrix.ofNat 24 0x6f7730419730df0275aede12922c3efc929de3a275e12d6e59fbbf2d3b5764997b9b7ff371e7ae3b5ac856cbcf1481326f62f037ea2dc89bc293b5e505ae99a963fae7834c0e176c,
    BitMatrix.ofNat 24 0xeca73041973030fe21aafc3e35c51cbdda6d0c5e217fefaa1c916344a21f2c8c0d4562f72859e10aeaff4faa40b71b5b3f81394712ea84fdff512d15c2d212324545697d81334fc1, by decide +kernel, by decide +kernel⟩

/-- The generator `X5` of the triple intersection `H2`. -/
@[irreducible] def X5 : U :=
  ⟨BitMatrix.ofNat 24 0x8000004000002000002e70004b10009970000d30000e3000acb000310000de40000010000874905e6b70f25ee4d858106626e0ab7cd04b6f249c059072539cd026106f2f72c45075,
    BitMatrix.ofNat 24 0x8000004000002000002e70004b10009970000d30000e3000acb000310000de40000010000874905e6b70f25ee4d858106626e0ab7cd04b6f249c059072539cd026106f2f72c45075, by decide +kernel, by decide +kernel⟩

/-- The generator `X6` of the triple intersection `H2`. -/
@[irreducible] def X6 : U :=
  ⟨BitMatrix.ofNat 24 0x368ce4400000968ce46835b755ffc0988a84db9cd32015c3565f041a707455e0b06139107fed07fab224143834f298e458ea839b5a74f2a683f85090e86e9af755b3ac798b21e1a7,
    BitMatrix.ofNat 24 0xaf2ce44000000f2ce44ac785979530b4b5f4cc62c1350155d6cc54057a34b95fb4d29f70f78a05090760d4b8401ccd64100df51df0340b0d11faba14d254f3938db5d9668f1de2de, by decide +kernel, by decide +kernel⟩

/-- The generator `X7` of the triple intersection `H2`. -/
@[irreducible] def X7 : U :=
  ⟨BitMatrix.ofNat 24 0xb8fa44c0ad985eb093c7c79a74ef6bcac51ab56eebea5adbacfce6e228feb2ae8031ba73345557a74c2e97d635eafcf90f7872b375726d0b07d04da2e1c2326d8d909151c8379f12,
    BitMatrix.ofNat 24 0x9ea860947ccd5ecf28d295f7f837a3da409ba5c6fd071cd53866fca7b223e4c763dc610df9636ca3bd5c649e1e6a5b7755f5f34e9728ec915cb2ce4441cbc21eddf7f61281f0b15b, by decide +kernel, by decide +kernel⟩

/-- The generator `X8` of the triple intersection `H3`. -/
@[irreducible] def X8 : U :=
  ⟨BitMatrix.ofNat 24 0x777a13ea67305ae758476dcb2fa39a46e859cc2068f2c590d742a25bde92a6c29570398579b9dfd5e2c34856ecc1d3685d06bb8f7f2691808b99ce4ba7703ae3ef05b9cd668a81f4,
    BitMatrix.ofNat 24 0xeff681368000e2e651021c6a31730402cf5f9041be1bb8ceff38d32cf1d478feb36bba202c2d25aa7e6271d7a59b5fa405d97fefdf7d81a7d44ffcbafe4cc00efe218b841e797b77, by decide +kernel, by decide +kernel⟩

/-- The generator `X9` of the triple intersection `H3`. -/
@[irreducible] def X9 : U :=
  ⟨BitMatrix.ofNat 24 0x622ecf68ef70ecdb3916417f39a22aa2decd8a8c94891f6ddd0c56fffa9f84ad35a8c4e0223ec9f5177af1b82c04a2c815294a951884e097a10c71ed8af74cc07d33805ea3666165,
    BitMatrix.ofNat 24 0x622ecf68ef70ecdb3916417f39a22aa2decd8a8c94891f6ddd0c56fffa9f84ad35a8c4e0223ec9f5177af1b82c04a2c815294a951884e097a10c71ed8af74cc07d33805ea3666165, by decide +kernel, by decide +kernel⟩

/-- The generator `X10` of the triple intersection `H3`. -/
@[irreducible] def X10 : U :=
  ⟨BitMatrix.ofNat 24 0xcc8753226f9d9bc4edb24aece5fe6c9693762efb70d3a2faaa48caa72965bbed59390a6a38be37c29b6609a629ff84db65c3cb8ce8f7430e3e36c0c023ecd16421e7a84f74f95856,
    BitMatrix.ofNat 24 0xa4d1ff4544a4fa73bef3f87446c128cd4b793d4ed05e68447ca8036dcc8a54a135f688ec1e9fe9e8d365fb64f533b0a9368382de697894b4e2616c4014fb806086ebaaefa0a35aa8, by decide +kernel, by decide +kernel⟩

/-- The generator `X11` of the triple intersection `H4`. -/
@[irreducible] def X11 : U :=
  ⟨BitMatrix.ofNat 24 0x22f2d6400000d7a54dc651d99dd3628e4a6527802bc8cfd9bf90face1f6ec9db2bee5649364069b02518681f420674d642787e84c80775ef4c4906671b967d71c2914f2758162a43,
    BitMatrix.ofNat 24 0x3323ec40000080cf6cc591212d2e1cdfd60844be46e04df019fae7a9614eb785beece6c094b8f694479452a517c410bd628ef832d716b18092dd8db64c2680d560dca5986eb82e49, by decide +kernel, by decide +kernel⟩

/-- The generator `X12` of the triple intersection `H4`. -/
@[irreducible] def X12 : U :=
  ⟨BitMatrix.ofNat 24 0x384ed5c85f4a6a45c1a2eb3c286d6acd15bb4729832c69304cef12beb575366c6cb5415a287a9c1091e06fb4e8cb1ada8292f4e476d228163fe9b1d5389ac95cf09fca1e6c9b5b6,
    BitMatrix.ofNat 24 0xe01b091341bd2688e25c651ff2da5a4c16f0b7dca9c6f465c0b0942518e4afab77d6c1eedf33a35fde3f2bb0dbc8f307ed929e41b9ce50621c38a97476194822959c4e4fd5c683ff, by decide +kernel, by decide +kernel⟩

/-- The `2A` involution `z` (an octad element of `E`). -/
@[irreducible] def Z : U :=
  ⟨BitMatrix.ofNat 24 0x1d70004000000c3ce45544a48d2660283ce42fabd49de730686f70f5df70a93a84b15ce4a43c49ef2794852460af2294312ea07c00ad92b46912d69d9b491809fd5d81f5f68d4c08,
    BitMatrix.ofNat 24 0x1d70004000000c3ce45544a48d2660283ce42fabd49de730686f70f5df70a93a84b15ce4a43c49ef2794852460af2294312ea07c00ad92b46912d69d9b491809fd5d81f5f68d4c08, by decide +kernel, by decide +kernel⟩

/-! ### The members `KU j = ⟨X_k : lab k ≠ j⟩` -/

/-- The member `K1`: generated by the `X_k` outside `H1`. -/
def KU1 : Subgroup U :=
  Subgroup.closure {X5, X6, X7, X8, X9, X10, X11, X12}

theorem X5_K1 : X5 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem X6_K1 : X6 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem X7_K1 : X7 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))

theorem X8_K1 : X8 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))

theorem X9_K1 : X9 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))

theorem X10_K1 : X10 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))))

theorem X11_K1 : X11 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))))

theorem X12_K1 : X12 ∈ KU1 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _))))))))

/-- The member `K2`: generated by the `X_k` outside `H2`. -/
def KU2 : Subgroup U :=
  Subgroup.closure {X1, X2, X3, X4, X8, X9, X10, X11, X12}

theorem X1_K2 : X1 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem X2_K2 : X2 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem X3_K2 : X3 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))

theorem X4_K2 : X4 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))

theorem X8_K2 : X8 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))

theorem X9_K2 : X9 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))))

theorem X10_K2 : X10 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))))

theorem X11_K2 : X11 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))))))

theorem X12_K2 : X12 ∈ KU2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))))))))

/-- The member `K3`: generated by the `X_k` outside `H3`. -/
def KU3 : Subgroup U :=
  Subgroup.closure {X1, X2, X3, X4, X5, X6, X7, X11, X12}

theorem X1_K3 : X1 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem X2_K3 : X2 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem X3_K3 : X3 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))

theorem X4_K3 : X4 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))

theorem X5_K3 : X5 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))

theorem X6_K3 : X6 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))))

theorem X7_K3 : X7 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))))

theorem X11_K3 : X11 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))))))

theorem X12_K3 : X12 ∈ KU3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))))))))

/-- The member `K4`: generated by the `X_k` outside `H4`. -/
def KU4 : Subgroup U :=
  Subgroup.closure {X1, X2, X3, X4, X5, X6, X7, X8, X9, X10}

theorem X1_K4 : X1 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem X2_K4 : X2 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem X3_K4 : X3 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))

theorem X4_K4 : X4 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))

theorem X5_K4 : X5 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))

theorem X6_K4 : X6 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))))

theorem X7_K4 : X7 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))))

theorem X8_K4 : X8 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))))))

theorem X9_K4 : X9 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))))))

theorem X10_K4 : X10 ∈ KU4 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _))))))))))

/-- The four members. -/
def KU : Fin 4 → Subgroup U := ![KU1, KU2, KU3, KU4]

end CDCompact.Co124
