/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/GGOppositeRadicalExcCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.OppositeRadicals
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.GroupTheory.SolvableHallNodes
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalKempf
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OrdinaryRootCentralizerGeneration
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRadicalLeviRoots
public import CFSG.LieType.Chevalley.ParabolicRadicalNormalizer
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.ParabolicWeylStabilizer
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootWeightFiltrationData
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.RootWeightStabilizersGrading
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.StandardParabolicCells
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Collection
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.StandardType.GGTwoSignalizerRadical
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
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
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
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
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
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
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.StandardType

namespace GGOppRadExc

open CFSG.Open CFSG.LieType.BorelTits CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
  CFSG.LieType.Chevalley.EvenOddRadical

section General

variable {G : Type*} [Group G]

theorem eq_of_inf_normalizer_le [Finite G] {p : ℕ} [Fact p.Prime] {Q R : Subgroup G}
    (hQ : IsPGroup p Q) (hRQ : R ≤ Q)
    (hN : Q ⊓ Subgroup.normalizer (R : Set G) ≤ R) : R = Q := by
  by_contra hne
  have hlt : R.subgroupOf Q < ⊤ := by
    refine lt_top_iff_ne_top.mpr fun htop => hne (le_antisymm hRQ fun x hx => ?_)
    have : (⟨x, hx⟩ : Q) ∈ R.subgroupOf Q := htop ▸ Subgroup.mem_top _
    exact Subgroup.mem_subgroupOf.mp this
  have : Group.IsNilpotent Q := hQ.isNilpotent
  obtain ⟨x, hxN, hxR⟩ := IsConcreteLE.exists_of_lt
    (Group.normalizerCondition_of_isNilpotent (R.subgroupOf Q) hlt)
  rw [← Subgroup.subgroupOf_normalizer_eq hRQ, Subgroup.mem_subgroupOf] at hxN
  exact hxR (Subgroup.mem_subgroupOf.mpr (hN (Subgroup.mem_inf.mpr ⟨x.2, hxN⟩)))

theorem mem_normalizer_inf {A B : Subgroup G} {g : G}
    (hA : g ∈ Subgroup.normalizer (A : Set G)) (hB : g ∈ Subgroup.normalizer (B : Set G)) :
    g ∈ Subgroup.normalizer ((A ⊓ B : Subgroup G) : Set G) := by
  rw [Subgroup.mem_normalizer_iff] at hA hB ⊢
  intro x
  simp only [Subgroup.mem_inf]
  rw [hA x, hB x]

theorem map_conj_le_of_le {P A : Subgroup G} {g : G} (hg : g ∈ P) (hA : A ≤ P) :
    A.map (MulAut.conj g).toMonoidHom ≤ P := by
  rintro _ ⟨a, ha, rfl⟩
  exact mul_mem (mul_mem hg (hA ha)) (inv_mem hg)

end General

variable {τ : Tag} {K : Type} [Field K]

theorem rootSubgroup_le_parabolicSubgroup_of_neg {J : Set (Fin τ.rank)} {β : Fin τ.rank → ℤ}
    (hβ : -β ∈ parabolicPosRoots τ J) : rootSubgroup τ K β ≤ parabolicSubgroup τ K J := by
  obtain ⟨w, hw, j, hj, hwj⟩ := exists_mem_parabolicWeylGroup_smul _ (-β) rfl hβ
  have hβw : β = w • (-Pi.single j 1 : Fin τ.rank → ℤ) := by rw [smul_neg, hwj, neg_neg]
  rw [hβw, ← (canonical_weyl_root_transport τ K).2.1 w _ (isRoot_neg_single τ j)]
  exact map_conj_le_of_le (canonicalRep_mem_parabolicSubgroup hw)
    ((rootSubgroup_neg_single_le_parabolicLevi hj).trans (parabolicLevi_le_parabolicSubgroup J))

theorem rootSubgroup_le_posUnipotent {α : Fin τ.rank → ℤ} (hα : IsRoot τ α)
    (hpos : 0 < height α) : rootSubgroup τ K α ≤ posUnipotent τ K :=
  le_biSup (rootSubgroup τ K) (show α ∈ {α | IsRoot τ α ∧ 0 < height α} from ⟨hα, hpos⟩)

