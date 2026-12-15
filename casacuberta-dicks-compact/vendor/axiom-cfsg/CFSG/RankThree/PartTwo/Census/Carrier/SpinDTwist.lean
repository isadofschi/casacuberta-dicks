/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartTwo/Census/Carrier/SpinDTwist.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: TauCeti module moves `TypeB.SerreRelations` → `TypeB.Serre.Relations`, `CFSG.TypeD` → `CFSG.TypeD.Basic`.

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.ClassicalGroups.Orthogonal.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinBFrame
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinBPoints
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDFrame
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinDPoints
public import CFSG.RankThree.PartTwo.Census.Carrier.SpinFrame
public import CFSG.RankThree.PartTwo.Census.Spin.Basic
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierB
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierBTheta
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierD
public import CFSG.RankThree.PartTwo.Census.Spin.CarrierDTheta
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.Serre.Relations
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.SpinCarrier.Generation
public import TauCeti.Algebra.Lie.Orthogonal.TypeB.SpinCarrier.IntegralMatrix
public import TauCeti.Algebra.Lie.Orthogonal.TypeD.SpinCarrier.Generation
public import TauCeti.Algebra.Lie.Orthogonal.TypeD.SpinCarrier.IntegralMatrix
public import TauCeti.Algebra.Lie.Presentation.Serre
public import TauCeti.Algebra.Lie.Sl2.SquareZero
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.DerivedCentralQuotient
public import TauCeti.GroupTheory.FixedSubgroup
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.CliffordAlgebra.CentralSimple.Basic
public import TauCeti.LinearAlgebra.CliffordAlgebra.Grading
public import TauCeti.LinearAlgebra.CliffordAlgebra.PBW
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Basic
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Kernel
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.QuadraticForm.CartanDieudonne.Basic
public import TauCeti.LinearAlgebra.QuadraticForm.OrthogonalGroup.Basic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.TensorProduct.Separation
public import TauCeti.RepresentationTheory.Spin.Polarization.Basic
public import TauCeti.RepresentationTheory.Spin.Structure

public section

namespace CFSG.RankThree.PartTwo.Census.Carrier.SpinFrame.Frame

variable {ι : Type} [Fintype ι] [DecidableEq ι] {bm : Matrix ι ι ℤ} {qd : ι → ℤ}
  {N : Type} [Fintype N] [DecidableEq N] (F : Frame bm qd N)

