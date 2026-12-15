/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGammaL2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearRingEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InnerAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2Triple
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2NormalizedCoordinates
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ProjectiveSemilinear
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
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
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.GroupTheory.SemidirectProduct

namespace CFSG
end CFSG
open CFSG

/-!
# The projective semilinear group in dimension two

We define

`PΓL₂(K) = PGL₂(K) ⋊ Aut(K)`

using the entrywise coefficient action.  The canonical `PGL₂` layer is
normal, its quotient is the cyclic automorphism group of the finite field,
and the projective-linear and coefficient actions combine to a homomorphism
`PΓL₂(K) → Aut(PSL₂(K))`.

The projective-line reconstruction and affine-coordinate argument prove that
this last homomorphism is both injective and surjective.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

open scoped MatrixGroups

/-- The automorphism group of an odd-prime-power finite field is cyclic. -/
public theorem finiteField_ringAut_isCyclic_of_oddPrimePower
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) :
    IsCyclic (K ≃+* K) := by
  rcases hK with ⟨p, n, hp, _hpOdd, _hn, hcard⟩
  let : Fintype K := Fintype.ofFinite K
  have hcardF : Fintype.card K = p ^ n := by
    rw [← Nat.card_eq_fintype_card]
    exact hcard
  let : Fact p.Prime := ⟨hp⟩
  let : CharP K p := charP_of_card_eq_prime_pow hcardF
  let : Algebra (ZMod p) K := ZMod.algebra K p
  let e : (K ≃+* K) ≃* (K ≃ₐ[ZMod p] K) := {
    toFun := fun sigma =>
      AlgEquiv.ofRingEquiv (f := sigma) (by
        intro x
        have h :
            (sigma.toRingHom.comp (algebraMap (ZMod p) K) :
              ZMod p →+* K) = algebraMap (ZMod p) K :=
          RingHom.ext_zmod _ _
        exact DFunLike.congr_fun h x)
    invFun := fun sigma => sigma.toRingEquiv
    left_inv := by intro sigma; ext x; rfl
    right_inv := by intro sigma; ext x; rfl
    map_mul' := by intro sigma tau; ext x; rfl }
  exact e.isCyclic.mpr inferInstance

/-- The dimension-two projective semilinear group. -/
public abbrev PGammaL2 (K : Type u) [CommRing K] :=
  PGL2 K ⋊[pgl2FieldAut K] (K ≃+* K)

/-- The canonical `PGL₂` layer is normal in `PΓL₂`. -/
public instance pGammaL2PGLRangeNormal
    (K : Type u) [CommRing K] :
    ((SemidirectProduct.inl : PGL2 K →* PGammaL2 K).range).Normal := by
  rw [SemidirectProduct.range_inl_eq_ker_rightHom]
  infer_instance

/-- The quotient of `PΓL₂(K)` by its canonical `PGL₂(K)` layer is
the coefficient automorphism group. -/
public def pGammaL2QuotientPGL2
    (K : Type u) [CommRing K] :
    PGammaL2 K ⧸ (SemidirectProduct.inl :
      PGL2 K →* PGammaL2 K).range ≃* (K ≃+* K) := by
  let N : Subgroup (PGammaL2 K) :=
    (SemidirectProduct.inl : PGL2 K →* PGammaL2 K).range
  let q : PGammaL2 K →* (K ≃+* K) := SemidirectProduct.rightHom
  have hNker : N = q.ker :=
    SemidirectProduct.range_inl_eq_ker_rightHom
  letI : N.Normal := hNker ▸ inferInstance
  exact (QuotientGroup.quotientMulEquivOfEq hNker).trans
    (QuotientGroup.quotientKerEquivOfRightInverse
      (φ := q)
      (SemidirectProduct.inr : (K ≃+* K) → PGammaL2 K)
      SemidirectProduct.rightHom_inr)

/-- The field-automorphism quotient of `PΓL₂(K)` is cyclic. -/
public theorem pGammaL2_quotient_pgl_isCyclic
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) :
    IsCyclic (PGammaL2 K ⧸ (SemidirectProduct.inl :
      PGL2 K →* PGammaL2 K).range) := by
  exact (pGammaL2QuotientPGL2 K).isCyclic.mpr
    (finiteField_ringAut_isCyclic_of_oddPrimePower K hK)

