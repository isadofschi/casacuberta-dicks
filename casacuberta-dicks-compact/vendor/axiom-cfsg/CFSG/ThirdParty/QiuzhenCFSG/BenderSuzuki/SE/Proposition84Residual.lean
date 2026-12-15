/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Proposition84Residual.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.CentralizerControl
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Residual and Sylow infrastructure for Proposition 8.4

This file contains the functorial `2`-residual facts used in the proper
predecessor step of Proposition 8.4.  They are independent of the action
argument and of the odd-order normalizer calculation.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1

universe u

/-- The subgroup generated by all Sylow `2`-subgroups is characteristic.
Every automorphism permutes the Sylow `2`-subgroups, so it preserves their
supremum. -/
public theorem twoPrimeResidual_characteristic
    {G : Type u} [Group G] [Finite G] :
    (twoPrimeResidual G).Characteristic := by
  rw [Subgroup.characteristic_iff_map_le]
  intro e
  rw [twoPrimeResidual, Subgroup.map_iSup]
  apply iSup_le
  intro P
  let Pe : Sylow 2 G :=
    Sylow.mapSurjective (f := e.toMonoidHom) e.surjective P
  change (Pe : Subgroup G) ≤
    ⨆ Q : Sylow 2 G, (Q : Subgroup G)
  exact le_iSup (fun Q : Sylow 2 G => (Q : Subgroup G)) Pe

/-- The cyclic subgroup generated by an involution is a `2`-group. -/
public theorem isPGroup_two_zpowers_of_isInvolution
    {G : Type u} [Group G] [Finite G] {t : G}
    (ht : IsInvolution t) : IsPGroup 2 (Subgroup.zpowers t) := by
  have horder : orderOf t = 2 :=
    (orderOf_eq_prime_iff).2 ⟨ht.sq_eq_one, ht.ne_one⟩
  apply IsPGroup.of_card (p := 2) (G := Subgroup.zpowers t) (n := 1)
  simp [Nat.card_zpowers, horder]

/-- Every `2`-subgroup lies in the subgroup generated by the Sylow
`2`-subgroups. -/
public theorem isPGroup_le_twoPrimeResidual
    {G : Type u} [Group G] [Finite G] {P : Subgroup G}
    (hP : IsPGroup 2 P) : P ≤ twoPrimeResidual G := by
  obtain ⟨S, hPS⟩ := hP.exists_le_sylow
  exact hPS.trans (le_iSup (fun Q : Sylow 2 G => (Q : Subgroup G)) S)

/-- A homomorphic image of the `2`-residual lies in the `2`-residual. -/
public theorem twoPrimeResidual_map_le
    {G H : Type u} [Group G] [Group H] [Finite G] [Finite H]
    (f : G →* H) :
    (twoPrimeResidual G).map f ≤ twoPrimeResidual H := by
  rw [twoPrimeResidual, Subgroup.map_iSup]
  apply iSup_le
  intro P
  exact isPGroup_le_twoPrimeResidual (P.isPGroup.map f)

/-- The subgroup generated by all Sylow `2`-subgroups is itself generated by
its Sylow `2`-subgroups. -/
public theorem twoPrimeResidual_self_eq_top
    {G : Type u} [Group G] [Finite G] :
    twoPrimeResidual (twoPrimeResidual G) = ⊤ := by
  let R : Subgroup G := twoPrimeResidual G
  have hRle : R ≤ (twoPrimeResidual R).map R.subtype := by
    change twoPrimeResidual G ≤ (twoPrimeResidual R).map R.subtype
    rw [twoPrimeResidual]
    apply iSup_le
    intro S
    have hSR : (S : Subgroup G) ≤ R :=
      le_iSup (fun T : Sylow 2 G => (T : Subgroup G)) S
    have hSp : IsPGroup 2 (S.subgroupOf R) :=
      S.isPGroup.of_equiv (Subgroup.subgroupOfEquivOfLe hSR).symm
    have hSres : S.subgroupOf R ≤ twoPrimeResidual R :=
      isPGroup_le_twoPrimeResidual hSp
    intro x hx
    let xR : R := ⟨x, hSR hx⟩
    exact ⟨xR, hSres hx, rfl⟩
  apply top_unique
  intro x _hx
  have hxmap : (x : G) ∈ (twoPrimeResidual R).map R.subtype :=
    hRle x.property
  rcases hxmap with ⟨y, hy, hxy⟩
  have hyx : y = x := Subtype.ext hxy
  simpa [hyx] using hy

