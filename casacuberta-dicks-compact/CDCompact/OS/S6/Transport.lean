/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.L2Basic
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.OS.S1.Defs
import CDCompact.OS.Defs
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S5.Prop54
import CDCompact.OS.S5.Cor57
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S6.L2Families
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv

/-!
# Transport of separating families and `InUPerm` along `G ≃* G'`
-/

open Finsupp MulAction

namespace CDCompact.RankOne

variable {G G' : Type} [Group G] [Group G']

/-- The family on `G'` corresponding to `F` along `e : G ≃* G'`. -/
def famEquiv (e : G ≃* G') (F : Set (Subgroup G)) : Set (Subgroup G') :=
  {K | K.comap e.toMonoidHom ∈ F}

lemma mem_famEquiv {e : G ≃* G'} {F : Set (Subgroup G)} {K : Subgroup G'} :
    K ∈ famEquiv e F ↔ K.comap e.toMonoidHom ∈ F := Iff.rfl

theorem sep_famEquiv (e : G ≃* G') {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) :
    IsSeparatingFamily (famEquiv e F) where
  nonempty := by
    obtain ⟨H, hH⟩ := hF.nonempty
    refine ⟨H.map e.toMonoidHom, ?_⟩
    rw [mem_famEquiv, Subgroup.comap_map_eq_self_of_injective e.injective]
    exact hH
  conj_mem K hK g := by
    rw [mem_famEquiv, Subgroup.comap_equiv_conjugateBy]
    exact hF.conj_mem _ hK _
  top_notMem := by
    rw [mem_famEquiv, Subgroup.comap_top]
    exact hF.top_notMem
  le_mem K hK K' hle := by
    rw [mem_famEquiv] at hK ⊢
    exact hF.le_mem _ hK _ (Subgroup.comap_mono hle)
  ext_mem H hH K hHK hN hs := by
    rw [mem_famEquiv] at hH ⊢
    have hle : H.comap e.toMonoidHom ≤ K.comap e.toMonoidHom := Subgroup.comap_mono hHK
    have hNorm : ((H.comap e.toMonoidHom).subgroupOf (K.comap e.toMonoidHom)).Normal := by
      refine ⟨fun n hn g => ?_⟩
      have hn' : (⟨e n, Subgroup.mem_comap.mp n.2⟩ : K) ∈ H.subgroupOf K := by
        rw [Subgroup.mem_subgroupOf]
        exact Subgroup.mem_comap.mp (Subgroup.mem_subgroupOf.mp hn)
      have := hN.conj_mem _ hn' ⟨e g, Subgroup.mem_comap.mp g.2⟩
      rw [Subgroup.mem_subgroupOf] at this ⊢
      simp only [Subgroup.mem_comap, Subgroup.coe_mul, Subgroup.coe_inv, MulEquiv.coe_toMonoidHom, map_mul, map_inv]
      simpa using this
    refine hF.ext_mem _ hH _ hle hNorm ?_
    have := hs
    let ψ : ↥K →* ↥(K.comap e.toMonoidHom) :=
      { toFun := fun x => ⟨e.symm x, by simp⟩
        map_one' := Subtype.ext (map_one e.symm)
        map_mul' := fun a b => Subtype.ext (map_mul e.symm _ _) }
    let φ := (QuotientGroup.mk' ((H.comap e.toMonoidHom).subgroupOf
      (K.comap e.toMonoidHom))).comp ψ
    have hker : H.subgroupOf K ≤ φ.ker := by
      intro x hx
      rw [MonoidHom.mem_ker]
      show QuotientGroup.mk (ψ x) = 1
      rw [QuotientGroup.eq_one_iff]
      rw [Subgroup.mem_subgroupOf, Subgroup.mem_comap]
      have hx' := Subgroup.mem_subgroupOf.mp hx
      show e (e.symm (x : G')) ∈ H
      simpa using hx'
    have hsurj : Function.Surjective (QuotientGroup.lift _ φ hker) := by
      intro y
      induction y using QuotientGroup.induction_on with | H y =>
      refine ⟨QuotientGroup.mk ⟨e y, Subgroup.mem_comap.mp y.2⟩, ?_⟩
      rw [QuotientGroup.lift_mk]
      show QuotientGroup.mk (ψ _) = _
      congr 1
      exact Subtype.ext (by show e.symm (e ↑y) = ↑y; simp)
    exact Group.isSolvable_of_surjective hsurj

/-! ### Chain complexes -/

open CDCompact.Smith in
/-- Pull back the action of a permutation complex along a homomorphism. -/
noncomputable def pcComap (C : PermComplex.{0} G ℤ) (f : G' →* G) : PermComplex.{0} G' ℤ where
  S := C.S
  mulAction := fun n => MulAction.compHom (C.S n) f
  d := C.d
  dd := C.dd
  equivariant := fun n h x => C.equivariant n (f h) x
  stab := fun n h s hs => C.stab n (f h) s hs

open CDCompact.Smith in
theorem inUPerm_famEquiv (e : G ≃* G') {F : Set (Subgroup G)} (hU : OSChain.InUPerm G F) :
    OSChain.InUPerm G' (famEquiv e F) := by
  obtain ⟨C, hA, hFin, hGL, hD, hIF, hFx⟩ := hU
  refine ⟨pcComap C e.symm.toMonoidHom, ⟨hA.empty0, hA.point, hA.aug⟩, hFin, hGL, hD, ?_, ?_⟩
  · intro n s
    rw [mem_famEquiv]
    let s0 : C.S (n + 2) := s
    have : (stabilizer G' s).comap e.toMonoidHom = stabilizer G s0 := by
      ext g
      simp only [Subgroup.mem_comap, mem_stabilizer_iff]
      show e.symm (e g) • s0 = s0 ↔ _
      simp
    rw [this]
    exact hIF n s0
  · intro K hK
    have hK' := hFx _ hK
    intro m
    have heq : (fun n => supported ℤ ℤ ((pcComap C e.symm.toMonoidHom).FixOf (K : Set G') n)) =
        fun n => supported ℤ ℤ (C.FixOf ((K.comap e.toMonoidHom : Subgroup G) : Set G) n) := by
      funext n
      congr 1
      ext s
      constructor
      · intro hs g hg
        let s0 : C.S n := s
        have : e.symm (e g) • s0 = s0 := hs (e g) hg
        simpa using this
      · intro hs g hg
        have := hs (e.symm g) (by simpa using hg)
        exact this
    rw [heq]
    exact hK' m

end CDCompact.RankOne
