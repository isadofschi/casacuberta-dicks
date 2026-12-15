/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms

/-!
# Normal subgroups with trivial centralizer: `G/L ↪ Out(L)`

For `L ⊴ G`, conjugation gives `G →* MulAut L` (`MulAut.conjNormal`), with kernel `C_G(L)`;
`L` maps into `Inn(L)`, and an element acting as an inner automorphism lies in `L · C_G(L)`.
Composing with `MulAut L → Out(L)` (the vendored `Outer L = MulAut L ⧸ inner L`) gives
`Subgroup.toOuter L : G →* Out(L)` and, when `C_G(L) = 1`, an injection
`Subgroup.quotientToOuter L : G/L ↪ Out(L)`. Consequently `G/L` is solvable when `Out(L)` (or
`Aut(L)`) is.
-/

namespace Subgroup

open CFSG.ComponentClassification.OuterAutomorphisms

variable {G : Type*} [Group G]

/-- Conjugation by an element of `L` is an inner automorphism of `L`. -/
lemma conjNormal_mem_inner (L : Subgroup G) [L.Normal] (l : L) :
    MulAut.conjNormal (l : G) ∈ inner L := by
  show MulAut.conjNormal (l : G) ∈ (MulAut.conj : L →* MulAut L).range
  refine ⟨l, MulEquiv.ext fun h => Subtype.ext ?_⟩
  simp [MulAut.conjNormal_apply]

/-- The conjugation map `G → Out(L)`. -/
noncomputable def toOuter (L : Subgroup G) [L.Normal] : G →* Outer L :=
  (QuotientGroup.mk' (inner L)).comp MulAut.conjNormal

lemma le_ker_toOuter (L : Subgroup G) [L.Normal] : L ≤ (toOuter L).ker := fun l hl => by
  rw [MonoidHom.mem_ker, toOuter, MonoidHom.comp_apply, QuotientGroup.mk'_apply,
    QuotientGroup.eq_one_iff]
  exact conjNormal_mem_inner L ⟨l, hl⟩

lemma ker_toOuter_le (L : Subgroup G) [L.Normal]
    (hc : Subgroup.centralizer (L : Set G) = ⊥) : (toOuter L).ker ≤ L := fun g hg => by
  rw [MonoidHom.mem_ker, toOuter, MonoidHom.comp_apply, QuotientGroup.mk'_apply,
    QuotientGroup.eq_one_iff] at hg
  obtain ⟨l, hl⟩ := (show MulAut.conjNormal g ∈ (MulAut.conj : L →* MulAut L).range from hg)
  have hmem : (l : G)⁻¹ * g ∈ Subgroup.centralizer (L : Set G) := by
    rw [Subgroup.mem_centralizer_iff]
    intro h hh
    have e := congrArg (fun f : MulAut L => ((f ⟨h, hh⟩ : L) : G)) hl
    simp only [MulAut.conj_apply, MulAut.conjNormal_apply, Subgroup.coe_mul,
      Subgroup.coe_inv] at e
    calc h * ((l : G)⁻¹ * g) = (l : G)⁻¹ * ((l : G) * h * (l : G)⁻¹) * g := by group
      _ = (l : G)⁻¹ * (g * h * g⁻¹) * g := by rw [e]
      _ = (l : G)⁻¹ * g * h := by group
  rw [hc, Subgroup.mem_bot, inv_mul_eq_one] at hmem
  rw [← hmem]
  exact l.2

/-- The injection `G/L ↪ Out(L)` for `C_G(L) = 1`. -/
noncomputable def quotientToOuter (L : Subgroup G) [L.Normal] : G ⧸ L →* Outer L :=
  QuotientGroup.lift L (toOuter L) (le_ker_toOuter L)

lemma quotientToOuter_injective (L : Subgroup G) [L.Normal]
    (hc : Subgroup.centralizer (L : Set G) = ⊥) : Function.Injective (quotientToOuter L) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro q hq
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
  rw [MonoidHom.mem_ker, quotientToOuter, QuotientGroup.lift_mk] at hq
  rw [Subgroup.mem_bot, QuotientGroup.eq_one_iff]
  exact ker_toOuter_le L hc hq

/-- **`C_G(L) = 1` and `Out(L)` solvable ⇒ `G/L` solvable.** -/
theorem isSolvable_quotient_of_centralizer_eq_bot (L : Subgroup G) [L.Normal]
    (hc : Subgroup.centralizer (L : Set G) = ⊥) (hO : Group.IsSolvable (Outer L)) :
    Group.IsSolvable (G ⧸ L) :=
  haveI := hO
  Group.isSolvable_of_isSolvable_injective (quotientToOuter_injective L hc)

/-- If `C_G(L) = 1` then `G` embeds in `Aut(L)`: `MulAut.conjNormal` is injective. -/
lemma conjNormal_injective_of_centralizer_eq_bot (L : Subgroup G) [L.Normal]
    (hc : Subgroup.centralizer (L : Set G) = ⊥) :
    Function.Injective (MulAut.conjNormal : G →* MulAut L) := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff, ← hc]
  intro g hg
  rw [Subgroup.mem_centralizer_iff]
  intro h hh
  have e := congrArg (fun f : MulAut L => ((f ⟨h, hh⟩ : L) : G)) hg
  simp only [MulAut.conjNormal_apply, MulAut.one_apply] at e
  calc h * g = g * h * g⁻¹ * g := by rw [e]
    _ = g * h := by group

/-- **`C_G(L) = 1` and `Aut(L)` solvable ⇒ `G/L` solvable.** -/
theorem isSolvable_quotient_of_centralizer_eq_bot_of_mulAut (L : Subgroup G) [L.Normal]
    (hc : Subgroup.centralizer (L : Set G) = ⊥) (hA : Group.IsSolvable (MulAut L)) :
    Group.IsSolvable (G ⧸ L) :=
  haveI := hA
  haveI : Group.IsSolvable G :=
    Group.isSolvable_of_isSolvable_injective (conjNormal_injective_of_centralizer_eq_bot L hc)
  Group.isSolvable_of_surjective (QuotientGroup.mk'_surjective L)

end Subgroup
