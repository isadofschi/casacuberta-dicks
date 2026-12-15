/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/CatalogueSchreierLinearTwoAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InnerAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2Triple
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2RootGroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ProjectiveSemilinear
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
open scoped Pointwise

universe u

@[expose] def pslRangeEquiv (K : Type u) [Field K] :
    PSL2 K ≃* (Matrix.ProjectiveSpecialLinearGroup.toPGL (n := Fin 2) (R := K)).range :=
  MulEquiv.ofBijective Matrix.ProjectiveSpecialLinearGroup.toPGL.rangeRestrict
    ⟨fun _ _ h => Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
      (congrArg Subtype.val h), Matrix.ProjectiveSpecialLinearGroup.toPGL.rangeRestrict_surjective⟩

theorem pslRangeEquiv_coe (K : Type u) [Field K] (x : PSL2 K) :
    ((pslRangeEquiv K x : Matrix.ProjectiveSpecialLinearGroup.toPGL.range) : PGL2 K) =
      Matrix.ProjectiveSpecialLinearGroup.toPGL x := rfl

@[expose] def pglAction (K : Type u) [Field K] : PGL2 K →* MulAut (PSL2 K) := by
  let H := (Matrix.ProjectiveSpecialLinearGroup.toPGL (n := Fin 2) (R := K)).range
  let : H.Normal := pglPSLRange_normal K
  exact (MulAut.congr (pslRangeEquiv K).symm).toMonoidHom.comp
    (MulAut.conjNormal (H := H))

theorem toPGL_pglAction (K : Type u) [Field K] (g : PGL2 K) (x : PSL2 K) :
    Matrix.ProjectiveSpecialLinearGroup.toPGL (pglAction K g x) =
      g * Matrix.ProjectiveSpecialLinearGroup.toPGL x * g⁻¹ := by
  let H := (Matrix.ProjectiveSpecialLinearGroup.toPGL (n := Fin 2) (R := K)).range
  let : H.Normal := pglPSLRange_normal K
  let e : PSL2 K ≃* H := pslRangeEquiv K
  change ((e (pglAction K g x) : H) : PGL2 K) = _
  have he : e (pglAction K g x) = (MulAut.conjNormal (H := H) g) (e x) := by
    change e (e.symm ((MulAut.conjNormal (H := H) g) (e x))) = _
    exact e.apply_symm_apply _
  rw [he, MulAut.conjNormal_apply]
  rfl

theorem pglAction_toPGL (K : Type u) [Field K] (x : PSL2 K) :
    pglAction K (Matrix.ProjectiveSpecialLinearGroup.toPGL x) = MulAut.conj x := by
  ext y
  apply Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
  rw [toPGL_pglAction]
  simp [MulAut.conj_apply]

theorem pglAction_fieldAut (K : Type u) [Field K] (sigma : K ≃+* K) :
    (pglAction K).comp (((pgl2FieldAut K) sigma).toMonoidHom) =
      (MulAut.conj (psl2FieldAut K sigma)).toMonoidHom.comp (pglAction K) := by
  ext g x
  apply Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
  change Matrix.ProjectiveSpecialLinearGroup.toPGL
      (pglAction K ((pgl2FieldAut K) sigma g) x) =
    Matrix.ProjectiveSpecialLinearGroup.toPGL
      (MulAut.conj ((psl2FieldAut K) sigma) (pglAction K g) x)
  rw [toPGL_pglAction, MulAut.conj_apply]
  rw [← map_inv (psl2FieldAut K) sigma, MulAut.mul_apply, MulAut.mul_apply]
  symm
  change Matrix.ProjectiveSpecialLinearGroup.toPGL
      ((psl2FieldAut K) sigma (pglAction K g ((psl2FieldAut K) sigma⁻¹ x))) = _
  rw [psl2FieldAut_toPGL, toPGL_pglAction, psl2FieldAut_toPGL]
  simp

@[expose] def semilinearAction (K : Type u) [Field K] :
    PGammaL2 K →* MulAut (PSL2 K) :=
  SemidirectProduct.lift (pglAction K) (psl2FieldAut K) (pglAction_fieldAut K)

