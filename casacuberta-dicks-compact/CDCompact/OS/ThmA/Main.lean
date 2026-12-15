/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.ThmA.If
import CDCompact.OS.ThmA.OnlyIf
import CDCompact.OS.ThmA.Infinite

/-!
# Oliver–Segev Theorem A

* `ThmA.oliverSegevAFin`: Theorem A for finite complexes, from CFSG ("only if" by
  strong induction, `thmAOnlyIf`; "if" by the examples, `thmAIf`, which needs no further input).
* `ThmA.family_thmA`, `ThmA.thmAOnlyIfInf`: the "only if" half with the isotropy clause for
  complexes of any cardinality, through the family transfer of `OS/ThmA/Infinite.lean`.
* `oliverSegevA`: **Theorem A in the paper's generality** (complexes of any cardinality), from
  CFSG.
* `osProp72`: [OS02, Prop. 7.2] from CFSG, with the inductive input of
  `osProp72Fin` from the finished induction.
* `osProp65`, `osProp65Perm`: [OS02, Prop. 6.5] for all odd `q`:
  `q ∈ {3, 5}` by `RankOne.osProp65Perm_small`, `q ≥ 7` by [OS02, Prop. E.1] with the
  four-involution family `U3FourInv.fourSubgroupData_u3`, the inductive input
  again from the finished induction (only CFSG enters, through `thmAOnlyIf`).

The only hypothesis is CFSG (`TauCeti.ClassificationStatement.{0}`, argument `hCFSG`).
-/

namespace CDCompact.ThmA

open Set MulAction Topology

/-- **Oliver–Segev, Theorem A, finite form** (the parenthetical "(finite)" of [OS02, Thm. A]): the
existence and isotropy clauses for finite complexes. This is the form proved by the inductive
argument of [OS02, §4–§7], from CFSG ("only if" by strong induction, `thmAOnlyIf`; "if" by the
examples, `thmAIf`). -/
theorem oliverSegevAFin (hCFSG : TauCeti.ClassificationStatement.{0}) :
    ∀ (G : Type) [Group G] [Finite G],
      ((∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
          (_ : RelCWComplex.Finite C) (_ : MulAction G C),
          IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧ FixedPointFree G C ∧
            IsEssential G C) ↔ IsOSGroup G) ∧
      (∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
          [RelCWComplex.Finite C] [MulAction G C],
          IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → FixedPointFree G C →
          IsEssential G C → ∀ x : C, Group.IsSolvable (MulAction.stabilizer G x)) := by
  intro G _ _
  refine ⟨⟨fun ⟨X, _, _, C, _, _, _, hadm, hdim, hacyc, hfree, hess⟩ =>
    (thmAOnlyIf hCFSG G X C hadm hdim hacyc hfree hess).1, fun hG => thmAIf hG⟩, ?_⟩
  intro X _ _ C _ _ _ hadm hdim hacyc hfree hess
  exact (thmAOnlyIf hCFSG G X C hadm hdim hacyc hfree hess).2

section Family

variable {G : Type} [Group G] [Finite G]

/-- **Theorem A ("only if" and isotropy) for a family in `𝒰`** with no nontrivial normal
member. -/
theorem family_thmA (hCFSG : TauCeti.ClassificationStatement.{0}) {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F)
    (hess : ∀ M : Subgroup G, M.Normal → M ∈ F → M = ⊥) :
    IsOSGroup G ∧ ∀ H ∈ F, Group.IsSolvable H := by
  obtain ⟨X, _, _, C, _, _, _, hadm, hdim, hacyc, hfam⟩ := exists_finite_model hF hU
  have hfree : FixedPointFree G C := by
    intro x
    by_contra h
    push Not at h
    exact hF.top_notMem ((hfam ⊤).mp ⟨x, x, fun g _ => h g, rfl⟩)
  have hessC : IsEssential G C := by
    rintro ⟨N, hNn, hNb, heq⟩
    have hN : (fixedSet N C).Nonempty := by
      by_contra hN
      refine not_isHomologyEquivInclusion_of_empty _ ?_ ?_ (heq ⊥)
      · rw [bot_sup_eq]; exact not_nonempty_iff_eq_empty.mp hN
      · rw [fixedSet_bot_eq]; exact hacyc.1
    exact hNb (hess N hNn ((hfam N).mp hN))
  have hOS : IsOSGroup G := ((oliverSegevAFin hCFSG G).1).mp ⟨X, inferInstance, inferInstance, C, inferInstance,
    inferInstance, inferInstance, hadm, hdim, hacyc, hfree, hessC⟩
  have hsol := (oliverSegevAFin hCFSG G).2 X C hadm hdim hacyc hfree hessC
  refine ⟨hOS, fun H hH => ?_⟩
  obtain ⟨_, y, hy, rfl⟩ := (hfam H).mpr hH
  have hle : H ≤ stabilizer G y := fun h hh => mem_stabilizer_iff.mpr (hy h hh)
  have := hsol y
  exact Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective hle)