theorem gamA_map {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (a : ι) :
    (F.gamA A a).map f = F.gamA B a := by
  ext r c
  simp [gamA]

theorem rho_map {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (g : GL N A) :
    F.rho B (Matrix.GeneralLinearGroup.map f g) = (F.rho A g).map f := by
  ext b a
  have e : ((Matrix.GeneralLinearGroup.map f g : GL N B) : Matrix N N B) * F.gamA B a *
      (↑(Matrix.GeneralLinearGroup.map f g)⁻¹ : Matrix N N B) =
      ((g : Matrix N N A) * F.gamA A a * (↑g⁻¹ : Matrix N N A)).map f := by
    have hc : ∀ h : GL N A, ((Matrix.GeneralLinearGroup.map f h : GL N B) : Matrix N N B) =
        (h : Matrix N N A).map f := fun h => rfl
    rw [← Matrix.GeneralLinearGroup.map_inv, hc, hc, ← F.gamA_map f, ← Matrix.map_mul,
      ← Matrix.map_mul]
  simp only [rho, coord, e, Matrix.map_apply]

theorem rho_conj {A : Type*} [CommRing A] (P : GL N A) (τ : Equiv.Perm ι)
    (hτ : ∀ a, τ (τ a) = a)
    (hP : ∀ a, (P : Matrix N N A) * F.gamA A a * (↑P⁻¹ : Matrix N N A) = -F.gamA A (τ a))
    {g : GL N A} (hg : g ∈ F.normGroup A) (b a : ι) :
    F.rho A (P * g * P⁻¹) b a = F.rho A g (τ b) (τ a) := by
  have hPP : (↑P⁻¹ : Matrix N N A) * (P : Matrix N N A) = 1 := by
    rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  have hP' : (↑P⁻¹ : Matrix N N A) * F.gamA A a * (P : Matrix N N A) = -F.gamA A (τ a) := by
    have h := hP (τ a)
    rw [hτ] at h
    calc (↑P⁻¹ : Matrix N N A) * F.gamA A a * (P : Matrix N N A)
        = (↑P⁻¹ : Matrix N N A) * (-((P : Matrix N N A) * F.gamA A (τ a) *
            (↑P⁻¹ : Matrix N N A))) * (P : Matrix N N A) := by rw [h, neg_neg]
      _ = -(((↑P⁻¹ : Matrix N N A) * (P : Matrix N N A)) * F.gamA A (τ a) *
            ((↑P⁻¹ : Matrix N N A) * (P : Matrix N N A))) := by noncomm_ring
      _ = -F.gamA A (τ a) := by rw [hPP, one_mul, mul_one]
  have e : ((P * g * P⁻¹ : GL N A) : Matrix N N A) * F.gamA A a *
      (↑(P * g * P⁻¹)⁻¹ : Matrix N N A) =
      -((P : Matrix N N A) * ((g : Matrix N N A) * F.gamA A (τ a) * (↑g⁻¹ : Matrix N N A)) *
        (↑P⁻¹ : Matrix N N A)) := by
    have e1 : ((P * g * P⁻¹ : GL N A) : Matrix N N A) * F.gamA A a *
        (↑(P * g * P⁻¹)⁻¹ : Matrix N N A) =
        (P : Matrix N N A) * (g : Matrix N N A) * ((↑P⁻¹ : Matrix N N A) * F.gamA A a *
          (P : Matrix N N A)) * (↑g⁻¹ : Matrix N N A) * (↑P⁻¹ : Matrix N N A) := by
      simp only [_root_.mul_inv_rev, inv_inv, Units.val_mul]
      noncomm_ring
    rw [e1, hP']
    noncomm_ring
  have hsum : (P : Matrix N N A) * (∑ c, F.rho A g c (τ a) • F.gamA A c) *
      (↑P⁻¹ : Matrix N N A) = ∑ c, F.rho A g c (τ a) • -F.gamA A (τ c) := by
    rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [mul_smul_comm, smul_mul_assoc, hP]
  show F.coord A b _ = F.rho A g (τ b) (τ a)
  rw [e, conj_gamA hg, hsum]
  simp only [coord, Matrix.neg_apply, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
  rw [Finset.sum_eq_single (τ b)]
  · have h1 := F.coord_gamA A b b
    rw [ite_eq_left rfl] at h1
    rw [hτ, show F.gamA A b (F.pos b).1 (F.pos b).2 = 1 from h1]
    ring
  · intro c _ hc
    have h1 := F.coord_gamA A b (τ c)
    have hbc : b ≠ τ c := fun h => hc (by rw [h, hτ])
    rw [ite_eq_right hbc] at h1
    rw [show F.gamA A (τ c) (F.pos b).1 (F.pos b).2 = 0 from h1]
    ring
  · simp

end CFSG.RankThree.PartTwo.Census.Carrier.SpinFrame.Frame

namespace CFSG.RankThree.PartTwo.Census.Carrier.SpinD

open TauCeti TauCeti.TypeDSpinCarrier SpinFrame
open CFSG.RankThree.PartTwo.Census.Spin.CarrierD (Cl IsIntOp crD anD)

variable (n : ℕ) (hn : 4 ≤ n)

abbrev lastD : Fin n := ⟨n - 1, by omega⟩

abbrev tauD : Equiv.Perm (DI n) :=
  Equiv.swap (.inl (lastD n hn)) (.inr (lastD n hn))

@[expose] noncomputable def graphIntMatrix : Matrix (Fin (dimension n)) (Fin (dimension n)) ℤ :=
  fun i j => if i = graphBasisPerm n (by omega) j then graphBasisScale n (by omega) j else 0

theorem isIntOp_graphIntMatrix :
    IsIntOp n (crD n (lastD n hn) - anD n (lastD n hn)) (graphIntMatrix n hn) := by
  intro s
  have h := graphOperator_latticeBasis n (by omega) s
  rw [graphOperator, TauCeti.SpinPolarizationData.typeDGraphOperator_apply,
    TauCeti.SpinPolarizationData.typeDGraphVector_def, map_sub] at h
  rw [h, AddSubgroup.coe_zsmul, Finset.sum_eq_single (graphBasisPerm n (by omega) s)]
  · rw [graphIntMatrix, ite_eq_left rfl]
  · intro r _ hr
    rw [graphIntMatrix, ite_eq_right hr, zero_smul]
  · simp

theorem graphAutMatrix_eq (A : Type) [CommRing A] :
    ((graphAutMatrix n hn A : Matrix.GeneralLinearGroup (Fin (dimension n)) A) :
        Matrix (Fin (dimension n)) (Fin (dimension n)) A) =
      (frame n).gamA A (.inl (lastD n hn)) - (frame n).gamA A (.inr (lastD n hn)) := by
  have heq : graphIntMatrix n hn = gamD n (.inl (lastD n hn)) - gamD n (.inr (lastD n hn)) :=
    (isIntOp_graphIntMatrix n hn).eq ((isIntOp_gen n (.inl (lastD n hn))).sub
      (isIntOp_gen n (.inr (lastD n hn))))
  ext i j
  rw [coe_graphAutMatrix_apply, Matrix.sub_apply, Frame.gamA, Frame.gamA, frame_gam,
    RingHom.mapMatrix_apply, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.map_apply,
    ← map_sub, ← Matrix.sub_apply, ← heq, graphIntMatrix]
  split_ifs <;> simp

theorem sub_mul_mul_sub_eq {R : Type*} [Ring R] {X Y : R} (hX : X * X = 0) (hY : Y * Y = 0)
    (hXY : X * Y + Y * X = 1) :
    (X - Y) * X * (X - Y) = Y ∧ (X - Y) * Y * (X - Y) = X ∧
      ∀ Z, X * Z = -(Z * X) → Y * Z = -(Z * Y) → (X - Y) * Z * (X - Y) = Z := by
  refine ⟨?_, ?_, fun Z hXZ hYZ => ?_⟩
  · calc (X - Y) * X * (X - Y)
        = X * X * X - X * X * Y - Y * (X * X) + Y * (X * Y + Y * X) - Y * Y * X := by
          noncomm_ring
      _ = Y := by rw [hX, hXY, hY]; noncomm_ring
  · calc (X - Y) * Y * (X - Y)
        = X * (X * Y + Y * X) - X * X * Y - X * (Y * Y) - Y * Y * X + Y * (Y * Y) := by
          noncomm_ring
      _ = X := by rw [hX, hXY, hY]; noncomm_ring
  · calc (X - Y) * Z * (X - Y)
        = X * Z * X - X * Z * Y - Y * Z * X + Y * Z * Y := by noncomm_ring
      _ = -(Z * (X * X)) + Z * (X * Y + Y * X) - Z * (Y * Y) := by
          rw [hXZ, hYZ]
          noncomm_ring
      _ = Z := by rw [hX, hXY, hY]; noncomm_ring

theorem graphAutMatrix_inv (A : Type) [CommRing A] :
    (graphAutMatrix n hn A)⁻¹ = -graphAutMatrix n hn A :=
  inv_eq_of_mul_eq_one_right (by rw [mul_neg, graphAutMatrix_mul_self, neg_neg])

theorem graphAutMatrix_conj (A : Type) [CommRing A] (a : DI n) :
    ((graphAutMatrix n hn A : Matrix.GeneralLinearGroup (Fin (dimension n)) A) :
        Matrix (Fin (dimension n)) (Fin (dimension n)) A) * (frame n).gamA A a *
      (↑(graphAutMatrix n hn A)⁻¹ : Matrix (Fin (dimension n)) (Fin (dimension n)) A) =
      -(frame n).gamA A (tauD n hn a) := by
  rw [graphAutMatrix_inv, Units.val_neg, graphAutMatrix_eq, mul_neg]
  congr 1
  set X := (frame n).gamA A (.inl (lastD n hn))
  set Y := (frame n).gamA A (.inr (lastD n hn))
  have hX : X * X = 0 := by
    rw [Frame.gamA_sq, qdD_apply, Int.cast_zero, map_zero]
  have hY : Y * Y = 0 := by
    rw [Frame.gamA_sq, qdD_apply, Int.cast_zero, map_zero]
  have hXY : X * Y + Y * X = 1 := by
    rw [Frame.gamA_anticomm, bmD_inl_inr, ite_eq_left rfl, Int.cast_one, map_one]
  obtain ⟨h1, h2, h3⟩ := sub_mul_mul_sub_eq hX hY hXY
  by_cases hax : a = .inl (lastD n hn)
  · rw [hax, Equiv.swap_apply_left]
    exact h1
  · by_cases hay : a = .inr (lastD n hn)
    · rw [hay, Equiv.swap_apply_right]
      exact h2
    · rw [Equiv.swap_apply_of_ne_of_ne hax hay]
      have hanti : ∀ {x : DI n}, bmD n x a = 0 → (frame n).gamA A x * (frame n).gamA A a =
          -((frame n).gamA A a * (frame n).gamA A x) := fun {x} hxa => by
        have h := (frame n).gamA_anticomm A x a
        rw [hxa, Int.cast_zero, map_zero] at h
        exact eq_neg_of_add_eq_zero_left h
      have hxa : bmD n (.inl (lastD n hn)) a = 0 := by
        rcases a with j | j
        · rfl
        · rw [bmD_inl_inr, ite_eq_right]
          rintro rfl
          exact hay rfl
      have hya : bmD n (.inr (lastD n hn)) a = 0 := by
        rcases a with j | j
        · rw [bmD_inr_inl, ite_eq_right]
          rintro rfl
          exact hax rfl
        · rfl
      exact h3 _ (hanti hxa) (hanti hya)

variable {n}

theorem orthPoints_graphAutPoints {K : Type} [Field K] (g : points n hn K) :
    ((orthPoints n hn K (graphAutPoints n hn K g) : GL (DI n) K) : Matrix (DI n) (DI n) K) =
      ((orthPoints n hn K g : GL (DI n) K) : Matrix (DI n) (DI n) K).submatrix (tauD n hn)
        (tauD n hn) := by
  ext b a
  rw [coe_orthPoints, coe_orthPoints, Matrix.submatrix_apply, coe_graphAutPoints]
  exact (frame n).rho_conj (graphAutMatrix n hn K) (tauD n hn)
    (fun a => Equiv.swap_apply_self _ _ a) (graphAutMatrix_conj n hn K)
    (points_le_normGroup n hn K g.2) b a

theorem orthPoints_frobenius {K : Type} [Field K] (p k : ℕ) [ExpChar K p] (g : points n hn K) :
    ((orthPoints n hn K (frobenius n hn p k K g) : GL (DI n) K) : Matrix (DI n) (DI n) K) =
      ((orthPoints n hn K g : GL (DI n) K) : Matrix (DI n) (DI n) K).map
        (iterateFrobenius K p k) := by
  rw [coe_orthPoints, coe_orthPoints, coe_frobenius, Frame.rho_map]

end CFSG.RankThree.PartTwo.Census.Carrier.SpinD
