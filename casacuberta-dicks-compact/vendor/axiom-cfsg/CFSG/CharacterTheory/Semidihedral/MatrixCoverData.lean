/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/Semidihedral/MatrixCoverData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.Semidihedral.QuaternionAutomorphismLifting
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinates
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoGeneralLinear
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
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
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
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
public import Mathlib.Order.Lattice.Nat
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
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Semidihedral.MatrixCoverData

noncomputable section

open Matrix
open CFSG.ComponentClassification.CatalogueSchreierLinearTwo

universe u

variable (F : Type u) [Field F]

abbrev SL := SpecialLinearGroup (Fin 2) F

abbrev GL2 := GeneralLinearGroup (Fin 2) F

abbrev C2 := Multiplicative (ZMod 2)

@[expose] def exponent (e : C2) : ℕ := (Multiplicative.toAdd e).val

theorem exponent_lt_two (e : C2) : exponent e < 2 := ZMod.val_lt _

theorem exponent_mul (e d : C2) :
    exponent (e * d) = (exponent e + exponent d) % 2 := ZMod.val_add _ _

@[expose] def J (a : Fˣ) : GL2 F :=
  GeneralLinearGroup.mkOfDetNeZero !![0, -(a : F); 1, 0] (by
    simp [Matrix.det_fin_two])

theorem J_matrix (a : Fˣ) :
    (J F a : Matrix (Fin 2) (Fin 2) F) = !![0, -(a : F); 1, 0] := rfl

theorem J_det (a : Fˣ) : GeneralLinearGroup.det (J F a) = a := by
  apply Units.ext
  simp [J, Matrix.det_fin_two]

theorem J_square (a : Fˣ) :
    (J F a) ^ 2 = GeneralLinearGroup.scalar (Fin 2) (-a) := by
  apply Units.ext
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [J, pow_two, Matrix.mul_apply, Fin.sum_univ_two]

@[expose] def slConjugation : GL2 F →* MulAut (SL F) :=
  (MulAut.congr (SpecialLinearGroup.toGLKerEquiv (n := Fin 2) (R := F)).symm).toMonoidHom.comp (MulAut.conjNormal (H := GeneralLinearGroup.det.ker))

theorem slConjugation_toGL (g : GL2 F) (X : SL F) :
    SpecialLinearGroup.toGL (slConjugation F g X) =
      g * SpecialLinearGroup.toGL X * g⁻¹ := by
  let e := SpecialLinearGroup.toGLKerEquiv (n := Fin 2) (R := F)
  change ((e (slConjugation F g X) : GeneralLinearGroup.det.ker) : GL2 F) = _
  have he : e (slConjugation F g X) =
      MulAut.conjNormal g (e X) := by
    change e (e.symm (MulAut.conjNormal g (e X))) = _
    exact e.apply_symm_apply _
  rw [he, MulAut.conjNormal_apply]
  rfl

theorem slConjugation_matrix (g : GL2 F) (X : SL F) :
    (slConjugation F g X : Matrix (Fin 2) (Fin 2) F) =
      (g : Matrix (Fin 2) (Fin 2) F) * (X : Matrix (Fin 2) (Fin 2) F) *
        (g⁻¹ : GL2 F) :=
  congrArg Units.val (slConjugation_toGL F g X)

@[expose] def beta (a : Fˣ) : MulAut (SL F) := slConjugation F (J F a)

theorem beta_square (a : Fˣ) : (beta F a) ^ 2 = 1 := by
  apply MulEquiv.ext
  intro X
  apply SpecialLinearGroup.toGL_injective
  change SpecialLinearGroup.toGL (slConjugation F (J F a)
    (slConjugation F (J F a) X)) = SpecialLinearGroup.toGL X
  rw [slConjugation_toGL, slConjugation_toGL]
  calc
    J F a * (J F a * SpecialLinearGroup.toGL X * (J F a)⁻¹) * (J F a)⁻¹ =
        (J F a) ^ 2 * SpecialLinearGroup.toGL X * ((J F a) ^ 2)⁻¹ := by simp only [pow_two]; group
    _ = SpecialLinearGroup.toGL X := by
      rw [J_square, GeneralLinearGroup.scalar_commute]
      group

theorem field_map_J (sigma : F ≃+* F) (a : Fˣ) :
    GeneralLinearGroup.map sigma.toRingHom (J F a) =
      J F (Units.map sigma.toMonoidHom a) := by
  apply GeneralLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [GeneralLinearGroup.map_apply, J]

theorem toGL_field_map (sigma : F ≃+* F) (X : SL F) :
    SpecialLinearGroup.toGL (SpecialLinearGroup.map sigma.toRingHom X) =
      GeneralLinearGroup.map sigma.toRingHom (SpecialLinearGroup.toGL X) :=
  Units.ext rfl

