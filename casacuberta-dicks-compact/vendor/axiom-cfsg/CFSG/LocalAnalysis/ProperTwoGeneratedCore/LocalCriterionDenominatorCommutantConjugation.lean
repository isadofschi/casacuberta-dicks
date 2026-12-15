/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorCommutantConjugation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorCommutant
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorFieldNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import Mathlib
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
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FixedPointFree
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

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

theorem endomorphismConjugation_eq_self_iff
    (g : LinearMap.GeneralLinearGroup K V) (S : Module.End K V) :
    endomorphismConjugation g S = S ↔
      (g : Module.End K V) * S = S * (g : Module.End K V) := by
  let e := endomorphismConjugation g
  have he : e S = (g : Module.End K V) * S * (g⁻¹ : LinearMap.GeneralLinearGroup K V) := rfl
  rw [he]
  constructor
  · intro h
    have h' := congrArg (fun R : Module.End K V => R * (g : Module.End K V)) h
    simpa only [mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, mul_one] using h'
  · intro h
    rw [h, mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, mul_one]

theorem rationalCommutant_eq_of_zpowers_eq
    (g h : LinearMap.GeneralLinearGroup K V)
    (hcyclic : Subgroup.zpowers g = Subgroup.zpowers h) :
    rationalCommutant (g : Module.End K V) = rationalCommutant (h : Module.End K V) := by
  have fixesPower (a : LinearMap.GeneralLinearGroup K V) (S : Module.End K V)
      (hS : endomorphismConjugation a S = S) (n : ℤ) :
      endomorphismConjugation (a ^ n) S = S := by
    let Stab : Subgroup (LinearMap.GeneralLinearGroup K V) :=
      (MulAction.stabilizer (Module.End K V ≃ₐ[K] Module.End K V) S).comap
        endomorphismConjugation
    exact Stab.zpow_mem hS n
  ext S
  rw [mem_rationalCommutant_iff, mem_rationalCommutant_iff,
    ← endomorphismConjugation_eq_self_iff, ← endomorphismConjugation_eq_self_iff]
  constructor
  · intro hS
    have hh : h ∈ Subgroup.zpowers g := hcyclic.symm ▸ Subgroup.mem_zpowers h
    obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp hh
    rw [← hn]
    exact fixesPower g S hS n
  · intro hS
    have hg : g ∈ Subgroup.zpowers h := hcyclic ▸ Subgroup.mem_zpowers g
    obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp hg
    rw [← hn]
    exact fixesPower h S hS n

theorem normalizer_preserves_rationalCommutant
    (g : LinearMap.GeneralLinearGroup K V)
    (n : Subgroup.normalizer (Subgroup.zpowers g : Set (LinearMap.GeneralLinearGroup K V)))
    (S : Module.End K V) (hS : S ∈ rationalCommutant (g : Module.End K V)) :
    endomorphismConjugation n.val S ∈ rationalCommutant (g : Module.End K V) := by
  let c : LinearMap.GeneralLinearGroup K V := (MulAut.conj n.val) g
  have hcyclic : Subgroup.zpowers c = Subgroup.zpowers g := by
    have h := Subgroup.mem_normalizer_iff_map_conj_eq.mp n.property
    rw [MonoidHom.map_zpowers] at h
    exact h
  rw [← rationalCommutant_eq_of_zpowers_eq c g hcyclic, mem_rationalCommutant_iff]
  have hcomm := (mem_rationalCommutant_iff (g : Module.End K V) S).mp hS
  have h := congrArg (endomorphismConjugation n.val) hcomm
  have hc : endomorphismConjugation n.val (g : Module.End K V) =
      (c : Module.End K V) := rfl
  simpa only [map_mul, hc] using h

end CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator
