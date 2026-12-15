/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection2/PFsection2_5.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic

namespace CFSG
end CFSG
open CFSG

/-!
# Peterfalvi, Section 2, Definition (2.5)

This file formalizes the Dade transform value statement from Peterfalvi (2.5).
It uses the previously proved conjugacy-transport statement (2.4) to justify
that the chosen `A`-label is independent of the witness.
-/

noncomputable section

open scoped BigOperators

attribute [local instance] Fintype.ofFinite

namespace CFSG.Section2

universe u

private theorem conjugateIn_symm {G : Type u} [Group G] {a b : G}
    (h : conjugateIn a b) :
    conjugateIn b a := by
  rcases h with ⟨x, hx⟩
  refine ⟨x⁻¹, ?_⟩
  have hx' := congrArg (fun t : G => x⁻¹ * t * x) hx
  simpa [conjBy, mul_assoc] using hx'.symm

public theorem definition_2_5 {G : Type u} [Group G] [Finite G]
    (A : Set G) (L : Subgroup G) (H : G → Subgroup G)
    (h : Hypothesis2 A L H) (hAL : ∀ a ∈ A, a ∈ L)
    (α : Section1.ClassFunction L) :
    CFOn L A α →
      (∀ ⦃g a h' : G⦄, (ha : a ∈ A) → h' ∈ H a → conjugateIn g (a * h') →
          dadeTransform H hAL α g = α ⟨a, hAL a ha⟩) ∧
      ∀ g : G, g ∉ dadeSupport A H → dadeTransform H hAL α g = 0 := by
  intro hCFOn
  rcases hCFOn with ⟨hclass, hsupp⟩
  constructor
  · intro g a h' ha hh hconj
    let hex :
        ∃ a' ∈ A, ∃ h'' ∈ H a', conjugateIn g (a' * h'') :=
      ⟨a, ha, h', hh, hconj⟩
    let a0 : G := Classical.choose hex
    have ha0 : a0 ∈ A := (Classical.choose_spec hex).1
    rcases (Classical.choose_spec hex).2 with ⟨h0, hh0, hconj0⟩
    have hmeet :
        (conjugateSet (cosetProduct a (H a)) ∩
          conjugateSet (cosetProduct a0 (H a0))).Nonempty := by
      refine ⟨g, ?_, ?_⟩
      · refine ⟨a * h', ?_, (conjugateIn_symm hconj)⟩
        refine ⟨a, by simp, h', hh, rfl⟩
      · refine ⟨a0 * h0, ?_, (conjugateIn_symm hconj0)⟩
        refine ⟨a0, by simp, h0, hh0, rfl⟩
    have h24 := proposition_2_4 A L H
    have hLconj : conjugateInSubgroup L a a0 := h24.2.1 h ha ha0 hmeet
    rcases hLconj with ⟨x, hx⟩
    have hx' : conjBy x ⟨a, hAL a ha⟩ = ⟨a0, hAL a0 ha0⟩ := by
      ext
      exact hx
    have hαeq : α ⟨a0, hAL a0 ha0⟩ = α ⟨a, hAL a ha⟩ := by
      have htmp := hclass x ⟨a, hAL a ha⟩
      have hx_sub : x * ⟨a, hAL a ha⟩ * x⁻¹ = ⟨a0, hAL a0 ha0⟩ := by
        simpa [conjBy] using hx'
      simpa [hx_sub] using htmp
    have hvalue : dadeTransform H hAL α g = α ⟨a0, hAL a0 ha0⟩ := by
      simp [dadeTransform, hex, a0]
    simpa [hαeq] using hvalue
  · intro g hg
    have hnot : ¬ ∃ a ∈ A, ∃ h' ∈ H a, conjugateIn g (a * h') := by
      simpa [dadeSupport] using hg
    simp [dadeTransform, hnot]

end CFSG.Section2
