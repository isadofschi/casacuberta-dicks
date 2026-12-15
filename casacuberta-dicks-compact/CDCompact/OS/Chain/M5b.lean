/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.M5a
import CDCompact.OS.S1.Prop19
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# [OS02, Cor. 1.10], converse, at chain level

`osCor110Perm_backward`: suppose
* `F` is separating;
* `Δ(F_{>H})` is homologically `1`-dimensional for every non-maximal `H ∈ F`.

Then, given [OS02, Prop. 1.7] (`osProp17Chain`), there is a finite, augmented, graph-like,
`2`-dimensional H-universal `(G, F)`-complex (`InUPerm G F`), realized as a combinatorial complex.
This is [OS02, Prop. 1.8] with `d = 2` off the maximal members.

The construction processes the conjugacy classes of `F` from the largest down. It starts from `base`
(the maximal members) and applies `stage2` at each class.
* `ShapeS F S`: the shape of the processed sets (conjugation-closed, upward closed, containing the
  maximal members).
* `Inv2 F S K`: the invariant (isotropy in `S`, `K^L` exact for `L ∈ S`, fixed vertices).
* `shapeS_step`, `inv2_step`: one stage.
* `exists_inv2_top`: the induction on `(F \ S).ncard`.
-/

open Subgroup (card_conjugateBy map_conj_inv_map_conj map_conj_map_conj map_conj_map_conj_inv map_conj_one)
open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

/-! ### Conjugacy classes -/

/-- The conjugacy class of `H`. -/
def conjCl (H : Subgroup G) : Set (Subgroup G) :=
  {L | ∃ g : G, L = H.map (MulAut.conj g).toMonoidHom}

/-! ### Processed sets -/

/-- The shape of the processed sets. -/
structure ShapeS (F S : Set (Subgroup G)) : Prop where
  sub : S ⊆ F
  conj : ∀ L ∈ S, ∀ g : G, L.map (MulAut.conj g).toMonoidHom ∈ S
  up : ∀ L ∈ S, ∀ M ∈ F, L ≤ M → M ∈ S
  max : Fmax F ⊆ S

/-- The invariant at a processed set `S`. -/
structure Inv2 (F S : Set (Subgroup G)) (K : CombComplex G) : Prop where
  finV : Finite K.V
  finE : Finite K.E
  finF : Finite K.F
  stab : AllStab K (· ∈ S)
  exact : ∀ L ∈ S, K.perm.FixExact (L : Set G)
  fixv : ∀ H ∈ F, ∃ v : K.V, ∀ h ∈ H, h • v = v

omit [Finite G] in
lemma allStab_mono {K : CombComplex G} {Q Q' : Subgroup G → Prop} (h : ∀ L, Q L → Q' L)
    (hK : AllStab K Q) : AllStab K Q' := fun n s => h _ (hK n s)

omit [Finite G] in
lemma isFCx_of_allStab {K : CombComplex G} {F S : Set (Subgroup G)} (hSF : S ⊆ F)
    (hK : AllStab K (· ∈ S)) : K.perm.IsFCx F := fun n s => hSF (hK n s)

