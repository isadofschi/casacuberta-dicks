/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Defs

/-!
# (H1) bridge: Bender's `PSU3 2 f` is the antidiagonal model `PSUJ (KE f) 2 f`

`CFSG.Open.PSU3 2 f` is the image in `PGL₃(𝔽_{4^f})` of the matrices `A` with
`(A^{(2^f)})ᵀ J A = J`, `det A = 1`, `J` antidiagonal. That set is exactly the carrier of
`SUJ (KE f) 2 f` (`psu3Set_eq`), so `PSU3 2 f = (SUJ).map mk` (`psu3_eq_map`), and the kernel of
`mk : SUJ → PGL` is the centre (`ker_mkSU`, for `f ≥ 2`). Hence `psu3Equiv : PSUJ (KE f) 2 f ≃* PSU3 2 f`
with `psu3Equiv (proj x) = mk x` (`psu3Equiv_proj`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable (f : ℕ)

theorem psu3Set_eq :
    {A : GL (Fin 3) (GaloisField 2 (2 * f)) |
      (Matrix.of fun i j =>
          (A : Matrix (Fin 3) (Fin 3) (GaloisField 2 (2 * f))) j i ^ (2 ^ f)) *
        !![0, 0, 1; 0, 1, 0; 1, 0, 0] *
        (A : Matrix (Fin 3) (Fin 3) (GaloisField 2 (2 * f))) =
      !![0, 0, 1; 0, 1, 0; 1, 0, 0] ∧
    GeneralLinearGroup.det A = 1} = (SUJ (KE f) 2 f : Set (GL (Fin 3) (KE f))) := by
  have hJ : (!![0, 0, 1; 0, 1, 0; 1, 0, 0] : Matrix (Fin 3) (Fin 3) (KE f)) = antidiag 3 := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  have hT : ∀ A : Matrix (Fin 3) (Fin 3) (KE f),
      (Matrix.of fun i j => A j i ^ (2 ^ f)) = conjTr (unitaryInvolution (KE f) 2 f) A := by
    intro A; ext i j
    simp only [conjTr, of_apply, transpose_apply, map_apply]
    rw [unitaryInvolution_apply]
  ext A
  simp only [Set.mem_ofPred_eq, SetLike.mem_coe]
  change _ ↔ (A : Matrix (Fin 3) (Fin 3) (KE f)).det = 1 ∧ _
  rw [hJ, hT, and_comm, Units.ext_iff, GeneralLinearGroup.val_det_apply, Units.val_one]

theorem psu3_eq_map :
    CFSG.Open.PSU3 2 f = (SUJ (KE f) 2 f).map ProjGenLinGroup.mk := by
  unfold CFSG.Open.PSU3
  rw [psu3Set_eq, Subgroup.closure_eq]

/-- `mk : SUJ → PGL₃`. -/
def mkSU : SUJ (KE f) 2 f →* ProjGenLinGroup (Fin 3) (KE f) :=
  ProjGenLinGroup.mk.comp (SUJ (KE f) 2 f).subtype

theorem range_mkSU : (mkSU f).range = CFSG.Open.PSU3 2 f := by
  rw [psu3_eq_map, mkSU, MonoidHom.range_comp, Subgroup.range_subtype]

variable {f}

theorem ker_mkSU (hf : 2 ≤ f) : (mkSU f).ker = Subgroup.center (SUJ (KE f) 2 f) := by
  ext x
  rw [MonoidHom.mem_ker, mkSU, MonoidHom.comp_apply, ProjGenLinGroup.mk_eq_one,
    GeneralLinearGroup.center_eq_range_scalar, mem_center_iff (card_KE (by omega))
      (two_pow_ne_two hf)]
  simp only [MonoidHom.mem_range, Subgroup.coe_subtype]
  exact ⟨fun ⟨c, hc⟩ => ⟨c, hc.symm⟩, fun ⟨c, hc⟩ => ⟨c, hc.symm⟩⟩

/-- **The bridge**: `PSUJ (KE f) 2 f ≃* PSU3 2 f` (`f ≥ 2`). -/
def psu3Equiv (hf : 2 ≤ f) : PSUJ (KE f) 2 f ≃* CFSG.Open.PSU3 2 f :=
  ((QuotientGroup.quotientMulEquivOfEq (ker_mkSU hf).symm).trans
    (QuotientGroup.quotientKerEquivRange (mkSU f))).trans
    (MulEquiv.subgroupCongr (range_mkSU f))

theorem psu3Equiv_proj (hf : 2 ≤ f) (x : SUJ (KE f) 2 f) :
    ((psu3Equiv hf (proj (KE f) 2 f x) : CFSG.Open.PSU3 2 f) : ProjGenLinGroup (Fin 3) (KE f)) =
      ProjGenLinGroup.mk (x : GL (Fin 3) (KE f)) := rfl

end CDCompact.HartleyCover
