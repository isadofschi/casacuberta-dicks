/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ShultStronglyClosedTI/SuzukiCoverCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.CentralCoverBilinear
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverInvariants
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverRootData
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.SuzukiCoverTorus
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.XI.theorem_3_3
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.MatrixGroups.Suzuki
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Borel
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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

namespace CFSG.ShultStronglyClosedTI

open CFSG.BenderSuzuki.MatrixGroups CFSG.BenderSuzuki.External
open CFSG.BenderSuzuki.PFAppendixIII
open scoped Matrix LinearAlgebra.Projectivization Pointwise

variable (m : ℕ)

local notation "K" => BinaryGaloisField (2 * m + 1)
local notation "G" => SuzukiMatrixGroup m

theorem suzukiCoverRoot_normalizer (hm : 0 < m) :
    Subgroup.normalizer (suzukiCoverRoot m : Set G) =
      suzukiCoverRoot m ⊔ suzukiCoverTorus m := by
  let R := suzukiCoverRoot m
  let T := suzukiCoverTorus m
  let B := R ⊔ T
  let pinf : ℙ K (Fin 4 → K) := Projectivization.mk K ![1, 0, 0, 0] (by simp)
  let p : K → K → ℙ K (Fin 4 → K) := fun x y =>
    Projectivization.mk K
      ![x * y + suzukiCoverTits m x * x ^ 2 + suzukiCoverTits m y, y, x, 1] (by simp)
  let O : Set (ℙ K (Fin 4 → K)) := {pinf} ∪ Set.range fun z : K × K => p z.1 z.2
  rcases huppert_blackburn_XI_3_3 m hm (suzukiCoverTits m) (suzukiCoverTits_apply m) with
    ⟨hpres, _, _, _, _, _, _, hstabilizer⟩
  let linRep : G →* LinearMap.GeneralLinearGroup K (Fin 4 → K) :=
    Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp (SuzukiMatrixGroup m).subtype
  let : MulAction G (ℙ K (Fin 4 → K)) :=
    MulAction.compHom (ℙ K (Fin 4 → K)) linRep
  let ovoid : SubMulAction G (ℙ K (Fin 4 → K)) :=
    { carrier := O
      smul_mem' := by
        intro g z hz
        change (Matrix.GeneralLinearGroup.toLin (g : GL (Fin 4) K)).toLinearEquiv • z ∈ O
        exact hpres g z hz }
  let : MulAction G ovoid := ovoid.mulAction
  let pinfO : ovoid := ⟨pinf, Or.inl rfl⟩
  have hB : B = MulAction.stabilizer G pinfO := by
    have hsup := (Subgroup.subgroupOf_sup (suzukiCoverRootGL_le m)
      (suzukiCoverTorusGL_le m)).symm
    change B = (suzukiCoverRootGL m ⊔ suzukiCoverTorusGL m).subgroupOf G at hsup
    rw [hsup]
    ext g
    rw [MulAction.mem_stabilizer_iff, ← Subtype.coe_inj]
    change (g : GL (Fin 4) K) ∈ suzukiCoverRootGL m ⊔ suzukiCoverTorusGL m ↔
      (Matrix.GeneralLinearGroup.toLin (g : GL (Fin 4) K)).toLinearEquiv • pinf = pinf
    exact (hstabilizer g).symm
  have hRne : R ≠ ⊥ := by
    intro h
    have hc := (suzukiCoverRoot_structure m hm).2.1
    change Nat.card R = (2 ^ (2 * m + 1)) ^ 2 at hc
    rw [h, Subgroup.card_bot] at hc
    have hlarge : 2 ≤ 2 ^ (2 * m + 1) := Nat.le_pow (by omega)
    nlinarith
  have hregular : ∀ a b : ovoid, a ≠ pinfO → b ≠ pinfO →
      ∃! r : R, (r : G) • a = b := by
    intro a b ha hb
    have ha' : (a : ℙ K (Fin 4 → K)) ≠ pinf := fun h => ha (Subtype.ext h)
    have hb' : (b : ℙ K (Fin 4 → K)) ≠ pinf := fun h => hb (Subtype.ext h)
    obtain ⟨r, hr, huniq⟩ := suzukiRootClosure_regular_on_ovoid_complement
      m (suzukiCoverTits m) (suzukiCoverTits_apply m) a.val b.val
      a.property b.property ha' hb'
    let rR : R := (suzukiCoverRootBridge m).symm r
    refine ⟨rR, Subtype.ext hr, ?_⟩
    intro s hs
    apply (suzukiCoverRootBridge m).injective
    exact huniq ((suzukiCoverRootBridge m) s) (congrArg Subtype.val hs)
  have hnormal : B ≤ Subgroup.normalizer (R : Set G) :=
    sup_le Subgroup.le_normalizer (suzukiCoverTorus_le_normalizer m)
  have hN := CFSG.BenderSuzuki.normalizer_eq_stabilizer_of_regular_compl R pinfO
    ((le_sup_left : R ≤ B).trans hB.le) hRne hregular (hB.symm ▸ hnormal)
  exact hN.trans hB.symm

