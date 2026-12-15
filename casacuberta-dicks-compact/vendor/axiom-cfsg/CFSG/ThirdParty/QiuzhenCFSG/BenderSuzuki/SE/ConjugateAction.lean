/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/ConjugateAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbedding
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

namespace CFSG
end CFSG
open CFSG

/-!
# The coset action attached to a strongly embedded subgroup

The transitive left action of `X` on `X ⧸ M` realizes the action on the
conjugates of `M`: the coset represented by `g` has stabilizer
`rightConjugate M g⁻¹`.  This file records that interface and turns the
involution-cover theorem into a fixed-point theorem for the action.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1

universe u

/-- The canonical transitive `X`-set associated with the conjugates of `M`.
The coset represented by `g` corresponds to the right conjugate `M^(g⁻¹)`. -/
public abbrev conjugateCosetSpace {X : Type u} [Group X]
    (M : Subgroup X) : Type u :=
  X ⧸ M

/-- The left action on the conjugate coset space is transitive. -/
public theorem conjugateCosetSpace_isPretransitive
    {X : Type u} [Group X] (M : Subgroup X) :
    MulAction.IsPretransitive X (conjugateCosetSpace M) := by
  infer_instance

/-- An element fixes the coset represented by `g` exactly when it belongs to
the corresponding right conjugate `M^(g⁻¹)`. -/
public theorem fixed_coset_iff_mem_rightConjugate
    {X : Type u} [Group X] (M : Subgroup X) (g x : X) :
    x • (QuotientGroup.mk g : conjugateCosetSpace M) = QuotientGroup.mk g ↔
      x ∈ rightConjugate M g⁻¹ := by
  rw [MulAction.Quotient.smul_mk, QuotientGroup.eq]
  rw [rightConjugate]
  simp only [smul_eq_mul, mul_inv_rev, inv_inv]
  constructor
  · intro h
    refine ⟨g⁻¹ * x * g, ?_, ?_⟩
    · simpa [mul_assoc] using M.inv_mem h
    · change g * (g⁻¹ * x * g) * g⁻¹ = x
      group
  · rintro ⟨y, hy, rfl⟩
    simpa [mul_assoc] using M.inv_mem hy

/-- Point stabilizers in the coset action are the corresponding right
conjugates of `M`. -/
public theorem conjugateCoset_stabilizer
    {X : Type u} [Group X] (M : Subgroup X) (g : X) :
    MulAction.stabilizer X (QuotientGroup.mk g : conjugateCosetSpace M) =
      rightConjugate M g⁻¹ := by
  ext x
  rw [MulAction.mem_stabilizer_iff]
  exact fixed_coset_iff_mem_rightConjugate M g x

/-- The distinguished coset has stabilizer `M`. -/
public theorem baseCoset_stabilizer
    {X : Type u} [Group X] (M : Subgroup X) :
    MulAction.stabilizer X (QuotientGroup.mk 1 : conjugateCosetSpace M) = M := by
  calc
    MulAction.stabilizer X (QuotientGroup.mk 1 : conjugateCosetSpace M) =
        rightConjugate M (1 : X)⁻¹ := conjugateCoset_stabilizer M 1
    _ = M := by
      ext x
      simp [rightConjugate, Subgroup.conjBy]

namespace IsStronglyEmbedded

/-- Every involution fixes a point of the conjugate coset action. -/
public theorem involution_fixed_coset
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) {x : X} (hx : IsInvolution x) :
    ∃ ω : conjugateCosetSpace M, x • ω = ω := by
  obtain ⟨g, hxg⟩ := hM.involution_mem_conjugate hx
  refine ⟨QuotientGroup.mk g⁻¹, ?_⟩
  rw [fixed_coset_iff_mem_rightConjugate]
  simpa using hxg

/-- The cyclic subgroup generated by every involution has a nonempty
fixed-point set on the conjugate coset space. -/
public theorem involution_fixedPoints_nonempty
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) {x : X} (hx : IsInvolution x) :
    (fixedPointsOfSubgroup X (conjugateCosetSpace M)
      (Subgroup.zpowers x)).Nonempty := by
  obtain ⟨ω, hxω⟩ := hM.involution_fixed_coset hx
  refine ⟨ω, ?_⟩
  intro y hy
  have hxstab : x ∈ MulAction.stabilizer X ω :=
    MulAction.mem_stabilizer_iff.mpr hxω
  exact MulAction.mem_stabilizer_iff.mp
    ((Subgroup.zpowers_le.mpr hxstab) hy)

end IsStronglyEmbedded
end CFSG.BenderSuzuki
