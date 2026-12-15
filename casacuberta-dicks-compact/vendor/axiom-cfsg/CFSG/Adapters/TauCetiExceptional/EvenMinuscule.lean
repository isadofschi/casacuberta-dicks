/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/EvenMinuscule.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BridgeTransport
public import CFSG.Adapters.TauCetiExceptional.EvenBlockEndgame
public import CFSG.Adapters.TauCetiExceptional.EvenLang
public import CFSG.Adapters.TauCetiExceptional.EvenMono
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdCarrier
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdPoly
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjSigns
public import CFSG.Adapters.TauCetiExceptional.MinusculeBlock
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Adapters.TauCetiExceptional.MinusculeTransfer
public import CFSG.Adapters.TauCetiExceptional.TwistedEndgame
public import CFSG.Adapters.TauCetiExceptional.TwistedTransfer
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.AdjointCenter
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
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
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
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
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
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
public import TauCeti.LinearAlgebra.TensorProduct.Separation

public noncomputable section

namespace CFSG.TauCetiBridge.Even

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Minuscule
  TauCeti MinData Minuscule

variable {τ : Tag} {D : MinData τ} {n : ℕ}

@[expose] def minMono
    (hV : D.Valid) (lab : Fin n ≃ Fin D.d) (L : Type) [Field L] :
    MonoRoots L n τ.rank where
  E i := labMat lab L (D.rootOp L (Pi.single i 1))
  F i := labMat lab L (D.rootOp L (-Pi.single i 1))
  wt a := D.wt (lab a)
  refl i a := lab.symm (hV.sRefl i (lab a))
  E_apply i a b := by
    rw [labMat_apply, hV.rootOp_single_apply]
    by_cases h : D.wt (lab b) i = -1
    · rw [ite_eq_left h, Finsupp.single_apply]
      simp only [h, true_and, Equiv.eq_symm_apply, eq_comm]
    · simp [h]
  F_apply i a b := by
    rw [labMat_apply, hV.rootOp_neg_single_apply]
    by_cases h : D.wt (lab b) i = 1
    · rw [ite_eq_left h, Finsupp.single_apply]
      simp only [h, true_and, Equiv.eq_symm_apply, eq_comm]
    · simp [h]
  refl_refl i b := by simp [hV.sRefl_sRefl]
  wt_refl i b := by simp [hV.wt_sRefl_self]

