/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Lattice/SteinbergBIE6EvenFixedRootData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: TauCeti `Coxeter.Geometric` split into `Geometric.{Basic,Integral,RankTwo,Sign,Transport}`.

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Monster.B.Geometry.Coxeter
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.E6.RootLatticeTools
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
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
public import Mathlib.FieldTheory.Fixed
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Geometric.Basic
public import TauCeti.GroupTheory.Coxeter.Geometric.Integral
public import TauCeti.GroupTheory.Coxeter.Geometric.RankTwo
public import TauCeti.GroupTheory.Coxeter.Geometric.Sign
public import TauCeti.GroupTheory.Coxeter.Geometric.Transport
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.RankThree.Lattice

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint
open CFSG.RankThree.E6

@[expose] def e6JAdj (J : Set (Fin Tag.E6.rank)) (i j : Fin Tag.E6.rank) : Prop :=
  i ∈ J ∧ j ∈ J ∧ i ≠ j ∧ Tag.E6.cartan i j ≠ 0

@[expose] def e6JComponent (J : Set (Fin Tag.E6.rank)) (i : Fin Tag.E6.rank) :
    Set (Fin Tag.E6.rank) :=
  {j | Relation.ReflTransGen (e6JAdj J) i j}

@[expose] def e6Longest (J : Set (Fin Tag.E6.rank)) : WeylGroup Tag.E6 :=
  CFSG.Monster.B.Geometry.longest (coxeterSystem Tag.E6) J

@[expose] def e6Delta (J : Set (Fin Tag.E6.rank)) (x : Fin Tag.E6.rank → ℤ) :
    Fin Tag.E6.rank → ℤ :=
  -(e6Longest J • permLattice e6Rho x)

@[expose] def e6W0 : WeylGroup Tag.E6 := e6Longest Set.univ

@[expose] def e6Xi (J : Set (Fin Tag.E6.rank)) (i : Fin Tag.E6.rank) :
    Set (Fin Tag.E6.rank → ℤ) :=
  ⋃ k : ℕ, (e6Delta J)^[k] '' parabolicRoots Tag.E6 (e6JComponent J i)

structure E6EvenFixedRootDatum (Ω : Type) [Field Ω] [CharP Ω 2] [IsAlgClosed Ω] where
  isAlgebraic : letI := ZMod.algebra Ω 2; Algebra.IsAlgebraic (ZMod 2) Ω
  f : ℕ
  two_le_f : 2 ≤ f
  J : Set (Fin Tag.E6.rank)
  J_ne_univ : J ≠ Set.univ
  J_stable : ∀ i, i ∈ J ↔ e6Rho i ∈ J
  i₀ : Fin Tag.E6.rank
  i₀_mem : i₀ ∈ J
  orthogonal : ∀ α ∈ e6Xi J i₀, ∀ k : ℕ, (e6Delta J)^[k] α ≠ α →
    iform α ((e6Delta J)^[k] α) = 0

namespace E6EvenFixedRootDatum

variable {Ω : Type} [Field Ω] [CharP Ω 2] [IsAlgClosed Ω] (D : E6EvenFixedRootDatum Ω)

@[expose] def q : ℕ := 2 ^ D.f

@[expose] def wJ : WeylGroup Tag.E6 := e6Longest D.J

@[expose] def δ : (Fin Tag.E6.rank → ℤ) → Fin Tag.E6.rank → ℤ := e6Delta D.J

@[expose] def Ξ : Set (Fin Tag.E6.rank → ℤ) := e6Xi D.J D.i₀

@[expose] def psiRep : ModGL Tag.E6 Ω :=
  canonicalRep (coxeterSystem Tag.E6) Ω D.wJ * canonicalRep (coxeterSystem Tag.E6) Ω e6W0

@[expose] def frob : ModGL Tag.E6 Ω →* ModGL Tag.E6 Ω :=
  Units.map (entrywiseHom (iterateFrobenius Ω 2 D.f))

@[expose] def psi : ModGL Tag.E6 Ω →* ModGL Tag.E6 Ω :=
  (MulAut.conj D.psiRep).toMonoidHom.comp D.frob

@[expose] def rootGroup : Subgroup (ModGL Tag.E6 Ω) := rootSpan Tag.E6 Ω D.Ξ

@[expose] def torus : Subgroup (ModGL Tag.E6 Ω) := D.rootGroup ⊓ torusGroup Tag.E6 Ω

@[expose] def fixedGroup : Subgroup (ModGL Tag.E6 Ω) :=
  D.rootGroup ⊓ D.psi.eqLocus (MonoidHom.id _)

@[expose] def posRoots : Set (Fin Tag.E6.rank → ℤ) := D.Ξ ∩ {α | 0 < height α}

@[expose] def unipotent : Subgroup (ModGL Tag.E6 Ω) := rootSpan Tag.E6 Ω D.posRoots

@[expose] def fixedUnipotent : Subgroup (ModGL Tag.E6 Ω) :=
  D.unipotent ⊓ D.psi.eqLocus (MonoidHom.id _)

@[expose] def simpleOrbit (j : Fin Tag.E6.rank) : Set (Fin Tag.E6.rank → ℤ) :=
  {β | ∃ k : ℕ, β = D.δ^[k] (Pi.single j 1)}

@[expose] def orbits : Set (Set (Fin Tag.E6.rank → ℤ)) :=
  {O | ∃ j : Fin Tag.E6.rank, Pi.single j 1 ∈ D.Ξ ∧ O = D.simpleOrbit j}

