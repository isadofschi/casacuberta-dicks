/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection3/lemma_3_1.lean`.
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

public theorem CFSG.lemma_3_1 {G : Type*} [Group G] [Finite G] (K R : Subgroup G)
    (hK_ne : K ≠ ⊥) (hR_ne : R ≠ ⊥) (hK_normal : K.Normal) (hKR : K.IsComplement' R) :
    IsFrobeniusGroupWithKernelComplement K R ↔
      ∀ x : R, x ≠ 1 → elementCentralizerIn K (x : G) = ⊥ := by
  let _ := (inferInstance : Finite G)
  let _ := hK_ne
  let _ := hR_ne
  constructor
  · intro hfrob x hx_ne
    rw [Subgroup.eq_bot_iff_forall]
    intro y hy
    rcases hy with ⟨hyK, hyC⟩
    by_contra hy_ne
    have hy_not_mem_R : y ∉ R := by
      intro hyR
      exact hy_ne ((Subgroup.disjoint_def.mp hKR.disjoint) hyK hyR)
    have hy_comm : y * (x : G) = (x : G) * y :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyC
    have hx_conj : (x : G) ∈ R.conjBy y := by
      rw [Subgroup.conjBy, Subgroup.mem_map]
      refine ⟨(x : G), x.property, ?_⟩
      calc
        y * (x : G) * y⁻¹ = ((x : G) * y) * y⁻¹ := by rw [hy_comm]
        _ = (x : G) * (y * y⁻¹) := by rw [mul_assoc]
        _ = (x : G) := by simp
    exact hx_ne <|
      Subtype.ext <|
        (Subgroup.disjoint_def.mp (hfrob.disjoint_conjBy y hy_not_mem_R)) x.property hx_conj
  · intro hcent
    refine ⟨hK_normal, hKR, ?_, hK_ne, hR_ne⟩
    intro g hg_not_mem_R
    rw [Subgroup.disjoint_def]
    intro x hxR hxRg
    by_cases hx_eq_one : x = 1
    · exact hx_eq_one
    rcases hKR.2 g with ⟨⟨⟨k, hkK⟩, ⟨r, hrR⟩⟩, hgr⟩
    have hgr' : (k : G) * r = g := by
      simpa using hgr
    rw [Subgroup.conjBy, Subgroup.mem_map] at hxRg
    rcases hxRg with ⟨y, hyR, hyEq⟩
    let z : G := r * y * r⁻¹
    have hzR : z ∈ R := by
      dsimp [z]
      exact R.mul_mem (R.mul_mem hrR hyR) (R.inv_mem hrR)
    have hxEq : x = k * z * k⁻¹ := by
      calc
        x = g * y * g⁻¹ := by simpa [MulAut.conj_apply] using hyEq.symm
        _ = (k * r) * y * (k * r)⁻¹ := by rw [← hgr']
        _ = k * z * k⁻¹ := by
          dsimp [z]
          simp [mul_assoc]
    have hxzK : x * z⁻¹ ∈ K := by
      have hzkinvK : z * k⁻¹ * z⁻¹ ∈ K :=
        hK_normal.conj_mem (k⁻¹) (K.inv_mem hkK) z
      have hk_mul : k * (z * k⁻¹ * z⁻¹) ∈ K := K.mul_mem hkK hzkinvK
      simpa [hxEq, mul_assoc] using hk_mul
    have hxzR : x * z⁻¹ ∈ R := R.mul_mem hxR (R.inv_mem hzR)
    have hxz_eq_one : x * z⁻¹ = 1 := (Subgroup.disjoint_def.mp hKR.disjoint) hxzK hxzR
    have hx_eq_z : x = z := by
      simpa [mul_assoc] using congrArg (fun t : G => t * z) hxz_eq_one
    have hx_fix : x = k * x * k⁻¹ := by
      simpa [hx_eq_z] using hxEq
    have hk_comm : k * x = x * k := by
      have hx_mul_k : x * k = k * x := by
        simpa [mul_assoc] using congrArg (fun t : G => t * k) hx_fix
      exact hx_mul_k.symm
    have hk_cent : k ∈ elementCentralizerIn K x := by
      exact ⟨hkK, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hk_comm⟩
    have hx_sub_ne_one : (⟨x, hxR⟩ : R) ≠ 1 := by
      intro hx_sub_eq_one
      exact hx_eq_one (congrArg Subtype.val hx_sub_eq_one)
    have hk_eq_one : k = 1 := by
      have hk_bot : k ∈ (⊥ : Subgroup G) := by
        rw [hcent ⟨x, hxR⟩ hx_sub_ne_one] at hk_cent
        simpa using hk_cent
      simpa using hk_bot
    have hg_mem_R : g ∈ R := by
      have hg_eq_r : g = r := by
        calc
          g = (k : G) * r := hgr'.symm
          _ = r := by simp [hk_eq_one]
      rw [hg_eq_r]
      exact hrR
    exact False.elim (hg_not_mem_R hg_mem_R)
