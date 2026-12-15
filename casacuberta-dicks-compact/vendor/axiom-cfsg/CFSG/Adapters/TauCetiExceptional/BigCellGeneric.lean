/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/BigCellGeneric.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellOp
public import CFSG.Adapters.TauCetiExceptional.BigCellPeel
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Sparse
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint MvPolynomial

variable (τ : Tag)

abbrev BigCellParam : Type := Fin (nPos τ) ⊕ Fin (nPos τ) ⊕ Fin τ.rank

@[expose] def charMonomial : MvPolynomial (BigCellParam τ) ℤ :=
  ∏ i, X (Sum.inr (Sum.inr i))

abbrev GenRing : Type := Localization.Away (charMonomial τ)

@[expose] def genCm (j : Fin (nPos τ)) : GenRing τ :=
  algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ) (X (Sum.inl j))

@[expose] def genCp (j : Fin (nPos τ)) : GenRing τ :=
  algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ) (X (Sum.inr (Sum.inl j)))

theorem isUnit_genA (k : Fin τ.rank) :
    IsUnit (algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ)
      (X (Sum.inr (Sum.inr k)))) :=
  IsLocalization.Away.isUnit_of_dvd (x := charMonomial τ) (by
    rw [charMonomial]
    exact Finset.dvd_prod_of_mem (fun i => X (Sum.inr (Sum.inr i))) (Finset.mem_univ k))

@[expose] def genA (k : Fin τ.rank) : (GenRing τ)ˣ :=
  (isUnit_genA τ k).unit

@[expose] def genMat
    : Matrix (Fin (nLab τ)) (Fin (nLab τ)) (GenRing τ) :=
  bigCellMat (genCm τ) (genA τ) (genCp τ)

theorem isUnit_bigCellDet_genMat
    : IsUnit (bigCellDet (genMat τ)) :=
  isUnit_bigCellDet_bigCellMat _ _ _

variable {τ}

theorem isUnit_eval₂Hom_charMonomial {K : Type} [CommRing K] (cm cp : Fin (nPos τ) → K)
    (a : Fin τ.rank → Kˣ) :
    IsUnit (eval₂Hom (Int.castRingHom K) (Sum.elim cm (Sum.elim cp fun k => (a k : K)))
      (charMonomial τ)) := by
  rw [charMonomial, map_prod]
  exact IsUnit.prod_univ_iff.2 fun k => by
    rw [eval₂Hom_X']
    exact (a k).isUnit

@[expose] def specialize {K : Type} [CommRing K] (cm : Fin (nPos τ) → K) (a : Fin τ.rank → Kˣ)
    (cp : Fin (nPos τ) → K) : GenRing τ →+* K :=
  IsLocalization.Away.lift (charMonomial τ) (isUnit_eval₂Hom_charMonomial cm cp a)

variable {K : Type} [CommRing K] (cm : Fin (nPos τ) → K) (a : Fin τ.rank → Kˣ)
  (cp : Fin (nPos τ) → K)

theorem specialize_algebraMap (p : MvPolynomial (BigCellParam τ) ℤ) :
    specialize cm a cp (algebraMap _ _ p) =
      eval₂Hom (Int.castRingHom K) (Sum.elim cm (Sum.elim cp fun k => (a k : K))) p :=
  IsLocalization.Away.lift_eq _ _ _

theorem specialize_genCm (j : Fin (nPos τ)) : specialize cm a cp (genCm τ j) = cm j := by
  rw [genCm, specialize_algebraMap, eval₂Hom_X']
  rfl

theorem specialize_genCp (j : Fin (nPos τ)) : specialize cm a cp (genCp τ j) = cp j := by
  rw [genCp, specialize_algebraMap, eval₂Hom_X']
  rfl

theorem specialize_genA (k : Fin τ.rank) :
    Units.map (specialize cm a cp).toMonoidHom (genA τ k) = a k := by
  refine Units.ext ?_
  change specialize cm a cp (algebraMap _ _ (X (Sum.inr (Sum.inr k)))) = _
  rw [specialize_algebraMap, eval₂Hom_X']
  rfl

theorem mapMatrix_specialize_genMat :
    (specialize cm a cp).mapMatrix (genMat τ) = bigCellMat cm a cp := by
  rw [genMat, mapMatrix_bigCellMat]
  have h1 : (fun j => specialize cm a cp (genCm τ j)) = cm := funext (specialize_genCm cm a cp)
  have h2 : (fun k => Units.map (specialize cm a cp).toMonoidHom (genA τ k)) = a :=
    funext (specialize_genA cm a cp)
  have h3 : (fun j => specialize cm a cp (genCp τ j)) = cp := funext (specialize_genCp cm a cp)
  rw [h1, h2, h3]

theorem integralIn_canonicalRep
    {R : Type} [CommRing R] (S : Subring R) (w : WeylGroup τ) :
    IntegralIn S (canonicalRep (coxeterSystem τ) R w : Module.End R (RootModule τ R)) :=
  integralIn_of_baseChange S (baseChange_canonicalRep (Int.castRingHom R) w)

theorem integralIn_canonicalRep_inv
    {R : Type} [CommRing R] (S : Subring R) (w : WeylGroup τ) :
    IntegralIn S (((canonicalRep (coxeterSystem τ) R w)⁻¹ : (Module.End R (RootModule τ R))ˣ) :
      Module.End R (RootModule τ R)) :=
  integralIn_of_baseChange S
    (BaseChange.units_inv (baseChange_canonicalRep (Int.castRingHom R) w))

theorem coe_genA (k : Fin τ.rank) :
    (genA τ k : GenRing τ) =
      algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ) (X (Sum.inr (Sum.inr k))) :=
  IsUnit.unit_spec _

theorem eq_top_of_mem_gen (T : Subring (GenRing τ)) (hcm : ∀ j, genCm τ j ∈ T)
    (hcp : ∀ j, genCp τ j ∈ T)
    (ha : ∀ k, (genA τ k : GenRing τ) ∈ T ∧ (((genA τ k)⁻¹ : (GenRing τ)ˣ) : GenRing τ) ∈ T) :
    T = ⊤ := by
  have hpoly : ∀ q : MvPolynomial (BigCellParam τ) ℤ,
      algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ) q ∈ T := by
    intro q
    induction q using MvPolynomial.induction_on with
    | C z =>
      rw [show (C z : MvPolynomial (BigCellParam τ) ℤ) = (z : MvPolynomial (BigCellParam τ) ℤ)
        from eq_intCast C z, map_intCast]
      exact intCast_mem T z
    | add p q hp hq =>
      rw [map_add]
      exact T.add_mem hp hq
    | mul_X p v hp =>
      rw [map_mul]
      refine T.mul_mem hp ?_
      rcases v with j | j | k
      · exact hcm j
      · exact hcp j
      · rw [← coe_genA]
        exact (ha k).1
  have hM : algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ) (charMonomial τ) *
      ∏ k, (((genA τ k)⁻¹ : (GenRing τ)ˣ) : GenRing τ) = 1 := by
    have hMp : algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ) (charMonomial τ) =
        ∏ k, (genA τ k : GenRing τ) := by
      simp only [coe_genA]
      exact map_prod (algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ))
        (fun i => X (Sum.inr (Sum.inr i))) Finset.univ
    rw [hMp, ← Finset.prod_mul_distrib]
    exact Finset.prod_eq_one fun k _ => Units.mul_inv _
  rw [eq_top_iff]
  intro x _
  obtain ⟨n, p, hp⟩ := IsLocalization.Away.surj (charMonomial τ) x
  have hx : x = algebraMap (MvPolynomial (BigCellParam τ) ℤ) (GenRing τ) p *
      (∏ k, (((genA τ k)⁻¹ : (GenRing τ)ˣ) : GenRing τ)) ^ n := by
    rw [← hp, mul_assoc, ← mul_pow, hM, one_pow, mul_one]
  rw [hx]
  exact T.mul_mem (hpoly p) (T.pow_mem (T.prod_mem fun k _ => (ha k).2) n)