/-- Coefficient automorphisms conjugate the projective-linear action in the
same way that they conjugate `PGL₂` itself. -/
public theorem pgl2InnerAutPSL2_fieldAut
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (sigma : K ≃+* K) :
    (pgl2InnerAutPSL2 K hK hcard).comp
        (((pgl2FieldAut K) sigma).toMonoidHom) =
      (MulAut.conj ((psl2FieldAut K) sigma)).toMonoidHom.comp
        (pgl2InnerAutPSL2 K hK hcard) := by
  ext g x
  apply Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
  change Matrix.ProjectiveSpecialLinearGroup.toPGL
      (pgl2InnerAutPSL2 K hK hcard ((pgl2FieldAut K) sigma g) x) =
    Matrix.ProjectiveSpecialLinearGroup.toPGL
      (MulAut.conj ((psl2FieldAut K) sigma)
        (pgl2InnerAutPSL2 K hK hcard g) x)
  rw [toPGL_pgl2InnerAutPSL2_apply]
  rw [MulAut.conj_apply]
  rw [← map_inv (psl2FieldAut K) sigma]
  rw [MulAut.mul_apply, MulAut.mul_apply]
  symm
  change Matrix.ProjectiveSpecialLinearGroup.toPGL
      ((psl2FieldAut K) sigma
        (pgl2InnerAutPSL2 K hK hcard g
          ((psl2FieldAut K) sigma⁻¹ x))) = _
  rw [psl2FieldAut_toPGL]
  rw [toPGL_pgl2InnerAutPSL2_apply]
  rw [psl2FieldAut_toPGL]
  simp

/-- The projective-linear and coefficient actions combine to an action of
`PΓL₂(K)` on `PSL₂(K)`. -/
public def pGammaL2ToMulAutPSL2
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K) :
    PGammaL2 K →* MulAut (PSL2 K) :=
  SemidirectProduct.lift
    (pgl2InnerAutPSL2 K hK hcard) (psl2FieldAut K)
    (pgl2InnerAutPSL2_fieldAut K hK hcard)

@[simp]
public theorem pGammaL2ToMulAutPSL2_inl
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (g : PGL2 K) :
    pGammaL2ToMulAutPSL2 K hK hcard
        (SemidirectProduct.inl g) =
      pgl2InnerAutPSL2 K hK hcard g := by
  simp [pGammaL2ToMulAutPSL2]

@[simp]
public theorem pGammaL2ToMulAutPSL2_inr
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (sigma : K ≃+* K) :
    pGammaL2ToMulAutPSL2 K hK hcard
        (SemidirectProduct.inr sigma) =
      psl2FieldAut K sigma := by
  simp [pGammaL2ToMulAutPSL2]

private def unitTransvectionPSL
    (K : Type u) [Field K] (i j : Fin 2) (hij : i ≠ j) : PSL2 K :=
  QuotientGroup.mk' (Subgroup.center _)
    (Matrix.SpecialLinearGroup.transvection hij 1)