open _root_.Classical in
@[expose] def orbitIndex (O : Set (Fin Tag.E6.rank → ℤ)) : Fin Tag.E6.rank :=
  if h : ∃ j : Fin Tag.E6.rank, Pi.single j 1 ∈ O then
    (Finset.univ.filter fun j : Fin Tag.E6.rank => Pi.single j 1 ∈ O).min'
      (by obtain ⟨j, hj⟩ := h; exact ⟨j, by simpa using hj⟩)
  else ⟨0, by decide⟩

@[expose] def orbitRoot (O : Set (Fin Tag.E6.rank → ℤ)) : Fin Tag.E6.rank → ℤ :=
  Pi.single (orbitIndex O) 1

@[expose] def orbitCard (O : Set (Fin Tag.E6.rank → ℤ)) : ℕ := O.ncard

@[expose] def orbitField (O : Set (Fin Tag.E6.rank → ℤ)) : Subfield Ω :=
  frobeniusFixedField Ω 2 (D.f * orbitCard O)

@[expose] def orbitMap (O : Set (Fin Tag.E6.rank → ℤ)) (A : SL2 (D.orbitField O)) :
    ModGL Tag.E6 Ω :=
  ((List.range (orbitCard O)).map fun j => rootSL2 Tag.E6 Ω (D.δ^[j] (orbitRoot O))
    (Matrix.SpecialLinearGroup.map (iterateFrobenius Ω 2 (D.f * j))
      (Matrix.SpecialLinearGroup.map (D.orbitField O).subtype A))).prod

@[expose] def orbitX (O : Set (Fin Tag.E6.rank → ℤ)) (a : D.orbitField O) : ModGL Tag.E6 Ω :=
  D.orbitMap O (uSL a)

@[expose] def orbitY (O : Set (Fin Tag.E6.rank → ℤ)) (a : D.orbitField O) : ModGL Tag.E6 Ω :=
  D.orbitMap O (vSL a)

theorem neg_one_eq_one_orbitField (O : Set (Fin Tag.E6.rank → ℤ)) :
    (-1 : D.orbitField O) = 1 :=
  Subtype.ext (by rw [Subfield.coe_neg, Subfield.coe_one]; exact CharTwo.neg_eq 1)

@[expose] def orbitSwap (O : Set (Fin Tag.E6.rank → ℤ)) : SL2 (D.orbitField O) :=
  ⟨!![0, 1; 1, 0], by
    rw [Matrix.det_fin_two_of]
    simp only [mul_zero, mul_one, zero_sub]
    exact D.neg_one_eq_one_orbitField O⟩

@[expose] def orbitN (O : Set (Fin Tag.E6.rank → ℤ)) : ModGL Tag.E6 Ω :=
  D.orbitMap O (D.orbitSwap O)

@[expose] def orbitGroup : Subgroup (ModGL Tag.E6 Ω) :=
  Subgroup.closure {g | ∃ O ∈ D.orbits, ∃ a : D.orbitField O, g = D.orbitX O a ∨ g = D.orbitY O a}

@[expose] def orbitTorus : Subgroup (ModGL Tag.E6 Ω) := D.orbitGroup ⊓ D.torus

@[expose] def orbitBorel : Set (ModGL Tag.E6 Ω) :=
  {g | ∃ t ∈ D.orbitTorus, ∃ u ∈ D.fixedUnipotent, g = t * u}

@[expose] def orbitReflection (O : Set (Fin Tag.E6.rank → ℤ)) : WeylGroup Tag.E6 :=
  setReflection O

@[expose] def relWeyl : Subgroup (WeylGroup Tag.E6) :=
  Subgroup.closure (orbitReflection '' D.orbits)

@[expose] def relLength (w : WeylGroup Tag.E6) : ℕ :=
  sInf {m | ∃ l : List (WeylGroup Tag.E6), l.length = m ∧
    (∀ x ∈ l, x ∈ orbitReflection '' D.orbits) ∧ l.prod = w}

theorem psi_apply (g : ModGL Tag.E6 Ω) :
    D.psi g = D.psiRep * D.frob g * D.psiRep⁻¹ :=
  rfl

theorem mem_fixedGroup {g : ModGL Tag.E6 Ω} : g ∈ D.fixedGroup ↔ g ∈ D.rootGroup ∧ D.psi g = g :=
  Iff.rfl

theorem mem_fixedUnipotent {g : ModGL Tag.E6 Ω} :
    g ∈ D.fixedUnipotent ↔ g ∈ D.unipotent ∧ D.psi g = g :=
  Iff.rfl

theorem fixedGroup_le_rootGroup : D.fixedGroup ≤ D.rootGroup := inf_le_left

theorem fixedUnipotent_le_unipotent : D.fixedUnipotent ≤ D.unipotent := inf_le_left

theorem orbitTorus_le_orbitGroup : D.orbitTorus ≤ D.orbitGroup := inf_le_left

theorem orbitTorus_le_torus : D.orbitTorus ≤ D.torus := inf_le_right

theorem mem_orbitField {O : Set (Fin Tag.E6.rank → ℤ)} {a : Ω} :
    a ∈ D.orbitField O ↔ a ^ D.q ^ orbitCard O = a := by
  rw [orbitField, mem_frobeniusFixedField, q, ← pow_mul]

theorem orbitX_mem_orbitGroup {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits)
    (a : D.orbitField O) : D.orbitX O a ∈ D.orbitGroup :=
  Subgroup.subset_closure ⟨O, hO, a, Or.inl rfl⟩

theorem orbitY_mem_orbitGroup {O : Set (Fin Tag.E6.rank → ℤ)} (hO : O ∈ D.orbits)
    (a : D.orbitField O) : D.orbitY O a ∈ D.orbitGroup :=
  Subgroup.subset_closure ⟨O, hO, a, Or.inr rfl⟩

end E6EvenFixedRootDatum

end CFSG.RankThree.Lattice
