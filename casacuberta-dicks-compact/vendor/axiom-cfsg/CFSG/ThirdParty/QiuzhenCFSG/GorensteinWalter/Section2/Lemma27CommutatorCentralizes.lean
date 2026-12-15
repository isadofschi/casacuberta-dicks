/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma27CommutatorCentralizes.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarCommute
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27FittingDecomposition
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.PiCoreCharacteristic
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
# `[M, ⟨t⟩]` centralizes `F(M)` under the π/πᶜ action hypotheses

This is the automorphism computation of the paper's Lemma 2.7:
`t` centralizes `F_π(M)` and inverts `F_{πᶜ}(M)`; the Fitting subgroup
splits as the commuting join of those two Hall parts, so every commutator
`[m,t]` acts trivially on `F(M)`.  The result is stated as
`⁅M, ⟨t⟩⁆ ≤ C_G(F(M))`; combining it with solvability
(`C_M(F(M)) ≤ F(M)`) yields `[M,t] ≤ F(M)`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

open scoped Pointwise commutatorElement

/-- If `t` centralizes the `π`-part of `F(M)` and inverts its `πᶜ`-part,
then every commutator `[m,t]` centralizes `F(M)`. -/
public theorem commutator_centralizes_fittingSubgroupOf_of_centralizes_inverts
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G) (t : G) (_htM : t ∈ M) (ht : IsInvolution t)
    (π : Set ℕ)
    (hAcent : t ∈ Subgroup.centralizer (piCoreOf (fittingSubgroupOf M) π : Set G))
    (hBinv : ∀ x : G, x ∈ (piCoreOf (fittingSubgroupOf M) πᶜ : Set G) →
      t * x * t⁻¹ = x⁻¹) :
    ⁅M, Subgroup.zpowers t⁆ ≤
      Subgroup.centralizer ((fittingSubgroupOf M : Subgroup G) : Set G) := by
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
  have hFtop : piCore π (↥F) ⊔ piCore πᶜ (↥F) = ⊤ :=
    piCore_sup_piCore_compl_eq_top_of_isNilpotent hFnil π
  have hA_norm_M : IsNormalIn A M := by
    have h := fstar_characteristic_subgroupOf_map_normal_in
      (A := M) (F := F) (K := piCore π (↥F))
      (piCore_characteristic π)
      (by simpa [F] using fittingSubgroupOf_isNormalIn M)
    simpa [A, piCoreOf] using h
  have hB_norm_M : IsNormalIn B M := by
    have h := fstar_characteristic_subgroupOf_map_normal_in
      (A := M) (F := F) (K := piCore πᶜ (↥F))
      (piCore_characteristic πᶜ)
      (by simpa [F] using fittingSubgroupOf_isNormalIn M)
    simpa [B, piCoreOf] using h
  have hM_normA : M ≤ Subgroup.normalizer (A : Set G) :=
    le_normalizer_of_isNormalIn hA_norm_M
  have hM_normB : M ≤ Subgroup.normalizer (B : Set G) :=
    le_normalizer_of_isNormalIn hB_norm_M
  have ht_sq : t * t = 1 := by simpa [pow_two] using ht.2
  have ht_inv : t⁻¹ = t := inv_eq_of_mul_eq_one_right ht_sq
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
  have hsq : t ^ (2 : ℤ) = 1 := by
    simpa [zpow_ofNat] using ht.2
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
  rcases ht_zpow n with h1 | htpow
  · rw [h1]
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    simp [commutatorElement_def]
  · rw [htpow]
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    let xF : ↥F := ⟨x, hx⟩
    have hxFjoin : xF ∈ piCore π (↥F) ⊔ piCore πᶜ (↥F) := by
      rw [hFtop]
      exact Subgroup.mem_top xF
    have hprod : ((A0 ⊔ B0 : Subgroup (↥F)) : Set (↥F)) =
        (A0 : Set (↥F)) * (B0 : Set (↥F)) :=
      Subgroup.mul_normal A0 B0
    have hxprod : xF ∈ (A0 : Set (↥F)) * (B0 : Set (↥F)) := by
      rw [← hprod]
      exact hxFjoin
    rcases (Set.mem_mul).1 hxprod with ⟨a0, ha0, b0, hb0, hab0⟩
    let a : G := (a0 : ↥F)
    let b : G := (b0 : ↥F)
    have haA : a ∈ A := by
      dsimp [a, A, A0, piCoreOf]
      exact Subgroup.mem_map.mpr ⟨a0, ha0, rfl⟩
    have hbB : b ∈ B := by
      dsimp [b, B, B0, piCoreOf]
      exact Subgroup.mem_map.mpr ⟨b0, hb0, rfl⟩
    have hab : a * b = x := by
      have h := congrArg Subtype.val hab0
      simpa [a, b, xF] using h
    have ha' : m⁻¹ * a * m ∈ A := by
      simpa using (Subgroup.mem_normalizer_iff.mp (hM_normA (M.inv_mem hm)) a).mp haA
    have hb' : m⁻¹ * b * m ∈ B := by
      simpa using (Subgroup.mem_normalizer_iff.mp (hM_normB (M.inv_mem hm)) b).mp hbB
    have hta_comm : t * a = a * t := by
      have hcomm := (Subgroup.mem_centralizer_iff (g := t) (s := (A : Set G))).1 hAcent a haA
      exact hcomm.symm
    have htabt : t * a * b * t = a * b⁻¹ := by
      calc
        t * a * b * t = a * (t * b * t) := by
          rw [hta_comm]
          group
        _ = a * b⁻¹ := by rw [hBinvElem b hbB]
    have hsplit : ∀ X Y : G, (t * X * t) * (t * Y * t) = t * (X * Y) * t := by
      intro X Y
      calc
        (t * X * t) * (t * Y * t) = t * X * (t * t) * Y * t := by group
        _ = t * X * Y * t := by rw [ht_sq]; simp
        _ = t * (X * Y) * t := by group
    have hmain : ⁅m, t⁆ * x * (⁅m, t⁆)⁻¹ = a * b := by
      calc
        ⁅m, t⁆ * x * (⁅m, t⁆)⁻¹
            = (m * t * m⁻¹ * t) * (a * b) * (t * m * t * m⁻¹) := by
                simp [commutatorElement_def, hab, ht_inv]
                group
        _ = m * (t * m⁻¹ * (t * a * b * t) * m * t) * m⁻¹ := by group
        _ = m * (t * (m⁻¹ * (t * a * b * t) * m) * t) * m⁻¹ := by group
        _ = m * (t * (m⁻¹ * (a * b⁻¹) * m) * t) * m⁻¹ := by rw [htabt]
        _ = m * (t * ((m⁻¹ * a * m) * (m⁻¹ * b⁻¹ * m)) * t) * m⁻¹ := by group
        _ = m * (t * ((m⁻¹ * a * m) * (m⁻¹ * b * m)⁻¹) * t) * m⁻¹ := by
              rw [show (m⁻¹ * b⁻¹ * m) = (m⁻¹ * b * m)⁻¹ by group]
        _ = m * ((t * (m⁻¹ * a * m) * t) *
            (t * (m⁻¹ * b * m)⁻¹ * t)) * m⁻¹ := by
              rw [← hsplit (m⁻¹ * a * m) (m⁻¹ * b * m)⁻¹]
        _ = m * ((m⁻¹ * a * m) * (t * (m⁻¹ * b * m)⁻¹ * t)) * m⁻¹ := by
              rw [show t * (m⁻¹ * a * m) * t = m⁻¹ * a * m by
                exact hAcentElem (m⁻¹ * a * m) ha']
        _ = m * ((m⁻¹ * a * m) * (m⁻¹ * b * m)) * m⁻¹ := by
              rw [show t * (m⁻¹ * b * m)⁻¹ * t = m⁻¹ * b * m by
                simpa using hBinvElem (m⁻¹ * b * m)⁻¹ (B.inv_mem hb')]
        _ = a * b := by group
    have hxcomm : x * ⁅m, t⁆ = ⁅m, t⁆ * x := by
      calc
        x * ⁅m, t⁆ = (⁅m, t⁆ * x * (⁅m, t⁆)⁻¹) * ⁅m, t⁆ := by
          rw [hmain]
          rw [hab]
        _ = ⁅m, t⁆ * x := by group
    exact hxcomm

end CFSG.GorensteinWalter
