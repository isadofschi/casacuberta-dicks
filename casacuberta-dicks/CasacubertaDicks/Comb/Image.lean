/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Comb.Subcomplex

/-!
# The image of an equivariant cell map out of a finite complex

An equivariant cell map `f : K → K'` factors as an equivariant surjection `q : K → K₀` onto the
image subcomplex `K₀ = f(K)` (`imageSub`, `imageQ`) followed by its inclusion `K₀ → K'`, an
equivariant embedding (`exists_imageFactorization`). If `K` is finite, then `K₀` is finite and
has at most as many cells as `K`; if `K` is connected, so is `K₀`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Comb

section Image

variable {G : Type} [Group G] {K K' : CombComplex G}

/-- The image subcomplex of a cell map. -/
def imageSub (f : CellMap K K') (hf : f.Equivariant) : GSub K' where
  V := Set.range f.fV
  E := Set.range f.fE
  F := {τ | ∃ σ, f.fF σ = some τ}
  src_mem := by rintro _ ⟨e, rfl⟩; exact ⟨K.src e, (f.src_fE e).symm⟩
  tgt_mem := by rintro _ ⟨e, rfl⟩; exact ⟨K.tgt e, (f.tgt_fE e).symm⟩
  base_mem := by
    rintro τ ⟨σ, hσ⟩
    exact ⟨K.base σ, (f.base_fF σ τ hσ).symm⟩
  walk_mem := by
    rintro τ ⟨σ, hσ⟩ p hp
    rw [f.walk_fF σ τ hσ] at hp
    obtain ⟨p', _, rfl⟩ := List.mem_map.mp hp
    exact ⟨p'.1, rfl⟩
  smul_V := by rintro g _ ⟨v, rfl⟩; exact ⟨g • v, hf.fV g v⟩
  smul_E := by rintro g _ ⟨v, rfl⟩; exact ⟨g • v, hf.fE g v⟩
  smul_F := by
    rintro g τ ⟨σ, hσ⟩
    exact ⟨g • σ, by rw [hf.fF, hσ]; rfl⟩

private lemma red_of_map {V W : Type} (val : V → W) (hv : Function.Injective val)
    (L : List (V × Bool)) (h : FreeGroup.Red (L.map fun x => (val x.1, x.2)) []) :
    FreeGroup.Red L [] := by
  have h1 : FreeGroup.mk (L.map fun x => (val x.1, x.2)) = FreeGroup.mk [] :=
    FreeGroup.Red.exact.2 ⟨[], h, FreeGroup.Red.refl⟩
  rw [← FreeGroup.map.mk] at h1
  have h2 := FreeGroup.map_injective hv (h1.trans (by simp [FreeGroup.map.mk]) :
    FreeGroup.map val (FreeGroup.mk L) = FreeGroup.map val (FreeGroup.mk []))
  obtain ⟨L3, h3, h4⟩ := FreeGroup.Red.exact.1 h2
  rw [FreeGroup.Red.nil_iff.1 h4] at h3
  exact h3

/-- The corestriction of `f` onto its image. -/
def imageQ (f : CellMap K K') (hf : f.Equivariant) : CellMap K (imageSub f hf).toComb where
  fV v := ⟨f.fV v, v, rfl⟩
  fE e := ⟨f.fE e, e, rfl⟩
  fF σ := (f.fF σ).attach.map fun t => ⟨t.1, σ, t.2⟩
  src_fE e := Subtype.ext (f.src_fE e)
  tgt_fE e := Subtype.ext (f.tgt_fE e)
  base_fF σ τ h := by
    have : f.fF σ = some τ.1 := by
      have := congrArg (Option.map Subtype.val) h
      simpa [Option.map_map, Function.comp_def] using this
    exact Subtype.ext (f.base_fF σ τ.1 this)
  walk_fF σ τ h := by
    have : f.fF σ = some τ.1 := by
      have := congrArg (Option.map Subtype.val) h
      simpa [Option.map_map, Function.comp_def] using this
    apply (imageSub f hf).map_injective_walk
    rw [(imageSub f hf).map_walkS]
    exact (f.walk_fF σ τ.1 this).trans (by simp [List.map_map, mapStep, Function.comp_def])
  collapse σ h := by
    have : f.fF σ = none := by
      have := congrArg (Option.map Subtype.val) h
      simpa [Option.map_map, Function.comp_def] using this
    refine red_of_map (Subtype.val : (imageSub f hf).E → K'.E) Subtype.val_injective _ ?_
    rw [List.map_map]
    exact f.collapse σ this

lemma imageQ_fF_map (f : CellMap K K') (hf : f.Equivariant) (σ : K.F) :
    ((imageQ f hf).fF σ).map Subtype.val = f.fF σ := by
  simp [imageQ, Option.map_map, Function.comp_def]

end Image

/-- **Image factorization.** An equivariant cell map out of a finite complex factors as an
equivariant surjection onto a finite `G`-complex `K₀` followed by an equivariant embedding. `K₀`
has at most as many cells as the source, and it is connected if the source is. -/
theorem exists_imageFactorization (G : Type) [Group G] (K K' : CombComplex G) (f : CellMap K K')
    (hf : f.Equivariant) (hK : IsFinite K) :
    ∃ (K₀ : CombComplex G) (q : CellMap K K₀) (i : CellMap K₀ K'),
      q.Equivariant ∧ i.Equivariant ∧ q.IsSurjective ∧ i.IsEmbedding ∧ CellMap.IsComp f q i ∧
      IsFinite K₀ ∧ cellCount K₀ ≤ cellCount K ∧ (Connected K → Connected K₀) := by
  obtain ⟨hKV, hKE, hKF⟩ := hK
  let S := imageSub f hf
  have hq := imageQ_fF_map f hf
  have hqs : ∀ σ τ, (imageQ f hf).fF σ = some τ → f.fF σ = some τ.1 := fun σ τ h => by
    rw [← hq σ, h]; rfl
  refine ⟨S.toComb, imageQ f hf, S.incl, ?_, S.incl_equivariant, ?_, S.incl_isEmbedding, ?_,
    ?_, ?_, ?_⟩
  · refine ⟨fun g v => Subtype.ext (hf.fV g v), fun g e => Subtype.ext (hf.fE g e), fun g σ => ?_⟩
    apply Option.map_injective Subtype.val_injective
    rw [Option.map_map, hq, hf.fF, ← hq σ, Option.map_map]
    rfl
  · refine ⟨fun v => ?_, fun e => ?_, fun τ => ?_⟩
    · obtain ⟨a, ha⟩ := v.2; exact ⟨a, Subtype.ext ha⟩
    · obtain ⟨a, ha⟩ := e.2; exact ⟨a, Subtype.ext ha⟩
    · obtain ⟨σ, hσ⟩ := τ.2
      refine ⟨σ, ?_⟩
      have := hq σ
      rw [hσ] at this
      cases h : (imageQ f hf).fF σ with
      | none => rw [h] at this; simp at this
      | some t =>
        rw [h] at this
        have := Option.some.inj this
        rw [Subtype.ext this]
  · refine ⟨fun v => rfl, fun e => rfl, fun σ => ?_⟩
    show f.fF σ = ((imageQ f hf).fF σ).bind (fun τ => some τ.1)
    rw [← hq σ, Option.map_eq_bind]; rfl
  · haveI := hKV; haveI := hKE; haveI := hKF
    exact S.toComb_isFinite (Set.finite_range _) (Set.finite_range _)
      (((Set.finite_range f.fF).preimage (Option.some_injective _).injOn).subset
        (fun τ ⟨σ, h⟩ => ⟨σ, h⟩))
  · have hV : Nat.card S.toComb.V ≤ Nat.card K.V :=
      Nat.card_le_card_of_surjective (imageQ f hf).fV (fun v => by
        obtain ⟨a, ha⟩ := v.2; exact ⟨a, Subtype.ext ha⟩)
    have hE : Nat.card S.toComb.E ≤ Nat.card K.E :=
      Nat.card_le_card_of_surjective (imageQ f hf).fE (fun e => by
        obtain ⟨a, ha⟩ := e.2; exact ⟨a, Subtype.ext ha⟩)
    have hF : Nat.card S.toComb.F ≤ Nat.card K.F := by
      let P := {σ : K.F // ∃ τ, f.fF σ = some τ}
      let h : P → S.toComb.F := fun σ =>
        ⟨(f.fF σ.1).get (by obtain ⟨τ, hτ⟩ := σ.2; simp [hτ]), σ.1, by simp⟩
      have hs : Function.Surjective h := fun τ => by
        obtain ⟨σ, hσ⟩ := τ.2
        exact ⟨⟨σ, τ.1, hσ⟩, Subtype.ext (by simp [h, hσ])⟩
      calc Nat.card S.toComb.F ≤ Nat.card P := Nat.card_le_card_of_surjective h hs
        _ ≤ Nat.card K.F := Nat.card_le_card_of_injective _ Subtype.val_injective
    unfold cellCount
    omega
  · rintro ⟨⟨v⟩, hconn⟩
    refine ⟨⟨(imageQ f hf).fV v⟩, ?_⟩
    let φ : Prefunctor K.V (@Quiver.FreeGroupoid S.toComb.V S.toComb.quiver) :=
      { obj := fun v => vtx S.toComb ((imageQ f hf).fV v)
        map := fun {x y} e => by
          obtain ⟨e, hx, hy⟩ := e
          exact eqToHom (by rw [← hx, ← (imageQ f hf).src_fE e]) ≫
            edgeHom S.toComb ((imageQ f hf).fE e) ≫
            eqToHom (by rw [← hy, ← (imageQ f hf).tgt_fE e]) }
    intro x y
    obtain ⟨a, rfl⟩ : ∃ a, (imageQ f hf).fV a = x := by
      obtain ⟨a, ha⟩ := x.2; exact ⟨a, Subtype.ext ha⟩
    obtain ⟨b, rfl⟩ : ∃ b, (imageQ f hf).fV b = y := by
      obtain ⟨a, ha⟩ := y.2; exact ⟨a, Subtype.ext ha⟩
    obtain ⟨p⟩ := hconn a b
    exact ⟨(Quiver.FreeGroupoid.lift φ).map p⟩

end CasacubertaDicks.Comb