theorem exists_mul_of_mem_posUnipotent (J : Set (Fin τ.rank)) {x : ModGL τ K}
    (hx : x ∈ posUnipotent τ K) :
    ∃ q ∈ parabolicRadical τ K J, ∃ v ∈ parabolicLeviUnipotent τ K J, x = q * v := by
  have hxB : x ∈ (borelGroup τ K : Set (ModGL τ K)) := (le_sup_right : posUnipotent τ K ≤
    borelGroup τ K) hx
  rw [borelGroup_eq_mul_parabolic J] at hxB
  obtain ⟨q, hq, t, ht, hqt⟩ := Set.mem_mul.mp hxB
  obtain ⟨h, hh, v, hv, rfl⟩ := Set.mem_mul.mp ht
  subst hqt
  have hvU : v ∈ posUnipotent τ K := parabolicLeviUnipotent_le_posUnipotent J hv
  have hqU : q ∈ posUnipotent τ K := parabolicRadical_le_posUnipotent J hq
  have hhU : h ∈ posUnipotent τ K := by
    have : h = q⁻¹ * (q * (h * v)) * v⁻¹ := by group
    rw [this]
    exact mul_mem (mul_mem (inv_mem hqU) hx) (inv_mem hvU)
  have h1 : h ∈ torusGroup τ K ⊓ posUnipotent τ K := Subgroup.mem_inf.mpr ⟨hh, hhU⟩
  rw [(triangular_borel_structure.{0, 0} τ K).2.2.2.1, Subgroup.mem_bot] at h1
  exact ⟨q, hq, v, hv, by rw [h1, one_mul]⟩

