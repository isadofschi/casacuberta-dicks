/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.WeylHomology
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.Attach

/-!
# Span and independence from a `ℤ[W]`-basis

Let `M = H_k(C^H)` as a `ℤ[W]`-module (`W = N(H)/H`), `b` a basis of `M`, and `z t` `H`-fixed
cycles of `C` with `cls (z t) = b t`. New cells of type `G/H` attached along the `z t` are indexed
by `(q, t) ∈ G/H × κ`, and the `H`-fixed ones are those with `q.out ∈ N(H)` (`NCells`).
* `comb z c = Σ c(q,t) • q.out • z t`: the boundary of a combination of new cells.
* `gam c = Σ c(q,t) • single t [q.out]`: the same combination read in `κ →₀ ℤ[W]`.
* `cls_comb`: `cls (comb z c) = Σ_t (gam c)_t • b t`.
* `lam` inverts `gam` on combinations of `H`-fixed new cells (`gam_lam`, `lam_gam`).
* `span_of_basis`: every `H`-fixed cycle is a boundary plus some `comb z c`.
* `ind_of_basis`: if `comb z c` is an `H`-fixed boundary then `c = 0`.

These are the span and independence hypotheses of `Layer.exactAt_ext` for cells attached along
a basis.
-/

open Finsupp MulAction Set

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ} {H : Subgroup G} {k : ℕ} {κ : Type}

/-- Cosets whose representative normalizes `H` (the `H`-fixed new cells). -/
def NCells (H : Subgroup G) (κ : Type) : Set (OrbCell H (fun _ : ℕ => κ) 0) := {p | p.1.out ∈ NH H}

variable (z : κ → FixCyc C H k)

/-- The boundary of a combination of new cells. -/
noncomputable def comb : (OrbCell H (fun _ : ℕ => κ) 0 →₀ ℤ) →ₗ[ℤ] (C.S (k + 1) →₀ ℤ) :=
  linearCombination ℤ fun p => act ℤ p.1.out (z p.2).1

lemma comb_single (p : OrbCell H (fun _ : ℕ => κ) 0) (n : ℤ) :
    comb z (single p n) = n • act ℤ p.1.out (z p.2).1 := by
  simp [comb, linearCombination_single]

lemma comb_mem {c : OrbCell H (fun _ : ℕ => κ) 0 →₀ ℤ} (hc : c ∈ supported ℤ ℤ (NCells H κ)) :
    comb z c ∈ FixCyc C H k := by
  have : supported ℤ ℤ (NCells H κ) ≤ (FixCyc C H k).comap (comb z) := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨p, hp, rfl⟩
    show comb z (single p 1) ∈ FixCyc C H k
    rw [comb_single, one_smul]
    exact act_mem_fixCyc ⟨p.1.out, hp⟩ (z p.2)
  exact this hc

open Classical in
/-- The element of `W` of a coset (`1` if the representative does not normalize). -/
noncomputable def wOf (q : G ⧸ H) : WH H :=
  if h : q.out ∈ NH H then QuotientGroup.mk ⟨q.out, h⟩ else 1

/-- A coset representing an element of `W`. -/
noncomputable def qOf (w : WH H) : G ⧸ H := QuotientGroup.mk ((w.out : NH H) : G)

lemma qOf_out_mem (w : WH H) : (qOf w).out ∈ NH H := by
  obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul (s := H) ((w.out : NH H) : G)
  rw [qOf, hh]
  exact mul_mem (w.out).2 (Subgroup.le_normalizer h.2)

