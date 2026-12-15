/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.RegularPoint.Defs
import CDCompact.OS.S4.Thm41.CombHomDim
import CDCompact.Shared.LinearAlgebra.FreeModule.PID

/-!
# Proof of [SC25, Lemma 9.1] (`linearCombinationFixedPoints`)

A short exact sequence `0 → M → N → P` of `ℤ`-modules with `P` finitely generated and torsion free
splits on the left (`AddMonoidHom.exists_leftInverse_of_exact`).

## Source

[SC25, Lemma 9.1].
-/

open Finsupp MulAction

namespace CDCompact.Comb

private theorem coeff_of_mul {G : Type} [Group G] (h : G) (f : MonoidAlgebra ℤ G) (g : G) :
    ((MonoidAlgebra.of ℤ G h) * f).coeff g = f.coeff (h⁻¹ * g) := by
  have : MonoidAlgebra.of ℤ G h = MonoidAlgebra.single h (1 : ℤ) := rfl
  rw [this, MonoidAlgebra.coeff_single_mul_eq_mul_coeff (m₂ := h⁻¹ * g)]
  · simp
  · intro m' _
    exact ⟨fun hm => by rw [← hm]; group, fun hm => by rw [hm]; group⟩

/-- An `H`-left-invariant element of `ℤ[G]` is a norm multiple: `∑ c_g g = N(H) x`. -/
theorem exists_norm_mul {G : Type} [Group G] [Fintype G] (H : Subgroup G) (c : G → ℤ)
    (hc : ∀ h ∈ H, ∀ g, c (h * g) = c g) :
    ∃ x : MonoidAlgebra ℤ G, (∑ g : G, c g • MonoidAlgebra.of ℤ G g) = normElt H * x := by
  classical
  letI : Fintype H := Fintype.ofFinite H
  letI : Fintype (Quotient (QuotientGroup.rightRel H)) := Fintype.ofFinite _
  refine ⟨∑ q : Quotient (QuotientGroup.rightRel H), MonoidAlgebra.single q.out (c q.out), ?_⟩
  apply MonoidAlgebra.coeff_injective
  ext g
  have hN : normElt H = ∑ h : H, MonoidAlgebra.of ℤ G (h : G) := by
    unfold normElt; rw [finsum_eq_sum_of_fintype]
  have hL : (∑ i : G, c i • MonoidAlgebra.of ℤ G i).coeff g = c g := by
    simp [MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply, MonoidAlgebra.of_apply,
      Finsupp.single_apply]
  have hX : ∀ k : G, (∑ q : Quotient (QuotientGroup.rightRel H),
      MonoidAlgebra.single q.out (c q.out)).coeff k =
      ∑ q : Quotient (QuotientGroup.rightRel H), if q.out = k then c q.out else 0 := by
    intro k
    simp [MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply, Finsupp.single_apply]
  show (∑ i : G, c i • MonoidAlgebra.of ℤ G i).coeff g = _
  rw [hL, hN, Finset.sum_mul, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
  simp only [coeff_of_mul, hX]
  have hrel : ∀ (x : H) (g : G), Quotient.mk (QuotientGroup.rightRel H) ((x : G)⁻¹ * g) =
      Quotient.mk (QuotientGroup.rightRel H) g := by
    intro x g
    apply Quotient.sound
    refine (QuotientGroup.rightRel_apply (s := H)).2 ?_
    simp
  rw [Finset.sum_comm, Finset.sum_eq_single (Quotient.mk (QuotientGroup.rightRel H) g)]
  · have hq : Quotient.mk (QuotientGroup.rightRel H) (Quotient.mk (QuotientGroup.rightRel H) g).out =
        Quotient.mk (QuotientGroup.rightRel H) g := Quotient.out_eq _
    have hx : g * ((Quotient.mk (QuotientGroup.rightRel H) g).out)⁻¹ ∈ H := by
      have := Quotient.exact hq
      have this := (QuotientGroup.rightRel_apply (s := H)).1 this
      simpa using this
    rw [Finset.sum_eq_single (⟨g * ((Quotient.mk (QuotientGroup.rightRel H) g).out)⁻¹, hx⟩ : H)]
    · simp only [mul_inv_rev, inv_inv, inv_mul_cancel_right, if_true]
      have := hc _ (H.inv_mem hx) g
      rw [show (g * ((Quotient.mk (QuotientGroup.rightRel H) g).out)⁻¹)⁻¹ * g =
        (Quotient.mk (QuotientGroup.rightRel H) g).out by group] at this
      exact this.symm
    · intro b _ hb
      rw [if_neg]
      intro h
      apply hb
      apply Subtype.ext
      show (b : G) = g * ((Quotient.mk (QuotientGroup.rightRel H) g).out)⁻¹
      rw [h]; group
    · simp
  · intro b _ hb
    refine Finset.sum_eq_zero fun x _ => ?_
    rw [if_neg]
    intro h
    apply hb
    rw [← Quotient.out_eq b, h]
    exact hrel x g
  · simp

open CombComplex in
/-- **[SC25, Lemma 9.1].** Let `K` be a finite acyclic `G`-2-complex whose 2-cells form one free
orbit `G · σ₀`, attached along `ξ = K.walk σ₀`. Then there is a `G`-equivariant family
`y : K.E → ℤ[G]` (`y (g e) = g y(e)`) with `y(e) ∈ N(G_e) ℤ[G]` for every edge `e` (that is,
`y(e) = N(G_e) x(e)` for some `x(e) ∈ ℤ[G]`, with `x` *not* required to be equivariant) and

`1 = ∑_{(e, ε) ∈ ξ} ε · y(e)`.

This is the paper's `1 = ∑ᵢ εᵢ aᵢ N(G_{eᵢ}) x_{eᵢ}`, written with the edges `ξᵢ = aᵢ eᵢ` themselves
(`y(a e) = a N(G_e) x_e`).

Proof route: `C₂ ≅ ℤ[G]`, the coboundary `d² : ⊕_{E/G} ℤ[G/G_e] → ℤ[G]` is onto because
`H²(K) = 0` and `C³ = 0` (`d₃` is injective with torsion-free cokernel, so it has a left inverse
`r`; put `y(e) = ∑_g (σ₀-coordinate of r(g⁻¹ e)) g`); the invariance gives `y(e) ∈ N(G_e) ℤ[G]`. -/
theorem linearCombinationFixedPoints :
    ∀ (G : Type) [Group G] [Finite G] (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F]
      (σ₀ : K.F), K.Acyclic → (∀ σ : K.F, ∃! g : G, g • σ₀ = σ) →
      ∃ y : K.E → MonoidAlgebra ℤ G,
        (∀ (g : G) (e : K.E), y (g • e) = MonoidAlgebra.of ℤ G g * y e) ∧
        (∀ e : K.E, ∃ x : MonoidAlgebra ℤ G, y e = normElt (stabilizer G e) * x) ∧
        1 = ((K.walk σ₀).map fun p => stepSign p.2 • y p.1).sum := by
  intro G _ _ K _ _ _ σ₀ hK hfree
  classical
  haveI : Fintype G := Fintype.ofFinite G
  -- `d₃` is injective, and `ker d₂ = im d₃`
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
  let lam : (K.E →₀ ℤ) →+ ℤ := (Finsupp.applyAddHom σ₀).comp r
  have hlam : ∀ σ : K.F, lam (K.d 3 (Finsupp.single σ 1)) = if σ = σ₀ then 1 else 0 := by
    intro σ
    have h1 : r (K.d 3 (Finsupp.single σ 1)) = Finsupp.single σ 1 :=
      DFunLike.congr_fun hr (Finsupp.single σ 1)
    show (Finsupp.applyAddHom σ₀) (r ((K.d 3).toAddMonoidHom (Finsupp.single σ 1))) = _
    rw [show (K.d 3).toAddMonoidHom (Finsupp.single σ 1) = K.d 3 (Finsupp.single σ 1) from rfl, h1]
    simp [Finsupp.single_apply, eq_comm]
  let y : K.E → MonoidAlgebra ℤ G := fun e =>
    ∑ g : G, lam (Finsupp.single (g⁻¹ • e) 1) • MonoidAlgebra.of ℤ G g
  refine ⟨y, ?_, ?_, ?_⟩
  · intro h e
    show (∑ g : G, lam (Finsupp.single (g⁻¹ • h • e) 1) • MonoidAlgebra.of ℤ G g) =
      MonoidAlgebra.of ℤ G h * ∑ g : G, lam (Finsupp.single (g⁻¹ • e) 1) • MonoidAlgebra.of ℤ G g
    rw [Finset.mul_sum]
    simp only [mul_smul_comm, ← map_mul]
    refine (Fintype.sum_equiv (Equiv.mulLeft h) _ _ (fun x => ?_)).symm
    simp [mul_smul, mul_inv_rev]
  · intro e
    obtain ⟨x, hx⟩ := exists_norm_mul (stabilizer G e) (fun g => lam (Finsupp.single (g⁻¹ • e) 1))
      (fun h hh g => by
        have : h⁻¹ • e = e := mem_stabilizer_iff.1 (inv_mem hh)
        simp [mul_inv_rev, mul_smul, this])
    exact ⟨x, hx⟩
  · have hlist : ∀ l : List (K.E × Bool), (l.map fun p => stepSign p.2 • y p.1).sum =
        ∑ g : G, lam (CDCompact.Smith.act ℤ g⁻¹ (walkChain l)) • MonoidAlgebra.of ℤ G g := by
      intro l
      induction l with
      | nil => simp [walkChain]
      | cons p l ih =>
        rw [List.map_cons, List.sum_cons, ih]
        obtain ⟨e, b⟩ := p
        simp only [walkChain, map_add, add_smul, Finset.sum_add_distrib]
        congr 1
        cases b <;> simp [stepSign, y]
    rw [hlist]
    have hg : ∀ g : G, lam (CDCompact.Smith.act ℤ g⁻¹ (walkChain (K.walk σ₀))) =
        if g = 1 then 1 else 0 := by
      intro g
      have e1 : CDCompact.Smith.act ℤ g⁻¹ (walkChain (K.walk σ₀)) =
          K.d 3 (Finsupp.single (g⁻¹ • σ₀) 1) := by
        rw [← K.walkChain_map, ← K.smul_walk, d_three_single, one_smul]
      rw [e1, hlam]
      obtain ⟨g0, hg0, huniq⟩ := hfree σ₀
      have h1 : (1 : G) = g0 := huniq 1 (one_smul G σ₀)
      by_cases hg : g = 1
      · subst hg; simp
      · have : g⁻¹ • σ₀ ≠ σ₀ := fun h => hg (by
          have := huniq _ h
          rw [← h1] at this
          exact inv_eq_one.1 this)
        simp [this, hg]
    simp only [hg, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    exact MonoidAlgebra.one_def

theorem of_mul_normElt {G : Type} [Group G] [Finite G] (H : Subgroup G) (h : G) (hh : h ∈ H) :
    MonoidAlgebra.of ℤ G h * normElt H = normElt H := by
  classical
  letI : Fintype H := Fintype.ofFinite H
  unfold normElt
  rw [finsum_eq_sum_of_fintype, Finset.mul_sum]
  refine Fintype.sum_equiv (Equiv.mulLeft (⟨h, hh⟩ : H)) _ _ (fun x => ?_)
  simp [← map_mul]

/-- **[SC25, Lemma 9.1], consequence for representations.** In the setting of
`linearCombinationFixedPoints`, every vector of any representation `V` (over any commutative ring)
is `∑_{(e, ε) ∈ ξ} ε · u(e)` for a `G`-equivariant family `u` with `u(e) ∈ V^{G_e}`
(`u(e) = N(G_e) x(e) v`). In the paper: `V = ∑_e s_e V^{G_e}`. -/
theorem fixedPointDecomposition :
    ∀ (G : Type) [Group G] [Finite G] (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F]
      (σ₀ : K.F), K.Acyclic → (∀ σ : K.F, ∃! g : G, g • σ₀ = σ) →
      ∀ (k : Type) [CommRing k] (V : Type) [AddCommGroup V] [Module k V]
        (ρ : Representation k G V) (v : V),
        ∃ u : K.E → V, (∀ (g : G) (e : K.E), u (g • e) = ρ g (u e)) ∧
          (∀ e, u e ∈ fixedSub ρ (stabilizer G e)) ∧
          v = ((K.walk σ₀).map fun p => stepSign p.2 • u p.1).sum := by
  intro G _ _ K _ _ _ σ₀ hK hfree k _ V _ _ ρ v
  obtain ⟨y, hyeq, hyN, hsum⟩ := linearCombinationFixedPoints G K σ₀ hK hfree
  let ρZ : G →* Module.End ℤ V :=
    { toFun := fun g => (ρ g).restrictScalars ℤ
      map_one' := by ext; simp
      map_mul' := fun a b => by ext; simp }
  let Φ : MonoidAlgebra ℤ G →ₐ[ℤ] Module.End ℤ V := MonoidAlgebra.lift ℤ (Module.End ℤ V) G ρZ
  have hΦ : ∀ g : G, Φ (MonoidAlgebra.of ℤ G g) = ρZ g := fun g => by simp [Φ]
  refine ⟨fun e => Φ (y e) v, ?_, ?_, ?_⟩
  · intro g e
    show Φ (y (g • e)) v = ρ g (Φ (y e) v)
    rw [hyeq, map_mul, hΦ]
    rfl
  · intro e
    obtain ⟨x, hx⟩ := hyN e
    rw [fixedSub, Submodule.mem_iInf]
    intro h
    rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]
    show ρ h (Φ (y e) v) = Φ (y e) v
    have h1 : MonoidAlgebra.of ℤ G (h : G) * y e = y e := by
      rw [hx, ← mul_assoc, of_mul_normElt _ _ h.2]
    have := congrArg (fun z => Φ z v) h1
    simp only [map_mul, hΦ] at this
    exact this
  · have hlist : ∀ l : List (K.E × Bool),
        Φ ((l.map fun p => stepSign p.2 • y p.1).sum) v =
          (l.map fun p => stepSign p.2 • Φ (y p.1) v).sum := by
      intro l
      induction l with
      | nil => simp
      | cons p l ih =>
        rw [List.map_cons, List.sum_cons, map_add, LinearMap.add_apply, ih, List.map_cons,
          List.sum_cons, map_zsmul, LinearMap.smul_apply]
    show v = ((K.walk σ₀).map fun p => stepSign p.2 • Φ (y p.1) v).sum
    rw [← hlist, ← hsum]
    simp

end CDCompact.Comb
