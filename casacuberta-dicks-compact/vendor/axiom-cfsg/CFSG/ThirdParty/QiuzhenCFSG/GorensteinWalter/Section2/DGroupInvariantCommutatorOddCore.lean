/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/DGroupInvariantCommutatorOddCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.IG1114
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ASevenInvariantOddPSubgroupCentralized
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.InvariantOddPSubgroupCentralizedMulEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearRingEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InvariantOddPSubgroupCentralized
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2InvariantOddPSubgroupCentralized
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.SFourInvariantOddPSubgroupCentralized
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Nat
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
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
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
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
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
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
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
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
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
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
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

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

/-- In a D-group, the commutator of an odd-prime subgroup invariant under
the centralizer of an involution with that involution lies in the odd core. -/
public theorem commutator_le_pPrimeCore_of_isDGroup
    {X : Type u} [Group X] [Finite X]
    (P : Subgroup X) (p : ℕ) (hD : IsDGroup X)
    (hp : p.Prime) (hpodd : Odd p) (hPp : IsPGroup p P)
    {t : X} (ht : IsInvolution t)
    (hPinv : Subgroup.centralizer ({t} : Set X) ≤
      Subgroup.normalizer (P : Set X)) :
    ⁅P, Subgroup.zpowers t⁆ ≤ pPrimeCore 2 X := by
  classical
  let : Fact p.Prime := ⟨hp⟩
  let O : Subgroup X := pPrimeCore 2 X
  let : O.Normal := by dsimp [O]; infer_instance
  let q : X →* (X ⧸ O) := QuotientGroup.mk' O
  let Pbar : Subgroup (X ⧸ O) := P.map q
  let tbar : X ⧸ O := q t
  let T : Subgroup X := Subgroup.zpowers t
  let Tbar : Subgroup (X ⧸ O) := Subgroup.zpowers tbar
  have hPbarp : IsPGroup p Pbar := IsPGroup.map hPp q
  have htbar2 : tbar ^ 2 = 1 := by
    simpa [tbar] using congrArg q ht.2
  have hmap_finish (hcommbar : ⁅Pbar, Tbar⁆ = ⊥) :
      ⁅P, Subgroup.zpowers t⁆ ≤ O := by
    have hmapbot : (⁅P, Subgroup.zpowers t⁆).map q = ⊥ := by
      rw [Subgroup.map_commutator, MonoidHom.map_zpowers]
      simpa [Pbar, Tbar, tbar] using hcommbar
    have hleker : ⁅P, Subgroup.zpowers t⁆ ≤ q.ker :=
      (Subgroup.map_eq_bot_iff (H := ⁅P, Subgroup.zpowers t⁆) (f := q)).mp hmapbot
    simpa [q] using hleker
  by_cases htbarone : tbar = 1
  · apply hmap_finish
    simp [Tbar, htbarone]
  have htbar : IsInvolution tbar := ⟨htbarone, htbar2⟩
  have htorder : orderOf t = 2 :=
    orderOf_eq_prime (by simpa [pow_two] using ht.2) ht.1
  have hTcard : Nat.card T = 2 := by
    simp [T, Nat.card_zpowers, htorder]
  have hTtwo : IsPGroup 2 T := by
    refine IsPGroup.of_card (n := 1) ?_
    simp [hTcard]
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let : Fact (IsPGroup 2 T) := ⟨hTtwo⟩
  have hOcop : Nat.Coprime 2 (Nat.card O) := by
    simpa [O] using pPrimeCore_coprime_card (p := 2) (G := X)
  have hTmap : T.map q = Tbar := by
    simp [T, Tbar, tbar]
  have hcentT : Subgroup.centralizer (T : Set X) =
      Subgroup.centralizer ({t} : Set X) := by
    dsimp [T]
    rw [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure]
  have hcentTbar : Subgroup.centralizer (Tbar : Set (X ⧸ O)) =
      Subgroup.centralizer ({tbar} : Set (X ⧸ O)) := by
    dsimp [Tbar]
    rw [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure]
  have hcentLift : Subgroup.centralizer (Tbar : Set (X ⧸ O)) =
      (Subgroup.centralizer (T : Set X)).map q := by
    rw [← hTmap]
    exact centralizer_map_quotient_eq_map_centralizer
      (G := X) (p := 2) T O (by infer_instance) hOcop
  have hQinv : Subgroup.centralizer ({tbar} : Set (X ⧸ O)) ≤
      Subgroup.normalizer (Pbar : Set (X ⧸ O)) := by
    intro c hc
    have hcTbar : c ∈ Subgroup.centralizer (Tbar : Set (X ⧸ O)) := by
      rwa [hcentTbar]
    rw [hcentLift] at hcTbar
    rcases Subgroup.mem_map.mp hcTbar with ⟨a, haT, rfl⟩
    have ha : a ∈ Subgroup.centralizer ({t} : Set X) := by
      rwa [← hcentT]
    apply Subgroup.le_normalizer_map q
    exact Subgroup.mem_map.mpr ⟨a, hPinv ha, rfl⟩
  have hTbarCent : Tbar ≤
      Subgroup.centralizer ({tbar} : Set (X ⧸ O)) := by
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    rcases Subgroup.mem_zpowers_iff.mp hx with ⟨n, rfl⟩
    exact (Commute.refl tbar).zpow_left n
  have hTbarNormP : Tbar ≤
      Subgroup.normalizer (Pbar : Set (X ⧸ O)) :=
    hTbarCent.trans hQinv
  have hcommbar : ⁅Pbar, Tbar⁆ = ⊥ := by
    rcases hD with ⟨_hSylow, htwo⟩ | ⟨_hSylow, e7⟩ |
        ⟨_hSylow, K, hKprime, L, hLnormal, hLindex, hLmodel⟩
    · have hPbar2 : IsPGroup 2 Pbar := by
        exact (show IsPGroup 2 (X ⧸ pPrimeCore 2 X) from htwo).to_subgroup Pbar
      have hpne2 : p ≠ 2 := by
        intro h
        subst p
        exact hpodd.not_two_dvd_nat (by norm_num)
      have hcop : Nat.Coprime (Nat.card Pbar) (Nat.card Pbar) :=
        IsPGroup.coprime_card_of_ne p 2 hpne2 Pbar Pbar hPbarp hPbar2
      have hcard : Nat.card Pbar = 1 :=
        Nat.eq_one_of_dvd_coprimes hcop (dvd_refl _) (dvd_refl _)
      have hPbarbot : Pbar = ⊥ := Subgroup.eq_bot_of_card_eq Pbar hcard
      simp [hPbarbot]
    · let e : (X ⧸ O) ≃* alternatingGroup (Fin 7) := by
        simpa [O] using e7.some
      have hPbarcent : Pbar ≤
          Subgroup.centralizer ({tbar} : Set (X ⧸ O)) :=
        invariant_oddP_subgroup_centralized_of_mulEquiv e p
          (fun R hRp s hs hRinv =>
            aSeven_invariant_oddP_subgroup_centralized
              p hp hpodd R hRp hs hRinv)
          Pbar hPbarp htbar hQinv
      rw [Subgroup.commutator_eq_bot_iff_le_centralizer]
      rwa [hcentTbar]
    · let : L.Normal := hLnormal
      have htL : tbar ∈ L := by
        let qL : (X ⧸ O) →* ((X ⧸ O) ⧸ L) := QuotientGroup.mk' L
        have hq2 : (qL tbar) ^ 2 = 1 := by
          simpa [qL] using congrArg qL htbar2
        have hord2 : orderOf (qL tbar) ∣ 2 :=
          orderOf_dvd_of_pow_eq_one hq2
        have hordCard : orderOf (qL tbar) ∣ Nat.card ((X ⧸ O) ⧸ L) :=
          orderOf_dvd_natCard (qL tbar)
        have hcardIndex : Nat.card ((X ⧸ O) ⧸ L) = L.index := by
          exact (Subgroup.index_eq_card L).symm
        rcases (Nat.dvd_prime Nat.prime_two).mp hord2 with hone | htwo
        · have hqone : qL tbar = 1 := orderOf_eq_one_iff.mp hone
          exact (QuotientGroup.eq_one_iff tbar).mp (by simpa [qL] using hqone)
        · exfalso
          have h2dvd : 2 ∣ L.index := by
            have h2card : 2 ∣ Nat.card ((X ⧸ O) ⧸ L) := by
              simpa only [htwo] using hordCard
            simpa only [hcardIndex] using h2card
          exact hLindex.not_two_dvd_nat h2dvd
      have hTbarL : Tbar ≤ L :=
        Subgroup.zpowers_le.mpr (by simpa [Tbar] using htL)
      let C : Subgroup (X ⧸ O) := ⁅Pbar, Tbar⁆
      let R : Subgroup (X ⧸ O) := Pbar ⊓ L
      have hCleP : C ≤ Pbar := by
        simpa [C] using
          (Subgroup.le_normalizer_iff_commutator_le_left
            (H := Tbar) (K := Pbar)).mp hTbarNormP
      have hPbarNormL : Pbar ≤ Subgroup.normalizer (L : Set (X ⧸ O)) := by
        rw [L.normalizer_eq_top]
        exact le_top
      have hPbarLleL : ⁅Pbar, L⁆ ≤ L := by
        rw [Subgroup.commutator_comm]
        exact (Subgroup.le_normalizer_iff_commutator_le_left
          (H := Pbar) (K := L)).mp hPbarNormL
      have hCleL : C ≤ L := by
        exact (Subgroup.commutator_mono le_rfl hTbarL).trans hPbarLleL
      have hCleR : C ≤ R := fun x hx => ⟨hCleP hx, hCleL hx⟩
      let tL : L := ⟨tbar, htL⟩
      have htLinv : IsInvolution tL := by
        constructor
        · intro htLone
          exact htbarone (congrArg Subtype.val htLone)
        · exact Subtype.ext htbar2
      let RL : Subgroup L := R.subgroupOf L
      have hRp : IsPGroup p R := hPbarp.to_inf_left
      have hRleL : R ≤ L := inf_le_right
      have hRLp : IsPGroup p RL :=
        hRp.of_equiv (Subgroup.subgroupOfEquivOfLe hRleL).symm
      have hRLinv : Subgroup.centralizer ({tL} : Set L) ≤
          Subgroup.normalizer (RL : Set L) := by
        intro c hc
        have hcQ : (c : X ⧸ O) ∈
            Subgroup.centralizer ({tbar} : Set (X ⧸ O)) := by
          rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
          exact congrArg Subtype.val
            (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc)
        have hcNormP : (c : X ⧸ O) ∈
            Subgroup.normalizer (Pbar : Set (X ⧸ O)) := hQinv hcQ
        have hcNormL : (c : X ⧸ O) ∈
            Subgroup.normalizer (L : Set (X ⧸ O)) := by
          rw [L.normalizer_eq_top]
          trivial
        rw [Subgroup.mem_normalizer_iff]
        intro x
        change ((x : X ⧸ O) ∈ Pbar ∧ (x : X ⧸ O) ∈ L ↔
          (c : X ⧸ O) * (x : X ⧸ O) * (c : X ⧸ O)⁻¹ ∈ Pbar ∧
            (c : X ⧸ O) * (x : X ⧸ O) * (c : X ⧸ O)⁻¹ ∈ L)
        exact and_congr
          ((Subgroup.mem_normalizer_iff.mp hcNormP) (x : X ⧸ O))
          ((Subgroup.mem_normalizer_iff.mp hcNormL) (x : X ⧸ O))
      rcases hKprime with ⟨r, f, hr, hrodd, hf, hKcard⟩
      let : Fact r.Prime := ⟨hr⟩
      have hKodd : Odd (Nat.card K) := by
        rw [hKcard]
        exact hrodd.pow
      have hKprime' : IsOddPrimePower (Nat.card K) :=
        ⟨r, f, hr, hrodd, hf, hKcard⟩
      let : Finite (PGL2 K) :=
        Finite.of_surjective Matrix.ProjGenLinGroup.mk
          Matrix.ProjGenLinGroup.mk_surjective
      have hRLcent : RL ≤ Subgroup.centralizer ({tL} : Set L) := by
        rcases hLmodel with hpsl | hpgl
        · exact invariant_oddP_subgroup_centralized_of_mulEquiv
            hpsl.some p
            (fun U hUp s hs hUinv =>
              psl2_invariant_oddP_subgroup_centralized
                hKcard hrodd hpodd U hUp hs hUinv)
            RL hRLp htLinv hRLinv
        · by_cases hK3 : Nat.card K = 3
          · let : Fintype K := Fintype.ofFinite K
            have hKFintype : Fintype.card K = 3 := by
              simpa [Nat.card_eq_fintype_card] using hK3
            let eK : ZMod 3 ≃+* K :=
              ZMod.ringEquivOfPrime K Nat.prime_three hKFintype
            let eModel : PGL2 K ≃* Equiv.Perm (Fin 4) :=
              (pgl2RingEquiv eK).symm.trans pgl2_three_equiv_perm
            exact invariant_oddP_subgroup_centralized_of_mulEquiv
              (hpgl.some.trans eModel) p
              (fun U hUp s hs hUinv =>
                sFour_invariant_oddP_subgroup_centralized
                  p hp hpodd U hUp hs hUinv)
              RL hRLp htLinv hRLinv
          · have hKone : 1 < Nat.card K := Finite.one_lt_card
            have hKgt : 3 < Nat.card K := by
              rcases hKodd with ⟨a, ha⟩
              omega
            exact invariant_oddP_subgroup_centralized_of_mulEquiv
              hpgl.some p
              (fun U hUp s hs hUinv =>
                pgl2_invariant_oddP_subgroup_centralized
                  K hKprime' hKgt p hp hpodd U hUp hs hUinv)
              RL hRLp htLinv hRLinv
      have hRcent : R ≤
          Subgroup.centralizer ({tbar} : Set (X ⧸ O)) := by
        intro x hxR
        let xL : L := ⟨x, hxR.2⟩
        have hxRL : xL ∈ RL := hxR
        have hxCent := hRLcent hxRL
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        exact congrArg Subtype.val
          (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxCent)
      have hCcent : C ≤
          Subgroup.centralizer ({tbar} : Set (X ⧸ O)) :=
        hCleR.trans hRcent
      have hCTbot : ⁅C, Tbar⁆ = ⊥ := by
        rw [Subgroup.commutator_eq_bot_iff_le_centralizer]
        rwa [hcentTbar]
      have hTbarTwo : IsPGroup 2 Tbar := by
        rw [← hTmap]
        exact IsPGroup.map hTtwo q
      have hpne2 : p ≠ 2 := by
        intro h
        subst p
        exact hpodd.not_two_dvd_nat (by norm_num)
      have hcop : Nat.Coprime (Nat.card Tbar) (Nat.card Pbar) :=
        IsPGroup.coprime_card_of_ne 2 p hpne2.symm
          Tbar Pbar hTbarTwo hPbarp
      have hCself : ⁅C, Tbar⁆ = C := by
        simpa [C] using
          BenderSuzuki.ig1114_commutator_idempotent_of_coprime
            Pbar Tbar hcop hTbarNormP
      change C = ⊥
      exact hCself.symm.trans hCTbot
  exact hmap_finish hcommbar

end CFSG.GorensteinWalter
