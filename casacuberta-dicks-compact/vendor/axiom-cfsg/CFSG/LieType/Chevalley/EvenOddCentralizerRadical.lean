/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/EvenOddCentralizerRadical.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalGroup
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalKempf
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLift
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalOpposite
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSylowOpposition
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootWeightFiltrationData
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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

public noncomputable section

namespace CFSG.LieType.Chevalley.EvenOddRadical

open CFSG.Blueprint.Chevalley

variable {τ : Tag} {K : Type} [Field K]

theorem le_normalizer_inf_centralizer {G : Type*} [Group G] {S X : Subgroup G} (hSX : S ≤ X) :
    S ≤ Subgroup.normalizer ((X ⊓ Subgroup.centralizer (S : Set G) : Subgroup G) : Set G) :=
  le_normalizer_of_conj_mem fun s hs c hc => by
    refine Subgroup.mem_inf.2 ⟨mul_mem (mul_mem (hSX hs) (Subgroup.mem_inf.1 hc).1)
      (inv_mem (hSX hs)), Subgroup.mem_centralizer_iff.2 fun s' hs' => ?_⟩
    have ht : s⁻¹ * s' * s ∈ S := mul_mem (mul_mem (inv_mem hs) hs') hs
    have hct := Subgroup.mem_centralizer_iff.1 (Subgroup.mem_inf.1 hc).2 _ ht
    calc s' * (s * c * s⁻¹) = s * ((s⁻¹ * s' * s) * c) * s⁻¹ := by group
      _ = s * (c * (s⁻¹ * s' * s)) * s⁻¹ := by rw [hct]
      _ = s * c * s⁻¹ * s' := by group

theorem eq_bot_of_normal_centralizer
    [Finite K] [CharP K 2]
    (hτ : τ = .D4 ∨ τ = .E6 ∨ τ = .E7 ∨ τ = .E8) {S : Subgroup (ModGL τ K)}
    (hSG : S ≤ adjointGroup τ K) (hodd : Odd (Nat.card S)) {N : Subgroup (ModGL τ K)}
    (hNC : N ≤ adjointGroup τ K ⊓ Subgroup.centralizer (S : Set (ModGL τ K)))
    (hNn : (N.subgroupOf (adjointGroup τ K ⊓ Subgroup.centralizer (S : Set (ModGL τ K)))).Normal)
    (hN2 : IsPGroup 2 N) : N = ⊥ := by
  by_contra hN
  have := finite_modGL (τ := τ) (K := K)
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hCN := (Subgroup.normal_subgroupOf_iff_le_normalizer hNC).1 hNn
  obtain ⟨R, hRC, hCR, hSR, hR2, hR⟩ :=
    exists_invariant_isPGroup (le_normalizer_inf_centralizer hSG) hNC hCN hN2 hN
  obtain ⟨g, hg, J, hP, hQ⟩ := exists_optimal_radical_ordinary (hRC.trans inf_le_left) hR2 hR
  have hS₁P : S.map (MulAut.conj g⁻¹).toMonoidHom ≤ parabolicSubgroup τ K J := by
    rintro _ ⟨s, hs, rfl⟩
    have := hP s (hSG hs) (hSR hs)
    simpa only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv] using this
  obtain ⟨hQP, -, -, -, hQM, -, hdec, -⟩ := parabolic_root_radical_Levi_factors τ K J
  have hQ2 : IsPGroup 2 (parabolicRadical τ K J) :=
    (isPGroup_posUnipotent 2 τ).to_le (parabolicRadical_le_posUnipotent J)
  have hS₁odd : ¬ 2 ∣ Nat.card (S.map (MulAut.conj g⁻¹).toMonoidHom) := by
    rw [Subgroup.card_map_of_injective (MulAut.conj g⁻¹).injective]
    exact Nat.two_dvd_ne_zero.2 (Nat.odd_iff.1 hodd)
  obtain ⟨y, hyQ, hyM⟩ := exists_conj_le_of_complement hQ2 hQP
    (parabolicSubgroup_le_normalizer_parabolicRadical J) hQM
    (fun x hx => by
      obtain ⟨qm, ⟨hq, hm, hx⟩, -⟩ := hdec x hx
      exact ⟨qm.1, hq, qm.2, hm, hx.symm⟩) hS₁P hS₁odd
  have hyP : y ∈ parabolicSubgroup τ K J := hQP hyQ
  set h := y * g⁻¹ with hh
  have hSh : S.map (MulAut.conj h).toMonoidHom ≤ parabolicLevi τ K J := by
    rintro _ ⟨s, hs, rfl⟩
    have h1 : (MulAut.conj y).toMonoidHom ((MulAut.conj g⁻¹).toMonoidHom s) ∈
        parabolicLevi τ K J :=
      hyM (Subgroup.mem_map_of_mem _ (Subgroup.mem_map_of_mem _ hs))
    have e : (MulAut.conj h).toMonoidHom s =
        (MulAut.conj y).toMonoidHom ((MulAut.conj g⁻¹).toMonoidHom s) := by
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, hh]
      group
    rw [e]
    exact h1
  obtain ⟨⟨u, huR⟩, hu1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hR
  have hu1' : u ≠ 1 := fun h' => hu1 (Subtype.ext h')
  have hu₂ : h * u * h⁻¹ ∈ parabolicRadical τ K J := by
    have h1 := (Subgroup.mem_normalizer_iff.1
      (parabolicSubgroup_le_normalizer_parabolicRadical J hyP) _).1 (hQ u huR)
    rw [show h * u * h⁻¹ = y * (g⁻¹ * u * g) * y⁻¹ by rw [hh]; group]
    exact h1
  have hu₂1 : h * u * h⁻¹ ≠ 1 := fun h' => hu1' (by
    rw [show u = h⁻¹ * (h * u * h⁻¹) * h by group, h', mul_one, inv_mul_cancel])
  have hu₂fix : ∀ s ∈ S.map (MulAut.conj h).toMonoidHom,
      s * (h * u * h⁻¹) * s⁻¹ = h * u * h⁻¹ := by
    rintro _ ⟨s, hs, rfl⟩
    have hsu : s * u = u * s :=
      Subgroup.mem_centralizer_iff.1 (Subgroup.mem_inf.1 (hRC huR)).2 s hs
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    calc h * s * h⁻¹ * (h * u * h⁻¹) * (h * s * h⁻¹)⁻¹ = h * (s * u) * s⁻¹ * h⁻¹ := by group
      _ = h * u * h⁻¹ := by rw [hsu]; group
  have hodd' : Odd (Nat.card (S.map (MulAut.conj h).toMonoidHom)) := by
    rwa [Subgroup.card_map_of_injective (MulAut.conj h).injective]
  obtain ⟨v, hvQ, hv1, hvfix⟩ := exists_fixed_mem_oppRadical hτ hSh hodd' hu₂ hu₂1 hu₂fix
  have hvG : v ∈ adjointGroup τ K := rootSpan_le_adjointGroup K _ hvQ
  have hhG : h ∈ adjointGroup τ K :=
    mul_mem (parabolicSubgroup_le_adjointGroup τ K J hyP) (inv_mem hg)
  have hv'C : h⁻¹ * v * h ∈ adjointGroup τ K ⊓ Subgroup.centralizer (S : Set (ModGL τ K)) := by
    refine Subgroup.mem_inf.2 ⟨mul_mem (mul_mem (inv_mem hhG) hvG) hhG,
      Subgroup.mem_centralizer_iff.2 fun s hs => ?_⟩
    have h1 := hvfix _ (Subgroup.mem_map_of_mem (MulAut.conj h).toMonoidHom hs)
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at h1
    calc s * (h⁻¹ * v * h) = h⁻¹ * (h * s * h⁻¹ * v * (h * s * h⁻¹)⁻¹) * h * s := by group
      _ = h⁻¹ * v * h * s := by rw [h1]
  have hvP' := hP _ (Subgroup.mem_inf.1 hv'C).1 (hCR hv'C)
  have hvP : v ∈ parabolicSubgroup τ K J := by
    have e : v = y * (g⁻¹ * (h⁻¹ * v * h) * g) * y⁻¹ := by rw [hh]; group
    rw [e]
    exact mul_mem (mul_mem hyP hvP') (inv_mem hyP)
  have h0 := Subgroup.mem_inf.2 ⟨hvP, hvQ⟩
  rw [parabolicSubgroup_inf_oppRadical] at h0
  exact hv1 (Subgroup.mem_bot.1 h0)

end CFSG.LieType.Chevalley.EvenOddRadical