lemma wOf_qOf (w : WH H) : wOf (qOf w) = w := by
  rw [wOf, dif_pos (qOf_out_mem w)]
  obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul (s := H) ((w.out : NH H) : G)
  conv_rhs => rw [← QuotientGroup.out_eq' w]
  refine QuotientGroup.eq.mpr (Subgroup.mem_subgroupOf.mpr ?_)
  rw [Subgroup.coe_mul, Subgroup.coe_inv]
  change (qOf w).out⁻¹ * ((w.out : NH H) : G) ∈ H
  rw [qOf, hh, mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]
  exact H.inv_mem h.2

lemma qOf_wOf {q : G ⧸ H} (hq : q.out ∈ NH H) : qOf (wOf q) = q := by
  rw [wOf, dif_pos hq, qOf]
  set w : WH H := QuotientGroup.mk ⟨q.out, hq⟩
  have hw : (QuotientGroup.mk (w.out) : WH H) = QuotientGroup.mk ⟨q.out, hq⟩ :=
    QuotientGroup.out_eq' w
  have h1 := QuotientGroup.eq.mp hw
  rw [Subgroup.mem_subgroupOf] at h1
  conv_rhs => rw [← QuotientGroup.out_eq' q]
  exact QuotientGroup.eq.mpr (by simpa using h1)

/-- The combination in `κ →₀ ℤ[W]`. -/
noncomputable def gam : (OrbCell H (fun _ : ℕ => κ) 0 →₀ ℤ) →ₗ[ℤ] (κ →₀ MonoidAlgebra ℤ (WH H)) :=
  linearCombination ℤ fun p => single p.2 (MonoidAlgebra.of ℤ (WH H) (wOf p.1))

lemma gam_single (p : OrbCell H (fun _ : ℕ => κ) 0) (n : ℤ) :
    gam (single p n) = single p.2 (MonoidAlgebra.single (wOf p.1) n) := by
  rw [gam, linearCombination_single, smul_single, MonoidAlgebra.of_apply,
    MonoidAlgebra.smul_single, smul_eq_mul, mul_one]

/-- A coset cell. -/
def oc (q : G ⧸ H) (t : κ) : OrbCell H (fun _ : ℕ => κ) 0 := (q, t)

/-- The inverse of `gam`. -/
noncomputable def lam (f : κ →₀ MonoidAlgebra ℤ (WH H)) : OrbCell H (fun _ : ℕ => κ) 0 →₀ ℤ :=
  f.sum fun t r => r.coeff.sum fun w n => single (oc (qOf w) t) n

lemma lam_add (f g : κ →₀ MonoidAlgebra ℤ (WH H)) : lam (f + g) = lam f + lam g := by
  unfold lam
  refine sum_add_index' (fun _ => by simp) (fun t r s => ?_)
  rw [MonoidAlgebra.coeff_add, sum_add_index' (fun _ => single_zero _) (fun _ _ _ => single_add _ _ _)]

lemma lam_single_single (t : κ) (w : WH H) (n : ℤ) :
    lam (single t (MonoidAlgebra.single w n)) = single (oc (qOf w) t) n := by
  unfold lam
  rw [sum_single_index (by simp), MonoidAlgebra.coeff_single, sum_single_index (single_zero _)]

/-- `lam` as an additive map. -/
noncomputable def lamHom : (κ →₀ MonoidAlgebra ℤ (WH H)) →+ (OrbCell H (fun _ : ℕ => κ) 0 →₀ ℤ) where
  toFun := lam
  map_zero' := by simp [lam]
  map_add' := lam_add

lemma lam_mem (f : κ →₀ MonoidAlgebra ℤ (WH H)) : lam f ∈ supported ℤ ℤ (NCells H κ) := by
  induction f using Finsupp.induction_linear with
  | zero => simp [lam]
  | add f g hf hg => rw [lam_add]; exact add_mem hf hg
  | single t r =>
    induction r using MonoidAlgebra.induction_linear with
    | zero => simp [lam]
    | add a b ha hb => rw [single_add, lam_add]; exact add_mem ha hb
    | single w n =>
      rw [lam_single_single]
      exact single_mem_supported ℤ n (qOf_out_mem w)

lemma gam_lam (f : κ →₀ MonoidAlgebra ℤ (WH H)) : gam (lam f) = f := by
  induction f using Finsupp.induction_linear with
  | zero => simp [lam]
  | add f g hf hg => rw [lam_add, map_add, hf, hg]
  | single t r =>
    induction r using MonoidAlgebra.induction_linear with
    | zero => simp [lam]
    | add a b ha hb => rw [single_add, lam_add, map_add, ha, hb]
    | single w n =>
      rw [lam_single_single, gam_single]
      show single t (MonoidAlgebra.single (wOf (qOf w)) n) = _
      rw [wOf_qOf]

lemma lam_gam {c : OrbCell H (fun _ : ℕ => κ) 0 →₀ ℤ} (hc : c ∈ supported ℤ ℤ (NCells H κ)) :
    lam (gam c) = c := by
  rw [supported_eq_span_single] at hc
  induction hc using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨p, hp, rfl⟩ := hx
    rw [gam_single, lam_single_single, qOf_wOf hp]
    rfl
  | zero => simp [lam]
  | add x y _ _ hx hy => rw [map_add, lam_add, hx, hy]
  | smul a x _ hx =>
    rw [map_smul, show lam (a • gam x) = a • lam (gam x) from map_zsmul lamHom a (gam x), hx]


/-- **The class of a combination of new cells.** -/
theorem cls_comb (b : κ → ChainComplex.HomC (C.weyl H).dG (k + 1)) (hb : ∀ t, cls k (z t) = b t)
    {c : OrbCell H (fun _ : ℕ => κ) 0 →₀ ℤ} (hc : c ∈ supported ℤ ℤ (NCells H κ)) :
    cls k ⟨comb z c, comb_mem z hc⟩ = (gam c).sum fun t r => r • b t := by
  have hsup : ∀ c, c ∈ Submodule.span ℤ ((fun p => single p (1 : ℤ)) '' NCells H κ) →
      c ∈ supported ℤ ℤ (NCells H κ) := fun c h => by rwa [supported_eq_span_single]
  have key : ∀ c (hc' : c ∈ Submodule.span ℤ ((fun p => single p (1 : ℤ)) '' NCells H κ)),
      cls k ⟨comb z c, comb_mem z (hsup c hc')⟩ = (gam c).sum fun t r => r • b t := by
    intro c hc'
    induction hc' using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨p, hp, rfl⟩ := hx
      have hp' : p.1.out ∈ NH H := hp
      have e1 : ∀ h, (⟨comb z (single p 1), h⟩ : FixCyc C H k) =
          ⟨act ℤ ((⟨p.1.out, hp'⟩ : NH H) : G) (z p.2).1, act_mem_fixCyc ⟨p.1.out, hp'⟩ (z p.2)⟩ :=
        fun h => Subtype.ext (by show comb z (single p 1) = _; rw [comb_single, one_smul])
      rw [e1, cls_act, hb, gam_single, sum_single_index (by simp), wOf, dif_pos hp',
        MonoidAlgebra.of_apply]
    | zero =>
      have : (⟨comb z 0, comb_mem z (hsup 0 (zero_mem _))⟩ : FixCyc C H k) = 0 :=
        Subtype.ext (map_zero _)
      rw [this, map_zero, map_zero, sum_zero_index]
    | add x y hx hy ihx ihy =>
      have : (⟨comb z (x + y), comb_mem z (hsup _ (add_mem hx hy))⟩ : FixCyc C H k) =
          ⟨comb z x, comb_mem z (hsup x hx)⟩ + ⟨comb z y, comb_mem z (hsup y hy)⟩ :=
        Subtype.ext (map_add _ _ _)
      rw [this, map_add, ihx, ihy, map_add,
        sum_add_index' (by simp) (fun _ _ _ => add_smul _ _ _)]
    | smul a x hx ih =>
      have : (⟨comb z (a • x), comb_mem z (hsup _ (Submodule.smul_mem _ a hx))⟩ :
          FixCyc C H k) = a • ⟨comb z x, comb_mem z (hsup x hx)⟩ :=
        Subtype.ext (map_zsmul _ _ _)
      rw [this, map_zsmul, ih, map_zsmul, sum_smul_index' (by simp), smul_sum]
      exact sum_congr fun t _ => (smul_assoc a _ _).symm
  exact key c (by rwa [← supported_eq_span_single])

/-- **Span.** Every `H`-fixed cycle is an `H`-fixed boundary plus a combination of new cells. -/
theorem span_of_basis (b : Module.Basis κ (MonoidAlgebra ℤ (WH H)) (ChainComplex.HomC (C.weyl H).dG (k + 1)))
    (hb : ∀ t, cls k (z t) = b t) (x : FixCyc C H k) :
    ∃ c ∈ supported ℤ ℤ (NCells H κ), ∃ v ∈ supported ℤ ℤ (C.FixOf (H : Set G) (k + 2)),
      C.d (k + 1) v + comb z c = x.1 := by
  set c := lam (b.repr (cls k x))
  have hc : c ∈ supported ℤ ℤ (NCells H κ) := lam_mem _
  have hcls : cls k ⟨comb z c, comb_mem z hc⟩ = cls k x := by
    rw [cls_comb z b hb hc, gam_lam, ← linearCombination_apply]
    exact b.linearCombination_repr (cls k x)
  have h0 : cls k (x - ⟨comb z c, comb_mem z hc⟩) = 0 := by rw [map_sub, hcls, sub_self]
  obtain ⟨v, hv, hvx⟩ := (cls_eq_zero_iff _).mp h0
  refine ⟨c, hc, v, hv, ?_⟩
  rw [hvx]
  simp

/-- **Independence.** A combination of new `H`-fixed cells whose boundary is an `H`-fixed
boundary vanishes. -/
theorem ind_of_basis (b : Module.Basis κ (MonoidAlgebra ℤ (WH H)) (ChainComplex.HomC (C.weyl H).dG (k + 1)))
    (hb : ∀ t, cls k (z t) = b t) {c : OrbCell H (fun _ : ℕ => κ) 0 →₀ ℤ}
    (hc : c ∈ supported ℤ ℤ (NCells H κ)) {v : C.S (k + 2) →₀ ℤ}
    (hv : v ∈ supported ℤ ℤ (C.FixOf (H : Set G) (k + 2))) (hcv : comb z c = C.d (k + 1) v) :
    c = 0 := by
  have h0 : cls k ⟨comb z c, comb_mem z hc⟩ = 0 := (cls_eq_zero_iff _).mpr ⟨v, hv, hcv.symm⟩
  rw [cls_comb z b hb hc, ← linearCombination_apply, ← Module.Basis.repr_symm_apply,
    LinearEquiv.map_eq_zero_iff] at h0
  rw [← lam_gam hc, h0]
  simp [lam]

end CDCompact.Smith.PermComplex
