/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.Lemma32Full
import CDCompact.OS.S2.Cor25
import CDCompact.OS.S1.Prop19
import CDCompact.OS.S3.OSGraph
import CDCompact.OS.S4.Thm41.CombSegev

/-!
# The 1-skeleton of the [OS02, Lemma 3.2] complex for `SLV` is an Oliver–Segev graph

* `CombComplex.oneSkel K`: the `1`-skeleton of a combinatorial `G`-complex (no `2`-cells).
* `orbitEuler_eq_one`: `χ(C/G) = 1` for a finite augmented H-universal `(G, F)`-complex `C`
  (`F` separating), counted on orbits of cells. Proof: orbits counted by `1/[G:G_s]`
  (`MulAction.card_orbits_eq_sum_one_div_index`), cells counted by isotropy (`stabEulerP_eq`), and
  the combinatorial [OS02, Cor. 2.5] identity `∑_{K ∈ F} |K| (1 − χ(N(F_{>K}))) = |G|`
  (`card_eq_sum_card_mul`).
* `osLemma32SimpleCounts_SLV`: `osLemma32SimpleCounts` for `F = SLV G`, plus `K.Acyclic` and
  `¬ K.HasFixedVertex`.
* `isOSGraph_oneSkel`: for such a `K` with one free orbit of `2`-cells, `oneSkel K` is an OS graph.
  The `orbits` clause is `#V/G − #E/G + #F/G = 1` (`orbits_of_counts`), so it needs exactly
  `#F/G = 1`, i.e. `i_SLV(1) = 1`.
* `exists_isOSGraph_SLV`: assembly, given `i_SLV(1) = 1`.
-/

open Subgroup (IsMaxSolvable)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-- **The `1`-skeleton** of a combinatorial `G`-complex: same graph, no `2`-cells. -/
@[reducible] def oneSkel (K : CombComplex G) : CombComplex G where
  V := K.V
  E := K.E
  F := PEmpty
  actV := K.actV
  actE := K.actE
  actF := trivAct PEmpty
  src := K.src
  tgt := K.tgt
  smul_src := K.smul_src
  smul_tgt := K.smul_tgt
  base σ := σ.elim
  walk σ := σ.elim
  isWalk σ := σ.elim
  closed σ := σ.elim
  smul_base _ σ := σ.elim
  smul_walk _ σ := σ.elim

instance (K : CombComplex G) : IsEmpty (oneSkel K).F := inferInstanceAs (IsEmpty PEmpty)

end CDCompact.Comb.CombComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

