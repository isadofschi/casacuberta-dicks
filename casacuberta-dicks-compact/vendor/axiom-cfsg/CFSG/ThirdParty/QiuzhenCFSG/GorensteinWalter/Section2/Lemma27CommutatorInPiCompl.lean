/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma27CommutatorInPiCompl.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27FittingDecomposition
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.SubnormalPSubgroupLeQCore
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
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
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
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The `[M, ⟨t⟩] ≤ F_{πᶜ}(M)` step of Lemma 2.7

Once `t` centralizes `F_π(M)` and inverts `F_{πᶜ}(M)`, every commutator
`[m,t]` centralizes `F(M)`.  If `[m,t]` itself lies in the nilpotent
Fitting subgroup and `O₂(M) = 1`, the fact that `t` inverts `[m,t]` forces
the `π`-part of the commutator to be trivial; hence the whole commutator
lies in `F_{πᶜ}(M)`.
-/

noncomputable section

open scoped Pointwise commutatorElement

namespace CFSG.GorensteinWalter

universe u

/-- A subgroup which lies in `M`, centralizes `F(M)`, and centralizes under
`E(M) = 1` is contained in `F(M)`. -/
public theorem le_fittingSubgroupOf_of_le_centralizer_fittingSubgroupOf_of_componentLayer_eq_bot
    {G : Type u} [Group G] [Finite G]
    (M K : Subgroup G) (hKleM : K ≤ M)
    (hCent : K ≤ Subgroup.centralizer
      ((fittingSubgroupOf M : Subgroup G) : Set G))
    (hE : componentLayerOf M = ⊥) :
    K ≤ fittingSubgroupOf M := by
  have hFstar : generalizedFittingSubgroupOf M = fittingSubgroupOf M := by
    simp [generalizedFittingSubgroupOf, hE]
  intro x hx
  have hxC : x ∈ Subgroup.centralizer
      ((generalizedFittingSubgroupOf M : Subgroup G) : Set G) := by
    rw [hFstar]
    exact hCent hx
  have hx' := centralizer_intersection_fstar_le_fstar M ⟨hxC, hKleM hx⟩
  simpa [hFstar] using hx'

