/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection4/theorem_4_12_b.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.proposition_1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.theorem_4_12_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GeneratorRank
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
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

/-! # Theorem 4.12(b) from BG Section 4 -/

section Main

open scoped FixedPoints

public theorem CFSG.theorem_4_12_b {R A : Type*} [Group R] [Finite R] [Group A] [Finite A]
    {p : ℕ} [Fact p.Prime] (hpodd : p ≠ 2) [Fact (IsPGroup p R)]
    [MulDistribMulAction A R] (hcop : Nat.Coprime p (Nat.card A))
    (hmeta : IsMetacyclic R) :
    commutatorAction (A := A) (G := R) ⊔ fixedPointSubgroup A R = ⊤ ∧
      Disjoint (commutatorAction (A := A) (G := R)) (fixedPointSubgroup A R) := by
  have hRsolv : Group.IsSolvable R := by
    let : Group.IsNilpotent R := (Fact.out : IsPGroup p R).isNilpotent
    infer_instance
  have hcop' : Nat.Coprime (Nat.card A) (Nat.card R) := by
    obtain ⟨n, hn⟩ := (Fact.out : IsPGroup p R).exists_card_eq
    rw [hn]
    exact hcop.symm.pow_right n
  have hsup :
      fixedPointSubgroup A R ⊔ commutatorAction (A := A) (G := R) = ⊤ :=
    proposition_1_6_a (G := R) (A := A) hRsolv hcop'
  let H : Subgroup R := commutatorAction (A := A) (G := R)
  let : IsInvariant A R H := by
    simpa [H] using commutatorAction_isInvariant (G := R) (A := A)
  let : MulDistribMulAction A H := inferInstance
  have hHp : IsPGroup p H := (Fact.out : IsPGroup p R).to_subgroup H
  have hHsolv : Group.IsSolvable H := by
    let : Group.IsNilpotent H := hHp.isNilpotent
    infer_instance
  have hcopH : Nat.Coprime (Nat.card A) (Nat.card H) := by
    obtain ⟨n, hn⟩ := hHp.exists_card_eq
    rw [hn]
    exact hcop.symm.pow_right n
  have hcommH : IsMulCommutative H := by
    simpa [H] using theorem_4_12_a (R := R) (A := A) (p := p) hpodd hcop hmeta
  have hcomplH :
      IsCompl (fixedPointSubgroup A H) (commutatorAction (A := A) (G := H)) :=
    proposition_1_6_d (G := H) (A := A) hHsolv hcopH hcommH
  have hcomm₂_eq : commutatorAction₂ (A := A) (G := R) = H := by
    simpa [H] using proposition_1_6_b (G := R) (A := A) hRsolv hcop'
  have hmapH :
      (commutatorAction (A := A) (G := H)).map H.subtype = H := by
    calc
      (commutatorAction (A := A) (G := H)).map H.subtype
          = commutatorAction₂ (A := A) (G := R) := by
            simpa [H] using commutatorAction_map_subtype_eq_commutatorAction₂ (G := R) (A := A)
      _ = H := hcomm₂_eq
  have hcommH_top : commutatorAction (A := A) (G := H) = ⊤ := by
    apply eq_top_iff.2
    intro x _hx
    have hxmap : (x : R) ∈ (commutatorAction (A := A) (G := H)).map H.subtype := by
      rw [hmapH]
      exact x.2
    rcases (Subgroup.mem_map).1 hxmap with ⟨y, hy, hyx⟩
    have hy_eq_x : y = x := H.subtype_injective hyx
    simpa [hy_eq_x] using hy
  have hfixedH_bot : fixedPointSubgroup A H = ⊥ := by
    apply eq_bot_iff.2
    intro x hx
    have hxinf : x ∈ fixedPointSubgroup A H ⊓ commutatorAction (A := A) (G := H) := by
      exact ⟨hx, by simp [hcommH_top]⟩
    have hinf_bot :
        fixedPointSubgroup A H ⊓ commutatorAction (A := A) (G := H) = ⊥ :=
      (disjoint_iff).1 hcomplH.disjoint
    simpa [hinf_bot] using hxinf
  have hdisj : Disjoint H (fixedPointSubgroup A R) := by
    apply (disjoint_iff).2
    apply eq_bot_iff.2
    intro x hx
    rcases hx with ⟨hxH, hxF⟩
    have hxHfix : (⟨x, hxH⟩ : H) ∈ fixedPointSubgroup A H := by
      rw [FixedPoints.mem_subgroup]
      intro a
      ext
      have hxF' : ∀ a : A, a • x = x := by
        simpa [fixedPointSubgroup] using hxF
      exact hxF' a
    have hxHbot : (⟨x, hxH⟩ : H) ∈ (⊥ : Subgroup H) := by
      simpa [hfixedH_bot] using hxHfix
    have hxone : x = 1 := by
      have hxoneH : (⟨x, hxH⟩ : H) = 1 := by
        simpa using hxHbot
      exact congrArg H.subtype hxoneH
    simp [hxone]
  constructor
  · simpa [H, sup_comm] using hsup
  · simpa [H] using hdisj
