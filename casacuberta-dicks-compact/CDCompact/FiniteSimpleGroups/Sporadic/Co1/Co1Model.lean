/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation
import TauCeti.LinearAlgebra.Matrix.BitMatrix

/-!
# `Co₁` in dimension `24` over `𝔽₂`

The `24`-dimensional `𝔽₂`-module of the first Conway group (the Leech lattice mod `2`, ATLAS
`Co1G1-f2r24B0`), with the images `Ca, …, Ch` of the eight generators `a, …, h` of TauCeti's
presentation `co1Presentation` (`GPLTable.Co1.1`), found by coset enumeration of the presentation
over `⟨a, …, g⟩` (index `98280`) and AtlasRep standard generators (computed with GAP). The model is
`Co1M = ⟨Ca, …, Ch⟩ ≤ U = (BitMatrix 24)ˣ`, TauCeti's packed
invertible matrices over `𝔽₂`, where the kernel evaluates products (`decide +kernel`).

All `45` relators of `co1Presentation` hold at `Ca, …, Ch`, so the presented group maps onto
`Co1M` (`exists_surjective_Co1M`), and `Co1M` is nontrivial. Nothing is claimed about the order of
`Co1M` or the injectivity of the surjection (in `osProp72Fin` it is an isomorphism because the
presented group is simple there).

## Main declarations
* `CDCompact.Co124.Co1M`: the model, `Subgroup.closure {Ca, …, Ch}` in `U`.
* `CDCompact.Co124.lift_presentationImage_toFreeGroup_eq_one`: the relators hold.
* `CDCompact.Co124.exists_surjective_Co1M`: the presented group maps onto `Co1M`.

Generated data.
-/

namespace CDCompact.Co124

open TauCeti TauCeti.Sporadic

/-- The packed invertible `24 × 24` matrices over `𝔽₂`. -/
abbrev U := (BitMatrix 24)ˣ

/-- The image of the generator `a` (index `0`) of TauCeti's `co1Presentation`, an involution. -/
@[irreducible] def Ca : U :=
  ⟨BitMatrix.ofNat 24 0xef413634c73031f570808cc8a6cf23c68b81ea6fd3c08e15c45cdc024d924680f0d63c38fdc86c13fce2fcca6aadcbb76532c00a7336afc7051cd94dba6892ee388ad276f5fec5f9,
    BitMatrix.ofNat 24 0xef413634c73031f570808cc8a6cf23c68b81ea6fd3c08e15c45cdc024d924680f0d63c38fdc86c13fce2fcca6aadcbb76532c00a7336afc7051cd94dba6892ee388ad276f5fec5f9, by decide +kernel, by decide +kernel⟩

/-- The image of the generator `b` (index `1`) of TauCeti's `co1Presentation`, an involution. -/
@[irreducible] def Cb : U :=
  ⟨BitMatrix.ofNat 24 0xe7797ccd4c0916e8a926e8a9ee4f4fb3de9af3c8a95698994b9fd5ac6346fb9bdff7d1e54164a3c0281deb3224e0318e37ed78eb46e96003cc2c66b9fcb7caf0bb71eb46abb0a40b,
    BitMatrix.ofNat 24 0xe7797ccd4c0916e8a926e8a9ee4f4fb3de9af3c8a95698994b9fd5ac6346fb9bdff7d1e54164a3c0281deb3224e0318e37ed78eb46e96003cc2c66b9fcb7caf0bb71eb46abb0a40b, by decide +kernel, by decide +kernel⟩

/-- The image of the generator `c` (index `2`) of TauCeti's `co1Presentation`, an involution. -/
@[irreducible] def Cc : U :=
  ⟨BitMatrix.ofNat 24 0xee9304685566d31bcc815efa669304e4391a728c320100003d3466d6334af92e28dc6763d14283c27d981ff6e463afe4826d61bfc80ae6eb2155f569a03ca6b8f187d789579ab100,
    BitMatrix.ofNat 24 0xee9304685566d31bcc815efa669304e4391a728c320100003d3466d6334af92e28dc6763d14283c27d981ff6e463afe4826d61bfc80ae6eb2155f569a03ca6b8f187d789579ab100, by decide +kernel, by decide +kernel⟩

