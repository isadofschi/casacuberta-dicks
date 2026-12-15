/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop54
import CDCompact.OS.S7.MemOfNoQuotient
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.M22Four
import CDCompact.FiniteSimpleGroups.Sporadic.HS.HSFour
import CDCompact.FiniteSimpleGroups.Sporadic.J2.J2Four
import CDCompact.FiniteSimpleGroups.Sporadic.McL.McLFour
import CDCompact.FiniteSimpleGroups.Sporadic.Co3.Co3Four
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Conway.Three.Presentation
import CDCompact.FiniteSimpleGroups.Sporadic.Suz.SuzFour
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Suzuki.Presentation
import CDCompact.FiniteSimpleGroups.Sporadic.Co2.Co2Four
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Conway.Two.Presentation
import CDCompact.FiniteSimpleGroups.Sporadic.Fi22.Fi22Four
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Fischer.TwentyTwo.Presentation
import CDCompact.FiniteSimpleGroups.Sporadic.Ru.RuFour
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Rudvalis.Presentation
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Four
import CDCompact.FiniteSimpleGroups.Sporadic.J3.J3Four
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Four
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThFour
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONFour
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNFour
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyFour
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Four
import CDCompact.FiniteSimpleGroups.Sporadic.Tits.TitsFour
import CDCompact.FiniteSimpleGroups.Sporadic.Fi24.Fi24Four
import CDCompact.FiniteSimpleGroups.Sporadic.B.BFour
import CDCompact.FiniteSimpleGroups.Sporadic.M.MFour
import CDCompact.FiniteSimpleGroups.Sporadic.He.HeFour
import CDCompact.OS.S7.J1Table5
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Held.Basic
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Janko.Four.Basic
import CDCompact.OS.AppE.HigherRank
import CDCompact.OS.AppE.PropE3
import CDCompact.OS.AppE.FourSubgroup
import CDCompact.OS.AppE.FourTransitive
import CDCompact.OS.S7.Lemma71
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.CarriersM23M24
import TauCeti.GroupTheory.SpecificGroups.CFSG.BasicProperties.Sporadic.Mathieu.Eleven

/-!
# [OS02, Prop. 7.2]: sporadic groups and the Tits group (finite complexes)

* `osProp72Table`: one row of [OS02, Table 5] gives `(G, F) ∉ 𝒰` (CW and
  chain-level) for every separating `F` containing `K₁, K₂, K₃` — Prop. 5.4 (`OS5.osProp54`,
  `OS5.osProp54Perm`), with `SporadicTable5Data.toData54`.
* `OSInductiveAt G`: the input from the induction of Theorem A. For every finite fixed point free
  admissible action of `G` on a 2-dimensional acyclic complex `X`, the family
  `F = {H | X^H ≠ ∅}` is an `IsOSInductiveFamily`. This is what Theorem A for groups of order
  `< |G|` (and Thm. B, to pass to essential actions of `H/N` on `X^N`) gives; it is taken as a
  hypothesis here and is to be discharged in the strong induction on `|G|` of the Theorem A
  assembly (where it is available for every group of order `≤ |G|`).
* `hasFixedPoints2Fin_of_inductive`: `OSInductiveAt G` and `(G, F) ∉ 𝒰` for all inductive
  families give `HasFixedPoints2Fin G` (Lemma 1.2).
* `pBasisNotInU` (defined in `SporadicData.lean`, proved as `pBasisNotInU` in `Lemma71.lean`):
  the conclusion of [OS02, Lemma 7.1] for groups with a `PBasisData`.
* Finite-complex forms of the E.3 steps (`hasFixedPoints2Fin_of_mulEquiv`,
  `hasFixedPoints2Fin_of_fourTransitive`, `hasFixedPoints2Fin_stabilizer_of_fiveTransitive`).
