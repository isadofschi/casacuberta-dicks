/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderGlauberman/Section4/ClassSumOddParity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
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
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal

namespace CFSG
end CFSG
open CFSG

/-!
# Bender--Glauberman: Section 4 — odd class-sum parity

For an irreducible representation `rho`, the class-sum scalar
`classSumScalar` equals `|C| * rho.character g / rho.character 1`.  When
both the degree and the conjugacy-class size are odd, this scalar is
congruent modulo two to `rho.character g`.
-/

noncomputable section

namespace CFSG.BenderGlauberman

open Theory.Character

-- Local instances matching `Theory.Character`'s subgroup-sum convention; see
-- `BenderGlauberman/ClassFunction.lean`.
attribute [local instance] Fintype.ofFinite
attribute [local instance] Classical.propDecidable

/-- If the degree of an irreducible representation and the size of a
conjugacy class are odd, then the corresponding class-sum scalar is
congruent modulo two to the character value. -/
public theorem classSumScalar_congruent_character_of_odd_degree_and_class
    {G V : Type*} [Group G] [Finite G]
    [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (rho : Representation ℂ G V) [Representation.IsIrreducible rho] (g : G)
    (hdegree : Odd (Module.finrank ℂ V))
    (hclass : Odd (Nat.card (ConjClasses.mk g).carrier)) :
    CongruentModTwo
      (Theory.Character.classSumScalar (ρ := rho) (ConjClasses.mk g))
      (rho.character g) := by
  classical
  have hsc := classSumScalar_eq_card_mul_character_div (ρ := rho) (ConjClasses.mk g)
    (x := g) ((ConjClasses.mem_carrier_iff_mk_eq).2 rfl)
  have hdegne : (Module.finrank ℂ V : ℂ) ≠ 0 := by
    exact_mod_cast (ne_of_gt (Odd.pos hdegree))
  have hchar1 : rho.character 1 = (Module.finrank ℂ V : ℂ) := by
    simp [Representation.character]
  have hmain :
      classSumScalar (ρ := rho) (ConjClasses.mk g) * (Module.finrank ℂ V : ℂ) =
        (Nat.card (ConjClasses.mk g).carrier : ℂ) * rho.character g := by
    rw [hsc, hchar1]
    field_simp [hdegne]
  have hscInt : IsIntegral ℤ (classSumScalar (ρ := rho) (ConjClasses.mk g)) :=
    classSumScalar_isIntegral (ρ := rho) (ConjClasses.mk g)
  have hcharInt : IsIntegral ℤ (rho.character g) :=
    representation_character_isIntegral rho g
  have hdegCong : CongruentModTwo
      ((Module.finrank ℂ V : ℂ) * classSumScalar (ρ := rho) (ConjClasses.mk g))
      (classSumScalar (ρ := rho) (ConjClasses.mk g)) :=
    CongruentModTwo.odd_mul_congr hdegree hscInt
  have hclassCong : CongruentModTwo
      ((Nat.card (ConjClasses.mk g).carrier : ℂ) * rho.character g)
      (rho.character g) :=
    CongruentModTwo.odd_mul_congr hclass hcharInt
  have heqCong : CongruentModTwo
      ((Module.finrank ℂ V : ℂ) * classSumScalar (ρ := rho) (ConjClasses.mk g))
      ((Nat.card (ConjClasses.mk g).carrier : ℂ) * rho.character g) := by
    apply CongruentModTwo.of_eq
    simpa [mul_comm] using hmain
  exact (CongruentModTwo.symm hdegCong).trans (heqCong.trans hclassCong)

end CFSG.BenderGlauberman
