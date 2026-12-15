/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/SignKernelWitnessDataE7.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.SignCharacterCertificates
public import CFSG.LieType.Chevalley.SignCharacterMasks
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SignKernelWitnessCert
public import CFSG.LieType.Chevalley.SignStabilizerDataE7
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Certificates.Certificate113
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley

@[expose] def e7WitCert0 : WitCert where
  mask := [false, false, false, false, false, false, false]
  rho := 0
  sigma := 0
  wits :=
    [⟨0, 1, 2, []⟩, ⟨1, 1, 3, []⟩, ⟨2, 1, 0, []⟩, ⟨3, 1, 1, []⟩, ⟨4, 1, 3, []⟩, ⟨5, 1, 4, []⟩, ⟨6,
      1, 5, []⟩, ⟨7, 1, 2, []⟩, ⟨8, 1, 0, []⟩, ⟨9, 1, 3, []⟩, ⟨10, 1, 1, []⟩, ⟨11, 1, 0, []⟩, ⟨12,
      1, 0, []⟩, ⟨13, 1, 1, []⟩, ⟨14, 1, 1, []⟩, ⟨15, 1, 3, []⟩, ⟨16, 1, 3, []⟩, ⟨17, 1, 4, []⟩,
      ⟨18, 1, 4, []⟩, ⟨19, 1, 5, []⟩, ⟨20, 1, 0, []⟩, ⟨21, 1, 0, []⟩, ⟨22, 1, 1, []⟩, ⟨23, 1, 0,
      []⟩, ⟨24, 1, 1, []⟩, ⟨25, 1, 0, []⟩, ⟨26, 1, 0, []⟩, ⟨27, 1, 1, []⟩, ⟨28, 1, 1, []⟩, ⟨29, 1,
      3, []⟩, ⟨30, 1, 3, []⟩, ⟨31, 1, 4, []⟩, ⟨32, 1, 0, []⟩, ⟨33, 1, 0, []⟩, ⟨34, 1, 0, []⟩, ⟨35,
      1, 0, []⟩, ⟨36, 1, 1, []⟩, ⟨37, 1, 0, []⟩, ⟨38, 1, 1, []⟩, ⟨39, 1, 0, []⟩, ⟨40, 1, 0, []⟩,
      ⟨41, 1, 1, []⟩, ⟨42, 1, 1, []⟩, ⟨43, 1, 3, []⟩, ⟨44, 1, 0, []⟩, ⟨45, 1, 0, []⟩, ⟨46, 1, 0,
      []⟩, ⟨47, 1, 0, []⟩, ⟨48, 1, 0, []⟩, ⟨49, 1, 1, []⟩, ⟨50, 1, 0, []⟩, ⟨51, 1, 0, []⟩, ⟨52, 1,
      1, []⟩, ⟨53, 1, 0, []⟩, ⟨54, 1, 0, []⟩, ⟨55, 1, 1, []⟩, ⟨56, 1, 0, []⟩, ⟨57, 1, 0, []⟩, ⟨58,
      1, 0, []⟩, ⟨59, 1, 0, []⟩, ⟨60, 1, 0, []⟩, ⟨61, 1, 0, []⟩, ⟨62, 1, 0, []⟩, ⟨63, 1, 1, []⟩,
      ⟨64, 1, 0, []⟩, ⟨65, 1, 0, []⟩, ⟨66, 1, 0, []⟩, ⟨67, 1, 0, []⟩, ⟨68, 1, 0, []⟩, ⟨69, 1, 0,
      []⟩, ⟨70, 1, 2, []⟩, ⟨71, 1, 0, []⟩, ⟨72, 1, 0, []⟩, ⟨73, 1, 0, []⟩, ⟨74, 1, 0, []⟩, ⟨75, 1,
      0, []⟩, ⟨76, 1, 0, []⟩, ⟨77, 1, 2, []⟩, ⟨78, 1, 0, []⟩, ⟨79, 1, 0, []⟩, ⟨80, 1, 2, []⟩, ⟨81,
      1, 0, []⟩, ⟨82, 1, 0, []⟩, ⟨83, 1, 0, []⟩, ⟨84, 1, 0, []⟩, ⟨85, 1, 0, []⟩, ⟨86, 1, 2, []⟩,
      ⟨87, 1, 0, []⟩, ⟨88, 1, 0, []⟩, ⟨89, 1, 2, []⟩, ⟨90, 1, 2, []⟩, ⟨91, 1, 0, []⟩, ⟨92, 1, 0,
      []⟩, ⟨93, 1, 0, []⟩, ⟨94, 1, 2, []⟩, ⟨95, 1, 2, []⟩, ⟨96, 1, 0, []⟩, ⟨97, 1, 1, []⟩, ⟨98, 1,
      2, []⟩, ⟨99, 1, 0, []⟩, ⟨100, 1, 0, []⟩, ⟨101, 1, 1, []⟩, ⟨102, 1, 2, []⟩, ⟨103, 1, 0, []⟩,
      ⟨104, 1, 1, []⟩, ⟨105, 1, 1, []⟩, ⟨106, 1, 2, []⟩, ⟨107, 1, 1, []⟩, ⟨108, 1, 1, []⟩, ⟨109, 1,
      2, []⟩, ⟨110, 1, 1, []⟩, ⟨111, 1, 1, []⟩, ⟨112, 1, 1, []⟩, ⟨113, 1, 1, []⟩, ⟨114, 1, 1, []⟩,
      ⟨115, 1, 1, []⟩, ⟨116, 1, 1, []⟩, ⟨117, 1, 1, []⟩, ⟨118, 1, 1, []⟩, ⟨119, 1, 1, []⟩, ⟨120, 1,
      2, []⟩, ⟨121, 1, 2, []⟩, ⟨122, 1, 0, []⟩, ⟨123, 1, 0, []⟩, ⟨124, 1, 0, []⟩, ⟨125, 1, 0, []⟩]

