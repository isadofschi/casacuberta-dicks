/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.GerstenhaberRothaus.Statement
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.Topology.CWComplex.Classical.Subcomplex
import CDCompact.Cited.Howie.Main
import CDCompact.Cited.GerstenhaberRothaus.Main
import CDCompact.CD.Statement.UnitaryRep

/-!
# [SC25, Prop. 11.3] from Gerstenhaber–Rothaus and Howie

`unitaryRepExtension` ([SC25, Prop. 11.3]), with the lemmas `exponentSum_map`, `evalWord_map`.

Howie presents `π₁(C) = (π₁(A) ∗ F(n)) / ⟨⟨w₁, …, wₙ⟩⟩` with nonsingular exponent-sum matrix.
Push the `wᵢ` into `U(m) ∗ F(n)` along `ρ : π₁(A) → U(m)`; exponent sums are unchanged
(`exponentSum_map`). Gerstenhaber–Rothaus gives `x : Fin n → U(m)` solving the system, and
`ψ = [ρ, x] : π₁(A) ∗ F(n) → U(m)` kills every `wᵢ` (`evalWord_map`). It descends to `π₁(C)` and
extends `ρ`, so it is nontrivial when `ρ` is.

## Source

[SC25, Prop. 11.3], from Gerstenhaber–Rothaus and Howie as in [SC25].
-/

namespace CDCompact

variable {K : Type} [Group K] {m n : ℕ}

/-- Pushing a word along `ρ` does not change its exponent sums. -/
lemma exponentSum_map (ρ : K →* U m) (w : Monoid.Coprod K (FreeGroup (Fin n))) (j : Fin n) :
    exponentSum (Monoid.Coprod.map ρ (MonoidHom.id _) w) j = exponentSumOf w j := by
  have hcomp : (Monoid.Coprod.lift (1 : U m →* Multiplicative (Fin n → ℤ))
      (FreeGroup.lift fun i => Multiplicative.ofAdd (Pi.single i (1 : ℤ)))).comp
        (Monoid.Coprod.map ρ (MonoidHom.id _)) =
      Monoid.Coprod.lift (1 : K →* Multiplicative (Fin n → ℤ))
        (FreeGroup.lift fun i => Multiplicative.ofAdd (Pi.single i (1 : ℤ))) := by
    apply Monoid.Coprod.hom_ext
    · ext γ; simp
    · ext i; simp
  unfold exponentSum exponentSumOf
  rw [← MonoidHom.comp_apply, hcomp]

/-- Evaluating the pushed word is evaluating `[ρ, x]`. -/
lemma evalWord_map (ρ : K →* U m) (x : Fin n → U m) (w : Monoid.Coprod K (FreeGroup (Fin n))) :
    evalWord x (Monoid.Coprod.map ρ (MonoidHom.id _) w) =
      Monoid.Coprod.lift ρ (FreeGroup.lift x) w := by
  rw [← MonoidHom.comp_apply]
  congr 1
  apply Monoid.Coprod.hom_ext
  · ext γ; simp [evalWord]
  · ext i; simp [evalWord]

open Topology in
/-- **Extension of unitary representations** ([SC25, Prop. 11.3]), from Gerstenhaber–Rothaus
(`gerstenhaberRothausU`) and Howie (`howieSystem`). If `A` is an acyclic subcomplex of a finite
acyclic 2-complex `C` and `π₁(A)` has a nontrivial unitary representation, so does `π₁(C)`. (The
source also gives compatibility with `π₁(A) → π₁(C)`; only nontriviality is used.) -/
theorem unitaryRepExtension (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
    [RelCWComplex.Finite C] (A : CWComplex.Subcomplex C) (hdim : DimLE C 2) (hac : IsAcyclic C)
    (hAac : IsAcyclic (A : Set X)) (hA : HasNontrivialUnitaryRep (A : Set X)) :
    HasNontrivialUnitaryRep C := by
  obtain ⟨m, x₀, ρ, hρ⟩ := hA
  have hAC : (A : Set X) ⊆ C := A.subset_complex
  obtain ⟨n, w, e, hdet, -⟩ := howieSystem X C A hAC x₀ hdim hac hAac
  let w' := fun i => Monoid.Coprod.map ρ (MonoidHom.id _) (w i)
  have hdet' : (Matrix.of fun i j => (exponentSum (w' i) j : ℚ)).det ≠ 0 := by
    simpa only [w', exponentSum_map] using hdet
  obtain ⟨x, hx⟩ := gerstenhaberRothausU m n w' hdet'
  let ψ := Monoid.Coprod.lift ρ (FreeGroup.lift x)
  have hψ : Subgroup.normalClosure (Set.range w) ≤ ψ.ker := by
    refine Subgroup.normalClosure_le_normal ?_
    rintro _ ⟨i, rfl⟩
    show ψ (w i) = 1
    rw [← evalWord_map]
    exact hx i
  let ψ' := QuotientGroup.lift _ ψ hψ
  obtain ⟨γ, hγ⟩ : ∃ γ, ρ γ ≠ 1 := by
    by_contra h
    push_neg at h
    exact hρ (MonoidHom.ext h)
  refine ⟨m, Set.inclusion hAC x₀, ψ'.comp e.symm.toMonoidHom, fun h => hγ ?_⟩
  have h1 := DFunLike.congr_fun h (e (QuotientGroup.mk (Monoid.Coprod.inl γ)))
  simpa [ψ', ψ] using h1

end CDCompact