@[simp]
theorem semilinearAction_inl (K : Type u) [Field K] (g : PGL2 K) :
    semilinearAction K (SemidirectProduct.inl g) = pglAction K g := by
  simp [semilinearAction]

@[simp]
theorem semilinearAction_inr (K : Type u) [Field K] (sigma : K ≃+* K) :
    semilinearAction K (SemidirectProduct.inr sigma) = psl2FieldAut K sigma := by
  simp [semilinearAction]

theorem pglAction_eq_native (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K) :
    pglAction K = pgl2InnerAutPSL2 K hK hcard := by
  ext g x
  apply Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
  rw [toPGL_pglAction, toPGL_pgl2InnerAutPSL2_apply]

theorem semilinearAction_eq_native (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K) :
    semilinearAction K = pGammaL2ToMulAutPSL2 K hK hcard := by
  apply SemidirectProduct.hom_ext
  · ext g
    rw [MonoidHom.comp_apply, MonoidHom.comp_apply, semilinearAction_inl,
      pGammaL2ToMulAutPSL2_inl, pglAction_eq_native K hK hcard]
  · ext sigma
    rw [MonoidHom.comp_apply, MonoidHom.comp_apply, semilinearAction_inr,
      pGammaL2ToMulAutPSL2_inr]

theorem pglAction_projectiveLine
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime] (hKcard : Nat.card K = p ^ f)
    (g : PGL2 K) (x : PSL2ProjectiveLine K) :
    psl2MulAutProjectiveLine K hKcard (pglAction K g) x = g • x := by
  let e := psl2ProjectiveLineEquivSylow K hKcard
  let beta := pglAction K g
  let P : Sylow p (PSL2 K) := e x
  let P' : Sylow p (PSL2 K) := beta • P
  let Q : Sylow p (PSL2 K) := e (g • x)
  let B : Subgroup (PSL2 K) := MulAction.stabilizer (PSL2 K) (g • x)
  have hPfix {h : PSL2 K} (hh : h ∈ (P : Subgroup (PSL2 K))) : h • x = x := by
    apply MulAction.mem_stabilizer_iff.mp
    rw [psl2ProjectiveLineEquivSylow_stabilizer K hKcard]
    exact Subgroup.le_normalizer hh
  have hP'leB : (P' : Subgroup (PSL2 K)) ≤ B := by
    intro y hy
    rw [MulAction.mem_stabilizer_iff]
    change y ∈ (P : Subgroup (PSL2 K)).map beta.toMonoidHom at hy
    obtain ⟨h, hh, rfl⟩ := hy
    calc
      beta h • (g • x) =
          Matrix.ProjectiveSpecialLinearGroup.toPGL (beta h) • (g • x) :=
        (psl2ToPGL_smul (beta h) (g • x)).symm
      _ = (g * Matrix.ProjectiveSpecialLinearGroup.toPGL h * g⁻¹) • (g • x) := by
        rw [toPGL_pglAction]
      _ = g • (h • x) := by
        simp only [mul_smul, inv_smul_smul, psl2ToPGL_smul]
      _ = g • x := by rw [hPfix hh]
  have hBQ : B = Subgroup.normalizer (Q : Subgroup (PSL2 K)) :=
    psl2ProjectiveLineEquivSylow_stabilizer K hKcard (g • x)
  have hQleB : (Q : Subgroup (PSL2 K)) ≤ B := by
    rw [hBQ]
    exact Subgroup.le_normalizer
  have hQnormal : ((Q : Subgroup (PSL2 K)).subgroupOf B).Normal := by
    apply (Subgroup.normal_subgroupOf_iff_le_normalizer hQleB).2
    rw [hBQ]
  let QSyl : Sylow p B := Q.subtype hQleB
  let PSyl : Sylow p B := P'.subtype hP'leB
  have hQSylNormal : (QSyl : Subgroup B).Normal := hQnormal
  let : Unique (Sylow p B) := Sylow.unique_of_normal QSyl hQSylNormal
  have hP'eqQ : P' = Q := Sylow.subtype_injective (Subsingleton.elim PSyl QSyl)
  apply e.injective
  rw [psl2MulAutProjectiveLine_apply, Equiv.apply_symm_apply]
  exact hP'eqQ

end

end CFSG.ComponentClassification.CatalogueSchreierLinearTwo