theorem field_map_conjugation (sigma : F ≃+* F) (g : GL2 F) (X : SL F) :
    SpecialLinearGroup.map sigma.toRingHom (slConjugation F g X) =
      slConjugation F (GeneralLinearGroup.map sigma.toRingHom g)
        (SpecialLinearGroup.map sigma.toRingHom X) := by
  apply SpecialLinearGroup.toGL_injective
  rw [toGL_field_map, slConjugation_toGL, map_mul, map_mul, map_inv,
    slConjugation_toGL, toGL_field_map]

theorem field_map_beta (sigma : F ≃+* F) (a : Fˣ) (X : SL F) :
    SpecialLinearGroup.map sigma.toRingHom (beta F a X) =
      beta F (Units.map sigma.toMonoidHom a) (SpecialLinearGroup.map sigma.toRingHom X) := by
  rw [beta, field_map_conjugation, field_map_J]
  rfl

theorem field_map_beta_of_fix (sigma : F ≃+* F) (a : Fˣ)
    (ha : sigma (a : F) = a) (X : SL F) :
    SpecialLinearGroup.map sigma.toRingHom (beta F a X) =
      beta F a (SpecialLinearGroup.map sigma.toRingHom X) := by
  have h : Units.map sigma.toMonoidHom a = a := Units.ext ha
  rw [field_map_beta, h]

@[expose] def action (a : Fˣ) : C2 →* MulAut (SL F) :=
  QuaternionAutomorphismLifting.coordinatePowerHom 2 (beta F a) (beta_square F a)

theorem action_zero (a : Fˣ) :
    action F a (Multiplicative.ofAdd (0 : ZMod 2)) = 1 := map_one _

theorem action_one (a : Fˣ) :
    action F a (Multiplicative.ofAdd (1 : ZMod 2)) = beta F a := by
  simpa only [action, pow_one, Nat.cast_one] using
    QuaternionAutomorphismLifting.coordinatePowerHom_natCast 2
      (beta F a) (beta_square F a) 1

theorem action_toGL (a : Fˣ) (e : C2) (X : SL F) :
    SpecialLinearGroup.toGL (action F a e X) =
      (J F a) ^ exponent e * SpecialLinearGroup.toGL X *
        ((J F a) ^ exponent e)⁻¹ := by
  change SpecialLinearGroup.toGL (((slConjugation F (J F a)) ^ exponent e) X) = _
  rw [← map_pow]
  exact slConjugation_toGL F _ X

abbrev M (a : Fˣ) := SemidirectProduct (SL F) C2 (action F a)

theorem multiplication (a : Fˣ) (X Y : SL F) (e d : C2) :
    (⟨X, e⟩ : M F a) * ⟨Y, d⟩ = ⟨X * action F a e Y, e * d⟩ := rfl

theorem multiplication_matrix (a : Fˣ) (x y : M F a) :
    ((x * y).left : Matrix (Fin 2) (Fin 2) F) =
      (x.left : Matrix (Fin 2) (Fin 2) F) *
        ((J F a) ^ exponent x.right : GL2 F) *
        (y.left : Matrix (Fin 2) (Fin 2) F) *
        (((J F a) ^ exponent x.right)⁻¹ : GL2 F) := by
  have h : (action F a x.right y.left : Matrix (Fin 2) (Fin 2) F) =
      ((J F a) ^ exponent x.right : GL2 F) *
        (y.left : Matrix (Fin 2) (Fin 2) F) *
        (((J F a) ^ exponent x.right)⁻¹ : GL2 F) :=
    congrArg Units.val (action_toGL F a x.right y.left)
  change (x.left : Matrix (Fin 2) (Fin 2) F) * (action F a x.right y.left :
    Matrix (Fin 2) (Fin 2) F) = _
  rw [h]
  simp only [Matrix.mul_assoc]

@[expose] def inclusion (a : Fˣ) : SL F →* M F a := SemidirectProduct.inl

theorem inclusion_injective (a : Fˣ) : Function.Injective (inclusion F a) :=
  SemidirectProduct.inl_injective

theorem inclusion_pair (a : Fˣ) (X : SL F) :
    inclusion F a X = ⟨X, Multiplicative.ofAdd (0 : ZMod 2)⟩ := rfl

@[expose] def u (a : Fˣ) : M F a :=
  SemidirectProduct.inr (Multiplicative.ofAdd (1 : ZMod 2))

theorem u_pair (a : Fˣ) :
    u F a = ⟨1, Multiplicative.ofAdd (1 : ZMod 2)⟩ := rfl

theorem u_square (a : Fˣ) : (u F a) ^ 2 = 1 := by
  change (SemidirectProduct.inr (Multiplicative.ofAdd (1 : ZMod 2)) : M F a) ^ 2 = 1
  rw [← map_pow]
  have h : (Multiplicative.ofAdd (1 : ZMod 2) : C2) ^ 2 = 1 := by decide
  rw [h, map_one]

@[expose] def glProjective : GL2 F →* coordinateD F where
  toFun g := ⟨coordinatePGLAction F (Matrix.ProjGenLinGroup.mk g), by
    rw [← coordinatePGLAction_range_eq_D]
    exact ⟨_, rfl⟩⟩
  map_one' := Subtype.ext (by simp)
  map_mul' g h := Subtype.ext (by simp)

