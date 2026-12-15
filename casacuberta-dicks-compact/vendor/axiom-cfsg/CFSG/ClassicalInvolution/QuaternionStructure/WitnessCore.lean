/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ClassicalInvolution/QuaternionStructure/WitnessCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Semidihedral.CentralQuotients
public import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.OddFieldSL2
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.CharacterTheory.Semidihedral.Subgroups
public import CFSG.ClassicalInvolution.QuaternionStructure.OddCoreQuotient
public import CFSG.ClassicalInvolution.QuaternionStructure.OddCoreSubgroup
public import CFSG.ClassicalInvolution.QuaternionStructure.Structure
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.Open.ClassicalInvolutionTheoremMilestoneDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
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
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.ClassicalInvolution.QuaternionStructure

open CFSG CFSG.GorensteinWalter
open scoped MatrixGroups

universe u v

theorem classicalInvolutionOddCore_eq_oddCore (H : Type*) [Group H] :
    CFSG.Open.classicalInvolutionOddCore H = oddCore H := rfl

@[expose] def slRingEquiv {R S : Type*} [CommRing R] [CommRing S] (e : R ≃+* S) :
    SL(2, R) ≃* SL(2, S) := by
  let f : SL(2, R) →* SL(2, S) := Matrix.SpecialLinearGroup.map e.toRingHom
  let g : SL(2, S) →* SL(2, R) := Matrix.SpecialLinearGroup.map e.symm.toRingHom
  refine MonoidHom.toMulEquiv f g ?_ ?_
  · ext x i j
    simp [f, g]
  · ext x i j
    simp [f, g]

theorem odd_natCard_of_ringChar_ne_two (F : Type*) [Field F] [Finite F] (hF : ringChar F ≠ 2) :
    Odd (Nat.card F) := by
  have : Fintype F := Fintype.ofFinite F
  have hp : (ringChar F).Prime := CharP.char_is_prime F (ringChar F)
  obtain ⟨n, -, hn⟩ := FiniteField.card F (ringChar F)
  rw [Nat.card_eq_fintype_card, hn]
  exact (hp.odd_of_ne_two hF).pow

theorem exists_witness_of_normal_specialLinear {G : Type u} [Group G] [Finite G] (J : Subgroup G)
    (M : Subgroup (J ⧸ oddCore J)) [M.Normal] {F : Type v} [Field F] [Finite F]
    (hF : ringChar F ≠ 2) (e : M ≃* SL(2, F)) :
    ∃ J' : Subgroup G, J' ≤ J ∧ (J'.subgroupOf J).Normal ∧
      CFSG.Open.classicalInvolutionWitness J' ∧
      ∃ S' : Sylow 2 J', ∃ r : ℕ, 3 ≤ r ∧
        Nonempty ((S' : Subgroup J') ≃* QuaternionGroup (2 ^ (r - 2))) := by
  classical
  let π : J →* J ⧸ oddCore J := QuotientGroup.mk' (oddCore J)
  have hπ : Function.Surjective π := QuotientGroup.mk'_surjective _
  let K : Subgroup J := M.comap π
  have hKn : K.Normal := Subgroup.Normal.comap inferInstance π
  have hOK : oddCore J ≤ K := by
    intro x hx
    change π x ∈ M
    have h1 : π x = 1 := (QuotientGroup.eq_one_iff x).mpr hx
    rw [h1]
    exact one_mem _
  let J' : Subgroup G := K.map J.subtype
  have hJ'K : J'.subgroupOf J = K :=
    Subgroup.comap_map_eq_self_of_injective J.subtype_injective K
  let eJ : J' ≃* K := (Subgroup.equivMapOfInjective K J.subtype J.subtype_injective).symm
  let θ : K →* M := (π.comp K.subtype).codRestrict M (fun x => x.2)
  have hθ : Function.Surjective θ := by
    intro m
    obtain ⟨x, hx⟩ := hπ (m : J ⧸ oddCore J)
    refine ⟨⟨x, ?_⟩, Subtype.ext hx⟩
    change π x ∈ M
    rw [hx]
    exact m.2
  have hθker : θ.ker = (oddCore J).subgroupOf K := by
    ext x
    change (θ x = 1) ↔ _
    rw [Subgroup.mem_subgroupOf, ← QuotientGroup.eq_one_iff (x : J)]
    exact Subtype.ext_iff
  let Θ : K →* SL(2, F) := e.toMonoidHom.comp θ
  have hΘ : Function.Surjective Θ := e.surjective.comp hθ
  have hΘker : Θ.ker = (oddCore J).subgroupOf K := by
    rw [← hθker]
    ext x
    change e (θ x) = 1 ↔ θ x = 1
    exact MulEquiv.map_eq_one_iff e
  have hOcoreK : oddCore K = (oddCore J).subgroupOf K := oddCore_eq_subgroupOf K hOK
  let eK : (K ⧸ oddCore K) ≃* SL(2, F) :=
    (QuotientGroup.quotientMulEquivOfEq (hOcoreK.trans hΘker.symm)).trans
      (QuotientGroup.quotientKerEquivOfSurjective Θ hΘ)
  have hFodd : Odd (Nat.card F) := odd_natCard_of_ringChar_ne_two F hF
  refine ⟨J', Subgroup.map_subtype_le K, by rw [hJ'K]; exact hKn, Or.inl ?_, ?_⟩
  ·
    have : Fintype F := Fintype.ofFinite F
    have hp : Fact (ringChar F).Prime := ⟨CharP.char_is_prime F (ringChar F)⟩
    obtain ⟨n, -, hn⟩ := FiniteField.card F (ringChar F)
    have hn0 : (n : ℕ) ≠ 0 := n.ne_zero
    have : Fintype (GaloisField (ringChar F) n) := Fintype.ofFinite _
    let eF : F ≃+* GaloisField (ringChar F) n :=
      FiniteField.ringEquivOfCardEq (by
        rw [hn, Fintype.card_eq_nat_card (α := GaloisField (ringChar F) n),
          GaloisField.card _ _ hn0])
    refine ⟨ringChar F, n, hp, hF, n.pos, ⟨?_⟩⟩
    let eQ : (J' ⧸ CFSG.Open.classicalInvolutionOddCore J') ≃* (K ⧸ oddCore K) :=
      QuotientGroup.congr _ _ eJ (oddCore_map_mulEquiv eJ)
    exact (eQ.trans eK).trans (slRingEquiv eF)
  ·
    obtain ⟨S'⟩ : Nonempty (Sylow 2 J') := inferInstance
    obtain ⟨U⟩ : Nonempty (Sylow 2 SL(2, F)) := inferInstance
    let Θ' : J' →* SL(2, F) := Θ.comp eJ.toMonoidHom
    have hΘ' : Function.Surjective Θ' := hΘ.comp eJ.surjective
    have hker' : Odd (Nat.card Θ'.ker) := by
      have h1 : Nat.card Θ'.ker = Nat.card Θ.ker :=
        Nat.card_congr (eJ.toEquiv.subtypeEquiv (fun x => Iff.rfl))
      rw [h1, hΘker, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hOK).toEquiv]
      exact odd_natCard_oddCore J
    obtain ⟨f⟩ := nonempty_sylow_equiv_of_surjective Θ' hΘ' hker' S' U
    obtain ⟨n, hn3, ⟨q⟩⟩ := CFSG.Semidihedral.OddFieldSL2.sylow_two_quaternion F hFodd U
    exact ⟨S', n, hn3, ⟨f.trans q⟩⟩

