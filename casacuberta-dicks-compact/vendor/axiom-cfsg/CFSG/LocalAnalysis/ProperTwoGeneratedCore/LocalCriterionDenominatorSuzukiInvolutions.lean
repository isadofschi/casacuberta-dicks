/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorSuzukiInvolutions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.CentralCoverBilinear
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverCentralizer
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverInvariants
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverRootData
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverTorus
public import CFSG.Open.Catalog
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.XI.theorem_3_3
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.MatrixGroups.Suzuki
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.VendorCompat.Sz.CentralizerEquiv
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ULift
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
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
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
public import Mathlib.Order.Lattice.Nat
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
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification


public noncomputable section

namespace CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator

open CFSG.Open CFSG.ShultStronglyClosedTI
open CFSG.BenderSuzuki.MatrixGroups CFSG.BenderSuzuki.External
open CFSG.BenderSuzuki.PFAppendixIII
open scoped Matrix LinearAlgebra.Projectivization Pointwise

variable (m : ℕ)

local notation "K" => BinaryGaloisField (2 * m + 1)
local notation "G" => SuzukiMatrixGroup m

theorem suzuki_root_involution_coordinates (hm : 0 < m)
    (t : suzukiCoverRoot m) (ht : orderOf t = 2) :
    ∃ b : K, b ≠ 0 ∧ t = suzukiCoverRootElement m 0 b ∧
      t ∈ Subgroup.center (suzukiCoverRoot m) := by
  obtain ⟨a, b, hab⟩ := suzukiCoverRootElement_surjective m t
  have htt : t * t = 1 := by simpa only [ht, pow_two] using pow_orderOf_eq_one t
  rw [← hab, suzukiCoverRootElement_mul m hm,
    CharTwo.add_self_eq_zero, CharTwo.add_self_eq_zero, zero_add,
    ← suzukiCoverRootElement_zero_zero m] at htt
  have ha0 : a = 0 := by
    have hzero := (suzukiCoverRootElement_injective m 0
      (a * suzukiCoverTits m a) 0 0 htt).2
    rcases mul_eq_zero.mp hzero with ha | ha
    · exact ha
    · exact (suzukiCoverTits m).injective (ha.trans (map_zero _).symm)
  rw [ha0] at hab
  have hb0 : b ≠ 0 := by
    intro hb
    rw [hb, suzukiCoverRootElement_zero_zero] at hab
    rw [← hab, orderOf_one] at ht
    omega
  refine ⟨b, hb0, hab.symm, ?_⟩
  rw [← (suzukiCoverRoot_structure m hm).2.2.1]
  exact ((suzukiCoverRoot_structure m hm).2.2.2 t).mpr ⟨b, hab.symm⟩

theorem suzuki_root_unique_ovoid_fixed (hm : 0 < m)
    (t : suzukiCoverRoot m) (ht : t ≠ 1) :
    let pinf : ℙ K (Fin 4 → K) := Projectivization.mk K ![1, 0, 0, 0] (by simp)
    let p : K → K → ℙ K (Fin 4 → K) := fun x y =>
      Projectivization.mk K
        ![x * y + suzukiCoverTits m x * x ^ 2 + suzukiCoverTits m y, y, x, 1] (by simp)
    let O : Set (ℙ K (Fin 4 → K)) := {pinf} ∪ Set.range fun z : K × K => p z.1 z.2
    (Matrix.GeneralLinearGroup.toLin ((t : G) : GL (Fin 4) K)).toLinearEquiv • pinf = pinf ∧
      ∀ z ∈ O,
        (Matrix.GeneralLinearGroup.toLin ((t : G) : GL (Fin 4) K)).toLinearEquiv • z = z →
        z = pinf := by
  let pinf : ℙ K (Fin 4 → K) := Projectivization.mk K ![1, 0, 0, 0] (by simp)
  let p : K → K → ℙ K (Fin 4 → K) := fun x y =>
    Projectivization.mk K
      ![x * y + suzukiCoverTits m x * x ^ 2 + suzukiCoverTits m y, y, x, 1] (by simp)
  let O : Set (ℙ K (Fin 4 → K)) := {pinf} ∪ Set.range fun z : K × K => p z.1 z.2
  rcases huppert_blackburn_XI_3_3 m hm (suzukiCoverTits m) (suzukiCoverTits_apply m) with
    ⟨_, _, _, _, _, _, _, hstab⟩
  change _ = pinf ∧ ∀ z ∈ O, _ = z → z = pinf
  refine ⟨(hstab t.val).mpr ((le_sup_left : suzukiCoverRootGL m ≤
    suzukiCoverRootGL m ⊔ suzukiCoverTorusGL m) t.property), ?_⟩
  intro z hz htz
  by_contra hzinf
  obtain ⟨r, _, huniq⟩ := suzukiRootClosure_regular_on_ovoid_complement
    m (suzukiCoverTits m) (suzukiCoverTits_apply m) z z hz hz hzinf hzinf
  have heq : (suzukiCoverRootBridge m) t = 1 :=
    (huniq ((suzukiCoverRootBridge m) t) htz).trans
      (huniq 1 (by
        change (Matrix.GeneralLinearGroup.toLin (1 : GL (Fin 4) K)).toLinearEquiv • z = z
        rw [map_one]
        change (1 : (Fin 4 → K) ≃ₗ[K] (Fin 4 → K)) • z = z
        exact one_smul _ z)).symm
  apply ht
  exact (suzukiCoverRootBridge m).injective (heq.trans (map_one _).symm)