/-- Conjugates of maximal members are maximal. -/
lemma isMaxIn_conj {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {M : Subgroup G}
    (hM : IsMaxIn F M) (g : G) : IsMaxIn F (M.map (MulAut.conj g).toMonoidHom) := by
  refine ⟨hF.conj_mem M hM.1 g, fun K hK hle => ?_⟩
  have h1 : M ≤ K.map (MulAut.conj g⁻¹).toMonoidHom := by
    have := Subgroup.map_mono (f := (MulAut.conj g⁻¹).toMonoidHom) hle
    rwa [map_conj_inv_map_conj] at this
  have h2 := hM.2 _ (hF.conj_mem K hK g⁻¹) h1
  rw [← h2, map_conj_map_conj_inv]

/-- The maximal members form a processed set. -/
lemma shapeS_fmax {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) : ShapeS F (Fmax F) where
  sub _ h := h.1
  conj L hL g := isMaxIn_conj hF hL g
  up L hL M hM hle := by
    have := hL.2 M hM hle
    subst this; exact hL
  max _ h := h

/-- Processed subgroups are not subconjugate to an unprocessed `H`. -/
lemma not_le_conj_of_mem {F S : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hS : ShapeS F S)
    {H L : Subgroup G} (hHF : H ∈ F) (hHS : H ∉ S) (hL : L ∈ S) (g : G) :
    ¬ L ≤ H.map (MulAut.conj g).toMonoidHom := by
  intro hle
  have hc := hS.up L hL _ (hF.conj_mem H hHF g) hle
  apply hHS
  have := hS.conj _ hc g⁻¹
  rwa [map_conj_inv_map_conj] at this

/-- An unprocessed member of maximal order has all strictly larger members processed. -/
lemma mem_of_lt_of_maxCard {F S : Set (Subgroup G)} {H L : Subgroup G}
    (hmax : ∀ L ∈ F, L ∉ S → Nat.card L ≤ Nat.card H) (hLF : L ∈ F) (hHL : H < L) : L ∈ S := by
  by_contra hLS
  exact (Subgroup.card_lt_of_lt hHL).not_ge (hmax L hLF hLS)

/-- **The processed set grows by one conjugacy class.** -/
lemma shapeS_step {F S : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hS : ShapeS F S)
    {H : Subgroup G} (hHF : H ∈ F) (hmax : ∀ L ∈ F, L ∉ S → Nat.card L ≤ Nat.card H) :
    ShapeS F (S ∪ conjCl H) where
  sub := union_subset hS.sub fun L ⟨g, hg⟩ => hg ▸ hF.conj_mem H hHF g
  conj L hL g := by
    rcases hL with hL | ⟨g', rfl⟩
    · exact Or.inl (hS.conj L hL g)
    · exact Or.inr ⟨g * g', map_conj_map_conj H g' g⟩
  up L hL M hM hle := by
    rcases hL with hL | ⟨g, rfl⟩
    · exact Or.inl (hS.up L hL M hM hle)
    · rcases eq_or_lt_of_le hle with h | h
      · exact Or.inr ⟨g, h.symm⟩
      · left
        by_contra hMS
        have h1 := Subgroup.card_lt_of_lt h
        rw [card_conjugateBy] at h1
        exact h1.not_ge (hmax M hM hMS)
  max := subset_union_of_subset_left hS.max _

/-! ### Stabilizers by dimension -/

/-- Every `n`-cell of `K` has a stabilizer satisfying `R n`. -/
def AllStabD (K : CombComplex G) (R : ℕ → Subgroup G → Prop) : Prop :=
  ∀ n (s : K.perm.S (n + 2)), R n (@stabilizer G (K.perm.S (n + 2)) _ (K.perm.mulAction (n + 2)) s)

omit [Finite G] in
/-- Attaching edges of type `G/H` preserves `AllStabD` when `R 1` holds on the conjugates of
`H`. -/
theorem allStabD_attachEdges (K : CombComplex G) (H : Subgroup G) {R : ℕ → Subgroup G → Prop}
    (hR : ∀ g : G, R 1 (H.map (MulAut.conj g).toMonoidHom)) (ι : Type) (a b : ι → K.V)
    (ha : ∀ i, ∀ h ∈ H, h • a i = a i) (hb : ∀ i, ∀ h ∈ H, h • b i = b i)
    (hK : AllStabD K R) : AllStabD (attachEdges K H ι a b ha hb) R := by
  intro n s
  rcases n with _ | _ | n
  · exact hK 0 s
  · rcases s with e | x
    · have := hK 1 e
      rwa [show stabilizer G (Sum.inl e : (attachEdges K H ι a b ha hb).perm.S (0 + 1 + 2)) =
        stabilizer G e from MulAction.stabilizer_inl e]
    · rw [show stabilizer G (Sum.inr x : (attachEdges K H ι a b ha hb).perm.S (0 + 1 + 2)) =
        H.map (MulAut.conj x.1.out).toMonoidHom from attachEdges_stabilizer K H ι x]
      exact hR _
  · rcases n with _ | n
    · exact hK 2 s
    · exact PEmpty.elim s

omit [Finite G] in
/-- Attaching `2`-cells of type `G/H` preserves `AllStabD` when `R 2` holds on the conjugates of
`H`. -/
theorem allStabD_attachCells (K : CombComplex G) (H : Subgroup G) {R : ℕ → Subgroup G → Prop}
    (hR : ∀ g : G, R 2 (H.map (MulAut.conj g).toMonoidHom)) (κ : Type) (bs : κ → K.V)
    (γ : κ → List (K.E × Bool))
    (hbs : ∀ j, ∀ h ∈ H, h • bs j = bs j) (hγ : ∀ j, ∀ p ∈ γ j, ∀ h ∈ H, h • p.1 = p.1)
    (hw : ∀ j, IsWalk K.src K.tgt (bs j) (γ j))
    (hcl : ∀ j, walkEnd K.src K.tgt (bs j) (γ j) = bs j) (hK : AllStabD K R) :
    AllStabD (attachCells K H κ bs γ hbs hγ hw hcl) R := by
  intro n s
  rcases n with _ | _ | _ | n
  · exact hK 0 s
  · exact hK 1 s
  · rcases s with σ | x
    · have := hK 2 σ
      rwa [show stabilizer G (Sum.inl σ : (attachCells K H κ bs γ hbs hγ hw hcl).perm.S (0 + 1 + 1 + 2)) =
        stabilizer G σ from MulAction.stabilizer_inl σ]
    · rw [show stabilizer G (Sum.inr x : (attachCells K H κ bs γ hbs hγ hw hcl).perm.S (0 + 1 + 1 + 2)) =
        H.map (MulAut.conj x.1.out).toMonoidHom from attachCells_stabilizer K H κ x]
      exact hR _
  · exact PEmpty.elim s

/-! ### One stage -/

/-- **One stage of the construction, given the fixed-part conditions at `H` directly**: no
`2`-cycles in `K^H` and torsion-free `H_1(K^H)`. It also keeps any dimensionwise condition
`R` on stabilizers that holds for edges and `2`-cells of type `G/H`. -/
theorem inv2_step_ofD {F S : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hS : ShapeS F S) {K : CombComplex G} (hK : Inv2 F S K) {H : Subgroup G} (hHF : H ∈ F)
    (hHS : H ∉ S) (hmax : ∀ L ∈ F, L ∉ S → Nat.card L ≤ Nat.card H)
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    (htf : TorsionFreeFix K.perm H) {R : ℕ → Subgroup G → Prop} (hRK : AllStabD K R)
    (hR1 : ∀ g : G, R 1 (H.map (MulAut.conj g).toMonoidHom))
    (hR2 : ∀ g : G, R 2 (H.map (MulAut.conj g).toMonoidHom)) :
    ∃ K' : CombComplex G, Inv2 F (S ∪ conjCl H) K' ∧ AllStabD K' R := by
  have := hK.finV; have := hK.finE; have := hK.finF
  have hFC : K.perm.IsFCx F := isFCx_of_allStab hS.sub hK.stab
  have hex : ∀ L ∈ F, H < L → K.perm.FixExact (L : Set G) := fun L hLF hHL =>
    hK.exact L (mem_of_lt_of_maxCard hmax hLF hHL)
  obtain ⟨v₀, hv⟩ := hK.fixv H hHF
  obtain ⟨a, κ, hκ, γ, hγ, hw, hcl, hfix⟩ := stage2 K H v₀ hv hF hHF hFC hex h3 htf
  haveI : Finite (attachConnect K H v₀ hv).E := finite_attachEdges_E K H (FixVert K H) _ _ _ _
  haveI : Finite (attachLoops (attachConnect K H v₀ hv) H a v₀ hv).E := finite_attachEdges_E (attachConnect K H v₀ hv) H (Fin a) _ _ _ _
  have hQ : ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ S ∪ conjCl H := fun g => Or.inr ⟨g, rfl⟩
  refine ⟨attachCells (attachLoops (attachConnect K H v₀ hv) H a v₀ hv) H κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl,
    ⟨hK.finV, finite_attachCells_E _ _ _ _ _ _ _ _ _,
      finite_attachCells_F _ _ _ _ _ _ _ _ _, ?_, ?_, hK.fixv⟩, ?_⟩
  · exact allStab_attachCells (attachLoops (attachConnect K H v₀ hv) H a v₀ hv) H hQ κ _ γ _ hγ hw hcl
      (allStab_attachEdges (attachConnect K H v₀ hv) H hQ (Fin a) _ _ _ _
        (allStab_attachEdges K H hQ (FixVert K H) _ _ _ _
          (allStab_mono (fun L hL => Or.inl hL) hK.stab)))
  · rintro L (hL | ⟨g, rfl⟩)
    · have hnl := not_le_conj_of_mem hF hS hHF hHS hL
      exact (attachCells_fixExact_iff_of_not_le (attachLoops (attachConnect K H v₀ hv) H a v₀ hv) H κ _ γ _ hγ hw hcl L hnl).mpr
        ((attachEdges_fixExact_iff_of_not_le (attachConnect K H v₀ hv) H (Fin a) _ _ _ _ L hnl).mpr
          ((attachEdges_fixExact_iff_of_not_le K H (FixVert K H) _ _ _ _ L hnl).mpr
            (hK.exact L hL)))
    · exact (PermComplex.fixExact_map_conj_iff _ g H).mpr hfix
  · exact allStabD_attachCells (attachLoops (attachConnect K H v₀ hv) H a v₀ hv) H hR2 κ _ γ _ hγ
      hw hcl (allStabD_attachEdges (attachConnect K H v₀ hv) H hR1 (Fin a) _ _ _ _
        (allStabD_attachEdges K H hR1 (FixVert K H) _ _ _ _ hRK))

/-- **One stage of the construction, given the fixed-part conditions at `H` directly.** -/
theorem inv2_step_of {F S : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hS : ShapeS F S) {K : CombComplex G} (hK : Inv2 F S K) {H : Subgroup G} (hHF : H ∈ F)
    (hHS : H ∉ S) (hmax : ∀ L ∈ F, L ∉ S → Nat.card L ≤ Nat.card H)
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    (htf : TorsionFreeFix K.perm H) :
    ∃ K' : CombComplex G, Inv2 F (S ∪ conjCl H) K' :=
  let ⟨K', hK', _⟩ := inv2_step_ofD hF hS hK hHF hHS hmax h3 htf (R := fun _ _ => True)
    (fun _ _ => trivial) (fun _ => trivial) (fun _ => trivial)
  ⟨K', hK'⟩

/-- **One stage of the construction.** -/
theorem inv2_step {F S : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, ¬ IsMaxIn F H → NerveHomDimLE (famAbove F H) 1) (hS : ShapeS F S)
    {K : CombComplex G} (hK : Inv2 F S K) {H : Subgroup G} (hHF : H ∈ F) (hHS : H ∉ S)
    (hmax : ∀ L ∈ F, L ∉ S → Nat.card L ≤ Nat.card H) :
    ∃ K' : CombComplex G, Inv2 F (S ∪ conjCl H) K' := by
  have hFC : K.perm.IsFCx F := isFCx_of_allStab hS.sub hK.stab
  have hex : ∀ L ∈ F, H < L → K.perm.FixExact (L : Set G) := fun L hLF hHL =>
    hK.exact L (mem_of_lt_of_maxCard hmax hLF hHL)
  have hHst : ∀ n (s : K.perm.S (n + 2)),
      @stabilizer G (K.perm.S (n + 2)) _ (K.perm.mulAction (n + 2)) s ≠ H := fun n s h =>
    hHS (h ▸ hK.stab n s)
  have hnmax : ¬ IsMaxIn F H := fun h => hHS (hS.max h)
  have hne : (famGe F {L | H < L}).Nonempty := by
    obtain ⟨M, hM, hHM⟩ := P18.exists_isMaxIn (F := F) hHF
    have hlt : H < M := lt_of_le_of_ne hHM fun h => hnmax (h ▸ hM)
    exact ⟨M, hM.1, M, hlt, le_rfl⟩
  have hA := CombComplex.perm_isAug K
  exact inv2_step_of hF hS hK hHF hHS hmax
    (exactAt3_of_nerve hA hFC hHst hex hne (hN H hHF hnmax))
    (torsionFreeFix_of_nerve hA hFC hHst hex hne (hN H hHF hnmax))

/-! ### The induction -/

/-- **The induction**: from any processed stage, all of `F` can be processed. -/
theorem exists_inv2_top {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, ¬ IsMaxIn F H → NerveHomDimLE (famAbove F H) 1) :
    ∀ (n : ℕ) (S : Set (Subgroup G)), ShapeS F S → (F \ S).ncard = n →
      (∃ K, Inv2 F S K) → ∃ K, Inv2 F F K := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro S hS hn ⟨K, hK⟩
  by_cases hemp : (F \ S) = ∅
  · have : S = F := Subset.antisymm hS.sub (sdiff_eq_empty.mp hemp)
    exact ⟨K, this ▸ hK⟩
  · haveI : Nonempty ↥(F \ S) := (nonempty_iff_ne_empty.mpr hemp).to_subtype
    obtain ⟨⟨H, hHF, hHS⟩, hHmax⟩ := Finite.exists_max (fun L : ↥(F \ S) => Nat.card L.1)
    have hmax : ∀ L ∈ F, L ∉ S → Nat.card L ≤ Nat.card H := fun L hLF hLS =>
      hHmax ⟨L, hLF, hLS⟩
    have hlt : (F \ (S ∪ conjCl H)).ncard < n := by
      rw [← hn]
      refine ncard_lt_ncard ?_ (toFinite _)
      refine ⟨diff_subset_diff_right subset_union_left, fun h => ?_⟩
      have := (h ⟨hHF, hHS⟩).2
      exact this (Or.inr ⟨1, (map_conj_one H).symm⟩)
    exact ih _ hlt _ (shapeS_step hF hS hHF hmax) rfl (inv2_step hF hN hS hK hHF hHS hmax)

/-- The base stage. -/
lemma inv2_base {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) :
    Inv2 F (Fmax F) (base hF) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := exists_base hF
  exact ⟨h1, h2, h3, h5, h4, h6⟩

/-- A fully processed complex is H-universal. -/
theorem inUPerm_of_inv2 {F : Set (Subgroup G)} {K : CombComplex G} (hK : Inv2 F F K) :
    InUPerm G F := by
  have := hK.finV; have := hK.finE; have := hK.finF
  exact ⟨K.perm, CombComplex.perm_isAug K, CombComplex.perm_isFin K, graphLike_perm K,
    CombComplex.perm_bounded K, isFCx_of_allStab subset_rfl hK.stab, hK.exact⟩

/-- **[OS02, Cor. 1.10], converse, at chain level.** If `Δ(F_{>H})` is homologically
`1`-dimensional for every non-maximal `H ∈ F`, then (given [OS02, Prop. 1.7]) `F` admits a finite
`2`-dimensional H-universal complex. -/
theorem osCor110Perm_backward {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, ¬ IsMaxIn F H → NerveHomDimLE (famAbove F H) 1) : InUPerm G F := by
  obtain ⟨K, hK⟩ := exists_inv2_top hF hN _ (Fmax F) (shapeS_fmax hF) rfl
    ⟨base hF, inv2_base hF⟩
  exact inUPerm_of_inv2 hK

/-- **The converse with a combinatorial witness**: a finite combinatorial `G`-`2`-complex whose
chain complex is H-universal (the input of the realization box). -/
theorem osCor110Comb_backward {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, ¬ IsMaxIn F H → NerveHomDimLE (famAbove F H) 1) :
    ∃ K : CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F := by
  obtain ⟨K, hK⟩ := exists_inv2_top hF hN _ (Fmax F) (shapeS_fmax hF) rfl
    ⟨base hF, inv2_base hF⟩
  exact ⟨K, hK.finV, hK.finE, hK.finF, isFCx_of_allStab subset_rfl hK.stab, hK.exact⟩

/-- **[OS02, Cor. 1.10] at chain level, both directions** (given [OS02, Prop. 1.7]). -/
theorem osCor110Perm {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) :
    InUPerm G F ↔ ∀ H ∈ F, NerveHomDimLE (famAbove F H) 1 := by
  obtain ⟨H₀, hH₀⟩ := hF.nonempty
  exact ⟨fun hU => (osCor110Perm_forward (hF.le_mem H₀ hH₀ ⊥ bot_le) hU).1,
    fun hN => osCor110Perm_backward hF fun H hH _ => hN H hH⟩

end CDCompact.OSChain