end Family

/-- **Theorem A, "only if" half with the isotropy clause, for complexes of any cardinality.** -/
theorem thmAOnlyIfInf (hCFSG : TauCeti.ClassificationStatement.{0}) {G : Type} [Group G]
    [Finite G] {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hacyc : IsAcyclic C)
    (hfree : FixedPointFree G C) (hess : IsEssential G C) :
    IsOSGroup G ∧ ∀ x : C, Group.IsSolvable (stabilizer G x) := by
  obtain ⟨hsep, hU⟩ := inUPerm_fixFamily hadm hdim hacyc hfree
  have hN : normalFixingSubgroup G C = ⊥ :=
    ((oliverSegevB G X C hadm hdim hacyc).2.1).mp hess
  have hessF : ∀ M : Subgroup G, M.Normal →
      M ∈ {H : Subgroup G | (fixedSet H C).Nonempty} → M = ⊥ := by
    intro M hMn hMf
    rw [eq_bot_iff, ← hN]
    exact le_iSup_of_le M (le_iSup_of_le hMn (le_iSup_of_le hMf le_rfl))
  obtain ⟨hOS, hsol⟩ := family_thmA hCFSG hsep hU hessF
  exact ⟨hOS, fun x => hsol _ ⟨x, x, fun h hh => mem_stabilizer_iff.mp hh, rfl⟩⟩

end CDCompact.ThmA

open TauCeti Topology

namespace CDCompact

/-- **Oliver–Segev, Theorem A**, as stated in [OS02]. For a finite group `G`:
* (existence, *finite*) if `G` is on the Oliver–Segev list, there is a **finite** essential fixed
  point free `2`-dimensional acyclic `G`-complex;
* (necessity, *any cardinality*) if there is an essential fixed point free `2`-dimensional acyclic
  `G`-complex of **any** cardinality, then `G` is on the list;
* (isotropy, *any cardinality*) all isotropy groups of any such complex are solvable.

So "a finite complex exists", "a complex exists" and "`G` is on the list" are equivalent
(`OliverSegevA.iff_exists`, `OliverSegevA.iff_exists_fin`); this contains both the paper's
"(finite)" form `ThmA.oliverSegevAFin` and the any-cardinality form ([OS02, p. 1]: "the theorem
holds whether or not finiteness is included").

Proved from CFSG: the finite form `ThmA.oliverSegevAFin`, transferred to complexes of any
cardinality through the family of fixed subgroups (`ThmA.thmAOnlyIfInf`). -/
theorem oliverSegevA (hCFSG : TauCeti.ClassificationStatement.{0}) :
    ∀ (G : Type) [Group G] [Finite G],
      (IsOSGroup G →
        ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
          (_ : RelCWComplex.Finite C) (_ : MulAction G C),
          IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧ FixedPointFree G C ∧
            IsEssential G C) ∧
      ((∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
          (_ : MulAction G C),
          IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧ FixedPointFree G C ∧
            IsEssential G C) → IsOSGroup G) ∧
      (∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C],
          IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → FixedPointFree G C →
          IsEssential G C → ∀ x : C, Group.IsSolvable (MulAction.stabilizer G x)) := by
  intro G _ _
  refine ⟨((ThmA.oliverSegevAFin hCFSG G).1).mpr,
    fun ⟨X, _, _, C, _, _, hadm, hdim, hacyc, hfree, hess⟩ =>
      (ThmA.thmAOnlyIfInf hCFSG hadm hdim hacyc hfree hess).1, ?_⟩
  intro X _ _ C _ _ hadm hdim hacyc hfree hess
  exact (ThmA.thmAOnlyIfInf hCFSG hadm hdim hacyc hfree hess).2

namespace OliverSegevA

variable (hCFSG : TauCeti.ClassificationStatement.{0}) (G : Type) [Group G] [Finite G]
include hCFSG

/-- Theorem A, any cardinality: a complex exists iff `G` is on the list. -/
theorem iff_exists :
    (∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
        (_ : MulAction G C),
        IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧ FixedPointFree G C ∧
          IsEssential G C) ↔ IsOSGroup G := by
  refine ⟨(oliverSegevA hCFSG G).2.1, fun hG => ?_⟩
  obtain ⟨X, _, _, C, _, _, _, h⟩ := (oliverSegevA hCFSG G).1 hG
  exact ⟨X, inferInstance, inferInstance, C, inferInstance, inferInstance, h⟩

