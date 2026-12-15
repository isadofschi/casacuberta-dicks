/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeBlock.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdCarrier
public import CFSG.Adapters.TauCetiExceptional.MinusculeAdjSigns
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeLie
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Adapters.TauCetiExceptional.MinusculeScalar
public import CFSG.Adapters.TauCetiExceptional.TwistedEndgame
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStringsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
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
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Isogeny.Minuscule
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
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
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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

variable {τ : Tag} {D : MinData τ} {n : ℕ} (lab : Fin n ≃ Fin D.d) (L : Type) [Field L]

@[expose] def labMat : Module.End L (Fin D.d →₀ L) ≃ₐ[L] Matrix (Fin n) (Fin n) L :=
  (natMat L).trans (Matrix.reindexAlgEquiv L L lab.symm)

theorem labMat_apply (X : Module.End L (Fin D.d →₀ L)) (r s : Fin n) :
    labMat lab L X r s = X (Finsupp.single (lab s) 1) (lab r) := by
  simp [labMat, Matrix.coe_reindexAlgEquiv, Matrix.reindex_apply, natMat_apply]

theorem coe_toMat (g : (Module.End L (Fin D.d →₀ L))ˣ) :
    ((toMat lab L g : Matrix.GeneralLinearGroup (Fin n) L) : Matrix (Fin n) (Fin n) L) =
      labMat lab L (g : Module.End L (Fin D.d →₀ L)) := by
  ext r s
  rw [toMat_apply, labMat_apply]

theorem labMat_cartanOp (i : Fin τ.rank) :
    labMat lab L (cartanOp L D i) = Matrix.diagonal fun a => ((D.wt (lab a) i : ℤ) : L) := by
  ext r s
  rw [labMat_apply, cartanOp_single, Finsupp.smul_apply, smul_eq_mul, Finsupp.single_apply,
    Matrix.diagonal_apply]
  by_cases h : r = s
  · subst h
    simp
  · simp [h, lab.injective.ne (Ne.symm h)]

variable (hV : D.Valid) (hpd : (τ.cartan.map (Int.cast : ℤ → ℚ)).PosDef) {S : AdjSigns τ}
  (hS : S.check D = true) (H : Subgroup (Matrix.GeneralLinearGroup (Fin n) L))
  (hH : ∀ z ∈ H, IsZeroOfIdentities hV lab (z : Matrix (Fin n) (Fin n) L))
  (hu : ∀ i c, toMat lab L (rootUnit hV L (Pi.single i 1) c) ∈ H)
  (hv : ∀ i c, toMat lab L (rootUnit hV L (-Pi.single i 1) c) ∈ H)
  (hhw : ∀ a : Fin D.d, (a : ℕ) ≠ 0 → ∃ i, D.wt a i = -1) (hord : DegOrdered D) (hd : 0 < D.d)
  (hexcl : ∀ π' : Equiv.Perm (Fin τ.rank),
    (∀ ij : Fin τ.rank × Fin τ.rank, τ.cartan (π' ij.1) (π' ij.2) = τ.cartan ij.1 ij.2) →
      (∀ a : Fin D.d, ∃ b : Fin D.d, ∀ j, D.wt b (π' j) = D.wt a j) → π' = 1)

@[expose] def blockCarrier : Twisted.BlockCarrier τ L n 1 where
  C := H
  π := adCarrier hV hpd hS lab L H hH
  u i c := ⟨_, hu i c⟩
  v i c := ⟨_, hv i c⟩
  E i := labMat lab L (D.rootOp L (Pi.single i 1))
  F i := labMat lab L (D.rootOp L (-Pi.single i 1))
  coe_u i c := by
    change ((toMat lab L (rootUnit hV L (Pi.single i 1) c) : Matrix.GeneralLinearGroup (Fin n) L) :
      Matrix (Fin n) (Fin n) L) = _
    rw [coe_toMat, coe_rootUnit, map_add, map_one, map_smul]
  coe_v i c := by
    change ((toMat lab L (rootUnit hV L (-Pi.single i 1) c) :
      Matrix.GeneralLinearGroup (Fin n) L) : Matrix (Fin n) (Fin n) L) = _
    rw [coe_toMat, coe_rootUnit, map_add, map_one, map_smul]
  u_add i c d := Subtype.ext (by
    change toMat lab L (rootUnit hV L (Pi.single i 1) (c + d)) =
      toMat lab L (rootUnit hV L (Pi.single i 1) c) * toMat lab L (rootUnit hV L (Pi.single i 1) d)
    rw [rootUnit_add, map_mul])
  v_add i c d := Subtype.ext (by
    change toMat lab L (rootUnit hV L (-Pi.single i 1) (c + d)) =
      toMat lab L (rootUnit hV L (-Pi.single i 1) c) *
        toMat lab L (rootUnit hV L (-Pi.single i 1) d)
    rw [rootUnit_add, map_mul])
  π_u i c := adCarrier_rootUnit_single hV hpd hS lab L H hH i c (hu i c)
  π_v i c := adCarrier_rootUnit_neg_single hV hpd hS lab L H hH i c (hv i c)
  blk _ := 0
  block _ a b h := absurd (Subsingleton.elim _ _) h
  ker_diag z hz a b hab := by
    obtain ⟨c, hc⟩ := exists_eq_smul_one_of_adCarrier_eq_one hV hhw hord hd hz
    rw [hc, Matrix.smul_apply, Matrix.one_apply_ne hab, smul_zero]
  ker_center z hz := by
    obtain ⟨c, hc⟩ := exists_eq_smul_one_of_adCarrier_eq_one hV hhw hord hd hz
    refine Subgroup.mem_center_iff.2 fun w => Subtype.ext (Units.ext ?_)
    simp only [Subgroup.coe_mul, Units.val_mul, hc, Matrix.mul_smul, Matrix.smul_mul, mul_one,
      one_mul]
  wt a := D.wt (lab a)
  wt_mem a i := hV.wt_mem (lab a) i
  comm i := by
    rw [← map_mul, ← map_mul, ← map_sub, rootOp_single_comm_neg_single hV L i, labMat_cartanOp]
  comm_HE i j := by
    rw [← labMat_cartanOp, ← map_mul, ← map_mul, ← map_sub,
      cartanOp_comm_rootOp hV L (IsRoot.basis j) i, map_smul, toWeight_single]
  E_ne j h := hV.rootOp_ne_zero (R := L) (IsRoot.basis j)
    ((labMat lab L).injective (by rw [h, map_zero]))
  cartan_off i j hij := by
    rcases AdjSigns.cartan_cases hS i j with h | h | ⟨h, -⟩
    · exact absurd h hij
    · exact Or.inl h
    · exact Or.inr h
  excl π' hc h := hexcl π' hc fun a => by
    obtain ⟨b, -, hb⟩ := h (lab.symm a)
    exact ⟨lab b, fun j => by simpa using hb j⟩

include hu hv hhw hord hd hexcl in
theorem adCarrier_mem_adjointGroup
    {p : ℕ} [Fact p.Prime] [CharP L p] [IsAlgClosed L]
    [Algebra (ZMod p) L] [Algebra.IsAlgebraic (ZMod p) L] (hτ : τ ≠ .G2) (hp2 : p ≠ 2) (z : H) :
    adCarrier hV hpd hS lab L H hH z ∈ adjointGroup τ L :=
  (blockCarrier lab L hV hpd hS H hH hu hv hhw hord hd hexcl).π_mem_adjointGroup hτ hp2
    (fun z P hP => vanishes_adCarrier hV hpd hS lab L H hH z P hP) z

end CFSG.TauCetiBridge.Minuscule
