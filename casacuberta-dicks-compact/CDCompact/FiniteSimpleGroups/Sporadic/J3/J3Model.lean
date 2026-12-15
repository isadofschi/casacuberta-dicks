/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Janko.Three.Basic
import TauCeti.LinearAlgebra.Matrix.BitMatrix

/-!
# `J₃` in dimension `80` over `𝔽₂`

The absolutely irreducible `𝔽₂`-module `80a` of the third Janko group, cut out of TauCeti's
`6156`-point permutation module by the MeatAxe (in GAP), with the
images `pA, pB` of TauCeti's generators `J3.a, J3.b` transposed to column vectors. The model is
`J3M = ⟨pA, pB⟩ ≤ U = (BitMatrix 80)ˣ`, TauCeti's
packed invertible matrices over `𝔽₂`, where the kernel evaluates products (`decide +kernel`).

All eight relators of TauCeti's presentation of `J₃` (`SporadicName.J3.presentation`, the ATLAS
presentation `J3G1-P1` on the standard generators) hold at `pA, pB`, so the presented group maps
onto `J3M` (`exists_surjective_J3M`), and `J3M` is nontrivial. Nothing is claimed about the order
of `J3M` or the injectivity of the surjection.

## Main declarations
* `CDCompact.J380.J3M`: the model, `Subgroup.closure {pA, pB}` in `U`.
* `CDCompact.J380.lift_presentationImage_toFreeGroup_eq_one`: the relators hold.
* `CDCompact.J380.exists_surjective_J3M`: the presented group maps onto `J3M`.

Generated data.
-/

namespace CDCompact.J380

open TauCeti TauCeti.Sporadic

/-- The packed invertible `80 × 80` matrices over `𝔽₂`. -/
abbrev U := (BitMatrix 80)ˣ

/-- The image of TauCeti's first generator `J3.a` on `80a`, an involution (column vectors). -/
def pA : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x19d0cdfea3d737e82f031e6f562504f5b96ccf1a061dd8917869b8697919afd7d024c4b6d4aa2d3699197cadb9df039595e125f0537653bd8104b921a724a576475605da788047379af8a8416cfe830234c557250d2390633013cf7b55b642887792133182ce2fb31ee12f6a2d86813cc3e5a84f6c95c4ef029d3156d0b74f592878cd80d3b6001ff687af60b0e98608a67d7a15980d3d7c55c708952c9c6bdeb51a43cf8cfa3b165264390b8d599ca320aa154163d0be9576c7878f2bfd6e20052431a10db666d4de92ac4314f8a260393f8e3fa8d66d43f5e0351618cc75674160e96b024bc2eb60be5651d9ee3746959bfd85bc5349453b5236b6d5379152833ddc276532ec2981c8c4aca3dd838c2e57c08f23863cb0f28edd7826d83a82844e4422476f94541603f272e069c281499f7fe66af240116b816d0c4b3735c203332e0650212a1cb27a5213d43edfd3c537debdbee338232f3b74009ae9eaabfeadb5b0141e574868f3d349fd6d1f41a3e68c96b03646f2c23fa373748ad98dcf1ff446898ad661c6c5e7f7c56c8d05f81f05211541db210e76f403b438518082f73d1bf426a7b1dffa406f9d904d6687327fe13b86dfd144299a34efb65792a1b72c34f2e674291c8dd5100204a3c7062b269eb7f073a3e7e75c31c79489823ed2d4937957c42772c85965d8ba042bca29d667bf14c9af3a35e5e8f155fd95a22ed6dc3f146012e1fbecf1d641ae1d6486ffb93811f28ad2791b05285dc9cba9168dce67e0accc56fe7ec0721d681b5845c72099993132b53268bab1f8be699aed34e537ac36524376103b24c7170b487433d0cd2ba1a6e06961f8cd37f8aff70c7af45af9625a43d67f57a01383a8235e06c64060ac9ae48828e700da1ab456897b3d90d71fc685fd0eaa19414d9d981216e044775eebb1ffe86f55acdb19e6dc6ce704dbae466a6c3d52e15bedfa4f384611b6fb9f6053ed7f91c1d3bfc0bf487178b6a31903ad8cfd770dcf2f8796ab066a1a9cc5b053ef50f43cc5d1f5cfcb854eacf46ddafb816421ec68272427e040ab318a3e0fa45e1aeffd1afabd409842db1df531fceab211ca518e4f796350188addfdacdfd84fc7e743ea5c5
  ⟨m, m, by decide +kernel, by decide +kernel⟩