open Classical in
/-- **`χ(C/G) = 1`** for a finite, bounded, augmented H-universal `(G, F)`-complex, `F`
separating (orbit form of [OS02, Lemma 2.4] + [OS02, Cor. 2.5]). -/
theorem orbitEuler_eq_one {C : PermComplex.{0} G ℤ} (hA : C.IsAug) (hfin : C.IsFin) {N : ℕ}
    (hN : C.Bounded (N + 2)) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hU : C.HUniv F) :
    ∑ n ∈ Finset.range N, (-1 : ℚ) ^ n *
      (Nat.card (orbitRel.Quotient G (C.S (n + 2))) : ℚ) = 1 := by
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  have horb : ∀ n, (Nat.card (orbitRel.Quotient G (C.S (n + 2))) : ℚ) =
      ∑ K ∈ Finset.univ.filter (· ∈ F), (stabCountP C n K : ℚ) / (K.index : ℚ) := fun n => by
    have : Fintype (C.S (n + 2)) := @Fintype.ofFinite _ (hfin (n + 2))
    have e : Nat.card (orbitRel.Quotient G (C.S (n + 2))) =
        Nat.card {ω : orbitRel.Quotient G (C.S (n + 2)) //
          ∀ i : C.S (n + 2), (Quotient.mk _ i : orbitRel.Quotient G (C.S (n + 2))) = ω → True} :=
      (Nat.card_congr (Equiv.subtypeUnivEquiv fun _ _ _ => trivial)).symm
    rw [e, MulAction.card_orbits_eq_sum_one_div_index (fun _ : C.S (n + 2) => True)
      (fun _ _ _ => trivial)]
    rw [← Finset.sum_fiberwise_of_maps_to (g := fun i : C.S (n + 2) => stabilizer G i)
      (t := Finset.univ.filter (· ∈ F)) (fun i _ => by simpa using hU.1 n i)]
    refine Finset.sum_congr rfl fun K _ => ?_
    have hcard : ((Finset.univ.filter (fun _ : C.S (n + 2) => True)).filter
        (fun i => stabilizer G i = K)).card = stabCountP C n K := by
      rw [stabCountP, Nat.card_eq_fintype_card, Fintype.card_subtype, Finset.filter_filter]
      congr 1
    rw [Finset.sum_congr rfl fun i hi =>
      show (1 : ℚ) / ((stabilizer G i).index : ℚ) = 1 / (K.index : ℚ) by
        rw [(Finset.mem_filter.mp hi).2],
      Finset.sum_const, hcard, nsmul_eq_mul, mul_one_div]
  have hG : (Nat.card G : ℚ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
  have hterm : ∀ K ∈ Finset.univ.filter (· ∈ F),
      ∑ n ∈ Finset.range N, (-1 : ℚ) ^ n * ((stabCountP C n K : ℚ) / (K.index : ℚ)) =
        (Nat.card K : ℚ) * ((1 - posetEuler (famAbove F K) : ℤ) : ℚ) / (Nat.card G : ℚ) := by
    intro K hK
    have ha := stabEulerP_eq hA hfin hN hU K (Finset.mem_filter.mp hK).2
    have hmul : (Nat.card K : ℚ) * (K.index : ℚ) = Nat.card G := by
      exact_mod_cast K.card_mul_index
    have hK0 : (Nat.card K : ℚ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    rw [← ha, ← hmul, mul_div_mul_left _ _ hK0]
    push_cast
    rw [Finset.sum_div]
    refine Finset.sum_congr rfl fun n _ => ?_
    ring
  have hsum := card_eq_sum_card_mul (G := G) hF
  have hsumQ : ∑ K ∈ Finset.univ.filter (· ∈ F),
      (Nat.card K : ℚ) * ((1 - posetEuler (famAbove F K) : ℤ) : ℚ) = Nat.card G := by
    have := congrArg (Int.cast : ℤ → ℚ) hsum
    push_cast at this ⊢
    exact this
  simp only [horb, Finset.mul_sum]
  rw [Finset.sum_comm, Finset.sum_congr rfl hterm, ← Finset.sum_div, hsumQ, div_self hG]

end CDCompact.OSChain

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-- In a complex all of whose `2`-cells are free, `orbTypeCount ⊥ 2` counts all `2`-cell
orbits. -/
lemma orbTypeCount_bot_two (K : CombComplex G)
    (h : ∀ σ : K.F, stabilizer G σ = ⊥) :
    orbTypeCount K.perm ⊥ 2 = Nat.card (orbitRel.Quotient G K.F) := by
  refine Nat.card_congr (Equiv.subtypeUnivEquiv fun ω => ?_)
  refine ⟨Quotient.out ω, Quotient.out_eq ω, 1, ?_⟩
  have h' : stabilizer G (Quotient.out ω : K.F) = ⊥ := h _
  show (stabilizer G (Quotient.out ω : K.F)).map _ = ⊥
  rw [h', Subgroup.map_bot]

variable [Finite G]

/-- **Orbit count of the 1-skeleton** from `χ(K/G) = 1`: `#V/G − #E/G + #F/G = 1`. -/
theorem orbits_of_counts (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F]
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : K.perm.HUniv F) :
    (Nat.card (orbitRel.Quotient G K.V) : ℚ) - Nat.card (orbitRel.Quotient G K.E) +
      Nat.card (orbitRel.Quotient G K.F) = 1 := by
  have h := orbitEuler_eq_one (perm_isAug K) (perm_isFin K) (N := 3) (perm_bounded K) hF hU
  simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty] at h
  have e0 : Nat.card (orbitRel.Quotient G (K.perm.S (0 + 2))) =
      Nat.card (orbitRel.Quotient G K.V) := rfl
  have e1 : Nat.card (orbitRel.Quotient G (K.perm.S (1 + 2))) =
      Nat.card (orbitRel.Quotient G K.E) := rfl
  have e2 : Nat.card (orbitRel.Quotient G (K.perm.S (2 + 2))) =
      Nat.card (orbitRel.Quotient G K.F) := rfl
  rw [e0, e1, e2] at h
  linear_combination h

/-- `#V/G = #E/G` when there is exactly one (free) orbit of `2`-cells. -/
theorem orbits_eq_of_one_face (K : CombComplex G) [Finite K.V] [Finite K.E] [Finite K.F]
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : K.perm.HUniv F)
    (h1 : Nat.card (orbitRel.Quotient G K.F) = 1) :
    Nat.card (orbitRel.Quotient G K.V) = Nat.card (orbitRel.Quotient G K.E) := by
  have h := orbits_of_counts K hF hU
  rw [h1] at h
  push_cast at h
  exact_mod_cast (by linarith : (Nat.card (orbitRel.Quotient G K.V) : ℚ) =
    Nat.card (orbitRel.Quotient G K.E))

end CDCompact.Comb.CombComplex

namespace CDCompact.OSChain

open CDCompact.Comb.CombComplex

variable {G : Type} [Group G] [Finite G]