* `osProp72Fin`: **[OS02, Prop. 7.2]** for finite complexes, from `OSInductiveAt` for all groups
  of order `≤ |G|` alone (no sporadic data is assumed: every sporadic group and the Tits group
  carries a proved four-subgroup family or Table 5 row); `osProp72_of_inductive`: the same for
  complexes of any cardinality
  (family transfer). `osProp72` itself is `osProp72` in `OS/ThmA/Main.lean`.
-/

open Subgroup (mem_normalizer_of_conjugateBy_eq)
open Set MulAction Topology TauCeti

namespace CDCompact

open OS5

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-! ### Table 5 rows via Prop. 5.4 -/

section Table

variable {G : Type} [Group G] [Finite G]

/-- A row of [OS02, Table 5] gives the hypotheses of [OS02, Prop. 5.4]. -/
theorem SporadicTable5Data.toData54 (D : SporadicTable5Data G) {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (h₁ : D.K₁ ∈ F) (h₂ : D.K₂ ∈ F) (h₃ : D.K₃ ∈ F) :
    Data54 F D.K₁ D.K₂ D.K₃ where
  hF := hF
  hmax := ⟨h₁, fun K hK hle => by
    rcases hle.lt_or_eq with hlt | heq
    · exact absurd (D.isCoatom₁.2 K hlt ▸ hK) hF.top_notMem
    · exact heq.symm⟩
  hK₂ := h₂
  hK₃ := h₃
  hnc₂ := D.not_conj₂
  hnc₃ := D.not_conj₃
  hlt₁ := D.lt₁₂₃
  hlt₂ := D.lt₁₂
  hc := fun H _ => ⟨fun h => D.max₁₂₃ H h.1 h.2, fun h => D.max₁₂ H h.1 h.2⟩
  hd := fun g h1 h12 h123 => by
    have g1 : g ∈ D.K₁ := D.normalizer₁ ▸ mem_normalizer_of_conjugateBy_eq h1
    have g12 : g ∈ D.K₁ ⊓ D.K₂ :=
      D.normalizer₁₂ ▸ Subgroup.mem_inf.mpr ⟨mem_normalizer_of_conjugateBy_eq h12, g1⟩
    exact D.normalizer₁₂₃ ▸ Subgroup.mem_inf.mpr ⟨mem_normalizer_of_conjugateBy_eq h123, g12⟩
  he := D.not_conj_triple

/-- **[OS02, Prop. 7.2], one row of Table 5** (from Prop. 5.4): if the three subgroups of a
`SporadicTable5Data` lie in a separating family `F`, then `(G, F) ∉ 𝒰`.

**[OS02, Prop. 7.2], one row of Table 5.** -/
theorem osProp72Table :
    ∀ (G : Type) [Group G] [Finite G] (D : SporadicTable5Data G) (F : Set (Subgroup G)),
      IsSeparatingFamily F → D.K₁ ∈ F → D.K₂ ∈ F → D.K₃ ∈ F →
        ¬ InU G F ∧ ¬ OSChain.InUPerm G F := by
  intro G _ _ D F hF h₁ h₂ h₃
  have D54 := D.toData54 hF h₁ h₂ h₃
  exact ⟨osProp54 D54 D.count, osProp54Perm D54 D.count⟩

end Table

/-! ### The inductive input and the minimal-counterexample step -/

/-- **The input from the induction of Theorem A** at `G`: for every finite fixed point free
admissible action on a 2-dimensional acyclic complex, `{H | X^H ≠ ∅}` is an
`IsOSInductiveFamily`. -/
def OSInductiveAt (G : Type) [Group G] : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C],
    IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → FixedPointFree G C →
      IsOSInductiveFamily {H : Subgroup G | (fixedSet H C).Nonempty}

