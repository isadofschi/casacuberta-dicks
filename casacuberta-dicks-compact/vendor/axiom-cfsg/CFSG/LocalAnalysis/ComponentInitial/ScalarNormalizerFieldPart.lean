/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/ScalarNormalizerFieldPart.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.OrderReductions.ActionPrimeCore
public import CFSG.Assembly.OrderReductions.ClassTwoCubic
public import CFSG.Assembly.OrderReductions.ClassTwoPairing
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Assembly.OrderReductions.OddCore
public import CFSG.Assembly.OrderReductions.PrimeComplementCore
public import CFSG.Assembly.OrderReductions.PrimeCore
public import CFSG.Assembly.OrderReductions.StrongEmbedding
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBSmallReeOuterPrimeSupport
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.ScalarSemilinearNormalizer
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.Tactic.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.LocalAnalysis.ComponentInitial

open CFSG.ComponentClassification.CatalogueBSmallRee

variable {K : Type*} [Field K] [Finite K]

def scalarNormalizerFieldPart :
    Subgroup.normalizer (scalarAddAut K : Set (Multiplicative (AddAut K))) →* (K ≃+* K) where
  toFun := semilinearFieldAut
  map_one' := semilinearFieldAut_eq (c := 1) fun x => by
    rw [Units.val_one, one_mul]
    rfl
  map_mul' f g := by
    obtain ⟨c, hc⟩ := exists_apply_eq_mul_semilinearFieldAut f
    obtain ⟨d, hd⟩ := exists_apply_eq_mul_semilinearFieldAut g
    refine semilinearFieldAut_eq
      (c := c * Units.map (semilinearFieldAut f).toRingHom.toMonoidHom d) fun x => ?_
    change (f : Multiplicative (AddAut K)).toAdd ((g : Multiplicative (AddAut K)).toAdd x) = _
    rw [hd, hc, map_mul, Units.val_mul, Units.coe_map, RingAut.mul_apply, mul_assoc]
    rfl

theorem scalarNormalizerFieldPart_eq
    {f : Subgroup.normalizer (scalarAddAut K : Set (Multiplicative (AddAut K)))} {c : Kˣ}
    {σ : K ≃+* K} (h : ∀ x, (f : Multiplicative (AddAut K)).toAdd x = c * σ x) :
    scalarNormalizerFieldPart f = σ :=
  semilinearFieldAut_eq h

theorem scalarNormalizerFieldPart_eq_one_iff
    (f : Subgroup.normalizer (scalarAddAut K : Set (Multiplicative (AddAut K)))) :
    scalarNormalizerFieldPart f = 1 ↔ (f : Multiplicative (AddAut K)) ∈ scalarAddAut K :=
  semilinearFieldAut_eq_one_iff f

end CFSG.LocalAnalysis.ComponentInitial
