/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Components
import CDCompact.OS.S4.Thm41.CombHomDim
import CDCompact.OS.S0.NerveLemma01Generic
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Cones
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Embed
import CDCompact.OS.S1.Prop18.Construction

/-!
# [OS02, Theorem 4.1] (Segev): the core for combinatorial complexes

The argument of `OS/S4/Thm41/Core.lean` ([OS02]'s proof of Theorem 4.1; the statement is Segev's
[S1, Theorem 3.4]), with the topology removed. Suppose `K^G` is disconnected.
For a proper `H`, cover `X^{>H}` by the fixed families `K^{K'}` (`H < K' < G`) and the components
of `K^G` (graph components, `CombComplex/Components.lean`). The generic nerve lemma, two tops and
the order embedding give `H₁(Δ{K' | H < K' < G}) = 0`. This contradicts `Prop18.false_of_hyp`.
-/

open Finsupp CDCompact.Smith CDCompact.Nerve Set Sum

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

section Nerve

variable [Finite G] (hK : K.Acyclic)
  (hH : ∀ H : Subgroup G, H ≠ ⊤ → K.perm.FixExact (H : Set G))
  (hZ : ∀ q, ExactAt K.d (fun n => supported ℤ ℤ (K.perm.FixOf ((⊤ : Subgroup G) : Set G) n))
    (q + 2))
  {a₁ a₂ : K.V} (ha₁ : ∀ g : G, g • a₁ = a₁) (ha₂ : ∀ g : G, g • a₂ = a₂)
  (hc : K.cls a₁ ≠ K.cls a₂)

