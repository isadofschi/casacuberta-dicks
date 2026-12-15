/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.ThmA.Inductive
import CDCompact.FiniteSimpleGroups.Carriers
import CDCompact.OS.S6.Prop64Perm
import CDCompact.OS.S7.Lemma71
import CDCompact.OS.ThmA.CaseSplit
import CDCompact.OS.S6.Prop66
import CDCompact.OS.S6.Prop67
import CDCompact.OS.S6.Prop65
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Main
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Final
import CDCompact.Cited.Swan.Main
import CDCompact.OS.AppC.PropC4Simple
import CDCompact.FiniteSimpleGroups.SmallIsos.A6PSL29
import CDCompact.FiniteSimpleGroups.Sporadic.MathieuCarriers
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.Main
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.CarriersM23M24
import CDCompact.FiniteSimpleGroups.SmallIsos.A5PSL24
import CDCompact.FiniteSimpleGroups.Suzuki.Sz2
import CDCompact.OS.Chain.CombRealization
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeA
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeC
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeB2
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeBD
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeTwistedA
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeExc
import CDCompact.FiniteSimpleGroups.LieRankTwo.ReeF4
import CDCompact.FiniteSimpleGroups.LieRankTwo.Main
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even
import CDCompact.FiniteSimpleGroups.PSL2.Data.L2
import CDCompact.FiniteSimpleGroups.PGL2.Data.Main
import CDCompact.FiniteSimpleGroups.PSL2.Data.Odd
import CDCompact.FiniteSimpleGroups.Suzuki.Data.Main
import CDCompact.FiniteSimpleGroups.Suzuki.SzData.Main
import CDCompact.OS.S6.U3EvenRep.Main
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Final
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzMain
import CDCompact.FiniteSimpleGroups.Aut.OuterL2Sz.Main
import CDCompact.OS.S6.Prop65Small
import CDCompact.FiniteSimpleGroups.U3.FourInv.Four

/-!
# Oliver–Segev Theorem A, "only if" half (finite complexes)

* The only hypothesis is CFSG (`hCFSG : ClassificationStatement.{0}`); every sporadic group is
  handled in `osProp72Fin`.
* `RankOne.osProp67Perm`: [OS02, Prop. 6.7], from Kleidman's theorem, which is proved
  (`ReeKleidman.reeMaxCoverExt`);
  Prop. 6.6 is `RankOne.osProp66Perm`. For `U₃(q)`, `q` odd: `q ∈ {3, 5}` by Prop. 6.5
  (`RankOne.osProp65Perm_small`), `q ≥ 7` by [OS02, Prop. E.1] with the four-involution family
  `U3FourInv.fourSubgroupData_u3` and `hasFixedPoints2Fin_of_four`.
* `hasFixedPoints2Fin_of_notInUPerm`: no separating family in `𝒰` (chain level) gives fixed
  points on finite complexes (Lemma 1.2 and the bridge `InU ⇒ InUPerm`).
* `thmAOnlyIfAt_step`: the inductive step ([OS02, proof of Theorem A]). Prop. 4.4 (finite) gives
  a simple `L ⊴ G` with `X^L = ∅`, `C_G(L) = 1`; the CFSG case split; `A_n` (`n ≥ 6`) by E.3,
  rank `≥ 2` by E.4, sporadic and Tits by 7.2 (with `OSInductiveUpTo |L|` from the induction),
  `U₃` by 6.5/6.6 and (`q` odd `≥ 7`) E.1, `²G₂` by 6.7; for `L₂(q)`, `Sz(q)` Lemma 1.2 and
  Prop. 6.4 give `G = L`, `F = SLV` and `q` as listed.
* `thmAOnlyIf`: strong induction on `|G|`.
-/

open Set Topology MulAction TauCeti
open scoped MatrixGroups

namespace CDCompact.ThmA

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- No separating family of `K` in `𝒰` (chain level) ⇒ fixed points on finite complexes. -/
theorem hasFixedPoints2Fin_of_notInUPerm {K : Type} [Group K]
    [Finite K] (hU : ∀ F : Set (Subgroup K), IsSeparatingFamily F → ¬ OSChain.InUPerm K F) :
    HasFixedPoints2Fin K := by
  intro X _ _ C _ _ _ hadm hdim hacyc
  by_contra hne
  have hfree : FixedPointFree K C := by
    intro x
    by_contra h
    push Not at h
    exact hne ⟨x, x, fun g _ => h g, rfl⟩
  obtain ⟨hsep, hac⟩ := osLemma12 K X C hadm hdim hacyc hfree
  exact hU _ hsep (OSChain.inUPerm_of_inU hsep ⟨X, inferInstance, inferInstance, C,
    inferInstance, inferInstance, hadm, hdim,
    fun x => ⟨x, x, fun h hh => mem_stabilizer_iff.mp hh, rfl⟩, fun H hH => hac H hH⟩)