theorem pCoreOf_parabolicSubgroup_prime [Finite K] (r : ℕ) [Fact r.Prime] [CharP K r]
    (J : Set (Fin τ.rank)) :
    pCoreOf r (parabolicSubgroup τ K J) = parabolicRadical τ K J := by
  have := finite_modGL (τ := τ) (K := K)
  obtain ⟨hQP, -, -, -, hQM, -, -, -, -, hVM, -, -, hfin⟩ :=
    parabolic_root_radical_Levi_factors τ K J
  set P := parabolicSubgroup τ K J with hPdef
  set Q := parabolicRadical τ K J with hQdef
  set M := parabolicLevi τ K J with hMdef
  set O := pCoreOf r P with hOdef
  set U := posUnipotent τ K with hUdef
  set C := adjointGroup τ K with hCdef
  have hO2 : IsPGroup r O := pCoreOf_isPGroup r P
  have hPO : P ≤ Subgroup.normalizer (O : Set (ModGL τ K)) := le_normalizer_pCoreOf r P
  have hQO : Q ≤ O := le_pCoreOf_of_le_normalizer r hQP
    (parabolicSubgroup_le_normalizer_parabolicRadical J) (hfin r).2.1
  refine le_antisymm ?_ hQO
  have hUP : U ≤ P := posUnipotent_le_parabolicSubgroup J
  have hPC : P ≤ C := parabolicSubgroup_le_adjointGroup τ K J
  have hUC : U ≤ C := hUP.trans hPC
  obtain ⟨hUp, hUi⟩ := isPGroup_and_not_dvd_index r hUC (card_posUnipotent (τ := τ) (K := K))
  have hOU2 : IsPGroup r (O ⊔ U : Subgroup (ModGL τ K)) :=
    IsPGroup.to_sup_of_normal_left' hO2 (hUp.of_equiv (Subgroup.subgroupOfEquivOfLe hUC))
      (hUP.trans hPO)
  have hOUC : O ⊔ U ≤ C := sup_le ((pCoreOf_le r P).trans hPC) hUC
  have hmax := (hUp.toSylow hUi).maximal_isPGroup.eq_of_ge
    (y := (O ⊔ U).subgroupOf C) hOU2.comap_subtype (by
      rw [IsPGroup.toSylow_coe]
      exact fun x hx => Subgroup.mem_subgroupOf.mpr
        (Subgroup.mem_sup_right (Subgroup.mem_subgroupOf.mp hx)))
  rw [IsPGroup.toSylow_coe] at hmax
  have hOU : O ≤ U := by
    intro x hx
    have hxC : x ∈ C := hOUC (Subgroup.mem_sup_left hx)
    have : (⟨x, hxC⟩ : C) ∈ (O ⊔ U).subgroupOf C :=
      Subgroup.mem_subgroupOf.mpr (Subgroup.mem_sup_left hx)
    rw [hmax] at this
    exact Subgroup.mem_subgroupOf.mp this
  obtain ⟨wJ, ⟨hwJ, hwJroots⟩, -⟩ := (parabolic_Weyl_coordinate_stabilizer τ J).2.2.2
  set n := canonicalRep (coxeterSystem τ) K wJ with hn
  have hnM : n ∈ M := canonicalRep_mem_parabolicLevi hwJ
  have hnP : n ∈ P := parabolicLevi_le_parabolicSubgroup J hnM
  have hOM : O ⊓ M = ⊥ := by
    refine eq_bot_iff.mpr fun y hy => ?_
    obtain ⟨hyO, hyM⟩ := Subgroup.mem_inf.mp hy
    have hV : ∀ z ∈ O, z ∈ M → z ∈ parabolicLeviUnipotent τ K J := by
      intro z hzO hzM
      obtain ⟨q, hq, v, hv, rfl⟩ := exists_mul_of_mem_posUnipotent J (hOU hzO)
      have hqM : q ∈ M := by
        have : q = q * v * v⁻¹ := by group
        rw [this]
        exact mul_mem hzM (inv_mem (hVM hv))
      have hq1 : q ∈ Q ⊓ M := Subgroup.mem_inf.mpr ⟨hq, hqM⟩
      rw [hQM, Subgroup.mem_bot] at hq1
      rw [hq1, one_mul]
      exact hv
    have hy' : n⁻¹ * y * n ∈ parabolicLeviUnipotent τ K J := by
      refine hV _ ?_ (mul_mem (mul_mem (inv_mem hnM) hyM) hnM)
      have := (Subgroup.mem_normalizer_iff.mp (hPO (inv_mem hnP)) y).mp hyO
      rwa [inv_inv] at this
    have hyN : y ∈ negUnipotent τ K := by
      have hmem : (MulAut.conj n).toMonoidHom (n⁻¹ * y * n) ∈
          (parabolicLeviUnipotent τ K J).map (MulAut.conj n).toMonoidHom :=
        Subgroup.mem_map_of_mem _ hy'
      rw [parabolicLeviUnipotent,
        (canonical_weyl_root_transport τ K).1 wJ (parabolicPosRoots τ J)
          (fun α hα => hα.1.1), hwJroots] at hmem
      have e : (MulAut.conj n).toMonoidHom (n⁻¹ * y * n) = y := by
        simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
        group
      rw [e] at hmem
      refine rootSpan_le_negUnipotent (fun α hα => ?_) hmem
      obtain ⟨β, hβ, rfl⟩ := hα
      exact ⟨IsRoot.neg hβ.1.1, by rw [height_neg]; have := hβ.2.2; omega⟩
    have h1 : y ∈ U ⊓ negUnipotent τ K := Subgroup.mem_inf.mpr ⟨hOU hyO, hyN⟩
    rwa [CFSG.LieType.Chevalley.posUnipotent_inf_negUnipotent] at h1
  intro x hx
  obtain ⟨q, hq, v, hv, rfl⟩ := exists_mul_of_mem_posUnipotent J (hOU hx)
  have hvO : v ∈ O := by
    have : v = q⁻¹ * (q * v) := by group
    rw [this]
    exact mul_mem (inv_mem (hQO hq)) hx
  have hv1 : v ∈ O ⊓ M := Subgroup.mem_inf.mpr ⟨hvO, hVM hv⟩
  rw [hOM, Subgroup.mem_bot] at hv1
  rw [hv1, mul_one]
  exact hq

theorem pCoreOf_parabolicSubgroup [Finite K] [CharP K 2] (J : Set (Fin τ.rank)) :
    pCoreOf 2 (parabolicSubgroup τ K J) = parabolicRadical τ K J :=
  pCoreOf_parabolicSubgroup_prime 2 J

theorem isRadicalPGroup_parabolicRadical_prime [Finite K] (r : ℕ) [Fact r.Prime] [CharP K r]
    (J : Set (Fin τ.rank)) :
    CFSG.GroupTheory.IsRadicalPGroup r (adjointGroup τ K) (parabolicRadical τ K J) := by
  unfold CFSG.GroupTheory.IsRadicalPGroup
  rw [adjointGroup_inf_normalizer_parabolicRadical, pCoreOf_parabolicSubgroup_prime r J]

theorem parabolicRadical_univ : parabolicRadical τ K Set.univ = ⊥ := by
  refine iSup₂_eq_bot.mpr fun α hα => ?_
  exact absurd ⟨⟨hα.1.1, fun i hi => absurd (Set.mem_univ i) hi⟩, hα.1⟩ hα.2

