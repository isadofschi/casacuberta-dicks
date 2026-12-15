/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/BigCellNormal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellCore
public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellPoints
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.SimpleRootSubgroups
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Universal.RootData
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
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
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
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
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Localization.Away.Basic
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

public noncomputable section

namespace CFSG.TauCetiBridge.BigCell

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint

variable {τ : Tag}

theorem leadMinor_one {A : Type*} [CommRing A] {n : ℕ} (k : ℕ) :
    leadMinor (1 : Matrix (Fin n) (Fin n) A) k = 1 := by
  rw [leadMinor, Matrix.toBlock_one_self, Matrix.det_one]

theorem bigCellDet_one {A : Type*} [CommRing A] {n : ℕ} :
    bigCellDet (1 : Matrix (Fin n) (Fin n) A) = 1 :=
  Finset.prod_eq_one fun _ _ => leadMinor_one _

variable {L : Type} [Field L] [IsAlgClosed L]

theorem conj_mem_adjointGroup_of_oneParam
    (H : Subgroup (ModGL τ L))
    (hCH : adjointGroup τ L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0)
    {z : ModGL τ L} (hz : z ∈ H) (u : L → ModGL τ L) (hu0 : u 0 = 1)
    (hadd : ∀ c d, u (c + d) = u c * u d) (huC : ∀ c, u c ∈ adjointGroup τ L)
    (A : Matrix (Fin (nLab τ)) (Fin (nLab τ)) (Polynomial L))
    (hA : ∀ c, (Polynomial.evalRingHom c).mapMatrix A =
      natMat τ L (u c : Module.End L (RootModule τ L))) (c : L) :
    z * u c * z⁻¹ ∈ adjointGroup τ L := by
  classical
  set F : Polynomial L := bigCellDet (Polynomial.C.mapMatrix (natMat τ L (z : Module.End L
    (RootModule τ L))) * A * Polynomial.C.mapMatrix (natMat τ L ((z⁻¹ : ModGL τ L) :
      Module.End L (RootModule τ L)))) with hFdef
  have hC : ∀ d (N : Matrix (Fin (nLab τ)) (Fin (nLab τ)) L),
      (Polynomial.evalRingHom d).mapMatrix (Polynomial.C.mapMatrix N) = N := fun d N => by
    ext i j
    simp
  have hF : ∀ d, F.eval d = bigCellDet (natMat τ L ((z * u d * z⁻¹ : ModGL τ L) :
      Module.End L (RootModule τ L))) := by
    intro d
    rw [← Polynomial.coe_evalRingHom, hFdef, map_bigCellDet, map_mul, map_mul, hC, hC, hA d]
    simp only [Units.val_mul, map_mul]
  have hF0 : F ≠ 0 := by
    intro h
    have h0 := hF 0
    rw [h, Polynomial.eval_zero, hu0, mul_one, mul_inv_cancel, Units.val_one, map_one,
      bigCellDet_one] at h0
    exact zero_ne_one h0
  have hgood : ∀ d, F.eval d ≠ 0 → z * u d * z⁻¹ ∈ adjointGroup τ L := fun d hd =>
    mem_adjointGroup_of_isUnit_bigCellDet _
      (hH _ (H.mul_mem (H.mul_mem hz (hCH (huC d))) (H.inv_mem hz))) (by rwa [← hF])
  obtain ⟨c₁, hc₁⟩ := Infinite.exists_notMem_finset
    (F.roots.toFinset ∪ F.roots.toFinset.image fun r => c - r)
  have h1 : F.eval c₁ ≠ 0 := fun h => hc₁ (Finset.mem_union_left _
    (Multiset.mem_toFinset.2 ((Polynomial.mem_roots hF0).2 h)))
  have h2 : F.eval (c - c₁) ≠ 0 := fun h => hc₁ (Finset.mem_union_right _
    (Finset.mem_image.2 ⟨c - c₁, Multiset.mem_toFinset.2 ((Polynomial.mem_roots hF0).2 h),
      by ring⟩))
  have hc : u c = u c₁ * u (c - c₁) := by rw [← hadd, add_sub_cancel]
  have e : z * u c * z⁻¹ = (z * u c₁ * z⁻¹) * (z * u (c - c₁) * z⁻¹) := by
    rw [hc]
    group
  rw [e]
  exact mul_mem (hgood _ h1) (hgood _ h2)

theorem conj_mem_adjointGroup
    (H : Subgroup (ModGL τ L)) (hCH : adjointGroup τ L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0)
    {z : ModGL τ L} (hz : z ∈ H) {g : ModGL τ L} (hg : g ∈ adjointGroup τ L) :
    z * g * z⁻¹ ∈ adjointGroup τ L := by
  induction hg using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨i, c, hx | hy⟩ := hg
    · have hgx : g = xUnit τ L i c := Units.ext hx
      rw [hgx]
      refine conj_mem_adjointGroup_of_oneParam H hCH hH hz (xUnit τ L i) (xUnit_zero i)
        (xUnit_add i) (fun c => xUnit_mem_adjointGroup i c)
        (natMat τ (Polynomial L) (xOp τ (Polynomial L) i Polynomial.X)) (fun d => ?_) c
      rw [← natMat_of_baseChange (BaseChange.xOp (f := Polynomial.evalRingHom d) i Polynomial.X),
        Polynomial.coe_evalRingHom, Polynomial.eval_X]
      rfl
    · have hgy : g = yUnit τ L i c := Units.ext hy
      rw [hgy]
      refine conj_mem_adjointGroup_of_oneParam H hCH hH hz (yUnit τ L i) (yUnit_zero i)
        (yUnit_add i) (fun c => yUnit_mem_adjointGroup i c)
        (natMat τ (Polynomial L) (yOp τ (Polynomial L) i Polynomial.X)) (fun d => ?_) c
      rw [← natMat_of_baseChange (BaseChange.yOp (f := Polynomial.evalRingHom d) i Polynomial.X),
        Polynomial.coe_evalRingHom, Polynomial.eval_X]
      rfl
  | one => simp
  | mul g h _ _ hg hh =>
    have e : z * (g * h) * z⁻¹ = (z * g * z⁻¹) * (z * h * z⁻¹) := by group
    rw [e]
    exact mul_mem hg hh
  | inv g _ hg =>
    have e : z * g⁻¹ * z⁻¹ = (z * g * z⁻¹)⁻¹ := by group
    rw [e]
    exact inv_mem hg

theorem le_normalizer_adjointGroup
    (H : Subgroup (ModGL τ L)) (hCH : adjointGroup τ L ≤ H)
    (hH : ∀ h ∈ H, ∀ P, VanishesOnRat τ P →
      evalMat (natMat τ L (h : Module.End L (RootModule τ L))) P = 0) :
    H ≤ Subgroup.normalizer (adjointGroup τ L : Set (ModGL τ L)) := by
  intro z hz
  rw [Subgroup.mem_normalizer_iff]
  intro g
  refine ⟨conj_mem_adjointGroup H hCH hH hz, fun hg => ?_⟩
  have := conj_mem_adjointGroup H hCH hH (H.inv_mem hz) hg
  rwa [inv_inv, show z⁻¹ * (z * g * z⁻¹) * z = g by group] at this

end CFSG.TauCetiBridge.BigCell
