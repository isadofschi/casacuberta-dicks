/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file
`CFSG/Quasithin/Background/F918Z4c1Sz.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Adapted for cd-compact by Iván Sadofschi Costa and Claude (Anthropic): statement of `card_of_isSz`
copied, proof redone through the transport to `Sz a`.
-/
module

public import CFSG.VendorCompat.Sz.IsSz
public import CFSG.LieType.BorelTits.Suzuki
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.RankOneModelTransport
public import CFSG.SignalizerFunctorTheorem.McBride.Models.NearSolvable.Orders

/-! VENDOR shim: `CFSG.Quasithin.card_of_isSz` (AxiomMath/CFSG 965a077,
`CFSG/Quasithin/Background/F918Z4c1Sz.lean`, Apache-2.0), with the upstream proof's transport to
`SuzukiMatrixGroup` (section-rank Suzuki cover, G₂ catalogue, Timmesfeld orders: ≈160 modules)
replaced by the transport to `Sz a` used in `LieType.SuzukiSubgroups.Facts` and
`McBride.NearSolvable.card_sz`. -/

public section

namespace CFSG.Quasithin

theorem card_of_isSz {L : Type} [Group L] {n : ℕ} (hL : IsSz n L) :
    Nat.card L = ((2 ^ n) ^ 2 + 1) * (2 ^ n) ^ 2 * (2 ^ n - 1) := by
  obtain ⟨-, a, ha, K, _, _, rfl, hK, ⟨φ⟩⟩ := hL
  rw [Nat.card_congr φ.toEquiv, Nat.card_congr ((MulEquiv.subgroupCongr
    (CFSG.LieType.BorelTits.suzukiGroup_eq_glaSzGroup a K)).trans
      (CFSG.ShultStronglyClosedTI.glaSzEquivNative a ha hK)).toEquiv,
    CFSG.SignalizerFunctorTheorem.McBride.NearSolvable.card_sz a]
  ring

end CFSG.Quasithin
