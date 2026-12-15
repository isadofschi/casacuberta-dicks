/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S4.CombOSB
import CDCompact.OS.S4.Core

/-!
# [OS02, Prop. 4.4] for combinatorial `G`-2-complexes

If `G ≠ 1` acts essentially on an acyclic combinatorial `G`-2-complex `K`, there is a simple
normal subgroup `L ⊴ G` with `K^L = ∅` and `C_G(L) = 1`. Proof: `OSCore.prop44_core`, with
`Fix = K.HasFixed`, Lemma 4.3 (`lemma43a`, `lemma43b`) and Theorem B (`oliverSegevB`).
-/

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G}

lemma hasFixed_map_conj (g : G) {H : Subgroup G} (h : K.HasFixed H) :
    K.HasFixed (H.map (MulAut.conj g).toMonoidHom) := by
  obtain ⟨v, hv⟩ := h
  refine ⟨g • v, fun x hx => ?_⟩
  obtain ⟨h, hh, rfl⟩ := Subgroup.mem_map.mp hx
  have e : (MulAut.conj g).toMonoidHom h = g * h * g⁻¹ := rfl
  rw [e, mul_smul, mul_smul, inv_smul_smul, hv h hh]

variable [Finite G]

lemma fixAxioms (hK : K.Acyclic) : OSCore.FixAxioms K.HasFixed where
  anti h := hasFixed_mono h
  conj g _ h := hasFixed_map_conj g h
  sup hHK hH hM := lemma43a hK hHK hH hM
  centralizer H hH := lemma43b hK H hH
  bot := hasFixed_bot hK

/-- **[OS02, Prop. 4.4], combinatorial form.** -/
theorem prop44 [Nontrivial G] (hK : K.Acyclic) (hess : K.Essential) :
    ∃ L : Subgroup G, L.Normal ∧ IsSimpleGroup L ∧ ¬ K.HasFixed L ∧
      Subgroup.centralizer (L : Set G) = ⊥ := by
  obtain ⟨-, habove, hiff⟩ := oliverSegevB hK
  have hN := hiff.mp hess
  refine OSCore.prop44_core (fixAxioms hK) fun M hMn hMf => ?_
  by_contra hM
  exact habove M hMn (hN ▸ bot_lt_iff_ne_bot.mpr hM) hMf

end CDCompact.Comb.CombComplex