/-- If `(G, F) ∉ 𝒰` for every inductive family, then `G` has a fixed point on every finite
2-dimensional acyclic complex (Lemma 1.2, as in `hasFixedPoints2_of_notInU`). -/
theorem hasFixedPoints2Fin_of_inductive {G : Type} [Group G] [Finite G] (hInd : OSInductiveAt G)
    (hU : ∀ F : Set (Subgroup G), IsOSInductiveFamily F → ¬ InU G F) : HasFixedPoints2Fin G := by
  intro X _ _ C _ _ _ hadm hdim hacyc
  by_contra hne
  have hfree : FixedPointFree G C := by
    intro x
    by_contra h
    push_neg at h
    exact hne ⟨x, x, fun g _ => h g, rfl⟩
  obtain ⟨-, hac⟩ := osLemma12 G X C hadm hdim hacyc hfree
  refine hU _ (hInd X C hadm hdim hacyc hfree) ⟨X, inferInstance, inferInstance, C, inferInstance,
    inferInstance, hadm, hdim, fun x => ⟨x, x, fun h hh => mem_stabilizer_iff.mp hh, rfl⟩,
    fun H hH => hac H hH⟩

/-- **[OS02, Prop. 7.2] for one Table 5 group.** -/
theorem hasFixedPoints2Fin_of_table {G : Type} [Group G] [Finite G] (D : SporadicTable5Data G)
    (hInd : OSInductiveAt G) : HasFixedPoints2Fin G :=
  hasFixedPoints2Fin_of_inductive hInd fun F hF => by
    obtain ⟨h₁, h₂, h₃⟩ := D.mem F hF
    exact (osProp72Table G D F hF.1 h₁ h₂ h₃).1

/-! ### `p`-bases ([OS02, Lemma 7.1]) -/

/-- **[OS02, Prop. 7.2] for one `p`-basis group.** -/
theorem hasFixedPoints2Fin_of_pBasis {G : Type} [Group G] [Finite G]
    (D : PBasisData G) (hInd : OSInductiveAt G) : HasFixedPoints2Fin G :=
  hasFixedPoints2Fin_of_inductive hInd D.notInU

/-! ### Four-subgroup families ([AS, (6.1)], [OS02, Prop. E.1]) -/

/-- **[OS02, Prop. 7.2] for a group with a four-subgroup family** ([AS, (6.1)]). If the action has
no fixed point, then `F = {H | X^H ≠ ∅}` is inductive, so each `Kᵢ ∈ F`. The join of any three
triple intersections lies in the remaining `K_l`, hence has a fixed point, and
`fourSubgroupCriterion` gives `X^G ≠ ∅`. -/
theorem hasFixedPoints2Fin_of_four {G : Type} [Group G] [Finite G] (D : FourSubgroupData G)
    (hInd : OSInductiveAt G) : HasFixedPoints2Fin G := by
  intro X _ _ C _ _ _ hadm hdim hacyc
  by_contra hne
  have hfree : FixedPointFree G C := by
    intro x
    by_contra h
    push_neg at h
    exact hne ⟨x, x, fun g _ => h g, rfl⟩
  have hF := hInd X C hadm hdim hacyc hfree
  have hK : ∀ i, (fixedSet (D.K i) C).Nonempty := fun i =>
    mem_of_noWitnessFreeQuotient hF (D.ne_top i) (D.noWitnessFreeQuotient i)
  have hsub : ∀ l : Fin 4,
      (⨆ (i : Fin 4) (_ : i ≠ l), ⨅ (j : Fin 4) (_ : j ≠ i), D.K j) ≤ D.K l := by
    intro l
    refine iSup₂_le fun i hil => ?_
    exact iInf₂_le l (by simpa [eq_comm] using hil)
  have hcrit := fourSubgroupCriterion G X C hadm hdim hacyc
    (fun i => ⨅ (j : Fin 4) (_ : j ≠ i), D.K j)
    (fun l => (hK l).mono (fixedSet_anti (hsub l) C))
  rw [D.generate] at hcrit
  exact hne hcrit

/-! ### Finite-complex forms of the E.3 steps -/

theorem HasFixedPoints2.fin {G : Type} [Group G] (h : HasFixedPoints2 G) :
    HasFixedPoints2Fin G := fun X _ _ C _ _ _ hadm hdim hacyc => h X C hadm hdim hacyc

