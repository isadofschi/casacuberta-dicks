/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.FigureChoices
import CDCompact.Shared.AlgebraicTopology.CombComplex.Comap

/-!
# Choices for the `Ĝ`-graph ([PSC25, §3])

`G = PSL₂(q)`, `q ≡ 5, 13 mod 24`, and `Ĝ = SL₂(q)` acts on `XOS(G)` through `π : Ĝ ↠ G`.

* `AssembleCCore.comapChoices π hπ c`: Brown choices for `K.comap π` from choices `c` for `K`
  (same vertices, edges, tree; `g_e` lifted along `π`, `1` lifted to `1`);
  `comapChoices_Gv`, `comapChoices_Ge`: the stabilizers are the preimages.
* `OSExamples.tree13`, `OSExamples.tree5` and `OSExamples.figureChoices_odd_13`,
  `OSExamples.figureChoices_odd_5`: the trees and choices of [PSC25, §3] on the patterns of
  [SC25, Prop. 3.10], built with the machinery of `CD/OSGraph/FigureChoices.lean`.

## Source

[PSC25, §3]: `Ĝ = SL₂(q)` acting on `XOS(G)` through `π : Ĝ ↠ G`, and the trees for
`q ≡ 13, 5 mod 24`. The choices for `Ĝ` are lifted from those for `G` (`comapChoices`), since
the action of `Ĝ` is not faithful.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mul)
open MulAction Quiver IsGGraph

namespace CDCompact.AssembleCCore

open CDCompact.Comb CDCompact.Comb.CombComplex

noncomputable section

variable {Ĝ G : Type} [Group Ĝ] [Group G]

/-! ### Pulling back Brown choices along `π : Ĝ ↠ G` -/

open Classical in
/-- A preimage of `g`, with `1 ↦ 1`. -/
def liftG (π : Ĝ →* G) (hπ : Function.Surjective π) (g : G) : Ĝ :=
  if g = 1 then 1 else Function.surjInv hπ g

theorem map_liftG (π : Ĝ →* G) (hπ : Function.Surjective π) (g : G) :
    π (liftG π hπ g) = g := by
  unfold liftG
  split_ifs with h
  · rw [map_one, h]
  · exact Function.surjInv_eq hπ g

theorem liftG_one (π : Ĝ →* G) (hπ : Function.Surjective π) : liftG π hπ (1 : G) = 1 := by
  unfold liftG; exact if_pos rfl

/-- **Brown choices for `K.comap π`** from choices for `K` ([PSC25, §3]: `Ĝ` acts on `XOS(G)`
through `π`). -/
def comapChoices {K : CombComplex G} (π : Ĝ →* G) (hπ : Function.Surjective π)
    (c : Choices.{0, 0, 1, 0, 0} G K.GV) : Choices.{0, 0, 1, 0, 0} Ĝ (K.comap π).GV where
  V := c.V
  E := c.E
  vrep := c.vrep
  erep := c.erep
  src := c.src
  tgt := c.tgt
  g e := liftG π hπ (c.g e)
  erep_src := c.erep_src
  erep_tgt e := by
    have h := c.erep_tgt e
    show (c.erep e).tgt = π (liftG π hπ (c.g e)) • c.vrep (c.tgt e)
    rw [map_liftG]
    exact h
  vrep_exists x := by
    obtain ⟨v, a, ha⟩ := c.vrep_exists x
    obtain ⟨a', rfl⟩ := hπ a
    exact ⟨v, a', ha⟩
  vrep_unique v v' a h := c.vrep_unique v v' (π a) h
  erep_exists x := by
    obtain ⟨i, a, ha⟩ := c.erep_exists x
    obtain ⟨a', rfl⟩ := hπ a
    exact ⟨i, a', ha⟩
  erep_unique i i' a h := c.erep_unique i i' (π a) h
  root := c.root
  par := c.par
  depth := c.depth
  par_root := c.par_root
  par_isSome := c.par_isSome
  par_tgt := c.par_tgt
  par_g {v e} h := by
    show liftG π hπ (c.g e) = 1
    rw [c.par_g h, liftG_one]
  depth_lt := c.depth_lt

section ComapChoices

variable {K : CombComplex G} (π : Ĝ →* G) (hπ : Function.Surjective π)
  (c : Choices.{0, 0, 1, 0, 0} G K.GV)

theorem comapChoices_Gv (v : c.V) :
    (comapChoices π hπ c).Gv v = (c.Gv v).comap π := by
  ext g; exact Iff.rfl

theorem comapChoices_Ge (e : c.E) :
    (comapChoices π hπ c).Ge e = (c.Ge e).comap π := by
  ext g; exact Iff.rfl