/-- **The inductive step of Theorem A.** -/
theorem thmAOnlyIfAt_step (hCFSG : ClassificationStatement.{0}) {G : Type} [Group G] [Finite G]
    (hA : ∀ (H : Type) [Group H] [Finite H], Nat.card H < Nat.card G → ThmAOnlyIfAt H) :
    ThmAOnlyIfAt G := by
  intro X _ _ C _ _ _ hadm hdim hacyc hfree hess
  have h64 := RankOne.osProp64
  haveI : Nontrivial G := by
    obtain ⟨x, hx⟩ := hacyc.1
    obtain ⟨g, hg⟩ := hfree ⟨x, hx⟩
    exact nontrivial_of_ne g 1 fun h => hg (by rw [h, one_smul])
  obtain ⟨L, hLn, hLs, hLe, hLc⟩ := osProp44Fin hadm hdim hacyc hess
  haveI := hLs
  have hnc : ∃ a b : L, a * b ≠ b * a := by
    by_contra h
    push Not at h
    have hle : L ≤ Subgroup.centralizer (L : Set G) := fun a ha =>
      Subgroup.mem_centralizer_iff.mpr fun b hb => congrArg Subtype.val (h ⟨b, hb⟩ ⟨a, ha⟩)
    rw [hLc] at hle
    obtain ⟨a, b, hab⟩ := exists_pair_ne L
    apply hab
    have ha := hle a.2
    have hb := hle b.2
    rw [Subgroup.mem_bot] at ha hb
    exact Subtype.ext (ha.trans hb.symm)
  have hLns : ¬ Group.IsSolvable L := fun h => by
    obtain ⟨a, b, hab⟩ := hnc
    exact hab (IsSimpleGroup.comm_iff_isSolvable.mpr h a b)
  -- `L` has no fixed point on `C`
  have hconL : HasFixedPoints2Fin L → False := fun h => by
    have h' := h X C (hadm.restrict L) hdim hacyc
    rw [fixedSet_top_subgroup, hLe] at h'
    exact h'.ne_empty rfl
  have hcon : ∀ (K : Type) [Group K], (L ≃* K) → HasFixedPoints2Fin K → False :=
    fun K _ e h => hconL (hasFixedPoints2Fin_of_mulEquiv e h)
  -- the rank one case: Lemma 1.2 and Prop. 6.4
  have rankOne : (∃ p k, 1 ≤ k ∧ IsPSL2 L p k) ∨ (∃ n, IsSuzuki L n) →
      IsOSGroup G ∧ ∀ x : C, Group.IsSolvable (MulAction.stabilizer G x) := by
    intro hL
    obtain ⟨hsep, hac⟩ := osLemma12 G X C hadm hdim hacyc hfree
    have hU : InU G {H : Subgroup G | (fixedSet H C).Nonempty} :=
      ⟨X, inferInstance, inferInstance, C, inferInstance, inferInstance, hadm, hdim,
        fun x => ⟨x, x, fun h hh => mem_stabilizer_iff.mp hh, rfl⟩, fun H hH => hac H hH⟩
    have hiso : {H : Subgroup G | (fixedSet H C).Nonempty} = SLV G →
        ∀ x : C, Group.IsSolvable (MulAction.stabilizer G x) := fun hF x => by
      have : MulAction.stabilizer G x ∈ {H : Subgroup G | (fixedSet H C).Nonempty} :=
        ⟨x, x, fun h hh => mem_stabilizer_iff.mp hh, rfl⟩
      rw [hF] at this
      exact this
    rcases hL with ⟨p, k, hk, hpsl⟩ | ⟨n, hsz⟩
    · obtain ⟨hLtop, hFS, hq⟩ := ((h64 G L hLn hLc _ hsep).1 p k hk hpsl).mp hU
      obtain ⟨hp, ⟨e⟩⟩ := hpsl
      haveI := Fact.mk hp
      have h4 : 4 ≤ p ^ k := by
        have := RankOne.four_le_of_PSL e hLns
        rwa [GaloisField.card p k (by omega)] at this
      subst hLtop
      refine ⟨?_, hiso hFS⟩
      have e' : G ≃* PSL(2, GaloisField p k) := Subgroup.topEquiv.symm.trans e
      rcases hq with rfl | hq
      · left
        refine ⟨k, ?_, hp, ⟨e'⟩⟩
        by_contra hlt
        have : k = 1 := by omega
        subst this
        norm_num at h4
      · right; left
        refine ⟨p, k, ?_, hq, hp, ⟨e'⟩⟩
        generalize p ^ k = q at h4 hq
        omega
    · obtain ⟨hLtop, hFS⟩ := ((h64 G L hLn hLc _ hsep).2 n hsz).mp hU
      obtain ⟨e⟩ := hsz
      have hn : 1 ≤ n := by
        by_contra h
        have : n = 0 := by omega
        subst this
        exact hLns (Group.isSolvable_of_mulEquiv e sz2Solvable)
      subst hLtop
      exact ⟨Or.inr (Or.inr ⟨n, hn, ⟨Subgroup.topEquiv.symm.trans e⟩⟩), hiso hFS⟩
  rcases cfsgCaseSplit hCFSG L hnc with
    ⟨⟨e⟩⟩ | ⟨n, hn, ⟨e⟩⟩ | ⟨q, hv, ⟨e⟩⟩ | ⟨m, hv, ⟨e⟩⟩ | ⟨q, hv, ⟨e⟩⟩ | ⟨m, hv, ⟨e⟩⟩ |
      ⟨d, hd, ⟨e⟩⟩ | ⟨s, ⟨e⟩⟩ | ⟨⟨e⟩⟩
  · -- `A₅ ≅ L₂(4)`
    obtain ⟨e5⟩ := a5PSL24Iso
    exact rankOne (Or.inl ⟨2, 2, by norm_num, Nat.prime_two, ⟨e.trans e5⟩⟩)
  · -- `Aₙ`, `n ≥ 6`: Prop. E.3
    exact (hcon _ e ((osPropE3.1 n hn).fin)).elim
  · -- `L₂(q)`
    exact rankOne (Or.inl ⟨q.p, q.exponent, q.exponent_pos, isPSL2_of_A1 q hv e⟩)
  · -- `Sz(q)`
    exact rankOne (Or.inr ⟨m, isSuzuki_of_carrier m hv e⟩)
  · -- `U₃(q)`: Prop. 6.6 (`q` even), Prop. 6.5 (`q ∈ {3, 5}`), and for `q` odd `≥ 7`
    -- Prop. E.1 with the four-involution family
    haveI : Finite (RankOne.U3Group q hv) := Finite.of_equiv _ e.toEquiv
    by_cases hp : q.p = 2
    · exact (hcon _ e (hasFixedPoints2Fin_of_notInUPerm fun F hF =>
        RankOne.osProp66Perm q hv hp F hF)).elim
    rcases RankOne.u3_odd_split q hp with h7 | h35
    · obtain ⟨D⟩ := U3FourInv.fourSubgroupData_u3 q hv hp h7
      have hInd : OSInductiveUpTo (Nat.card L) := fun H _ _ hH =>
        osInductiveAt_of fun K _ _ hK =>
          hA K (lt_of_lt_of_le hK (hH.trans (Subgroup.card_le_card_group L)))
      exact (hcon _ e (hasFixedPoints2Fin_of_four D
        (hInd _ (le_of_eq (Nat.card_congr e.toEquiv).symm)))).elim
    · exact (hcon _ e (hasFixedPoints2Fin_of_notInUPerm fun F hF =>
        RankOne.osProp65Perm_small q hv hp (by omega) F hF)).elim
  · -- `²G₂(q)`: Prop. 6.7
    haveI : Finite (RankOne.ReeGroup m hv) := Finite.of_equiv _ e.toEquiv
    exact (hcon _ e (hasFixedPoints2Fin_of_notInUPerm fun F hF =>
      RankOne.osProp67Perm m hv F hF)).elim
  · -- Lie rank `≥ 2`: Prop. E.4
    haveI : Finite d.Group := Finite.of_equiv _ e.toEquiv
    exact (hcon _ e (osPropE4Fin d.Group (lieRankTwoDataExt d hd))).elim
  all_goals
    -- sporadic and Tits: Prop. 7.2, with the inductive input from Theorem A for smaller groups
    have hInd : OSInductiveUpTo (Nat.card L) := fun H _ _ hH =>
      osInductiveAt_of fun K _ _ hK =>
        hA K (lt_of_lt_of_le hK (hH.trans (Subgroup.card_le_card_group L)))
    refine (hconL (osProp72Fin L ?_ hInd)).elim
  · exact Or.inl ⟨s, ⟨e⟩⟩
  · exact Or.inr ⟨e⟩

/-- **Theorem A, "only if" half with the isotropy clause**, for all finite groups (strong
induction on `|G|`). -/
theorem thmAOnlyIf (hCFSG : ClassificationStatement.{0}) :
    ∀ (G : Type) [Group G] [Finite G], ThmAOnlyIfAt G := by
  suffices h : ∀ n (G : Type) [Group G] [Finite G], Nat.card G = n → ThmAOnlyIfAt G from
    fun G _ _ => h _ G rfl
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro G _ _ hn
    exact thmAOnlyIfAt_step hCFSG fun H _ _ hH => ih _ (hn ▸ hH) H rfl

end CDCompact.ThmA
