/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Dimension.Defs
import CDCompact.Shared.GroupTheory.GroupAction.Quotient
import CDCompact.Shared.AlgebraicTopology.Smith.Lefschetz
import CDCompact.OS.S4.Thm41.CombHomDim
import Mathlib.RepresentationTheory.Character

/-!
# Proof of [SC25, Cor. 8.2] (`fixedDimAlternating`)

Via the Lefschetz numbers of the exact permutation complex (`lefschetz_eq_zero`), the formula
`dim V^H = |H|⁻¹ ∑_{h ∈ H} χ_V(h)` and weighted orbit counting.

## Source

[SC25, Lemma 8.1] (Piterman) and [SC25, Cor. 8.2]. The proof uses Lefschetz numbers of the exact
permutation complex instead of the paper's argument (Maschke and Frobenius reciprocity).
-/

open MulAction

namespace CDCompact.Comb

variable {G : Type} [Group G] {k V : Type} [Field k] [AddCommGroup V] [Module k V]
  [FiniteDimensional k V]

theorem finrank_fixedSub_eq [CharZero k] (ρ : Representation k G V) (H : Subgroup G)
    [Finite H] :
    (Module.finrank k (fixedSub ρ H) : k) =
      (Nat.card H : k)⁻¹ * ∑ᶠ h : H, LinearMap.trace k V (ρ h) := by
  classical
  haveI : Fintype H := Fintype.ofFinite H
  haveI : Invertible (Nat.card H : k) :=
    invertibleOfNonzero (Nat.cast_ne_zero.2 Nat.card_pos.ne')
  let σ : Representation k H V := ρ.comp H.subtype
  have h := FDRep.average_char_eq_finrank_invariants (FDRep.of σ)
  have hinv : (σ.invariants : Submodule k V) = fixedSub ρ H := by
    ext v
    simp [fixedSub, Representation.mem_invariants, σ, sub_eq_zero]
  rw [finsum_eq_sum_of_fintype]
  rw [← hinv]
  exact h.symm

/-- Conjugate stabilizers have the same fixed-space dimension. -/
theorem finrank_fixedSub_stabilizer_smul [Finite G] [CharZero k] (ρ : Representation k G V)
    (X : Type) [MulAction G X] (a : G) (x : X) :
    Module.finrank k (fixedSub ρ (stabilizer G (a • x))) =
      Module.finrank k (fixedSub ρ (stabilizer G x)) := by
  classical
  haveI : Fintype G := Fintype.ofFinite G
  let e : stabilizer G (a • x) ≃ stabilizer G x :=
    { toFun := fun h => ⟨a⁻¹ * h * a, by
        have := h.2
        rw [mem_stabilizer_iff] at this ⊢
        calc (a⁻¹ * (h : G) * a) • x = a⁻¹ • ((h : G) • (a • x)) := by simp [mul_smul]
          _ = x := by rw [this, inv_smul_smul]⟩
      invFun := fun g => ⟨a * g * a⁻¹, by
        have := g.2
        rw [mem_stabilizer_iff] at this ⊢
        calc (a * (g : G) * a⁻¹) • (a • x) = a • ((g : G) • x) := by simp [mul_smul]
          _ = a • x := by rw [this]⟩
      left_inv := fun h => by ext; simp [mul_assoc]
      right_inv := fun g => by ext; simp [mul_assoc] }
  have hcard : Nat.card (stabilizer G (a • x)) = Nat.card (stabilizer G x) := Nat.card_congr e
  have h1 := finrank_fixedSub_eq ρ (stabilizer G (a • x))
  have h2 := finrank_fixedSub_eq ρ (stabilizer G x)
  have hsum : ∑ᶠ h : stabilizer G (a • x), LinearMap.trace k V (ρ h) =
      ∑ᶠ h : stabilizer G x, LinearMap.trace k V (ρ h) := by
    rw [finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype]
    refine Fintype.sum_equiv e _ _ (fun h => ?_)
    have := ρ.char_conj (h : G) a⁻¹
    simpa [e, Representation.character] using this.symm
  have : (Module.finrank k (fixedSub ρ (stabilizer G (a • x))) : k) =
      (Module.finrank k (fixedSub ρ (stabilizer G x)) : k) := by
    rw [h1, h2, hsum, hcard]
  exact_mod_cast this

/-- **Weighted Burnside**: `∑_{orbits} dim V^{G_x} = |G|⁻¹ ∑_g χ_V(g) · #Fix_X(g)`. -/
theorem sum_orbits_finrank [Fintype G] [CharZero k] (ρ : Representation k G V) (X : Type)
    [MulAction G X] [Fintype X] :
    (∑ᶠ q : orbitRel.Quotient G X, (Module.finrank k (fixedSub ρ (stabilizer G q.out)) : k)) =
      (Nat.card G : k)⁻¹ * ∑ g : G, LinearMap.trace k V (ρ g) *
        (Nat.card {x : X // g • x = x} : k) := by
  classical
  rw [← sum_div_card_orbit X (fun x => (Module.finrank k (fixedSub ρ (stabilizer G x)) : k))
    (fun a x => by simp only [finrank_fixedSub_stabilizer_smul ρ X a x])]
  have hG : (Nat.card G : k) ≠ 0 := Nat.cast_ne_zero.2 Nat.card_pos.ne'
  -- the double count
  have hdc : ∑ g : G, LinearMap.trace k V (ρ g) * (Nat.card {x : X // g • x = x} : k) =
      ∑ x : X, ∑ h : stabilizer G x, LinearMap.trace k V (ρ h) := by
    have : ∀ g : G, LinearMap.trace k V (ρ g) * (Nat.card {x : X // g • x = x} : k) =
        ∑ x : X, if g • x = x then LinearMap.trace k V (ρ g) else 0 := by
      intro g
      rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul,
        mul_comm, Nat.card_eq_fintype_card, Fintype.card_subtype]
    rw [Finset.sum_congr rfl fun g _ => this g, Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [← Finset.sum_filter]
    exact Finset.sum_subtype (Finset.univ.filter fun g : G => g • x = x)
      (p := (· ∈ stabilizer G x)) (fun g => by simp [mem_stabilizer_iff])
      (fun g => LinearMap.trace k V (ρ g))
  rw [hdc, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  haveI : Finite (stabilizer G x) := inferInstance
  have hA := finrank_fixedSub_eq ρ (stabilizer G x)
  rw [finsum_eq_sum_of_fintype] at hA
  have horb := card_orbit_mul_card_stabilizer_eq_card_group G x
  have hs : (Nat.card (stabilizer G x) : k) ≠ 0 := Nat.cast_ne_zero.2 Nat.card_pos.ne'
  have ho : (Nat.card (orbit G x) : k) ≠ 0 :=
    Nat.cast_ne_zero.2 (@Nat.card_pos _ ⟨⟨x, mem_orbit_self _⟩⟩ inferInstance).ne'
  have hsum : ∑ h : stabilizer G x, LinearMap.trace k V (ρ h) =
      (Nat.card (stabilizer G x) : k) * Module.finrank k (fixedSub ρ (stabilizer G x)) := by
    rw [hA]; field_simp
  rw [hsum]
  have : (Nat.card (orbit G x) : k) * (Nat.card (stabilizer G x) : k) = (Nat.card G : k) := by
    rw [← Nat.cast_mul]
    exact_mod_cast (by rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card,
      Nat.card_eq_fintype_card]; exact horb)
  rw [← this]
  field_simp

open CDCompact.Comb CombComplex in
/-- The fixed-point counts of a finite acyclic complex: `1 + #E^g = #V^g + #F^g`. -/
theorem fixCount_relation {G : Type} [Group G] [Finite G] (K : CombComplex G) [Finite K.V]
    [Finite K.E] [Finite K.F] (hK : K.Acyclic) (g : G) :
    (1 : ℤ) + (Nat.card {e : K.E // g • e = e} : ℤ) =
      (Nat.card {v : K.V // g • v = v} : ℤ) + (Nat.card {σ : K.F // g • σ = σ} : ℤ) := by
  haveI : ∀ n, Finite (K.perm.S n) := fun n => match n with
    | 0 => inferInstanceAs (Finite PEmpty)
    | 1 => inferInstanceAs (Finite PUnit)
    | 2 => inferInstanceAs (Finite K.V)
    | 3 => inferInstanceAs (Finite K.E)
    | 4 => inferInstanceAs (Finite K.F)
    | _ + 5 => inferInstanceAs (Finite PEmpty)
  have h := CDCompact.Smith.PermComplex.lefschetz_eq_zero (C := K.perm) (N := 5)
    (fun n hn => K.perm_bounded n hn) K.perm_h0 hK g
  unfold CDCompact.Smith.PermComplex.lef at h
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_zero] at h
  have e1 : Nat.card {s : K.perm.S 1 // g • s = s} = 1 := by
    haveI : Unique {s : K.perm.S 1 // g • s = s} := ⟨⟨⟨PUnit.unit, rfl⟩⟩, fun a => Subtype.ext (Subsingleton.elim _ _)⟩
    exact Nat.card_unique
  have e2 : Nat.card {s : K.perm.S 2 // g • s = s} = Nat.card {v : K.V // g • v = v} := rfl
  have e3 : Nat.card {s : K.perm.S 3 // g • s = s} = Nat.card {v : K.E // g • v = v} := rfl
  have e4 : Nat.card {s : K.perm.S 4 // g • s = s} = Nat.card {v : K.F // g • v = v} := rfl
  haveI : IsEmpty (K.perm.S 0) := K.perm_h0
  haveI : IsEmpty (K.perm.S 5) := inferInstanceAs (IsEmpty PEmpty)
  rw [e1, e2, e3, e4] at h
  simp only [Nat.card_of_isEmpty, Nat.cast_zero, mul_zero, add_zero, zero_add] at h
  push_cast at h
  linarith

theorem finrank_fixedSub_top [Fintype G] [CharZero k] (ρ : Representation k G V) :
    (Module.finrank k (fixedSub ρ ⊤) : k) =
      (Nat.card G : k)⁻¹ * ∑ g : G, LinearMap.trace k V (ρ g) := by
  classical
  have h := finrank_fixedSub_eq ρ (⊤ : Subgroup G)
  rw [finsum_eq_sum_of_fintype] at h
  rw [h, Subgroup.card_top]
  congr 1
  exact Fintype.sum_equiv Subgroup.topEquiv.toEquiv _ _ (fun x => rfl)

/-- **[SC25, Cor. 8.2], general form.** For a finite acyclic `G`-2-complex and any
finite-dimensional representation `V` of `G` over a field of characteristic `0`,

`dim V^G + ∑_{E/G} dim V^{G_e} = ∑_{V/G} dim V^{G_v} + ∑_{F/G} dim V^{G_σ}`.

Proof route: `pitermanIdentity` with `f = χ_V` and `avg_H χ_V = dim V^H` (trace of the averaging
projector); or directly, `Hom_G(C_•, V)` is exact by Maschke, with `Hom_G(ℤ[G/H], V) = V^H`. -/
theorem fixedDimAlternating :
    ∀ (G : Type) [Group G] [Finite G] (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F],
      K.Acyclic → ∀ (k : Type) [Field k] [CharZero k] (V : Type) [AddCommGroup V] [Module k V]
        [FiniteDimensional k V] (ρ : Representation k G V),
        (Module.finrank k (fixedSub ρ ⊤) : ℤ) +
            ∑ᶠ q : orbitRel.Quotient G K.E,
              (Module.finrank k (fixedSub ρ (stabilizer G q.out)) : ℤ) =
          ∑ᶠ q : orbitRel.Quotient G K.V,
              (Module.finrank k (fixedSub ρ (stabilizer G q.out)) : ℤ) +
            ∑ᶠ q : orbitRel.Quotient G K.F,
              (Module.finrank k (fixedSub ρ (stabilizer G q.out)) : ℤ) := by
  intro G _ _ K _ _ _ hK k _ _ V _ _ _ ρ
  classical
  haveI : Fintype G := Fintype.ofFinite G
  haveI : Fintype K.V := Fintype.ofFinite _
  haveI : Fintype K.E := Fintype.ofFinite _
  haveI : Fintype K.F := Fintype.ofFinite _
  apply Int.cast_injective (α := k)
  have hE := sum_orbits_finrank ρ K.E
  have hV := sum_orbits_finrank ρ K.V
  have hF := sum_orbits_finrank ρ K.F
  have hT := finrank_fixedSub_top ρ
  have hrel : ∀ g : G, (1 : k) + (Nat.card {e : K.E // g • e = e} : k) =
      (Nat.card {v : K.V // g • v = v} : k) + (Nat.card {σ : K.F // g • σ = σ} : k) := by
    intro g
    have := fixCount_relation K hK g
    exact_mod_cast this
  haveI : Fintype (orbitRel.Quotient G K.E) := Fintype.ofFinite _
  haveI : Fintype (orbitRel.Quotient G K.V) := Fintype.ofFinite _
  haveI : Fintype (orbitRel.Quotient G K.F) := Fintype.ofFinite _
  rw [finsum_eq_sum_of_fintype] at hE hV hF
  rw [finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype]
  push_cast
  rw [hE, hV, hF, hT, ← mul_add, ← mul_add]
  congr 1
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun g _ => ?_
  linear_combination (LinearMap.trace k V (ρ g)) * hrel g

/-! ### Lemma 8.1 (Piterman) for class functions -/

theorem avgOn_stabilizer_smul [Finite G] (f : G → ℂ) (hf : ∀ a g, f (a * g * a⁻¹) = f g)
    (X : Type) [MulAction G X] (a : G) (x : X) :
    avgOn (stabilizer G (a • x)) f = avgOn (stabilizer G x) f := by
  classical
  haveI : Fintype G := Fintype.ofFinite G
  let e : stabilizer G (a • x) ≃ stabilizer G x :=
    { toFun := fun h => ⟨a⁻¹ * h * a, by
        have := h.2
        rw [mem_stabilizer_iff] at this ⊢
        calc (a⁻¹ * (h : G) * a) • x = a⁻¹ • ((h : G) • (a • x)) := by simp [mul_smul]
          _ = x := by rw [this, inv_smul_smul]⟩
      invFun := fun g => ⟨a * g * a⁻¹, by
        have := g.2
        rw [mem_stabilizer_iff] at this ⊢
        calc (a * (g : G) * a⁻¹) • (a • x) = a • ((g : G) • x) := by simp [mul_smul]
          _ = a • x := by rw [this]⟩
      left_inv := fun h => by ext; simp [mul_assoc]
      right_inv := fun g => by ext; simp [mul_assoc] }
  unfold avgOn
  rw [Nat.card_congr e, finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype]
  congr 1
  refine Fintype.sum_equiv e _ _ (fun h => ?_)
  have := hf a⁻¹ h
  simpa [e] using this.symm

theorem sum_orbits_avg [Fintype G] (f : G → ℂ) (hf : ∀ a g, f (a * g * a⁻¹) = f g) (X : Type)
    [MulAction G X] [Fintype X] :
    (∑ᶠ q : orbitRel.Quotient G X, avgOn (stabilizer G q.out) f) =
      (Nat.card G : ℂ)⁻¹ * ∑ g : G, f g * (Nat.card {x : X // g • x = x} : ℂ) := by
  classical
  rw [← sum_div_card_orbit X (fun x => avgOn (stabilizer G x) f)
    (fun a x => avgOn_stabilizer_smul f hf X a x)]
  have hdc : ∑ g : G, f g * (Nat.card {x : X // g • x = x} : ℂ) =
      ∑ x : X, ∑ h : stabilizer G x, f h := by
    have : ∀ g : G, f g * (Nat.card {x : X // g • x = x} : ℂ) =
        ∑ x : X, if g • x = x then f g else 0 := by
      intro g
      rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul,
        mul_comm, Nat.card_eq_fintype_card, Fintype.card_subtype]
    rw [Finset.sum_congr rfl fun g _ => this g, Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [← Finset.sum_filter]
    exact Finset.sum_subtype (Finset.univ.filter fun g : G => g • x = x)
      (p := (· ∈ stabilizer G x)) (fun g => by simp [mem_stabilizer_iff]) f
  rw [hdc, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  have horb := card_orbit_mul_card_stabilizer_eq_card_group G x
  have hs : (Nat.card (stabilizer G x) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 Nat.card_pos.ne'
  have hsum : ∑ h : stabilizer G x, f h =
      (Nat.card (stabilizer G x) : ℂ) * avgOn (stabilizer G x) f := by
    unfold avgOn; rw [finsum_eq_sum_of_fintype]; field_simp
  rw [hsum]
  have : (Nat.card (orbit G x) : ℂ) * (Nat.card (stabilizer G x) : ℂ) = (Nat.card G : ℂ) := by
    rw [← Nat.cast_mul]
    exact_mod_cast (by rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card,
      Nat.card_eq_fintype_card]; exact horb)
  have ho : (Nat.card (orbit G x) : ℂ) ≠ 0 :=
    Nat.cast_ne_zero.2 (@Nat.card_pos _ ⟨⟨x, mem_orbit_self _⟩⟩ inferInstance).ne'
  rw [← this]
  field_simp

theorem avgOn_top [Fintype G] (f : G → ℂ) :
    avgOn ⊤ f = (Nat.card G : ℂ)⁻¹ * ∑ g : G, f g := by
  classical
  unfold avgOn
  rw [Subgroup.card_top, finsum_eq_sum_of_fintype]
  congr 1
  exact Fintype.sum_equiv Subgroup.topEquiv.toEquiv _ _ (fun x => rfl)

/-- **[SC25, Lemma 8.1] (Piterman).** Let `K` be a finite acyclic `G`-2-complex, `G` finite, and
`f : G → ℂ` a class function. With `G_σ` the stabilizer of an orbit representative,

`avg_G f + ∑_{E/G} avg_{G_e} f = ∑_{V/G} avg_{G_v} f + ∑_{F/G} avg_{G_σ} f`.

The paper's form is `f = φ · ψ̄` for characters `φ, ψ` (`avg_H (φ ψ̄) = ⟨Res φ, Res ψ⟩_H`).

Proof route: the augmented chain complex is an exact complex of permutation modules `ℤ[C_i]`; by
the Hopf trace formula over `ℚ` the permutation characters `π_i(g) = #C_i^g` satisfy
`π_{-1} - π_0 + π_1 - π_2 = 0`; then `avg_G (π_X f) = ∑_{X/G} avg_{G_x} f` for class functions `f`
(orbit counting). -/
theorem pitermanIdentity :
    ∀ (G : Type) [Group G] [Finite G] (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F],
      K.Acyclic → ∀ f : G → ℂ, (∀ g x, f (g * x * g⁻¹) = f x) →
        avgOn ⊤ f + ∑ᶠ q : orbitRel.Quotient G K.E, avgOn (stabilizer G q.out) f =
          ∑ᶠ q : orbitRel.Quotient G K.V, avgOn (stabilizer G q.out) f +
            ∑ᶠ q : orbitRel.Quotient G K.F, avgOn (stabilizer G q.out) f := by
  intro G _ _ K _ _ _ hK f hf
  classical
  haveI : Fintype G := Fintype.ofFinite G
  haveI : Fintype K.V := Fintype.ofFinite _
  haveI : Fintype K.E := Fintype.ofFinite _
  haveI : Fintype K.F := Fintype.ofFinite _
  have hE := sum_orbits_avg f hf K.E
  have hV := sum_orbits_avg f hf K.V
  have hF := sum_orbits_avg f hf K.F
  have hT := avgOn_top f
  have hrel : ∀ g : G, (1 : ℂ) + (Nat.card {e : K.E // g • e = e} : ℂ) =
      (Nat.card {v : K.V // g • v = v} : ℂ) + (Nat.card {σ : K.F // g • σ = σ} : ℂ) := by
    intro g
    have := fixCount_relation K hK g
    exact_mod_cast this
  rw [hE, hV, hF, hT, ← mul_add, ← mul_add]
  congr 1
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun g _ => ?_
  linear_combination (f g) * hrel g

end CDCompact.Comb