/-- The image of the generator `d` (index `3`) of TauCeti's `co1Presentation`, an involution. -/
@[irreducible] def Cd : U :=
  ⟨BitMatrix.ofNat 24 0x88a934a9dbb9cd2c8099bb30d810d989a98c59942e401a2ebcae5d370f2fe1b7080402bc91e77291eb72be139aef1247f16afeb24fd70c5e2d0cbb98359565f3b03849569d16d00c,
    BitMatrix.ofNat 24 0x88a934a9dbb9cd2c8099bb30d810d989a98c59942e401a2ebcae5d370f2fe1b7080402bc91e77291eb72be139aef1247f16afeb24fd70c5e2d0cbb98359565f3b03849569d16d00c, by decide +kernel, by decide +kernel⟩

/-- The image of the generator `e` (index `4`) of TauCeti's `co1Presentation`, an involution. -/
@[irreducible] def Ce : U :=
  ⟨BitMatrix.ofNat 24 0x15c4e4462d7b88b9db6e7220f7602410d6e089a6f4d1e680d64bfb0cd98b068b9b662d4b3715950056ba3799752fd51e06ab1b0ccb71eb62be23cb659ff6fc14845e0ccb33d61fa0,
    BitMatrix.ofNat 24 0x15c4e4462d7b88b9db6e7220f7602410d6e089a6f4d1e680d64bfb0cd98b068b9b662d4b3715950056ba3799752fd51e06ab1b0ccb71eb62be23cb659ff6fc14845e0ccb33d61fa0, by decide +kernel, by decide +kernel⟩

/-- The image of the generator `f` (index `5`) of TauCeti's `co1Presentation`, an involution. -/
@[irreducible] def Cf : U :=
  ⟨BitMatrix.ofNat 24 0x8a7d6c4e8de263c7e301b0027b69ba52d335c2362a6114dfb23609cb79154701477b9879e6edebf0a028b474564b762a711cd628a5cde66adcfe837dcf7ca2168d87304b45a8e52,
    BitMatrix.ofNat 24 0x8a7d6c4e8de263c7e301b0027b69ba52d335c2362a6114dfb23609cb79154701477b9879e6edebf0a028b474564b762a711cd628a5cde66adcfe837dcf7ca2168d87304b45a8e52, by decide +kernel, by decide +kernel⟩

/-- The image of the generator `g` (index `6`) of TauCeti's `co1Presentation`, an involution. -/
@[irreducible] def Cg : U :=
  ⟨BitMatrix.ofNat 24 0x92f95acb8636398a749ddbf4e5bb7d8d80db47a484f533c84808a912b95ae4ec7f41ed6ae9ea93643fa6c108b3f63425b393e0aa1b95a36e36709f2e0f28098dd931fd44c8d88207,
    BitMatrix.ofNat 24 0x92f95acb8636398a749ddbf4e5bb7d8d80db47a484f533c84808a912b95ae4ec7f41ed6ae9ea93643fa6c108b3f63425b393e0aa1b95a36e36709f2e0f28098dd931fd44c8d88207, by decide +kernel, by decide +kernel⟩

/-- The image of the generator `h` (index `7`) of TauCeti's `co1Presentation`, an involution. -/
@[irreducible] def Ch : U :=
  ⟨BitMatrix.ofNat 24 0xad4f3a791a088a4f8074c8cd3ff5d7fd1fe57c722007c3d6d4bda037b5d7f7846fc6bb44c69a6e9b7d81b659c43799a8255a99476868f7a44f49becd49d3aab098167e7222d469f4,
    BitMatrix.ofNat 24 0xad4f3a791a088a4f8074c8cd3ff5d7fd1fe57c722007c3d6d4bda037b5d7f7846fc6bb44c69a6e9b7d81b659c43799a8255a99476868f7a44f49becd49d3aab098167e7222d469f4, by decide +kernel, by decide +kernel⟩

/-- **The `24`-dimensional model of `Co₁`** over `𝔽₂`: the packed matrices generated by the
images of the eight generators. -/
def Co1M : Subgroup U := Subgroup.closure {Ca, Cb, Cc, Cd, Ce, Cf, Cg, Ch}

