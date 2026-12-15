/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Subfield

/-!
# Field automorphisms of `Sz(q)`

For `c : 𝔽_q ≃+* 𝔽_q` (`q = 2^(2n+1)`),
applying `c` entrywise maps `Sz(q) ≤ GL₄(𝔽_q)` to itself (`c` commutes with `x ↦ x^θ`), giving
`szFa c : Sz(q) ≃* Sz(q)` with `u(a,b) ↦ u(ca, cb)`, `h(κ) ↦ h(cκ)`, `w ↦ w`; `szFa` is a
homomorphism `Aut 𝔽_q →* MulAut Sz(q)`, and `S`, `T`, `B` are `szFa`-invariant.
-/

open TauCeti TauCeti.Suzuki

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open CDCompact.Suzuki

variable {n : ℕ}

/-- Entrywise action of a field automorphism on `GL₄(𝔽_q)`. -/
abbrev glMap (c : Fq n ≃+* Fq n) : GL (Fin 4) (Fq n) →* GL (Fin 4) (Fq n) :=
  Matrix.GeneralLinearGroup.map c.toRingHom

theorem glMap_unipotent (c : Fq n ≃+* Fq n) (a b : Fq n) :
    glMap c (unipotent n a b) = unipotent n (c a) (c b) := by
  ext i j
  simp only [Matrix.GeneralLinearGroup.map_apply, coe_unipotent, RingHom.mapMatrix_apply,
    Matrix.map_apply]
  fin_cases i <;> fin_cases j <;> simp [unipotentMatrix_apply]

theorem glMap_weyl (c : Fq n ≃+* Fq n) : glMap c (weyl n) = weyl n := by
  ext i j
  simp only [Matrix.GeneralLinearGroup.map_apply, coe_weyl, RingHom.mapMatrix_apply,
    Matrix.map_apply]
  fin_cases i <;> fin_cases j <;> simp [weylMatrix_apply]

theorem glMap_mem (c : Fq n ≃+* Fq n) {g : GL (Fin 4) (Fq n)} (hg : g ∈ suzukiGroup n) :
    glMap c g ∈ suzukiGroup n := by
  have : suzukiGroup n ≤ (suzukiGroup n).comap (glMap c) := by
    rw [suzukiGroup_le_iff]
    refine ⟨fun a b => ?_, ?_⟩
    · rw [Subgroup.mem_comap, glMap_unipotent]; exact unipotent_mem_suzukiGroup _ _
    · rw [Subgroup.mem_comap, glMap_weyl]; exact weyl_mem_suzukiGroup
  exact this hg

theorem glMap_mul (c d : Fq n ≃+* Fq n) (g : GL (Fin 4) (Fq n)) :
    glMap (c * d) g = glMap c (glMap d g) := by
  ext i j; rfl

theorem glMap_one (g : GL (Fin 4) (Fq n)) : glMap (1 : Fq n ≃+* Fq n) g = g := by
  ext i j; rfl

/-- The automorphism of `Sz(q)` induced by `c`. -/
def szFaEquiv (c : Fq n ≃+* Fq n) : G n ≃* G n where
  toFun g := ⟨glMap c g, glMap_mem c g.2⟩
  invFun g := ⟨glMap c⁻¹ g, glMap_mem c⁻¹ g.2⟩
  left_inv g := Subtype.ext (by
    show glMap c⁻¹ (glMap c g) = g
    rw [← glMap_mul, inv_mul_cancel, glMap_one])
  right_inv g := Subtype.ext (by
    show glMap c (glMap c⁻¹ g) = g
    rw [← glMap_mul, mul_inv_cancel, glMap_one])
  map_mul' a b := Subtype.ext (map_mul (glMap c) (a : GL (Fin 4) (Fq n)) b)

/-- `Aut 𝔽_q →* MulAut Sz(q)`. -/
def szFa : (Fq n ≃+* Fq n) →* MulAut (G n) where
  toFun := szFaEquiv
  map_one' := by ext g : 2; exact glMap_one _
  map_mul' c d := by ext g : 2; exact glMap_mul c d _

theorem szFa_apply_coe (c : Fq n ≃+* Fq n) (g : G n) :
    ((szFa c g : G n) : GL (Fin 4) (Fq n)) = glMap c g := rfl

theorem szFa_u (c : Fq n ≃+* Fq n) (a b : Fq n) : szFa c (u n a b) = u n (c a) (c b) :=
  Subtype.ext (glMap_unipotent c a b)

theorem szFa_w (c : Fq n ≃+* Fq n) : szFa c (w n) = w n :=
  Subtype.ext (glMap_weyl c)

theorem szFa_inv_apply (c : Fq n ≃+* Fq n) (g : G n) : szFa c⁻¹ (szFa c g) = g := by
  rw [map_inv, MulAut.inv_apply_self]

/-- Invariance under all field automorphisms. -/
def SzStable (X : Subgroup (G n)) : Prop := ∀ (c : Fq n ≃+* Fq n) (g : G n), g ∈ X → szFa c g ∈ X

theorem SzStable.iff {X : Subgroup (G n)} (hX : SzStable X) (c : Fq n ≃+* Fq n) (g : G n) :
    szFa c g ∈ X ↔ g ∈ X := by
  refine ⟨fun h => ?_, hX c g⟩
  have := hX c⁻¹ _ h
  rwa [szFa_inv_apply] at this

theorem szStable_S : SzStable (S n) := by
  intro c g hg
  obtain ⟨a, b, rfl⟩ := mem_S.mp hg
  rw [szFa_u]; exact u_mem_S _ _

theorem szStable_normalizer {X : Subgroup (G n)} (hX : SzStable X) :
    SzStable (Subgroup.normalizer (X : Set (G n))) := by
  intro c g hg
  rw [Subgroup.mem_normalizer_iff] at hg ⊢
  intro h
  have key := hg (szFa c⁻¹ h)
  have e : szFa c g * h * (szFa c g)⁻¹ = szFa c (g * szFa c⁻¹ h * g⁻¹) := by
    rw [map_mul, map_mul, map_inv (szFa c) g, map_inv szFa c, MulAut.apply_inv_self]
  rw [e, hX.iff, ← key, hX.iff c⁻¹]

end CDCompact.AutPrimeIndex

end
