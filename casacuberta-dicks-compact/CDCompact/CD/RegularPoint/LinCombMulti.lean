/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.RegularPoint.LinCombFixed

/-!
# [SC25, Lemma 9.1] for several free orbits of 2-cells

Representation form: `K` finite acyclic `G`-2-complex (`G` finite) whose 2-cells are all free, with
orbit representatives `σ j`. For every `Z : J → W` there is an equivariant `X : E → W` whose
boundary sums over the walks of the representatives are `Z j`.

## Source

The Lean statement `fixedPointDecompositionMulti` generalizes [SC25, Lemma 9.1] to several free
orbits of 2-cells, arbitrary targets
`Z j`, any representation over any commutative ring. Applied to `Ad ∘ ρ` descended to `G`
(`Criterion/CriterionA.lean`), it plays the role of [SC25, Lemma 9.1] and of
[PSC25, Lemma 6.1].
-/

open Finsupp MulAction

namespace CDCompact.Comb

open CombComplex in
/-- **Fixed-point decomposition for several free 2-cell orbits.** The Lean statement generalizes
[SC25, Lemma 9.1]: for every family `Z` of targets there is an equivariant `X : E → W`
whose signed sum over the boundary of `σ j` is `Z j`. Applied to `Ad ∘ ρ` descended to `G`, it
plays the role of [SC25, Lemma 9.1] and of [PSC25, Lemma 6.1]. -/
theorem fixedPointDecompositionMulti {G : Type} [Group G] [Finite G] (K : CombComplex G)
    [Finite K.V] [Finite K.E] [Finite K.F] (hK : K.Acyclic)
    (hfree : ∀ σ : K.F, stabilizer G σ = ⊥)
    {J : Type} (σ : J → K.F)
    (hcov : ∀ f : K.F, ∃ (j : J) (g : G), g • σ j = f)
    (hinj : ∀ (i j : J) (g : G), g • σ i = σ j → i = j)
    {k : Type} [CommRing k] {W : Type} [AddCommGroup W] [Module k W]
    (ρ : Representation k G W) (Z : J → W) :
    ∃ X : K.E → W, (∀ (g : G) (e : K.E), X (g • e) = ρ g (X e)) ∧
      (∀ e, X e ∈ fixedSub ρ (stabilizer G e)) ∧
      ∀ j : J, ((K.walk (σ j)).map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1).sum = Z j := by
  classical
  haveI : Fintype G := Fintype.ofFinite G
  haveI : Finite J := Finite.of_injective σ (fun i j h => hinj i j 1 (by simpa using h))
  haveI : Fintype J := Fintype.ofFinite J
  have hd3 : Function.Injective (K.d 3) := by
    rw [injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨w, -, hw⟩ := hK 3 z Submodule.mem_top hz
    have : w = 0 := Finsupp.ext fun a => (a : PEmpty).elim
    rw [this] at hw
    simpa using hw.symm
  have hex : ∀ x : K.E →₀ ℤ, K.d 2 x = 0 ↔ x ∈ (K.d 3).toAddMonoidHom.range := by
    intro x
    constructor
    · intro hx
      obtain ⟨w, -, hw⟩ := hK 2 x Submodule.mem_top hx
      exact ⟨w, hw⟩
    · rintro ⟨w, rfl⟩
      exact K.dd 2 w
  obtain ⟨r, hr⟩ := AddMonoidHom.exists_leftInverse_of_exact (M := K.F →₀ ℤ) (N := K.E →₀ ℤ)
    (P := K.V →₀ ℤ)
    (K.d 3).toAddMonoidHom (K.d 2).toAddMonoidHom hd3 hex
  let lam : J → (K.E →₀ ℤ) →+ ℤ := fun j => (Finsupp.applyAddHom (σ j)).comp r
  have hlam : ∀ (j : J) (σ' : K.F),
      lam j (K.d 3 (Finsupp.single σ' 1)) = if σ' = σ j then 1 else 0 := by
    intro j σ'
    have h1 : r (K.d 3 (Finsupp.single σ' 1)) = Finsupp.single σ' 1 :=
      DFunLike.congr_fun hr (Finsupp.single σ' 1)
    show (Finsupp.applyAddHom (σ j)) (r ((K.d 3).toAddMonoidHom (Finsupp.single σ' 1))) = _
    rw [show (K.d 3).toAddMonoidHom (Finsupp.single σ' 1) = K.d 3 (Finsupp.single σ' 1) from rfl, h1]
    simp [Finsupp.single_apply, eq_comm]
  let X : K.E → W := fun e =>
    ∑ j : J, ∑ g : G, lam j (Finsupp.single (g⁻¹ • e) 1) • ρ g (Z j)
  have hxeq : ∀ (g : G) (e : K.E), X (g • e) = ρ g (X e) := by
    intro h e
    show (∑ j : J, ∑ g : G, lam j (Finsupp.single (g⁻¹ • h • e) 1) • ρ g (Z j)) =
      ρ h (∑ j : J, ∑ g : G, lam j (Finsupp.single (g⁻¹ • e) 1) • ρ g (Z j))
    simp only [map_sum, map_zsmul]
    refine Finset.sum_congr rfl fun j _ => ?_
    refine (Fintype.sum_equiv (Equiv.mulLeft h) _ _ (fun x => ?_)).symm
    simp [mul_smul, mul_inv_rev, map_mul]
  refine ⟨X, hxeq, ?_, ?_⟩
  · intro e
    rw [fixedSub, Submodule.mem_iInf]
    intro h
    rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]
    have := hxeq h e
    rw [mem_stabilizer_iff.1 h.2] at this
    exact this.symm
  · have hlist : ∀ l : List (K.E × Bool),
        (l.map fun p => (if p.2 then (1 : ℤ) else -1) • X p.1).sum =
        ∑ j : J, ∑ g : G, lam j (CDCompact.Smith.act ℤ g⁻¹ (walkChain l)) • ρ g (Z j) := by
      intro l
      induction l with
      | nil => simp [walkChain]
      | cons p l ih =>
        rw [List.map_cons, List.sum_cons, ih]
        obtain ⟨e, b⟩ := p
        simp only [walkChain, map_add, add_smul, Finset.sum_add_distrib]
        congr 1
        · cases b <;> simp [X, Finset.smul_sum]
    intro i
    rw [hlist]
    have hg : ∀ (j : J) (g : G), lam j (CDCompact.Smith.act ℤ g⁻¹ (walkChain (K.walk (σ i)))) =
        if j = i ∧ g = 1 then 1 else 0 := by
      intro j g
      have e1 : CDCompact.Smith.act ℤ g⁻¹ (walkChain (K.walk (σ i))) =
          K.d 3 (Finsupp.single (g⁻¹ • σ i) 1) := by
        rw [← K.walkChain_map, ← K.smul_walk, d_three_single, one_smul]
      rw [e1, hlam]
      by_cases hji : j = i
      · subst hji
        by_cases hg1 : g = 1
        · subst hg1; simp
        · have : g⁻¹ • σ j ≠ σ j := fun h => hg1 (by
            have h2 : g⁻¹ ∈ stabilizer G (σ j) := mem_stabilizer_iff.2 h
            rw [hfree] at h2
            simpa using h2)
          simp [this, hg1]
      · have : g⁻¹ • σ i ≠ σ j := fun h => hji (hinj i j _ h).symm
        simp [this, hji]
    simp only [hg, ite_smul, one_smul, zero_smul]
    rw [Finset.sum_eq_single i]
    · simp
    · intro j _ hj; simp [hj]
    · simp

end CDCompact.Comb
