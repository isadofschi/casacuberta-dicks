/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderGlauberman/Section4/NuHatOrbit.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionProduct
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassSumFormula
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.DihedralStructure
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Lemma19
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Coherence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma22
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Remark31
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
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
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import all CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Basic

namespace CFSG
end CFSG
open CFSG

/-!
# Bender--Glauberman: Section 4 — the `N_G(S)`-orbit on `Irr(B)`

The `N_G(S)`-conjugacy orbit of a character `β ∈ Irr(B)` and its small
orbit API.  This is shared by Lemma 4.2 (orbit size `1` or `3`) and
Theorem 4.3 (the non-fixed `ν̂` case), so it lives in its own infra module
below both.
-/

noncomputable section

open scoped BigOperators
open scoped commutatorElement
open scoped Pointwise

namespace CFSG.BenderGlauberman

open GorensteinWalter
open Theory.Character

-- Local instances matching `Theory.Character`'s subgroup-sum convention.
attribute [local instance] Fintype.ofFinite
attribute [local instance] Classical.propDecidable

universe u

section Section4

variable {G : Type u} [Group G] [Fintype G]
variable (c : Hyp11 G)

/-- The `N_G(S)`-orbit of a character of `B`. -/
@[expose]
public def nuHatOrbit (_h12 : Hyp12 c) (β : Irr (↥c.B)) : Finset (Irr (↥c.B)) :=
  Finset.univ.filter (fun β' : Irr (↥c.B) =>
    ∃ g : G, ∃ hg : g ∈ normalizerS c,
      conjIrrB c (B_conj_mem_of_normalizerS c hg) β = β')

/-- Pointwise value of a conjugated character of `B`. -/
public lemma conjIrrB_apply_local (c : Hyp11 G) {g : G}
    (hg : g ∈ normalizerS c) (β : Irr (↥c.B)) (b : ↥c.B) :
    (conjIrrB c (B_conj_mem_of_normalizerS c hg) β).1 b =
      β.1 ⟨g * (b : G) * g⁻¹, B_conj_mem_of_normalizerS c hg b⟩ :=
  rfl

/-- Conjugation by a product of normalizer elements composes. -/
public lemma conjIrrB_mul_local (c : Hyp11 G) {g h : G}
    (hg : g ∈ normalizerS c) (hh : h ∈ normalizerS c) (β : Irr (↥c.B)) :
    conjIrrB c (B_conj_mem_of_normalizerS c ((normalizerS c).mul_mem hg hh)) β =
      conjIrrB c (B_conj_mem_of_normalizerS c hh)
        (conjIrrB c (B_conj_mem_of_normalizerS c hg) β) := by
  apply Subtype.ext
  funext b
  dsimp [conjIrrB]
  simp
  group

/-- Conjugation by `g⁻¹` undoes conjugation by `g`. -/
public lemma conjIrrB_inv_local (c : Hyp11 G) {g : G}
    (hg : g ∈ normalizerS c) (β : Irr (↥c.B)) :
    conjIrrB c (B_conj_mem_of_normalizerS c ((normalizerS c).inv_mem hg))
        (conjIrrB c (B_conj_mem_of_normalizerS c hg) β) = β := by
  apply Subtype.ext
  funext b
  dsimp [conjIrrB]
  simp
  group

/-- Conjugation by `1` is the identity. -/
public lemma conjIrrB_one_local (c : Hyp11 G) (β : Irr (↥c.B)) :
    conjIrrB c (B_conj_mem_of_normalizerS c (normalizerS c).one_mem) β = β := by
  apply Subtype.ext
  funext b
  dsimp [conjIrrB]
  simp

/-- Orbits of `N_G(S)`-conjugate characters agree. -/
public lemma nuHatOrbit_eq_of_mem (c : Hyp11 G) (h12 : Hyp12 c)
    {β γ : Irr (↥c.B)}
    (hβγ : β ∈ nuHatOrbit c h12 γ) :
    nuHatOrbit c h12 β = nuHatOrbit c h12 γ := by
  classical
  rw [nuHatOrbit] at hβγ
  rcases (Finset.mem_filter.mp hβγ).2 with ⟨g, hg, hEq⟩
  ext δ
  constructor
  · intro hδ
    rw [nuHatOrbit] at hδ
    rcases (Finset.mem_filter.mp hδ).2 with ⟨k, hk, hEq'⟩
    rw [nuHatOrbit]
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ δ, ?_⟩
    refine ⟨g * k, (normalizerS c).mul_mem hg hk, ?_⟩
    calc
      conjIrrB c (B_conj_mem_of_normalizerS c ((normalizerS c).mul_mem hg hk)) γ
          = conjIrrB c (B_conj_mem_of_normalizerS c hk)
              (conjIrrB c (B_conj_mem_of_normalizerS c hg) γ) :=
              conjIrrB_mul_local c hg hk γ
      _ = conjIrrB c (B_conj_mem_of_normalizerS c hk) β := by
            rw [hEq]
      _ = δ := hEq'
  · intro hδ
    rw [nuHatOrbit] at hδ
    rcases (Finset.mem_filter.mp hδ).2 with ⟨k, hk, hEq'⟩
    rw [nuHatOrbit]
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ δ, ?_⟩
    refine ⟨g⁻¹ * k, (normalizerS c).mul_mem ((normalizerS c).inv_mem hg) hk, ?_⟩
    have hγ : conjIrrB c (B_conj_mem_of_normalizerS c ((normalizerS c).inv_mem hg)) β = γ := by
      rw [← hEq]
      exact conjIrrB_inv_local c hg γ
    calc
      conjIrrB c (B_conj_mem_of_normalizerS c
          ((normalizerS c).mul_mem ((normalizerS c).inv_mem hg) hk)) β
          = conjIrrB c (B_conj_mem_of_normalizerS c hk)
              (conjIrrB c (B_conj_mem_of_normalizerS c ((normalizerS c).inv_mem hg)) β) :=
              conjIrrB_mul_local c ((normalizerS c).inv_mem hg) hk β
      _ = conjIrrB c (B_conj_mem_of_normalizerS c hk) γ := by
            rw [hγ]
      _ = δ := hEq'

/-- A character lies in its own `N_G(S)`-orbit. -/
public lemma nuHatOrbit_self_mem (c : Hyp11 G) (h12 : Hyp12 c)
    (β : Irr (↥c.B)) :
    β ∈ nuHatOrbit c h12 β := by
  rw [nuHatOrbit]
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ β, 1, (normalizerS c).one_mem,
    conjIrrB_one_local c β⟩

end Section4

end CFSG.BenderGlauberman

end
