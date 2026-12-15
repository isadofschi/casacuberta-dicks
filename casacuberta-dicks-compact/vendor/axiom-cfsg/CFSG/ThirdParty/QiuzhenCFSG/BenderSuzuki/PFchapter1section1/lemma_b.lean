/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFchapter1section1/lemma_b.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.lemma_a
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

namespace CFSG.BenderSuzuki
namespace PFchapter1section1

open PFAppendixIII

/-!
# Peterfalvi, Part II, Chapter I, Section 1, Lemma (b)
-/

private theorem lemmaB_rightConjugateElem_mul
    {M : Type*} [Group M] (x y t : M) :
    rightConjugateElem (x * y) t =
      rightConjugateElem x t * rightConjugateElem y t := by
  simp [rightConjugateElem, mul_assoc]

private theorem lemmaB_rightConjugateElem_inv
    {M : Type*} [Group M] (x t : M) :
    rightConjugateElem x⁻¹ t = (rightConjugateElem x t)⁻¹ := by
  simp [rightConjugateElem, mul_assoc]

private theorem lemmaB_rightConjugateElem_eq_self_of_mem_centralizer
    {M : Type*} [Group M] {t y : M} (ht : IsInvolution t)
    (hy : y ∈ Subgroup.centralizer ({t} : Set M)) :
    rightConjugateElem y t = y := by
  change ∀ x ∈ ({t} : Set M), x * y = y * x at hy
  have hcomm : t * y = y * t := hy t (by simp)
  have htt : t * t = 1 := by
    simpa [pow_two] using ht.sq_eq_one
  calc
    rightConjugateElem y t = t * y * t := by
      rw [rightConjugateElem, ht.inv_eq_self]
    _ = y * (t * t) := by rw [hcomm, mul_assoc]
    _ = y := by simp [htt]

private theorem lemmaB_rightConjugateElem_conj_anti_fixed
    {M : Type*} [Group M] {t y z : M}
    (ht : IsInvolution t)
    (hy : y ∈ Subgroup.centralizer ({t} : Set M))
    (hz : rightConjugateElem z t = z⁻¹) :
    rightConjugateElem (y * z * y⁻¹) t = (y * z * y⁻¹)⁻¹ := by
  have hyfix : rightConjugateElem y t = y :=
    lemmaB_rightConjugateElem_eq_self_of_mem_centralizer ht hy
  calc
    rightConjugateElem (y * z * y⁻¹) t =
        rightConjugateElem (y * z) t * rightConjugateElem y⁻¹ t := by
      rw [lemmaB_rightConjugateElem_mul]
    _ = (rightConjugateElem y t * rightConjugateElem z t) *
        (rightConjugateElem y t)⁻¹ := by
      rw [lemmaB_rightConjugateElem_mul, lemmaB_rightConjugateElem_inv]
    _ = (y * z * y⁻¹)⁻¹ := by
      rw [hyfix, hz]
      group

public theorem lemma_b
    {M : Type*} [Group M] [Finite M]
    (t : M) (X : Subgroup M)
    (ht : IsInvolution t)
    (hXodd : Odd (Nat.card X))
    (hXnorm : t ∈ Subgroup.normalizer (X : Set M)) :
    let Zsub : Subgroup X :=
      Subgroup.closure {x : X | rightConjugateElem (x : M) t = (x : M)⁻¹}
    Zsub.Normal := by
  classical
  let Y : Subgroup M := X ⊓ Subgroup.centralizer ({t} : Set M)
  let Z : Set M := {x : M | x ∈ X ∧ rightConjugateElem x t = x⁻¹}
  let Zset : Set X := {x : X | rightConjugateElem (x : M) t = (x : M)⁻¹}
  let Zsub : Subgroup X := Subgroup.closure Zset
  change Zsub.Normal
  obtain ⟨hleft, _hright, _hcard⟩ := lemma_a t X ht hXodd hXnorm
  have hY_conj :
      ∀ y : X, (y : M) ∈ Subgroup.centralizer ({t} : Set M) →
        ∀ n : X, n ∈ Zsub → y * n * y⁻¹ ∈ Zsub := by
    intro y hy n hn
    induction hn using Subgroup.closure_induction with
    | mem z hz =>
        apply Subgroup.subset_closure
        change rightConjugateElem ((y * z * y⁻¹ : X) : M) t =
          ((y * z * y⁻¹ : X) : M)⁻¹
        exact lemmaB_rightConjugateElem_conj_anti_fixed ht hy hz
    | one =>
        simp
    | mul a b _ha _hb ha_conj hb_conj =>
        have hmul : (y * a * y⁻¹) * (y * b * y⁻¹) ∈ Zsub :=
          Zsub.mul_mem ha_conj hb_conj
        simpa [mul_assoc] using hmul
    | inv a _ha ha_conj =>
        have hinv : (y * a * y⁻¹)⁻¹ ∈ Zsub := Zsub.inv_mem ha_conj
        simpa [mul_assoc] using hinv
  refine ⟨fun n hn g => ?_⟩
  obtain ⟨p, _hp, hp⟩ := hleft.surjOn (show (g : M) ∈ (X : Set M) from g.property)
  let y : X := ⟨(p.1 : M), p.1.property.1⟩
  let z : X := ⟨(p.2 : M), p.2.property.1⟩
  have hyC : (y : M) ∈ Subgroup.centralizer ({t} : Set M) := p.1.property.2
  have hzZ : z ∈ Zset := by
    change rightConjugateElem (z : M) t = (z : M)⁻¹
    exact p.2.property.2
  have hzSub : z ∈ Zsub := Subgroup.subset_closure hzZ
  have hg_eq : g = y * z := by
    apply Subtype.ext
    exact hp.symm
  have hinner : z * n * z⁻¹ ∈ Zsub :=
    Zsub.mul_mem (Zsub.mul_mem hzSub hn) (Zsub.inv_mem hzSub)
  have hconj : y * (z * n * z⁻¹) * y⁻¹ ∈ Zsub :=
    hY_conj y hyC (z * n * z⁻¹) hinner
  simpa [hg_eq, mul_assoc] using hconj

end PFchapter1section1
end CFSG.BenderSuzuki
