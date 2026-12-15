/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Lemma32Counts
import CDCompact.Cited.Rim.Statement
import Mathlib.RepresentationTheory.Basic
import CDCompact.OS.AppC.PropC4RankOne
import CDCompact.Shared.RepresentationTheory.StablyFree
import CDCompact.OS.S1.Prop17Kunneth
import CDCompact.OS.S2.Cor25

/-!
# [OS02, Lemma 3.2], the simple-group clause

`osLemma32Simple`: let `G` be simple, and let `F` satisfy the hypotheses of [OS02, Lemma 3.2].
Assume also that `Δ(F_{>1})` is connected (`H̃_0 = 0`). Then, given [OS02, Prop. 1.7] and
[OS02, Prop. C.4], there is a combinatorial H-universal `(G, F)`-complex with:
* no free vertices and no free edges;
* exactly `i_F(1)` orbits of free `2`-cells.

**On the connectivity hypothesis.** It is used to attach only free `2`-cells to `X_s` by
[OS02, Prop. 0.2(c)], with `H̃_*(X_s)` concentrated in degree `1`: one has
`H̃_0(X_s) ≅ H̃_0(Δ(F_{>1}))`. Since `F` contains all solvable subgroups, the connectivity of
`Δ(F_{>1})` is related to that of the "solubility graph" of `G`, a CFSG-dependent result; here it
is an explicit hypothesis.

Ingredients:
* `reach_all`: in a combinatorial complex with `H̃_0 = 0`, every vertex is reached from `v₀` by
  a walk (the component functional kills boundaries);
* `stablyFree_of_paths`: [OS02, Prop. 1.7] for `K^H` when the `H`-fixed graph is connected from
  an `H`-fixed `v₀`;
* `step2_fixExact_of` with `a = 0` loops, when `H_1` is already free (C.4 on `N(1)/1 ≅ G`).
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

/-! ### Connectivity from `H̃_0 = 0` -/

section Reach

variable (K : CombComplex G) (v₀ : K.V)

/-- The vertices reachable from `v₀` by a walk. -/
def Reach : Set K.V :=
  {v | ∃ l, IsWalk K.src K.tgt v₀ l ∧ walkEnd K.src K.tgt v₀ l = v}

omit [Finite G] in
lemma src_mem_reach_iff (e : K.E) : K.src e ∈ Reach K v₀ ↔ K.tgt e ∈ Reach K v₀ := by
  constructor
  · rintro ⟨l, hw, he⟩
    refine ⟨l ++ [(e, true)], ?_, ?_⟩
    · rw [isWalk_append]
      exact ⟨hw, by rw [he]; simp [IsWalk, stStart]⟩
    · rw [walkEnd_append, he]; simp [walkEnd, stEnd]
  · rintro ⟨l, hw, he⟩
    refine ⟨l ++ [(e, false)], ?_, ?_⟩
    · rw [isWalk_append]
      exact ⟨hw, by rw [he]; simp [IsWalk, stStart]⟩
    · rw [walkEnd_append, he]; simp [walkEnd, stEnd]