theorem e7WitCert0_check : e7WitCert0.check e7Certificate = true := by
  decide +kernel

@[expose] def e7WitCert1 : WitCert where
  mask := [true, false, false, false, false, false, false]
  rho := 0
  sigma := 0
  wits :=
    [⟨1, 1, 3, []⟩, ⟨2, 1, 3, []⟩, ⟨3, 1, 1, []⟩, ⟨4, 1, 3, []⟩, ⟨5, 1, 4, []⟩, ⟨6, 1, 5, []⟩, ⟨9,
      1, 3, []⟩, ⟨10, 1, 1, []⟩, ⟨11, 1, 3, []⟩, ⟨12, 1, 1, []⟩, ⟨13, 1, 1, []⟩, ⟨14, 1, 1, []⟩,
      ⟨15, 1, 3, []⟩, ⟨16, 1, 3, []⟩, ⟨17, 1, 4, []⟩, ⟨18, 1, 4, []⟩, ⟨19, 1, 5, []⟩, ⟨22, 1, 1,
      []⟩, ⟨23, 1, 1, []⟩, ⟨24, 1, 1, []⟩, ⟨25, 1, 1, []⟩, ⟨26, 1, 1, []⟩, ⟨27, 1, 1, []⟩, ⟨28, 1,
      1, []⟩, ⟨29, 1, 3, []⟩, ⟨30, 1, 3, []⟩, ⟨31, 1, 4, []⟩, ⟨35, 1, 1, []⟩, ⟨36, 1, 1, []⟩, ⟨37,
      1, 1, []⟩, ⟨38, 1, 1, []⟩, ⟨39, 1, 1, []⟩, ⟨40, 1, 1, []⟩, ⟨41, 1, 1, []⟩, ⟨42, 1, 1, []⟩,
      ⟨43, 1, 3, []⟩, ⟨48, 1, 1, []⟩, ⟨49, 1, 1, []⟩, ⟨50, 1, 3, []⟩, ⟨51, 1, 1, []⟩, ⟨52, 1, 1,
      []⟩, ⟨53, 1, 1, []⟩, ⟨54, 1, 1, []⟩, ⟨55, 1, 1, []⟩, ⟨61, 1, 3, []⟩, ⟨62, 1, 1, []⟩, ⟨63, 1,
      1, []⟩, ⟨64, 1, 3, []⟩, ⟨65, 1, 1, []⟩, ⟨66, 1, 1, []⟩, ⟨73, 1, 3, []⟩, ⟨74, 1, 1, []⟩, ⟨75,
      1, 4, []⟩, ⟨76, 1, 3, []⟩, ⟨83, 1, 4, []⟩, ⟨84, 1, 3, []⟩, ⟨85, 1, 4, []⟩, ⟨92, 1, 4, []⟩,
      ⟨93, 1, 5, []⟩, ⟨100, 1, 5, []⟩, ⟨124, 0, 0, []⟩, ⟨125, 0, 0, []⟩]