/-- The image of TauCeti's second generator `J3.b` on `80a`, of order `3` (column vectors). -/
def pB : U :=
  let m : BitMatrix 80 := BitMatrix.ofNat 80 0x786bd90f12b86954860f87faa3bd81deb5031e1ad8b01a6714c96ed2e624626a20ea11467d960e11cab07f283fe32abcece27d853d9b1660bf73a6c5a3d83fe346104e2317c6c3e47d63c1785596639518f672482117fb13dd6a313b80de43c6c9b7608c1235a23f75b4641c48e39342e2eab2cd29f49b12570de2578d2cca3a9d8b05be9b3765792b3af1ba5761886d2691f7e85909cc5a1b9e00325ca785628e40b4e202581a8c2b11465c65d596f32d658fe7ef45a9d12d3e2029b0e462e92162736c4d5efb849139c3e81230064bcc0f1a14208e613bc5c8fb257892dd780665c13a046e3689ef04f93ee3295f63a4c0bc4f5d2f3fc314287ebdeb85ed58674ad5bef04a26ad4bd4950d564aeb34d6d07d345c6b78d940ea516e02aa151baf672893706a0b455cdb59d4b295023dc9022cc4e9d1130aacec983f359f563a8bd6da1f0353b1f17ad90af60330c677e32ecfea9e221ea6d80e4bf582332d0da064b6b715adc04e388bff4a33aef604d0bf25a1fe1d09f5036434c8dd9069efa89095666bac10a8eedee309fbd52310c1c61e235a143530ff9c720b848a0f6112a448259fbb671310a7d415f45ec4972ae801a18e154b210d29bacc419620dd31b109ad1a9ae96601a76a24726e6f6b802410b8156703bd80790628045b47841c6a95823cee580920386d0f478d3c47ab5819d2438bed3445f7012bbf5aab34a5490970663007d3e03558f860fa375a95053d9248bc78d287064554275cbff125be70b979ffbb34ea4ab537f4150049be84c4872b8e21ae85a89c24cda3d28764377e18b1e35ff6cf3438ee376554ff546f7813ddf0aab6f10772c0224f6b98776f3675d484ebd158f18b5e9f4d83a7536cc2157837a55207ca982e02e718e76a4d2a9b6073b68611bf74377bd48c9823dee7efb5baa000e01ea61d8837798b25f922d7b4fcbdda507a352246e5ab6ef3520b8d161b5561d3c0c090d4ece5bce591526f85c6579a84d0a56bb6b87e1d255254f196a35d416c290a5b23e9879ff81ad174092a8dfd7827173d53a772e1858645ac73875d2c89faf2b588a19aa5737a942a1146cfe7b4ad84377c2a6fd4825e67fdaa64846d4fc963026aed41bf
  ⟨m, m * m, by decide +kernel, by decide +kernel⟩

/-- **The `80`-dimensional model of `J₃`** over `𝔽₂`: the packed matrices generated by `pA, pB`. -/
def J3M : Subgroup U := Subgroup.closure {pA, pB}

theorem pA_mem : pA ∈ J3M := Subgroup.subset_closure (Set.mem_insert _ _)

theorem pB_mem : pB ∈ J3M :=
  Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))

/-! ### The relators -/

open scoped commutatorElement

