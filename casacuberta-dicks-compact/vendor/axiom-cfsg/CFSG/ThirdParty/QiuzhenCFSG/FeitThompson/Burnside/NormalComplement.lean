/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/Burnside/NormalComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import Mathlib.GroupTheory.Transfer

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.SetNotation
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Burnside normal p-complement consequence
-/

/-- If a Sylow `p`-subgroup is contained in the center of its normalizer, then there is a normal
subgroup of `p'`-order with `p`-group quotient. -/
public theorem CFSG.exists_normal_coprime_subgroup_and_pgroup_quotient_of_sylow_le_center_normalizer
    {G : Type*} [Group G] [Finite G] (p : ℕ) [Fact p.Prime] (S : Sylow p G)
    (hS : (S : Subgroup G) ≤ centerIn (G := G) (Subgroup.normalizer (S : Subgroup G))) :
    ∃ (N : Subgroup G) (_ : N.Normal), Nat.Coprime p (Nat.card N) ∧ IsPGroup p (G ⧸ N) := by
  let hNC : Subgroup.normalizer (S : Set G) ≤ Subgroup.centralizer (S : Set G) := by
    intro g hg s hs
    exact ((hS hs).2 g hg).symm
  let N : Subgroup G := (MonoidHom.transferSylow S hNC).ker
  have hcomp : N.IsComplement' (S : Subgroup G) := by
    simpa [N] using (MonoidHom.ker_transferSylow_isComplement' S hNC)
  refine ⟨N, inferInstance, ?_, ?_⟩
  · have hnot : ¬ p ∣ Nat.card N := by
      intro hp_dvd
      have : p ∣ (S : Subgroup G).index := by
        simpa [hcomp.index_eq_card] using hp_dvd
      exact S.not_dvd_index this
    exact (Nat.Prime.coprime_iff_not_dvd (Fact.out : Nat.Prime p)).2 hnot
  · have hcomp' : (S : Subgroup G).IsComplement' N := hcomp.symm
    let e : G ⧸ N ≃* (S : Subgroup G) := hcomp'.QuotientMulEquiv
    exact IsPGroup.of_injective (hG := by simpa using S.isPGroup)
      (ϕ := e.toMonoidHom) e.injective