/-- The automorphism step of Lemma 2.7: under centralization of the `π`-part,
inversion of the `πᶜ`-part, and `O₂(M) = 1`, every commutator with `t`
lies in `F_{πᶜ}(M)` provided it lies in and centralizes `F(M)`. -/
public theorem commutator_le_piCoreOf_compl_of_centralizes_fitting_of_twoCore_bot
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G) (t : G) (ht : IsInvolution t) (π : Set ℕ)
    (hF : ⁅M, Subgroup.zpowers t⁆ ≤ fittingSubgroupOf M)
    (hCent : ⁅M, Subgroup.zpowers t⁆ ≤
       Subgroup.centralizer ((fittingSubgroupOf M : Subgroup G) : Set G))
    (hO2 : twoCoreOf M = ⊥)
    (hAcent : t ∈ Subgroup.centralizer
      ((piCoreOf (fittingSubgroupOf M) π : Subgroup G) : Set G))
    (hBinv : ∀ x : G,
      x ∈ (piCoreOf (fittingSubgroupOf M) πᶜ : Set G) → t * x * t⁻¹ = x⁻¹) :
    ⁅M, Subgroup.zpowers t⁆ ≤ piCoreOf (fittingSubgroupOf M) πᶜ := by
  classical
  let F : Subgroup G := fittingSubgroupOf M
  let A : Subgroup G := piCoreOf F π
  let B : Subgroup G := piCoreOf F πᶜ
  let A0 : Subgroup (↥F) := piCore π (↥F)
  let B0 : Subgroup (↥F) := piCore πᶜ (↥F)
  have hFnil : Group.IsNilpotent (↥F) := by
    dsimp [F]
    exact fittingSubgroupOf_isNilpotent M
  have : Group.IsNilpotent (↥F) := hFnil
  have : A0.Normal := by dsimp [A0]; exact piCore_normal_local π
  have : B0.Normal := by dsimp [B0]; exact piCore_normal_local πᶜ
  have hFtop : A0 ⊔ B0 = (⊤ : Subgroup (↥F)) :=
    piCore_sup_piCore_compl_eq_top_of_isNilpotent hFnil π
  have ht_sq : t * t = 1 := by simpa [pow_two] using ht.2
  have ht_inv : t⁻¹ = t := inv_eq_of_mul_eq_one_right ht_sq
  have hsq : t ^ (2 : ℤ) = 1 := by simpa [zpow_ofNat] using ht.2
  have ht_zpow : ∀ n : ℤ, t ^ n = 1 ∨ t ^ n = t := by
    intro n
    rcases Int.even_or_odd n with h | h
    · left
      rcases h with ⟨k, hk⟩
      rw [hk, ← two_mul, zpow_mul, hsq]
      simp
    · right
      rcases h with ⟨k, hk⟩
      rw [hk, zpow_add, zpow_mul, hsq]
      simp
  have hAcentElem : ∀ y : G, y ∈ A → t * y * t = y := by
    intro y hy
    have hcomm : y * t = t * y :=
      (Subgroup.mem_centralizer_iff (g := t) (s := (A : Set G))).1 hAcent y hy
    calc
      t * y * t = y * t * t := by rw [hcomm]
      _ = y * (t * t) := by rw [mul_assoc]
      _ = y := by rw [ht_sq]; simp
  have hBinvElem : ∀ y : G, y ∈ B → t * y * t = y⁻¹ := by
    intro y hy
    simpa [ht_inv] using hBinv y hy
  rw [Subgroup.commutator_le]
  intro m hm z hz
  rcases Subgroup.mem_zpowers_iff.mp hz with ⟨n, rfl⟩
  rcases ht_zpow n with h1 | htpow
  · rw [h1]
    simp [commutatorElement_def]
  · rw [htpow]
    let c : G := ⁅m, t⁆
    change c ∈ piCoreOf (fittingSubgroupOf M) πᶜ
    have hcF : c ∈ F := by
      exact hF (Subgroup.commutator_mem_commutator hm (Subgroup.mem_zpowers t))
    have hcC : c ∈ Subgroup.centralizer (F : Set G) := by
      exact hCent (Subgroup.commutator_mem_commutator hm (Subgroup.mem_zpowers t))
    let cF : ↥F := ⟨c, hcF⟩
    have hcprod0 : cF ∈ A0 ⊔ B0 := by
      rw [hFtop]
      exact Subgroup.mem_top cF
    have hprod : ((A0 ⊔ B0 : Subgroup (↥F)) : Set (↥F)) =
        (A0 : Set (↥F)) * (B0 : Set (↥F)) :=
      Subgroup.mul_normal A0 B0
    have hcprod : cF ∈ (A0 : Set (↥F)) * (B0 : Set (↥F)) := by
      rwa [← hprod]
    rcases (Set.mem_mul).1 hcprod with ⟨a0, ha0, b0, hb0, hab0⟩
    let a : G := (a0 : ↥F)
    let b : G := (b0 : ↥F)
    have haA : a ∈ A := by
      dsimp [a, A, A0, piCoreOf]
      exact Subgroup.mem_map.mpr ⟨a0, ha0, rfl⟩
    have hbB : b ∈ B := by
      dsimp [b, B, B0, piCoreOf]
      exact Subgroup.mem_map.mpr ⟨b0, hb0, rfl⟩
    have hab : a * b = c := by
      have h := congrArg Subtype.val hab0
      simpa [a, b, cF] using h
    have hcommAB : ⁅A, B⁆ = ⊥ :=
      piCoreOf_commutator_piCoreOf_compl_eq_bot M π
    have hAcentB : A ≤ Subgroup.centralizer (B : Set G) :=
      (Subgroup.commutator_eq_bot_iff_le_centralizer (H₁ := A) (H₂ := B)).1 hcommAB
    have hba : b * a = a * b :=
      (Subgroup.mem_centralizer_iff (g := a) (s := (B : Set G))).1 (hAcentB haA) b hbB
    have hba_inv : b⁻¹ * a⁻¹ = a⁻¹ * b⁻¹ := by
      have hsame : (b * a)⁻¹ = (a * b)⁻¹ := by rw [hba]
      have hs := by simpa [mul_inv_rev] using hsame
      exact hs.symm
    have htc : t * c * t⁻¹ = c⁻¹ := by
      have hcdef : c = m * t * m⁻¹ * t := by
        simp [c, commutatorElement_def, ht_inv]
      calc
        t * c * t⁻¹ = t * (m * t * m⁻¹ * t) * t := by rw [hcdef, ht_inv]
        _ = t * m * t * m⁻¹ := by
          calc
            t * (m * t * m⁻¹ * t) * t = t * m * (t * m⁻¹ * (t * t)) := by group
            _ = t * m * (t * m⁻¹ * 1) := by rw [ht_sq]
            _ = t * m * t * m⁻¹ := by group
        _ = (m * t * m⁻¹ * t)⁻¹ := by
          group
          simp [ht_inv]
        _ = c⁻¹ := by rw [hcdef]
    have htct : t * c * t⁻¹ = a * b⁻¹ := by
      calc
        t * c * t⁻¹ = t * (a * b) * t⁻¹ := by rw [hab]
        _ = (t * a * t⁻¹) * (t * b * t⁻¹) := by group
        _ = (t * a * t) * (t * b * t) := by simp [ht_inv]
        _ = a * b⁻¹ := by rw [hAcentElem a haA, hBinvElem b hbB]
    have hcinv : c⁻¹ = a⁻¹ * b⁻¹ := by
      calc
        c⁻¹ = (a * b)⁻¹ := by rw [hab]
        _ = b⁻¹ * a⁻¹ := by simp [mul_inv_rev]
        _ = a⁻¹ * b⁻¹ := hba_inv
    have hEqb : a * b⁻¹ = a⁻¹ * b⁻¹ := by
      calc
        a * b⁻¹ = t * c * t⁻¹ := htct.symm
        _ = c⁻¹ := htc
        _ = a⁻¹ * b⁻¹ := hcinv
    have ha_inv : a = a⁻¹ := by
      have h := congrArg (fun x : G => x * b) hEqb
      simpa [mul_assoc] using h
    have ha2 : a ^ 2 = 1 := by
      calc
        a ^ 2 = a * a := by rw [pow_two]
        _ = a * a⁻¹ := by nth_rw 2 [ha_inv]
        _ = 1 := mul_inv_cancel a
    have ha1 : a = 1 := by
      by_contra hane
      have hord : orderOf a = 2 := orderOf_eq_prime ha2 hane
      have hzleF : Subgroup.zpowers a ≤ F :=
        Subgroup.zpowers_le.mpr ((piCoreOf_le F π) haA)
      have hsubF : ((Subgroup.zpowers a).subgroupOf F).IsSubnormal :=
        isSubnormal_of_nilpotent hFnil (Subgroup.zpowers a) hzleF
      have hFM : F ≤ M := by
        simpa [F] using (fittingSubgroupOf_isNormalIn M).1
      have hFnormM : IsNormalIn F M := by
        simpa [F] using fittingSubgroupOf_isNormalIn M
      have hsubM : ((Subgroup.zpowers a).subgroupOf M).IsSubnormal :=
        isSubnormal_of_isNormalIn_subgroup hFM hFnormM hzleF hsubF
      have hzleM : Subgroup.zpowers a ≤ M := hzleF.trans hFM
      have hzp : IsPGroup 2 (Subgroup.zpowers a) := by
        have hcard : Nat.card (Subgroup.zpowers a) = 2 := by
          rw [Nat.card_zpowers]
          exact hord
        refine IsPGroup.of_card (n := 1) ?_
        simp [hcard]
      have hzQ : Subgroup.zpowers a ≤ qCoreOf M 2 :=
        le_qCoreOf_of_isSubnormal_isPGroup M (Subgroup.zpowers a) 2 hzleM hsubM hzp
      have hO2q : qCoreOf M 2 = ⊥ := by
        have hq : qCoreOf M 2 = twoCoreOf M := by
          rw [twoCoreOf_eq_piCoreOf_2, qCoreOf_eq_piCoreOf_singleton M 2 Nat.prime_two]
        rw [hq, hO2]
      have haQ : a ∈ qCoreOf M 2 := hzQ (Subgroup.mem_zpowers a)
      have haO2 : a ∈ (⊥ : Subgroup G) := by simpa [hO2q] using haQ
      exact hane (Subgroup.mem_bot.mp haO2)
    have hcb : c = b := by
      rw [← hab, ha1, one_mul]
    rw [hcb]
    exact hbB

end CFSG.GorensteinWalter
