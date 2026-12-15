/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/OddQuotientFixedPointFree.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CoprimeHall
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Quotient
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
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
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Fixed-point-free quotients of odd solvable groups

Coprime fixed-point transport lifts every fixed coset for an involution to
a fixed element.  If all fixed elements already lie in the quotient kernel,
the induced quotient automorphism is fixed-point-free.
-/

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

/-- An involution is fixed-point-free modulo `D` when `K` is odd solvable and
all of its ambient fixed points in `K` lie in `D`. -/
public theorem fixedPointFree_quotient_of_odd_solvable_and_fixedPoints_le
    {X : Type u} [Group X] [Finite X]
    (K D : Subgroup X) {t : X}
    (hDK : D ≤ K)
    (hDnormalK : (D.subgroupOf K).Normal)
    (htnormK : t ∈ Subgroup.normalizer (K : Set X))
    (htnormD : t ∈ Subgroup.normalizer (D : Set X))
    (ht : IsInvolution t)
    (hKsolv : Group.IsSolvable K)
    (hKodd : Odd (Nat.card K))
    (hfixed : K ⊓ Subgroup.centralizer ({t} : Set X) ≤ D) :
    ∀ k : K,
      t * (k : X) * t⁻¹ * (k : X)⁻¹ ∈ D → (k : X) ∈ D := by
  classical
  let A : Subgroup X := Subgroup.zpowers t
  have hAnormK : A ≤ Subgroup.normalizer (K : Set X) :=
    Subgroup.zpowers_le.mpr htnormK
  have hAnormD : A ≤ Subgroup.normalizer (D : Set X) :=
    Subgroup.zpowers_le.mpr htnormD
  let : Subgroup.Normalizes A K := ⟨hAnormK⟩
  let DK : Subgroup K := D.subgroupOf K
  have : DK.Normal := by
    simpa [DK] using hDnormalK
  have hDKinv : IsInvariant A K DK := by
    simpa [DK] using
      (isInvariant_subgroupOf_of_le_normalizer hAnormK hAnormD hDK)
  let : MulDistribMulAction A (K ⧸ DK) :=
    quotientMulDistribMulAction (A := A) (G := K) DK hDKinv
  have hAcard : Nat.card A = 2 := by
    rw [Nat.card_zpowers, orderOf_eq_prime ht.2 ht.1]
  have hcoprime : Nat.Coprime (Nat.card A) (Nat.card K) := by
    rw [hAcard]
    exact hKodd.coprime_two_left
  have hfixEq :
      fixedPointSubgroup A (K ⧸ DK) =
        (fixedPointSubgroup A K).map (QuotientGroup.mk' DK) := by
    simpa using
      fixedPointSubgroup_quotient_eq_map_of_solvable_coprime_action
        (G := K) (A := A) hKsolv hcoprime (∅ : Set Nat.Primes)
        DK hDKinv
  let a : A := ⟨t, Subgroup.mem_zpowers t⟩
  intro k hk
  have hdiv : (a • k) / k ∈ DK := by
    change ((((a • k : K) / k : K) : X) ∈ D)
    simpa [a, div_eq_mul_inv,
      Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe,
      hAnormK, mul_assoc] using hk
  have hqgen :
      a • QuotientGroup.mk' DK k = QuotientGroup.mk' DK k := by
    have hmk :
        QuotientGroup.mk' DK (a • k) = QuotientGroup.mk' DK k :=
      QuotientGroup.eq_iff_div_mem.mpr hdiv
    simpa using hmk
  have hqfix :
      QuotientGroup.mk' DK k ∈ fixedPointSubgroup A (K ⧸ DK) := by
    change ∀ b : A, b • QuotientGroup.mk' DK k = QuotientGroup.mk' DK k
    intro b
    have hb : b ∈ Subgroup.zpowers a := by
      rcases Subgroup.mem_zpowers_iff.mp b.property with ⟨n, hn⟩
      exact Subgroup.mem_zpowers_iff.mpr ⟨n, by
        apply Subtype.ext
        simpa [a] using hn⟩
    exact smul_eq_self_of_mem_zpowers (y := a) hb hqgen
  have hqmap :
      QuotientGroup.mk' DK k ∈
        (fixedPointSubgroup A K).map (QuotientGroup.mk' DK) := by
    rw [← hfixEq]
    exact hqfix
  rcases Subgroup.mem_map.mp hqmap with ⟨c, hcfix, hck⟩
  have hcgen : a • c = c := hcfix a
  have hcCent : (c : X) ∈ Subgroup.centralizer ({t} : Set X) := by
    apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    have hcconj : t * (c : X) * t⁻¹ = c := by
      simpa [a,
        Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe,
        hAnormK] using congrArg Subtype.val hcgen
    have h := congrArg (fun z : X => z * t) hcconj
    simpa [mul_assoc] using h.symm
  have hcD : (c : X) ∈ D := hfixed ⟨c.property, hcCent⟩
  have hcOne : QuotientGroup.mk' DK c = 1 :=
    (QuotientGroup.eq_one_iff c).mpr hcD
  have hkOne : QuotientGroup.mk' DK k = 1 := by
    calc
      QuotientGroup.mk' DK k = QuotientGroup.mk' DK c := hck.symm
      _ = 1 := hcOne
  exact (QuotientGroup.eq_one_iff k).mp hkOne

end CFSG.GorensteinWalter