theorem suzuki_root_involution_centralizer_le_normalizer (hm : 0 < m)
    (t : suzukiCoverRoot m) (ht : orderOf t = 2) :
    Subgroup.centralizer ({(t : G)} : Set G) ≤
      Subgroup.normalizer (suzukiCoverRoot m : Set G) := by
  let pinf : ℙ K (Fin 4 → K) := Projectivization.mk K ![1, 0, 0, 0] (by simp)
  let p : K → K → ℙ K (Fin 4 → K) := fun x y =>
    Projectivization.mk K
      ![x * y + suzukiCoverTits m x * x ^ 2 + suzukiCoverTits m y, y, x, 1] (by simp)
  let O : Set (ℙ K (Fin 4 → K)) := {pinf} ∪ Set.range fun z : K × K => p z.1 z.2
  let linRep : G →* LinearMap.GeneralLinearGroup K (Fin 4 → K) :=
    Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp (SuzukiMatrixGroup m).subtype
  let : MulAction G (ℙ K (Fin 4 → K)) := MulAction.compHom _ linRep
  rcases huppert_blackburn_XI_3_3 m hm (suzukiCoverTits m) (suzukiCoverTits_apply m) with
    ⟨hpres, _, _, _, _, _, _, hstab⟩
  have htne : t ≠ 1 := by intro ht1; rw [ht1, orderOf_one] at ht; omega
  obtain ⟨htfix, huniq⟩ := suzuki_root_unique_ovoid_fixed m hm t htne
  intro c hc
  have hct : Commute c (t : G) := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc
  have hcO : c • pinf ∈ O := hpres c pinf (Or.inl rfl)
  have hcfix : (t : G) • (c • pinf) = c • pinf := by
    rw [← mul_smul, ← hct.eq, mul_smul]
    exact congrArg (fun z : ℙ K (Fin 4 → K) => c • z) htfix
  have hcinf : (Matrix.GeneralLinearGroup.toLin (c : GL (Fin 4) K)).toLinearEquiv • pinf = pinf :=
    huniq (c • pinf) hcO hcfix
  rw [suzukiCoverRoot_normalizer m hm]
  have hmem : (c : GL (Fin 4) K) ∈ suzukiCoverRootGL m ⊔ suzukiCoverTorusGL m :=
    (hstab c).mp hcinf
  change c ∈ (suzukiCoverRootGL m).subgroupOf (SuzukiMatrixGroup m) ⊔
    (suzukiCoverTorusGL m).subgroupOf (SuzukiMatrixGroup m)
  rw [← Subgroup.subgroupOf_sup (suzukiCoverRootGL_le m) (suzukiCoverTorusGL_le m)]
  exact hmem

