/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Coord.Place
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Reduce

/-!
# A conjugation identity for the coordinate steps

`conjS_image`: conjugating the image of a `GU`-conjugate of `subSU f` by `proj x` gives the image of
another `GU`-conjugate; used in `subfieldRecognition` (`Coord/Final.lean`).
-/

open Subgroup (conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)

theorem conjS_image {f : ℕ} (hf : f ∣ k) (ho : Odd (k / f)) (A : GUJ K k) (x : SUJ K 2 k) :
    conjugateBy (proj K 2 k x) (((subSU K hF hf ho).map (conjSUJ k A).toMonoidHom).map (proj K 2 k)) =
      ((subSU K hF hf ho).map (conjSUJ k (⟨x, SUJ_le_GUJ x.2⟩ * A)).toMonoidHom).map
        (proj K 2 k) := by
  rw [conjS_proj]
  congr 1
  simp only [conjugateBy, Subgroup.map_map]
  congr 1
  refine MonoidHom.ext fun s => Subtype.ext ?_
  simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, Subgroup.coe_mul,
    Subgroup.coe_inv, conjSUJ_val, _root_.mul_inv_rev]
  group

end CDCompact.HartleyCover
