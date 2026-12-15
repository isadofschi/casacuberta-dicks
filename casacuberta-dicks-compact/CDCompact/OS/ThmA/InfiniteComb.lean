/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.ThmA.Main
import CDCompact.OS.S4.CombOSB
import CDCompact.OS.S1.Prop19

/-!
# Oliver–Segev Theorem A for combinatorial `G`-2-complexes of any cardinality

For an acyclic combinatorial `G`-2-complex `K` (no finiteness):

* `isSeparatingFamily_hasFixed`, `hUniv_hasFixed`: [OS02, Lemma 1.2], combinatorial form:
  `F = {H | K^H ≠ ∅}` is separating and `K.perm` is H-universal for `F` (Segev, `combSegev`).
* `nerve_hasFixed`: the forward half of [OS02, Cor. 1.10] for `K.perm`: the chain-level
  Prop. 1.9 (a ⇒ d), `permNerveHomDimLE_famGe`, needs no finiteness of the complex.
* `Comb.combOliverSegevA`: Prop. 1.8 (`osCor110Perm_backward`) puts `F` in `𝒰` (a finite
  chain-level model), and `ThmA.family_thmA` (realization + finite Theorem A, from CFSG) concludes;
  essentiality of `K` enters through the combinatorial Theorem B (`CombComplex.oliverSegevB`).
-/

open Set MulAction

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] [Finite G] (K : CombComplex G)

/-- **[OS02, Lemma 1.2], combinatorial form**: the fixed family is separating. -/
theorem isSeparatingFamily_hasFixed (hK : K.Acyclic) (hfpf : ¬ K.HasFixedVertex) :
    IsSeparatingFamily {H : Subgroup G | K.HasFixed H} where
  nonempty := ⟨⊥, hasFixed_bot hK⟩
  conj_mem := by
    rintro H ⟨v, hv⟩ g
    refine ⟨g • v, fun x hx => ?_⟩
    obtain ⟨h, hh, rfl⟩ := Subgroup.mem_map.mp hx
    have e : (MulAut.conj g).toMonoidHom h = g * h * g⁻¹ := rfl
    rw [e, mul_smul, mul_smul, inv_smul_smul, hv h hh]
  top_notMem := fun ⟨v, hv⟩ => hfpf ⟨v, fun g => hv g trivial⟩
  le_mem := fun _ hH _ hLH => hasFixed_mono hLH hH
  ext_mem := by
    intro H hH L _ hn hsol
    obtain ⟨v, hv⟩ := hH
    have := hn
    have : Finite (L ⧸ H.subgroupOf L) := Finite.of_surjective _ QuotientGroup.mk_surjective
    have hNfix : (K.res L).perm.FixExact ((H.subgroupOf L : Subgroup L) : Set L) :=
      fixExact_of_hasFixed (K := K.res L) hK _ ⟨v, fun g hg => hv g hg⟩
    have hQ := (combSegev (L ⧸ H.subgroupOf L) ((K.res L).fixSub (H.subgroupOf L))
      (((K.res L).acyclic_fixSub_iff (H.subgroupOf L)).mpr hNfix)).2 hsol
    rw [fixExact_top_fixSub_iff, fixExact_res_iff] at hQ
    obtain ⟨w, hw⟩ := K.exists_fixed_vertex hQ
    exact ⟨w, fun g hg => hw g hg⟩

/-- **`K.perm` is H-universal for the fixed family** (Segev). -/
theorem hUniv_hasFixed (hK : K.Acyclic) : K.perm.HUniv {H : Subgroup G | K.HasFixed H} := by
  refine ⟨fun n s => ?_, fun H hH => fixExact_of_hasFixed hK H hH⟩
  match n, s with
  | 0, v => exact ⟨v, fun g hg => mem_stabilizer_iff.mp hg⟩
  | 1, e =>
    exact ⟨K.src e, fun g hg => by
      rw [← K.smul_src]; exact congrArg K.src (mem_stabilizer_iff.mp hg)⟩
  | 2, σ =>
    exact ⟨K.base σ, fun g hg => by
      rw [← K.smul_base]; exact congrArg K.base (mem_stabilizer_iff.mp hg)⟩
  | _ + 3, s => exact PEmpty.elim s

/-- **[OS02, Cor. 1.10], forward half, for `K.perm`** (no finiteness of `K`). -/
theorem nerve_hasFixed (hK : K.Acyclic) :
    ∀ H ∈ {H : Subgroup G | K.HasFixed H},
      NerveHomDimLE (famAbove {H : Subgroup G | K.HasFixed H} H) 1 := fun H _ => by
  rw [famAbove_eq_famGe]
  exact Smith.PermComplex.permNerveHomDimLE_famGe (K.perm_isAug) (hasFixed_bot hK)
    (K.hUniv_hasFixed hK) (p := 1) K.perm_bounded _

end CDCompact.Comb.CombComplex

namespace CDCompact.Comb

open CombComplex

/-- **Oliver–Segev, Theorem A ("only if" and isotropy), combinatorial form, any cardinality.**
An acyclic, fixed point free, essential combinatorial `G`-2-complex forces `G` onto the
Oliver–Segev list, and all its vertex stabilizers are solvable. -/
theorem combOliverSegevA (hCFSG : TauCeti.ClassificationStatement.{0}) {G : Type} [Group G]
    [Finite G] (K : CombComplex G) (hK : K.Acyclic) (hfpf : ¬ K.HasFixedVertex)
    (hess : K.Essential) :
    IsOSGroup G ∧ ∀ v : K.V, Group.IsSolvable (MulAction.stabilizer G v) := by
  have hF := K.isSeparatingFamily_hasFixed hK hfpf
  have hU : OSChain.InUPerm G {H : Subgroup G | K.HasFixed H} :=
    OSChain.osCor110Perm_backward hF fun H hH _ => K.nerve_hasFixed hK H hH
  have hN : K.normalFixing = ⊥ := ((K.oliverSegevB hK).2.2).mp hess
  have hessF : ∀ M : Subgroup G, M.Normal → M ∈ {H : Subgroup G | K.HasFixed H} → M = ⊥ := by
    intro M hMn hMf
    rw [eq_bot_iff, ← hN]
    exact le_iSup_of_le M (le_iSup_of_le hMn (le_iSup_of_le hMf le_rfl))
  obtain ⟨hOS, hsol⟩ := ThmA.family_thmA hCFSG hF hU hessF
  exact ⟨hOS, fun v => hsol _ ⟨v, fun g hg => mem_stabilizer_iff.mp hg⟩⟩

end CDCompact.Comb
