/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PSL2RootSylowUnique.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.Reconstruction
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2RootGroups
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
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
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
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
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Uniqueness of a defining-characteristic Sylow through a nontrivial element

A nonidentity element of a root Sylow subgroup of `PSL₂` fixes the unique
projective-line point attached to that Sylow.  Consequently two defining-
characteristic Sylow subgroups containing the same nonidentity element are
equal.  This is the uniqueness input for the equation-(11) root-Sylow count.
-/

noncomputable section
namespace CFSG.GorensteinWalter

open Matrix Projectivization
open scoped LinearAlgebra.Projectivization MatrixGroups

universe u

private theorem upper_fixed_unique
    (K : Type u) [Field K]
    (a : K) (ha : a ≠ 0) (x : PSL2ProjectiveLine K) :
    psl2QuotientMap K (sl2UpperUnipotent a) • x = x ↔
      x = psl2ProjectiveInfinity K := by
  constructor
  · induction x using Projectivization.ind with
    | h v hv =>
        intro hfix
        rw [psl2QuotientMap_smul, Projectivization.smul_mk,
          Projectivization.mk_eq_mk_iff] at hfix
        obtain ⟨c, hc⟩ := hfix
        have hUv :
            sl2UpperUnipotent a • v = ![v 0 + a * v 1, v 1] := by
          change (sl2UpperUnipotent a).val *ᵥ v = _
          ext i
          fin_cases i <;>
            simp [sl2UpperUnipotent, Matrix.mulVec, Matrix.vecHead,
              Matrix.vecTail]
        rw [hUv] at hc
        by_cases hv1 : v 1 = 0
        · rw [psl2ProjectiveInfinity,
            Projectivization.mk_eq_mk_iff']
          refine ⟨v 0, ?_⟩
          ext i
          fin_cases i <;> simp [hv1]
        · have hc1 : (c : K) = 1 := by
            apply mul_right_cancel₀ hv1
            simpa [Units.smul_def] using congrFun hc 1
          have h0 : v 0 = v 0 + a * v 1 := by
            simpa [Units.smul_def, hc1] using congrFun hc 0
          have hav : a * v 1 = 0 := by
            apply add_left_cancel (a := v 0)
            simpa using h0.symm
          exact (ha (mul_eq_zero.mp hav |>.resolve_right hv1)).elim
  · rintro rfl
    have hu :
        psl2QuotientMap K (sl2UpperUnipotent a) ∈
          psl2UpperUnipotentSubgroup K :=
      (mem_psl2UpperUnipotentSubgroup_iff _).2 ⟨a, rfl⟩
    have hB := psl2UpperUnipotent_le_borel hu
    exact MulAction.mem_stabilizer_iff.mp hB

/-- Two defining-characteristic Sylow subgroups of `PSL₂(K)` containing the
same nonidentity element are equal. -/
public theorem psl2_sylow_eq_of_mem_nontrivial
    (K : Type u) [Field K] [Finite K]
    {r f : ℕ} [Fact r.Prime]
    (hKcard : Nat.card K = r ^ f)
    (S T : Sylow r (PSL2 K)) (g : PSL2 K)
    (hgS : g ∈ (S : Subgroup (PSL2 K))) (hg : g ≠ 1)
    (hgT : g ∈ (T : Subgroup (PSL2 K))) : S = T := by
  let U : Sylow r (PSL2 K) := psl2UpperUnipotentSylow K hKcard
  obtain ⟨a, ha⟩ :=
    MulAction.IsPretransitive.exists_smul_eq (M := PSL2 K) S U
  let g' : PSL2 K := a * g * a⁻¹
  have hg'U : g' ∈ (U : Subgroup (PSL2 K)) := by
    have hgsmul : g' ∈
        ((a • S : Sylow r (PSL2 K)) : Subgroup (PSL2 K)) := by
      change a * g * a⁻¹ ∈
        (S : Subgroup (PSL2 K)).map (MulAut.conj a).toMonoidHom
      exact Subgroup.mem_map.mpr ⟨g, hgS, rfl⟩
    rw [ha] at hgsmul
    exact hgsmul
  have hg'upper : g' ∈ psl2UpperUnipotentSubgroup K := by
    simpa [U] using hg'U
  obtain ⟨z, hz⟩ := (mem_psl2UpperUnipotentSubgroup_iff g').mp hg'upper
  have hz0 : z ≠ 0 := by
    intro hz0
    apply hg
    apply (MulAut.conj a).injective
    have hg'one : g' = 1 := by
      rw [hz, hz0, sl2UpperUnipotent_zero]
      exact (psl2QuotientMap K).map_one
    simpa [MulAut.conj_apply, g'] using hg'one
  have hfix_unique : ∀ x : PSL2ProjectiveLine K,
      g • x = x → a • x = psl2ProjectiveInfinity K := by
    intro x hx
    apply (upper_fixed_unique K z hz0 (a • x)).mp
    rw [← hz]
    dsimp [g']
    simp only [mul_smul, inv_smul_smul]
    rw [hx]
  let e := psl2ProjectiveLineEquivSylow K hKcard
  let xS : PSL2ProjectiveLine K := e.symm S
  let xT : PSL2ProjectiveLine K := e.symm T
  have hgfixS : g • xS = xS := by
    rw [← MulAction.mem_stabilizer_iff]
    rw [psl2ProjectiveLineEquivSylow_stabilizer K hKcard]
    simpa [e, xS] using (Subgroup.le_normalizer hgS)
  have hgfixT : g • xT = xT := by
    rw [← MulAction.mem_stabilizer_iff]
    rw [psl2ProjectiveLineEquivSylow_stabilizer K hKcard]
    simpa [e, xT] using (Subgroup.le_normalizer hgT)
  apply e.symm.injective
  apply (EquivLike.injective (MulAction.toPerm a))
  exact (hfix_unique xS hgfixS).trans (hfix_unique xT hgfixT).symm

end CFSG.GorensteinWalter
