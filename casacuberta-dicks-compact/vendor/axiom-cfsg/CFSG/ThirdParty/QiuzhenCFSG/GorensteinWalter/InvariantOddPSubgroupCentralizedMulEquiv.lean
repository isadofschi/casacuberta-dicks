/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/InvariantOddPSubgroupCentralizedMulEquiv.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq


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
# Transporting invariant odd-subgroup endpoints through isomorphisms

The property that every involution-centralizer-invariant `p`-subgroup is
centralized by the involution is invariant under group isomorphism.
-/

namespace CFSG.GorensteinWalter

universe u v

/-- Transport an invariant `p`-subgroup centralization endpoint through a
group isomorphism. -/
public theorem invariant_oddP_subgroup_centralized_of_mulEquiv
    {X : Type u} {Y : Type v} [Group X] [Group Y] [Finite X] [Finite Y]
    (e : X ≃* Y) (p : ℕ)
    (hY : ∀ (Q : Subgroup Y), IsPGroup p Q →
      ∀ {s : Y}, IsInvolution s →
      Subgroup.centralizer ({s} : Set Y) ≤
        Subgroup.normalizer (Q : Set Y) →
      Q ≤ Subgroup.centralizer ({s} : Set Y))
    (P : Subgroup X) (hPp : IsPGroup p P) {t : X}
    (ht : IsInvolution t)
    (hPinv : Subgroup.centralizer ({t} : Set X) ≤
      Subgroup.normalizer (P : Set X)) :
    P ≤ Subgroup.centralizer ({t} : Set X) := by
  let Q : Subgroup Y := P.map e.toMonoidHom
  let s : Y := e t
  have hQp : IsPGroup p Q := IsPGroup.map hPp e.toMonoidHom
  have hs : IsInvolution s := by
    constructor
    · intro hsone
      apply ht.1
      exact e.injective (by simpa [s] using hsone)
    · simpa [s] using congrArg e ht.2
  have hQinv : Subgroup.centralizer ({s} : Set Y) ≤
      Subgroup.normalizer (Q : Set Y) := by
    intro c hc
    let cX : X := e.symm c
    have hcXcent : cX ∈ Subgroup.centralizer ({t} : Set X) := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      apply e.injective
      simpa [cX, s] using
        (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc)
    have hcXN : cX ∈ Subgroup.normalizer (P : Set X) := hPinv hcXcent
    have hmap : e cX ∈
        (Subgroup.normalizer (P : Set X)).map e.toMonoidHom :=
      Subgroup.mem_map.mpr ⟨cX, hcXN, rfl⟩
    rw [Subgroup.map_equiv_normalizer_eq] at hmap
    simpa [cX, Q] using hmap
  have hQcent := hY Q hQp hs hQinv
  intro x hxP
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  have hxQ : e x ∈ Q := Subgroup.mem_map.mpr ⟨x, hxP, rfl⟩
  have hxcomm : e x * s = s * e x :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hQcent hxQ)
  apply e.injective
  simpa [s, map_mul] using hxcomm

end CFSG.GorensteinWalter