theorem comapChoices_par (v : c.V) : (comapChoices π hπ c).par v = c.par v := rfl

end ComapChoices

end

end CDCompact.AssembleCCore

namespace CDCompact.OSExamples

open CDCompact.Comb CDCompact.OSChain CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-! ### Trees of [PSC25, §3] -/

/-- `η₀ : v₀ → v₁`, `η₁ : v₁ → v₂`, `η₂ : v₁ → v₃` (tree), `η₃ : v₃ → g·v₀`
(`q ≡ 13 mod 24`). -/
def tree13 : TreeData (Fin 4) (Fin 4) ![0, 1, 1, 3] ![1, 2, 3, 0] where
  root := 0
  par := ![none, some 0, some 1, some 2]
  depth := ![0, 1, 2, 2]
  par_root := rfl
  par_isSome := by decide
  par_tgt := by decide
  depth_lt := by decide

/-- `η₀ : v₀ → v₁`, `η₂ : v₁ → v₃`, `η₃ : v₃ → v₂` (tree), `η₁ : v₂ → g·v₀`
(`q ≡ 5 mod 24`). -/
def tree5 : TreeData (Fin 4) (Fin 4) ![0, 2, 1, 3] ![1, 0, 3, 2] where
  root := 0
  par := ![none, some 0, some 3, some 2]
  depth := ![0, 1, 3, 2]
  par_root := rfl
  par_isSome := by decide
  par_tgt := by decide
  depth_lt := by decide

/-! ### Choices for `q ≡ 13, 5 mod 24` -/

section Odd

variable [Finite G] {p q : ℕ} (D : PSL2OddData G p q)

/-- **Choices for `q ≡ 13 mod 24`** ([PSC25, §3]): `η₀ : v₀ → v₁` (`T`), `η₁ : v₁ → v₂` (`C₂`),
`η₂ : v₁ → v₃` (`W`), `η₃ : v₃ → g·v₀` (`Y`); tree `η₀, η₁, η₂`. -/
theorem figureChoices_odd_13 {K : CombComplex G} (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) (ht : stabilizer G vt = D.Tet)
    (hF : FigureOdd_13 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt) :
    FigureChoicesSpec K vB (oddMax D.B D.Dm D.Dp D.Tet)
      ![D.T, Subgroup.zpowers D.c, D.W, D.Y] tree13 := by
  obtain ⟨hT, hY, hW, hC⟩ := hF
  have hd : ∀ k k' : Fin 4,
      s((![0, 1, 1, 3] : Fin 4 → Fin 4) k, (![1, 2, 3, 0] : Fin 4 → Fin 4) k) =
        s((![0, 1, 1, 3] : Fin 4 → Fin 4) k', (![1, 2, 3, 0] : Fin 4 → Fin 4) k') → k = k' := by
    decide
  refine figureChoices_odd_of D tree13 hK hE hB hm hp ht ?_ fun k k' _ h => hd k k' h
  intro k; fin_cases k
  · exact hT
  · exact hC
  · exact hW.trans Sym2.eq_swap
  · exact hY.trans Sym2.eq_swap

/-- **Choices for `q ≡ 5 mod 24`** ([PSC25, §3], `q ≥ 29`): `η₀ : v₀ → v₁` (`T`), `η₂ : v₁ → v₃`
(`W`), `η₃ : v₃ → v₂` (`Y`), `η₁ : v₂ → g·v₀` (`C₂`); tree `η₀, η₂, η₃`. -/
theorem figureChoices_odd_5 {K : CombComplex G} (hK : OSCx K) {eT eW eY ec : K.E}
    (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V} (hB : stabilizer G vB = D.B)
    (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp) (ht : stabilizer G vt = D.Tet)
    (hF : FigureOdd_5 K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt) :
    FigureChoicesSpec K vB (oddMax D.B D.Dm D.Dp D.Tet)
      ![D.T, Subgroup.zpowers D.c, D.W, D.Y] tree5 := by
  obtain ⟨hT, hC, hY, hW⟩ := hF
  have hd : ∀ k k' : Fin 4,
      s((![0, 2, 1, 3] : Fin 4 → Fin 4) k, (![1, 0, 3, 2] : Fin 4 → Fin 4) k) =
        s((![0, 2, 1, 3] : Fin 4 → Fin 4) k', (![1, 0, 3, 2] : Fin 4 → Fin 4) k') → k = k' := by
    decide
  refine figureChoices_odd_of D tree5 hK hE hB hm hp ht ?_ fun k k' _ h => hd k k' h
  intro k; fin_cases k
  · exact hT
  · exact hC.trans Sym2.eq_swap
  · exact hW
  · exact hY.trans Sym2.eq_swap

end Odd

end CDCompact.OSExamples