theorem suzukiCoverRoot_normalizer_decomposition (hm : 0 < m) (g : G)
    (hg : g ∈ Subgroup.normalizer (suzukiCoverRoot m : Set G)) :
    ∃ (r : suzukiCoverRoot m) (x : Kˣ),
      g = r.val * (suzukiCoverTorusHom m x).val := by
  rw [suzukiCoverRoot_normalizer m hm] at hg
  have hset := Subgroup.coe_mul_of_right_le_normalizer_left
    (suzukiCoverRoot m) (suzukiCoverTorus m) (suzukiCoverTorus_le_normalizer m)
  have hprod : g ∈ (suzukiCoverRoot m : Set G) * (suzukiCoverTorus m : Set G) := by
    rw [← hset]
    exact hg
  obtain ⟨r, hr, t, ht, hrt⟩ := Set.mem_mul.mp hprod
  obtain ⟨x, hx⟩ := (suzukiCoverTorusHom_bijective m hm).2 ⟨t, ht⟩
  refine ⟨⟨r, hr⟩, x, ?_⟩
  rw [hx]
  exact hrt.symm

theorem suzukiCoverFirstCoord_inner (hm : 0 < m) (r z : suzukiCoverRoot m) :
    suzukiCoverFirstCoord m hm (r * z * r⁻¹) = suzukiCoverFirstCoord m hm z := by
  rw [map_mul, map_mul, map_inv]
  exact mul_inv_cancel_comm _ _

theorem suzukiCoverRoot_centralizer (hm : 0 < m) :
    Subgroup.centralizer (suzukiCoverRoot m : Set G) =
      (commutator (suzukiCoverRoot m)).map (suzukiCoverRoot m).subtype := by
  apply le_antisymm
  · intro g hg
    obtain ⟨r, x, hfactor⟩ := suzukiCoverRoot_normalizer_decomposition m hm g
      (Subgroup.centralizer_le_normalizer _ hg)
    let z := suzukiCoverRootElement m 1 0
    let az := coverNormalizerAction (suzukiCoverRoot m) (suzukiCoverTorus m)
      (suzukiCoverTorus_le_normalizer m) (suzukiCoverTorusHom m x) z
    have hconj : r * az * r⁻¹ = z := by
      apply Subtype.ext
      change r.val * az.val * r.val⁻¹ = z.val
      dsimp only [az]
      rw [coverNormalizerAction_coe]
      have hc := Subgroup.mem_centralizer_iff.mp hg z.val z.property
      have heq : g * z.val * g⁻¹ = z.val := by rw [← hc, mul_inv_cancel_right]
      rw [hfactor, mul_inv_rev] at heq
      simpa only [mul_assoc] using heq
    have hx : (x : K) = 1 := by
      have h := congrArg (suzukiCoverFirstCoord m hm) hconj
      rw [suzukiCoverFirstCoord_inner] at h
      change suzukiCoverFirstCoord m hm az = suzukiCoverFirstCoord m hm z at h
      dsimp only [az, z] at h
      rw [suzukiCoverTorus_action_root, suzukiCoverFirstCoord_apply,
        suzukiCoverFirstCoord_apply] at h
      have h' := congrArg Multiplicative.toAdd h
      change (x : K) * 1 = 1 at h'
      simpa only [mul_one] using h'
    have hx1 : x = 1 := Units.ext hx
    have hgR : g ∈ suzukiCoverRoot m := by
      rw [hfactor, hx1, map_one, OneMemClass.coe_one, mul_one]
      exact r.property
    let gr : suzukiCoverRoot m := ⟨g, hgR⟩
    have hcenter : gr ∈ Subgroup.center (suzukiCoverRoot m) := by
      apply Subgroup.mem_center_iff.mpr
      intro s
      exact Subtype.ext (Subgroup.mem_centralizer_iff.mp hg s.val s.property)
    rw [← (suzukiCoverRoot_structure m hm).2.2.1] at hcenter
    exact Subgroup.mem_map.mpr ⟨gr, hcenter, rfl⟩
  · rintro g ⟨r, hr, rfl⟩
    rw [(suzukiCoverRoot_structure m hm).2.2.1] at hr
    apply Subgroup.mem_centralizer_iff.mpr
    intro s hs
    exact congrArg Subtype.val (Subgroup.mem_center_iff.mp hr (⟨s, hs⟩ : suzukiCoverRoot m))

end CFSG.ShultStronglyClosedTI