/-- `HasFixedPoints2Fin` transfers along a group isomorphism. -/
theorem hasFixedPoints2Fin_of_mulEquiv {G H : Type} [Group G] [Group H] (e : G ≃* H)
    (hH : HasFixedPoints2Fin H) : HasFixedPoints2Fin G := by
  intro X _ _ C _ _ _ hadm hdim hacyc
  let : MulAction H C := MulAction.compHom C e.symm.toMonoidHom
  have hadmH : IsAdmissibleAction H C :=
    { continuous_smul := fun k => hadm.continuous_smul (e.symm k)
      smul_openCell := fun k n i => hadm.smul_openCell (e.symm k) n i
      fix_of_smul_openCell := fun k n i x => hadm.fix_of_smul_openCell (e.symm k) n i x }
  obtain ⟨_, ⟨y, hy, rfl⟩⟩ := hH X C hadmH hdim hacyc
  refine ⟨y, ⟨y, fun g _ => ?_, rfl⟩⟩
  have := hy (e g) trivial
  simpa [MulAction.compHom_smul_def] using this

theorem HasFixedPoints2Fin.fixedSet_nonempty {G : Type} [Group G] {K : Subgroup G}
    (hK : HasFixedPoints2Fin K) {C : Set X} [CWComplex C] [RelCWComplex.Finite C]
    [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hacyc : IsAcyclic C) :
    (fixedSet K C).Nonempty := by
  rw [← fixedSet_top_subgroup]
  exact hK X C (hadm.restrict K) hdim hacyc

theorem hasFixedPoints2Fin_of_fourTransitive {G S : Type}
    [Group G] [Finite G] [Finite S] [MulAction G S] (hS : 4 ≤ Nat.card S)
    [IsMultiplyPretransitive G S 4] (s : S) (hs : HasFixedPoints2Fin (stabilizer G s)) :
    HasFixedPoints2Fin G := fun X _ _ C _ _ _ hadm hdim hacyc =>
  fourTransitiveFixedPoint G S hS inferInstance X C hadm hdim hacyc s
    (HasFixedPoints2Fin.fixedSet_nonempty hs hadm hdim hacyc)

theorem hasFixedPoints2Fin_stabilizer_of_fiveTransitive
    {G S : Type} [Group G] [Finite G] [Finite S] [MulAction G S] (hS : 6 ≤ Nat.card S)
    [IsMultiplyPretransitive G S 5] (a b : S) (hab : b ≠ a)
    (h2 : HasFixedPoints2Fin (stabilizer G a ⊓ stabilizer G b : Subgroup G)) :
    HasFixedPoints2Fin (stabilizer G a) := by
  have : IsPretransitive G S := by
    rw [← is_one_pretransitive_iff]
    exact isMultiplyPretransitive_of_le (n := 5) (by norm_num) (by omega)
  have : IsMultiplyPretransitive (stabilizer G a) (SubMulAction.ofStabilizer G a) 4 :=
    SubMulAction.ofStabilizer.isMultiplyPretransitive.mp ‹_›
  have hcard : 4 ≤ Nat.card (SubMulAction.ofStabilizer G a) := by
    have := SubMulAction.nat_card_ofStabilizer_eq G a
    omega
  refine hasFixedPoints2Fin_of_fourTransitive hcard
    ⟨b, (SubMulAction.mem_ofStabilizer_iff G a).mpr hab⟩ ?_
  refine hasFixedPoints2Fin_of_mulEquiv ?_ h2
  have hle : stabilizer G a ⊓ stabilizer G b ≤ stabilizer G a := inf_le_left
  refine (MulEquiv.subgroupCongr ?_).trans (Subgroup.subgroupOfEquivOfLe hle)
  ext g
  simp only [Subgroup.mem_subgroupOf, Subgroup.mem_inf, mem_stabilizer_iff]
  constructor
  · intro h
    exact ⟨g.2, congrArg Subtype.val h⟩
  · intro h
    exact Subtype.ext h.2

