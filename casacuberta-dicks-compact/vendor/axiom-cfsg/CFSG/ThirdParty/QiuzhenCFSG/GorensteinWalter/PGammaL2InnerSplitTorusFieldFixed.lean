/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGammaL2InnerSplitTorusFieldFixed.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.FiniteFieldFixedSubfieldSquare
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DeterminantSquare
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2FullSplitTorus
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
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
public import Mathlib.Data.Nat.Factorization.Basic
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
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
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
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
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
public import Mathlib.RingTheory.AdjoinRoot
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
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Inner split-torus subgroups fixed by a field automorphism

Inside the derived `PSL₂` layer, the split-torus parameter is a square.  For
an odd prime-order coefficient automorphism, square-class descent therefore
halves the full fixed split-torus bound.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open Matrix
open scoped MatrixGroups

universe u

/-- A subgroup of the standard split torus that lies in the derived `PSL₂`
layer and is centralized by a pure odd-prime coefficient automorphism has
order dividing half the unit order of the fixed subfield. -/
public theorem pGammaL2_pureField_innerSplitTorus_fixedSubfield
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (sigma : K ≃+* K) (p : ℕ) (hp : p.Prime) (hpodd : Odd p)
    (hord : orderOf sigma = p)
    (A : Subgroup (PGL2 K))
    (hAtorus : A ≤ (pGammaL2FullSplitTorus K).range)
    (hAinner : A ≤ commutator (PGL2 K))
    (hcomm : ∀ x : PGL2 K, x ∈ A →
      Commute (SemidirectProduct.inr sigma : PGammaL2 K)
        (SemidirectProduct.inl x)) :
    let R := FixedPoints.subfield (Subgroup.zpowers sigma) K
    Nat.card A ∣ (Nat.card R - 1) / 2 := by
  classical
  let R := FixedPoints.subfield (Subgroup.zpowers sigma) K
  let B : Subgroup Kˣ := A.comap (pGammaL2FullSplitTorus K)
  have hBmap : B.map (pGammaL2FullSplitTorus K) = A := by
    apply le_antisymm
    · exact Subgroup.map_comap_le _ _
    · intro x hx
      rcases hAtorus hx with ⟨a, ha⟩
      exact Subgroup.mem_map.mpr ⟨a, by simpa [B, ha] using hx, ha⟩
  have hBcard : Nat.card B = Nat.card A := by
    rw [← hBmap]
    exact (Subgroup.card_map_of_injective (K := B)
      (pGammaL2FullSplitTorus_injective K)).symm
  have hfixed : ∀ a : Kˣ, a ∈ B → Units.map sigma.toRingHom a = a := by
    intro a ha
    apply pGammaL2FullSplitTorus_fixed K sigma a
    apply hcomm (pGammaL2FullSplitTorus K a)
    exact ha
  let g : B →* Rˣ :=
    { toFun := fun a => Units.mk0
        (⟨((a : Kˣ) : K), by
          change ((a : Kˣ) : K) ∈ MulAction.fixedPoints (Subgroup.zpowers sigma) K
          rw [MulAction.mem_fixedPoints]
          intro tau
          rcases Subgroup.mem_zpowers_iff.mp tau.2 with ⟨z, hz⟩
          have haFix : ((a : Kˣ) : K) ∈ MulAction.fixedBy K sigma := by
            change sigma ((a : Kˣ) : K) = ((a : Kˣ) : K)
            exact congrArg Units.val (hfixed (a : Kˣ) a.2)
          change (tau : K ≃+* K) ((a : Kˣ) : K) = ((a : Kˣ) : K)
          rw [← hz]
          exact MulAction.mem_fixedBy_zpow haFix z⟩)
        (by
          intro h0
          exact (a : Kˣ).ne_zero (congrArg Subtype.val h0))
      map_one' := by apply Units.ext; rfl
      map_mul' := by intro a b; apply Units.ext; rfl }
  have hginj : Function.Injective g := by
    intro a b hab
    apply Subtype.ext
    apply Units.ext
    exact congrArg (fun x : Rˣ => ((x : R) : K)) hab
  let Sq : Subgroup Rˣ := (powMonoidHom 2).range
  have hgSq : ∀ a : B, g a ∈ Sq := by
    intro a
    have haJ : pGammaL2FullSplitTorus K (a : Kˣ) ∈
        commutator (PGL2 K) := hAinner a.2
    have haPSL : pGammaL2FullSplitTorus K (a : Kˣ) ∈
        (Matrix.ProjectiveSpecialLinearGroup.toPGL
          (n := Fin 2) (R := K)).range := by
      rw [← pgl2_commutator_eq_psl2_range_of_card_gt_three K hK hcard]
      exact haJ
    have haSquareK : IsSquare (((a : Kˣ) : K)) := by
      have hm := (pgl2_mk_mem_psl2_range_iff_det_isSquare
        (pGammaL2FullSplitTorusGL K (a : Kˣ))).mp haPSL
      simpa [pGammaL2FullSplitTorusGL, Matrix.det_diagonal,
        Fin.prod_univ_two] using hm
    have haSquareR : IsSquare ((g a : Rˣ) : R) :=
      (fixedSubfield_isSquare_iff K sigma p hp hpodd hord (g a : R)).mp
        (by simpa [g] using haSquareK)
    rcases haSquareR with ⟨y, hy⟩
    have hy0 : y ≠ 0 := by
      intro hy0
      have hg0 : ((g a : Rˣ) : R) = 0 := by rw [hy, hy0]; simp
      exact (g a).ne_zero hg0
    let yu : Rˣ := Units.mk0 y hy0
    refine ⟨yu, ?_⟩
    apply Units.ext
    simpa [yu, pow_two] using hy.symm
  let gSq : B →* Sq := g.codRestrict Sq hgSq
  have hginjSq : Function.Injective gSq := by
    intro a b hab
    apply hginj
    exact congrArg Subtype.val hab
  have hdvd : Nat.card B ∣ Nat.card Sq :=
    Subgroup.card_dvd_of_injective gSq hginjSq
  have hRodd : Odd (Nat.card R) := by
    rcases hK with ⟨q, n, hq, hqodd, hn, hKcard⟩
    let : Fintype K := Fintype.ofFinite K
    let : Fact q.Prime := ⟨hq⟩
    have hcharK : CharP K q := charP_of_card_eq_prime_pow (by
      rw [← Nat.card_eq_fintype_card]
      exact hKcard)
    let : CharP K q := hcharK
    let : Fintype R := Fintype.ofFinite R
    let : CharP R q := Subfield.charP R q
    rcases FiniteField.card R q with ⟨nR, _hq, hRcard⟩
    rw [Nat.card_eq_fintype_card, hRcard]
    exact hqodd.pow
  have hSqcard : Nat.card Sq = (Nat.card R - 1) / 2 := by
    rw [show Sq = (powMonoidHom 2 : Rˣ →* Rˣ).range by rfl]
    rw [IsCyclic.card_powMonoidHom_range, Nat.card_units]
    have h2dvd : 2 ∣ Nat.card R - 1 := by
      rcases hRodd with ⟨k, hk⟩
      refine ⟨k, ?_⟩
      omega
    rw [Nat.gcd_eq_right_iff_dvd.mpr h2dvd]
  rw [hBcard, hSqcard] at hdvd
  exact hdvd

end CFSG.GorensteinWalter
