/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/SteinbergR3ESL3RootPermutingFixed.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Universal.Unitary.Extras.Torus
public import CFSG.LieType.Universal.Unitary.Roots.Generation
public import CFSG.LieType.Universal.Unitary.Roots.Levels
public import CFSG.LieType.Universal.Unitary.Roots.Monomial
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearInvolutionFixedTools
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Classical2.SLnRootPermutingFixedGroups
public import CFSG.RankThree.Classical2.SLnSemilinearRigidity
public import CFSG.RankThree.SteinbergR3EUnitaryBlockDescent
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical

public section

namespace CFSG.RankThree.SL3RootPermuting

open Matrix CFSG.RankThree.Classical CFSG.RankThree.Classical2 CFSG.RankThree.UnitaryBlock
open CFSG.LocalAnalysis.ComponentInitial.LinearFlag (blockSL)
open scoped MatrixGroups

theorem odd_gcd_three (x : ℕ) : Odd (Nat.gcd 3 x) := by
  rcases (Nat.dvd_prime Nat.prime_three).mp (Nat.gcd_dvd_left 3 x) with h | h <;> rw [h] <;>
    decide

variable {ℓ f : ℕ} {k : Type} [Field k] {Ω : Type} [Field Ω] [Algebra k Ω]

theorem sl3_root_permuting_frobenius_fixed_split (hℓ : ℓ.Prime) (hf : 1 ≤ f)
    (hk : Nat.card k = ℓ ^ f) [IsAlgClosure k Ω] (π : Equiv.Perm (Fin 3))
    (Φ : SL(3, Ω) ≃* SL(3, Ω)) (b : Fin 3 → Fin 3 → Ωˣ)
    (hΦ : ∀ (i j : Fin 3) (hij : i ≠ j) (t : Ω),
      ((Φ (Matrix.SpecialLinearGroup.transvection hij t) : SL(3, Ω)) : Matrix (Fin 3) (Fin 3) Ω) =
        1 + single (π i) (π j) ((b i j : Ω) * t ^ ℓ ^ f)) :
    (∃ A : GL (Fin 3) Ω, ∀ X : SL(3, Ω), ((Φ X : SL(3, Ω)) : Matrix (Fin 3) (Fin 3) Ω) =
      (A : Matrix (Fin 3) (Fin 3) Ω) * (X : Matrix (Fin 3) (Fin 3) Ω).map (· ^ ℓ ^ f) *
        (↑A⁻¹ : Matrix (Fin 3) (Fin 3) Ω)) ∧
    (∃ H : SL(3, Ω), ∀ X : SL(3, Ω), X ∈ fixSubgroup Φ ↔
      ∃ Y : SL(3, k), X = H * Matrix.SpecialLinearGroup.map (algebraMap k Ω) Y * H⁻¹) ∧
    (∃ J : SL(3, Ω), ∀ Y : SL(2, k),
      J * (blockSL Ω 2 1 (Matrix.SpecialLinearGroup.map (algebraMap k Ω) Y) : SL(3, Ω)) * J⁻¹ ∈
        fixSubgroup Φ) ∧
    Finite (fixSubgroup Φ) ∧ CFSG.IsQuasisimple (fixSubgroup Φ) ∧
    (∀ x : fixSubgroup Φ, x ∈ Subgroup.center (fixSubgroup Φ) ↔
      ∃ c : Ω, ((x : SL(3, Ω)) : Matrix (Fin 3) (Fin 3) Ω) = scalar (Fin 3) c) ∧
    Nat.card (Subgroup.center (fixSubgroup Φ)) = Nat.gcd 3 (ℓ ^ f - 1) ∧
    Odd (Nat.card (Subgroup.center (fixSubgroup Φ))) := by
  obtain ⟨hA, ⟨H, hH⟩, hfin, hQ, hcent, hcard⟩ :=
    sln_root_permuting_frobenius_fixed_split hℓ hf hk (by norm_num) π Φ b hΦ
  refine ⟨hA, ⟨H, hH⟩, ⟨H, fun Y => (hH _).mpr ⟨blockSL k 2 1 Y, ?_⟩⟩, hfin, hQ, hcent, hcard,
    hcard ▸ odd_gcd_three _⟩
  exact congrArg (fun Z : SL(3, Ω) => H * Z * H⁻¹) (map_blockSL (algebraMap k Ω) Y).symm