theorem glProjective_coe (g : GL2 F) :
    (glProjective F g : Equiv.Perm (Omega F)) =
      coordinatePGLAction F (Matrix.ProjGenLinGroup.mk g) := rfl

theorem glProjective_scalar (c : Fˣ) :
    glProjective F (GeneralLinearGroup.scalar (Fin 2) c) = 1 := by
  apply Subtype.ext
  simp [glProjective]

@[expose] def slProjective : SL F →* coordinateD F :=
  (glProjective F).comp SpecialLinearGroup.toGL

@[expose] def jProjective (a : Fˣ) : coordinateD F := glProjective F (J F a)

theorem jProjective_square (a : Fˣ) : (jProjective F a) ^ 2 = 1 := by
  rw [jProjective, ← map_pow, J_square, glProjective_scalar]

@[expose] def c2Projective (a : Fˣ) : C2 →* coordinateD F :=
  QuaternionAutomorphismLifting.coordinatePowerHom 2 (jProjective F a)
    (jProjective_square F a)

theorem projective_action (a : Fˣ) (e : C2) (X : SL F) :
    slProjective F (action F a e X) =
      c2Projective F a e * slProjective F X * (c2Projective F a e)⁻¹ := by
  change glProjective F (SpecialLinearGroup.toGL (action F a e X)) = _
  rw [action_toGL, map_mul, map_mul, map_inv, map_pow]
  rfl

@[expose] def pi (a : Fˣ) : M F a →* coordinateD F :=
  SemidirectProduct.lift (slProjective F) (c2Projective F a) (by
    intro e
    apply MonoidHom.ext
    intro X
    exact projective_action F a e X)

theorem pi_formula (a : Fˣ) (x : M F a) :
    pi F a x = glProjective F
      (SpecialLinearGroup.toGL x.left * (J F a) ^ exponent x.right) := by
  change slProjective F x.left * c2Projective F a x.right = _
  rw [map_mul, map_pow]
  rfl

theorem pi_coordinate (a : Fˣ) (x : M F a) :
    (pi F a x : Equiv.Perm (Omega F)) = coordinatePGLAction F
      (Matrix.ProjGenLinGroup.mk
        (SpecialLinearGroup.toGL x.left * (J F a) ^ exponent x.right)) := by
  rw [pi_formula, glProjective_coe]

theorem pi_inclusion (a : Fˣ) (X : SL F) :
    pi F a (inclusion F a X) = slProjective F X :=
  SemidirectProduct.lift_inl _ _ _ _

theorem pi_u (a : Fˣ) : pi F a (u F a) = jProjective F a := by
  change (SemidirectProduct.lift _ _ _) (SemidirectProduct.inr _) = _
  rw [SemidirectProduct.lift_inr]
  simpa only [c2Projective, pow_one, Nat.cast_one] using
    QuaternionAutomorphismLifting.coordinatePowerHom_natCast 2
      (jProjective F a) (jProjective_square F a) 1

theorem nonsquare_involution_linear_two_cover_data (a : Fˣ) :
    (J F a : Matrix (Fin 2) (Fin 2) F) = !![0, -(a : F); 1, 0] ∧
    GeneralLinearGroup.det (J F a) = a ∧
    (J F a) ^ 2 = GeneralLinearGroup.scalar (Fin 2) (-a) ∧
    (∀ X : SL F, (beta F a X : Matrix (Fin 2) (Fin 2) F) =
      (J F a : Matrix (Fin 2) (Fin 2) F) * (X : Matrix (Fin 2) (Fin 2) F) *
        ((J F a)⁻¹ : GL2 F)) ∧
    (beta F a) ^ 2 = 1 ∧
    (∀ x y : M F a, (x * y).right = x.right * y.right ∧
      ((x * y).left : Matrix (Fin 2) (Fin 2) F) =
        (x.left : Matrix (Fin 2) (Fin 2) F) *
          ((J F a) ^ exponent x.right : GL2 F) *
          (y.left : Matrix (Fin 2) (Fin 2) F) *
          (((J F a) ^ exponent x.right)⁻¹ : GL2 F)) ∧
    Function.Injective (inclusion F a) ∧
    (∀ X : SL F, inclusion F a X = ⟨X, Multiplicative.ofAdd (0 : ZMod 2)⟩) ∧
    u F a = ⟨1, Multiplicative.ofAdd (1 : ZMod 2)⟩ ∧
    (∀ x : M F a, (pi F a x : Equiv.Perm (Omega F)) = coordinatePGLAction F
      (Matrix.ProjGenLinGroup.mk
        (SpecialLinearGroup.toGL x.left * (J F a) ^ exponent x.right))) := by
  exact ⟨J_matrix F a, J_det F a, J_square F a,
    slConjugation_matrix F (J F a), beta_square F a,
    fun x y => ⟨rfl, multiplication_matrix F a x y⟩,
    inclusion_injective F a, inclusion_pair F a, u_pair F a, pi_coordinate F a⟩

end

end CFSG.Semidihedral.MatrixCoverData
