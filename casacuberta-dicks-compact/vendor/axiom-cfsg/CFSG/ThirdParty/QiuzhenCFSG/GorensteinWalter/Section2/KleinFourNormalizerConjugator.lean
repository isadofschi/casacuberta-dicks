/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/KleinFourNormalizerConjugator.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CPrime
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourFixedAutomorphism
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.MinimalCounterexample
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.CentralizerSetupCentralInvolution
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.PreambleHSU
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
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
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Preorder.Finite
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
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import all CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Aligning an escaping Klein-four normalizer element

An element outside an overgroup that normalizes a fixed Klein four can be
adjusted inside that normalizer to send the distinguished involution to any
prescribed nontrivial, distinct element of the Klein four.
-/

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

private theorem kleinFour_mulAut_sq_apply_eq_mul
    {K : Type u} [Group K] [IsKleinFour K]
    (φ : MulAut K) (hφ2 : φ ^ 2 ≠ 1)
    (x : K) (hx1 : x ≠ 1) :
    φ (φ x) = x * φ x := by
  have hfix_none : ∀ y : K, y ≠ 1 → φ y ≠ y := by
    intro y hy hfix
    exact hφ2 (mulAut_sq_eq_one_of_fixed_ne_one φ hy hfix)
  have hφx1 : φ x ≠ 1 := by
    intro h
    apply hx1
    exact φ.injective (by simpa using h)
  have hφx_ne_x : φ x ≠ x := hfix_none x hx1
  have hφ2x1 : φ (φ x) ≠ 1 := by
    intro h
    apply hφx1
    exact φ.injective (by simpa using h)
  have hφ2x_ne_φx : φ (φ x) ≠ φ x := hfix_none (φ x) hφx1
  have hφ2x_ne_x : φ (φ x) ≠ x := by
    intro h
    let z : K := x * φ x
    have hz1 : z ≠ 1 := by
      intro hz
      have hφx_eq : φ x = x := by
        calc
          φ x = ((φ x)⁻¹)⁻¹ := by simp
          _ = x⁻¹ := by rw [← mul_eq_one_iff_eq_inv.mp hz]
          _ = x := IsKleinFour.inv_eq_self x
      exact hfix_none x hx1 hφx_eq
    have hφz : φ z = z := by
      calc
        φ z = φ (x * φ x) := rfl
        _ = φ x * φ (φ x) := map_mul φ x (φ x)
        _ = φ x * x := by rw [h]
        _ = x * φ x :=
          (IsKleinFour.isMulCommutative (G := K)).is_comm.comm (φ x) x
        _ = z := rfl
    exact hfix_none z hz1 hφz
  exact IsKleinFour.eq_mul_of_ne_all
    (x := x) (y := φ x) (z := φ (φ x))
    hx1 hφx1 hφx_ne_x.symm hφ2x1 hφ2x_ne_x hφ2x_ne_φx

private theorem kleinFour_mulAut_cube_eq_one
    {K : Type u} [Group K] [IsKleinFour K]
    (φ : MulAut K) (hφ2 : φ ^ 2 ≠ 1) :
    φ ^ 3 = 1 := by
  ext x
  by_cases hx1 : x = 1
  · subst x
    simp
  have hsq := kleinFour_mulAut_sq_apply_eq_mul φ hφ2 x hx1
  have hcomm :=
    (IsKleinFour.isMulCommutative (G := K)).is_comm.comm (φ x) x
  change φ (φ (φ x)) = x
  calc
    φ (φ (φ x)) = φ (x * φ x) := by rw [hsq]
    _ = φ x * φ (φ x) := map_mul φ x (φ x)
    _ = φ x * (x * φ x) := by rw [hsq]
    _ = x * (φ x * φ x) := by rw [← mul_assoc, hcomm, mul_assoc]
    _ = x := by rw [IsKleinFour.mul_self, mul_one]