omit [Finite G] in
lemma isMaxIn_SLV_iff {M : Subgroup G} : IsMaxIn (SLV G) M ↔ IsMaxSolvable M :=
  ⟨fun h => ⟨h.1, fun S hS hs => h.2 S hs hS⟩, fun h => ⟨h.1, fun S hs hS => h.2 S hS hs⟩⟩

/-- **[OS02, Lemma 3.2], simple-group clause, `F = SLV G`**, with acyclicity and no fixed
vertex. -/
theorem osLemma32SimpleCounts_SLV [IsSimpleGroup G]
    (hG : ¬ Group.IsSolvable G)
    (hN : ∀ H ∈ SLV G, H ≠ ⊥ → ChainCritical (SLV G) H → ¬ IsMaxIn (SLV G) H →
      OS32Cond (SLV G) H)
    (h1 : MaxGraphConn (SLV G)) (hi : eulerIndex (SLV G) ⊥ = 1) :
    ∃ K : Comb.CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv (SLV G) ∧
      AllStabD K (R32s (SLV G)) ∧ K.Acyclic ∧ ¬ K.HasFixedVertex ∧
      (orbTypeCount K.perm ⊥ 2 : ℚ) = eulerIndex (SLV G) ⊥ ∧
      (∀ M, IsMaxIn (SLV G) M → orbTypeCount K.perm M 0 = 1 ∧ orbTypeCount K.perm M 1 = 0) ∧
      (∀ H ∈ SLV G, H ≠ ⊥ → ¬ IsMaxIn (SLV G) H →
        orbTypeCount K.perm H 0 = 0 ∧
          (orbTypeCount K.perm H 1 : ℚ) = - eulerIndex (SLV G) H) := by
  have hF := isSeparatingFamily_SLV hG
  obtain ⟨K, hV, hE, hFc, hU, hD, hb, hM, hH⟩ := osLemma32SimpleCounts hF hN h1 hi
  have hbot : (⊥ : Subgroup G) ∈ SLV G := hF.le_mem _ (hF.nonempty.some_mem) ⊥ bot_le
  refine ⟨K, hV, hE, hFc, hU, hD, fixExact_bot_iff.mp (hU.2 ⊥ hbot), ?_, hb, hM, hH⟩
  rintro ⟨v, hv⟩
  have hmax : IsMaxIn (SLV G) (stabilizer G v) := hD 0 v
  have htop : stabilizer G v = ⊤ := eq_top_iff.mpr fun g _ => hv g
  exact hF.top_notMem (htop ▸ hmax.1)

