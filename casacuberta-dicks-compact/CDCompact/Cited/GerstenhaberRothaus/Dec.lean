/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.GerstenhaberRothaus.Defs
import TauCeti.AlgebraicTopology.Cohomology.Point

/-!
# Gerstenhaber–Rothaus: decomposables and graded Nakayama

* `CDCompact.GR.cupQ_pb`: naturality of `cupQ`.
* `CDCompact.GR.pb_mem_Dec`: pullbacks preserve decomposables.
* `CDCompact.GR.pb_eq_zero_of_const`: a constant map is zero in positive degrees.
* `CDCompact.GR.surjective_pb_of_le_range_sup_Dec`: graded Nakayama (N1).
-/

namespace CDCompact.GR

open CategoryTheory MonoidalCategory

/-- Naturality of the rational cup product. -/
theorem cupQ_pb {X Y : TopCat.{0}} (f : X ⟶ Y) (p q d : ℕ) (h : p + q = d)
    (a : HQ Y p) (b : HQ Y q) :
    cupQ X p q d h (pb f p a) (pb f q b) = pb f d (cupQ Y p q d h a b) :=
  TopCat.singularCup_naturality f ℚ _ _ p q d h a b

theorem pb_comp {X Y Z : TopCat.{0}} (f : X ⟶ Y) (g : Y ⟶ Z) (d : ℕ) (z : HQ Z d) :
    pb (f ≫ g) d z = pb f d (pb g d z) := by
  simp [pb, TopCat.singularCohomologyMap_comp]

theorem pb_id (X : TopCat.{0}) (d : ℕ) (z : HQ X d) : pb (𝟙 X) d z = z := by
  simp [pb, TopCat.singularCohomologyMap_id]

theorem cupQ_mem_Dec (X : TopCat.{0}) {p q d : ℕ} (h : p + q = d) (hp : 0 < p) (hq : 0 < q)
    (a : HQ X p) (b : HQ X q) : cupQ X p q d h a b ∈ Dec X d :=
  Submodule.subset_span ⟨p, q, h, hp, hq, a, b, rfl⟩

/-- Pullbacks preserve decomposables. -/
theorem Dec_le_comap {X Y : TopCat.{0}} (f : X ⟶ Y) (d : ℕ) :
    Dec Y d ≤ (Dec X d).comap (pb f d) := by
  refine Submodule.span_le.2 ?_
  rintro _ ⟨p, q, h, hp, hq, a, b, rfl⟩
  change pb f d (cupQ Y p q d h a b) ∈ Dec X d
  rw [← cupQ_pb]
  exact cupQ_mem_Dec X h hp hq _ _

theorem pb_mem_Dec {X Y : TopCat.{0}} (f : X ⟶ Y) {d : ℕ} {z : HQ Y d} (hz : z ∈ Dec Y d) :
    pb f d z ∈ Dec X d :=
  Dec_le_comap f d hz

/-- A constant map induces zero on positive-degree cohomology. -/
theorem pb_eq_zero_of_const {X Y : TopCat.{0}} (f : X ⟶ Y) (hf : ∃ y, ∀ x, f x = y)
    {d : ℕ} (hd : d ≠ 0) : pb f d = 0 := by
  obtain ⟨y, hy⟩ := hf
  have hnull : f.hom.Nullhomotopic := by
    refine ⟨y, ?_⟩
    have : f.hom = ContinuousMap.const X y := by ext x; exact hy x
    rw [this]
  rw [pb, TopCat.singularCohomologyMap_eq_zero_of_nullhomotopic hnull hd]
  rfl

/-- **Graded Nakayama (N1).** If in every positive degree `H^d(X)` is spanned by the range of
`f^*` and the decomposables, then `f^*` is onto in every positive degree. -/
theorem surjective_pb_of_le_range_sup_Dec {X : TopCat.{0}} (f : X ⟶ X)
    (h : ∀ d, 0 < d → ⊤ ≤ LinearMap.range (pb f d) ⊔ Dec X d) :
    ∀ d, 0 < d → Function.Surjective (pb f d) := by
  intro d
  induction d using Nat.strong_induction_on with
  | _ d ih =>
    intro hd
    have hDec : Dec X d ≤ LinearMap.range (pb f d) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨p, q, hpq, hp, hq, a, b, rfl⟩
      obtain ⟨a', rfl⟩ := ih p (by omega) hp a
      obtain ⟨b', rfl⟩ := ih q (by omega) hq b
      exact ⟨cupQ X p q d hpq a' b', (cupQ_pb f p q d hpq a' b').symm⟩
    rw [← LinearMap.range_eq_top]
    exact top_le_iff.1 ((h d hd).trans (sup_le le_rfl hDec))

end CDCompact.GR