theorem suzuki_root_involution_full_centralizer (hm : 0 < m)
    (t : suzukiCoverRoot m) (ht : orderOf t = 2) :
    Subgroup.centralizer ({(t : G)} : Set G) = suzukiCoverRoot m := by
  obtain ⟨b, hb, htb, htcenter⟩ := suzuki_root_involution_coordinates m hm t ht
  apply le_antisymm
  · intro c hc
    obtain ⟨r, x, hfactor⟩ := suzukiCoverRoot_normalizer_decomposition m hm c
      (suzuki_root_involution_centralizer_le_normalizer m hm t ht hc)
    let s := suzukiCoverTorusHom m x
    let az := coverNormalizerAction (suzukiCoverRoot m) (suzukiCoverTorus m)
      (suzukiCoverTorus_le_normalizer m) s t
    have hconj : r * az * r⁻¹ = t := by
      apply Subtype.ext
      change r.val * az.val * r.val⁻¹ = t.val
      dsimp only [az]
      rw [coverNormalizerAction_coe]
      have hct := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc
      have heq : c * t.val * c⁻¹ = t.val := by rw [hct, mul_inv_cancel_right]
      rw [hfactor, mul_inv_rev] at heq
      simpa only [mul_assoc] using heq
    have haz : az = t := by
      have h := congrArg (fun z : suzukiCoverRoot m => r⁻¹ * z * r) hconj
      have hcentral : r⁻¹ * t * r = t :=
        (show Commute r t from (Subgroup.mem_center_iff.mp htcenter r)).inv_mul_cancel
      simpa only [inv_mul_cancel_left, mul_assoc, inv_mul_cancel_right, inv_mul_cancel, mul_one, hcentral] using h
    have hnorm : suzukiCoverNorm m x = 1 := by
      apply Units.ext
      have h := congrArg (fun z : suzukiCoverRoot m =>
        (((z : G) : GL (Fin 4) K) : Matrix (Fin 4) (Fin 4) K) 0 2) haz
      dsimp only [az, s] at h
      rw [htb, suzukiCoverTorus_action_root] at h
      change (x : K) * suzukiCoverTits m (x : K) * b = b at h
      exact mul_right_cancel₀ hb (h.trans (one_mul b).symm)
    have hx : x = 1 := (suzukiCoverNorm_bijective m).1 (hnorm.trans (map_one _).symm)
    rw [hfactor, hx, map_one, OneMemClass.coe_one, mul_one]
    exact r.property
  · intro r hr
    apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    exact congrArg Subtype.val (Subgroup.mem_center_iff.mp htcenter (⟨r, hr⟩ : suzukiCoverRoot m))

theorem suzuki_involution_centralizer_isPGroup (hm : 0 < m)
    (t : G) (ht : orderOf t = 2) :
    IsPGroup 2 (Subgroup.centralizer ({t} : Set G)) := by
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hTp : IsPGroup 2 (Subgroup.zpowers t) := by
    apply IsPGroup.of_card
    simpa only [Nat.card_zpowers, ht] using (show Nat.card (Subgroup.zpowers t) = 2 ^ 1 by
      simp only [Nat.card_zpowers, ht, pow_one])
  obtain ⟨P, hTP⟩ := hTp.exists_le_sylow
  obtain ⟨c, hc⟩ := MulAction.exists_smul_eq G P (suzukiCoverSylow m hm)
  have htP : t ∈ (P : Subgroup G) := hTP (Subgroup.mem_zpowers t)
  have hctR : (MulAut.conj c) t ∈ suzukiCoverRoot m := by
    change (MulAut.conj c) t ∈ (suzukiCoverSylow m hm : Subgroup G)
    rw [← hc, Sylow.coe_subgroup_smul]
    exact Subgroup.smul_mem_pointwise_smul t (MulAut.conj c) (P : Subgroup G) htP
  let s : suzukiCoverRoot m := ⟨(MulAut.conj c) t, hctR⟩
  have hs : orderOf s = 2 := (Subgroup.orderOf_coe s).symm.trans
    ((orderOf_injective (MulAut.conj c).toMonoidHom (MulAut.conj c).injective t).trans ht)
  have hCtwo : IsPGroup 2 (Subgroup.centralizer ({(s : G)} : Set G)) := by
    rw [suzuki_root_involution_full_centralizer m hm s hs]
    exact (suzukiCoverRoot_structure m hm).1
  exact hCtwo.of_equiv (elementCentralizerEquiv (MulAut.conj c) t).symm


end CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator
