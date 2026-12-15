/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/SelfCommutatorFixedPointFreeQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.InvertingSelfCommutatorAction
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
import Mathlib.GroupTheory.FixedPointFree

namespace CFSG
end CFSG
open CFSG

/-!
# A fixed-point-free quotient action bounds the ambient commutator

Suppose an involution `t` and an operator subgroup `U` normalize `D ≤ K`.
If `t` is fixed-point-free on `K / D` and `[U, ⟨t⟩] = U`, then `U`
centralizes the quotient, so `[K, U] ≤ D`.  This is the quotient-action
bridge used in the solvable branch of Bender 1970, §2.4.
-/

open scoped Pointwise commutatorElement

namespace CFSG.GorensteinWalter

universe u

/-- If an involution is fixed-point-free modulo a normalized subgroup and
the operator subgroup is its own commutator with that involution, then the
ambient subgroup commutator lies in the quotient kernel. -/
public theorem commutator_le_of_selfCommutator_fixedPointFree_involution_quotient
    {G : Type u} [Group G] [Finite G]
    (K D U : Subgroup G) {t : G}
    (hDK : D ≤ K)
    (hDnormalK : (D.subgroupOf K).Normal)
    (hUnormK : U ≤ Subgroup.normalizer (K : Set G))
    (htnormK : t ∈ Subgroup.normalizer (K : Set G))
    (hUnormD : U ≤ Subgroup.normalizer (D : Set G))
    (htnormD : t ∈ Subgroup.normalizer (D : Set G))
    (ht : IsInvolution t)
    (hUcomm : ⁅U, Subgroup.zpowers t⁆ = U)
    (hfixed : ∀ k : K,
      t * (k : G) * t⁻¹ * (k : G)⁻¹ ∈ D → (k : G) ∈ D) :
    ⁅K, U⁆ ≤ D := by
  classical
  let A : Subgroup G := U ⊔ Subgroup.zpowers t
  have htA : t ∈ A := Subgroup.mem_sup_right (Subgroup.mem_zpowers t)
  have hAnormK : A ≤ Subgroup.normalizer (K : Set G) := by
    exact sup_le hUnormK (Subgroup.zpowers_le.mpr htnormK)
  have hAnormD : A ≤ Subgroup.normalizer (D : Set G) := by
    exact sup_le hUnormD (Subgroup.zpowers_le.mpr htnormD)
  let : Subgroup.Normalizes A K := ⟨hAnormK⟩
  let DK : Subgroup K := D.subgroupOf K
  have : DK.Normal := by
    simpa [DK] using hDnormalK
  have hDKinv : IsInvariant A K DK := by
    simpa [DK] using
      (isInvariant_subgroupOf_of_le_normalizer hAnormK hAnormD hDK)
  let : MulDistribMulAction A (K ⧸ DK) :=
    quotientMulDistribMulAction (A := A) (G := K) DK hDKinv
  let tA : A := ⟨t, htA⟩
  let φ : MulAut (K ⧸ DK) :=
    MulDistribMulAction.toMulAut A (K ⧸ DK) tA
  have hφfp : MonoidHom.FixedPointFree φ := by
    intro q
    refine QuotientGroup.induction_on q ?_
    intro k hk
    have hqeq :
        QuotientGroup.mk' DK (tA • k) = QuotientGroup.mk' DK k := by
      simpa [φ, MulDistribMulAction.toMulAut_apply] using hk
    have hdiv : (tA • k) / k ∈ DK :=
      QuotientGroup.eq_iff_div_mem.mp hqeq
    have hamb : t * (k : G) * t⁻¹ * (k : G)⁻¹ ∈ D := by
      change ((((tA • k : K) / k : K) : G) ∈ D) at hdiv
      simpa [tA, div_eq_mul_inv,
        Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe,
        hAnormK, mul_assoc] using hdiv
    have hkD : (k : G) ∈ D := hfixed k hamb
    exact (QuotientGroup.eq_one_iff k).mpr hkD
  have hφinv : Function.Involutive φ := by
    intro q
    change tA • (tA • q) = q
    rw [← mul_smul]
    have htAsq : tA * tA = 1 := by
      apply Subtype.ext
      simpa [pow_two] using ht.2
    rw [htAsq, one_smul]
  let UA : Subgroup A := U.subgroupOf A
  have hzp :
      (Subgroup.zpowers t).subgroupOf A = Subgroup.zpowers tA := by
    ext x
    constructor
    · intro hx
      have hxz : (x : G) ∈ Subgroup.zpowers t := by
        simpa [Subgroup.mem_subgroupOf] using hx
      rcases Subgroup.mem_zpowers_iff.mp hxz with ⟨n, hn⟩
      exact Subgroup.mem_zpowers_iff.mpr ⟨n, by
        apply Subtype.ext
        simpa [tA] using hn⟩
    · intro hx
      rcases Subgroup.mem_zpowers_iff.mp hx with ⟨n, hn⟩
      have hxz : (x : G) ∈ Subgroup.zpowers t := by
        exact Subgroup.mem_zpowers_iff.mpr ⟨n, by
          simpa [tA] using congrArg Subtype.val hn⟩
      simpa [Subgroup.mem_subgroupOf] using hxz
  have hUcommA : ⁅UA, Subgroup.zpowers tA⁆ = UA := by
    apply Subgroup.map_injective A.subtype_injective
    calc
      (⁅UA, Subgroup.zpowers tA⁆).map A.subtype =
          ⁅U, Subgroup.zpowers t⁆ := by
            rw [← hzp]
            simpa [UA] using
              (commutator_subgroupOf_map_eq
                (S := A) (H := Subgroup.zpowers t) (R := U)
                le_sup_right le_sup_left)
      _ = U := hUcomm
      _ = UA.map A.subtype := by
        symm
        change (U.subgroupOf A).map A.subtype = U
        exact Subgroup.map_subgroupOf_eq_of_le le_sup_left
  let : CommGroup (K ⧸ DK) :=
    hφfp.commGroupOfInvolutive hφinv
  let : MulDistribMulAction A (K ⧸ DK) :=
    quotientMulDistribMulAction (A := A) (G := K) DK hDKinv
  have hinverts : ∀ q : K ⧸ DK, tA • q = q⁻¹ := by
    intro q
    simpa [φ, MulDistribMulAction.toMulAut_apply] using
      congrFun (hφfp.coe_eq_inv_of_involutive hφinv) q
  have htriv : ∀ u : UA, ∀ q : K ⧸ DK, (u : A) • q = q :=
    selfCommutator_actsTrivially_of_inverts
      (A := A) (V := K ⧸ DK) UA tA hUcommA hinverts
  rw [Subgroup.commutator_comm, Subgroup.commutator_le]
  intro u hu k hk
  let uA : A := ⟨u, Subgroup.mem_sup_left hu⟩
  let uUA : UA := ⟨uA, hu⟩
  let kK : K := ⟨k, hk⟩
  have hqfix :
      uA • QuotientGroup.mk' DK kK = QuotientGroup.mk' DK kK := by
    simpa [uUA] using htriv uUA (QuotientGroup.mk' DK kK)
  have hqeq :
      QuotientGroup.mk' DK (uA • kK) = QuotientGroup.mk' DK kK := by
    simpa using hqfix
  have hdiv : (uA • kK) / kK ∈ DK :=
    QuotientGroup.eq_iff_div_mem.mp hqeq
  change ((((uA • kK : K) / kK : K) : G) ∈ D) at hdiv
  simpa [uA, kK, div_eq_mul_inv, commutatorElement_def,
    Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe,
    hAnormK, mul_assoc] using hdiv

end CFSG.GorensteinWalter
