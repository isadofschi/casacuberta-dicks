/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.AlgebraicTopology.Cohomology.Cup.Basic
import TauCeti.AlgebraicTopology.Cohomology.Kunneth

/-!
# Gerstenhaber–Rothaus: interface

Degreewise rational singular cohomology, the cup product, decomposables and pullbacks. There is
no graded-ring packaging: the Nakayama route only needs `Dec`.
-/

namespace CDCompact.GR

open CategoryTheory MonoidalCategory

/-- `H^d(X; ℚ)`, ℚ-algebra coefficients. -/
noncomputable abbrev HQ (X : TopCat.{0}) (d : ℕ) : ModuleCat ℚ :=
  X.singularCohomology (𝟙_ (ModuleCat.{0} ℚ)) ℚ (𝟙_ (ModuleCat.{0} ℚ)) d

/-- Cup product `H^p × H^q → H^d`, `p + q = d`. -/
noncomputable abbrev cupQ (X : TopCat.{0}) (p q d : ℕ) (h : p + q = d) :=
  X.singularCup ℚ (λ_ (𝟙_ (ModuleCat.{0} ℚ))).inv (λ_ (𝟙_ (ModuleCat.{0} ℚ))).hom p q d h

/-- Decomposables of degree `d`. -/
noncomputable def Dec (X : TopCat.{0}) (d : ℕ) : Submodule ℚ (HQ X d) :=
  Submodule.span ℚ {z | ∃ p q, ∃ h : p + q = d, 0 < p ∧ 0 < q ∧
    ∃ a b, z = cupQ X p q d h a b}

/-- Pullback, as a linear map. -/
noncomputable abbrev pb {X Y : TopCat.{0}} (f : X ⟶ Y) (d : ℕ) :
    HQ Y d →ₗ[ℚ] HQ X d :=
  (TopCat.singularCohomologyMap (R := 𝟙_ (ModuleCat.{0} ℚ)) (k := ℚ) (M := 𝟙_ (ModuleCat.{0} ℚ)) f d).hom

/-- Finite type over ℚ. -/
def FiniteTypeQ (X : TopCat.{0}) : Prop := ∀ p, Module.Finite ℚ
  (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℚ) p).obj
    (𝟙_ (ModuleCat.{0} ℚ))).obj X)

end CDCompact.GR
