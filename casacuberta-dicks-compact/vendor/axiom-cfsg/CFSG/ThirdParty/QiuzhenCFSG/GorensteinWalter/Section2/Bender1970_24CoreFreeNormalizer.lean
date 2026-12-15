/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Bender1970_24CoreFreeNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.theorem_9_1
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
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Nilpotent
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.CommutatorSupLeOfCommutatorLeAndNormalize
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.InvolutionCentralizesNormalizedTwoSubgroup
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.NormalizerLeNormalizerCentralizer
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.OddQuotientFixedPointFree
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.PCoreFreeFixedPointsCentralize
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.SelfCommutatorFixedPointFreeQuotient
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
public import Mathlib.GroupTheory.FixedPointFree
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

namespace CFSG
end CFSG
open CFSG

/-!
# Bender §2.4: the Fitting normalizer in the core-free branch

For `D = C_{F(X)}(U)` and `R = N_{F(X)}(D)`, split the nilpotent group `R`
into its `2`-core and odd core.  Abelian Sylow `2`-subgroups put the first
part in `D`; coprime fixed-point lifting and the self-commutator action
control the second part modulo `D`.
-/

open scoped Pointwise commutatorElement

namespace CFSG.GorensteinWalter

universe u

/-- In the `O_p(X)=1` branch of solvable Bender §2.4, the normalizer in
`F(X)` of `C_{F(X)}(U)` centralizes `U` modulo that centralizer. -/
public theorem bender1970_2_4_coreFree_fittingNormalizer_commutator_le
    {X : Type u} [Group X] [Finite X]
    (U : Subgroup X) (p : ℕ) {t : X}
    (hsolv : Group.IsSolvable X) (hp : p.Prime)
    (hSylowTwo : ∀ S : Sylow 2 X,
      IsMulCommutative (S : Subgroup X))
    (ht : IsInvolution t) (hUp : IsPGroup p U)
    (hpcore : pCore p X = ⊥)
    (hUinv : Subgroup.centralizer ({t} : Set X) ≤
      Subgroup.normalizer (U : Set X))
    (hUcomm : ⁅U, Subgroup.zpowers t⁆ = U) :
    let F : Subgroup X := fittingSubgroup X
    let D : Subgroup X := F ⊓ Subgroup.centralizer (U : Set X)
    let R : Subgroup X := F ⊓ Subgroup.normalizer (D : Set X)
    ⁅R, U⁆ ≤ D := by
  classical
  let F : Subgroup X := fittingSubgroup X
  let D : Subgroup X := F ⊓ Subgroup.centralizer (U : Set X)
  let R : Subgroup X := F ⊓ Subgroup.normalizer (D : Set X)
  dsimp only
  have hFnormal : F.Normal := by
    dsimp [F]
    infer_instance
  have hFnil : Group.IsNilpotent F := by
    dsimp [F]
    infer_instance
  have hRleF : R ≤ F := inf_le_left
  have hRnormD : R ≤ Subgroup.normalizer (D : Set X) := inf_le_right
  have hDleF : D ≤ F := inf_le_left
  have hDleR : D ≤ R := by
    intro d hd
    exact ⟨hDleF hd, D.le_normalizer hd⟩
  have hUnormF : U ≤ Subgroup.normalizer (F : Set X) :=
    Subgroup.le_normalizer_of_normal
  have hUnormCU : U ≤
      Subgroup.normalizer (Subgroup.centralizer (U : Set X) : Set X) :=
    U.le_normalizer.trans (normalizer_le_normalizer_centralizer_subgroup U)
  have hUnormD : U ≤ Subgroup.normalizer (D : Set X) := by
    simpa [D] using
      ((le_inf hUnormF hUnormCU).trans
        Subgroup.inf_normalizer_le_normalizer_inf)
  have htCent : t ∈ Subgroup.centralizer ({t} : Set X) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
  have htnormU : t ∈ Subgroup.normalizer (U : Set X) := hUinv htCent
  have htnormF : t ∈ Subgroup.normalizer (F : Set X) :=
    (Subgroup.le_normalizer_of_normal
      (H := F) (K := (⊤ : Subgroup X))) (by simp)
  have htnormCU : t ∈
      Subgroup.normalizer (Subgroup.centralizer (U : Set X) : Set X) :=
    (normalizer_le_normalizer_centralizer_subgroup U) htnormU
  have htnormD : t ∈ Subgroup.normalizer (D : Set X) := by
    simpa [D] using
      (Subgroup.inf_normalizer_le_normalizer_inf ⟨htnormF, htnormCU⟩)
  have hUnormR : U ≤ Subgroup.normalizer (R : Set X) := by
    have hUnormND : U ≤
        Subgroup.normalizer (Subgroup.normalizer (D : Set X) : Set X) :=
      hUnormD.trans (Subgroup.normalizer (D : Set X)).le_normalizer
    simpa [R] using
      ((le_inf hUnormF hUnormND).trans
        Subgroup.inf_normalizer_le_normalizer_inf)
  have htnormR : t ∈ Subgroup.normalizer (R : Set X) := by
    have htnormND : t ∈
        Subgroup.normalizer (Subgroup.normalizer (D : Set X) : Set X) :=
      (Subgroup.normalizer (D : Set X)).le_normalizer htnormD
    simpa [R] using
      (Subgroup.inf_normalizer_le_normalizer_inf ⟨htnormF, htnormND⟩)
  have hRnil : Group.IsNilpotent R := by
    have hsub : Group.IsNilpotent (R.subgroupOf F) := by infer_instance
    exact Group.nilpotent_of_mulEquiv
      (G := R.subgroupOf F) (G' := R) (_h := hsub)
      (Subgroup.subgroupOfEquivOfLe hRleF)
  have hfixedF :
      F ⊓ Subgroup.centralizer ({t} : Set X) ≤ D := by
    simpa [D] using
      (normal_nilpotent_fixedPoints_le_centralizer_of_pCore_eq_bot
        U F p hp hUp hFnormal hFnil hpcore hUinv)
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let P : Subgroup R := pCore 2 R
  let K : Subgroup R := pPrimeCore 2 R
  let PX : Subgroup X := P.map R.subtype
  let KX : Subgroup X := K.map R.subtype
  let : Group.IsSolvable X := hsolv
  have : P.Characteristic := by
    dsimp [P]
    infer_instance
  have : K.Characteristic := by
    dsimp [K]
    infer_instance
  have htop : (⊤ : Subgroup R) ≤ P ⊔ K := by
    simpa [P, K] using
      (nilpotent_top_le_pCore_sup_pPrimeCore (Q := R) (p := 2) hRnil)
  have hRle : R ≤ PX ⊔ KX := by
    intro x hxR
    have hxint : (⟨x, hxR⟩ : R) ∈ P ⊔ K := htop trivial
    have hxmap : x ∈ (P ⊔ K).map R.subtype :=
      Subgroup.mem_map.mpr ⟨⟨x, hxR⟩, hxint, rfl⟩
    simpa [PX, KX, Subgroup.map_sup] using hxmap
  have hPXleR : PX ≤ R := by
    simpa [PX, P] using (Subgroup.map_subtype_le (H := R) (pCore 2 R))
  have hKXleR : KX ≤ R := by
    simpa [KX, K] using (Subgroup.map_subtype_le (H := R) (pPrimeCore 2 R))
  have hUnormPX : U ≤ Subgroup.normalizer (PX : Set X) :=
    hUnormR.trans
      (section9_normalizer_le_normalizer_map_subtype_of_characteristic
        (G := X) R P)
  have hUnormKX : U ≤ Subgroup.normalizer (KX : Set X) :=
    hUnormR.trans
      (section9_normalizer_le_normalizer_map_subtype_of_characteristic
        (G := X) R K)
  have htnormPX : t ∈ Subgroup.normalizer (PX : Set X) :=
    (section9_normalizer_le_normalizer_map_subtype_of_characteristic
      (G := X) R P) htnormR
  have htnormKX : t ∈ Subgroup.normalizer (KX : Set X) :=
    (section9_normalizer_le_normalizer_map_subtype_of_characteristic
      (G := X) R K) htnormR
  have hPXtwo : IsPGroup 2 PX := by
    simpa [PX, P] using
      (IsPGroup.map (pCore_isPGroup (G := R) (p := 2)) R.subtype)
  have hPXcent : PX ≤ Subgroup.centralizer ({t} : Set X) :=
    twoSubgroup_le_centralizer_involution_of_hasAbelianSylow
      PX hSylowTwo hPXtwo ht htnormPX
  have hPXleD : PX ≤ D := by
    intro x hx
    exact hfixedF ⟨hRleF (hPXleR hx), hPXcent hx⟩
  have hPXU : ⁅PX, U⁆ ≤ D :=
    (Subgroup.commutator_mono hPXleD le_rfl).trans
      ((Subgroup.le_normalizer_iff_commutator_le_left).mp hUnormD)
  have hKcardOdd : Odd (Nat.card K) :=
    Nat.coprime_two_left.mp (by
      simpa [K] using (pPrimeCore_coprime_card (G := R) (p := 2)))
  have hKXcard : Nat.card KX = Nat.card K := by
    simpa [KX] using
      (Subgroup.card_map_of_injective (K := K) (f := R.subtype)
        R.subtype_injective)
  have hKXodd : Odd (Nat.card KX) := by
    rw [hKXcard]
    exact hKcardOdd
  have hKXsolv : Group.IsSolvable KX := by infer_instance
  let DK : Subgroup X := KX ⊓ D
  have hDKleKX : DK ≤ KX := inf_le_left
  have hKXnormD : KX ≤ Subgroup.normalizer (D : Set X) :=
    hKXleR.trans hRnormD
  have hKXnormDK : KX ≤ Subgroup.normalizer (DK : Set X) := by
    simpa [DK] using
      ((le_inf KX.le_normalizer hKXnormD).trans
        Subgroup.inf_normalizer_le_normalizer_inf)
  have hDKnormalKX : (DK.subgroupOf KX).Normal := by
    rw [Subgroup.normal_subgroupOf_iff_le_normalizer hDKleKX]
    exact hKXnormDK
  have htnormDK : t ∈ Subgroup.normalizer (DK : Set X) := by
    simpa [DK] using
      (Subgroup.inf_normalizer_le_normalizer_inf ⟨htnormKX, htnormD⟩)
  have hUnormDK : U ≤ Subgroup.normalizer (DK : Set X) := by
    simpa [DK] using
      ((le_inf hUnormKX hUnormD).trans
        Subgroup.inf_normalizer_le_normalizer_inf)
  have hfixedDK :
      KX ⊓ Subgroup.centralizer ({t} : Set X) ≤ DK := by
    intro x hx
    exact ⟨hx.1, hfixedF ⟨hRleF (hKXleR hx.1), hx.2⟩⟩
  have hquotFixed : ∀ k : KX,
      t * (k : X) * t⁻¹ * (k : X)⁻¹ ∈ DK → (k : X) ∈ DK :=
    fixedPointFree_quotient_of_odd_solvable_and_fixedPoints_le
      KX DK hDKleKX hDKnormalKX htnormKX htnormDK ht hKXsolv hKXodd hfixedDK
  have hKXU_DK : ⁅KX, U⁆ ≤ DK :=
    commutator_le_of_selfCommutator_fixedPointFree_involution_quotient
      KX DK U hDKleKX hDKnormalKX hUnormKX htnormKX
      hUnormDK htnormDK ht hUcomm hquotFixed
  have hKXU : ⁅KX, U⁆ ≤ D := hKXU_DK.trans inf_le_right
  have hsupComm : ⁅PX ⊔ KX, U⁆ ≤ D :=
    commutator_sup_le_of_commutator_le_and_normalize
      PX KX U D hPXU hKXU
      (hPXleR.trans hRnormD) (hKXleR.trans hRnormD)
  exact (Subgroup.commutator_mono hRle le_rfl).trans hsupComm

end CFSG.GorensteinWalter