/- The eight relators of `TauCeti.Sporadic.j3Presentation`, in the form TauCeti's
`J3.lift_presentationImage_toFreeGroup_eq_one` checks them on the permutation model. -/
private theorem relator0 : pA ^ 2 = 1 := by decide +kernel
private theorem relator1 : pB ^ 3 = 1 := by decide +kernel
private theorem relator2 : ⁅pA⁻¹, pB⁻¹⁆ ^ 9 = 1 := by decide +kernel
private theorem relator3 : (pA * pB) ^ 19 = 1 := by decide +kernel
private theorem relator4 : ((pA * pB) ^ 6 * (pA * pB⁻¹) ^ 5) ^ 2 = 1 := by decide +kernel
private theorem relator5 :
    ((pA * pB * (pA * pB) * (pA * pB⁻¹)) ^ 2 * (pA * pB) * (pA * pB⁻¹) * (pA * pB⁻¹) * (pA * pB) *
      (pA * pB⁻¹)) ^ 2 = 1 := by
  decide +kernel
private theorem relator6 :
    pA * pB * (pA * pB) * (pA * pB * (pA * pB⁻¹)) ^ 3 * (pA * pB) * (pA * pB) *
      (pA * pB * (pA * pB⁻¹)) ^ 4 * (pA * pB⁻¹) * (pA * pB * (pA * pB⁻¹)) ^ 3 = 1 := by
  decide +kernel
private theorem relator7 : ((pA * pB) ^ 3 * (pA * pB * (pA * pB⁻¹)) ^ 2) ^ 4 = 1 := by
  decide +kernel

/-! ### The assignment and the surjection -/

/-- The images of the generators of the presentation of `J₃`: `pA` for the generator of index `0`
and `pB` for the generator of index `1`. -/
def presentationImage (i : Fin SporadicName.J3.presentation.generatorCount) : U :=
  if (i : ℕ) = 0 then pA else pB

theorem range_presentationImage : Set.range presentationImage = {pA, pB} := by
  have h : SporadicName.J3.presentation.generatorCount = 2 := by simp
  exact Set.range_ite_const ⟨⟨0, by omega⟩, rfl⟩ ⟨⟨1, by omega⟩, one_ne_zero⟩

/-- **The relators of `J₃` hold in the model.** -/
theorem lift_presentationImage_toFreeGroup_eq_one :
    ∀ t ∈ SporadicName.J3.presentation.transcribed,
      FreeGroup.lift presentationImage t.toFreeGroup = 1 := by
  suffices key : ∀ P : GroupPresentation, P = j3Presentation → ∀ t ∈ P.transcribed,
      FreeGroup.lift (fun i : Fin P.generatorCount ↦ if (i : ℕ) = 0 then pA else pB)
        t.toFreeGroup = 1 from
    key _ SporadicName.presentation_J3
  rintro P rfl
  simp only [j3Presentation_transcribed, List.mem_cons, List.not_mem_nil, or_false,
    forall_eq_or_imp, forall_eq, Relator.lift_toFreeGroup, Relator.eval_mul, Relator.eval_pow,
    Relator.eval_inv, Relator.eval_comm, Relator.eval_gen, one_ne_zero, ↓reduceIte]
  exact ⟨relator0, relator1, relator2, relator3, relator4, relator5, relator6, relator7⟩

theorem closure_range_presentationImage :
    Subgroup.closure (Set.range presentationImage) = J3M := by
  rw [range_presentationImage, J3M]

/-- **The presented group of `J₃` maps onto the `80`-dimensional model `J3M`.** -/
theorem exists_surjective_J3M :
    ∃ f : SporadicName.J3.Group →* ↥J3M, Function.Surjective f :=
  SporadicName.J3.presentation.exists_surjective_of_closure_range_eq
    ⟨presentationImage, lift_presentationImage_toFreeGroup_eq_one⟩
    closure_range_presentationImage

theorem pA_ne_one : pA ≠ 1 := by decide +kernel

instance : Nontrivial ↥J3M :=
  J3M.nontrivial_iff_exists_ne_one.2 ⟨pA, pA_mem, pA_ne_one⟩

end CDCompact.J380
