/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Dispatch

/-!
# The `L₂(3^k)` case, Ree side: coordinates in Axiom's model

`K = GaloisField 3 (2m+1)`, `Γ = G2.reeGamma K m` (Axiom's `²G₂(K)`, `≅ ReeGroup m hv` by
`ree_equiv_gamma`), coordinates `smallReeCoord m K t b c` on the positive unipotent `P`, torus
elements `smallReeTorusElt m K s`: the torus elements `tE`, the `U₁`-coordinates `cE`, `crd`, and
their conjugation formulas. They are used to state and prove the two Ree-side steps:
* `reeWP5ConjStd` (`L2ThreeConj.lean`): a nontrivial exponent-`3`
  subgroup `U` normalized by a `3′`-element `h` is conjugate, by one `g ∈ Γ`, into
  `smallReeU1 = {(0, b, c)}` with `g h g⁻¹ = smallReeTorusElt m K s` (TI Sylow `3`,
  `N(P) = P T₀`, Hall conjugacy in `P⟨h⟩`, and `(t, b, c)³ = (0, 0, -σ(t) t²)`).
* `reeWP5WeylStd` (`L2ThreeWeyl.lean`, step 4): for `s ≠ 1` of odd order, every `x ∈ Γ`
  inverting `h(s)` commutes with `J = h(-1)`.
Both are combined in `reeWP5LocalExt` (`L2Three.lean`): the coordinate maps `b, c`, the
involution `J = g⁻¹ h(-1) g` and the parameter `s` come from the torus formula
`smallReeTorusElt_conj_smallReeCoord` (at `s` and at `-1`: `(-1)^(1-3^m) = 1`,
`(-1)^(3^m) = -1`).
-/

open TauCeti CDCompact.RankOne CDCompact.ReeStdProof
open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.Ree.ReeTag
open scoped MatrixGroups

namespace CDCompact.ReeKleidman

section Coords

/-! `tE`, `cE`: Axiom's torus elements and `U₁`-coordinates, typed in `ModGL G2.tag K` (Axiom's
own definitions are typed in the unfolded `(Module.End K (RootModule Tag.G2 K))ˣ`, which
instance search does not identify with `ModGL G2.tag K`). -/

/-- `h(r)` in `ModGL G2.tag K`. -/
noncomputable def tE (m : ℕ) (K : Type) [Field K] (r : Kˣ) : ModGL G2.tag K :=
  smallReeTorusElt m K r

/-- `(0, b, c)` in `ModGL G2.tag K`. -/
noncomputable def cE (m : ℕ) (K : Type) [Field K] (b c : K) : ModGL G2.tag K :=
  smallReeCoord m K 0 b c

end Coords

section Coords

variable {K : Type} [Field K] [Finite K] [CharP K G2.prime] {m : ℕ}

/-- The `(b, c)` coordinates of an element of `smallReeU1` (junk elsewhere). -/
noncomputable def crd (m : ℕ) (K : Type) [Field K] (y : ModGL G2.tag K) : K × K := by
  classical
  exact if h : ∃ p : K × K, y = cE m K p.1 p.2 then h.choose else 0

omit [Finite K] [CharP K G2.prime] in
lemma tE_mul (r r' : Kˣ) : tE m K r * tE m K r' = tE m K (r * r') :=
  (smallReeTorusElt_mul r r').symm

omit [Finite K] [CharP K G2.prime] in
lemma tE_one : tE m K 1 = 1 := smallReeTorusElt_one

lemma tE_mem (hK : Nat.card K = 3 ^ (2 * m + 1)) (r : Kˣ) : tE m K r ∈ G2.reeGamma K m :=
  (Subgroup.mem_inf.1 (smallReeTorusElt_mem hK r)).2

lemma tE_conj (hK : Nat.card K = 3 ^ (2 * m + 1)) (r : Kˣ) (b c : K) :
    tE m K r * cE m K b c * (tE m K r)⁻¹ =
      cE m K (((r ^ (1 - (3 ^ m : ℤ)) : Kˣ) : K) * b) ((r : K) ^ 3 ^ m * c) := by
  have := smallReeTorusElt_conj_smallReeCoord (a := m) hK r 0 b c
  rw [mul_zero] at this
  exact this

lemma cE_mul (b c d e : K) : cE m K b c * cE m K d e = cE m K (b + d) (c + e) :=
  smallReeCoord_zero_mul b c d e

omit [Finite K] [CharP K G2.prime] in
lemma cE_zero : cE m K 0 0 = 1 := smallReeCoord_zero

lemma cE_mem (b c : K) : cE m K b c ∈ smallReeU1 m K := ⟨b, c, rfl⟩

lemma crd_coord (hK : Nat.card K = 3 ^ (2 * m + 1)) (b c : K) :
    crd m K (cE m K b c) = (b, c) := by
  classical
  have hex : ∃ p : K × K, cE m K b c = cE m K p.1 p.2 := ⟨(b, c), rfl⟩
  unfold crd
  rw [dif_pos hex]
  have hs : smallReeCoord m K 0 b c = smallReeCoord m K 0 hex.choose.1 hex.choose.2 :=
    hex.choose_spec
  have h' := (bijOn_smallReeCoord (a := m) hK).2.1 (Set.mem_univ ((0 : K), b, c))
    (Set.mem_univ ((0 : K), hex.choose.1, hex.choose.2)) hs
  simp only [Prod.mk.injEq] at h'
  exact Prod.ext h'.2.1.symm h'.2.2.symm

omit [Finite K] in
lemma charThree_neg_one_ne_one : (-1 : Kˣ) ≠ 1 := by
  intro h
  have h' : ((-1 : Kˣ) : K) = 1 := by rw [h]; rfl
  have h2 : (2 : K) = 0 := by
    have : (-1 : K) = 1 := by simpa using h'
    linear_combination -this
  have : CharP K 3 := ‹CharP K G2.prime›
  have := (CharP.cast_eq_zero_iff K 3 2).mp (by exact_mod_cast h2)
  omega

/-- `tE` as a monoid hom. -/
noncomputable def torusHom (m : ℕ) (K : Type) [Field K] : Kˣ →* ModGL G2.tag K :=
  MonoidHom.mk' (fun r => tE m K r) (fun r r' => (tE_mul r r').symm)

omit [Finite K] [CharP K G2.prime] in
lemma torusHom_apply (r : Kˣ) : torusHom m K r = tE m K r := rfl

omit [Finite K] [CharP K G2.prime] in
lemma torusHom_injective : Function.Injective (torusHom m K) :=
  ReeTag.smallReeTorusElt_injective

omit [Finite K] [CharP K G2.prime] in
lemma neg_one_zpow_one_sub (m : ℕ) : ((-1 : Kˣ) ^ (1 - (3 ^ m : ℤ))) = 1 := by
  apply Even.neg_one_zpow
  have : Odd ((3 : ℤ) ^ m) := Odd.pow (by decide)
  obtain ⟨r, hr⟩ := this
  exact ⟨-r, by rw [hr]; ring⟩

omit [Finite K] [CharP K G2.prime] in
lemma neg_one_pow_three_pow (m : ℕ) : ((-1 : Kˣ) : K) ^ 3 ^ m = -1 := by
  have : Odd (3 ^ m) := Odd.pow (by decide)
  rw [Units.val_neg, Units.val_one, this.neg_one_pow]

end Coords

end CDCompact.ReeKleidman