/-! ### Assembly -/

/-- `OSInductiveAt` for all groups of order at most `n` (the strong-induction hypothesis of the
Theorem A assembly, at stage `n = |G|`). -/
def OSInductiveUpTo (n : ℕ) : Prop :=
  ∀ (H : Type) [Group H] [Finite H], Nat.card H ≤ n → OSInductiveAt H

open TauCeti.Sporadic in
/-- **[OS02, Prop. 7.2]** for finite complexes: a finite group isomorphic to a sporadic
group or to the Tits group has a fixed point on every finite 2-dimensional acyclic complex.
Input: only the inductive input `OSInductiveUpTo |G|` (no sporadic data is assumed); the
Mathieu groups by [OS02, Prop. E.3] (`osPropE3`, `mathieuTransitivity`, `mathieuCarrierIso`); `M₂₂`
and `HS`, `J₂`, `McL`, `Co₃`, `Suz`, `Co₂`, `Fi₂₂`, `Ru`, `J₃`, `J₄`, `He`, `Co₁`, `Th`, `O'N`,
`HN`, `Ly`, `Fi₂₃`, `Fi₂₄′` (`Fi24.fourSubgroupData`, Coxeter-parabolic members in TauCeti's Hall–Soicher group `A`, on
`D = [A, A]`, via `fi24PrimeGroupMulEquivCommutator`), `B` (`BabyM.fourSubgroupData`,
Coxeter-parabolic members on TauCeti's `Y₄₃₃` presentation, no model), `M`
(`MonsterM.fourSubgroupData`, Coxeter-parabolic members on TauCeti's `Y₄₄₃` presentation, no
model) and the Tits group (`Tits.fourSubgroupData`, in AxiomMath's model `[F, F]`,
`F = ²F₄(2)`, via `titsEquiv`) by proved four-subgroup families and `hasFixedPoints2Fin_of_four`,
`J₁` by its proved [OS02, Table 5] row (`J1Table5`). `G` is simple (as at the only Theorem A call
site, `ThmA.thmAOnlyIfAt_step`), so a surjection from TauCeti's presented carrier onto a permutation
model is an isomorphism and no order bound for the carrier is needed. -/
theorem osProp72Fin (G : Type) [Group G] [Finite G] [IsSimpleGroup G]
    (hG : IsSporadicOrTits G) (hInd : OSInductiveUpTo (Nat.card G)) : HasFixedPoints2Fin G := by
  obtain ⟨e12, e22, e24⟩ := mathieuCarrierIso
  obtain ⟨e12⟩ := e12
  obtain ⟨e22⟩ := e22
  obtain ⟨e24⟩ := e24
  obtain ⟨-, hM11, hM12, -⟩ := osPropE3
  -- the generic table step, for a carrier isomorphic to `G`
  have table : ∀ (H : Type) [Group H] [Finite H], SporadicTable5Data H → Nonempty (G ≃* H) →
      HasFixedPoints2Fin G := by
    intro H _ _ D ⟨e⟩
    exact hasFixedPoints2Fin_of_mulEquiv e (hasFixedPoints2Fin_of_table D
      (hInd H (le_of_eq (Nat.card_congr e.toEquiv).symm)))
  rcases hG with ⟨s, ⟨e⟩⟩ | ⟨e⟩
  swap
  · -- the Tits group: the proved four-subgroup family of `[F, F]`, `F = ²F₄(2)` in AxiomMath's
    -- adjoint group of type `F₄` (`TitsFour`)
    obtain ⟨e⟩ := e
    have eT := e.trans Tits.titsEquiv
    exact hasFixedPoints2Fin_of_mulEquiv eT (hasFixedPoints2Fin_of_four Tits.fourSubgroupData
      (hInd _ (Nat.card_congr eT.toEquiv).symm.le))
  have hfin : Finite s.Group := Finite.of_equiv G e.toEquiv
  -- `M₂₂`: the proved four-subgroup family of its point stabilizers ([AS, (6.7)])
  have hM22 : Nat.card SporadicName.M22.Group ≤ Nat.card G → HasFixedPoints2Fin M22 := fun hle =>
    hasFixedPoints2Fin_of_four Mathieu.D22.fourSubgroupData
      (hInd _ ((Nat.card_congr e22.toEquiv).symm.trans_le hle))
  obtain ⟨_, _, _, _, h24, ⟨e23⟩, ⟨e22'⟩⟩ := mathieuTransitivity
  have c22 : Nat.card SporadicName.M22.Group =
      Nat.card (MulAction.stabilizer M24 (0 : Fin 24) ⊓ MulAction.stabilizer M24 (1 : Fin 24) :
        Subgroup M24) :=
    Nat.card_congr (e22.trans e22'.symm).toEquiv
  have c22le : Nat.card SporadicName.M22.Group ≤
      Nat.card (MulAction.stabilizer M24 (0 : Fin 24)) := by
    rw [c22]; exact Subgroup.card_le_of_le inf_le_left
  have hst : Nat.card SporadicName.M22.Group ≤ Nat.card G →
      HasFixedPoints2Fin (MulAction.stabilizer M24 (0 : Fin 24)) := fun hle =>
    hasFixedPoints2Fin_stabilizer_of_fiveTransitive (by simp) 0 1 (by decide)
      (hasFixedPoints2Fin_of_mulEquiv e22' (hM22 hle))
  cases s with
  | M11 =>
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans TauCeti.Sporadic.M11.presentationEquiv) hM11.fin
  | M12 => exact hasFixedPoints2Fin_of_mulEquiv (e.trans e12) hM12.fin
  | M23 =>
    refine hasFixedPoints2Fin_of_mulEquiv (e.trans e23.symm) (hst ?_)
    rw [Nat.card_congr (e.trans e23.symm).toEquiv]; exact c22le
  | M24 =>
    have : IsMultiplyPretransitive M24 (Fin 24) 4 :=
      isMultiplyPretransitive_of_le (n := 5) (by norm_num) (by simp)
    refine hasFixedPoints2Fin_of_mulEquiv (e.trans e24)
      (hasFixedPoints2Fin_of_fourTransitive (S := Fin 24) (by simp) 0 (hst ?_))
    rw [Nat.card_congr (e.trans e24).toEquiv]
    exact c22le.trans (Subgroup.card_le_of_le le_top |>.trans_eq Subgroup.card_top)
  | M22 =>
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans e22)
      (hM22 (Nat.card_congr e.toEquiv).symm.le)
  | HS =>
    -- the proved four-subgroup family of the 100-point action ([AS, (6.13)])
    have : IsSimpleGroup SporadicName.HS.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := HS100.exists_surjective_HS
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card HS100.P = Nat.card G := (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four HS100.fourSubgroupData (hInd _ hc.le))
  | J2 =>
    -- the proved four-subgroup family of the 100-point action ([AS, (6.12)])
    have : IsSimpleGroup SporadicName.J2.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_J2
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.J2 = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four J2100.fourSubgroupData (hInd _ hc.le))
  | McL =>
    -- the proved four-subgroup family of `M₂₂`-conjugates on 275 points
    have : IsSimpleGroup SporadicName.McL.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_McL
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.McL = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four McL275.fourSubgroupData (hInd _ hc.le))
  | Co3 =>
    -- the proved four-subgroup family of `M₂₃`-conjugates on 276 points
    have : IsSimpleGroup SporadicName.Co3.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_Co3
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.Co3 = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Co3276.fourSubgroupData (hInd _ hc.le))
  | Suz =>
    -- the proved four-subgroup family of `M₁₂`-conjugates on 1782 points
    have : IsSimpleGroup SporadicName.Suz.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_Suz
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.Suz = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Suz1782.fourSubgroupData (hInd _ hc.le))
  | Co2 =>
    -- the proved four-subgroup family of `M₂₃`-conjugates on 2300 points
    have : IsSimpleGroup SporadicName.Co2.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_Co2
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.Co2 = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Co22300.fourSubgroupData (hInd _ hc.le))
  | Fi22 =>
    -- the proved four-subgroup family of `M₂₂`-conjugates on 3510 points
    have : IsSimpleGroup SporadicName.Fi22.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_Fi22
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.Fi22 = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Fi223510.fourSubgroupData (hInd _ hc.le))
  | Ru =>
    -- the proved four-subgroup family of `A₈`-conjugates on 4060 points
    have : IsSimpleGroup SporadicName.Ru.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_Ru
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.Ru = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Ru4060.fourSubgroupData (hInd _ hc.le))
  | J3 =>
    -- the proved family of four point stabilizers `L₂(16):2` in the 80-dim `𝔽₂` model
    have : IsSimpleGroup SporadicName.J3.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := J380.exists_surjective_J3M
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have : Finite J380.J3M := Finite.of_equiv G (e.trans eP).toEquiv
    have hc : Nat.card J380.J3M = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four J380.fourSubgroupData (hInd _ hc.le))
  | He =>
    -- the proved [AS] (6.15)-type family (with `S₄(4):2` as one member) on 2058 points
    have : IsSimpleGroup SporadicName.He.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_He
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.He = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four He2058.fourSubgroupData (hInd _ hc.le))
  | J1 =>
    -- the proved [OS02, Table 5] row in the 1045-point model (`2³:7:3`, `7:6`, `3 × D₁₀`)
    exact table _ J1Table5.table5Data ⟨e⟩
  | HN =>
    -- the proved four-subgroup family in the 133-dim `𝔽₅` model (`U₃(5):(5:4)`, `2.HS.2`, ...)
    have : IsSimpleGroup SporadicName.HN.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := HN133.exists_surjective_HNM
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have : Finite HN133.HNM := Finite.of_equiv G (e.trans eP).toEquiv
    have hc : Nat.card HN133.HNM = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four HN133.fourSubgroupData (hInd _ hc.le))
  | ONan =>
    -- the proved four-subgroup family in the 154-dim `𝔽₃` model (`2 × L₃(2):2`, `4.L₃(4).2`, ...)
    have : IsSimpleGroup SporadicName.ONan.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := ON154.exists_surjective_ONM
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have : Finite ON154.ONM := Finite.of_equiv G (e.trans eP).toEquiv
    have hc : Nat.card ON154.ONM = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four ON154.fourSubgroupData (hInd _ hc.le))
  | Th =>
    -- the proved four-subgroup family in the 248-dim `𝔽₂` model (`N(3A)`, `C(2A)`, `2⁹.L₃(2)`, ...)
    have : IsSimpleGroup SporadicName.Th.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := Th248.exists_surjective_ThM
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have : Finite Th248.ThM := Finite.of_equiv G (e.trans eP).toEquiv
    have hc : Nat.card Th248.ThM = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Th248.fourSubgroupData (hInd _ hc.le))
  | J4 =>
    -- the proved [AS] (6.4) Ronan–Smith family in the 112-dim `𝔽₂` model (L₃(2)/S₅ witnesses)
    have : IsSimpleGroup SporadicName.J4.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := TauCeti.Sporadic.exists_surjective_J4
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have hc : Nat.card TauCeti.Sporadic.J4 = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four J4112.fourSubgroupData (hInd _ hc.le))
  | Co1 =>
    -- the proved [AS] (6.4) 2-local family in the 24-dim `𝔽₂` model (OS witnesses, metacyclic tops)
    have : IsSimpleGroup SporadicName.Co1.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := Co124.exists_surjective_Co1M
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have : Finite Co124.Co1M := Finite.of_equiv G (e.trans eP).toEquiv
    have hc : Nat.card Co124.Co1M = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Co124.fourSubgroupData (hInd _ hc.le))
  | Ly =>
    -- the proved four-subgroup family in the 111-dim `𝔽₅` model (`3.McL`, `5¹⁺⁴:4S₆`, `G₂(5)`, ...)
    have : IsSimpleGroup SporadicName.Ly.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := Ly111.exists_surjective_LyM
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have : Finite Ly111.LyM := Finite.of_equiv G (e.trans eP).toEquiv
    have hc : Nat.card Ly111.LyM = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Ly111.fourSubgroupData (hInd _ hc.le))
  | Fi23 =>
    -- the proved four-subgroup family in the 253-dim `𝔽₃` model (`S₅ × S₃`, `S₇ × S₃`, `W(E₇)`, ...)
    have : IsSimpleGroup SporadicName.Fi23.Group := e.symm.isSimpleGroup
    obtain ⟨f, hf⟩ := Fi23253.exists_surjective_Fi23M
    obtain ⟨eP⟩ := Perm.nonempty_mulEquiv_of_surjective f hf
    have : Finite Fi23253.Fi23M := Finite.of_equiv G (e.trans eP).toEquiv
    have hc : Nat.card Fi23253.Fi23M = Nat.card G :=
      (Nat.card_congr (e.trans eP).toEquiv).symm
    exact hasFixedPoints2Fin_of_mulEquiv (e.trans eP)
      (hasFixedPoints2Fin_of_four Fi23253.fourSubgroupData (hInd _ hc.le))
  | Fi24Prime =>
    -- the proved Coxeter-parabolic family of `D = [A, A]`, `A` = TauCeti's Hall–Soicher group
    -- `Fi₂₄′·2` (no model of `Fi₂₄′`; `Fi24.fourSubgroupData`)
    have eD := e.trans TauCeti.Sporadic.fi24PrimeGroupMulEquivCommutator
    have : Finite Fi24.D := Finite.of_equiv G eD.toEquiv
    have hD : Nontrivial Fi24.D := eD.symm.toEquiv.nontrivial
    exact hasFixedPoints2Fin_of_mulEquiv eD (hasFixedPoints2Fin_of_four (Fi24.fourSubgroupData hD)
      (hInd _ (Nat.card_congr eD.toEquiv).symm.le))
  | B =>
    -- the proved Coxeter-parabolic family on TauCeti's `Y₄₃₃` presentation (no model of `B`;
    -- `BabyM.fourSubgroupData`)
    have : Finite BabyM.G := Finite.of_equiv G e.toEquiv
    have hB : Nontrivial BabyM.G := e.symm.toEquiv.nontrivial
    exact hasFixedPoints2Fin_of_mulEquiv e (hasFixedPoints2Fin_of_four (BabyM.fourSubgroupData hB)
      (hInd _ (Nat.card_congr e.toEquiv).symm.le))
  | M =>
    -- the proved Coxeter-parabolic family on TauCeti's `Y₄₄₃` presentation (no model of `M`;
    -- `MonsterM.fourSubgroupData`)
    have : Finite MonsterM.G := Finite.of_equiv G e.toEquiv
    have hM : Nontrivial MonsterM.G := e.symm.toEquiv.nontrivial
    exact hasFixedPoints2Fin_of_mulEquiv e (hasFixedPoints2Fin_of_four
      (MonsterM.fourSubgroupData hM) (hInd _ (Nat.card_congr e.toEquiv).symm.le))

/-- **[OS02, Prop. 7.2]** for complexes of any cardinality, from the same input as `osProp72Fin`
(the inductive input `OSInductiveUpTo |G|`), by the family transfer
(`hasFixedPoints2_of_fin`). The unconditional-in-`G` form `osProp72` is `osProp72`
(`OS/ThmA/Main.lean`), where the inductive input comes from Theorem A for smaller groups. -/
theorem osProp72_of_inductive (G : Type) [Group G] [Finite G]
    [IsSimpleGroup G]
    (hG : IsSporadicOrTits G) (hInd : OSInductiveUpTo (Nat.card G)) : HasFixedPoints2 G :=
  hasFixedPoints2_of_fin (osProp72Fin G hG hInd)

end CDCompact