theorem exists_witness_of_alt7 {G : Type u} [Group G] [Finite G] (J : Subgroup G) (S : Sylow 2 J)
    (hS : ∃ r : ℕ, 3 ≤ r ∧ Nonempty ((S : Subgroup J) ≃* QuaternionGroup (2 ^ (r - 2))))
    (hcomm : commutator (J ⧸ oddCore J) = ⊤)
    (hsimple : IsSimpleGroup ((J ⧸ oddCore J) ⧸ Subgroup.center (J ⧸ oddCore J)))
    (hcard : Nat.card (Subgroup.center (J ⧸ oddCore J)) = 2)
    (hiso : Nonempty (((J ⧸ oddCore J) ⧸ Subgroup.center (J ⧸ oddCore J)) ≃*
      alternatingGroup (Fin 7))) :
    ∃ J' : Subgroup G, J' ≤ J ∧ (J'.subgroupOf J).Normal ∧
      CFSG.Open.classicalInvolutionWitness J' ∧
      ∃ S' : Sylow 2 J', ∃ r : ℕ, 3 ≤ r ∧
        Nonempty ((S' : Subgroup J') ≃* QuaternionGroup (2 ^ (r - 2))) := by
  refine ⟨J, le_rfl, ?_, Or.inr ⟨⟨hcomm, hsimple⟩, hcard, hiso⟩, S, hS⟩
  rw [Subgroup.subgroupOf_self]
  exact Subgroup.normal_top

theorem exists_witness_of_not_isPGroup_of_hyps (hGW : gorensteinWalterStatement.{u})
    {G : Type u} [Group G] [Finite G] (J : Subgroup G) (S : Sylow 2 J)
    (hS : ∃ r : ℕ, 3 ≤ r ∧ Nonempty ((S : Subgroup J) ≃* QuaternionGroup (2 ^ (r - 2))))
    (hBS : ∀ t ∈ (S : Subgroup J), orderOf t = 2 →
      (QuotientGroup.mk t : J ⧸ oddCore J) ∈ Subgroup.center (J ⧸ oddCore J))
    (hnot : ¬ IsPGroup 2 (J ⧸ CFSG.Open.classicalInvolutionOddCore J)) :
    ∃ J' : Subgroup G, J' ≤ J ∧ (J'.subgroupOf J).Normal ∧
      CFSG.Open.classicalInvolutionWitness J' ∧
      ∃ S' : Sylow 2 J', ∃ r : ℕ, 3 ≤ r ∧
        Nonempty ((S' : Subgroup J') ≃* QuaternionGroup (2 ^ (r - 2))) := by
  obtain ⟨z, -, -, -, hstr⟩ := quaternion_structure_of_hyps hGW S hS hBS
  rcases hstr with h2 | ⟨F, _, _, hF, L, hLn, -, ⟨e⟩⟩ |
      ⟨F, _, _, hF, L, hLn, -, -, -, M, hMn, -, ⟨eM⟩⟩ | ⟨hcomm, hsimple, hcard, hiso⟩
  · exact absurd h2 hnot
  · exact exists_witness_of_normal_specialLinear J L hF e
  · exact exists_witness_of_normal_specialLinear J M hF eM
  · exact exists_witness_of_alt7 J S hS hcomm hsimple hcard hiso

end CFSG.ClassicalInvolution.QuaternionStructure
