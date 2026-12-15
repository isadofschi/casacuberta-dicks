/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Universal/Catalog.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.UnitaryForm
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Presentation
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Exceptional.Fields
public import CFSG.LieType.Steinberg.Exceptional.Universal
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Universal.IrreducibleQuadratic
public import CFSG.LieType.Universal.RootData
public import CFSG.LieType.Universal.SpecialLinearExtras
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.Spin.Datum
public import CFSG.LieType.Universal.Spin.Forms
public import CFSG.LieType.Universal.Spin.Twisted.Datum
public import CFSG.LieType.Universal.SymplecticExtras
public import CFSG.LieType.Universal.Unitary.Basic
public import CFSG.LieType.Universal.Unitary.Extras
public import CFSG.LieType.Universal.Unitary.Roots
public import CFSG.LieType.Universal.Unitary.Roots.Generation
public import CFSG.LieType.Universal.Unitary.Roots.Levels
public import CFSG.LieType.Universal.Unitary.Roots.Monomial
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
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
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.CliffordAlgebra.PBW
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Kernel
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.RepresentationTheory.Spin.Structure

public section

namespace CFSG.LieType.Universal

open CFSG.Assembly.LowTwoRank CFSG.LieType.Steinberg.Exceptional

structure LieUniversal : Type 1 where
  K : Type
  [instGroup : Group K]
  D : UniversalRootDatum K

attribute [instance] LieUniversal.instGroup

@[expose] def bnRank : StatedLieTag → ℕ → ℕ
  | .PSL, n => n - 1
  | .PSU, n => n / 2
  | .PSp, n => n
  | .POmegaOdd, n => n
  | .POmegaPlus, n => n
  | .POmegaMinus, n => n - 1
  | .F4, _ => 4
  | .twistedE6, _ => 4
  | .E6, _ => 6
  | .E7, _ => 7
  | .E8, _ => 8
  | .G2, _ => 2
  | .trialityD4, _ => 2
  | .twistedF4, _ => 2
  | .Tits, _ => 2
  | .twistedB2, _ => 1
  | .twistedG2, _ => 1

@[expose] noncomputable def trivialUniversal : LieUniversal :=
  ⟨Matrix.SpecialLinearGroup (Fin 1) (ZMod 2), SpecialLinear.rootDatum 0 (ZMod 2)⟩

theorem card_galoisField_two_mul (p f : ℕ) [Fact p.Prime] (hf : 1 ≤ f) :
    Nat.card (GaloisField p (2 * f)) = (p ^ f) ^ 2 := by
  rw [GaloisField.card p (2 * f) (by omega), ← pow_mul, mul_comm]

@[expose] noncomputable def minusCoeffs (p f : ℕ) [Fact p.Prime] :
    GaloisField p f × GaloisField p f :=
  ((exists_irreducible_quadratic (GaloisField p f)).choose,
    (exists_irreducible_quadratic (GaloisField p f)).choose_spec.choose)

theorem minusCoeffs_irr (p f : ℕ) [Fact p.Prime] :
    ∀ s : GaloisField p f, s ^ 2 + (minusCoeffs p f).1 * s + (minusCoeffs p f).2 ≠ 0 :=
  (exists_irreducible_quadratic (GaloisField p f)).choose_spec.choose_spec

@[expose] noncomputable def lieUniversal (t : StatedLieTag) (n p f : ℕ) (hp : p.Prime) :
    LieUniversal :=
  haveI : Fact p.Prime := ⟨hp⟩
  match t, n with
  | .PSL, m + 1 =>
    ⟨Matrix.SpecialLinearGroup (Fin (m + 1)) (GaloisField p f),
      SpecialLinear.rootDatum m (GaloisField p f)⟩
  | .PSU, n =>
    if hf : 1 ≤ f then ⟨Unitary.SU (CFSG.LieType.BorelTits.unitaryInvolution (GaloisField p (2 * f)) p f) n,
      Unitary.rootDatum (card_galoisField_two_mul p f hf) n⟩ else trivialUniversal
  | .PSp, n => ⟨StatedSp n (GaloisField p f), Symplectic.rootDatum n (GaloisField p f)⟩
  | .POmegaOdd, n => ⟨spinGroup (Spin.quadOdd n (GaloisField p f)),
      Spin.oddDatum n (GaloisField p f)⟩
  | .POmegaMinus, n =>
    ⟨spinGroup (Spin.quadMinus n (GaloisField p f) (minusCoeffs p f).1 (minusCoeffs p f).2),
      Spin.Twisted.minusDatum n (minusCoeffs_irr p f)⟩
  | .POmegaPlus, n =>
    if hn : 3 ≤ n then ⟨spinGroup (Spin.quadPlus n (GaloisField p f)),
      Spin.plusDatum n (GaloisField p f) hn⟩ else trivialUniversal
  | .F4, _ => ⟨↥(CFSG.Blueprint.Chevalley.adjointGroup .F4 (GaloisField p f)),
      CFSG.LieType.Steinberg.Adjoint.f4Datum (GaloisField p f)⟩
  | .E8, _ => ⟨↥(CFSG.Blueprint.Chevalley.adjointGroup .E8 (GaloisField p f)),
      CFSG.LieType.Steinberg.Adjoint.e8Datum (GaloisField p f)⟩
  | .E6, _ => ⟨e6UniversalGroup p f, e6UniversalDatum p f⟩
  | .E7, _ => ⟨e7UniversalGroup p f, e7UniversalDatum p f⟩
  | .twistedE6, _ => ⟨twistedE6Group p f, twistedE6Datum p f⟩
  | _, _ => trivialUniversal

end CFSG.LieType.Universal