/-- Align an escaping element of `N_G(V)` so that it conjugates the
distinguished involution to a prescribed other nonidentity element of `V`.
-/
public theorem exists_outside_normalizer_conjugating_t_to
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (A V : Subgroup G)
    (hHA : c.H ≤ A) (hVS : V ≤ (c.S : Subgroup G))
    (hV : IsKleinFour V)
    (hescape : ¬ Subgroup.normalizer (V : Set G) ≤ A)
    {s : G} (hsV : s ∈ V) (hs1 : s ≠ 1) (hst : s ≠ c.t)
    (htV : c.t ∈ V) :
    ∃ g : G, g ∈ Subgroup.normalizer (V : Set G) ∧ g ∉ A ∧
      g * c.t * g⁻¹ = s := by
  classical
  obtain ⟨g0, hg0N, hg0A⟩ := IsConcreteLE.not_le_iff_exists.mp hescape
  let s0 : G := g0 * c.t * g0⁻¹
  have hs0V : s0 ∈ V :=
    (Subgroup.mem_normalizer_iff.mp hg0N c.t).1 htV
  have hs01 : s0 ≠ 1 := by
    intro h
    apply c.t_involution.1
    calc
      c.t = g0⁻¹ * s0 * g0 := by dsimp [s0]; group
      _ = 1 := by rw [h]; simp
  have hs0t : s0 ≠ c.t := by
    intro h
    change g0 * c.t * g0⁻¹ = c.t at h
    apply hg0A
    apply hHA
    rw [c.H_eq_centralizer, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    calc
      g0 * c.t = (g0 * c.t * g0⁻¹) * g0 := by group
      _ = c.t * g0 := by rw [h]
  obtain ⟨e⟩ := c.dihedralEquiv
  by_cases hm : 2 ≤ c.m
  · by_cases hs0s : s0 = s
    · exact ⟨g0, hg0N, hg0A, hs0s⟩
    · have htz : c.t = zAmbient c.S e := by
        simpa [zAmbient, dCentral] using
          centralizerSetup_t_eq_dihedralCentralRotation c hm e
      obtain ⟨δ, hδS, hδN, hδfix, hδmove, _hδall⟩ :=
        exists_dihedral_transposition_of_kleinFour_le_sylow
          c.S hm e hVS hV
      have hδs0ne : δ * s0 * δ⁻¹ ≠ s0 :=
        hδmove V hVS hV s0 hs0V hs01 (by simpa [htz] using hs0t)
      have hδs0 : δ * s0 * δ⁻¹ = c.t * s0 := by
        apply kleinFour_action_fix_move V hV htV hs0V
          c.t_involution.1 hs01 hs0t.symm hδN
        · simpa [htz] using hδfix
        · exact hδs0ne
      let tV : V := ⟨c.t, htV⟩
      let s0V : V := ⟨s0, hs0V⟩
      let sV : V := ⟨s, hsV⟩
      have hsEq : s = c.t * s0 := by
        exact congrArg Subtype.val
          (IsKleinFour.eq_mul_of_ne_all
            (x := tV) (y := s0V) (z := sV)
            (by simpa [tV] using c.t_involution.1)
            (by simpa [s0V] using hs01)
            (by intro h; exact hs0t (congrArg Subtype.val h).symm)
            (by simpa [sV] using hs1)
            (by intro h; exact hst (congrArg Subtype.val h))
            (by intro h; exact hs0s (congrArg Subtype.val h).symm))
      have hδA : δ ∈ A := hHA (centralizerSetup_S_le_H c hδS)
      have hprodN : δ * g0 ∈ Subgroup.normalizer (V : Set G) :=
        (Subgroup.normalizer (V : Set G)).mul_mem hδN hg0N
      have hprodA : δ * g0 ∉ A := by
        intro h
        apply hg0A
        have := A.mul_mem (A.inv_mem hδA) h
        simpa using this
      refine ⟨δ * g0, hprodN, hprodA, ?_⟩
      calc
        (δ * g0) * c.t * (δ * g0)⁻¹ = δ * s0 * δ⁻¹ := by dsimp [s0]; group
        _ = c.t * s0 := hδs0
        _ = s := hsEq.symm
  · have hm1 : c.m = 1 := by
      have hmpos := c.one_le_m
      omega
    have hSK4 : IsKleinFour (c.S : Subgroup G) :=
      m1_sylow_isKleinFour c.S hm1 e
    have hVeq : V = (c.S : Subgroup G) := by
      apply le_antisymm hVS
      intro x hxS
      by_contra hxV
      have hne : (V : Set G) ≠ ((c.S : Subgroup G) : Set G) := by
        intro heq
        apply hxV
        change x ∈ (V : Set G)
        rw [heq]
        exact hxS
      have hlt : (V : Set G) ⊂ ((c.S : Subgroup G) : Set G) :=
        Set.ssubset_iff_subset_ne.mpr ⟨hVS, hne⟩
      have hcardlt := Set.Finite.card_lt_card
        (Set.toFinite ((c.S : Subgroup G) : Set G)) hlt
      have hcardlt' : Nat.card V < Nat.card (c.S : Subgroup G) := by
        simp at hcardlt
      rw [hV.card_four, hSK4.card_four] at hcardlt'
      omega
    subst V
    let S : Subgroup G := (c.S : Subgroup G)
    let : IsKleinFour S := by simpa [S] using hSK4
    have hcardS : Nat.card S = 4 := (inferInstance : IsKleinFour S).card_four
    have hcardG : 4 ≤ Nat.card G := by
      rw [← hcardS]
      exact Nat.card_le_card_of_injective _ S.subtype_injective
    have hsimple : IsSimpleGroup G := minimalCounterexample_isSimple hmin
    have hno2 : ¬ ∃ N : Subgroup G, N.Normal ∧ N.index = 2 := by
      rintro ⟨N, hNnormal, hNindex⟩
      rcases (haveI := hNnormal; hsimple.eq_bot_or_eq_top_of_normal N) with hNbot | hNtop
      · rw [hNbot, Subgroup.index_bot] at hNindex
        omega
      · rw [hNtop, Subgroup.index_top] at hNindex
        omega
    have hCprime : NormalizerContainsCPrime S :=
      (case1_no_index_two_fusion_and_normalizer hmin.1 hno2).2
        c.S S (by rfl) (inferInstance : IsKleinFour S)
    obtain ⟨n, hnN, hn2C⟩ :=
      (normalizerContainsCPrime_iff_exists S).mp hCprime
    let φ : MulAut S := S.normalizerMonoidHom ⟨n, hnN⟩
    have hφ2 : φ ^ 2 ≠ 1 := by
      intro hφ2'
      apply hn2C
      have hφ2eq : φ ^ 2 = S.normalizerMonoidHom (⟨n, hnN⟩ ^ 2) := by
        dsimp [φ]
        exact (map_pow S.normalizerMonoidHom ⟨n, hnN⟩ 2).symm
      rw [hφ2eq] at hφ2'
      have hker : ⟨n, hnN⟩ ^ 2 ∈ S.normalizerMonoidHom.ker := by
        rw [MonoidHom.mem_ker]
        exact hφ2'
      rw [Subgroup.normalizerMonoidHom_ker] at hker
      change n ^ 2 ∈ Subgroup.centralizer (S : Set G)
      rw [Subgroup.mem_subgroupOf] at hker
      exact hker
    have hφ1 : φ ≠ 1 := by
      intro hφ
      apply hφ2
      rw [hφ]
      simp
    by_cases hnA : n ∈ A
    · let s0S : S := ⟨s0, hs0V⟩
      let sS : S := ⟨s, hsV⟩
      obtain ⟨k, hk⟩ := kleinFour_aut_orbit_all φ hφ1 hφ2
        s0S sS (by simpa [s0S] using hs01) (by simpa [sS] using hs1)
      have hpow := normalizerMonoidHom_pow_apply S n hnN k s0S
      have hconj : n ^ k * s0 * (n ^ k)⁻¹ = s :=
        congrArg Subtype.val (hpow.symm.trans hk)
      have hnkN : n ^ k ∈ Subgroup.normalizer (S : Set G) :=
        (Subgroup.normalizer (S : Set G)).pow_mem hnN k
      have hnkA : n ^ k ∈ A := A.pow_mem hnA k
      have hprodN : n ^ k * g0 ∈ Subgroup.normalizer (S : Set G) :=
        (Subgroup.normalizer (S : Set G)).mul_mem hnkN hg0N
      have hprodA : n ^ k * g0 ∉ A := by
        intro h
        apply hg0A
        have := A.mul_mem (A.inv_mem hnkA) h
        simpa using this
      refine ⟨n ^ k * g0, hprodN, hprodA, ?_⟩
      calc
        (n ^ k * g0) * c.t * (n ^ k * g0)⁻¹ =
            n ^ k * s0 * (n ^ k)⁻¹ := by dsimp [s0]; group
        _ = s := hconj
    · let tS : S := ⟨c.t, htV⟩
      let sS : S := ⟨s, hsV⟩
      have hφt1 : φ tS ≠ 1 := by simpa [tS] using c.t_involution.1
      have hφt_ne : φ tS ≠ tS := by
        intro hfix
        exact hφ2 (mulAut_sq_eq_one_of_fixed_ne_one φ
          (by simpa [tS] using c.t_involution.1) hfix)
      by_cases hφts : φ tS = sS
      · refine ⟨n, hnN, hnA, ?_⟩
        have happly := normalizerMonoidHom_pow_apply S n hnN 1 tS
        have hEq := happly.symm.trans (by simpa [φ] using hφts)
        simpa using congrArg Subtype.val hEq
      · have hφ2ts : φ (φ tS) = sS := by
          have hsq := kleinFour_mulAut_sq_apply_eq_mul φ hφ2 tS
            (by simpa [tS] using c.t_involution.1)
          have hsEq : sS = tS * φ tS :=
            IsKleinFour.eq_mul_of_ne_all
              (x := tS) (y := φ tS) (z := sS)
              (by simpa [tS] using c.t_involution.1)
              hφt1 hφt_ne.symm
              (by simpa [sS] using hs1)
              (by intro h; exact hst (congrArg Subtype.val h))
              (by intro h; exact hφts h.symm)
          exact hsq.trans hsEq.symm
        have hn2N : n ^ 2 ∈ Subgroup.normalizer (S : Set G) :=
          (Subgroup.normalizer (S : Set G)).pow_mem hnN 2
        have hn2A : n ^ 2 ∉ A := by
          intro hn2A
          have hφ3 : φ ^ 3 = 1 :=
            kleinFour_mulAut_cube_eq_one φ hφ2
          have hn3C : n ^ 3 ∈ Subgroup.centralizer (S : Set G) := by
            have hmap : S.normalizerMonoidHom (⟨n, hnN⟩ ^ 3) = 1 := by
              rw [map_pow]
              exact hφ3
            have hker : ⟨n, hnN⟩ ^ 3 ∈ S.normalizerMonoidHom.ker := by
              rw [MonoidHom.mem_ker]
              exact hmap
            rw [Subgroup.normalizerMonoidHom_ker] at hker
            change n ^ 3 ∈ Subgroup.centralizer (S : Set G)
            rw [Subgroup.mem_subgroupOf] at hker
            exact hker
          have hn3A : n ^ 3 ∈ A := by
            apply hHA
            rw [c.H_eq_centralizer, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
            have hn3comm := Subgroup.mem_centralizer_iff.mp hn3C c.t htV
            exact hn3comm.symm
          apply hnA
          have := A.mul_mem hn3A (A.inv_mem hn2A)
          simpa [pow_succ] using this
        refine ⟨n ^ 2, hn2N, hn2A, ?_⟩
        have happly := normalizerMonoidHom_pow_apply S n hnN 2 tS
        have hφpow : (φ ^ 2) tS = sS := by
          simpa [pow_two] using hφ2ts
        have hEq := happly.symm.trans hφpow
        exact congrArg Subtype.val hEq

end CFSG.GorensteinWalter
