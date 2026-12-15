/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section1ScalarProductCompatibility.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.GroupTheory.Index
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit

namespace CFSG
end CFSG
open CFSG

/-!
# Compatibility of the two scalar-product APIs

The Peterfalvi `Section1` API and the shared character API use the same
finite sum, but may synthesize different `Fintype` enumerations from a
`Finite` instance.  This theorem makes their extensional equality explicit.
-/

namespace CFSG.GorensteinWalter

open Theory.Character

universe u

/-- The Peterfalvi and shared character scalar products agree, independently
of the `Fintype` enumeration used by either definition. -/
public theorem section1_scalarProduct_eq_theory
    {G : Type u} [Finite G] [Fintype G]
    (phi psi : ClassFunction G) :
    Section1.scalarProduct G phi psi = scalarProduct G phi psi := by
  classical
  unfold Section1.scalarProduct Theory.Character.scalarProduct
  congr 1
  apply Finset.sum_congr
  · ext g
    simp
  · intro g _hg
    rfl

end CFSG.GorensteinWalter
