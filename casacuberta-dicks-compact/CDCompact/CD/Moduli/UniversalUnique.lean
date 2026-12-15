/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.Topology
import CDCompact.CD.Moduli.Defs
import CDCompact.CD.Presentation.Consequences
import CDCompact.Shared.LinearAlgebra.UnitaryGroup
import CDCompact.Shared.RepresentationTheory.Unitary

/-!
# Uniqueness of the universal point ([SC25, Prop. 5.5])

`BrownData.universalIsUnique`, by character theory
(`Matrix.UnitaryGroup.exists_conj_of_trace_eq`) and Schur's lemma in the given form.

## Source

[SC25, Prop. 5.5]. The hypothesis "every element fixes a vertex" is stated as "every element is
conjugate into a vertex group", the form [PSC25, §5] needs for `Ĝ`.
-/

open Matrix CDCompact

namespace BrownData

variable {G : Type} [Group G] {D : BrownData.{0, 0, 0} G}

/-- **[SC25, Prop. 5.5], uniqueness of the universal point.** Let `G` be finite, `ρ₀ : G → U(m)`,
`φ` onto, and suppose (a) every element of `G` is conjugate into some vertex group (in [SC25]: every
element fixes a vertex) and (b) `ρ₀` restricted to `G_{v₀}` is irreducible, in Schur's form: the
matrices commuting with `ρ₀(G_{v₀})` are scalar. Then `p(𝟙)` is the only point of `M̄` with
universal representation.

Proof route: `ρ_τ = ρ̃ ∘ φ` (`isUniversal_iff_factors`); by (a) `ρ̃` and `ρ₀` have the same
character (`repr_ι`), so they are conjugate (Mathlib `FDRep` character theory); on `G_{v₀}` they
agree (`tauV_root`), so by (b) the conjugating matrix is scalar and `ρ̃ = ρ₀`; then
`ρ_τ = ρ_𝟙` (`repr_one`) and `repr_eq_repr_iff`. -/
theorem universalIsUnique {m : ℕ} (ρU : G →* U m) :
    Finite G → Function.Surjective D.φ →
    (∀ g : G, ∃ (v : D.V) (a : G), a * g * a⁻¹ ∈ D.Gv v) →
    (∀ A : Matrix (Fin m) (Fin m) ℂ,
      (∀ g ∈ D.Gv D.root,
        A * (ρU g : Matrix (Fin m) (Fin m) ℂ) = (ρU g : Matrix (Fin m) (Fin m) ℂ) * A) →
      ∃ z : ℂ, A = z • (1 : Matrix (Fin m) (Fin m) ℂ)) →
    ∀ τ : D.Moduli ρU, D.IsUniversal (D.repr ρU τ) →
      moduliBarMk τ = moduliBarMk (1 : D.Moduli ρU) := by
  intro hfin hφ hconj hirr τ hτ
  obtain ⟨ρ', hρ'⟩ := (D.isUniversal_iff_factors hφ _).1 hτ
  have hρ'ι : ∀ (v : D.V) (a : D.Gv v), ρ' (a : G) =
      (D.tauV ρU τ v)⁻¹ * ρU (a : G) * D.tauV ρU τ v := by
    intro v a
    have := congrArg (fun f => f (D.ι v a)) hρ'
    simp only [MonoidHom.comp_apply, φ_ι, repr_ι] at this
    exact this
  -- equal characters
  have htr : ∀ g, Matrix.trace (ρU g : Matrix (Fin m) (Fin m) ℂ) =
      Matrix.trace (ρ' g : Matrix (Fin m) (Fin m) ℂ) := by
    intro g
    obtain ⟨v, a, ha⟩ := hconj g
    have h1 : ρ' (a * g * a⁻¹) = (D.tauV ρU τ v)⁻¹ * ρU (a * g * a⁻¹) * D.tauV ρU τ v :=
      hρ'ι v ⟨_, ha⟩
    have h2 : Matrix.trace (ρ' (a * g * a⁻¹) : Matrix (Fin m) (Fin m) ℂ) =
        Matrix.trace (ρU (a * g * a⁻¹) : Matrix (Fin m) (Fin m) ℂ) := by
      rw [h1]
      have := Matrix.UnitaryGroup.trace_conj (D.tauV ρU τ v)⁻¹ (ρU (a * g * a⁻¹))
      rwa [inv_inv] at this
    have h3 : ∀ f : G →* U m, Matrix.trace (f (a * g * a⁻¹) : Matrix (Fin m) (Fin m) ℂ) =
        Matrix.trace (f g : Matrix (Fin m) (Fin m) ℂ) := by
      intro f
      rw [map_mul, map_mul, map_inv]
      exact Matrix.UnitaryGroup.trace_conj (f a) (f g)
    rw [← h3 ρU, ← h3 ρ', h2]
  obtain ⟨P, Q, hPQ, hP⟩ := Matrix.UnitaryGroup.exists_conj_of_trace_eq ρU ρ' htr
  -- on the root vertex group the two agree
  have hroot : ∀ g ∈ D.Gv D.root, ρ' g = ρU g := by
    intro g hg
    have := hρ'ι D.root ⟨g, hg⟩
    simpa using this
  have hcomm : ∀ g ∈ D.Gv D.root,
      P * (ρU g : Matrix (Fin m) (Fin m) ℂ) = (ρU g : Matrix (Fin m) (Fin m) ℂ) * P := by
    intro g hg; rw [hP g, hroot g hg]
  obtain ⟨z, hz⟩ := hirr P hcomm
  have hρeq : ρ' = ρU := by
    by_cases hz0 : z = 0
    · subst hz0
      have h10 : (1 : Matrix (Fin m) (Fin m) ℂ) = 0 := by
        rw [← hPQ, hz]; simp
      ext g : 1
      apply Subtype.ext
      have : ∀ A : Matrix (Fin m) (Fin m) ℂ, A = 0 := fun A => by
        rw [← mul_one A, h10, mul_zero]
      rw [this (ρ' g : Matrix (Fin m) (Fin m) ℂ), this (ρU g : Matrix (Fin m) (Fin m) ℂ)]
    · ext g : 1
      apply Subtype.ext
      have := hP g
      rw [hz, smul_mul_assoc, one_mul, mul_smul_comm, mul_one] at this
      exact (smul_right_injective _ hz0 this).symm
  have hrepr : D.repr ρU τ = D.repr ρU (1 : D.Moduli ρU) := by
    rw [← hρ', hρeq, repr_one]
  obtain ⟨α, hα⟩ := (repr_eq_repr_iff 1 τ).1 hrepr.symm
  exact (moduliBarMk_eq_iff.2 ⟨α, hα⟩)

end BrownData
