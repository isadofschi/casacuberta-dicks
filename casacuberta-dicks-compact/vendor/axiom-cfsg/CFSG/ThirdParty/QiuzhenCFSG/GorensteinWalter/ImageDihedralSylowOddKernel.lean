/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/ImageDihedralSylowOddKernel.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Dihedral Sylow subgroups survive odd-kernel images
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u v

/-- The range of a homomorphism with odd-order kernel inherits dihedral
Sylow `2`-subgroups from the source. -/
public theorem image_hasDihedralSylowTwo_of_odd_kernel
    {G : Type u} {H : Type v} [Group G] [Group H] [Finite G] [Finite H]
    (hG : HasDihedralSylowTwo G) (f : G →* H)
    (hkerodd : Odd (Nat.card f.ker)) :
    HasDihedralSylowTwo f.range := by
  classical
  let fr : G →* f.range := f.rangeRestrict
  have hfr : Function.Surjective fr := f.rangeRestrict_surjective
  intro S
  obtain ⟨Q, hQ⟩ := Sylow.mapSurjective_surjective (p := 2) hfr S
  have hQmap : (Q : Subgroup G).map fr = (S : Subgroup f.range) := by
    rw [← Sylow.coe_mapSurjective hfr Q]
    exact congrArg (fun X : Sylow 2 (f.range) => (X : Subgroup f.range)) hQ
  rcases hG Q with ⟨m, hm, ⟨eQ⟩⟩
  have hQcop : Nat.Coprime (Nat.card (Q : Subgroup G)) (Nat.card f.ker) := by
    rcases (IsPGroup.iff_card.mp Q.isPGroup) with ⟨n, hn⟩
    rw [hn]
    exact (Nat.coprime_two_left.mpr hkerodd).pow_left n
  have hdisj : (Q : Subgroup G) ⊓ f.ker = ⊥ :=
    (Subgroup.disjoint_of_coprime_natCard hQcop).eq_bot
  have hfQinj : Function.Injective (fr.subgroupMap (Q : Subgroup G)) := by
    intro a b hab
    have hab' : fr (a : G) = fr (b : G) := congrArg Subtype.val hab
    have hker : f ((a : G)⁻¹ * (b : G)) = 1 := by
      have hEq : f (a : G) = f (b : G) := congrArg Subtype.val hab'
      calc
        f ((a : G)⁻¹ * (b : G)) = (f (a : G))⁻¹ * f (b : G) := by
          rw [map_mul, map_inv]
        _ = 1 := by rw [hEq]; simp
    have hmemker : (a : G)⁻¹ * (b : G) ∈ f.ker := MonoidHom.mem_ker.mpr hker
    have hmemQ : (a : G)⁻¹ * (b : G) ∈ (Q : Subgroup G) :=
      (Q : Subgroup G).mul_mem ((Q : Subgroup G).inv_mem a.2) b.2
    have hbot : (a : G)⁻¹ * (b : G) ∈ (⊥ : Subgroup G) := by
      rw [← hdisj]
      exact ⟨hmemQ, hmemker⟩
    have hone : (a : G)⁻¹ * (b : G) = 1 := Subgroup.mem_bot.mp hbot
    exact Subtype.ext (eq_of_inv_mul_eq_one hone)
  let eQmap : (Q : Subgroup G) ≃* (Q : Subgroup G).map fr :=
    MulEquiv.ofBijective (fr.subgroupMap (Q : Subgroup G))
      ⟨hfQinj, fr.subgroupMap_surjective (Q : Subgroup G)⟩
  let eS : (Q : Subgroup G) ≃* S :=
    eQmap.trans (MulEquiv.subgroupCongr hQmap)
  exact ⟨m, hm, ⟨eS.symm.trans eQ⟩⟩

end CFSG.GorensteinWalter