/-- The embedded `2`-residual of a centralizer is contained in that
centralizer. -/
public theorem centralizerTwoPrimeResidual_le_ambientCentralizer
    {X : Type u} [Group X] (Y : Subgroup X) :
    centralizerTwoPrimeResidual Y ≤ Subgroup.centralizer (Y : Set X) := by
  dsimp [centralizerTwoPrimeResidual]
  exact Subgroup.map_subtype_le _

/-- Normalizing a subgroup also normalizes its centralizer. -/
public theorem normalizer_le_normalizer_centralizer
    {X : Type u} [Group X] (Y : Subgroup X) :
    Subgroup.normalizer (Y : Set X) ≤
      Subgroup.normalizer
        (Subgroup.centralizer (Y : Set X) : Set X) := by
  intro n hn
  rw [Subgroup.mem_normalizer_iff] at hn ⊢
  intro c
  constructor
  · intro hc
    rw [Subgroup.mem_centralizer_iff] at hc ⊢
    intro y hy
    have hy' : n⁻¹ * y * n ∈ Y := by
      simpa using
        (hn (n⁻¹ * y * n)).mpr (by simpa [mul_assoc] using hy)
    have hcomm := hc (n⁻¹ * y * n) hy'
    have h := congrArg (fun z : X => n * z * n⁻¹) hcomm
    simpa [mul_assoc] using h
  · intro hc
    rw [Subgroup.mem_centralizer_iff] at hc ⊢
    intro y hy
    have hy' : n * y * n⁻¹ ∈ Y := (hn y).mp hy
    have hcomm := hc (n * y * n⁻¹) hy'
    have h := congrArg (fun z : X => n⁻¹ * z * n) hcomm
    simpa [mul_assoc] using h

/-- The embedded `2`-residual of `C_X(Y)` is normal in `N_X(Y)`.
The proof uses characteristicity inside the centralizer and the conjugation
automorphism induced by each element of the normalizer. -/
public theorem centralizerTwoPrimeResidual_normal_in_normalizer
    {X : Type u} [Group X] [Finite X] (Y : Subgroup X) :
    ((centralizerTwoPrimeResidual Y).subgroupOf
      (Subgroup.normalizer (Y : Set X))).Normal := by
  let C : Subgroup X := Subgroup.centralizer (Y : Set X)
  let N : Subgroup X := Subgroup.normalizer (Y : Set X)
  let F : Subgroup X := centralizerTwoPrimeResidual Y
  have hC_le_N : C ≤ N := centralizer_le_normalizer Y
  have hF_le_N : F ≤ N :=
    (centralizerTwoPrimeResidual_le_ambientCentralizer Y).trans hC_le_N
  rw [Subgroup.normal_subgroupOf_iff hF_le_N]
  intro f n hf hn
  have hnC : n ∈ Subgroup.normalizer (C : Set X) := by
    exact normalizer_le_normalizer_centralizer Y hn
  rcases hf with ⟨c, hc, rfl⟩
  let nc : Subgroup.normalizer (C : Set X) := ⟨n, hnC⟩
  let e : C ≃* C := C.normalizerMonoidHom nc
  have hfixed :
      Subgroup.comap e.toMonoidHom (twoPrimeResidual C) =
        twoPrimeResidual C :=
    twoPrimeResidual_characteristic.fixed e
  have hc' : c ∈ Subgroup.comap e.toMonoidHom (twoPrimeResidual C) := by
    rw [hfixed]
    exact hc
  change n * (c : X) * n⁻¹ ∈
    (twoPrimeResidual C).map C.subtype
  refine ⟨e c, hc', ?_⟩
  simp [e, nc, Subgroup.normalizerMonoidHom_apply_apply_coe]

