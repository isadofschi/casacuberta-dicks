/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeAdKer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellPeel
public import CFSG.Adapters.TauCetiExceptional.MinusculeAd
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdCarrier
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjSigns
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjoint
public import CFSG.Adapters.TauCetiExceptional.MinusculeLie
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Mirror
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.Twist
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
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
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.TauCetiBridge.Minuscule

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule MinData

variable {τ : Tag} {D : MinData τ} (hV : D.Valid)

section Field

variable (K : Type*) [Field K]

include hV in
theorem commute_rootOp_of_simple
    {g : Module.End K (Fin D.d →₀ K)}
    (hE : ∀ i, Commute g (D.rootOp K (Pi.single i 1)))
    (hF : ∀ i, Commute g (D.rootOp K (-Pi.single i 1))) {γ : Fin τ.rank → ℤ} (hγ : IsRoot τ γ) :
    Commute g (D.rootOp K γ) := by
  have hx : ∀ (γ : Fin τ.rank → ℤ) (c : K), Commute g (D.rootOp K γ) →
      Commute g (hV.endo K (hV.xm K γ c)) := fun γ c h => by
    rw [hV.endo_xm]
    exact (Commute.one_right g).add_right (h.smul_right c)
  have hn : ∀ i, Commute g (D.nOp K i) := fun i => by
    rw [← hV.endo_nm K i, Valid.nm, Valid.nt, hV.endo_mul, hV.endo_mul]
    exact ((hx _ _ (hE i)).mul_right (hx _ _ (hF i))).mul_right (hx _ _ (hE i))
  have hn' : ∀ i, Commute g (D.nInv K i) := fun i => by
    rw [← hV.endo_nm_inv K i]
    have := hn i
    rw [← hV.endo_nm K i] at this
    exact this.units_inv_right
  induction hγ with
  | basis j => exact hE j
  | @reflect i v hv ih =>
    obtain ⟨σ, hσ, h⟩ := hV.conj_rootOp (R := K) hv i
    have e : D.rootOp K (reflect τ i v) = σ • (D.nOp K i * D.rootOp K v * D.nInv K i) := by
      rw [h, smul_smul, hσ.mul_self, one_smul]
    rw [e]
    exact (((hn i).mul_right ih).mul_right (hn' i)).smul_right σ

include hV in
theorem commute_adjMap_of_simple
    (S : AdjSigns τ) {g : Module.End K (Fin D.d →₀ K)}
    (hE : ∀ i, Commute g (D.rootOp K (Pi.single i 1)))
    (hF : ∀ i, Commute g (D.rootOp K (-Pi.single i 1))) (v : RootModule τ K) :
    Commute g (adjMap K S D v) := by
  induction v using Finsupp.induction_linear with
  | zero => rw [map_zero]; exact Commute.zero_right g
  | add v w hv hw => rw [map_add]; exact hv.add_right hw
  | single l c =>
    rw [← Finsupp.smul_single_one, map_smul]
    refine Commute.smul_right ?_ c
    rcases l with j | ⟨α, hα⟩
    · rw [show (Finsupp.single (Sum.inl j) 1 : RootModule τ K) = hVec τ K j from rfl, adjMap_hVec,
        ← rootOp_single_comm_neg_single hV K j]
      exact (((hE j).mul_right (hF j)).sub_right ((hF j).mul_right (hE j))).smul_right _
    · rw [← rootVec_eq_single K hα, adjMap_rootVec]
      exact (commute_rootOp_of_simple hV K hE hF hα).smul_right _

theorem eq_of_sRoot_smul_eq (S : AdjSigns τ) (γ : Fin τ.rank → ℤ)
    {X Y : Module.End K (Fin D.d →₀ K)}
    (h : ((S.sRoot γ : ℤ) : K) • X = ((S.sRoot γ : ℤ) : K) • Y) : X = Y := by
  have h' := congrArg (fun T => ((S.sRoot γ : ℤ) : K) • T) h
  simp only [smul_smul, ← Int.cast_mul, S.sRoot_mul_self, Int.cast_one, one_smul] at h'
  exact h'

variable (hpd : (τ.cartan.map (Int.cast : ℤ → ℚ)).PosDef)

theorem ad_eq_one_iff
    (S : AdjSigns τ) (g : adjNormalizer K S D) :
    ad hV hpd S g = 1 ↔ ∀ i,
      Commute ((g : (Module.End K (Fin D.d →₀ K))ˣ) : Module.End K (Fin D.d →₀ K))
        (D.rootOp K (Pi.single i 1)) ∧
      Commute ((g : (Module.End K (Fin D.d →₀ K))ˣ) : Module.End K (Fin D.d →₀ K))
        (D.rootOp K (-Pi.single i 1)) := by
  constructor
  · intro h
    have key : ∀ v, Commute ((g : (Module.End K (Fin D.d →₀ K))ˣ) : Module.End K (Fin D.d →₀ K))
        (adjMap K S D v) := fun v => by
      have hv := congrArg (· * ((g : (Module.End K (Fin D.d →₀ K))ˣ) :
        Module.End K (Fin D.d →₀ K))) ((ad_apply_eq_iff hV hpd S g v v).1 (by rw [h]; rfl))
      simp only [mul_assoc, Units.inv_mul, mul_one] at hv
      exact hv
    intro i
    refine ⟨?_, ?_⟩
    · have h1 := (key (rootVec τ K (Pi.single i 1))).eq
      rw [adjMap_rootVec, mul_smul_comm, smul_mul_assoc] at h1
      exact eq_of_sRoot_smul_eq K S _ h1
    · have h1 := (key (rootVec τ K (-Pi.single i 1))).eq
      rw [adjMap_rootVec, mul_smul_comm, smul_mul_assoc] at h1
      exact eq_of_sRoot_smul_eq K S _ h1
  · intro h
    refine Units.ext (LinearMap.ext fun v => ?_)
    rw [Units.val_one, Module.End.one_apply, ad_apply_eq_iff,
      (commute_adjMap_of_simple hV K S (fun i => (h i).1) (fun i => (h i).2) v).eq, mul_assoc,
      Units.mul_inv, mul_one]

end Field

section Carrier

theorem commute_one_add_iff {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (g E : Module.End R M) : Commute g (1 + E) ↔ Commute g E := by
  simp only [commute_iff_eq, mul_add, add_mul, mul_one, one_mul, add_right_inj]

theorem commute_units_iff {M : Type*} [Monoid M] (u v : Mˣ) :
    Commute u v ↔ Commute (u : M) (v : M) := by
  rw [commute_iff_eq, commute_iff_eq, Units.ext_iff, Units.val_mul, Units.val_mul]

theorem commute_map_iff {A B : Type*} [Monoid A] [Monoid B] (e : A ≃* B) (x y : A) :
    Commute (e x) (e y) ↔ Commute x y := by
  rw [commute_iff_eq, commute_iff_eq, ← map_mul, ← map_mul, e.injective.eq_iff]

variable {n : ℕ} (lab : Fin n ≃ Fin D.d) (L : Type) [Field L]

theorem commute_toMat_rootUnit_iff
    (z : Matrix.GeneralLinearGroup (Fin n) L)
    (γ : Fin τ.rank → ℤ) :
    Commute z (toMat lab L (rootUnit hV L γ 1)) ↔
      Commute (((toMat lab L).symm z : (Module.End L (Fin D.d →₀ L))ˣ) :
        Module.End L (Fin D.d →₀ L)) (D.rootOp L γ) := by
  conv_lhs => rw [← (toMat lab L).apply_symm_apply z]
  rw [commute_map_iff, commute_units_iff, coe_rootUnit, one_smul, commute_one_add_iff]

variable (hpd : (τ.cartan.map (Int.cast : ℤ → ℚ)).PosDef) {S : AdjSigns τ}
  (hS : S.check D = true) (H : Subgroup (Matrix.GeneralLinearGroup (Fin n) L))
  (hH : ∀ z ∈ H, IsZeroOfIdentities hV lab (z : Matrix (Fin n) (Fin n) L))

theorem adCarrier_eq_one_iff (z : H) :
    adCarrier hV hpd hS lab L H hH z = 1 ↔ ∀ i,
      Commute (z : Matrix.GeneralLinearGroup (Fin n) L)
          (toMat lab L (rootUnit hV L (Pi.single i 1) 1)) ∧
        Commute (z : Matrix.GeneralLinearGroup (Fin n) L)
          (toMat lab L (rootUnit hV L (-Pi.single i 1) 1)) := by
  rw [adCarrier_apply, ad_eq_one_iff hV L hpd S]
  simp only [commute_toMat_rootUnit_iff]

theorem adCarrier_eq_one_iff' (z : H) :
    adCarrier hV hpd hS lab L H hH z = 1 ↔ ∀ i,
      ((z : Matrix.GeneralLinearGroup (Fin n) L) : Matrix (Fin n) (Fin n) L) *
          ((toMat lab L (rootUnit hV L (Pi.single i 1) 1) : Matrix.GeneralLinearGroup (Fin n) L) :
            Matrix (Fin n) (Fin n) L) =
        ((toMat lab L (rootUnit hV L (Pi.single i 1) 1) : Matrix.GeneralLinearGroup (Fin n) L) :
            Matrix (Fin n) (Fin n) L) *
          ((z : Matrix.GeneralLinearGroup (Fin n) L) : Matrix (Fin n) (Fin n) L) ∧
      ((z : Matrix.GeneralLinearGroup (Fin n) L) : Matrix (Fin n) (Fin n) L) *
          ((toMat lab L (rootUnit hV L (-Pi.single i 1) 1) :
            Matrix.GeneralLinearGroup (Fin n) L) : Matrix (Fin n) (Fin n) L) =
        ((toMat lab L (rootUnit hV L (-Pi.single i 1) 1) :
            Matrix.GeneralLinearGroup (Fin n) L) : Matrix (Fin n) (Fin n) L) *
          ((z : Matrix.GeneralLinearGroup (Fin n) L) : Matrix (Fin n) (Fin n) L) := by
  rw [adCarrier_eq_one_iff]
  simp only [commute_iff_eq, Units.ext_iff, Units.val_mul]

end Carrier

end CFSG.TauCetiBridge.Minuscule