theorem sl3_root_permuting_frobenius_fixed_unitary (hℓ : ℓ.Prime) (hf : 1 ≤ f)
    (hk : Nat.card k = ℓ ^ f) [IsAlgClosure k Ω] (π : Equiv.Perm (Fin 3))
    (Φ : SL(3, Ω) ≃* SL(3, Ω)) (b : Fin 3 → Fin 3 → Ωˣ)
    (hΦ : ∀ (i j : Fin 3) (hij : i ≠ j) (t : Ω),
      ((Φ (Matrix.SpecialLinearGroup.transvection hij t) : SL(3, Ω)) : Matrix (Fin 3) (Fin 3) Ω) =
        1 + single (π j) (π i) ((b i j : Ω) * t ^ ℓ ^ f)) :
    (∃ A : GL (Fin 3) Ω, ∀ X : SL(3, Ω), ((Φ X : SL(3, Ω)) : Matrix (Fin 3) (Fin 3) Ω) =
      (A : Matrix (Fin 3) (Fin 3) Ω) * (((X : Matrix (Fin 3) (Fin 3) Ω).map (· ^ ℓ ^ f))⁻¹)ᵀ *
        (↑A⁻¹ : Matrix (Fin 3) (Fin 3) Ω)) ∧
    (∃ H : SL(3, Ω), ∀ X : SL(3, Ω), X ∈ fixSubgroup Φ ↔
      ∃ Y ∈ unitarySet (ℓ ^ f) 3, Matrix.SpecialLinearGroup.toGL X =
        Matrix.SpecialLinearGroup.toGL H * Y * (Matrix.SpecialLinearGroup.toGL H)⁻¹) ∧
    (∃ J : SL(3, Ω), ∀ Y : SL(2, k),
      J * (blockSL Ω 2 1 (Matrix.SpecialLinearGroup.map (algebraMap k Ω) Y) : SL(3, Ω)) * J⁻¹ ∈
        fixSubgroup Φ) ∧
    Finite (fixSubgroup Φ) ∧
    (2 < ℓ ^ f → CFSG.IsQuasisimple (fixSubgroup Φ) ∧
      (∀ x : fixSubgroup Φ, x ∈ Subgroup.center (fixSubgroup Φ) ↔
        ∃ c : Ω, ((x : SL(3, Ω)) : Matrix (Fin 3) (Fin 3) Ω) = scalar (Fin 3) c) ∧
      Nat.card (Subgroup.center (fixSubgroup Φ)) = Nat.gcd 3 (ℓ ^ f + 1) ∧
      Odd (Nat.card (Subgroup.center (fixSubgroup Φ)))) := by
  obtain ⟨hA, ⟨H, hH⟩, hfin, hbig, -⟩ :=
    sln_root_permuting_frobenius_fixed_unitary hℓ hf hk (by norm_num) π Φ b hΦ
  obtain ⟨C, hC⟩ := exists_blockSL_conj_mem_unitarySet (Ω := Ω) hℓ hf hk
  refine ⟨hA, ⟨H, hH⟩, ⟨H * blockSL Ω 2 1 C⁻¹, fun Y => ?_⟩, hfin, fun hq => ?_⟩
  · refine (hH _).mpr ⟨_, hC 1 Y, ?_⟩
    have hJ : (H * blockSL Ω 2 1 C⁻¹) *
        (blockSL Ω 2 1 (Matrix.SpecialLinearGroup.map (algebraMap k Ω) Y) : SL(3, Ω)) *
          (H * blockSL Ω 2 1 C⁻¹)⁻¹ =
        H * blockSL Ω 2 1 (C⁻¹ * Matrix.SpecialLinearGroup.map (algebraMap k Ω) Y * C) * H⁻¹ := by
      simp only [map_mul, map_inv]
      group
    rw [hJ, map_mul, map_mul, map_inv]
  · obtain ⟨hQ, hcent, hcard⟩ := hbig (by
      intro h32
      have : ℓ ^ f = 2 := (Prod.mk.inj h32).2
      omega)
    exact ⟨hQ, hcent, hcard, hcard ▸ odd_gcd_three _⟩

end CFSG.RankThree.SL3RootPermuting
