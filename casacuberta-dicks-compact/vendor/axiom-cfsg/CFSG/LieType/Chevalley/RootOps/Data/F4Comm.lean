/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootOps/Data/F4Comm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Poly
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Chevalley.RootOps

@[expose] def f4Reps : List (ℕ × ℕ × List Factor) := [
  (0, 1, [(1, 1, 5, -1)]),
  (0, 2, []),
  (0, 5, []),
  (0, 8, [(1, 1, 16, 1), (1, 2, 21, 1)]),
  (0, 16, []),
  (0, 21, []),
  (2, 0, []),
  (2, 1, [(1, 1, 8, -1), (2, 1, 7, 1)]),
  (2, 3, [(1, 1, 10, -1)]),
  (2, 7, []),
  (2, 8, [(1, 1, 7, -2)]),
  (2, 10, [])]

@[expose] def f4Cover : List ℕ := [
  16, 4128, 4395056, 8272, 196720, 12416, 266400, 205008, 3408112, 16640, 274704, 20816, 3416416,
  278912, 4403600, 283104, 4407792, 4411952, 585155255407168, 880997133582960, 36572203455104,
  880997133591216, 585155255472832, 215069425665, 2175009, 1126240305, 215069433937, 2183281,
  2179201, 34877601, 52494545, 34885873, 2167041, 34881809, 52502865, 840171873, 34869633,
  4613115941265, 840180193, 1126248945, 3441395171889, 1126253121, 3441395180145, 142860292737,
  1126257329, 2285764874945, 24578, 28690, 32818, 94290, 36978, 41090, 45218, 102610, 288319889650,
  106754, 36864274, 36856146, 18022162786, 589398402, 36876690, 86741643746, 589410802,
  86741652018, 2281184592450, 38638368088690, 2281184604802, 618213854700210, 86741656258, 4415491,
  1126260755, 150931144739, 70410323, 4419699, 9433219203, 150931157155, 21197011, 4428019,
  150881927427, 9433231635, 338850131, 21205347, 150881939843, 4432275, 338858467, 21209587,
  9433211443, 338862659, 150931137139, 583983251554947, 2414897881779, 583983251567299]

end CFSG.LieType.Chevalley.RootOps