theorem exists_eq_map_conj_parabolicRadical_prime [Finite K] (r : ℕ) [Fact r.Prime] [CharP K r]
    {R : Subgroup (ModGL τ K)} (hR : R ≠ ⊥)
    (hRad : CFSG.GroupTheory.IsRadicalPGroup r (adjointGroup τ K) R) :
    ∃ g ∈ adjointGroup τ K, ∃ J : Set (Fin τ.rank),
      R = (parabolicRadical τ K J).map (MulAut.conj g).toMonoidHom := by
  have := finite_modGL (τ := τ) (K := K)
  set C := adjointGroup τ K with hCdef
  have hRC : R ≤ C := hRad.le
  have hR2 : IsPGroup r R := hRad.isPGroup
  obtain ⟨g, hg, J, hN, hQ⟩ := exists_optimal_radical_ordinary_prime r hRC hR2 hR
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, hfin⟩ := parabolic_root_radical_Levi_factors τ K J
  set R' := R.map (MulAut.conj g⁻¹).toMonoidHom with hR'def
  have hgN : g⁻¹ ∈ Subgroup.normalizer (C : Set (ModGL τ K)) :=
    Subgroup.le_normalizer (inv_mem hg)
  have hR'rad : CFSG.GroupTheory.IsRadicalPGroup r C R' :=
    hRad.map_mulAut (MulAut.conj g⁻¹) (Subgroup.mem_normalizer_iff_map_conj_eq.mp hgN)
  have hR'Q : R' ≤ parabolicRadical τ K J := by
    rintro _ ⟨q, hq, rfl⟩
    have := hQ q hq
    simpa [MulAut.conj_apply] using this
  have hN' : C ⊓ Subgroup.normalizer (R' : Set (ModGL τ K)) ≤ parabolicSubgroup τ K J := by
    intro x hx
    obtain ⟨hxC, hxN⟩ := Subgroup.mem_inf.mp hx
    have hgx : g * x * g⁻¹ ∈ Subgroup.normalizer (R : Set (ModGL τ K)) := by
      have h1 : R = R'.map (MulAut.conj g).toMonoidHom := by
        rw [hR'def, ← GGTwoSig.map_conj_mul, mul_inv_cancel, GGTwoSig.map_conj_one]
      rw [h1, ← GGTwoSig.map_conj_normalizer]
      exact ⟨x, hxN, rfl⟩
    have := hN _ (mul_mem (mul_mem hg hxC) (inv_mem hg)) hgx
    simpa [mul_assoc] using this
  have hRQ : R' = parabolicRadical τ K J := by
    refine eq_of_inf_normalizer_le (hfin r).2.1 hR'Q ?_
    have hle : parabolicRadical τ K J ⊓ (C ⊓ Subgroup.normalizer (R' : Set (ModGL τ K))) ≤
        pCoreOf r (C ⊓ Subgroup.normalizer (R' : Set (ModGL τ K))) :=
      le_pCoreOf_of_le_normalizer r inf_le_right (fun x hx => mem_normalizer_inf
        (parabolicSubgroup_le_normalizer_parabolicRadical J (hN' hx))
        (Subgroup.le_normalizer hx)) ((hfin r).2.1.to_le inf_le_left)
    have hR'eq : pCoreOf r (C ⊓ Subgroup.normalizer (R' : Set (ModGL τ K))) = R' := hR'rad
    rw [hR'eq] at hle
    intro x hx
    obtain ⟨hxQ, hxN⟩ := Subgroup.mem_inf.mp hx
    exact hle (Subgroup.mem_inf.mpr ⟨hxQ, Subgroup.mem_inf.mpr
      ⟨(parabolicSubgroup_le_adjointGroup τ K J) (parabolicRadical_le_posUnipotent J hxQ |>
        posUnipotent_le_parabolicSubgroup J), hxN⟩⟩)
  refine ⟨g, hg, J, ?_⟩
  rw [← hRQ, hR'def, ← GGTwoSig.map_conj_mul, mul_inv_cancel, GGTwoSig.map_conj_one]

theorem exists_eq_map_conj_parabolicRadical [Finite K] [CharP K 2] {R : Subgroup (ModGL τ K)}
    (hR : R ≠ ⊥) (hRad : GGRadicalTwo (adjointGroup τ K) R) :
    ∃ g ∈ adjointGroup τ K, ∃ J : Set (Fin τ.rank),
      R = (parabolicRadical τ K J).map (MulAut.conj g).toMonoidHom := by
  refine exists_eq_map_conj_parabolicRadical_prime 2 hR ?_
  simpa [CFSG.GroupTheory.IsRadicalPGroup, GGRadicalTwo] using hRad

end GGOppRadExc

end CFSG.StandardType