/-- Enlarging the centralized subgroup shrinks its embedded
`2`-residual. -/
public theorem centralizerTwoPrimeResidual_mono
    {X : Type u} [Group X] [Finite X]
    {Y₀ Y : Subgroup X} (hY : Y₀ ≤ Y) :
    centralizerTwoPrimeResidual Y ≤ centralizerTwoPrimeResidual Y₀ := by
  let C : Subgroup X := Subgroup.centralizer (Y : Set X)
  let C₀ : Subgroup X := Subgroup.centralizer (Y₀ : Set X)
  have hC : C ≤ C₀ := Subgroup.centralizer_le hY
  let i : C →* C₀ := Subgroup.inclusion hC
  have hres : (twoPrimeResidual C).map i ≤ twoPrimeResidual C₀ :=
    twoPrimeResidual_map_le i
  dsimp [centralizerTwoPrimeResidual]
  intro x hx
  rw [Subgroup.mem_map] at hx ⊢
  rcases hx with ⟨z, hz, rfl⟩
  refine ⟨i z, hres ?_, rfl⟩
  exact ⟨z, hz, rfl⟩

/-- The part of a `2`-subgroup centralizing `Y` lies in
`O^{2'}(C_X(Y))`. -/
public theorem inf_centralizer_le_centralizerTwoPrimeResidual
    {X : Type u} [Group X] [Finite X]
    {P Y : Subgroup X} (hP : IsPGroup 2 P) :
    P ⊓ Subgroup.centralizer (Y : Set X) ≤
      centralizerTwoPrimeResidual Y := by
  let C : Subgroup X := Subgroup.centralizer (Y : Set X)
  let Q : Subgroup C := (P ⊓ C).subgroupOf C
  have hQp : IsPGroup 2 Q := by
    let f : Q →* P :=
      { toFun := fun q => ⟨(q : X), q.property.1⟩
        map_one' := rfl
        map_mul' := fun _ _ => rfl }
    exact hP.of_injective f (by
      intro a b hab
      apply Subtype.ext
      apply Subtype.ext
      exact congrArg (fun z : P => (z : X)) hab)
  have hQres : Q ≤ twoPrimeResidual C :=
    isPGroup_le_twoPrimeResidual hQp
  intro x hx
  change x ∈ (twoPrimeResidual C).map C.subtype
  rw [Subgroup.mem_map]
  let xc : C := ⟨x, hx.2⟩
  refine ⟨xc, hQres ?_, rfl⟩
  exact hx

/-- An involution centralizing `Y`, together with all of its powers, lies in
the embedded `2`-residual of `C_X(Y)`. -/
public theorem zpowers_le_centralizerTwoPrimeResidual_of_isInvolution
    {X : Type u} [Group X] [Finite X] (Y : Subgroup X) {t : X}
    (ht : IsInvolution t)
    (htC : t ∈ Subgroup.centralizer (Y : Set X)) :
    Subgroup.zpowers t ≤ centralizerTwoPrimeResidual Y := by
  have hP : IsPGroup 2 (Subgroup.zpowers t) :=
    isPGroup_two_zpowers_of_isInvolution ht
  have hA_le_C : Subgroup.zpowers t ≤
      Subgroup.centralizer (Y : Set X) := by
    rw [Subgroup.zpowers_le]
    exact htC
  intro x hx
  exact inf_centralizer_le_centralizerTwoPrimeResidual hP ⟨hx, hA_le_C hx⟩

/-- For a `2`-subgroup `P`, intersecting with the centralizer or with its
embedded `2`-residual gives the same subgroup. -/
public theorem inf_centralizer_eq_inf_centralizerTwoPrimeResidual
    {X : Type u} [Group X] [Finite X]
    {P Y : Subgroup X} (hP : IsPGroup 2 P) :
    P ⊓ Subgroup.centralizer (Y : Set X) =
      P ⊓ centralizerTwoPrimeResidual Y := by
  apply le_antisymm
  · intro x hx
    exact ⟨hx.1, inf_centralizer_le_centralizerTwoPrimeResidual hP hx⟩
  · intro x hx
    exact ⟨hx.1, centralizerTwoPrimeResidual_le_ambientCentralizer Y hx.2⟩

end CFSG.BenderSuzuki