/-- A projective linear transformation that commutes with the two unit
upper/lower transvections is trivial. -/
private theorem pgl2_eq_one_of_commutes_unit_transvections
    (K : Type u) [Field K]
    (g : PGL2 K)
    (hU : Commute g
      (Matrix.ProjectiveSpecialLinearGroup.toPGL
        (unitTransvectionPSL K 0 1 (by decide))))
    (hL : Commute g
      (Matrix.ProjectiveSpecialLinearGroup.toPGL
        (unitTransvectionPSL K 1 0 (by decide)))) :
    g = 1 := by
  induction g using Matrix.ProjGenLinGroup.induction_on with
  | mk A =>
      rw [Matrix.ProjGenLinGroup.mk_eq_one]
      rw [Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar]
      let U : Matrix.SpecialLinearGroup (Fin 2) K :=
        Matrix.SpecialLinearGroup.transvection
          (show (0 : Fin 2) ≠ 1 by decide) 1
      let L : Matrix.SpecialLinearGroup (Fin 2) K :=
        Matrix.SpecialLinearGroup.transvection
          (show (1 : Fin 2) ≠ 0 by decide) 1
      have hUq :
          Matrix.ProjGenLinGroup.mk
              (A * Matrix.SpecialLinearGroup.toGL U) =
            Matrix.ProjGenLinGroup.mk
              (Matrix.SpecialLinearGroup.toGL U * A) := by
        rw [map_mul, map_mul]
        simpa [unitTransvectionPSL, U] using hU.eq
      have hLq :
          Matrix.ProjGenLinGroup.mk
              (A * Matrix.SpecialLinearGroup.toGL L) =
            Matrix.ProjGenLinGroup.mk
              (Matrix.SpecialLinearGroup.toGL L * A) := by
        rw [map_mul, map_mul]
        simpa [unitTransvectionPSL, L] using hL.eq
      rcases Matrix.ProjGenLinGroup.mk_eq_mk_iff.mp hUq with ⟨r, hr⟩
      rcases Matrix.ProjGenLinGroup.mk_eq_mk_iff.mp hLq with ⟨s, hs⟩
      have hU10 := congrArg (fun B : GL (Fin 2) K ↦
        ((B : Matrix (Fin 2) (Fin 2) K) 1 0)) hr
      have hU11 := congrArg (fun B : GL (Fin 2) K ↦
        ((B : Matrix (Fin 2) (Fin 2) K) 1 1)) hr
      have hr1 : (r : K) = 1 := by
        by_contra hrne
        have hc : (A : Matrix (Fin 2) (Fin 2) K) 1 0 = 0 := by
          by_contra hcne
          apply hrne
          apply mul_left_cancel₀ hcne
          simpa [U, Matrix.GeneralLinearGroup.scalar,
            Matrix.SpecialLinearGroup.transvection_coe,
            Matrix.mul_apply, Fin.sum_univ_two] using hU10
        have hd : (A : Matrix (Fin 2) (Fin 2) K) 1 1 = 0 := by
          by_contra hdne
          apply hrne
          apply mul_left_cancel₀ hdne
          simpa [U, hc, Matrix.GeneralLinearGroup.scalar,
            Matrix.SpecialLinearGroup.transvection_coe,
            Matrix.mul_apply, Fin.sum_univ_two] using hU11
        apply A.det_ne_zero
        apply Matrix.det_eq_zero_of_row_eq_zero 1
        intro j
        fin_cases j <;> assumption
      have hU00 := congrArg (fun B : GL (Fin 2) K ↦
        ((B : Matrix (Fin 2) (Fin 2) K) 0 0)) hr
      have hU01 := congrArg (fun B : GL (Fin 2) K ↦
        ((B : Matrix (Fin 2) (Fin 2) K) 0 1)) hr
      have hc : (A : Matrix (Fin 2) (Fin 2) K) 1 0 = 0 := by
        simpa [U, hr1, Matrix.GeneralLinearGroup.scalar,
          Matrix.SpecialLinearGroup.transvection_coe,
          Matrix.mul_apply, Fin.sum_univ_two] using hU00
      have had : (A : Matrix (Fin 2) (Fin 2) K) 0 0 =
          (A : Matrix (Fin 2) (Fin 2) K) 1 1 := by
        have h := hU01
        simp [U, hr1, Matrix.GeneralLinearGroup.scalar,
          Matrix.SpecialLinearGroup.transvection_coe,
          Matrix.mul_apply, Fin.sum_univ_two] at h
        apply add_right_cancel
          (b := (A : Matrix (Fin 2) (Fin 2) K) 0 1)
        simpa [add_comm] using h
      have hL00 := congrArg (fun B : GL (Fin 2) K ↦
        ((B : Matrix (Fin 2) (Fin 2) K) 0 0)) hs
      have hL01 := congrArg (fun B : GL (Fin 2) K ↦
        ((B : Matrix (Fin 2) (Fin 2) K) 0 1)) hs
      have hs1 : (s : K) = 1 := by
        by_contra hsne
        have hb : (A : Matrix (Fin 2) (Fin 2) K) 0 1 = 0 := by
          by_contra hbne
          apply hsne
          apply mul_left_cancel₀ hbne
          simpa [L, Matrix.GeneralLinearGroup.scalar,
            Matrix.SpecialLinearGroup.transvection_coe,
            Matrix.mul_apply, Fin.sum_univ_two] using hL01
        have ha : (A : Matrix (Fin 2) (Fin 2) K) 0 0 = 0 := by
          by_contra hane
          apply hsne
          apply mul_left_cancel₀ hane
          simpa [L, hb, Matrix.GeneralLinearGroup.scalar,
            Matrix.SpecialLinearGroup.transvection_coe,
            Matrix.mul_apply, Fin.sum_univ_two] using hL00
        apply A.det_ne_zero
        apply Matrix.det_eq_zero_of_row_eq_zero 0
        intro j
        fin_cases j <;> assumption
      have hb : (A : Matrix (Fin 2) (Fin 2) K) 0 1 = 0 := by
        simpa [L, hs1, Matrix.GeneralLinearGroup.scalar,
          Matrix.SpecialLinearGroup.transvection_coe,
          Matrix.mul_apply, Fin.sum_univ_two] using hL00
      refine ⟨(A : Matrix (Fin 2) (Fin 2) K) 0 0, ?_⟩
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.scalar_apply, hb, hc, had]

