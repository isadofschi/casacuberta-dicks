/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGL2KleinFourCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourCentralizerTransport
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourExceptionTransport
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearRingEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InnerAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InnerInvolutionFusion
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2LowTorus
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2OuterInvolutionFusion
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2TorusCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2TorusInvolutionDerived
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ReflectedCyclicKleinFourCentralizer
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
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Perm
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
public import Mathlib.LinearAlgebra.Matrix.Block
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
public import Mathlib.NumberTheory.Multiplicity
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
# Klein-four centralizers in odd PGL₂

Every involution of odd `PGL₂(K)` is fused either to the distinguished outer
involution of the low torus or to the involution of the opposite high torus.
Both standard involutions have a reflected cyclic centralizer.  Consequently
no Klein four can centralize a nontrivial odd cyclic subgroup.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open Matrix
open scoped MatrixGroups

universe u

private theorem pgl2_no_kleinFour_of_conjugate_torus_centralizer
    {K : Type u} [Field K] [Finite K]
    (A V : Subgroup (PGL2 K))
    (hAcyc : IsCyclic A) (hAne : A ≠ ⊥) (hAodd : Odd (Nat.card A))
    (hVK : IsKleinFour V)
    (hVcent : V ≤ Subgroup.centralizer (A : Set (PGL2 K)))
    {t : PGL2 K} (htV : t ∈ V)
    (U : Subgroup (PGL2 K)) {s w : PGL2 K}
    (hUcyc : IsCyclic U) (hwU : w ∉ U) (hwsq : w * w = 1)
    (hwinv : ∀ x : PGL2 K, x ∈ U → w * x * w⁻¹ = x⁻¹)
    (hcent : Subgroup.centralizer ({s} : Set (PGL2 K)) =
      U ⊔ Subgroup.zpowers w)
    (hts : IsConj t s) :
    False := by
  classical
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  obtain ⟨g, hg⟩ := isConj_iff.mp hts
  let e : PGL2 K ≃* PGL2 K := MulAut.conj g
  let A0 : Subgroup (PGL2 K) := A.map e.toMonoidHom
  let V0 : Subgroup (PGL2 K) := V.map e.toMonoidHom
  let eA : A ≃* A0 :=
    Subgroup.equivMapOfInjective A e.toMonoidHom e.injective
  have hA0cyc : IsCyclic A0 := eA.isCyclic.mp hAcyc
  have hA0ne : A0 ≠ ⊥ := by
    intro hbot
    apply hAne
    exact (Subgroup.map_eq_bot_iff_of_injective
      (H := A) (f := e.toMonoidHom) e.injective).mp hbot
  have hA0odd : Odd (Nat.card A0) := by
    rw [Subgroup.card_map_of_injective e.injective]
    exact hAodd
  have hV0K : IsKleinFour V0 :=
    isKleinFour_map_mulEquiv V hVK e
  have hV0cent : V0 ≤ Subgroup.centralizer (A0 : Set (PGL2 K)) :=
    centralizer_map_le_of_mulEquiv e A V hVcent
  have hsV0 : s ∈ V0 :=
    Subgroup.mem_map.mpr ⟨t, htV, hg⟩
  have hA0leC : A0 ≤ Subgroup.centralizer ({s} : Set (PGL2 K)) := by
    intro a ha
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (Subgroup.mem_centralizer_iff.mp (hV0cent hsV0)) a ha
  have hV0leC : V0 ≤ Subgroup.centralizer ({s} : Set (PGL2 K)) := by
    let : IsKleinFour V0 := hV0K
    let : IsMulCommutative V0 := IsKleinFour.isMulCommutative
    intro v hv
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact congrArg Subtype.val
      ((IsKleinFour.isMulCommutative (G := V0)).is_comm.comm
        ⟨v, hv⟩ ⟨s, hsV0⟩)
  have hA0leD : A0 ≤ U ⊔ Subgroup.zpowers w := by
    rw [← hcent]
    exact hA0leC
  have hV0leD : V0 ≤ U ⊔ Subgroup.zpowers w := by
    rw [← hcent]
    exact hV0leC
  exact no_kleinFour_centralizes_odd_subgroup_of_reflected_cyclic_join
    U A0 V0 w hUcyc hwU hwsq hwinv hA0leD hV0leD hA0ne hA0odd
      hV0K hV0cent

