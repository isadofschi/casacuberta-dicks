/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection3/lemma_3_2_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.lemma_3_1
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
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

namespace CFSG
end CFSG
open CFSG


public theorem CFSG.lemma_3_2_a_no_solv {G : Type*} [Group G] [Finite G]
    (K R N : Subgroup G) [N.Normal]
    (hfrob : IsFrobeniusGroupWithKernelComplement K R) (hKnle : ¬ K ≤ N) :
    N ≤ K := by
  by_cases hK_top : K = ⊤
  · simp [hK_top]
  have hcent :=
    (lemma_3_1 (K := K) (R := R) hfrob.kernel_ne_bot hfrob.complement_ne_bot
      hfrob.normal hfrob.isComplement').1 hfrob
  by_contra hN_not_le_K
  have hx_exists : ∃ x, x ∈ N ∧ x ∉ K := by
    classical
    by_contra hx_exists
    apply hN_not_le_K
    intro y hyN
    by_contra hy_notK
    exact hx_exists ⟨y, hyN, hy_notK⟩
  rcases hx_exists with ⟨x, hxN, hx_notK⟩
  rcases hfrob.isComplement'.2 x with ⟨⟨⟨k, hkK⟩, ⟨r, hrR⟩⟩, hxr⟩
  have hxr' : (k : G) * r = x := by
    simpa using hxr
  have hr_sub_ne : (⟨r, hrR⟩ : R) ≠ 1 := by
    intro hr_eq_one
    apply hx_notK
    have hr_eq_one' : r = 1 := congrArg Subtype.val hr_eq_one
    rw [← hxr']
    simpa [hr_eq_one'] using hkK
  have hcent_r : elementCentralizerIn K (r : G) = ⊥ := hcent ⟨r, hrR⟩ hr_sub_ne
  let f : K → K := fun y =>
    ⟨(y : G) * r * (y : G)⁻¹ * r⁻¹, by
      have hconj : r * (y : G)⁻¹ * r⁻¹ ∈ K :=
        hfrob.normal.conj_mem (y : G)⁻¹ (K.inv_mem y.property) r
      simpa [mul_assoc] using K.mul_mem y.property hconj⟩
  have hf_inj : Function.Injective f := by
    intro a b hab
    apply Subtype.ext
    have hab_val : (a : G) * r * (a : G)⁻¹ * r⁻¹ = (b : G) * r * (b : G)⁻¹ * r⁻¹ :=
      congrArg Subtype.val hab
    have hab_mul : (a : G) * r * (a : G)⁻¹ = (b : G) * r * (b : G)⁻¹ := by
      have := congrArg (fun t : G => t * r) hab_val
      simpa [mul_assoc] using this
    have hcomm : (b : G)⁻¹ * (a : G) * r = r * ((b : G)⁻¹ * (a : G)) := by
      have := congrArg (fun t : G => (b : G)⁻¹ * t * (a : G)) hab_mul
      simpa [mul_assoc] using this
    have hba_cent : (b : G)⁻¹ * (a : G) ∈ elementCentralizerIn K (r : G) := by
      refine ⟨K.mul_mem (K.inv_mem b.property) a.property, ?_⟩
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hcomm
    have hba_eq_one : (b : G)⁻¹ * (a : G) = 1 := by
      have hbot : (b : G)⁻¹ * (a : G) ∈ (⊥ : Subgroup G) := by
        rw [hcent_r] at hba_cent
        simpa using hba_cent
      simpa using hbot
    have := congrArg (fun t : G => (b : G) * t) hba_eq_one
    simpa [mul_assoc] using this
  have hf_surj : Function.Surjective f := Finite.surjective_of_injective hf_inj
  obtain ⟨y, hy⟩ := hf_surj ⟨k, hkK⟩
  have hy_val : (y : G) * r * (y : G)⁻¹ * r⁻¹ = k := congrArg Subtype.val hy
  have hx_eq : x = (y : G) * r * (y : G)⁻¹ := by
    calc
      x = (k : G) * r := hxr'.symm
      _ = (((y : G) * r * (y : G)⁻¹ * r⁻¹) : G) * r := by rw [hy_val]
      _ = (y : G) * r * (y : G)⁻¹ := by simp [mul_assoc]
  have hr_mem_N : r ∈ N := by
    have hconjN : (y : G)⁻¹ * x * y ∈ N :=
      (inferInstance : N.Normal).conj_mem' x hxN y
    simpa [hx_eq, mul_assoc] using hconjN
  have hK_le_N : K ≤ N := by
    intro z hzK
    obtain ⟨y, hy⟩ := hf_surj ⟨z, hzK⟩
    have hy_val : (y : G) * r * (y : G)⁻¹ * r⁻¹ = z := congrArg Subtype.val hy
    have hmemN : (y : G) * r * (y : G)⁻¹ * r⁻¹ ∈ N := by
      have hyrN : (y : G) * r * (y : G)⁻¹ ∈ N :=
        (inferInstance : N.Normal).conj_mem r hr_mem_N (y : G)
      exact N.mul_mem hyrN (N.inv_mem hr_mem_N)
    simpa [hy_val] using hmemN
  exact hKnle hK_le_N

public theorem CFSG.lemma_3_2_a {G : Type*} [Group G] [Finite G] (K R N : Subgroup G) [N.Normal]
    (hfrob : IsFrobeniusGroupWithKernelComplement K R) (_hsolvK : Group.IsSolvable K)
    (hKnle : ¬ K ≤ N) :
    N ≤ K :=
  lemma_3_2_a_no_solv K R N hfrob hKnle
