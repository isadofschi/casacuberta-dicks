/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Criterion.CriterionA
import CDCompact.CD.Dimension.DimModuli

/-!
# The criterion, part B: the dimension count

* `charNorm ρ L = ⟨χ|_L, χ|_L⟩` (instance-free form, `Nat.card` and `finsum`);
* `dimCent_UL_eq_one_of_charNorm`: `⟨χ|_L, χ|_L⟩ = 1 ⇒ dim C(ρ(L)) = 1`;
* `finrank_moduli_sub_gauge`: `dim M − dim ℋ = k · m²` for the moduli of `K.comap π`, `k` the number
  of 2-cell orbits;
* `finrank_quotientModel_eq`, `finrank_pi_ULModel`: both sides of the degree have dimension `k m²`.

## Source

The dimension count of [SC25, Prop. 8.3] as used in [SC25, §11], and in [PSC25, §5] for 2-cell
stabilizers `ker π`; irreducibility as in [SC25, Lemma 7.5].
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
  CDCompact.Criterion.ULShortcut
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

open MulAction IsGGraph CDCompact.Comb CDCompact.Comb.CombComplex TauCeti

namespace CDCompact.Criterion

noncomputable section

set_option synthInstance.maxHeartbeats 400000

variable {Ĝ G : Type} [Group Ĝ] [Group G] {m : ℕ}

/-- `⟨χ|_L, χ|_L⟩ = |L|⁻¹ ∑_{g ∈ L} χ(g) χ(g)̄` for `χ = tr ∘ ρ`, in instance-free form. -/
def charNorm (ρ : Ĝ →* U m) (L : Subgroup Ĝ) : ℂ :=
  (Nat.card L : ℂ)⁻¹ *
    ∑ᶠ g : L, Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ) *
      star (Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ))

lemma charNorm_eq (ρ : Ĝ →* U m) (L : Subgroup Ĝ) [Fintype L] :
    charNorm ρ L = (Fintype.card L : ℂ)⁻¹ *
      ∑ g : L, Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ) *
        star (Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)) := by
  rw [charNorm, Nat.card_eq_fintype_card, finsum_eq_sum_of_fintype]

lemma dimCent_UL_eq_one_of_charNorm (ρ : Ĝ →* U m) (L : Subgroup Ĝ) [Finite L]
    (h : charNorm ρ L = 1) : Comb.dimCent (ULI m) (toUL ρ) L = 1 := by
  haveI : Fintype L := Fintype.ofFinite L
  have h1 := dimCent_UL_eq_charNorm ρ L
  rw [← charNorm_eq, h] at h1
  exact_mod_cast h1

lemma scalar_of_charNorm (ρ : Ĝ →* U m) (L : Subgroup Ĝ) [Finite L] (h : charNorm ρ L = 1) :
    ∀ A : Matrix (Fin m) (Fin m) ℂ,
      (∀ g ∈ L, A * (ρ g : Matrix (Fin m) (Fin m) ℂ) = (ρ g : Matrix (Fin m) (Fin m) ℂ) * A) →
      ∃ z : ℂ, A = z • (1 : Matrix (Fin m) (Fin m) ℂ) := by
  haveI : Fintype L := Fintype.ofFinite L
  exact scalar_of_charNorm_eq_one ρ L (by rw [← charNorm_eq]; exact h)

/-- **The dimension count.** -/
theorem finrank_moduli_sub_gauge [Finite Ĝ] [Finite G] (K : CombComplex G)
    [Finite K.V] [Finite K.E] [Finite K.F] (hK : K.Acyclic)
    (hfree : ∀ f : K.F, stabilizer G f = ⊥)
    (π : Ĝ →* G) (hπ : Function.Surjective π)
    (c : Choices.{0, 0, 1, 0, 0} Ĝ (K.comap π).GV)
    [Fintype c.toBrownData.E] [Fintype c.toBrownData.V]
    (ρ : Ĝ →* U m) (hsc : ∀ g ∈ π.ker, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1)
    (htop : charNorm ρ ⊤ = 1) (hroot : charNorm ρ (c.Gv c.root) = 1) :
    (Module.finrank ℝ (∀ e : c.toBrownData.E, BrownData.EdgeModel (ULI m) (toUL ρ) e) : ℤ) -
        Module.finrank ℝ (BrownData.GaugeModel c.toBrownData (ULI m) (toUL ρ)) =
      Nat.card (orbitRel.Quotient G K.F) * (m ^ 2 : ℕ) := by
  have h := BrownData.dimModuliGeneric c.toBrownData (ULI m) (toUL ρ) (K.comap π)
    inferInstance c.isBrownDataFor hK
  rw [h]
  have hF : ∀ q : orbitRel.Quotient Ĝ (K.comap π).F,
      (Comb.dimCent (ULI m) (toUL ρ) (stabilizer Ĝ q.out) : ℤ) = (m ^ 2 : ℕ) := by
    intro q
    have hst : stabilizer Ĝ q.out = π.ker := by
      have e1 := stabilizer_comap_F K π q.out
      refine e1.trans ?_
      have h0 : stabilizer G (show K.F from q.out) = ⊥ := hfree _
      refine (congrArg (Subgroup.comap π) h0).trans ?_
      ext g
      simp
    rw [hst, dimCent_UL_of_scalar ρ π.ker hsc]
  rw [finsum_congr hF, TauCeti.finsum_const, nsmul_eq_mul, card_orbits_comap_F K π hπ]
  have h1 : Comb.dimCent (ULI m) (toUL ρ) (c.toBrownData.Gv c.toBrownData.root) = 1 :=
    dimCent_UL_eq_one_of_charNorm ρ (c.Gv c.root) hroot
  have h2 : Comb.dimCent (ULI m) (toUL ρ) ⊤ = 1 := dimCent_UL_eq_one_of_charNorm ρ ⊤ htop
  rw [h1, h2]
  ring

lemma finrank_pi_ULModel (k : ℕ) : Module.finrank ℝ (Fin k → ULModel m) = k * m ^ 2 := by
  rw [Module.finrank_pi_fintype]
  have : ∀ _ : Fin k, Module.finrank ℝ (ULModel m) = m ^ 2 := fun _ => finrank_ULModel m
  rw [Finset.sum_congr rfl fun i _ => this i, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, smul_eq_mul]

lemma finrank_quotientModel_eq {EK EM : Type} [NormedAddCommGroup EK] [NormedSpace ℝ EK]
    [NormedAddCommGroup EM] [NormedSpace ℝ EM] {n : ℕ}
    (h : (Module.finrank ℝ EM : ℤ) - Module.finrank ℝ EK = n) :
    Module.finrank ℝ (QuotientModel EK EM) = n := by
  rw [finrank_euclideanSpace_fin]
  omega

end

end CDCompact.Criterion