/-- No Klein four in odd `PGL₂(K)` centralizes a nontrivial odd cyclic
subgroup. -/
public theorem pgl2_no_kleinFour_centralizes_odd_cyclic
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K))
    (A V : Subgroup (PGL2 K))
    (hAcyc : IsCyclic A) (hAne : A ≠ ⊥) (hAodd : Odd (Nat.card A))
    (hVK : IsKleinFour V)
    (hVcent : V ≤ Subgroup.centralizer (A : Set (PGL2 K))) :
    False := by
  classical
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  have hqge : 3 ≤ Nat.card K := by
    rcases hK with ⟨p, n, hp, hpodd, hn, hcard⟩
    have hpne2 : p ≠ 2 := by
      intro hp2
      subst p
      exact hpodd.not_two_dvd_nat (by simp)
    have hpge : 3 ≤ p := by
      have hp2 := hp.two_le
      omega
    rw [hcard]
    exact hpge.trans (by
      calc
        p = p ^ 1 := by simp
        _ ≤ p ^ n := Nat.pow_le_pow_right (by omega) hn)
  by_cases hq3 : Nat.card K = 3
  · let : Fintype K := Fintype.ofFinite K
    have hFcard : Fintype.card K = 3 := by
      simpa [Nat.card_eq_fintype_card] using hq3
    let eK : ZMod 3 ≃+* K :=
      ZMod.ringEquivOfPrime K Nat.prime_three hFcard
    let e : PGL2 K ≃* Equiv.Perm (Fin 4) :=
      (pgl2RingEquiv eK).symm.trans pgl2_three_equiv_perm
    exact no_kleinFour_centralizes_odd_cyclic_of_mulEquiv_perm_four
      e A V hAcyc hAne hAodd hVK hVcent
  · have hcard : 3 < Nat.card K := by omega
    have hqOdd : Odd (Nat.card K) := by
      rcases hK with ⟨p, n, hp, hpodd, hn, hKcard⟩
      rw [hKcard]
      exact hpodd.pow
    let J : Subgroup (PGL2 K) := commutator (PGL2 K)
    have hJindex : J.index = 2 := by
      dsimp [J]
      rw [pgl2_commutator_eq_psl2_range_of_card_gt_three K hK hcard]
      exact pgl2_psl2Range_index_eq_two K hK
    obtain ⟨Ulow, sout, tin, wlow, hUlowcyc, hUlowhalf,
      hUlowcard, hsoutU, hsoutJ, hsoutne, hsoutsq, htinJ, htinU,
      htinsq, htinInv, htinRel, hwlowU, hwlowsq, hwlowInv, hcentlow⟩ :=
      pgl2_low_two_part_torus_reflection_data K hK hcard
    by_cases hVJ : V ≤ J
    · let : Fintype V := Fintype.ofFinite V
      have hlt : 1 < Fintype.card V := by
        rw [← Nat.card_eq_fintype_card, hVK.card_four]
        norm_num
      obtain ⟨tv, htvne⟩ := Fintype.exists_ne_of_one_lt_card hlt (1 : V)
      let t : PGL2 K := (tv : V)
      have htV : t ∈ V := tv.2
      have htne : t ≠ 1 := by
        intro h
        apply htvne
        exact Subtype.ext h
      have htsq : t * t = 1 :=
        congrArg Subtype.val (hVK.mul_self tv)
      have htI : IsInvolution t :=
        ⟨htne, by simpa [pow_two] using htsq⟩
      have htJ : t ∈ J := hVJ htV
      by_cases hUminus : Nat.card Ulow = Nat.card K - 1
      · obtain ⟨U0, s0, w0, hU0cyc, hU0card, hs0U, hs0sq, hs0ne,
          hw0U, hw0sq, hw0inv, hcent0, hU0cross⟩ :=
          pgl2_nonsplit_torus_centralizer_data K hqOdd
        have hU0crossJ : ¬ U0 ≤ J := by
          intro hle
          apply hU0cross hqOdd
          simpa [J, pgl2_commutator_eq_psl2_range_of_card_gt_three
            K hK hcard] using hle
        let m : ℕ := (Nat.card K + 1) / 2
        have hU0two : Nat.card U0 = 2 * m := by
          dsimp [m]
          rw [hU0card]
          rcases hqOdd with ⟨a, ha⟩
          omega
        have hmeven : Even m := by
          have hminusOdd : Odd ((Nat.card K - 1) / 2) := by
            simpa [hUminus] using hUlowhalf
          have hplus : (Nat.card K - 1) / 2 + 1 = (Nat.card K + 1) / 2 := by
            rcases hqOdd with ⟨a, ha⟩
            omega
          dsimp [m]
          rw [← hplus]
          rcases hminusOdd with ⟨a, ha⟩
          exact ⟨a + 1, by omega⟩
        have hs0J : s0 ∈ J :=
          pgl2_torus_involution_mem_commutator hJindex U0 hU0cyc
            hs0U hs0sq hs0ne hU0two hmeven hU0crossJ
        have hs0I : IsInvolution s0 :=
          ⟨hs0ne, by simpa [pow_two] using hs0sq⟩
        obtain ⟨g, hgJ, hg⟩ :=
          pgl2_inner_involutions_conjugate hK hcard htJ htI hs0J hs0I
        exact pgl2_no_kleinFour_of_conjugate_torus_centralizer
          A V hAcyc hAne hAodd hVK hVcent htV U0 hU0cyc hw0U
            hw0sq hw0inv hcent0 (isConj_iff.mpr ⟨g, hg⟩)
      · have hUplus : Nat.card Ulow = Nat.card K + 1 :=
          hUlowcard.resolve_left hUminus
        obtain ⟨U0, s0, w0, hU0cyc, hU0card, hs0U, hs0sq, hs0ne,
          hw0U, hw0sq, hw0inv, hcent0, hU0cross⟩ :=
          pgl2_split_torus_centralizer_data K hqOdd
        have hU0crossJ : ¬ U0 ≤ J := by
          intro hle
          apply hU0cross hqOdd
          simpa [J, pgl2_commutator_eq_psl2_range_of_card_gt_three
            K hK hcard] using hle
        let m : ℕ := (Nat.card K - 1) / 2
        have hU0two : Nat.card U0 = 2 * m := by
          dsimp [m]
          rw [hU0card]
          rcases hqOdd with ⟨a, ha⟩
          omega
        have hmeven : Even m := by
          have hplusOdd : Odd ((Nat.card K + 1) / 2) := by
            simpa [hUplus] using hUlowhalf
          have hminus : (Nat.card K + 1) / 2 - 1 = (Nat.card K - 1) / 2 := by
            rcases hqOdd with ⟨a, ha⟩
            omega
          dsimp [m]
          rw [← hminus]
          rcases hplusOdd with ⟨a, ha⟩
          exact ⟨a, by omega⟩
        have hs0J : s0 ∈ J :=
          pgl2_torus_involution_mem_commutator hJindex U0 hU0cyc
            hs0U hs0sq hs0ne hU0two hmeven hU0crossJ
        have hs0I : IsInvolution s0 :=
          ⟨hs0ne, by simpa [pow_two] using hs0sq⟩
        obtain ⟨g, hgJ, hg⟩ :=
          pgl2_inner_involutions_conjugate hK hcard htJ htI hs0J hs0I
        exact pgl2_no_kleinFour_of_conjugate_torus_centralizer
          A V hAcyc hAne hAodd hVK hVcent htV U0 hU0cyc hw0U
            hw0sq hw0inv hcent0 (isConj_iff.mpr ⟨g, hg⟩)
    · obtain ⟨t, htV, htJ⟩ := IsConcreteLE.not_le_iff_exists.mp hVJ
      have htne : t ≠ 1 := by
        intro htone
        apply htJ
        simp [htone]
      let : IsKleinFour V := hVK
      have htsq : t * t = 1 :=
        congrArg Subtype.val (IsKleinFour.mul_self (⟨t, htV⟩ : V))
      have htI : IsInvolution t :=
        ⟨htne, by simpa [pow_two] using htsq⟩
      have hsoutI : IsInvolution sout :=
        ⟨hsoutne, by simpa [pow_two] using hsoutsq⟩
      have hconj : IsConj t sout :=
        pgl2_outer_involutions_conjugate K hK hcard htI hsoutI htJ hsoutJ
      exact pgl2_no_kleinFour_of_conjugate_torus_centralizer
        A V hAcyc hAne hAodd hVK hVcent htV Ulow hUlowcyc hwlowU
          hwlowsq hwlowInv hcentlow hconj

end CFSG.GorensteinWalter