/-- **The `1`-skeleton is an OS graph.** For `G` finite nonsolvable and `K` H-universal for
`SLV G` with the cell types of [OS02, Lemma 3.2] (simple clause), one orbit of vertices of type
`G/M` for each maximal solvable `M`, and exactly one orbit of `2`-cells. -/
theorem isOSGraph_oneSkel (hG : ¬ Group.IsSolvable G) (K : Comb.CombComplex G)
    [Finite K.V] [Finite K.E] [Finite K.F] (hU : K.perm.HUniv (SLV G))
    (hD : AllStabD K (R32s (SLV G)))
    (hM : ∀ M, IsMaxIn (SLV G) M → orbTypeCount K.perm M 0 = 1)
    (h2 : orbTypeCount K.perm ⊥ 2 = 1) :
    IsOSGraph (oneSkel K) := by
  have hF := isSeparatingFamily_SLV hG
  have hfree : ∀ σ : K.F, stabilizer G σ = ⊥ := fun σ => (hD 2 σ).1
  refine ⟨inferInstance, ⟨fun v => isMaxIn_SLV_iff.mp (hD 0 v), fun M hMs => ?_⟩, ?_, ?_, ?_⟩
  · -- `StabParam`
    have hMax : IsMaxIn (SLV G) M := isMaxIn_SLV_iff.mpr hMs
    have hc := hM M hMax
    rw [orbTypeCount, Nat.card_eq_one_iff_unique] at hc
    obtain ⟨hsub, ⟨⟨ω, i, -, g, hg⟩⟩⟩ := hc
    have hNM := normalizer_eq_of_maximal hF hMax.1 hMax.2
    have hi : stabilizer G (g • i : K.V) = M := by
      rw [stabilizer_smul_eq_stabilizer_map_conj]; exact hg
    refine ⟨(g • i : K.V), hi, fun y hy => ?_⟩
    have hy' : stabilizer G (y : K.V) = M := hy
    -- `y` and `g • i` lie in the same orbit
    have hconj : ∀ z : K.V, stabilizer G z = M →
        IsConjSubgroup (@stabilizer G (K.perm.S (0 + 2)) _ (K.perm.mulAction (0 + 2)) z) M :=
      fun z hz => ⟨1, by
        show (stabilizer G z).map _ = M
        rw [hz, map_one]
        ext x
        simp⟩
    have heq := congrArg Subtype.val (hsub.elim
      ⟨Quotient.mk _ y, y, rfl, hconj y hy'⟩ ⟨Quotient.mk _ (g • i), g • i, rfl, hconj _ hi⟩)
    obtain ⟨h, hh⟩ : ∃ h : G, h • (g • i : K.V) = y := by
      obtain ⟨h, hh⟩ := Quotient.exact heq
      exact ⟨h, hh⟩
    have hmap : M.map (MulAut.conj h).toMonoidHom = M := by
      have := stabilizer_smul_eq_stabilizer_map_conj h (g • i : K.V)
      rw [hh, hy', hi] at this
      exact this.symm
    have hhN : h ∈ Subgroup.normalizer (M : Set G) := by
      rw [Subgroup.mem_normalizer_iff]
      intro n
      constructor
      · intro hn
        have : (MulAut.conj h).toMonoidHom n ∈ M.map (MulAut.conj h).toMonoidHom :=
          Subgroup.mem_map_of_mem _ hn
        rw [hmap] at this
        simpa using this
      · intro hn
        rw [← hmap] at hn
        obtain ⟨m, hm, hmn⟩ := hn
        have : m = n := by simpa using hmn
        exact this ▸ hm
    rw [hNM, ← hi] at hhN
    rw [← hh]
    exact mem_stabilizer_iff.mp hhN
  · -- forest
    intro H hH hs c hc hbd
    have hHF : H ∈ SLV G := hs
    obtain ⟨w, hw, rfl⟩ := hU.2 H hHF 2 c hc hbd
    have hempty : K.perm.FixOf (H : Set G) (2 + 2) = ∅ := by
      refine eq_empty_of_forall_notMem fun σ hσ => hH ?_
      have hle : H ≤ stabilizer G (σ : K.F) := fun h hh => mem_stabilizer_iff.mpr (hσ h hh)
      rw [hfree σ] at hle
      exact le_bot_iff.mp hle
    have hw' : w ∈ supported ℤ ℤ (K.perm.FixOf (H : Set G) (2 + 2)) := hw
    rw [hempty, supported_empty, Submodule.mem_bot] at hw'
    rw [hw', map_zero]
  · -- connectivity
    intro H hH hs v w hv hw
    have hHF : H ∈ SLV G := hs
    let v' : K.V := v
    let w' : K.V := w
    have hz : (single w' 1 - single v' 1 : K.V →₀ ℤ) ∈
        supported ℤ ℤ (K.perm.FixOf (H : Set G) (1 + 1)) :=
      sub_mem (single_mem_supported ℤ _ fun h hh => hw h hh)
        (single_mem_supported ℤ _ fun h hh => hv h hh)
    have hd : K.d 1 (single w' 1 - single v' 1 : K.V →₀ ℤ) = 0 := by
      rw [d_one_apply, map_sub, CDCompact.Tree.aug_single, CDCompact.Tree.aug_single, sub_self,
        single_zero]
    obtain ⟨c, hc, hcd⟩ := hU.2 H hHF 1 _ hz hd
    exact Graph.conn_of_bd (Es := (oneSkel K).FE H) hc hcd
  · -- orbits
    have h1 : Nat.card (orbitRel.Quotient G K.F) = 1 := by
      rw [← orbTypeCount_bot_two K hfree, h2]
    exact orbits_eq_of_one_face K hF hU h1

/-- **Assembly.** Given [OS02, Prop. 1.7], [OS02, Prop. C.4], the hypotheses of [OS02, Lemma 3.2]
for `SLV G` and `i_SLV(1) = 1`, there is a finite acyclic fixed-point-free combinatorial `G`-complex
whose `1`-skeleton is an OS graph. -/
theorem exists_isOSGraph_SLV [IsSimpleGroup G]
    (hG : ¬ Group.IsSolvable G)
    (hN : ∀ H ∈ SLV G, H ≠ ⊥ → ChainCritical (SLV G) H → ¬ IsMaxIn (SLV G) H →
      OS32Cond (SLV G) H)
    (h1 : MaxGraphConn (SLV G)) (hi : eulerIndex (SLV G) ⊥ = 1) :
    ∃ K : Comb.CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.Acyclic ∧
      ¬ K.HasFixedVertex ∧ K.perm.HUniv (SLV G) ∧ IsOSGraph (oneSkel K) := by
  obtain ⟨K, hV, hE, hFc, hU, hD, hA, hfix, hb, hM, -⟩ :=
    osLemma32SimpleCounts_SLV hG hN h1 hi
  refine ⟨K, hV, hE, hFc, hA, hfix, hU, isOSGraph_oneSkel hG K hU hD (fun M h => (hM M h).1) ?_⟩
  rw [hi] at hb
  exact_mod_cast hb

end CDCompact.OSChain
