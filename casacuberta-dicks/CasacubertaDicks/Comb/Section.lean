/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Pi1Functor
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Comp

/-!
# A covering with a section has a simply connected base

Let `p : K' → K` be a universal covering and `i : K₀ → K'` a cell map such that
`q = p ∘ i : K₀ → K` is surjective on cells and `cellCount K₀ ≤ cellCount K`, with `K₀` finite.
Then `q` is bijective on vertices and edges and hits every 2-cell (counting, `bij_of_count`). Its
inverse is a cell map `s : K → K₀` (`sectionMap`), and `t = i ∘ s` satisfies `p ∘ t = id` on
vertices and edges. The retract lemma `CDCompact.Comb.CellMap.subsingleton_pi1_of_retract` then
kills `π₁(K)`, since
`π₁(K') = 1`. Connectivity of `K` is the image of the connectivity of `K'`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Comb

variable {G G' : Type} [Group G] [Group G']

/-- The counting step: a cell-surjective map between finite complexes that does not increase the
number of cells is bijective on vertices and on edges. -/
theorem bij_of_count {K₀ : CombComplex G} {K : CombComplex G'} (q : CellMap K₀ K)
    (hq : q.IsSurjective) (hK₀ : IsFinite K₀) (hcount : cellCount K₀ ≤ cellCount K) :
    Function.Bijective q.fV ∧ Function.Bijective q.fE := by
  obtain ⟨hV0, hE0, hF0⟩ := hK₀
  have c1 : Nat.card K.V ≤ Nat.card K₀.V := Nat.card_le_card_of_surjective _ hq.surjV
  have c2 : Nat.card K.E ≤ Nat.card K₀.E := Nat.card_le_card_of_surjective _ hq.surjE
  choose s hs using hq.surjF
  have hinj : Function.Injective s := by
    intro a b h
    have := hs a
    rw [h, hs b] at this
    exact (Option.some.inj this).symm
  have c3 : Nat.card K.F ≤ Nat.card K₀.F := Nat.card_le_card_of_injective s hinj
  unfold cellCount at hcount
  exact ⟨hq.surjV.bijective_of_nat_card_le (by omega),
    hq.surjE.bijective_of_nat_card_le (by omega)⟩

/-- The inverse of a cell map that is bijective on vertices and edges and hits every 2-cell. -/
noncomputable def sectionMap {K₀ : CombComplex G} {K : CombComplex G'} (q : CellMap K₀ K)
    (bV : Function.Bijective q.fV) (bE : Function.Bijective q.fE)
    (hF : ∀ τ : K.F, ∃ σ, q.fF σ = some τ) : CellMap K K₀ where
  fV := (Equiv.ofBijective _ bV).symm
  fE := (Equiv.ofBijective _ bE).symm
  fF τ := some (hF τ).choose
  src_fE e := by
    apply (Equiv.ofBijective _ bV).injective
    rw [Equiv.apply_symm_apply, Equiv.ofBijective_apply, ← q.src_fE]
    exact congrArg K.src ((Equiv.ofBijective _ bE).apply_symm_apply e)
  tgt_fE e := by
    apply (Equiv.ofBijective _ bV).injective
    rw [Equiv.apply_symm_apply, Equiv.ofBijective_apply, ← q.tgt_fE]
    exact congrArg K.tgt ((Equiv.ofBijective _ bE).apply_symm_apply e)
  base_fF τ σ h := by
    cases h
    apply (Equiv.ofBijective _ bV).injective
    rw [Equiv.apply_symm_apply, Equiv.ofBijective_apply]
    exact (q.base_fF _ τ (hF τ).choose_spec).symm
  walk_fF τ σ h := by
    cases h
    rw [q.walk_fF _ τ (hF τ).choose_spec, List.map_map, mapStep_comp]
    have : ((Equiv.ofBijective _ bE).symm ∘ q.fE) = id :=
      funext fun x => (Equiv.ofBijective _ bE).symm_apply_apply x
    rw [this]
    rw [show mapStep (id : K₀.E → K₀.E) = id from funext fun _ => rfl, List.map_id]
  collapse τ h := absurd h (Option.some_ne_none _)

/-- **A covering with a section has a simply connected base.** Let `p : K' → K` be a universal
covering and `i : K₀ → K'` a cell map such that `q = p ∘ i : K₀ → K` is surjective on cells, `K₀`
is finite, and `K₀` has no more cells than `K`. Then `q` is a bijection whose inverse gives a
section of `p`, so `K` is simply connected. In the tower this gives the strict growth of the cell
count. -/
theorem simplyConnected_of_section (Γ Γ' Γ'' : Type) [Group Γ] [Group Γ'] [Group Γ'']
    (K : CombComplex Γ) (K' : CombComplex Γ') (K₀ : CombComplex Γ'') (p : CellMap K' K)
    (i : CellMap K₀ K') (q : CellMap K₀ K) (hp : p.IsUniversalCover) (hc : CellMap.IsComp q i p)
    (hq : q.IsSurjective) (hK₀ : IsFinite K₀) (hcount : cellCount K₀ ≤ cellCount K) :
    SimplyConnected K := by
  obtain ⟨hcov, hsc⟩ := hp
  obtain ⟨bV, bE⟩ := bij_of_count q hq hK₀ hcount
  let s := sectionMap q bV bE hq.surjF
  let t := i.comp s
  have hV : ∀ x, p.fV (t.fV x) = x := fun x => by
    show p.fV (i.fV (s.fV x)) = x
    rw [← hc.fV]
    exact (Equiv.ofBijective _ bV).apply_symm_apply x
  have hE : ∀ e, p.fE (t.fE e) = e := fun e => by
    show p.fE (i.fE (s.fE e)) = e
    rw [← hc.fE]
    exact (Equiv.ofBijective _ bE).apply_symm_apply e
  exact ⟨CellMap.connected_of_surjective p hcov.surjV hsc.1,
    fun v₀ => CellMap.subsingleton_pi1_of_retract t p hV hE v₀ (hsc.2 _)⟩

end CasacubertaDicks.Comb