omit [Finite G] in
/-- **`H̃_0 = 0` makes every vertex reachable.** -/
theorem reach_all
    (h1 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf ((⊥ : Subgroup G) : Set G) n)) 1)
    (v : K.V) : v ∈ Reach K v₀ := by
  classical
  let f : (K.V →₀ ℤ) →ₗ[ℤ] ℤ :=
    Finsupp.linearCombination ℤ (fun v => if v ∈ Reach K v₀ then (0 : ℤ) else 1)
  have hf : ∀ c : K.E →₀ ℤ, f (Tree.bd K.src K.tgt c) = 0 := by
    intro c
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single e n =>
      rw [Tree.bd_single]
      have := src_mem_reach_iff K v₀ e
      simp only [f, map_zsmul, map_sub, linearCombination_single, one_smul]
      by_cases hs : K.src e ∈ Reach K v₀
      · rw [if_pos hs, if_pos (this.mp hs)]; simp
      · rw [if_neg hs, if_neg (fun h => hs (this.mpr h))]; simp
  have hv₀ : v₀ ∈ Reach K v₀ := ⟨[], trivial, rfl⟩
  set z : K.V →₀ ℤ := single v 1 - single v₀ 1
  have hz : z ∈ supported ℤ ℤ (K.perm.FixOf ((⊥ : Subgroup G) : Set G) 2) := by
    rw [mem_supported]; intro s _; exact Smith.PermComplex.mem_fixOf_bot s
  have hdz : K.perm.d 1 z = 0 := by
    show K.d 1 z = 0
    rw [CombComplex.d_one_apply, map_sub, Tree.aug_single, Tree.aug_single, sub_self,
      single_zero]
  obtain ⟨c, -, hc⟩ := h1 z hz hdz
  have h := hf c
  rw [show Tree.bd K.src K.tgt c = z from hc] at h
  by_contra hv
  simp [f, z, map_sub, linearCombination_single, if_neg hv, if_pos hv₀] at h

end Reach

/-! ### [OS02, Prop. 1.7] for a connected fixed graph -/

