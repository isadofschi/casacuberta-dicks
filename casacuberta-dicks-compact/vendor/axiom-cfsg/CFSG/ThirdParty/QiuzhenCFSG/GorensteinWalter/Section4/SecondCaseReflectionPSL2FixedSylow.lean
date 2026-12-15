/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseReflectionPSL2FixedSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_8_27
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_8_3_split
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralOddRotationCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2DihedralSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2InvolutionFusion
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseReflection
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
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
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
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
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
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

open BenderSuzuki
open BenderSuzuki.External

/-!
# Section 4: the reflected torus node with a prescribed fixed Sylow subgroup

This module strengthens `secondCase_reflection_psl2_torus` by allowing the
reflection to be chosen inside a prescribed Sylow `2`-subgroup `P`, under
the hypothesis that `P` centralizes the distinguished involution `t`.

The mathematical core is the same reflected-torus decomposition as before.
Because `P ≤ C(t)`, the whole Sylow subgroup lies in the dihedral normalizer
`T ⊔ ⟨s⟩` of the cyclic torus containing `t`; since `P` is a noncyclic
dihedral `2`-group and `T` is cyclic, `P` contains an element outside `T`,
and every such element is a reflection inverting `T`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

private theorem odd_centralizer_le_torus_of_inverting_join_fixed
    {G : Type u} [Group G] [Finite G]
    (U : Subgroup G) (s w : G)
    (hsU : s ∈ U) (hsI : IsInvolution s)
    (hwU : w ∉ U) (hwsq : w * w = 1)
    (hwinv : ∀ x : G, x ∈ U → w * x * w⁻¹ = x⁻¹)
    (hnormalizer : ∀ R : Subgroup G, R ≤ U → R ≠ ⊥ →
      Subgroup.normalizer (R : Set G) = U ⊔ Subgroup.zpowers w)
    (X : Subgroup G) (hXodd : ∀ x : G, x ∈ X → Odd (orderOf x))
    (hXcent : X ≤ Subgroup.centralizer ({s} : Set G)) :
    X ≤ U := by
  intro x hx
  have hxcent : x ∈ Subgroup.centralizer ({s} : Set G) := hXcent hx
  let R : Subgroup G := Subgroup.zpowers s
  have hRleU : R ≤ U := Subgroup.zpowers_le.mpr hsU
  have hRne : R ≠ ⊥ := by
    intro hbot
    have hsR : s ∈ R := Subgroup.mem_zpowers s
    have hsbot : s ∈ (⊥ : Subgroup G) := by simpa [hbot] using hsR
    exact hsI.1 (Subgroup.mem_bot.mp hsbot)
  have hsingleton_subset_R : ({s} : Set G) ⊆ (R : Set G) := by
    intro y hy
    rw [Set.mem_singleton_iff.mp hy]
    exact Subgroup.mem_zpowers s
  have hxcentR : x ∈ Subgroup.centralizer (R : Set G) := by
    rw [Subgroup.mem_centralizer_iff] at hxcent ⊢
    intro y hy
    rcases Subgroup.mem_zpowers_iff.mp hy with ⟨n, rfl⟩
    have hcs : Commute x s := by
      have h : s * x = x * s := hxcent s (by simp)
      exact h.symm
    exact (hcs.zpow_right n).symm
  have hxN : x ∈ Subgroup.normalizer (R : Set G) :=
    (Subgroup.centralizer_le_normalizer (R : Set G)) hxcentR
  have hN : Subgroup.normalizer (R : Set G) = U ⊔ Subgroup.zpowers w :=
    hnormalizer R hRleU hRne
  have hxUw : x ∈ U ⊔ Subgroup.zpowers w := by
    rw [← hN]
    exact hxN
  rcases (mem_sup_zpowers_of_involution_inverts hwU hwsq hwinv).mp hxUw with
    ⟨u, hu, hx_or⟩
  rcases hx_or with hxu | hxuw
  · rw [hxu]
    exact hu
  · exfalso
    have hxodd : Odd (orderOf x) := hXodd x hx
    have hw_inv : w⁻¹ = w := inv_eq_of_mul_eq_one_right hwsq
    have hwuw : w * u * w = u⁻¹ := by
      calc
        w * u * w = (w * u * w⁻¹) * w * w := by
          rw [hw_inv]
          simp [mul_assoc, hwsq]
        _ = u⁻¹ * w * w := by rw [hwinv u hu]
        _ = u⁻¹ := by rw [mul_assoc, hwsq, mul_one]
    have hx2 : (u * w) ^ 2 = 1 := by
      rw [pow_two]
      calc
        (u * w) * (u * w) = u * (w * u * w) := by group
        _ = u * u⁻¹ := by rw [hwuw]
        _ = 1 := by simp
    have hord2 : orderOf (u * w) ∣ 2 :=
      orderOf_dvd_of_pow_eq_one (by simpa [hxuw] using hx2)
    have huw_ne : u * w ≠ 1 := by
      intro h1
      apply hwU
      have hw_eq : w = u⁻¹ := by
        calc
          w = u⁻¹ * (u * w) := by group
          _ = u⁻¹ * 1 := by rw [h1]
          _ = u⁻¹ := by simp
      simpa [hw_eq] using U.inv_mem hu
    have hord_eq : orderOf (u * w) = 2 :=
      orderOf_eq_prime (by simpa [hxuw] using hx2) huw_ne
    have h2dvd : 2 ∣ orderOf x := by
      rw [hxuw, hord_eq]
    exact hxodd.not_two_dvd_nat h2dvd