private theorem psl2FieldAut_unitTransvectionPSL
    (K : Type u) [Field K] (sigma : K ≃+* K)
    (i j : Fin 2) (hij : i ≠ j) :
    psl2FieldAut K sigma (unitTransvectionPSL K i j hij) =
      unitTransvectionPSL K i j hij := by
  rw [psl2FieldAut_apply]
  change psl2RingEquiv sigma
      (QuotientGroup.mk' (Subgroup.center _)
        (Matrix.SpecialLinearGroup.transvection hij 1)) = _
  rw [psl2RingEquiv_mk]
  congr 1
  ext a b
  by_cases h : i = a ∧ j = b <;>
    simp [Matrix.SpecialLinearGroup.transvection_coe, Matrix.one_apply, h]

/-- The canonical projective-semilinear action on `PSL₂(K)` is faithful. -/
public theorem pGammaL2ToMulAutPSL2_injective
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K) :
    Function.Injective (pGammaL2ToMulAutPSL2 K hK hcard) := by
  apply (MonoidHom.ker_eq_bot_iff _).mp
  rw [Subgroup.eq_bot_iff_forall]
  intro x hx
  have hx' :
      pgl2InnerAutPSL2 K hK hcard x.left *
          psl2FieldAut K x.right = 1 := by
    have hdecomp := SemidirectProduct.inl_left_mul_inr_right x
    have h := congrArg (pGammaL2ToMulAutPSL2 K hK hcard) hdecomp
    rw [map_mul, pGammaL2ToMulAutPSL2_inl,
      pGammaL2ToMulAutPSL2_inr] at h
    exact h.trans (MonoidHom.mem_ker.mp hx)
  let U : PSL2 K :=
    unitTransvectionPSL K 0 1 (by decide)
  let L : PSL2 K :=
    unitTransvectionPSL K 1 0 (by decide)
  have hUfield : psl2FieldAut K x.right U = U := by
    exact psl2FieldAut_unitTransvectionPSL K x.right 0 1 (by decide)
  have hLfield : psl2FieldAut K x.right L = L := by
    exact psl2FieldAut_unitTransvectionPSL K x.right 1 0 (by decide)
  have hUfix : pgl2InnerAutPSL2 K hK hcard x.left U = U := by
    have h := congrArg (fun f : MulAut (PSL2 K) ↦ f U) hx'
    simpa [hUfield] using h
  have hLfix : pgl2InnerAutPSL2 K hK hcard x.left L = L := by
    have h := congrArg (fun f : MulAut (PSL2 K) ↦ f L) hx'
    simpa [hLfield] using h
  have hUconj :
      x.left * Matrix.ProjectiveSpecialLinearGroup.toPGL U * x.left⁻¹ =
        Matrix.ProjectiveSpecialLinearGroup.toPGL U := by
    rw [← toPGL_pgl2InnerAutPSL2_apply K hK hcard]
    exact congrArg Matrix.ProjectiveSpecialLinearGroup.toPGL hUfix
  have hLconj :
      x.left * Matrix.ProjectiveSpecialLinearGroup.toPGL L * x.left⁻¹ =
        Matrix.ProjectiveSpecialLinearGroup.toPGL L := by
    rw [← toPGL_pgl2InnerAutPSL2_apply K hK hcard]
    exact congrArg Matrix.ProjectiveSpecialLinearGroup.toPGL hLfix
  have hUcomm : Commute x.left
      (Matrix.ProjectiveSpecialLinearGroup.toPGL U) := by
    rw [Commute]
    calc
      x.left * Matrix.ProjectiveSpecialLinearGroup.toPGL U =
          (x.left * Matrix.ProjectiveSpecialLinearGroup.toPGL U * x.left⁻¹) *
            x.left := by group
      _ = Matrix.ProjectiveSpecialLinearGroup.toPGL U * x.left := by
        rw [hUconj]
  have hLcomm : Commute x.left
      (Matrix.ProjectiveSpecialLinearGroup.toPGL L) := by
    rw [Commute]
    calc
      x.left * Matrix.ProjectiveSpecialLinearGroup.toPGL L =
          (x.left * Matrix.ProjectiveSpecialLinearGroup.toPGL L * x.left⁻¹) *
            x.left := by group
      _ = Matrix.ProjectiveSpecialLinearGroup.toPGL L * x.left := by
        rw [hLconj]
  have hg : x.left = 1 :=
    pgl2_eq_one_of_commutes_unit_transvections K x.left hUcomm hLcomm
  have hsigmaAut : psl2FieldAut K x.right = 1 := by
    simpa [hg] using hx'
  have hsigma : x.right = 1 := by
    apply psl2FieldAut_injective K
    simpa using hsigmaAut
  apply SemidirectProduct.ext
  · exact hg
  · exact hsigma