/-- **[OS02, Prop. 1.7] for `K^H`**, when the `H`-fixed graph is connected from an `H`-fixed
vertex. -/
theorem stablyFree_of_paths (K : CombComplex G) [Finite K.V] [Finite K.E]
    [Finite K.F] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {H : Subgroup G}
    (hH : H ∈ F) (hK : K.perm.IsFCx F) (hex : ∀ L ∈ F, H < L → K.perm.FixExact (L : Set G))
    {v₀ : K.V} (hv : ∀ h ∈ H, h • v₀ = v₀) (P : K.V → List (K.E × Bool))
    (hP : ∀ v, (∀ h ∈ H, h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ H, h • p.1 = p.1)
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    (htf : TorsionFreeFix K.perm H) :
    Module.IsStablyFree (MonoidAlgebra ℤ (WH H)) (HomC (K.perm.weyl H).dG 3) := by
  have hfin : K.perm.IsFin := CombComplex.perm_isFin K
  have hconc : ∀ j, j ≠ 1 + 1 →
      ExactAt (C := fun n => (K.perm.weyl H).S n →₀ ℤ) (K.perm.weyl H).d (fun _ => ⊤) j := by
    intro j hj
    rw [weyl_exactAt_iff]
    rcases j with _ | _ | _ | j
    · exact exactAt0_of_fixedVertex K H hv
    · exact exactAt1_of_paths hP
    · exact absurd rfl hj
    · rcases j with _ | j
      · exact h3
      · exact exactAt_of_ge_four K _ (by omega)
  have hfree : Module.Free ℤ (HomC (K.perm.weyl H).dG (1 + 2)) :=
    free_homC_of_torsionFreeFix hfin htf
  exact osProp17Chain (WH H) (K.perm.weyl H) (weyl_isAug (CombComplex.perm_isAug K) H)
    (weyl_isFin hfin H) 5 (weyl_bounded (CombComplex.perm_bounded K) H)
    (fun P hP => weyl_fix_exact_or_empty hF hK hex P hP)
    (fun p _ P hp hP => weyl_fix_pGroup hF hH hex p P hp hP) 1 le_rfl hconc hfree

/-! ### `N(1)/1 ≅ G` is simple -/

lemma isSimpleGroup_WH_bot [hs : IsSimpleGroup G] : IsSimpleGroup (WH (⊥ : Subgroup G)) := by
  let φ : G →* WH (⊥ : Subgroup G) :=
    (QuotientGroup.mk' _).comp
      (MonoidHom.codRestrict (MonoidHom.id G) (NH (⊥ : Subgroup G)) fun g =>
        Subgroup.mem_normalizer_iff.mpr fun h => by simp [Subgroup.mem_bot])
  have hsurj : Function.Surjective φ := by
    intro q
    induction q using QuotientGroup.induction_on with
    | H n => exact ⟨n.1, rfl⟩
  have hinj : Function.Injective φ := by
    rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
    intro g hg
    rw [MonoidHom.mem_ker] at hg
    have := (QuotientGroup.eq_one_iff _).mp hg
    rw [Subgroup.mem_subgroupOf, Subgroup.mem_bot] at this
    exact Subgroup.mem_bot.mpr this
  have : Nontrivial (WH (⊥ : Subgroup G)) :=
    (Function.Injective.nontrivial (α := G) hinj)
  exact IsSimpleGroup.isSimpleGroup_of_surjective φ hsurj

/-! ### No new edges when there are no loops -/

omit [Finite G] in
/-- Attaching an empty family of edges keeps `AllStabD`. -/
theorem allStabD_attachEdges_of_isEmpty (K : CombComplex G) (H : Subgroup G)
    {R : ℕ → Subgroup G → Prop} (ι : Type) [IsEmpty ι] (a b : ι → K.V)
    (ha : ∀ i, ∀ h ∈ H, h • a i = a i) (hb : ∀ i, ∀ h ∈ H, h • b i = b i)
    (hK : AllStabD K R) : AllStabD (attachEdges K H ι a b ha hb) R := by
  intro n s
  rcases n with _ | _ | n
  · exact hK 0 s
  · rcases s with e | x
    · have := hK 1 e
      rwa [show stabilizer G (Sum.inl e : (attachEdges K H ι a b ha hb).perm.S (0 + 1 + 2)) =
        stabilizer G e from MulAction.stabilizer_inl e]
    · exact isEmptyElim (x : (G ⧸ H) × ι).2
  · rcases n with _ | n
    · exact hK 2 s
    · exact PEmpty.elim s

/-! ### The `ℤ`-rank of `H_1` at `⊥` -/

/-- **The `ℤ`-rank of `H_1` at `⊥` is `|G| · i_F(1)`, here `|G|`.** Let `K` have all cell
stabilizers nontrivial and `K^L` exact for every `L ∈ F ∖ {1}`, with stably free `H_1` at `⊥`.
By stable freeness, attaching `a` free loops makes `H_1` free on some basis `κ`; attaching `κ`
free `2`-cells gives an H-universal complex (`step2_fixExact_of_basis`). By [OS02, Lemma 2.3] at
`⊥` (`stabEulerP_eq`), `|G| (|κ| - a) = |G| i_F(1) = |G|`, so `|κ| = a + 1`, and
`rank_ℤ H_1 + a |G| = |κ| |G|` (`MonoidAlgebra.finrank_int_add_of_prod_linearEquiv`). -/
theorem finrank_homC_bot_of_eulerIndex (K : CombComplex G) [Finite K.V] [Finite K.E]
    [Finite K.F] {F : Set (Subgroup G)} (hbot : (⊥ : Subgroup G) ∈ F) (hK : K.perm.IsFCx F)
    (hex : ∀ L ∈ F, L ≠ ⊥ → K.perm.FixExact (L : Set G))
    (hst : ∀ n (s : K.perm.S (n + 2)),
      @stabilizer G (K.perm.S (n + 2)) _ (K.perm.mulAction (n + 2)) s ≠ ⊥)
    {v₀ : K.V} (hv : ∀ h ∈ (⊥ : Subgroup G), h • v₀ = v₀) (P : K.V → List (K.E × Bool))
    (hP : ∀ v, (∀ h ∈ (⊥ : Subgroup G), h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ (⊥ : Subgroup G), h • p.1 = p.1)
    (h3 : ExactAt K.perm.d
      (fun n => supported ℤ ℤ (K.perm.FixOf ((⊥ : Subgroup G) : Set G) n)) 3)
    [Module.Finite (MonoidAlgebra ℤ (WH (⊥ : Subgroup G))) (HomC (K.perm.weyl ⊥).dG 3)]
    (hsf : Module.IsStablyFree (MonoidAlgebra ℤ (WH (⊥ : Subgroup G)))
      (HomC (K.perm.weyl ⊥).dG 3))
    (hi : eulerIndex F ⊥ = 1) :
    Module.finrank ℤ (HomC (K.perm.weyl ⊥).dG 3) = Nat.card (WH (⊥ : Subgroup G)) := by
  -- `H_1 × ℤ[G]ᵃ` is free
  obtain ⟨N, _, _, _, _, hNf⟩ := Module.IsStablyFree.exist_free_prod
    (MonoidAlgebra ℤ (WH (⊥ : Subgroup G))) (HomC (K.perm.weyl ⊥).dG 3)
  let bN := Module.Free.chooseBasis (MonoidAlgebra ℤ (WH (⊥ : Subgroup G))) N
  have : Finite (Module.Free.ChooseBasisIndex (MonoidAlgebra ℤ (WH (⊥ : Subgroup G))) N) :=
    Module.Finite.finite_basis bN
  have : Fintype (Module.Free.ChooseBasisIndex (MonoidAlgebra ℤ (WH (⊥ : Subgroup G))) N) :=
    Fintype.ofFinite _
  let a := Fintype.card (Module.Free.ChooseBasisIndex (MonoidAlgebra ℤ (WH (⊥ : Subgroup G))) N)
  let eN : N ≃ₗ[MonoidAlgebra ℤ (WH (⊥ : Subgroup G))]
      (Fin a →₀ MonoidAlgebra ℤ (WH (⊥ : Subgroup G))) :=
    bN.repr.trans (Finsupp.domLCongr (Fintype.equivFin _))
  have hfree1 : Module.Free (MonoidAlgebra ℤ (WH (⊥ : Subgroup G)))
      (HomC ((attachLoops K ⊥ a v₀ hv).perm.weyl ⊥).dG 3) :=
    Module.Free.of_equiv (((LinearEquiv.refl _ _).prodCongr eN).trans (psiEquiv K ⊥ a v₀ hv))
  obtain ⟨κ, hκ, b, γ, hγ, hw, hcl, hfix⟩ :=
    step2_fixExact_of_basis K ⊥ v₀ hv P hP h3 a hfree1
  -- the attached complex is H-universal
  have : Finite (attachLoops K ⊥ a v₀ hv).E := finite_attachEdges_E K ⊥ (Fin a) _ _ _ _
  have hfV : Finite (attachCells (attachLoops K ⊥ a v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ
    hw hcl).V := ‹Finite K.V›
  have hfE : Finite (attachCells (attachLoops K ⊥ a v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ
    hw hcl).E := finite_attachCells_E _ _ _ _ _ _ _ _ _
  have hfF : Finite (attachCells (attachLoops K ⊥ a v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ
    hw hcl).F := finite_attachCells_F _ _ _ _ _ _ _ _ _
  have hQ : ∀ g : G, (⊥ : Subgroup G).map (MulAut.conj g).toMonoidHom ∈ F := fun g => by
    rw [Subgroup.map_bot]; exact hbot
  have hnl : ∀ L : Subgroup G, L ≠ ⊥ → ∀ g : G, ¬ L ≤ (⊥ : Subgroup G).map
      (MulAut.conj g).toMonoidHom := fun L hL g hle =>
        hL (le_bot_iff.mp (by rwa [Subgroup.map_bot] at hle))
  have hU : (attachCells (attachLoops K ⊥ a v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw
      hcl).perm.HUniv F := by
    refine ⟨allStab_attachCells (attachLoops K ⊥ a v₀ hv) ⊥ hQ κ _ γ _ hγ hw hcl
      (allStab_attachEdges K ⊥ hQ (Fin a) _ _ _ _ hK), fun L hL => ?_⟩
    by_cases hL0 : L = ⊥
    · subst hL0; exact hfix
    · exact (attachCells_fixExact_iff_of_not_le (attachLoops K ⊥ a v₀ hv) ⊥ κ _ γ _ hγ hw hcl L
        (hnl L hL0)).mpr ((attachEdges_fixExact_iff_of_not_le K ⊥ (Fin a) _ _ _ _ L
          (hnl L hL0)).mpr (hex L hL hL0))
  -- [OS02, Lemma 2.3] at `⊥`
  have hE := stabEulerP_eq (CombComplex.perm_isAug _) (CombComplex.perm_isFin _) (N := 3)
    (CombComplex.perm_bounded _) hU ⊥ hbot
  -- counting free cells
  have hc0 : stabCountP (attachCells (attachLoops K ⊥ a v₀ hv) ⊥ κ (fun _ => v₀) γ
      (fun _ => hv) hγ hw hcl).perm 0 ⊥ = 0 :=
    @Nat.card_of_isEmpty _ ⟨fun s => hst 0 s.1 s.2⟩
  have hc1 : stabCountP (attachCells (attachLoops K ⊥ a v₀ hv) ⊥ κ (fun _ => v₀) γ
      (fun _ => hv) hγ hw hcl).perm 1 ⊥ = Nat.card (G ⧸ (⊥ : Subgroup G)) * a := by
    have hs : ∀ x : CosetCell (⊥ : Subgroup G) (Fin a),
        stabilizer G (Sum.inr x : (attachLoops K ⊥ a v₀ hv).E) = ⊥ := fun x =>
      (attachEdges_stabilizer K ⊥ (Fin a) x).trans (Subgroup.map_bot _)
    refine (Nat.card_eq_of_bijective (α := CosetCell (⊥ : Subgroup G) (Fin a))
      (fun x => ⟨Sum.inr x, hs x⟩) ⟨fun x y h => Sum.inr_injective (congrArg Subtype.val h),
        ?_⟩).symm.trans ?_
    · rintro ⟨e | x, h⟩
      · exact absurd ((MulAction.stabilizer_inl e).symm.trans h) (hst 1 e)
      · exact ⟨x, rfl⟩
    · rw [show Nat.card (CosetCell (⊥ : Subgroup G) (Fin a)) =
        Nat.card ((G ⧸ (⊥ : Subgroup G)) × Fin a) from rfl, Nat.card_prod,
        Nat.card_eq_fintype_card (α := Fin a), Fintype.card_fin]
  have hc2 : stabCountP (attachCells (attachLoops K ⊥ a v₀ hv) ⊥ κ (fun _ => v₀) γ
      (fun _ => hv) hγ hw hcl).perm 2 ⊥ = Nat.card (G ⧸ (⊥ : Subgroup G)) * Nat.card κ := by
    have hs : ∀ x : CosetCell (⊥ : Subgroup G) κ,
        stabilizer G (Sum.inr x : (attachCells (attachLoops K ⊥ a v₀ hv) ⊥ κ (fun _ => v₀) γ
          (fun _ => hv) hγ hw hcl).F) = ⊥ := fun x =>
      (attachCells_stabilizer (attachLoops K ⊥ a v₀ hv) ⊥ κ x).trans (Subgroup.map_bot _)
    refine (Nat.card_eq_of_bijective (α := CosetCell (⊥ : Subgroup G) κ)
      (fun x => ⟨Sum.inr x, hs x⟩) ⟨fun x y h => Sum.inr_injective (congrArg Subtype.val h),
        ?_⟩).symm.trans ?_
    · rintro ⟨σ | x, h⟩
      · exact absurd ((MulAction.stabilizer_inl σ).symm.trans h) (hst 2 σ)
      · exact ⟨x, rfl⟩
    · rw [show Nat.card (CosetCell (⊥ : Subgroup G) κ) =
        Nat.card ((G ⧸ (⊥ : Subgroup G)) × κ) from rfl, Nat.card_prod]
  have hq : Nat.card (G ⧸ (⊥ : Subgroup G)) = Nat.card G :=
    Nat.card_congr (QuotientGroup.quotientBot (G := G)).toEquiv
  have hrel : ((⊥ : Subgroup G).relIndex (Subgroup.normalizer ((⊥ : Subgroup G) : Set G)) : ℚ) =
      Nat.card G := by
    rw [Subgroup.relIndex_bot_left, Subgroup.normalizer_eq_top_iff.mpr inferInstance,
      Subgroup.card_top]
  have hG : (0 : ℚ) < Nat.card G := by exact_mod_cast Nat.card_pos
  unfold eulerIndex at hi
  rw [hrel, div_eq_one_iff_eq hG.ne'] at hi
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, hc0, hc1, hc2, hq] at hE
  have hκa : Nat.card κ = a + 1 := by
    have h' : ((Nat.card G : ℤ) : ℚ) * (Nat.card κ : ℚ) = (Nat.card G : ℚ) * ((a : ℚ) + 1) := by
      have := congrArg (fun z : ℤ => (z : ℚ)) hE
      push_cast at this
      push_cast
      linarith
    have := mul_left_cancel₀ hG.ne' (by exact_mod_cast h' :
      (Nat.card G : ℚ) * (Nat.card κ : ℚ) = (Nat.card G : ℚ) * ((a : ℚ) + 1))
    exact_mod_cast this
  have := MonoidAlgebra.finrank_int_add_of_prod_linearEquiv (W := WH (⊥ : Subgroup G))
    (HomC (K.perm.weyl ⊥).dG 3) a κ ((psiEquiv K ⊥ a v₀ hv).trans b.repr)
  rw [hκa, add_mul, one_mul] at this
  linarith

/-! ### The theorem -/

/-- The cell types of the simple-group clause: maximal vertices, nontrivial non-maximal edges,
free `2`-cells. -/
def R32s (F : Set (Subgroup G)) : ℕ → Subgroup G → Prop
  | 0, L => IsMaxIn F L
  | 1, L => ¬ IsMaxIn F L ∧ L ≠ ⊥
  | 2, L => L = ⊥ ∧ ¬ IsMaxIn F L
  | _ + 3, _ => True

/-- **[OS02, Lemma 3.2], the simple-group clause** (given [OS02, Prop. 1.7], [OS02, Prop. C.4] in
rank one, `i_F(1) = 1` and connectivity of `Δ(F_{>1})`). -/
theorem osLemma32Simple [IsSimpleGroup G]
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, H ≠ ⊥ → ChainCritical F H → ¬ IsMaxIn F H → OS32Cond F H)
    (hconn : ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F ⊥) n)) 1)
    (hi : eulerIndex F ⊥ = 1) :
    ∃ K : CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F ∧
      AllStabD K (R32s F) ∧ (orbTypeCount K.perm ⊥ 2 : ℚ) = eulerIndex F ⊥ := by
  have hbot : (⊥ : Subgroup G) ∈ F := by
    obtain ⟨H, hH⟩ := hF.nonempty
    exact hF.le_mem H hH ⊥ bot_le
  have hbm : ¬ IsMaxIn F ⊥ := by
    intro hm
    obtain ⟨g, hg⟩ := exists_ne (1 : G)
    have h := hm.2 _ (hF.zpowers_mem g) bot_le
    exact hg (Subgroup.mem_bot.mp (h ▸ Subgroup.mem_zpowers g))
  -- the graph on the nontrivial members
  obtain ⟨Es, hgood⟩ := P18.exists_good_on hF (F₀ := Fc F) (fun _ h => h.1)
    (fun M hM => ⟨hM.1, chainCritical_of_isMaxIn hM⟩)
    (fun H hH g => ⟨hF.conj_mem H hH.1 g, (chainCritical_conj hF H g).mpr hH.2⟩)
    (T := Fne F)
    (fun H hH h0 => by
      have : ¬ ChainCritical F H := fun hc => h0 ⟨hH.1, hc⟩
      unfold ChainCritical at this
      exact not_not.mp this)
    (fun H h0 hT hm => nerveHomDimLE_critAbove hF (hN H h0.1 hT.2 h0.2 hm)) _ _ rfl
    (shape_fne hF) subset_rfl
  set K₀ := P18.toComb hF hgood
  have hK := inv2_toComb hF hbm hgood
  have := hK.finV; have := hK.finE; have := hK.finF
  have : IsEmpty K₀.F := inferInstanceAs (IsEmpty PEmpty)
  have hD₀ : AllStabD K₀ (R32s F) := by
    intro n s
    rcases n with _ | _ | n
    · show IsMaxIn F (@MulAction.stabilizer G K₀.V _ K₀.actV s)
      rw [P18.stabilizer_toComb_V hF hgood s]
      exact s.2
    · refine ⟨?_, (hK.stab 1 s).2⟩
      show ¬ IsMaxIn F (@MulAction.stabilizer G K₀.E _ K₀.actE s)
      rw [P18.stabilizer_toComb_E hF hgood s]
      exact P18.not_isMaxIn_stabilizer hF hgood s.2
    · rcases n with _ | n
      · exact (s : PEmpty).elim
      · exact (s : PEmpty).elim
  have hFC : K₀.perm.IsFCx F := isFCx_of_allStab (S := Fne F) (fun _ h => h.1) hK.stab
  have hex : ∀ L ∈ F, ⊥ < L → K₀.perm.FixExact (L : Set G) := fun L hL hlt =>
    hK.exact L ⟨hL, hlt.ne'⟩
  have hHst : ∀ n (s : K₀.perm.S (n + 2)),
      @stabilizer G (K₀.perm.S (n + 2)) _ (K₀.perm.mulAction (n + 2)) s ≠ ⊥ := fun n s =>
    And.right (hK.stab n s)
  have hne : (famGe F {L | ⊥ < L}).Nonempty := by
    obtain ⟨M, hM, -⟩ := P18.exists_isMaxIn (F := F) hbot
    exact ⟨M, hM.1, M, bot_lt_iff_ne_bot.mpr fun h => hbm (h ▸ hM), le_rfl⟩
  have hA := CombComplex.perm_isAug K₀
  -- `K₀` is connected
  have h1 : ExactAt K₀.perm.d
      (fun n => supported ℤ ℤ (K₀.perm.FixOf ((⊥ : Subgroup G) : Set G) n)) 1 := by
    rw [famAbove_eq_famGe] at hconn
    exact (exactAt_fixOf_iff_nerve hA hFC hHst hex hne 1).mp
      ((exactAt_inP_iff_subtype _ 1).mp hconn)
  obtain ⟨v₀, -⟩ := hK.fixv ⊥ hbot
  have hv : ∀ h ∈ (⊥ : Subgroup G), h • v₀ = v₀ := fun h hh => by
    rw [Subgroup.mem_bot.mp hh, one_smul]
  choose P hPw hPe using fun v => reach_all K₀ v₀ h1 v
  have hP : ∀ v, (∀ h ∈ (⊥ : Subgroup G), h • v = v) → IsWalk K₀.src K₀.tgt v₀ (P v) ∧
      walkEnd K₀.src K₀.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ (⊥ : Subgroup G), h • p.1 = p.1 :=
    fun v _ => ⟨hPw v, hPe v, fun p _ h hh => by rw [Subgroup.mem_bot.mp hh, one_smul]⟩
  -- `H_1(K₀)` is stably free, hence free
  have hsf := stablyFree_of_paths K₀ hF hbot hFC hex hv P hP (exactAt3_of_noCells _ _)
    (torsionFreeFix_of_noCells _ _)
  have hfg := finite_weyl_homC (CombComplex.perm_isFin K₀) (⊥ : Subgroup G) 3
  have hrank : Module.finrank ℤ (HomC (K₀.perm.weyl ⊥).dG 3) = Nat.card (WH (⊥ : Subgroup G)) :=
    finrank_homC_bot_of_eulerIndex K₀ hbot hFC (fun L hL hL0 => hK.exact L ⟨hL, hL0⟩)
      hHst hv P hP (exactAt3_of_noCells _ _) hsf hi
  have hfree0 : Module.Free (MonoidAlgebra ℤ (WH (⊥ : Subgroup G)))
      (HomC (K₀.perm.weyl ⊥).dG 3) :=
    osPropC4RankOne (WH (⊥ : Subgroup G)) isSimpleGroup_WH_bot _ hfg hsf hrank
  have hfree : Module.Free (MonoidAlgebra ℤ (WH (⊥ : Subgroup G)))
      (HomC ((attachLoops K₀ ⊥ 0 v₀ hv).perm.weyl ⊥).dG 3) :=
    Module.Free.of_equiv (psiEquiv K₀ ⊥ 0 v₀ hv)
  obtain ⟨κ, hκ, γ, hγ, hw, hcl, hfix⟩ :=
    step2_fixExact_of K₀ ⊥ v₀ hv P hP (exactAt3_of_noCells _ _) 0 hfree
  have : Finite (attachLoops K₀ ⊥ 0 v₀ hv).E := finite_attachEdges_E K₀ ⊥ (Fin 0) _ _ _ _
  have hfV : Finite (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).V := hK.finV
  have hfE : Finite (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).E := finite_attachCells_E _ _ _ _ _ _ _ _ _
  have hfF : Finite (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).F := finite_attachCells_F _ _ _ _ _ _ _ _ _
  have hQ : ∀ g : G, (⊥ : Subgroup G).map (MulAut.conj g).toMonoidHom ∈ F := fun g => by
    rw [Subgroup.map_bot]; exact hbot
  have hFC' : (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).perm.IsFCx F :=
    allStab_attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ hQ κ _ γ _ hγ hw hcl
      (allStab_attachEdges K₀ ⊥ hQ (Fin 0) _ _ _ _ hFC)
  have hnl : ∀ L : Subgroup G, L ≠ ⊥ → ∀ g : G, ¬ L ≤ (⊥ : Subgroup G).map
      (MulAut.conj g).toMonoidHom := fun L hL g hle =>
        hL (le_bot_iff.mp (by rwa [Subgroup.map_bot] at hle))
  have hU : (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).perm.HUniv F := by
    refine ⟨hFC', fun L hL => ?_⟩
    by_cases hL0 : L = ⊥
    · subst hL0; exact hfix
    · exact (attachCells_fixExact_iff_of_not_le (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ _ γ _ hγ hw hcl L (hnl L hL0)).mpr
        ((attachEdges_fixExact_iff_of_not_le K₀ ⊥ (Fin 0) _ _ _ _ L (hnl L hL0)).mpr
          (hK.exact L ⟨hL, hL0⟩))
  have hD : AllStabD (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl) (R32s F) :=
    allStabD_attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ (fun g => ⟨Subgroup.map_bot _, by rw [Subgroup.map_bot]; exact hbm⟩) κ _ γ
      _ hγ hw hcl (allStabD_attachEdges_of_isEmpty K₀ ⊥ (Fin 0) _ _ _ _ hD₀)
  refine ⟨(attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl), hfV, hfE, hfF, hU, hD, ?_⟩
  -- counting: no free vertices or edges
  have hL23 := permLemma23 (CombComplex.perm_isAug (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl)) (CombComplex.perm_isFin (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl))
    (N := 3) (CombComplex.perm_bounded (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl)) hU ⊥ hbot
  have h0 : orbTypeCount (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).perm ⊥ 0 = 0 :=
    orbTypeCount_eq_zero _ fun s => not_conj_max_nonmax hF (hD 0 s) hbm
  have h1' : orbTypeCount (attachCells (attachLoops K₀ ⊥ 0 v₀ hv) ⊥ κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).perm ⊥ 1 = 0 :=
    orbTypeCount_eq_zero _ fun s ⟨g, hg⟩ => (hD 1 s).2
      ((Subgroup.map_eq_bot_iff_of_injective _ (MulAut.conj g).injective).mp hg)
  rw [hL23]
  simp [Finset.sum_range_succ, h0, h1']

end CDCompact.OSChain
