/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallCardFourBenderCaseTwoConclusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardFourOrderSevenConclusion
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallCardH
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDefs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallStructure
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CyclicOrderThreeAutomorphism
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.OrderThreeNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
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
public import Mathlib.GroupTheory.Perm.Cycle.Type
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
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Disjoint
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
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import all CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallStructure

import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The structural conclusion in Bender's second order-four case

Once Bender's Case-2 incidence count gives ambient order 168, the standard
order-three subgroup in the Klein-four normalizer supplies the q = 7
Brauer--Suzuki--Wall conclusion.  The proof constructs its self-centralizing
dihedral normalizer directly, without low-order group recognition.
-/

namespace CFSG.GorensteinWalter

universe u

/-- In Bender's containment branch for |K| = 4, ambient order 168 forces
the full Brauer--Suzuki--Wall structural conclusion with parameter q = 7. -/
public theorem
    BrauerSuzukiWallHypotheses.conclusion_nonempty_of_card_K_eq_four_of_bender_case_two_of_card_eq_168
    {G : Type u} [Group G] [Finite G]
    (h : BrauerSuzukiWallHypotheses G)
    (hk : Nat.card h.K = 4)
    (V X : Subgroup G)
    (hV : IsKleinFour V)
    (hCentV : Subgroup.centralizer (V : Set G) = V)
    (hNcard : Nat.card (Subgroup.normalizer (V : Set G)) = 24)
    (hXle : X ≤ Subgroup.normalizer (V : Set G))
    (hXcard : Nat.card X = 3)
    (hcase : Subgroup.centralizer (X : Set G) ≤
      Subgroup.normalizer (V : Set G))
    (hGcard : Nat.card G = 168) :
    Nonempty (BrauerSuzukiWallConclusion G) := by
  classical
  let N : Subgroup G := Subgroup.normalizer (V : Set G)
  have hNcard' : Nat.card N = 24 := by simpa [N] using hNcard
  let XN : Subgroup N := X.subgroupOf N
  have hXNcard : Nat.card XN = 3 := by
    calc
      Nat.card XN = Nat.card X :=
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hXle).toEquiv
      _ = 3 := hXcard
  have hXNindex : XN.index = 8 := by
    have hmul := XN.card_mul_index
    rw [hXNcard, hNcard'] at hmul
    omega
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hXNp : IsPGroup 3 XN := by
    apply IsPGroup.of_card (n := 1)
    simp [hXNcard]
  have hthreeNotIndex : ¬ 3 ∣ XN.index := by
    rw [hXNindex]
    norm_num
  let P : Sylow 3 N := hXNp.toSylow hthreeNotIndex
  have hSylowDvd : Nat.card (Sylow 3 N) ∣ 8 := by
    simpa [P, hXNindex] using P.card_dvd_index
  have hSylowCard : Nat.card (Sylow 3 N) = 4 := by
    have hle : Nat.card (Sylow 3 N) ≤ 8 :=
      Nat.le_of_dvd (by norm_num) hSylowDvd
    have hmod : Nat.card (Sylow 3 N) % 3 = 1 := by
      have hm := (card_sylow_modEq_one 3 N :
        Nat.card (Sylow 3 N) ≡ 1 [MOD 3])
      change Nat.card (Sylow 3 N) % 3 = 1 % 3 at hm
      norm_num at hm
      exact hm
    have hpos : 0 < Nat.card (Sylow 3 N) := Nat.card_pos
    have hcases : Nat.card (Sylow 3 N) = 1 ∨
        Nat.card (Sylow 3 N) = 4 := by
      rcases (Nat.dvd_prime_pow Nat.prime_two
          (m := 3) (i := Nat.card (Sylow 3 N))).mp (by
            simpa using hSylowDvd) with ⟨i, hi, hcard⟩
      interval_cases i
      · exact Or.inl (by simpa using hcard)
      · simp only [pow_one] at hcard
        norm_num [hcard] at hmod
      · exact Or.inr (by norm_num at hcard ⊢; exact hcard)
      · norm_num at hcard
        norm_num [hcard] at hmod
    rcases hcases with hone | hfour
    · exfalso
      let : Subsingleton (Sylow 3 N) :=
        (Nat.card_eq_one_iff_unique.mp hone).1
      have hXNnormal : XN.Normal := by
        simpa [P] using Sylow.normal_of_subsingleton P
      have hVleN : V ≤ N := by
        simpa [N] using (Subgroup.le_normalizer (H := V))
      let VN : Subgroup N := V.subgroupOf N
      have hVNnormal : VN.Normal := by
        apply (Subgroup.normal_subgroupOf_iff_le_normalizer hVleN).mpr
        exact le_rfl
      have hdisjoint : Disjoint VN XN := by
        apply Subgroup.disjoint_of_coprime_natCard
        rw [natCard_subgroupOf_eq V N hVleN, hV.card_four, hXNcard]
        norm_num
      have hXleCentV : X ≤ Subgroup.centralizer (V : Set G) := by
        intro x hxX
        rw [Subgroup.mem_centralizer_iff]
        intro v hvV
        let xN : N := ⟨x, hXle hxX⟩
        let vN : N := ⟨v, hVleN hvV⟩
        have hcommN := Subgroup.commute_of_normal_of_disjoint
          VN XN hVNnormal hXNnormal hdisjoint vN xN hvV hxX
        exact congrArg Subtype.val hcommN.eq
      have hXleV : X ≤ V := by simpa [hCentV] using hXleCentV
      have hdvd : 3 ∣ Nat.card V := by
        rw [← hXcard]
        exact Subgroup.card_dvd_of_le hXleV
      rw [hV.card_four] at hdvd
      norm_num at hdvd
    · exact hfour
  have hPcoe : (P : Subgroup N) = XN :=
    IsPGroup.toSylow_coe hXNp hthreeNotIndex
  let R : Subgroup N := Subgroup.normalizer (XN : Set N)
  have hRindex : R.index = 4 := by
    have hnormEq :
        Subgroup.normalizer ((P : Subgroup N) : Set N) =
          Subgroup.normalizer (XN : Set N) :=
      congrArg (fun Q : Subgroup N => Subgroup.normalizer (Q : Set N)) hPcoe
    calc
      R.index = Nat.card (Sylow 3 N) := by
        change (Subgroup.normalizer (XN : Set N)).index = _
        rw [← hnormEq]
        exact P.card_eq_index_normalizer.symm
      _ = 4 := hSylowCard
  have hRcard : Nat.card R = 6 := by
    have hmul := R.card_mul_index
    rw [hRindex, hNcard'] at hmul
    omega
  obtain ⟨uR, huOrderR⟩ :=
    exists_prime_orderOf_dvd_card' (G := R) 2 (by rw [hRcard]; norm_num)
  let uN : N := (uR : N)
  let u : G := (uN : G)
  have huOrderN : orderOf uN = 2 := by
    simpa [uN] using (Subgroup.orderOf_coe uR).trans huOrderR
  have huOrder : orderOf u = 2 := by
    simpa [u] using (Subgroup.orderOf_coe uN).trans huOrderN
  have hu : IsInvolution u := by
    constructor
    · intro huone
      rw [huone, orderOf_one] at huOrder
      omega
    · rw [← huOrder]
      exact pow_orderOf_eq_one u
  have hXNcomm : IsMulCommutative XN := by
    let : IsCyclic XN := isCyclic_of_prime_card hXNcard
    exact IsCyclic.isMulCommutative
  let CN : Subgroup N := Subgroup.centralizer (XN : Set N)
  have hXNleCN : XN ≤ CN := by
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact congrArg Subtype.val
      (hXNcomm.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
  have hCNleR : CN ≤ R :=
    Subgroup.centralizer_le_normalizer (XN : Set N)
  have hCNcard : Nat.card CN = 3 := by
    have hthreeDvd : 3 ∣ Nat.card CN := by
      rw [← hXNcard]
      exact Subgroup.card_dvd_of_le hXNleCN
    have hdvdSix : Nat.card CN ∣ 6 := by
      rw [← hRcard]
      exact Subgroup.card_dvd_of_le hCNleR
    have hcases : Nat.card CN = 3 ∨ Nat.card CN = 6 := by
      have hpos : 0 < Nat.card CN := Nat.card_pos
      have hle : Nat.card CN ≤ 6 := Nat.le_of_dvd (by norm_num) hdvdSix
      rcases hthreeDvd with ⟨m, hm⟩
      have hmPos : 0 < m := by omega
      have hmLe : m ≤ 2 := by omega
      have hmCases : m = 1 ∨ m = 2 := by omega
      rcases hmCases with hmOne | hmTwo
      · left
        omega
      · right
        omega
    rcases hcases with hthree | hsix
    · exact hthree
    · exfalso
      have hCNR : CN = R :=
        Subgroup.eq_of_le_of_card_ge hCNleR (by rw [hsix, hRcard])
      have huCN : uN ∈ CN := by
        rw [hCNR]
        exact uR.property
      have hXleCentU : X ≤ Subgroup.centralizer ({u} : Set G) := by
        intro x hxX
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        let xN : N := ⟨x, hXle hxX⟩
        have hcommN := Subgroup.mem_centralizer_iff.mp huCN xN hxX
        exact congrArg Subtype.val hcommN
      have hdvd : 3 ∣ Nat.card (Subgroup.centralizer ({u} : Set G)) := by
        rw [← hXcard]
        exact Subgroup.card_dvd_of_le hXleCentU
      have hHcard : Nat.card h.H = 8 := by rw [h.card_H, hk]
      rw [centralizer_involution_card_eq_card_H h hu, hHcard] at hdvd
      norm_num at hdvd
  have hCN : CN = XN :=
    (Subgroup.eq_of_le_of_card_ge hXNleCN (by rw [hCNcard, hXNcard])).symm
  have hXcomm : IsMulCommutative X := by
    let : IsCyclic X := isCyclic_of_prime_card hXcard
    exact IsCyclic.isMulCommutative
  let CX : Subgroup G := Subgroup.centralizer (X : Set G)
  have hXleCX : X ≤ CX := by
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact congrArg Subtype.val
      (hXcomm.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
  have hCX : CX = X := by
    apply le_antisymm
    · intro g hg
      have hgN : g ∈ N := hcase hg
      let gN : N := ⟨g, hgN⟩
      have hgCN : gN ∈ CN := by
        rw [Subgroup.mem_centralizer_iff]
        intro x hxXN
        have hcommG := Subgroup.mem_centralizer_iff.mp hg (x : G) hxXN
        exact Subtype.ext hcommG
      rw [hCN] at hgCN
      exact hgCN
    · exact hXleCX
  have hCX' : Subgroup.centralizer (X : Set G) = X := by
    simpa [CX] using hCX
  have hDcent : ∀ d : G, d ∈ X → d ≠ 1 →
      Subgroup.centralizer ({d} : Set G) = X := by
    intro d hdX hdne
    let dX : X := ⟨d, hdX⟩
    have hdXne : dX ≠ 1 := by
      intro hone
      exact hdne (congrArg Subtype.val hone)
    have hzpTop : Subgroup.zpowers dX = ⊤ :=
      zpowers_eq_top_of_prime_card hXcard hdXne
    have hzpX : Subgroup.zpowers d = X := by
      apply le_antisymm
      · exact Subgroup.zpowers_le.mpr hdX
      · intro x hxX
        let xX : X := ⟨x, hxX⟩
        have hxPow : xX ∈ Subgroup.zpowers dX := by
          rw [hzpTop]
          trivial
        obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp hxPow
        exact Subgroup.mem_zpowers_iff.mpr ⟨n, congrArg Subtype.val hn⟩
    calc
      Subgroup.centralizer ({d} : Set G) =
          Subgroup.centralizer (Subgroup.zpowers d : Set G) := by
        rw [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure]
      _ = Subgroup.centralizer (X : Set G) := by rw [hzpX]
      _ = X := hCX'
  have huNormXN : uN ∈ R := uR.property
  have huN : u ∈ N := uN.property
  have huNormX : u ∈ Subgroup.normalizer (X : Set G) := by
    rw [Subgroup.mem_normalizer_iff] at huNormXN ⊢
    intro y
    constructor
    · intro hyX
      let yN : N := ⟨y, hXle hyX⟩
      have hyXN : yN ∈ XN := hyX
      have hconj := (huNormXN yN).mp hyXN
      exact hconj
    · intro hyX
      have hyN : y ∈ N := by
        have hconjN : u * y * u⁻¹ ∈ N := hXle hyX
        have hrecover : u⁻¹ * (u * y * u⁻¹) * u ∈ N :=
          N.mul_mem (N.mul_mem (N.inv_mem huN) hconjN) huN
        simpa [mul_assoc] using hrecover
      let yN : N := ⟨y, hyN⟩
      have hconj : uN * yN * uN⁻¹ ∈ XN := hyX
      exact (huNormXN yN).mpr hconj
  have huX : u ∉ X := by
    intro huX
    have hdvd : 2 ∣ Nat.card X := by
      rw [← huOrder]
      exact Subgroup.orderOf_dvd_natCard X huX
    rw [hXcard] at hdvd
    norm_num at hdvd
  let uNorm : Subgroup.normalizer (X : Set G) := ⟨u, huNormX⟩
  let alpha : MulAut X := Subgroup.normalizerMonoidHom X uNorm
  have huinv : ∀ d : G, d ∈ X → u * d * u⁻¹ = d⁻¹ := by
    rcases mulAut_eq_one_or_apply_eq_inv_of_card_eq_three hXcard alpha with
      halpha | halpha
    · exfalso
      apply huX
      rw [← hCX']
      rw [Subgroup.mem_centralizer_iff]
      intro d hdX
      let dX : X := ⟨d, hdX⟩
      have hfix : alpha dX = dX := by rw [halpha]; rfl
      have hconj : u * d * u⁻¹ = d := by
        simpa [alpha, uNorm,
          Subgroup.normalizerMonoidHom_apply_apply_coe] using
            congrArg Subtype.val hfix
      exact (mul_inv_eq_iff_eq_mul.mp hconj).symm
    · intro d hdX
      let dX : X := ⟨d, hdX⟩
      simpa [alpha, uNorm,
        Subgroup.normalizerMonoidHom_apply_apply_coe] using
          congrArg Subtype.val (halpha dX)
  have hNormX : Subgroup.normalizer (X : Set G) =
      X ⊔ Subgroup.zpowers u := by
    calc
      Subgroup.normalizer (X : Set G) =
          Subgroup.centralizer (X : Set G) ⊔ Subgroup.zpowers u :=
        normalizer_eq_centralizer_sup_zpowers_of_card_eq_three
          X hXcard hu.2 huNormX huinv
      _ = X ⊔ Subgroup.zpowers u := by rw [hCX']
  exact h.conclusion_nonempty_of_card_K_eq_four_of_card_G_eq_168_of_order_three_complement
    hk V X hV hXcard hDcent u hu hNormX huinv hGcard

end CFSG.GorensteinWalter