/-- Every automorphism of `PSL₂(K)` over an odd finite field is induced by a
projective semilinear transformation. -/
public theorem pGammaL2ToMulAutPSL2_surjective
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K) :
    Function.Surjective (pGammaL2ToMulAutPSL2 K hK hcard) := by
  intro alpha
  let g : PGL2 K := psl2MulAutNormalizerPGL K hKcard alpha
  let sigma : K ≃+* K :=
    psl2NormalizedAffineRingEquiv K hKcard hK hcard alpha
  refine ⟨SemidirectProduct.inl g⁻¹ * SemidirectProduct.inr sigma, ?_⟩
  rw [map_mul, pGammaL2ToMulAutPSL2_inl,
    pGammaL2ToMulAutPSL2_inr]
  have hnormalized :=
    psl2NormalizedMulAut_eq_fieldAut K hKcard hK hcard alpha
  rw [psl2NormalizedMulAut] at hnormalized
  change pgl2InnerAutPSL2 K hK hcard g * alpha =
    psl2FieldAut K sigma at hnormalized
  rw [map_inv]
  calc
    (pgl2InnerAutPSL2 K hK hcard g)⁻¹ * psl2FieldAut K sigma =
        (pgl2InnerAutPSL2 K hK hcard g)⁻¹ *
          (pgl2InnerAutPSL2 K hK hcard g * alpha) := by
      rw [hnormalized]
    _ = alpha := by group

end CFSG.GorensteinWalter
