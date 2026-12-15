/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/StronglyEmbedded/TheoremSE/InvolutionCoreTransitivity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.ConjugateAction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbedding
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingFusion
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

public section

namespace CFSG.BenderSuzuki

open PFAppendixIII
open scoped Pointwise

noncomputable section

theorem normal_subgroup_isPretransitive_of_unique_involution_fixed_point
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    [MulAction.IsPretransitive G Ω] (N : Subgroup G) [N.Normal]
    {t : G} (htN : t ∈ N) (ht : IsInvolution t)
    {α : Ω} (hα : t • α = α)
    (hunique : ∀ β : Ω, t • β = β → β = α) :
    MulAction.IsPretransitive N Ω := by
  classical
  let C : Subgroup G := Subgroup.zpowers t
  have hCN : C ≤ N := Subgroup.zpowers_le.mpr htN
  let O (β : Ω) : SubMulAction C Ω :=
    { carrier := MulAction.orbit N β
      smul_mem' := fun c γ hγ =>
        MulAction.mapsTo_smul_orbit (⟨c, hCN c.property⟩ : N) β hγ }
  have hCp : IsPGroup 2 C := isPGroup_zpowers_of_involution ht
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hαfixed : (⟨α, MulAction.mem_orbit_self α⟩ : O α) ∈
      MulAction.fixedPoints C (O α) := by
    apply MulAction.mem_fixedPoints.mpr
    intro c
    apply Subtype.ext
    have htstab : t ∈ MulAction.stabilizer G α := hα
    exact MulAction.mem_stabilizer_iff.mp
      ((Subgroup.zpowers_le.mpr htstab) c.property)
  have hfixedCard : Nat.card (MulAction.fixedPoints C (O α)) = 1 := by
    apply Nat.card_eq_one_iff_exists.mpr
    refine ⟨⟨⟨α, MulAction.mem_orbit_self α⟩, hαfixed⟩, ?_⟩
    intro β
    apply Subtype.ext
    apply Subtype.ext
    apply hunique
    exact congrArg Subtype.val
      (MulAction.mem_fixedPoints.mp β.property
        (⟨t, Subgroup.mem_zpowers t⟩ : C))
  have hodd : ¬ 2 ∣ Nat.card (O α) := by
    have hmod := hCp.card_modEq_card_fixedPoints (O α)
    rw [hfixedCard] at hmod
    intro hdiv
    have hzero := Nat.modEq_zero_iff_dvd.mpr hdiv
    have : 0 ≡ 1 [MOD 2] := hzero.symm.trans hmod
    norm_num [Nat.ModEq] at this
  apply MulAction.IsPretransitive.of_orbit (x₀ := α)
  intro β
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G α β
  have horbit : g • MulAction.orbit N α = MulAction.orbit N β := by
    simpa [hg] using MulAction.smul_orbit_eq_orbit_smul N α g
  let e : O α ≃ O β :=
    { toFun := fun γ => ⟨g • γ.val, by
        change g • γ.val ∈ MulAction.orbit N β
        rw [← horbit]
        exact Set.smul_mem_smul_set γ.property⟩
      invFun := fun γ => ⟨g⁻¹ • γ.val, by
        change g⁻¹ • γ.val ∈ MulAction.orbit N α
        apply Set.mem_smul_set_iff_inv_smul_mem.mp
        rw [horbit]
        exact γ.property⟩
      left_inv := fun γ => Subtype.ext (inv_smul_smul g γ.val)
      right_inv := fun γ => Subtype.ext (smul_inv_smul g γ.val) }
  have hoddβ : ¬ 2 ∣ Nat.card (O β) := by
    rwa [← Nat.card_congr e]
  obtain ⟨γ, hγ⟩ := hCp.nonempty_fixed_point_of_prime_not_dvd_card (O β) hoddβ
  have htγ : t • γ.val = γ.val := congrArg Subtype.val
    (MulAction.mem_fixedPoints.mp hγ (⟨t, Subgroup.mem_zpowers t⟩ : C))
  have hαorbit : α ∈ MulAction.orbit N β := hunique γ.val htγ ▸ γ.property
  exact MulAction.mem_orbit_iff.mp (MulAction.mem_orbit_symm.mp hαorbit)

theorem IsStronglyEmbedded.involutionCore_isPretransitive
    {X : Type*} [Group X] [Finite X] {H : Subgroup X}
    (hH : IsStronglyEmbedded H) :
    MulAction.IsPretransitive (involutionCore X) (conjugateCosetSpace H) := by
  obtain ⟨t, _htH, ht⟩ := hH.exists_involution
  obtain ⟨α, hα, hunique⟩ := hH.involution_fixed_coset_unique ht
  have htcore : t ∈ involutionCore X := by
    rw [involutionCore_eq_closure]
    exact Subgroup.subset_closure ht
  exact normal_subgroup_isPretransitive_of_unique_involution_fixed_point
    (involutionCore X) htcore ht hα hunique

end

end CFSG.BenderSuzuki
