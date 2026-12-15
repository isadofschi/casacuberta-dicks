/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, files
`CFSG/LocalAnalysis/UniquenessCase/PartTwo/Section23/ProofsSzPointAction.lean`,
`CFSG/LocalAnalysis/EvenBN/GMSK/SzFacts.lean`,
`CFSG/GH74/Filter/Statements.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Adapted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): `szPointActionFacts_holds`
stated with `SzPointActionFacts` unfolded and reproved from the upstream ingredients;
`lieModel_of_suzuki` copied.
-/
module

public import CFSG.GroupTheory.SuzukiPointTorus.Transport
public import CFSG.LocalAnalysis.UniquenessCase.PartTwo.Section23.ProofsSzPointActionTorus
public import CFSG.Blueprint.LieModelAPI
public import CFSG.LieType.BorelTits.Suzuki
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.RankOneModelTransport
public import CFSG.SignalizerFunctorTheorem.McBride.Models.Suzuki.Local

/-! VENDOR shim: `szPointActionFacts_holds` (AxiomMath/CFSG 965a077,
`CFSG/LocalAnalysis/UniquenessCase/PartTwo/Section23/ProofsSzPointAction.lean`, Apache-2.0), stated
with the definition `SzPointActionFacts` unfolded and proved with the same ingredients. Upstream,
the one-line definition `SzPointActionFacts` sits in a file importing about 14000 modules, and the
proof goes through `EvenBN.GMSK.SzFacts` (outer automorphisms, U₃ facts) for
`exists_mulEquiv_sz_of_lieModel_twistedB2`, re-proved inline here as in that file. Also `GH74.Filter.lieModel_of_suzuki` (`GH74/Filter/Statements.lean`;
its file needs the native sporadic catalogue), used by `LieType.SuzukiSubgroups.Torus`. -/

public section

namespace CFSG.GH74.Filter

open CFSG.Blueprint in
theorem lieModel_of_suzuki {G : Type} [Group G] {p f : ℕ} (h : SuzukiModel G p f) :
    LieModel G .twistedB2 0 p f :=
  CFSG.Blueprint.LieModel.twistedB2_iff.mpr ⟨rfl, h⟩

end CFSG.GH74.Filter

namespace CFSG.LocalAnalysis.UniquenessCase.UC22

theorem szPointActionFacts_holds (X : Type) [Group X] [Finite X] (f : ℕ)
    (hSz : CFSG.Blueprint.LieModel X .twistedB2 0 2 f) :
    CFSG.GroupTheory.SuzukiTorusData X (2 ^ f) := by
  obtain ⟨-, a, ha, K, _, _, rfl, hcard, ⟨e⟩⟩ := (CFSG.Blueprint.LieModel.suzukiModel hSz).2
  let e' : X ≃* CFSG.Open.Sz a := e.trans ((MulEquiv.subgroupCongr
    (CFSG.LieType.BorelTits.suzukiGroup_eq_glaSzGroup a K)).trans
      (CFSG.ShultStronglyClosedTI.glaSzEquivNative a ha hcard))
  exact CFSG.GroupTheory.SuzukiTorusData.of_mulEquiv
    (e'.trans (CFSG.SignalizerFunctorTheorem.McBride.SzModel.szEquiv a))
    (suzukiTorusData_suzukiMatrixGroup a (by omega))

end CFSG.LocalAnalysis.UniquenessCase.UC22