include hK hH hZ ha₁ ha₂ hc in
/-- **`Δ({K' | H < K' < G})` has `H₁ = 0`** when `K^G` is disconnected. -/
theorem nerveExact (H : Subgroup G) :
    ExactAt (C := fun n => Nerve.oS {K' : Subgroup G // H < K' ∧ K' ≠ ⊤} n →₀ ℤ)
      (Nerve.od {K' : Subgroup G // H < K' ∧ K' ≠ ⊤}) (fun _ => ⊤) 2 := by
  classical
  let : ∀ n, MulAction G (K.S n) := K.sAct
  let ι := {K' : Subgroup G // H < K' ∧ K' ≠ ⊤}
  let Cp := {S : Set K.V // ∃ a, (∀ g : G, g • a = a) ∧ S = K.cls a}
  let Q := Lex (ι ⊕ Cp)
  have hCp_le : ∀ c c' : Cp, c ≤ c' → c = c' := by
    rintro ⟨_, a, ha, rfl⟩ ⟨_, a', ha', rfl⟩ h
    apply Subtype.ext
    have hmem : a ∈ K.cls a' := h (Graph.conn_refl _ _)
    exact (K.cls_eq_of_mem hmem).symm
  have hcls : ∀ c : Cp, K.IsClass c.1 := by
    rintro ⟨_, a, -, rfl⟩; exact K.isClass_cls a
  let Ec : Q → ∀ m, Set (K.S m) := fun q =>
    Sum.elim (fun K' : ι => fun m => K.perm.FixOf (K'.1 : Set G) m) (fun c : Cp => K.cf c.1)
      (ofLex q)
  have hEl : ∀ K' : ι, Ec (toLex (inl K')) = fun m => K.perm.FixOf (K'.1 : Set G) m :=
    fun _ => rfl
  have hEr : ∀ c : Cp, Ec (toLex (inr c)) = K.cf c.1 := fun _ => rfl
  have hfixmono : ∀ {P P' : Subgroup G}, P ≤ P' → ∀ m,
      K.perm.FixOf (P' : Set G) m ⊆ K.perm.FixOf (P : Set G) m :=
    fun hle m s hs h hh => hs h (hle hh)
  have hE : GNerveCover K.d Ec :=
    { anti := fun {α β} hαβ m => by
        induction α using Lex.rec with
        | h α =>
        induction β using Lex.rec with
        | h β =>
        rcases α with K' | c <;> rcases β with K'' | c'
        · exact hfixmono ((Lex.inl_le_inl_iff (α := ι) (β := Cp)).mp hαβ) m
        · exact (K.cf_subset_fix c'.1 m).trans (hfixmono le_top m)
        · exact absurd hαβ Lex.not_inr_le_inl
        · rw [hCp_le c c' ((Lex.inr_le_inr_iff (α := ι) (β := Cp)).mp hαβ)]
      one := fun α => by
        induction α using Lex.rec with
        | h α =>
        rcases α with K' | c
        · exact K.fixOf_one _
        · rfl
      closed := fun α m σ hσ => by
        induction α using Lex.rec with
        | h α =>
        rcases α with K' | c
        · exact K.perm.d_mem_fixOf _ (single_mem_supported ℤ 1 hσ)
        · exact K.famClosed_cf (hcls c) m _ (single_mem_supported ℤ 1 hσ)
      max := fun n s hs => by
        by_cases hsZ : s ∈ K.perm.FixOf ((⊤ : Subgroup G) : Set G) (n + 2)
        · set x := K.anchor n s
          have hx : ∀ g : G, g • x = x := K.anchor_fixed n s hsZ
          let cx : Cp := ⟨K.cls x, x, hx, rfl⟩
          refine ⟨toLex (inr cx), ⟨hsZ, Graph.conn_refl _ _⟩, fun β hβ => ?_⟩
          induction β using Lex.rec with
          | h β =>
          rcases β with K' | c
          · exact Lex.inl_le_inr _ _
          · have hmem : x ∈ c.1 := hβ.2
            obtain ⟨a, ha, hca⟩ := c.2
            have : c = cx := by
              apply Subtype.ext
              change c.1 = K.cls x
              rw [hca] at hmem ⊢
              exact K.cls_eq_of_mem hmem
            rw [this]
        · obtain ⟨_, ⟨α, rfl⟩, hα⟩ := hs
          induction α using Lex.rec with
          | h α =>
          rcases α with K' | c
          · change s ∈ K.perm.FixOf (K'.1 : Set G) (n + 2) at hα
            have hKs : K'.1 ≤ MulAction.stabilizer G s :=
              fun h hh => MulAction.mem_stabilizer_iff.mpr (hα h hh)
            have hst : MulAction.stabilizer G s ≠ ⊤ := fun h =>
              hsZ fun g _ => MulAction.mem_stabilizer_iff.mp (h ▸ Subgroup.mem_top g)
            let γ : ι := ⟨MulAction.stabilizer G s, lt_of_lt_of_le K'.2.1 hKs, hst⟩
            refine ⟨toLex (inl γ), fun h hh => MulAction.mem_stabilizer_iff.mp hh,
              fun β hβ => ?_⟩
            induction β using Lex.rec with
            | h β =>
            rcases β with K'' | c'
            · exact (Lex.inl_le_inl_iff (α := ι) (β := Cp)).mpr
                fun h hh => MulAction.mem_stabilizer_iff.mpr (hβ h hh)
            · exact absurd (K.cf_subset_fix c'.1 _ hβ) hsZ
          · exact absurd (K.cf_subset_fix c.1 _ hα) hsZ
      acyc := fun α m => by
        induction α using Lex.rec with
        | h α =>
        rcases α with K' | c
        · exact hH K'.1 K'.2.2 m
        · obtain ⟨_, a, ha, rfl⟩ := c
          exact K.exactAt_cf ha hZ m }
  -- the two tops
  let c₁ : Cp := ⟨K.cls a₁, a₁, ha₁, rfl⟩
  let c₂ : Cp := ⟨K.cls a₂, a₂, ha₂, rfl⟩
  have : Nonempty Q := ⟨toLex (inr c₁)⟩
  have hinj := Smith.PermComplex.d_injective_of_isEmpty (t := 2) hK (K.perm_bounded 5 le_rfl)
  have hY : ExactAt K.d (fun n => supported ℤ ℤ (gCov Ec n)) 3 := by
    intro z _ hdz
    have hz0 : z = 0 := hinj (by rw [map_zero]; exact hdz)
    exact ⟨0, zero_mem _, by rw [map_zero, hz0]⟩
  have : Unique (K.S 1) := inferInstanceAs (Unique PUnit)
  have hQ := exactAt_gnerve (inferInstanceAs (IsEmpty PEmpty)) K.dd hE 3 hY
  have hQ' : ExactAt (od Q) (fun m => supported ℤ ℤ (inP (univ : Set Q) m)) 3 := by
    have : (fun m => supported ℤ ℤ (inP (univ : Set Q) m)) = fun _ => ⊤ := by
      funext m
      have : inP (univ : Set Q) m = univ := by
        match m with
        | 0 => rfl
        | 1 => rfl
        | _ + 2 => exact eq_univ_of_forall fun _ _ => trivial
      rw [this, supported_univ]
    rw [this]; exact hQ
  have hnlt : ∀ (c : Cp) (x : Q), ¬ toLex (inr c) < x := by
    intro c x hx
    induction x using Lex.rec with
    | h x =>
    rcases x with K' | c'
    · exact Lex.not_inr_le_inl hx.le
    · exact hx.ne (by rw [hCp_le c c' ((Lex.inr_le_inr_iff (α := ι) (β := Cp)).mp hx.le)])
  let f : ι ↪o Q := OrderEmbedding.ofMapLEIff (fun K' => toLex (inl K'))
    (fun _ _ => Lex.inl_le_inl_iff)
  have h2 := exactAt_of_two_tops (P := range f) (Q := univ) (t₁ := toLex (inr c₁))
    (t₂ := toLex (inr c₂)) (subset_univ _) trivial trivial
    (fun h => hc (congrArg Subtype.val (inr_injective (toLex.injective h))))
    (by rintro _ ⟨K', rfl⟩; exact Lex.inl_lt_inr _ _)
    (by rintro _ ⟨K', rfl⟩; exact Lex.inl_lt_inr _ _)
    (fun x _ => hnlt c₁ x)
    (fun x _ hx => by
      induction x using Lex.rec with
      | h x =>
      rcases x with K' | c
      · exact ⟨K', rfl⟩
      · exact absurd hx (fun h => hnlt c (toLex (inr c₁)) (by
          have := hCp_le c c₁ ((Lex.inr_le_inr_iff (α := ι) (β := Cp)).mp h.le)
          rw [this] at h; exact absurd h (lt_irrefl _))))
    0 hQ'
  exact exactAt_of_embed f 2 h2

end Nerve

end CDCompact.Comb.CombComplex
