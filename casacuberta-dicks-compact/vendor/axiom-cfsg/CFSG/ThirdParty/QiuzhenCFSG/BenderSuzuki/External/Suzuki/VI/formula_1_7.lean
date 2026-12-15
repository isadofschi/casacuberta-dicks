/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/External/Suzuki/VI/formula_1_7.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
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
# Suzuki VI.(1.7)

The row and column orthogonality relations for a complete family of
irreducible complex characters.
-/

noncomputable section

open scoped BigOperators

namespace CFSG.BenderSuzuki
namespace External
namespace Suzuki
namespace VI

universe u v

/-- Suzuki, *Group Theory II*, Chapter 6, formula (1.7). -/
public theorem suzuki_ch6_formula_1_7
    {G : Type u} [Group G] [Finite G]
    {ι : Type v} [Fintype ι] [DecidableEq ι]
    (chi : ι → Theory.Character.ConjClassFunction G)
    (hchi : Theory.Character.IsCompleteIrreducibleCharacterFamily chi) :
    (∀ i j : ι,
      Theory.Character.classFunctionInner (chi i) (chi j) =
        if i = j then 1 else 0) ∧
      ∀ x y : G,
        (ConjClasses.mk x = ConjClasses.mk y →
          ∑ i : ι, chi i (ConjClasses.mk x) * chi i (ConjClasses.mk y⁻¹) =
            (Nat.card {z : G // z * x = x * z} : ℂ)) ∧
        (ConjClasses.mk x ≠ ConjClasses.mk y →
          ∑ i : ι, chi i (ConjClasses.mk x) * chi i (ConjClasses.mk y⁻¹) = 0) := by
  classical
  constructor
  · exact fun i j => Section1.representation_completeFamily_orthonormal hchi i j
  · rcases Theory.Character.second_orthogonality (G := G) with
      ⟨kappa, hkappa, psi, hpsi, horth⟩
    let : Fintype kappa := hkappa
    let f : ι → kappa := fun i =>
      Classical.choose (hpsi.2.1 (chi i) (hchi.1 i))
    have hf (i : ι) : psi (f i) = chi i :=
      Classical.choose_spec (hpsi.2.1 (chi i) (hchi.1 i))
    have hf_injective : Function.Injective f := by
      intro i j hij
      apply hchi.2.2
      rw [← hf i, ← hf j, hij]
    have hf_surjective : Function.Surjective f := by
      intro k
      obtain ⟨i, hi⟩ := hchi.2.1 (psi k) (hpsi.1 k)
      refine ⟨i, hpsi.2.2 ?_⟩
      rw [hf i, hi]
    let e : ι ≃ kappa := Equiv.ofBijective f ⟨hf_injective, hf_surjective⟩
    have he (i : ι) : psi (e i) = chi i := hf i
    have h_inv (i : ι) (y : G) :
        chi i (ConjClasses.mk y⁻¹) = star (chi i (ConjClasses.mk y)) := by
      rcases (hchi.1 i).1 with ⟨n, rho, hrho⟩
      rw [hrho]
      change rho.character y⁻¹ = star (rho.character y)
      exact Theory.Representation.representation_character_inv_eq_star_character rho y
    intro x y
    constructor
    · intro hxy
      calc
        (∑ i : ι, chi i (ConjClasses.mk x) * chi i (ConjClasses.mk y⁻¹)) =
            ∑ i : ι, chi i (ConjClasses.mk x) *
              star (chi i (ConjClasses.mk y)) := by
                apply Finset.sum_congr rfl
                intro i _
                rw [h_inv]
        _ = ∑ i : ι, psi (e i) (ConjClasses.mk x) *
              star (psi (e i) (ConjClasses.mk y)) := by
                apply Finset.sum_congr rfl
                intro i _
                rw [he]
        _ = ∑ k : kappa, psi k (ConjClasses.mk x) *
              star (psi k (ConjClasses.mk y)) :=
                Equiv.sum_comp e (fun k : kappa =>
                  psi k (ConjClasses.mk x) * star (psi k (ConjClasses.mk y)))
        _ = (Nat.card {z : G // z * x = x * z} : ℂ) := (horth x y).1 hxy
    · intro hxy
      calc
        (∑ i : ι, chi i (ConjClasses.mk x) * chi i (ConjClasses.mk y⁻¹)) =
            ∑ i : ι, chi i (ConjClasses.mk x) *
              star (chi i (ConjClasses.mk y)) := by
                apply Finset.sum_congr rfl
                intro i _
                rw [h_inv]
        _ = ∑ i : ι, psi (e i) (ConjClasses.mk x) *
              star (psi (e i) (ConjClasses.mk y)) := by
                apply Finset.sum_congr rfl
                intro i _
                rw [he]
        _ = ∑ k : kappa, psi k (ConjClasses.mk x) *
              star (psi k (ConjClasses.mk y)) :=
                Equiv.sum_comp e (fun k : kappa =>
                  psi k (ConjClasses.mk x) * star (psi k (ConjClasses.mk y)))
        _ = 0 := (horth x y).2 hxy

end VI
end Suzuki
end External
end CFSG.BenderSuzuki
