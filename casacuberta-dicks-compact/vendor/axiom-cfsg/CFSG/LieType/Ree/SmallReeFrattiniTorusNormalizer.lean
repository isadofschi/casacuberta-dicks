/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/SmallReeFrattiniTorusNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.OrderReductions.ActionPrimeCore
public import CFSG.Assembly.OrderReductions.ClassTwoCubic
public import CFSG.Assembly.OrderReductions.ClassTwoPairing
public import CFSG.Assembly.OrderReductions.FrattiniAutomorphisms
public import CFSG.Assembly.OrderReductions.InvariantQuotient
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Assembly.OrderReductions.OddCore
public import CFSG.Assembly.OrderReductions.PrimeComplementCore
public import CFSG.Assembly.OrderReductions.PrimeCore
public import CFSG.Assembly.OrderReductions.StrongEmbedding
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.FrattiniQuotient
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.ScalarSemilinearNormalizer
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.TensorProduct.Finite
public import Mathlib.Tactic.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LieType.Ree

open CFSG.OrderReductions.FrattiniAutomorphisms CFSG.LocalAnalysis.ComponentInitial

variable {P : Type*} [Group P] {K : Type*} [Field K]

@[expose] def frattiniScalarRep (e : Additive (P ⧸ frattini P) ≃+ K) :
    MulAut P →* Multiplicative (AddAut K) where
  toFun α := Multiplicative.ofAdd
    ((e.symm.trans (MulEquiv.toAdditive (quotientAutomorphism (frattini P) α))).trans e)
  map_one' := by
    change Multiplicative.ofAdd _ = Multiplicative.ofAdd _
    congr 1
    ext x
    simp [map_one]
  map_mul' α β := by
    change Multiplicative.ofAdd _ = Multiplicative.ofAdd _
    congr 1
    ext x
    simp [map_mul]

theorem frattiniScalarRep_apply (e : Additive (P ⧸ frattini P) ≃+ K) (α : MulAut P) (x : K) :
    (frattiniScalarRep e α).toAdd x =
      e (Additive.ofMul (quotientAutomorphism (frattini P) α (Additive.toMul (e.symm x)))) :=
  rfl

theorem mem_ker_of_frattiniScalarRep_eq_one (e : Additive (P ⧸ frattini P) ≃+ K)
    {α : MulAut P} (h : frattiniScalarRep e α = 1) :
    α ∈ (quotientAutomorphism (frattini P)).ker := by
  rw [MonoidHom.mem_ker]
  refine MulEquiv.ext fun q => ?_
  have hq := congrArg (fun f : Multiplicative (AddAut K) => f.toAdd (e (Additive.ofMul q))) h
  simp only [frattiniScalarRep_apply, AddEquiv.symm_apply_apply, toMul_ofMul] at hq
  exact Additive.ofMul.injective (e.injective hq)

theorem small_Ree_Frattini_torus_normalizer_solvable (p : ℕ) [Fact p.Prime] [Finite P]
    (hP : IsPGroup p P) (n : ℕ) (hn : 1 ≤ n) (hK : Nat.card K = p ^ n)
    (e : Additive (P ⧸ frattini P) ≃+ K) (T : Subgroup (MulAut P))
    (hT : T.map (frattiniScalarRep e) = scalarAddAut K) :
    IsPGroup p (Subgroup.derivedSeries (Subgroup.normalizer (T : Set (MulAut P))) 2) ∧
      Group.IsSolvable (Subgroup.normalizer (T : Set (MulAut P))) := by
  set N := Subgroup.normalizer (T : Set (MulAut P))
  set ρ := frattiniScalarRep e
  have hNS : ∀ α ∈ N,
      ρ α ∈ Subgroup.normalizer (scalarAddAut K : Set (Multiplicative (AddAut K))) := by
    intro α hα
    rw [Subgroup.mem_normalizer_iff] at hα ⊢
    intro y
    rw [← hT]
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact ⟨α * s * α⁻¹, (hα s).1 hs, by rw [map_mul, map_mul, map_inv]⟩
    · rintro ⟨s, hs, hseq⟩
      refine ⟨α⁻¹ * s * α, ?_, ?_⟩
      · have h := (hα (α⁻¹ * s * α)).2
        rw [show α * (α⁻¹ * s * α) * α⁻¹ = s by group] at h
        exact h hs
      · rw [map_mul, map_mul, map_inv, hseq]
        group
  let ρN : N →* Subgroup.normalizer (scalarAddAut K : Set (Multiplicative (AddAut K))) :=
    (ρ.comp N.subtype).codRestrict _ fun α => hNS α α.2
  have hder := (small_Ree_additive_scalar_normalizer p n Fact.out hn K hK).2
  have hmap := Subgroup.map_derivedSeries_le_derivedSeries ρN 2
  rw [hder, le_bot_iff, Subgroup.map_eq_bot_iff] at hmap
  have hmem : ∀ x : Subgroup.derivedSeries N 2,
      ((x : N) : MulAut P) ∈ (quotientAutomorphism (frattini P)).ker := fun x =>
    mem_ker_of_frattiniScalarRep_eq_one e (congrArg Subtype.val (MonoidHom.mem_ker.1 (hmap x.2)))
  let φ : Subgroup.derivedSeries N 2 →* (quotientAutomorphism (frattini P)).ker :=
    (N.subtype.comp (Subgroup.derivedSeries N 2).subtype).codRestrict _ hmem
  have hφ : Function.Injective φ := fun x y h => by
    have h' : ((φ x : (quotientAutomorphism (frattini P)).ker) : MulAut P) =
        ((φ y : (quotientAutomorphism (frattini P)).ker) : MulAut P) := congrArg Subtype.val h
    exact Subtype.ext (Subtype.ext h')
  have hp : IsPGroup p (Subgroup.derivedSeries N 2) :=
    (CFSG.GroupTheory.frattini_automorphism_kernel hP).2.of_injective φ hφ
  refine ⟨hp, ?_⟩
  have : Group.IsNilpotent (Subgroup.derivedSeries N 2) := hp.isNilpotent
  have hQ : Group.IsSolvable (N ⧸ Subgroup.derivedSeries N 2) := by
    refine (Group.isSolvable_def _).2 ⟨2, ?_⟩
    rw [← Subgroup.map_derivedSeries_eq (QuotientGroup.mk'_surjective (Subgroup.derivedSeries N 2)) 2,
      Subgroup.map_eq_bot_iff, QuotientGroup.ker_mk']
  exact Group.isSolvable_of_ker_le_range (Subgroup.derivedSeries N 2).subtype
    (QuotientGroup.mk' (Subgroup.derivedSeries N 2)) (by rw [QuotientGroup.ker_mk', Subgroup.range_subtype])

end CFSG.LieType.Ree