theorem eq_top_of_genMat
    (T : Subring (GenRing τ)) (hT : ∀ i j, genMat τ i j ∈ T)
    (hinv : ∃ y ∈ T, y * bigCellDet (genMat τ) = 1) : T = ⊤ := by
  have hmem := (isLDU_bigCellMat (genCm τ) (genA τ) (genCp τ)).mem T hT hinv
  have hcp : ∀ j, genCp τ j ∈ T := mem_of_integralIn_prod_ofFn_pinnedX T (posRootEnum τ)
    (posRootEnum_injective τ) (posRootEnum_pos τ) (genCp τ) fun i j => (hmem i).2.2.2 j
  have hl : IntegralIn T (((nLong (GenRing τ))⁻¹ * uProd (GenRing τ) (genCm τ) *
      nLong (GenRing τ) : (Module.End (GenRing τ) (RootModule τ (GenRing τ)))ˣ) :
        Module.End (GenRing τ) (RootModule τ (GenRing τ))) := fun i j => (hmem j).2.2.1 i
  have hu : IntegralIn T (uProd (GenRing τ) (genCm τ) :
      Module.End (GenRing τ) (RootModule τ (GenRing τ))) := by
    have e : uProd (GenRing τ) (genCm τ) = nLong (GenRing τ) *
        ((nLong (GenRing τ))⁻¹ * uProd (GenRing τ) (genCm τ) * nLong (GenRing τ)) *
          (nLong (GenRing τ))⁻¹ := by group
    rw [e, Units.val_mul, Units.val_mul]
    exact ((integralIn_canonicalRep T _).mul hl).mul (integralIn_canonicalRep_inv T _)
  have hcm : ∀ j, genCm τ j ∈ T := mem_of_integralIn_prod_ofFn_pinnedX T (posRootEnum τ)
    (posRootEnum_injective τ) (posRootEnum_pos τ) (genCm τ) hu
  have ha : ∀ k, (genA τ k : GenRing τ) ∈ T ∧ (((genA τ k)⁻¹ : (GenRing τ)ˣ) : GenRing τ) ∈ T := by
    intro k
    obtain ⟨⟨y, hy, hyd⟩, hd, -, -⟩ :=
      hmem (posEquiv τ (Sum.inr ⟨Pi.single k 1, isRoot_single τ k⟩))
    rw [charDiag_simple] at hyd hd
    refine ⟨hd, ?_⟩
    have e : y = (((genA τ k)⁻¹ : (GenRing τ)ˣ) : GenRing τ) := by
      calc y = y * ((genA τ k : GenRing τ) * (((genA τ k)⁻¹ : (GenRing τ)ˣ) : GenRing τ)) := by
            rw [Units.mul_inv, mul_one]
        _ = y * (genA τ k : GenRing τ) * (((genA τ k)⁻¹ : (GenRing τ)ˣ) : GenRing τ) := by ring
        _ = _ := by rw [hyd, one_mul]
    rw [← e]
    exact hy
  exact eq_top_of_mem_gen T hcm hcp ha

end CFSG.TauCetiBridge.BigCell