private lemma gcd_sub_one_two_of_odd_fixed (q : ℕ) (hq : Odd q) :
    Nat.gcd (q - 1) 2 = 2 := by
  have h2 : 2 ∣ q - 1 := by
    rcases hq with ⟨k, hk⟩
    use k
    omega
  exact Nat.dvd_antisymm (Nat.gcd_dvd_right _ _)
    (Nat.dvd_gcd h2 (dvd_refl 2))

private theorem centralizer_conj_mem_fixed
    {G : Type u} [Group G] (g t x : G)
    (hx : x ∈ Subgroup.centralizer ({g * t * g⁻¹} : Set G)) :
    g⁻¹ * x * g ∈ Subgroup.centralizer ({t} : Set G) := by
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hx ⊢
  have h' : g⁻¹ * (x * (g * t * g⁻¹)) * g =
      g⁻¹ * ((g * t * g⁻¹) * x) * g :=
    congrArg (fun z : G => g⁻¹ * z * g) hx
  simpa [mul_assoc] using h'

/-- The reflected-torus core with a fixed Sylow subgroup: given a reflected
cyclic torus `U` with involution `s₀` and reflecting involution `w`, the
conjugate torus containing `t` admits a reflection inside the prescribed
Sylow `P` whenever `P` centralizes `t`. -/
private theorem secondCase_fixedSylow_of_reflected_torus
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K))
    {P : Sylow 2 (PSL2 K)} {t : PSL2 K}
    (ht : IsInvolution t)
    (hPcent : (P : Subgroup (PSL2 K)) ≤
      Subgroup.centralizer ({t} : Set (PSL2 K)))
    (U : Subgroup (PSL2 K)) (w : PSL2 K)
    (hUcyc : IsCyclic U) (hUeven : 2 ∣ Nat.card U)
    (hwU : w ∉ U) (hwsq : w * w = 1)
    (hwinv : ∀ x : PSL2 K, x ∈ U → w * x * w⁻¹ = x⁻¹)
    (hnormalizer : ∀ R : Subgroup (PSL2 K), R ≤ U → R ≠ ⊥ →
      Subgroup.normalizer (R : Set (PSL2 K)) =
        U ⊔ Subgroup.zpowers w) :
    ∃ T : Subgroup (PSL2 K), ∃ s : PSL2 K,
      IsCyclic T ∧ t ∈ T ∧ s ∈ (P : Subgroup (PSL2 K)) ∧ s ∉ T ∧
      IsInvolution s ∧
      (P : Subgroup (PSL2 K)) ≤ T ⊔ Subgroup.zpowers s ∧
      Subgroup.normalizer (Subgroup.zpowers t : Set (PSL2 K)) =
        T ⊔ Subgroup.zpowers s ∧
      (∀ x : PSL2 K, x ∈ T → s * x * s⁻¹ = x⁻¹) ∧
      ∀ X : Subgroup (PSL2 K),
        (∀ x : PSL2 K, x ∈ X → Odd (orderOf x)) →
          X ≤ Subgroup.centralizer ({t} : Set (PSL2 K)) → X ≤ T := by
  classical
  let : Fintype U := Fintype.ofFinite U
  obtain ⟨sU, hsUord⟩ := exists_prime_orderOf_dvd_card' (G := U) 2 hUeven
  let s0 : PSL2 K := sU
  have hs0U : s0 ∈ U := sU.2
  have hs0ord : orderOf s0 = 2 := by
    have h := (orderOf_injective U.subtype U.subtype_injective sU).trans hsUord
    simpa [s0] using h
  have hs0I : IsInvolution s0 := by
    constructor
    · intro h
      have hord1 : orderOf s0 = 1 := by rw [h]; simp
      rw [hs0ord] at hord1
      norm_num at hord1
    · exact (orderOf_dvd_iff_pow_eq_one).mp (by rw [hs0ord])
  have hbase :
      ∀ X : Subgroup (PSL2 K),
        (∀ x : PSL2 K, x ∈ X → Odd (orderOf x)) →
          X ≤ Subgroup.centralizer ({s0} : Set (PSL2 K)) → X ≤ U :=
    fun X hXodd hXcent =>
      odd_centralizer_le_torus_of_inverting_join_fixed U s0 w
        hs0U hs0I hwU hwsq hwinv hnormalizer X hXodd hXcent
  obtain ⟨g, hgt⟩ :=
    psl2_involutions_conjugate_of_odd_prime_power K hK s0 t hs0I ht
  let T : Subgroup (PSL2 K) := U.map (MulAut.conj g).toMonoidHom
  let s : PSL2 K := g * w * g⁻¹
  have hTcyc : IsCyclic T := by
    let eU : U ≃* T := Subgroup.equivMapOfInjective U (MulAut.conj g).toMonoidHom
      (MulAut.conj g).injective
    exact (MulEquiv.isCyclic eU).mp hUcyc
  have hsI : IsInvolution s := by
    constructor
    · intro h
      apply hwU
      have hw1 : w = 1 := by
        calc
          w = g⁻¹ * (g * w * g⁻¹) * g := by group
          _ = g⁻¹ * 1 * g := by
            change g⁻¹ * s * g = g⁻¹ * 1 * g
            rw [h]
          _ = 1 := by simp
      rw [hw1]
      exact U.one_mem
    · calc
        (g * w * g⁻¹) ^ 2 = g * (w ^ 2) * g⁻¹ := by
          rw [pow_two]
          calc
            (g * w * g⁻¹) * (g * w * g⁻¹) =
                g * w * (g⁻¹ * g) * w * g⁻¹ := by group
            _ = g * w * 1 * w * g⁻¹ := by rw [inv_mul_cancel]
            _ = g * (w * w) * g⁻¹ := by group
            _ = g * (w ^ 2) * g⁻¹ := by rw [pow_two]
        _ = 1 := by
          have hw2 : w ^ 2 = 1 := by simpa [pow_two] using hwsq
          rw [hw2]
          simp
  have hs_not_T : s ∉ T := by
    intro hsT
    rcases Subgroup.mem_map.mp hsT with ⟨u, hu, hgu⟩
    have hwU' : w ∈ U := by
      have huw : u = w := by
        have h' := congrArg (fun z : PSL2 K => g⁻¹ * z * g) hgu
        calc
          u = g⁻¹ * (s * g) := by simpa [MulAut.conj_apply, mul_assoc] using h'
          _ = g⁻¹ * ((g * w * g⁻¹) * g) := by
            rfl
          _ = w := by group
      simpa [huw] using hu
    exact hwU hwU'
  have hinvT : ∀ x : PSL2 K, x ∈ T → s * x * s⁻¹ = x⁻¹ := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨u, hu, rfl⟩
    have hwuinv : w * u * w⁻¹ = u⁻¹ := hwinv u hu
    calc
      (g * w * g⁻¹) * (g * u * g⁻¹) * (g * w * g⁻¹)⁻¹ =
          g * (w * u * w⁻¹) * g⁻¹ := by group
      _ = g * u⁻¹ * g⁻¹ := by rw [hwuinv]
      _ = (g * u * g⁻¹)⁻¹ := by group
  have hcontain :
      ∀ X : Subgroup (PSL2 K),
        (∀ x : PSL2 K, x ∈ X → Odd (orderOf x)) →
          X ≤ Subgroup.centralizer ({t} : Set (PSL2 K)) → X ≤ T := by
    intro X hXodd hXcent x hx
    let X0 : Subgroup (PSL2 K) :=
      X.map (MulAut.conj g⁻¹).toMonoidHom
    have hX0odd : ∀ y : PSL2 K, y ∈ X0 → Odd (orderOf y) := by
      intro y hy
      rcases Subgroup.mem_map.mp hy with ⟨x0, hx0, rfl⟩
      have hord : orderOf ((MulAut.conj g⁻¹) x0) = orderOf x0 :=
        (MulAut.conj g⁻¹).orderOf_eq x0
      change Odd (orderOf ((MulAut.conj g⁻¹) x0))
      rw [hord]
      exact hXodd x0 hx0
    have hX0cent : X0 ≤ Subgroup.centralizer ({s0} : Set (PSL2 K)) := by
      intro y hy
      rcases Subgroup.mem_map.mp hy with ⟨x0, hx0, rfl⟩
      have hxcent : x0 ∈ Subgroup.centralizer ({t} : Set (PSL2 K)) :=
        hXcent hx0
      have hxcent' : x0 ∈ Subgroup.centralizer
          ({g * s0 * g⁻¹} : Set (PSL2 K)) := by
        simpa [hgt] using hxcent
      simpa [MulAut.conj_apply] using centralizer_conj_mem_fixed g s0 x0 hxcent'
    have hX0U : X0 ≤ U := hbase X0 hX0odd hX0cent
    have hy : g⁻¹ * x * g ∈ X0 :=
      Subgroup.mem_map.mpr ⟨x, hx, by simp⟩
    have hyU : g⁻¹ * x * g ∈ U := hX0U hy
    exact Subgroup.mem_map.mpr ⟨g⁻¹ * x * g, hyU, by
      simp [mul_assoc]⟩
  have htT : t ∈ T := by
    rw [← hgt]
    exact Subgroup.mem_map.mpr ⟨s0, hs0U, rfl⟩
  let R : Subgroup (PSL2 K) := Subgroup.zpowers s0
  have hRleU : R ≤ U := Subgroup.zpowers_le.mpr hs0U
  have hRne : R ≠ ⊥ := by
    intro hbot
    have hs0R : s0 ∈ R := Subgroup.mem_zpowers s0
    have hs0bot : s0 ∈ (⊥ : Subgroup (PSL2 K)) := by simpa [hbot] using hs0R
    exact hs0I.1 (Subgroup.mem_bot.mp hs0bot)
  have hN0 : Subgroup.normalizer (R : Set (PSL2 K)) =
      U ⊔ Subgroup.zpowers w := hnormalizer R hRleU hRne
  let e : PSL2 K ≃* PSL2 K := MulAut.conj g
  let Zt : Subgroup (PSL2 K) := Subgroup.zpowers t
  have hZt_map : Zt = R.map e.toMonoidHom := by
    have hmap : R.map e.toMonoidHom = Subgroup.zpowers (e s0) := by
      simp [R, e]
    rw [hmap]
    dsimp [Zt, e]
    rw [hgt]
  have hN0map : (Subgroup.normalizer (R : Set (PSL2 K))).map e.toMonoidHom =
      Subgroup.normalizer (Zt : Set (PSL2 K)) := by
    rw [hZt_map]
    exact Subgroup.map_equiv_normalizer_eq R e
  have hUsup_map : (U ⊔ Subgroup.zpowers w).map e.toMonoidHom =
      T ⊔ Subgroup.zpowers s := by
    dsimp [T, s, e]
    rw [Subgroup.map_sup, MonoidHom.map_zpowers]
    simp [MulAut.conj_apply]
  have hNt : Subgroup.normalizer (Zt : Set (PSL2 K)) =
      T ⊔ Subgroup.zpowers s := by
    calc
      Subgroup.normalizer (Zt : Set (PSL2 K)) =
          (Subgroup.normalizer (R : Set (PSL2 K))).map e.toMonoidHom :=
        hN0map.symm
      _ = (U ⊔ Subgroup.zpowers w).map e.toMonoidHom := by rw [hN0]
      _ = T ⊔ Subgroup.zpowers s := hUsup_map
  have hPleNt : (P : Subgroup (PSL2 K)) ≤
      Subgroup.normalizer (Zt : Set (PSL2 K)) := by
    intro p hp
    rw [Subgroup.mem_normalizer_iff_map_conj_eq]
    rw [MonoidHom.map_zpowers]
    change Subgroup.zpowers (p * t * p⁻¹) = Subgroup.zpowers t
    have hcomm : p * t = t * p :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPcent hp)
    have hconj : p * t * p⁻¹ = t := by
      calc
        p * t * p⁻¹ = t * p * p⁻¹ := by rw [hcomm]
        _ = t := by group
    rw [hconj]
  have hPleTS : (P : Subgroup (PSL2 K)) ≤ T ⊔ Subgroup.zpowers s := by
    rw [← hNt]
    exact hPleNt
  have hPnotcyc : ¬ IsCyclic (P : Subgroup (PSL2 K)) := by
    intro hPcyc
    rcases psl2_odd_hasDihedralSylowTwo_model K hK P with ⟨m, hm, ⟨eP⟩⟩
    have hdcyc : IsCyclic (DihedralGroup (2 ^ m)) := eP.isCyclic.mp hPcyc
    apply DihedralGroup.not_isCyclic
      (show 2 ^ m ≠ 1 by
        exact ne_of_gt
          (Nat.one_lt_pow (by omega : m ≠ 0) (by norm_num : 1 < 2)))
    exact hdcyc
  let : IsCyclic T := hTcyc
  have hPnotT : ¬ (P : Subgroup (PSL2 K)) ≤ T := by
    intro hPleT
    exact hPnotcyc (Subgroup.isCyclic_of_le hPleT)
  obtain ⟨s', hs'P, hs'T⟩ := IsConcreteLE.not_le_iff_exists.mp hPnotT
  have hs'sup : s' ∈ T ⊔ Subgroup.zpowers s := by
    rw [← hNt]
    exact hPleNt hs'P
  have hs'rep : ∃ u : PSL2 K, u ∈ T ∧ s' = u * s := by
    rcases (mem_sup_zpowers_of_involution_inverts hs_not_T
        (by simpa [pow_two] using hsI.2) hinvT).mp hs'sup with
      ⟨u, huT, hu | hus⟩
    · exact (hs'T (by simpa [hu] using huT)).elim
    · exact ⟨u, huT, hus⟩
  have hjoin : T ⊔ Subgroup.zpowers s = T ⊔ Subgroup.zpowers s' := by
    apply le_antisymm
    · apply sup_le
      · exact le_sup_left
      · apply Subgroup.zpowers_le.mpr
        rcases hs'rep with ⟨u, huT, hus⟩
        have hs_eq : s = u⁻¹ * s' := by
          rw [hus]
          group
        rw [hs_eq]
        exact (T ⊔ Subgroup.zpowers s').mul_mem
          ((le_sup_left : T ≤ T ⊔ Subgroup.zpowers s') (T.inv_mem huT))
          ((le_sup_right : Subgroup.zpowers s' ≤
            T ⊔ Subgroup.zpowers s') (Subgroup.mem_zpowers s'))
    · apply sup_le
      · exact le_sup_left
      · apply Subgroup.zpowers_le.mpr
        rcases hs'rep with ⟨u, huT, hus⟩
        rw [hus]
        exact (T ⊔ Subgroup.zpowers s).mul_mem
          ((le_sup_left : T ≤ T ⊔ Subgroup.zpowers s) huT)
          ((le_sup_right : Subgroup.zpowers s ≤
            T ⊔ Subgroup.zpowers s) (Subgroup.mem_zpowers s))
  have hPleTs' : (P : Subgroup (PSL2 K)) ≤
      T ⊔ Subgroup.zpowers s' := by
    rw [← hjoin]
    exact hPleTS
  have hNt' : Subgroup.normalizer (Zt : Set (PSL2 K)) =
      T ⊔ Subgroup.zpowers s' := hNt.trans hjoin
  have hsinv' : ∀ x : PSL2 K, x ∈ T → s' * x * s'⁻¹ = x⁻¹ := by
    intro x hx
    let : CommGroup T := IsCyclic.commGroup
    rcases hs'rep with ⟨u, huT, hus⟩
    rw [hus]
    have hsu : s * u * s = u⁻¹ := by
      calc
        s * u * s = (s * u * s⁻¹) * s * s := by
          rw [inv_eq_of_mul_eq_one_right (by simpa [pow_two] using hsI.2)]
          simp [mul_assoc, show s * s = 1 by simpa [pow_two] using hsI.2]
        _ = u⁻¹ * s * s := by rw [hinvT u huT]
        _ = u⁻¹ := by
          rw [mul_assoc]
          rw [show s * s = 1 by simpa [pow_two] using hsI.2]
          simp
    calc
      (u * s) * x * (u * s)⁻¹ = u * (s * x * s⁻¹) * u⁻¹ := by group
      _ = u * x⁻¹ * u⁻¹ := by rw [hinvT x hx]
      _ = x⁻¹ := by
        have hux : u * x⁻¹ = x⁻¹ * u := by
          have hc := mul_comm (⟨u, huT⟩ : T) (⟨x⁻¹, T.inv_mem hx⟩ : T)
          exact congrArg Subtype.val hc
        calc
          u * x⁻¹ * u⁻¹ = x⁻¹ * u * u⁻¹ := by rw [hux]
          _ = x⁻¹ := by group
  have hs'I : IsInvolution s' := by
    constructor
    · intro h
      exact hs'T (by rw [h]; exact T.one_mem)
    · rcases hs'rep with ⟨u, huT, hus⟩
      rw [hus, pow_two]
      have hsu : s * u * s = u⁻¹ := by
        calc
          s * u * s = (s * u * s⁻¹) * s * s := by
            rw [inv_eq_of_mul_eq_one_right (by simpa [pow_two] using hsI.2)]
            simp [mul_assoc, show s * s = 1 by simpa [pow_two] using hsI.2]
          _ = u⁻¹ * s * s := by rw [hinvT u huT]
          _ = u⁻¹ := by
            rw [mul_assoc]
            rw [show s * s = 1 by simpa [pow_two] using hsI.2]
            simp
      calc
        (u * s) * (u * s) = u * (s * u * s) := by group
        _ = u * u⁻¹ := by rw [hsu]
        _ = 1 := by simp
  exact ⟨T, s', hTcyc, htT, hs'P, hs'T, hs'I, hPleTs',
    (by simpa [Zt] using hNt'), hsinv', hcontain⟩

/-- In an odd `PSL₂(K)`, the reflected torus of the odd part of the
centralizer of an involution can be chosen together with a reflection lying
in any prescribed Sylow `2`-subgroup that centralizes that involution. -/
public theorem secondCase_reflection_psl2_torus_fixedSylow
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K))
    (P : Sylow 2 (PSL2 K)) {t : PSL2 K}
    (ht : IsInvolution t)
    (hPcent : (P : Subgroup (PSL2 K)) ≤
      Subgroup.centralizer ({t} : Set (PSL2 K))) :
    ∃ T : Subgroup (PSL2 K), ∃ s : PSL2 K,
      IsCyclic T ∧ t ∈ T ∧ s ∈ (P : Subgroup (PSL2 K)) ∧ s ∉ T ∧
      IsInvolution s ∧
      (P : Subgroup (PSL2 K)) ≤ T ⊔ Subgroup.zpowers s ∧
      Subgroup.normalizer (Subgroup.zpowers t : Set (PSL2 K)) =
        T ⊔ Subgroup.zpowers s ∧
      (∀ x : PSL2 K, x ∈ T → s * x * s⁻¹ = x⁻¹) ∧
      ∀ X : Subgroup (PSL2 K),
        (∀ x : PSL2 K, x ∈ X → Odd (orderOf x)) →
          X ≤ Subgroup.centralizer ({t} : Set (PSL2 K)) → X ≤ T := by
  classical
  have hKfull : IsOddPrimePower (Nat.card K) := hK
  rcases hK with ⟨p, f, hp, hpodd, hf, hcard⟩
  let : Fact p.Prime := ⟨hp⟩
  have hoddK : Odd (Nat.card K) := by
    rw [hcard]
    exact hpodd.pow
  have hgcd : Nat.gcd (Nat.card K - 1) 2 = 2 :=
    gcd_sub_one_two_of_odd_fixed (Nat.card K) hoddK
  by_cases hsplit : Even ((Nat.card K - 1) / 2)
  · obtain ⟨U, w, hUcyc, hUcard, _hwN, hwU, hwsq, hwinv, _hDcard,
        hnormalizer⟩ :=
      huppert_II_8_3_split_torus_reflection_data
        (F := K) (p := p) (f := f) hcard
    have hUcard' : Nat.card U = (Nat.card K - 1) / 2 := by
      simpa [hgcd] using hUcard
    have hUeven : 2 ∣ Nat.card U := by
      rw [hUcard']
      exact hsplit.two_dvd
    exact secondCase_fixedSylow_of_reflected_torus K hKfull ht hPcent
      U w hUcyc hUeven hwU hwsq hwinv hnormalizer
  · obtain ⟨U, w, hUcyc, hUcard, _hwN, hwU, hwsq, hwinv, _hDcard,
        hnormalizer⟩ :=
      huppert_II_8_4_nonsplit_torus_reflection_data
        (F := K) (p := p) (f := f) hcard
    have hoddhalf : Odd ((Nat.card K - 1) / 2) :=
      Nat.not_even_iff_odd.mp hsplit
    have hEvenPlus : Even ((Nat.card K + 1) / 2) := by
      rcases hoddhalf with ⟨l, hl⟩
      use l + 1
      omega
    have hUcard' : Nat.card U = (Nat.card K + 1) / 2 := by
      simpa [hgcd] using hUcard
    have hUeven : 2 ∣ Nat.card U := by
      rw [hUcard']
      exact hEvenPlus.two_dvd
    exact secondCase_fixedSylow_of_reflected_torus K hKfull ht hPcent
      U w hUcyc hUeven hwU hwsq hwinv hnormalizer

end CFSG.GorensteinWalter
