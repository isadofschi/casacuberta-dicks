/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/PGammaL2InnerReflectedTorusPComplementFixed.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `zpow_*` lemmas qualified with `_root_` (ambiguous with `Matrix.` under `open Matrix`).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.FiniteFieldFixedSubfieldSquare
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.FiniteFieldPrimeOrderFixedSubfield
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2ConcreteNonsplitTorusCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2ConcreteSplitTorusCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InnerAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InnerInvolutionFusion
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2SplitReflectedTorusPComplementFixed
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2TorusInvolutionDerived
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2FullSplitTorus
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2SemilinearConjugationTransport
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ProjectiveSemilinear
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCasePSL2NonsplitTorusFixed
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseReflectedTorusNormalizer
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
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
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
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.GeomSum
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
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
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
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
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.PowerBasis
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
# Fixed-field divisibility for an inner reflected torus

This is the source-independent split/nonsplit transport used in the
semilinear Fitting argument.  A field-component element centralizing a
normal `p`-complement of an inner reflected torus forces that complement to
have the corresponding fixed-subfield half-divisor.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open Matrix
open scoped MatrixGroups

universe u

/-- Let `U` be an inner cyclic torus in `PΓL₂(K)` containing an involution,
with cardinality the even half of `q-1` or `q+1`.  If a semilinear element
with prime-order field part `σ` centralizes `U₀ ≤ U`, then `|U₀|` divides
the matching half-cardinality over the fixed field of `σ`. -/
public theorem pGammaL2_inner_reflected_torus_pComplement_fixed
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (p : ℕ) [Fact p.Prime] (hpodd : Odd p)
    (sigma : K ≃+* K) (hsigord : orderOf sigma = p)
    (UPGL : Subgroup (PGL2 K))
    (hUPGLcyc : IsCyclic UPGL)
    (hUPGLinner : UPGL ≤ commutator (PGL2 K))
    (hUPGLeven : Even (Nat.card UPGL))
    (hUPGLcard : Nat.card UPGL = (Nat.card K - 1) / 2 ∨
      Nat.card UPGL = (Nat.card K + 1) / 2)
    (tauPGL : PGL2 K) (htauUPGL : tauPGL ∈ UPGL)
    (htauPGLinv : IsInvolution tauPGL)
    (U0 : Subgroup (PGammaL2 K))
    (hU0leU : U0 ≤ UPGL.map
      (SemidirectProduct.inl : PGL2 K →* PGammaL2 K))
    (b0 : PGammaL2 K)
    (hb0sigma : SemidirectProduct.rightHom b0 = sigma)
    (hb0fix : ∀ u : PGammaL2 K, u ∈ U0 → b0 * u * b0⁻¹ = u) :
    (Nat.card (UPGL.map
          (SemidirectProduct.inl : PGL2 K →* PGammaL2 K)) =
        (Nat.card K - 1) / 2 ∧
      Nat.card U0 ∣
        (Nat.card (FixedPoints.subfield (Subgroup.zpowers sigma) K) - 1) / 2) ∨
    (Nat.card (UPGL.map
          (SemidirectProduct.inl : PGL2 K →* PGammaL2 K)) =
        (Nat.card K + 1) / 2 ∧
      Nat.card U0 ∣
        (Nat.card (FixedPoints.subfield (Subgroup.zpowers sigma) K) + 1) / 2) := by
  classical
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  let : Fintype K := Fintype.ofFinite K
  let : Finite (K ≃+* K) :=
    Finite.of_injective (fun e : K ≃+* K => (e : K → K)) (by
      intro e f hef
      ext x
      exact congrFun hef x)
  let : Finite (PGammaL2 K) :=
    Finite.of_injective
      (fun x : PGammaL2 K => (x.left, x.right)) (by
        intro x y hxy
        exact SemidirectProduct.ext
          (congrArg Prod.fst hxy) (congrArg Prod.snd hxy))
  let i : PGL2 K →* PGammaL2 K := SemidirectProduct.inl
  let U : Subgroup (PGammaL2 K) := UPGL.map i
  let R := FixedPoints.subfield (Subgroup.zpowers sigma) K
  have hp : p.Prime := Fact.out
  obtain ⟨_hr, _hp3, hq⟩ := finiteField_primeOrder_fixedSubfield_data
    K hK sigma p hp hpodd hsigord
  have hKodd : Odd (Nat.card K) := by
    rcases hK with ⟨ell, n, hell, hellodd, hn, hKcard⟩
    rw [hKcard]
    exact hellodd.pow
  have hrOdd : Odd (Nat.card R) := by
    rcases Nat.even_or_odd (Nat.card R) with hrEven | hrOdd
    · exfalso
      have h2r : 2 ∣ Nat.card R := even_iff_two_dvd.mp hrEven
      have h2pow : 2 ∣ Nat.card R ^ p := dvd_pow h2r hp.ne_zero
      rw [← hq] at h2pow
      exact hKodd.not_two_dvd_nat h2pow
    · exact hrOdd
  have hiinj : Function.Injective i := SemidirectProduct.inl_injective
  have hUcard : Nat.card U = Nat.card UPGL :=
    Subgroup.card_map_of_injective (K := UPGL) hiinj
  let U0P : Subgroup (PGL2 K) := U0.comap i
  have hU0Pmap : U0P.map i = U0 := by
    apply le_antisymm
    · exact Subgroup.map_comap_le i U0
    · intro x hx
      have hxU : x ∈ U := hU0leU hx
      rcases Subgroup.mem_map.mp hxU with ⟨y, hy, hxy⟩
      exact Subgroup.mem_map.mpr ⟨y, by
        apply Subgroup.mem_comap.mpr
        simpa [hxy] using hx, hxy⟩
  have hU0Pcard : Nat.card U0P = Nat.card U0 := by
    rw [← hU0Pmap]
    exact (Subgroup.card_map_of_injective (K := U0P) hiinj).symm
  have hU0Ple : U0P ≤ UPGL := by
    intro x hx
    have hinlU0 : i x ∈ U0 := Subgroup.mem_comap.mp hx
    have hinlU : i x ∈ U := hU0leU hinlU0
    rcases Subgroup.mem_map.mp hinlU with ⟨y, hy, hxy⟩
    have hyx : y = x := hiinj hxy
    simpa [hyx] using hy
  have hU0Pinner : U0P ≤ commutator (PGL2 K) := hU0Ple.trans hUPGLinner
  have hsemiconj : ∀ x : PGL2 K, x ∈ U0P →
      b0.left * pgl2FieldAut K sigma x * b0.left⁻¹ = x := by
    intro x hx
    have hfix := hb0fix (i x) (Subgroup.mem_comap.mp hx)
    have hleft := congrArg SemidirectProduct.left hfix
    simp only [SemidirectProduct.mul_left, SemidirectProduct.mul_right,
      SemidirectProduct.inv_left, map_inv] at hleft
    have hb0right : b0.right = sigma := by simpa using hb0sigma
    rw [hb0right] at hleft
    simpa [i] using hleft
  have htauJ : tauPGL ∈ commutator (PGL2 K) := hUPGLinner htauUPGL
  have hJindex : (commutator (PGL2 K)).index = 2 := by
    rw [pgl2_commutator_eq_psl2_range_of_card_gt_three K hK hcard]
    exact pgl2_psl2Range_index_eq_two K hK
  have cyclic_le_centralizer : ∀ (V : Subgroup (PGL2 K)) (s : PGL2 K),
      IsCyclic V → s ∈ V → V ≤ Subgroup.centralizer ({s} : Set (PGL2 K)) := by
    intro V s hVcyc hsV x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    rcases hVcyc with ⟨a, ha⟩
    rcases ha ⟨x, hx⟩ with ⟨m, hm⟩
    rcases ha ⟨s, hsV⟩ with ⟨n, hn⟩
    have hc : (⟨x, hx⟩ : V) * (⟨s, hsV⟩ : V) =
        (⟨s, hsV⟩ : V) * (⟨x, hx⟩ : V) := by
      calc
        (⟨x, hx⟩ : V) * (⟨s, hsV⟩ : V) = a ^ m * a ^ n := by
          simp [hm, hn]
        _ = a ^ (m + n) := by rw [_root_.zpow_add]
        _ = a ^ (n + m) := by rw [add_comm]
        _ = a ^ n * a ^ m := by rw [_root_.zpow_add]
        _ = (⟨s, hsV⟩ : V) * (⟨x, hx⟩ : V) := by
          simp [← hn, ← hm]
    simpa using congrArg Subtype.val hc
  rcases hUPGLcard with hTminus | hTplus
  · left
    refine ⟨hUcard.trans hTminus, ?_⟩
    obtain ⟨wS, hScyc, hScard, hsS, hsI, hwSnot, hwS2,
      hwSinv, hCS, _hDcard, hSnotJ⟩ :=
      pgl2_fullSplitTorus_centralizer_data K hK
    let S : Subgroup (PGL2 K) := (pGammaL2FullSplitTorus K).range
    let sS : PGL2 K := pGammaL2FullSplitTorus K (-1 : Kˣ)
    have hhalfEven : Even ((Nat.card K - 1) / 2) := by
      rw [← hTminus]
      exact hUPGLeven
    have hqsubtwo : Nat.card K - 1 = 2 * ((Nat.card K - 1) / 2) := by
      have htwo : 2 ∣ Nat.card K - 1 := by
        rcases hKodd with ⟨k, hk⟩
        use k
        omega
      rw [mul_comm]
      exact (Nat.div_mul_cancel htwo).symm
    have hsJ : sS ∈ commutator (PGL2 K) := by
      apply pgl2_torus_involution_mem_commutator hJindex S hScyc hsS
        (by simpa [pow_two] using hsI.2) hsI.1
        (m := (Nat.card K - 1) / 2)
      · change Nat.card (pGammaL2FullSplitTorus K).range =
          2 * ((Nat.card K - 1) / 2)
        exact hScard.trans hqsubtwo
      · exact hhalfEven
      · exact hSnotJ
    obtain ⟨g, _hgJ, hg⟩ := pgl2_inner_involutions_conjugate
      hK hcard htauJ htauPGLinv hsJ hsI
    let X : Subgroup (PGL2 K) := UPGL.map (MulAut.conj g).toMonoidHom
    have hXcyc : IsCyclic X := by
      let ex : UPGL ≃* X := Subgroup.equivMapOfInjective UPGL
        (MulAut.conj g).toMonoidHom (MulAut.conj g).injective
      exact (MulEquiv.isCyclic ex).mp hUPGLcyc
    have hsX : sS ∈ X := by
      exact Subgroup.mem_map.mpr ⟨tauPGL, htauUPGL, by
        simpa [sS, MulAut.conj_apply] using hg⟩
    have hXleS : X ≤ S :=
      cyclic_subgroup_containing_involution_le_reflected_torus
        hsI S wS hScyc hsS
        (by constructor
            · intro h1
              apply hwSnot
              rw [h1]
              exact S.one_mem
            · simpa [pow_two] using hwS2)
        hwSnot hwSinv hCS hXcyc
        (cyclic_le_centralizer X sS hXcyc hsX) hsX
    let Astd : Subgroup (PGL2 K) := U0P.map (MulAut.conj g).toMonoidHom
    have hAstdleX : Astd ≤ X :=
      Subgroup.map_mono (f := (MulAut.conj g).toMonoidHom) hU0Ple
    have hAstdleS : Astd ≤ S := hAstdleX.trans hXleS
    have hXinner : X ≤ commutator (PGL2 K) := by
      intro x hx
      rcases Subgroup.mem_map.mp hx with ⟨y, hy, rfl⟩
      exact (inferInstance : (commutator (PGL2 K)).Normal).conj_mem
        y (hUPGLinner hy) g
    have hAstdinner : Astd ≤ commutator (PGL2 K) := hAstdleX.trans hXinner
    let zS : PGL2 K := g * b0.left * (pgl2FieldAut K sigma g)⁻¹
    have hAstdconj : ∀ x : PGL2 K, x ∈ Astd →
        zS * pgl2FieldAut K sigma x * zS⁻¹ = x := by
      intro x hx
      rcases Subgroup.mem_map.mp hx with ⟨y, hy, rfl⟩
      exact pgl2_semilinear_conjugate_transport sigma g b0.left y
        (hsemiconj y hy)
    let Tsplit : Kˣ →* PGL2 K := pGammaL2FullSplitTorus K
    let B : Subgroup Kˣ := Astd.comap Tsplit
    have hBmap : B.map Tsplit = Astd := by
      apply le_antisymm
      · exact Subgroup.map_comap_le Tsplit Astd
      · intro x hx
        rcases hAstdleS hx with ⟨b, hb⟩
        exact Subgroup.mem_map.mpr ⟨b, by
          apply Subgroup.mem_comap.mpr
          simpa [Tsplit, hb] using hx, hb⟩
    have hBcard : Nat.card B = Nat.card Astd := by
      rw [← hBmap]
      exact (Subgroup.card_map_of_injective
        (K := B) (pGammaL2FullSplitTorus_injective K)).symm
    have hAstdcard : Nat.card Astd = Nat.card U0P :=
      Subgroup.card_map_of_injective (MulAut.conj g).injective
    have hdvd := pGammaL2_splitTorus_semilinearConjugate_fixedSubfield
      hK hcard sigma p hp hpodd hsigord hhalfEven zS B
      (by intro b hb
          apply hAstdinner
          have : Tsplit b ∈ Astd := Subgroup.mem_comap.mp hb
          simpa [Tsplit] using this)
      (by intro b hb
          rw [← pGammaL2FullSplitTorus_map_field]
          apply hAstdconj
          have : Tsplit b ∈ Astd := Subgroup.mem_comap.mp hb
          simpa [Tsplit] using this)
    rw [hBcard, hAstdcard, hU0Pcard] at hdvd
    exact hdvd
  · right
    refine ⟨hUcard.trans hTplus, ?_⟩
    let : Fintype R := Fintype.ofFinite R
    have hcharR : ringChar R ≠ 2 := by
      intro hchar
      let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      have hdvd : 2 ∣ Fintype.card R :=
        (prime_dvd_char_iff_dvd_card (R := R) (p := 2)).mp (by
          simp [hchar])
      apply hrOdd.not_two_dvd_nat
      simpa [Nat.card_eq_fintype_card] using hdvd
    obtain ⟨lamR, hlamNS⟩ := FiniteField.exists_nonsquare hcharR
    let lam : K := (lamR : R)
    obtain ⟨sN, wN, hNcyc, hNcard, hsN, hsNI, hwN2, hwNnot,
      hwNinv, hCN, _hDNcard, _hNnotRange, hNnotJ⟩ :=
      pgl2_concrete_nonsplit_torus_centralizer_data K hK
        lam (fun hsquare => hlamNS
          ((fixedSubfield_isSquare_iff K sigma p hp hpodd hsigord lamR).mp
            hsquare))
    let SN : Subgroup (PGL2 K) := pgl2ConcreteNonsplitTorus K lam
    have hhalfEven : Even ((Nat.card K + 1) / 2) := by
      rw [← hTplus]
      exact hUPGLeven
    have hqaddtwo : Nat.card K + 1 = 2 * ((Nat.card K + 1) / 2) := by
      have htwo : 2 ∣ Nat.card K + 1 := by
        rcases hKodd with ⟨k, hk⟩
        use k + 1
        omega
      rw [mul_comm]
      exact (Nat.div_mul_cancel htwo).symm
    have hsNJ : sN ∈ commutator (PGL2 K) := by
      apply pgl2_torus_involution_mem_commutator hJindex SN hNcyc hsN
        (by simpa [pow_two] using hsNI.2) hsNI.1
        (m := (Nat.card K + 1) / 2)
      · change Nat.card (pgl2ConcreteNonsplitTorus K lam) =
          2 * ((Nat.card K + 1) / 2)
        exact hNcard.trans hqaddtwo
      · exact hhalfEven
      · exact hNnotJ
    obtain ⟨g, _hgJ, hg⟩ := pgl2_inner_involutions_conjugate
      hK hcard htauJ htauPGLinv hsNJ hsNI
    let X : Subgroup (PGL2 K) := UPGL.map (MulAut.conj g).toMonoidHom
    have hXcyc : IsCyclic X := by
      let ex : UPGL ≃* X := Subgroup.equivMapOfInjective UPGL
        (MulAut.conj g).toMonoidHom (MulAut.conj g).injective
      exact (MulEquiv.isCyclic ex).mp hUPGLcyc
    have hsX : sN ∈ X := by
      exact Subgroup.mem_map.mpr ⟨tauPGL, htauUPGL, by
        simpa [MulAut.conj_apply] using hg⟩
    have hXleN : X ≤ SN :=
      cyclic_subgroup_containing_involution_le_reflected_torus
        hsNI SN wN hNcyc hsN
        (by constructor
            · intro h1
              apply hwNnot
              rw [h1]
              exact SN.one_mem
            · simpa [pow_two] using hwN2)
        hwNnot hwNinv hCN hXcyc
        (cyclic_le_centralizer X sN hXcyc hsX) hsX
    let Astd : Subgroup (PGL2 K) := U0P.map (MulAut.conj g).toMonoidHom
    have hAstdleX : Astd ≤ X :=
      Subgroup.map_mono (f := (MulAut.conj g).toMonoidHom) hU0Ple
    have hAstdleN : Astd ≤ SN := hAstdleX.trans hXleN
    have hXinner : X ≤ commutator (PGL2 K) := by
      intro x hx
      rcases Subgroup.mem_map.mp hx with ⟨y, hy, rfl⟩
      exact (inferInstance : (commutator (PGL2 K)).Normal).conj_mem
        y (hUPGLinner hy) g
    have hAstdinner : Astd ≤ commutator (PGL2 K) := hAstdleX.trans hXinner
    let zN : PGL2 K := g * b0.left * (pgl2FieldAut K sigma g)⁻¹
    have hAstdconj : ∀ x : PGL2 K, x ∈ Astd →
        zN * pgl2FieldAut K sigma x * zN⁻¹ = x := by
      intro x hx
      rcases Subgroup.mem_map.mp hx with ⟨y, hy, rfl⟩
      exact pgl2_semilinear_conjugate_transport sigma g b0.left y
        (hsemiconj y hy)
    have hAstdcard : Nat.card Astd = Nat.card U0P :=
      Subgroup.card_map_of_injective (MulAut.conj g).injective
    have hdvd :=
      pGammaL2_nonsplitTorus_semilinearConjugate_fixedSubfield
        hK hcard sigma p hp hpodd hsigord lam lamR.2 hlamNS zN Astd
        hAstdleN hAstdinner hAstdconj
    rw [hAstdcard, hU0Pcard] at hdvd
    exact hdvd

end CFSG.GorensteinWalter