theorem Ca_mem : Ca ∈ Co1M := Subgroup.subset_closure (Set.mem_insert _ _)

theorem Cb_mem : Cb ∈ Co1M := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem Cc_mem : Cc ∈ Co1M := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))

theorem Cd_mem : Cd ∈ Co1M := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))

theorem Ce_mem : Ce ∈ Co1M := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))

theorem Cf_mem : Cf ∈ Co1M := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))))

theorem Cg_mem : Cg ∈ Co1M := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))))))

theorem Ch_mem : Ch ∈ Co1M := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _))))))))

/-! ### The relators -/

/-- The images of the generators, indexed by natural numbers (`7` and above give `h`). -/
def imgN : ℕ → U
  | 0 => Ca
  | 1 => Cb
  | 2 => Cc
  | 3 => Cd
  | 4 => Ce
  | 5 => Cf
  | 6 => Cg
  | _ => Ch

/-- The images of the generators of the presentation of `Co₁`: `a, …, h` for the indices
`0, …, 7`. -/
def presentationImage (i : Fin SporadicName.Co1.presentation.generatorCount) : U := imgN i

theorem imgN_mem : ∀ n, imgN n ∈ Co1M
  | 0 => Ca_mem
  | 1 => Cb_mem
  | 2 => Cc_mem
  | 3 => Cd_mem
  | 4 => Ce_mem
  | 5 => Cf_mem
  | 6 => Cg_mem
  | _ + 7 => Ch_mem

/-- **The `45` relators of `Co₁` hold in the model**, checked by evaluating the transcribed
relator list (`co1Presentation_transcribed`) in the kernel. -/
theorem lift_presentationImage_toFreeGroup_eq_one :
    ∀ t ∈ SporadicName.Co1.presentation.transcribed,
      FreeGroup.lift presentationImage t.toFreeGroup = 1 := by
  suffices key : ∀ P : GroupPresentation, P = co1Presentation → ∀ t ∈ P.transcribed,
      FreeGroup.lift (fun i : Fin P.generatorCount ↦ imgN i) t.toFreeGroup = 1 from
    key _ rfl
  rintro P rfl
  simp only [Relator.lift_toFreeGroup]
  rw [co1Presentation_transcribed]
  decide +kernel

theorem closure_range_presentationImage :
    Subgroup.closure (Set.range presentationImage) = Co1M := by
  have h8 : 8 ≤ SporadicName.Co1.presentation.generatorCount := by simp
  refine le_antisymm ((Subgroup.closure_le _).2 ?_) ((Subgroup.closure_le _).2 ?_)
  · rintro _ ⟨i, rfl⟩
    exact imgN_mem i
  · rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [Subgroup.subset_closure ⟨⟨0, by omega⟩, rfl⟩, Subgroup.subset_closure ⟨⟨1, by omega⟩, rfl⟩,
      Subgroup.subset_closure ⟨⟨2, by omega⟩, rfl⟩, Subgroup.subset_closure ⟨⟨3, by omega⟩, rfl⟩,
      Subgroup.subset_closure ⟨⟨4, by omega⟩, rfl⟩, Subgroup.subset_closure ⟨⟨5, by omega⟩, rfl⟩,
      Subgroup.subset_closure ⟨⟨6, by omega⟩, rfl⟩, Subgroup.subset_closure ⟨⟨7, by omega⟩, rfl⟩]

/-- **The presented group of `Co₁` maps onto the `24`-dimensional model `Co1M`.** -/
theorem exists_surjective_Co1M :
    ∃ f : SporadicName.Co1.Group →* ↥Co1M, Function.Surjective f :=
  SporadicName.Co1.presentation.exists_surjective_of_closure_range_eq
    ⟨presentationImage, lift_presentationImage_toFreeGroup_eq_one⟩
    closure_range_presentationImage

theorem Ca_ne_one : Ca ≠ 1 := by decide +kernel

instance : Nontrivial ↥Co1M :=
  Co1M.nontrivial_iff_exists_ne_one.2 ⟨Ca, Ca_mem, Ca_ne_one⟩

end CDCompact.Co124