theorem e7WitCert1_check : e7WitCert1.check e7Certificate = true := by
  decide +kernel

@[expose] def e7WitCert2 : WitCert where
  mask := [false, true, false, false, false, false, false]
  rho := 0
  sigma := 0
  wits :=
    [⟨0, 1, 2, []⟩, ⟨2, 1, 0, []⟩, ⟨3, 1, 2, []⟩, ⟨4, 1, 3, []⟩, ⟨5, 1, 4, []⟩, ⟨6, 1, 5, []⟩, ⟨7,
      1, 2, []⟩, ⟨8, 1, 0, []⟩, ⟨11, 1, 0, []⟩, ⟨12, 1, 0, []⟩, ⟨13, 1, 2, []⟩, ⟨14, 1, 2, []⟩, ⟨15,
      1, 3, []⟩, ⟨16, 1, 3, []⟩, ⟨17, 1, 4, []⟩, ⟨18, 1, 4, []⟩, ⟨19, 1, 5, []⟩, ⟨20, 1, 0, []⟩,
      ⟨21, 1, 0, []⟩, ⟨25, 1, 0, []⟩, ⟨26, 1, 0, []⟩, ⟨27, 1, 2, []⟩, ⟨28, 1, 2, []⟩, ⟨29, 1, 3,
      []⟩, ⟨30, 1, 3, []⟩, ⟨31, 1, 4, []⟩, ⟨32, 1, 0, []⟩, ⟨34, 1, 0, []⟩, ⟨39, 1, 0, []⟩, ⟨40, 1,
      0, []⟩, ⟨41, 1, 2, []⟩, ⟨42, 1, 2, []⟩, ⟨43, 1, 3, []⟩, ⟨45, 1, 0, []⟩, ⟨47, 1, 0, []⟩, ⟨53,
      1, 0, []⟩, ⟨54, 1, 0, []⟩, ⟨55, 1, 2, []⟩, ⟨57, 1, 0, []⟩, ⟨60, 1, 0, []⟩, ⟨66, 1, 0, []⟩,
      ⟨69, 1, 0, []⟩, ⟨104, 1, 6, []⟩, ⟨107, 1, 6, []⟩, ⟨110, 1, 5, []⟩, ⟨112, 1, 5, []⟩, ⟨114, 1,
      4, []⟩, ⟨116, 1, 4, []⟩, ⟨118, 1, 3, []⟩, ⟨119, 1, 3, []⟩, ⟨120, 1, 2, []⟩, ⟨121, 1, 2, []⟩,
      ⟨122, 1, 0, []⟩, ⟨123, 1, 0, []⟩, ⟨124, 1, 0, []⟩, ⟨125, 1, 0, []⟩]

theorem e7WitCert2_check : e7WitCert2.check e7Certificate = true := by
  decide +kernel