/-- Theorem A, finite complexes: a finite complex exists iff `G` is on the list. -/
theorem iff_exists_fin :
    (∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
        (_ : RelCWComplex.Finite C) (_ : MulAction G C),
        IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧ FixedPointFree G C ∧
          IsEssential G C) ↔ IsOSGroup G :=
  (ThmA.oliverSegevAFin hCFSG G).1

end OliverSegevA

/-- **[OS02, Prop. 7.2]**. No sporadic simple group and not the Tits group
`²F₄(2)'` acts without fixed points on a 2-dimensional acyclic complex; chain-level form: no
separating family `F` has `(G, F) ∈ 𝒰` for chain-level H-universal complexes. The sporadic groups
and `²F₄(2)'` are simple, so `G` is assumed simple (as at the call site in the proof of Theorem A;
the TauCeti carriers are not yet known to be simple).

**[OS02, Prop. 7.2]** (complexes of any cardinality, with the chain-level clause),
from CFSG: `osProp72Fin` (no sporadic data), with the
inductive input `OSInductiveUpTo |G|` supplied by Theorem A for all finite groups
(`ThmA.thmAOnlyIf`, `ThmA.osInductiveAt_of`), and the family transfer
(`hasFixedPoints2_of_fin`, `notInUPerm_of_hasFixedPoints2Fin`). -/
theorem osProp72 (hCFSG : ClassificationStatement.{0}) :
    ∀ (G : Type) [Group G] [Finite G] [IsSimpleGroup G], IsSporadicOrTits G →
      HasFixedPoints2 G ∧ ∀ F : Set (Subgroup G), IsSeparatingFamily F → ¬ OSChain.InUPerm G F := by
  intro G _ _ _ hG
  have hInd : OSInductiveUpTo (Nat.card G) := fun H _ _ _ =>
    ThmA.osInductiveAt_of fun K _ _ _ => ThmA.thmAOnlyIf hCFSG K
  have h := osProp72Fin G hG hInd
  exact ⟨hasFixedPoints2_of_fin h, notInUPerm_of_hasFixedPoints2Fin h⟩

/-- `U₃(q)`, `q` odd, has fixed points on finite 2-dimensional acyclic complexes: `q ∈ {3, 5}` by
`RankOne.osProp65Perm_small`, `q ≥ 7` by `hasFixedPoints2Fin_of_four` with the four-involution
family `U3FourInv.fourSubgroupData_u3` and the inductive input from `ThmA.thmAOnlyIf`. -/
theorem u3Odd_hasFixedPoints2Fin (hCFSG : ClassificationStatement.{0}) (q : PrimePower)
    (hv : (LieTypeIndex.twistedA 2 q).Valid) (hp : q.p ≠ 2) :
    HasFixedPoints2Fin (RankOne.U3Group q hv) := by
  have := RankOne.u3Group_finite_odd q hv hp
  rcases RankOne.u3_odd_split q hp with h7 | h35
  · obtain ⟨D⟩ := U3FourInv.fourSubgroupData_u3 q hv hp h7
    exact hasFixedPoints2Fin_of_four D
      (ThmA.osInductiveAt_of fun K _ _ _ => ThmA.thmAOnlyIf hCFSG K)
  · exact ThmA.hasFixedPoints2Fin_of_notInUPerm fun F hF =>
      RankOne.osProp65Perm_small q hv hp (by omega) F hF

/-- **[OS02, Prop. 6.5], chain form**: for `q` odd, no separating family
of `U₃(q)` is in `𝒰`.

**[OS02, Prop. 6.5], chain form**, for all odd `q`, from CFSG
(through Theorem A for smaller groups). -/
theorem osProp65Perm (hCFSG : ClassificationStatement.{0}) :
    ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p ≠ 2 →
      ∀ F : Set (Subgroup (RankOne.U3Group q hv)), IsSeparatingFamily F → ¬ OSChain.InUPerm _ F := by
  intro q hv hp
  have := RankOne.u3Group_finite_odd q hv hp
  exact notInUPerm_of_hasFixedPoints2Fin (u3Odd_hasFixedPoints2Fin hCFSG q hv hp)

/-- **[OS02, Prop. 6.5]**: for `q` odd, `U₃(q)` has a fixed point on
every 2-dimensional acyclic complex.

**[OS02, Prop. 6.5]** (complexes of any cardinality), for all odd `q`, from
CFSG (through Theorem A for smaller groups). -/
theorem osProp65 (hCFSG : ClassificationStatement.{0}) :
    ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p ≠ 2 →
      HasFixedPoints2 (RankOne.U3Group q hv) := by
  intro q hv hp
  have := RankOne.u3Group_finite_odd q hv hp
  exact hasFixedPoints2_of_fin (u3Odd_hasFixedPoints2Fin hCFSG q hv hp)

end CDCompact
