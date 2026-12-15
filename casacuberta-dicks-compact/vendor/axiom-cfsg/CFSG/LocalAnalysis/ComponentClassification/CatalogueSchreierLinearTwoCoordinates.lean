/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierLinearTwoCoordinates.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2Triple
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2AffineCoordinates
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

public section

namespace CFSG.ComponentClassification.CatalogueSchreierLinearTwo

noncomputable section

open CFSG.GorensteinWalter

universe u

abbrev Omega (K : Type u) := Option K

@[expose] def coordinatePoint (K : Type u) [Field K] : Omega K → PSL2ProjectiveLine K
  | none => psl2ProjectiveInfinity K
  | some x => psl2AffinePoint K x

theorem coordinatePoint_bijective (K : Type u) [Field K] :
    Function.Bijective (coordinatePoint K) := by
  constructor
  · intro x y h
    cases x with
    | none =>
      cases y with
      | none => rfl
      | some y => exact ((psl2AffinePoint_ne_infinity y) h.symm).elim
    | some x =>
      cases y with
      | none => exact ((psl2AffinePoint_ne_infinity x) h).elim
      | some y => exact congrArg some (psl2AffinePoint_injective h)
  · intro x
    by_cases hx : x = psl2ProjectiveInfinity K
    · exact ⟨none, hx.symm⟩
    · obtain ⟨a, ha, _⟩ := existsUnique_psl2AffinePoint_eq x hx
      exact ⟨some a, ha⟩

@[expose] def coordinateEquiv (K : Type u) [Field K] : Omega K ≃ PSL2ProjectiveLine K :=
  Equiv.ofBijective (coordinatePoint K) (coordinatePoint_bijective K)

@[simp]
theorem coordinateEquiv_none (K : Type u) [Field K] :
    coordinateEquiv K none = psl2ProjectiveInfinity K := rfl

@[simp]
theorem coordinateEquiv_some (K : Type u) [Field K] (x : K) :
    coordinateEquiv K (some x) = psl2AffinePoint K x := rfl

@[expose] def translation (K : Type u) [Field K] (b : K) : Equiv.Perm (Omega K) :=
  Equiv.optionCongr {
    toFun := fun x => x + b
    invFun := fun x => x - b
    left_inv := by intro x; simp
    right_inv := by intro x; simp }

@[simp]
theorem translation_none (K : Type u) [Field K] (b : K) : translation K b none = none := rfl

@[simp]
theorem translation_some (K : Type u) [Field K] (b x : K) :
    translation K b (some x) = some (x + b) := rfl

@[expose] def inversion (K : Type u) [Field K] : Equiv.Perm (Omega K) := by
  classical
  let f : Omega K → Omega K
    | none => some 0
    | some x => if x = 0 then none else some (-x⁻¹)
  have hf : Function.Involutive f := by
    intro x
    cases x with
    | none => simp [f]
    | some x =>
      by_cases hx : x = 0
      · simp [f, hx]
      · simp [f, hx]
  exact ⟨f, f, hf, hf⟩

@[simp]
theorem inversion_none (K : Type u) [Field K] : inversion K none = some 0 := rfl

@[simp]
theorem inversion_zero (K : Type u) [Field K] : inversion K (some 0) = none := by
  classical
  simp [inversion]

theorem inversion_nonzero (K : Type u) [Field K] (x : K) (hx : x ≠ 0) :
    inversion K (some x) = some (-x⁻¹) := by
  classical
  simp [inversion, hx]

@[expose] def multiplier (K : Type u) [Field K] (s : Kˣ) : Equiv.Perm (Omega K) :=
  Equiv.optionCongr {
    toFun := fun x => (s : K) * x
    invFun := fun x => (s⁻¹ : Kˣ) * x
    left_inv := by intro x; simp
    right_inv := by intro x; simp }

@[simp]
theorem multiplier_none (K : Type u) [Field K] (s : Kˣ) : multiplier K s none = none := rfl

@[simp]
theorem multiplier_some (K : Type u) [Field K] (s : Kˣ) (x : K) :
    multiplier K s (some x) = some ((s : K) * x) := rfl

@[expose] def fieldExtension (K : Type u) [Field K] (sigma : K ≃+* K) :
    Equiv.Perm (Omega K) := Equiv.optionCongr sigma.toEquiv

@[simp]
theorem fieldExtension_none (K : Type u) [Field K] (sigma : K ≃+* K) :
    fieldExtension K sigma none = none := rfl

@[simp]
theorem fieldExtension_some (K : Type u) [Field K] (sigma : K ≃+* K) (x : K) :
    fieldExtension K sigma (some x) = some (sigma x) := rfl

@[expose] def coordinateU (K : Type u) [Field K] : Subgroup (Equiv.Perm (Omega K)) :=
  Subgroup.closure (Set.range (translation K))

@[expose] def coordinateG (K : Type u) [Field K] : Subgroup (Equiv.Perm (Omega K)) :=
  Subgroup.closure (Set.range (translation K) ∪ {inversion K})

@[expose] def coordinateD (K : Type u) [Field K] : Subgroup (Equiv.Perm (Omega K)) :=
  Subgroup.closure ((coordinateG K : Set (Equiv.Perm (Omega K))) ∪ Set.range (multiplier K))

@[expose] def coordinateE (K : Type u) [Field K] : Subgroup (Equiv.Perm (Omega K)) :=
  Subgroup.closure ((coordinateD K : Set (Equiv.Perm (Omega K))) ∪
    Set.range (fieldExtension K))

@[expose] def coordinatePSLAction (K : Type u) [Field K] :
    PSL2 K →* Equiv.Perm (Omega K) :=
  (coordinateEquiv K).symm.permCongrHom.toMonoidHom.comp
    (MulAction.toPermHom (PSL2 K) (PSL2ProjectiveLine K))

@[expose] def coordinatePGLAction (K : Type u) [Field K] :
    PGL2 K →* Equiv.Perm (Omega K) :=
  (coordinateEquiv K).symm.permCongrHom.toMonoidHom.comp
    (MulAction.toPermHom (PGL2 K) (PSL2ProjectiveLine K))

theorem coordinatePSLAction_point (K : Type u) [Field K] (g : PSL2 K) (x : Omega K) :
    coordinateEquiv K (coordinatePSLAction K g x) = g • coordinateEquiv K x := by
  exact (coordinateEquiv K).apply_symm_apply _

theorem coordinatePGLAction_point (K : Type u) [Field K] (g : PGL2 K) (x : Omega K) :
    coordinateEquiv K (coordinatePGLAction K g x) = g • coordinateEquiv K x := by
  exact (coordinateEquiv K).apply_symm_apply _

theorem coordinatePSLAction_injective (K : Type u) [Field K] :
    Function.Injective (coordinatePSLAction K) :=
  (coordinateEquiv K).symm.permCongrHom.injective.comp
    (MulAction.toPerm_injective (α := PSL2 K) (β := PSL2ProjectiveLine K))

theorem coordinatePGLAction_toPGL (K : Type u) [Field K] (g : PSL2 K) :
    coordinatePGLAction K (Matrix.ProjectiveSpecialLinearGroup.toPGL g) =
      coordinatePSLAction K g := by
  apply Equiv.ext
  intro x
  apply (coordinateEquiv K).injective
  rw [coordinatePGLAction_point, coordinatePSLAction_point, psl2ToPGL_smul]

end

end CFSG.ComponentClassification.CatalogueSchreierLinearTwo
