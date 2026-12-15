/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Eight
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.L28Key
import CFSG.Walter.Ree.Cyclic

/-!
# The `7`-dimensional matrix model of Axiom's `²G₂(K)` and the Key Lemma in the group

Axiom's `reeGamma K a ≤ adjointGroup G2 K` acts on the `14`-dimensional `RootModule`; the short
submodule (`shortModule`, Axiom) is spanned by the basis vectors at the positions
`S7 = (1, 3, 6, 7, 10, 11, 13)` (`short_iff`, by `decide`). Reading off the `S7 × S7` block gives a
monoid hom `rhoG : reeGamma K a →* M₇(K)` (`rho7_mul`: every element preserves the short module,
`mem_shortModule_of_mem`), injective because the short module is faithful
(`shortRestrictHom_injective`). On Axiom's prime-field generators `u₀ = g2U₀`, `n`, `u₁ = g2U₁`
(the `x` of `Eight.lean`) it takes the `𝔽₃` values `U0z`, `Nz`, `U1z` of `L28Key.lean`
(`rhoG_xg`, from Axiom's sparse entries `srEntries*`).

`key_group`: if `s ∈ ²G₂(K)` satisfies `s² = 1`, `s f s⁻¹ = f⁻¹` and `(n s)³ = 1`, where
`f = wX x lf` (order `7`), then `s = f² w` with `w = wX x lw`.
-/

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Chevalley.RootOps
open CFSG.LieType.Ree

namespace CDCompact.ReeKleidman.L28

open CDCompact.ReeKleidman.EightWords

local notation "TG" => ReeTag.G2.tag

/-! ### Positions of the short module -/

/-- The positions of the short labels among the `14` positions of `RootModule G2`. -/
def S7 : Fin 7 → ℕ := ![1, 3, 6, 7, 10, 11, 13]

lemma dim_eq : dim TG = 14 := by decide

lemma S7_lt (k : Fin 7) : S7 k < dim TG := by rw [dim_eq]; fin_cases k <;> decide

lemma S7_injective : Function.Injective S7 := by decide

lemma short_iff_fin : ∀ p : Fin 14, ReeTag.G2.IsShortLabel
    (posLabel (τ := TG) p.1 (by have := p.2; decide +revert)) ↔ ∃ k : Fin 7, S7 k = p.1 := by
  decide +kernel

lemma short_iff {p : ℕ} (hp : p < dim TG) :
    ReeTag.G2.IsShortLabel (posLabel (τ := TG) p hp) ↔ ∃ k : Fin 7, S7 k = p :=
  short_iff_fin ⟨p, by rwa [dim_eq] at hp⟩

section Module

variable (K : Type) [Field K]

lemma posCoord_eq {p : ℕ} (hp : p < dim TG) (v : RootModule TG K) :
    posCoord TG K p v = v (posLabel p hp) := by
  rw [posCoord, dif_pos hp]; rfl

lemma posVec_mem (k : Fin 7) : posVec TG K (S7 k) ∈ ReeTag.G2.shortModule K := by
  rw [ReeTag.shortModule_eq_supported, posVec_eq_single (S7_lt k)]
  exact Finsupp.single_mem_supported K 1 ((short_iff (S7_lt k)).2 ⟨k, rfl⟩)

lemma decomp {v : RootModule TG K} (hv : v ∈ ReeTag.G2.shortModule K) :
    v = ∑ k : Fin 7, posCoord TG K (S7 k) v • posVec TG K (S7 k) := by
  rw [ReeTag.shortModule_eq_supported, Finsupp.mem_supported'] at hv
  ext b
  obtain ⟨p, hp, rfl⟩ := posLabel_surjective b
  rw [Finsupp.finsetSum_apply]
  simp only [Finsupp.smul_apply, posVec_eq_single (S7_lt _), posCoord_eq K (S7_lt _), smul_eq_mul,
    Finsupp.single_apply]
  by_cases h : ∃ k, S7 k = p
  · obtain ⟨k, rfl⟩ := h
    rw [Finset.sum_eq_single k]
    · simp
    · intro j _ hj
      have : posLabel (S7 j) (S7_lt j) ≠ posLabel (S7 k) hp := fun heq =>
        hj (S7_injective (posLabel_injective _ _ heq))
      simp [this]
    · simp
  · rw [hv _ (fun hs => h ((short_iff hp).1 hs))]
    symm
    refine Finset.sum_eq_zero fun j _ => ?_
    have : posLabel (S7 j) (S7_lt j) ≠ posLabel p hp := fun heq =>
      h ⟨j, posLabel_injective _ _ heq⟩
    simp [this]

/-- The `S7 × S7` block of an endomorphism. -/
noncomputable def rho7 (g : Module.End K (RootModule TG K)) : Matrix (Fin 7) (Fin 7) K :=
  Matrix.of fun i j => posCoord TG K (S7 i) (g (posVec TG K (S7 j)))

lemma rho7_one : rho7 K 1 = 1 := by
  ext i j
  simp [rho7, posCoord_posVec (S7_lt j), Matrix.one_apply, S7_injective.eq_iff]

lemma rho7_mul (g h : Module.End K (RootModule TG K))
    (hh : ∀ j, h (posVec TG K (S7 j)) ∈ ReeTag.G2.shortModule K) :
    rho7 K (g * h) = rho7 K g * rho7 K h := by
  ext i j
  simp only [rho7, Matrix.of_apply, Module.End.mul_apply, Matrix.mul_apply]
  conv_lhs => rw [decomp K (hh j)]
  rw [map_sum, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_smul, map_smul, smul_eq_mul, mul_comm]

lemma apply_eq {g : Module.End K (RootModule TG K)}
    (hg : ∀ j, g (posVec TG K (S7 j)) ∈ ReeTag.G2.shortModule K) (k : Fin 7) :
    g (posVec TG K (S7 k)) = ∑ i : Fin 7, rho7 K g i k • posVec TG K (S7 i) :=
  decomp K (hg k)

lemma eq_on_short {g h : Module.End K (RootModule TG K)}
    (hg : ∀ j, g (posVec TG K (S7 j)) ∈ ReeTag.G2.shortModule K)
    (hh : ∀ j, h (posVec TG K (S7 j)) ∈ ReeTag.G2.shortModule K) (e : rho7 K g = rho7 K h)
    {v : RootModule TG K} (hv : v ∈ ReeTag.G2.shortModule K) : g v = h v := by
  have hk : ∀ k, g (posVec TG K (S7 k)) = h (posVec TG K (S7 k)) := fun k => by
    rw [apply_eq K hg, apply_eq K hh, e]
  rw [decomp K hv]
  simp only [map_sum, map_smul, hk]

/-- The block of `1 + entriesOp E` (Axiom's sparse form of the prime-field words). -/
lemma rho7_one_add (E : List Entry) (hE : ∀ j : Fin 7, ValidVec TG (colOf E (S7 j))) :
    rho7 K (1 + entriesOp TG K E) = Matrix.of fun i j =>
      (((if i = j then 1 else 0 : ℤ) + coeffAtPos (colOf E (S7 j)) (S7 i) : ℤ) : K) := by
  ext i j
  simp only [rho7, Matrix.of_apply, LinearMap.add_apply, Module.End.one_apply, map_add,
    entriesOp_posVec E (S7_lt j), posCoord_vecOf (hE j), posCoord_posVec (S7_lt j),
    S7_injective.eq_iff, Int.cast_add]
  split_ifs <;> simp

end Module

/-! ### The representation of `²G₂(K)` -/

section Gamma

variable (K : Type) [Field K] [Finite K] [CharP K ReeTag.G2.prime] (a : ℕ)

/-- `𝔽₃ → K`. -/
noncomputable def φK : ZMod 3 →+* K :=
  @ZMod.castHom 3 3 (dvd_refl 3) K _ (by exact ‹CharP K ReeTag.G2.prime›)

lemma gamma_le : ReeTag.G2.reeGamma K a ≤ adjointGroup TG K := Subgroup.map_subtype_le _

lemma short_of_mem {g : ModGL TG K} (hg : g ∈ adjointGroup TG K) (j : Fin 7) :
    (g : Module.End K (RootModule TG K)) (posVec TG K (S7 j)) ∈ ReeTag.G2.shortModule K :=
  ReeTag.mem_shortModule_of_mem (CharP.cast_eq_zero K ReeTag.G2.prime) hg (posVec_mem K j)

/-- The `7`-dimensional representation of `²G₂(K)`. -/
noncomputable def rhoG : ReeTag.G2.reeGamma K a →* Matrix (Fin 7) (Fin 7) K where
  toFun g := rho7 K ((g : ModGL TG K) : Module.End K (RootModule TG K))
  map_one' := rho7_one K
  map_mul' g h := by
    simp only [Subgroup.coe_mul, Units.val_mul]
    exact rho7_mul K _ _ (short_of_mem K (gamma_le K a h.2))

lemma rhoG_apply (g : ReeTag.G2.reeGamma K a) :
    rhoG K a g = rho7 K ((g : ModGL TG K) : Module.End K (RootModule TG K)) := rfl

lemma rhoG_injective : Function.Injective (rhoG K a) := by
  intro g h e
  have hg := gamma_le K a g.2
  have hh := gamma_le K a h.2
  have key : ReeTag.shortRestrictHom ReeTag.G2 K (CharP.cast_eq_zero K ReeTag.G2.prime) ⟨g, hg⟩ =
      ReeTag.shortRestrictHom ReeTag.G2 K (CharP.cast_eq_zero K ReeTag.G2.prime) ⟨h, hh⟩ := by
    refine LinearMap.ext fun v => Subtype.ext ?_
    rw [ReeTag.coe_shortRestrictHom_apply, ReeTag.coe_shortRestrictHom_apply]
    exact eq_on_short K (short_of_mem K hg) (short_of_mem K hh) e v.2
  have h1 := CFSG.Walter.Ree.shortRestrictHom_injective K key
  have h2 : (g : ModGL TG K) = (h : ModGL TG K) := by simpa using congrArg Subtype.val h1
  exact Subtype.ext h2

/-! ### The generators -/

/-- A longest element of the Weyl group of `G₂`. -/
noncomputable def w0 : WeylGroup ReeTag.G2.tag := (weyl_longest_element ReeTag.G2.tag).choose

lemma hw0 : ∀ w, (coxeterSystem ReeTag.G2.tag).length w ≤
    (coxeterSystem ReeTag.G2.tag).length w0 :=
  (weyl_longest_element ReeTag.G2.tag).choose_spec.1

/-- Axiom's prime-field generators `u₀`, `n`, `u₁` of `²G₂(K)`. -/
noncomputable def xg : Fin 3 → ReeTag.G2.reeGamma K a :=
  ![⟨ReeTag.g2U₀ K, ReeTag.g2U₀_mem_reeGamma K a⟩,
    ⟨canonicalRep (coxeterSystem ReeTag.G2.tag) K w0,
      ReeTag.canonicalRep_longest_mem_reeGamma hw0⟩,
    ⟨ReeTag.g2U₁ K, ReeTag.g2U₁_mem_reeGamma K a⟩]

/-- Word relations of `xg` are those of Axiom's permutations (copied from `Eight.lean`). -/
lemma xg_eq_iff : ∀ l₁ l₂, wX (xg K a) l₁ = wX (xg K a) l₂ ↔ wC l₁ = wC l₂ := by
  set Γ := ReeTag.G2.reeGamma K a
  let q : Fin 3 → srGraph K := ![⟨_, srGraph_u0 K⟩, ⟨_, srGraph_n K hw0⟩, ⟨_, srGraph_u1 K⟩]
  have hfst : ∀ l, srFst K (wX q l) = Γ.subtype (wX (xg K a) l) := by
    intro l
    rw [map_wX, map_wX]
    congr 1
    funext i
    fin_cases i <;> rfl
  have hsnd : ∀ l, srSnd K (wX q l) = wX gP l := by
    intro l
    rw [map_wX]
    congr 1
    funext i
    fin_cases i <;> rfl
  intro l₁ l₂
  rw [← wP_eq_iff, ← hsnd, ← hsnd, (srSnd_injective K).eq_iff, ← (srFst_injective K).eq_iff,
    hfst, hfst, (Subgroup.subtype_injective Γ).eq_iff]

/-- The generator matrices over `𝔽₃`. -/
def gZ : Fin 3 → Matrix (Fin 7) (Fin 7) (ZMod 3) := ![U0z, Nz, U1z]

/-- Matrix of a word. -/
def wZ (l : List (Fin 3)) : Matrix (Fin 7) (Fin 7) (ZMod 3) := (l.map gZ).prod

lemma colOf_valid0 : ∀ j : Fin 7, ValidVec TG (colOf srEntriesU0 (S7 j)) := by
  intro j; fin_cases j <;> (simp only [ValidVec]; decide)
lemma colOf_valid1 : ∀ j : Fin 7, ValidVec TG (colOf srEntriesN (S7 j)) := by
  intro j; fin_cases j <;> (simp only [ValidVec]; decide)
lemma colOf_valid2 : ∀ j : Fin 7, ValidVec TG (colOf srEntriesU1 (S7 j)) := by
  intro j; fin_cases j <;> (simp only [ValidVec]; decide)

lemma tab0 : (Matrix.of fun i j : Fin 7 => ((((if i = j then 1 else 0 : ℤ) +
    coeffAtPos (colOf srEntriesU0 (S7 j)) (S7 i) : ℤ)) : ZMod 3)) = U0z := by decide +kernel
lemma tab1 : (Matrix.of fun i j : Fin 7 => ((((if i = j then 1 else 0 : ℤ) +
    coeffAtPos (colOf srEntriesN (S7 j)) (S7 i) : ℤ)) : ZMod 3)) = Nz := by decide +kernel
lemma tab2 : (Matrix.of fun i j : Fin 7 => ((((if i = j then 1 else 0 : ℤ) +
    coeffAtPos (colOf srEntriesU1 (S7 j)) (S7 i) : ℤ)) : ZMod 3)) = U1z := by decide +kernel

lemma rho7_entries {E : List Entry} (hE : ∀ j : Fin 7, ValidVec TG (colOf E (S7 j)))
    {A : Matrix (Fin 7) (Fin 7) (ZMod 3)}
    (htab : (Matrix.of fun i j : Fin 7 => ((((if i = j then 1 else 0 : ℤ) +
      coeffAtPos (colOf E (S7 j)) (S7 i) : ℤ)) : ZMod 3)) = A) :
    rho7 K (1 + entriesOp TG K E) = A.map (φK K) := by
  rw [rho7_one_add K E hE]
  ext i j
  rw [Matrix.of_apply, Matrix.map_apply, ← htab, Matrix.of_apply, map_intCast]

lemma rhoG_xg (i : Fin 3) : rhoG K a (xg K a i) = (gZ i).map (φK K) := by
  rw [rhoG_apply]
  fin_cases i
  · change rho7 K (ReeTag.g2U₀ K : Module.End K (RootModule TG K)) = U0z.map (φK K)
    rw [(ReeTag.g2U_eq_constPinned K).1, constPinned_eq_one_add K (g2UWord_lt 0),
      srEntriesU0_eq]
    exact rho7_entries K colOf_valid0 tab0
  · change rho7 K (canonicalRep (coxeterSystem ReeTag.G2.tag) K w0 :
      Module.End K (RootModule TG K)) = Nz.map (φK K)
    rw [ReeTag.canonicalRep_longest hw0, constPinned_eq_one_add K g2LongWord_lt,
      srEntriesN_eq]
    exact rho7_entries K colOf_valid1 tab1
  · change rho7 K (ReeTag.g2U₁ K : Module.End K (RootModule TG K)) = U1z.map (φK K)
    rw [(ReeTag.g2U_eq_constPinned K).2.1, constPinned_eq_one_add K (g2UWord_lt 1),
      srEntriesU1_eq]
    exact rho7_entries K colOf_valid2 tab2

lemma rhoG_wX (l : List (Fin 3)) : rhoG K a (wX (xg K a) l) = (wZ l).map (φK K) := by
  induction l with
  | nil => rw [wX_nil, map_one]; exact (map_one' (φK K)).symm
  | cons i l ih =>
    rw [wX_cons, map_mul, ih, rhoG_xg]
    simp only [wZ, List.map_cons, List.prod_cons]
    rw [map_mul']

/-! ### The Key Lemma in the group -/

/-- `w`, an involution of `D = ⟨u₀, n⟩` inverting `f`. -/
def lw : List (Fin 3) := [1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 1]

lemma wZ_lf : wZ lf = Fz := by decide +kernel
lemma wZ_lw : wZ lw = Wz := by decide +kernel
lemma wZ_n : wZ [1] = Nz := by decide +kernel

lemma w_sq : wX (xg K a) lw * wX (xg K a) lw = 1 := by
  rw [← wX_append, ← wX_nil (xg K a), xg_eq_iff]; decide +kernel

lemma w_f : wX (xg K a) lw * wX (xg K a) lf =
    wX (xg K a) (List.flatten (List.replicate 6 lf)) * wX (xg K a) lw := by
  rw [← wX_append, ← wX_append, xg_eq_iff]; decide +kernel

lemma f_pow_seven : wX (xg K a) lf ^ 7 = 1 := by
  rw [← wX_replicate, ← wX_nil (xg K a), xg_eq_iff]; decide +kernel

/-- **Key Lemma (group form).** `s² = 1`, `s f s⁻¹ = f⁻¹`, `(n s)³ = 1` ⇒ `s = f² w`. -/
theorem key_group (s : ReeTag.G2.reeGamma K a) (hs2 : s * s = 1)
    (hsf : s * wX (xg K a) lf * s⁻¹ = (wX (xg K a) lf)⁻¹) (hns : (xg K a 1 * s) ^ 3 = 1) :
    s = wX (xg K a) lf ^ 2 * wX (xg K a) lw := by
  set f := wX (xg K a) lf
  set w := wX (xg K a) lw
  have hw2 := w_sq K a
  have hwinv : w⁻¹ = w := inv_eq_of_mul_eq_one_right hw2
  have hwf : w * f = f⁻¹ * w := by
    have h6 : f ^ 6 = f⁻¹ := by rw [eq_inv_iff_mul_eq_one, ← pow_succ, f_pow_seven]
    rw [w_f, wX_replicate, h6]
  -- `c = s w` commutes with `f`
  set c := s * w
  have hsf' : s * f⁻¹ = f * s := by
    have : s * f = f⁻¹ * s := by rw [← hsf]; group
    calc s * f⁻¹ = (f * (f⁻¹ * s) * f⁻¹) := by group
      _ = f * (s * f) * f⁻¹ := by rw [this]
      _ = f * s := by group
  have hcf : c * f = f * c := by
    simp only [c]
    rw [mul_assoc, hwf, ← mul_assoc, hsf', mul_assoc]
  have hcw : c * w = s := by simp only [c]; rw [mul_assoc, hw2, mul_one]
  have hF : rhoG K a f = Fz.map (φK K) := by rw [rhoG_wX, wZ_lf]
  have hW : rhoG K a w = Wz.map (φK K) := by rw [rhoG_wX, wZ_lw]
  have hN : rhoG K a (xg K a 1) = Nz.map (φK K) := by rw [rhoG_xg]; rfl
  have hc : rhoG K a c * Fz.map (φK K) = Fz.map (φK K) * rhoG K a c := by
    rw [← hF, ← map_mul, ← map_mul, hcf]
  have h2 : (rhoG K a c * Wz.map (φK K)) * (rhoG K a c * Wz.map (φK K)) = 1 := by
    rw [← hW, ← map_mul, hcw, ← map_mul, hs2, map_one]
  have h3 : (Nz.map (φK K) * (rhoG K a c * Wz.map (φK K))) ^ 3 = 1 := by
    rw [← hW, ← map_mul, hcw, ← hN, ← map_mul, ← map_pow, hns, map_one]
  have hk := key_matrix (φK K) (rhoG K a c) hc h2 h3
  have hcf2 : c = f ^ 2 := by
    apply rhoG_injective K a
    rw [hk, map_pow, hF, map_pow']
  rw [← hcw, hcf2]

end Gamma

end CDCompact.ReeKleidman.L28