@[expose] def e7WitCert3 : WitCert where
  mask := [true, true, false, false, false, false, false]
  rho := 0
  sigma := 0
  wits :=
    [⟨2, 1, 3, []⟩, ⟨3, 1, 2, []⟩, ⟨4, 1, 3, []⟩, ⟨5, 1, 4, []⟩, ⟨6, 1, 5, []⟩, ⟨11, 1, 3, []⟩, ⟨12,
      1, 2, []⟩, ⟨13, 1, 2, []⟩, ⟨14, 1, 2, []⟩, ⟨15, 1, 3, []⟩, ⟨16, 1, 3, []⟩, ⟨17, 1, 4, []⟩,
      ⟨18, 1, 4, []⟩, ⟨19, 1, 5, []⟩, ⟨25, 1, 2, []⟩, ⟨26, 1, 2, []⟩, ⟨27, 1, 2, []⟩, ⟨28, 1, 2,
      []⟩, ⟨29, 1, 3, []⟩, ⟨30, 1, 3, []⟩, ⟨31, 1, 4, []⟩, ⟨33, 1, 4, []⟩, ⟨39, 1, 2, []⟩, ⟨40, 1,
      2, []⟩, ⟨41, 1, 2, []⟩, ⟨42, 1, 2, []⟩, ⟨43, 1, 3, []⟩, ⟨44, 1, 4, []⟩, ⟨46, 1, 3, []⟩, ⟨53,
      1, 2, []⟩, ⟨54, 1, 2, []⟩, ⟨55, 1, 2, []⟩, ⟨56, 1, 3, []⟩, ⟨58, 1, 2, []⟩, ⟨59, 1, 3, []⟩,
      ⟨66, 1, 2, []⟩, ⟨67, 1, 2, []⟩, ⟨68, 1, 3, []⟩, ⟨70, 1, 2, []⟩, ⟨71, 1, 2, []⟩, ⟨72, 1, 3,
      []⟩, ⟨77, 1, 2, []⟩, ⟨78, 1, 2, []⟩, ⟨79, 1, 3, []⟩, ⟨80, 1, 2, []⟩, ⟨81, 1, 2, []⟩, ⟨82, 1,
      2, []⟩, ⟨86, 1, 2, []⟩, ⟨87, 1, 2, []⟩, ⟨88, 1, 2, []⟩, ⟨89, 1, 2, []⟩, ⟨90, 1, 2, []⟩, ⟨91,
      1, 2, []⟩, ⟨94, 1, 2, []⟩, ⟨95, 1, 2, []⟩, ⟨96, 1, 2, []⟩, ⟨97, 1, 3, []⟩, ⟨98, 1, 2, []⟩,
      ⟨99, 1, 2, []⟩, ⟨101, 1, 3, []⟩, ⟨102, 1, 2, []⟩, ⟨103, 1, 2, []⟩, ⟨105, 1, 3, []⟩, ⟨106, 1,
      2, []⟩, ⟨108, 1, 3, []⟩, ⟨109, 1, 2, []⟩, ⟨111, 1, 3, []⟩, ⟨113, 1, 3, []⟩, ⟨115, 1, 4, []⟩,
      ⟨117, 1, 4, []⟩, ⟨124, 1, 33, []⟩, ⟨125, 1, 33, []⟩]

theorem e7WitCert3_check : e7WitCert3.check e7Certificate = true := by
  decide +kernel

theorem kernelRootWitness_E7
    : ∀ ρ < e7SignReps.length, ∀ α : Fin Tag.E7.rank → ℤ,
    α ∈ kernelRoots (maskChar (listMask (e7SignReps.getD ρ []))) →
      KernelRootWitness (maskChar (listMask (e7SignReps.getD ρ []))) α := by
  intro ρ hρ α hα
  have hlen : e7SignReps.length = 4 := rfl
  rw [hlen] at hρ
  interval_cases ρ
  · exact WitCert.kernelRootWitness_of_check e7Certificate_check e7WitCert0_check
      (fun h => absurd h (by decide)) (fun h => absurd h (by decide)) hα
  · exact WitCert.kernelRootWitness_of_check e7Certificate_check e7WitCert1_check
      (fun h => absurd h (by decide)) (fun h => absurd h (by decide)) hα
  · exact WitCert.kernelRootWitness_of_check e7Certificate_check e7WitCert2_check
      (fun h => absurd h (by decide)) (fun h => absurd h (by decide)) hα
  · exact WitCert.kernelRootWitness_of_check e7Certificate_check e7WitCert3_check
      (fun h => absurd h (by decide)) (fun h => absurd h (by decide)) hα

end CFSG.LieType.Chevalley