variable (lab : Fin n ≃ Fin D.d) (L : Type) [Field L]
  (hV : D.Valid) (hpd : (τ.cartan.map (Int.cast : ℤ → ℚ)).PosDef) {S : AdjSigns τ}
  (hS : S.check D = true) (H : Subgroup (Matrix.GeneralLinearGroup (Fin n) L))
  (hH : ∀ z ∈ H, IsZeroOfIdentities hV lab (z : Matrix (Fin n) (Fin n) L))
  (hu : ∀ i c, toMat lab L (rootUnit hV L (Pi.single i 1) c) ∈ H)
  (hv : ∀ i c, toMat lab L (rootUnit hV L (-Pi.single i 1) c) ∈ H)
  (hhw : ∀ a : Fin D.d, (a : ℕ) ≠ 0 → ∃ i, D.wt a i = -1) (hord : DegOrdered D) (hd : 0 < D.d)
  (hexcl : ∀ π' : Equiv.Perm (Fin τ.rank),
    (∀ ij : Fin τ.rank × Fin τ.rank, τ.cartan (π' ij.1) (π' ij.2) = τ.cartan ij.1 ij.2) →
      (∀ a : Fin D.d, ∃ b : Fin D.d, ∀ j, D.wt b (π' j) = D.wt a j) → π' = 1)
  (h0 : ∀ i, D.wt 0 i ≠ -1)
  (hexcl2 : ∀ π' : Equiv.Perm (Fin τ.rank),
    (∀ ij : Fin τ.rank × Fin τ.rank, τ.cartan (π' ij.1) (π' ij.2) = τ.cartan ij.1 ij.2) →
      (∀ j, D.wt 0 j = 1 ↔ D.wt 0 (π' j) = 1) → π' = 1)

include h0 hexcl2 in
theorem exclTwo_minuscule :
    ExclTwo (blockCarrier lab L hV hpd hS H hH hu hv hhw hord hd hexcl) := by
  intro z π' c hc hcart hE hF
  refine hexcl2 π' (fun ij => hcart ij.1 ij.2) fun j => ?_
  have hw : ∀ j, (minMono hV lab L).wt (lab.symm ⟨0, hd⟩) j = D.wt 0 j := fun j => by
    simp [minMono]
  have key := (minMono hV lab L).wt_eq_one_iff_of_conj (fun _ => (0 : Fin 1))
    ((blockCarrier lab L hV hpd hS H hH hu hv hhw hord hd hexcl).mat_inv_mul z)
    (fun _ _ h => absurd rfl h) π' hc hE hF (h := lab.symm ⟨0, hd⟩)
    (fun i => by rw [hw]; exact h0 i)
    (fun b _ hb => hhw (lab b) fun h => hb (by
      rw [Equiv.eq_symm_apply]
      exact Fin.ext h)) j
  rwa [hw, hw] at key

variable {p : ℕ} [Fact p.Prime] [CharP L p] [IsAlgClosed L] [Algebra (ZMod p) L]
  [Algebra.IsAlgebraic (ZMod p) L] (hτ : τ ≠ .G2) (hp : p = 2)
  (σ : H →* H) (Fr : L →+* L)
  (hσ : ∀ (z : H) (r s : Fin n), (((σ z : H) : Matrix.GeneralLinearGroup (Fin n) L) :
    Matrix (Fin n) (Fin n) L) r s = Fr (((z : Matrix.GeneralLinearGroup (Fin n) L) :
      Matrix (Fin n) (Fin n) L) r s))

include hu hv hhw hord hd hexcl h0 hexcl2 hτ hp in
theorem adCarrier_mem_adjointGroup_two
    (z : H) :
    adCarrier hV hpd hS lab L H hH z ∈ adjointGroup τ L :=
  π_mem_adjointGroup_two (blockCarrier lab L hV hpd hS H hH hu hv hhw hord hd hexcl) hp hτ
    (exclTwo_minuscule lab L hV hpd hS H hH hu hv hhw hord hd hexcl h0 hexcl2)
    (fun z P hP => vanishes_adCarrier hV hpd hS lab L H hH z P hP) z

include hu hv hhw hord hd hexcl h0 hexcl2 hτ hp hσ in
theorem isIsogeny_adCarrier_two :
    IsIsogeny τ L Fr σ (adCarrier hV hpd hS lab L H hH) where
  mem z := adCarrier_mem_adjointGroup_two lab L hV hpd hS H hH hu hv hhw hord hd hexcl h0 hexcl2
    hτ hp z
  surj x hx := by
    obtain ⟨g, hg⟩ :=
      (blockCarrier lab L hV hpd hS H hH hu hv hhw hord hd hexcl).adjointGroup_le_range hx
    exact ⟨g, hg⟩
  ker z hz := (blockCarrier lab L hV hpd hS H hH hu hv hhw hord hd hexcl).ker_center z hz
  comm z := by
    have hnat : ((((σ z : H) : Matrix.GeneralLinearGroup (Fin n) L) :
        Matrix (Fin n) (Fin n) L)).submatrix lab.symm lab.symm =
          Fr.mapMatrix (((z : Matrix.GeneralLinearGroup (Fin n) L) :
            Matrix (Fin n) (Fin n) L).submatrix lab.symm lab.symm) := by
      ext r s
      simp only [Matrix.submatrix_apply, RingHom.mapMatrix_apply, Matrix.map_apply, hσ]
    refine Units.ext ((BigCell.natMat τ L).injective (Matrix.ext fun i j => ?_))
    change BigCell.natMat τ L ((adCarrier hV hpd hS lab L H hH (σ z) : ModGL τ L) :
      Module.End L (RootModule τ L)) i j = BigCell.natMat τ L (entrywise Fr
        ((adCarrier hV hpd hS lab L H hH z : ModGL τ L) : Module.End L (RootModule τ L))) i j
    rw [natMat_entrywise, natMat_adCarrier, natMat_adCarrier, hnat, ← mapMatrix_adMat S Fr]
    rfl

include hpd hS hH hu hv hhw hord hd hexcl h0 hexcl2 hτ hp hσ in
theorem nonempty_fixedPointCandidate_equiv_two
    (E : Type) [Field E] [Finite E] [Algebra E L]
    [IsAlgClosure E L] (hFr : ∀ c, Fr c = c ^ Nat.card E)
    (hperfE : ⁅adjointGroup τ E, adjointGroup τ E⁆ = adjointGroup τ E) :
    Nonempty (FixedPointCandidate σ ≃* AdjointQuotient τ E) := by
  have hI := isIsogeny_adCarrier_two lab L hV hpd hS H hH hu hv hhw hord hd hexcl h0 hexcl2 hτ hp
    σ Fr hσ
  obtain ⟨-, -, -, hder⟩ := Lang_Frobenius_fixed_derived_of_perfect τ E hperfE L Fr hFr
  change ⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ = _ at hder
  have hperf : ⁅⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆,
      ⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆⁆ =
        ⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ := by
    rw [hder, ← Subgroup.map_commutator, hperfE]
  let e₂ : ↥⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ ≃* ↥(adjointGroup τ E) :=
    (MulEquiv.subgroupCongr hder).trans ((adjointGroup τ E).equivMapOfInjective _
      (baseChangeGL_injective (algebraMap E L))).symm
  have hZ : Subgroup.center ↥⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ = ⊥ := by
    have h1 := Subgroup.map_center_eq e₂
    rw [center_adjointGroup_eq_bot] at h1
    exact (Subgroup.map_eq_bot_iff_of_injective _ e₂.injective).1 h1
  exact ⟨(hI.derivedCentralQuotientEquiv hperf hZ).trans (e₂.trans
    (QuotientGroup.quotientBot.symm.trans
      (QuotientGroup.quotientMulEquivOfEq (center_adjointGroup_eq_bot (τ := τ) (K := E)).symm)))⟩

end CFSG.TauCetiBridge.Even
