/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Dihedral/BlueprintDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Open.LocalVocabulary
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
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
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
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
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

public section

namespace CFSG.DihedralBlueprint

open Assembly GorensteinWalter

noncomputable section

variable {G : Type} [Group G] [Finite G]

@[expose] def IsSylowIn (p : ℕ) (P H : Subgroup G) : Prop :=
  P ≤ H ∧ IsPGroup p P ∧
    ∀ Q : Subgroup G, Q ≤ H → IsPGroup p Q → P ≤ Q → Q = P

@[expose] def NormalizedBy (P S : Subgroup G) : Prop := S ≤ Subgroup.normalizer (P : Set G)

@[expose] def oddCoreOf (H : Subgroup G) : Subgroup G := (Assembly.oddCore H).map H.subtype

@[expose] def primeSupport (H : Subgroup G) : Set ℕ := {p | p.Prime ∧ p ∣ Nat.card H}

@[expose] def HasNormalTwoComplement (H : Subgroup G) : Prop :=
  ∃ K : Subgroup G, K ≤ H ∧ (K.subgroupOf H).Normal ∧ Odd (Nat.card K) ∧
    ∃ a : ℕ, (K.subgroupOf H).index = 2 ^ a

@[expose] def HasNormalIndexTwo (H : Subgroup G) : Prop :=
  ∃ K : Subgroup G, K ≤ H ∧ (K.subgroupOf H).Normal ∧ (K.subgroupOf H).index = 2

@[expose] def sigma (j : Fin 4) (R : Subgroup G) : Set ℕ :=
  {p | p ∈ primeSupport R ∧ ∃ P : Subgroup G, IsSylowIn p P R ∧
    let N := Subgroup.normalizer (P : Set G)
    let K := oddCoreOf N
    match j.val with
    | 0 => IsSylowIn p P K ∧ HasNormalTwoComplement N
    | 1 => IsSylowIn p P K ∧ ¬ HasNormalTwoComplement N
    | 2 => IsCyclic P ∧ ¬ IsSylowIn p P K
    | _ => ¬ IsCyclic P ∧ ¬ IsSylowIn p P K}

structure CoordinateWitness (X : Type) [Group X] where
  K : Type
  [field : Field K]
  [finite : Finite K]
  odd : Odd (Nat.card K)
  rho : X →* PGammaL2 K
  injective : Function.Injective rho
  containsPSL : pGammaL2PSLRange K ≤ rho.range

attribute [instance] CoordinateWitness.field CoordinateWitness.finite

def HasCoordinates (H : Subgroup G) : Prop :=
  Nonempty (CoordinateWitness (H ⧸ Assembly.oddCore H))

def HasPGLCoordinates (H : Subgroup G) : Prop :=
  ∃ w : CoordinateWitness (H ⧸ Assembly.oddCore H), pGammaL2PGLRange w.K ≤ w.rho.range

@[expose] def HasAlternatingQuotient (H : Subgroup G) : Prop :=
  Nonempty ((H ⧸ Assembly.oddCore H) ≃* alternatingGroup (Fin 7))

@[expose] def HasSylowTwoQuotient (H : Subgroup G) : Prop :=
  ∃ T : Sylow 2 H, Nonempty ((H ⧸ Assembly.oddCore H) ≃* (T : Subgroup H))

@[expose] def GWQuotient (H : Subgroup G) : Prop :=
  HasCoordinates H ∨ HasAlternatingQuotient H ∨ HasSylowTwoQuotient H

def IsFourGroup (V : Subgroup G) : Prop := Nat.card V = 4 ∧ ∀ v ∈ V, v ^ 2 = 1

def Cycles (H V : Subgroup G) : Prop :=
  ∃ x ∈ H, x ∈ Subgroup.normalizer (V : Set G) ∧
    ∀ v ∈ V, v ≠ 1 → x * v * x⁻¹ ≠ v

def FullAutomorphismImage (H V : Subgroup G) : Prop :=
  ∀ a : MulAut V, ∃ x ∈ H, ∀ v : V, (a v : G) = x * (v : G) * x⁻¹

@[expose] def IsMaxNormalized (p : ℕ) (S P : Subgroup G) : Prop :=
  IsPGroup p P ∧ NormalizedBy P S ∧
    ∀ Q : Subgroup G, IsPGroup p Q → NormalizedBy Q S → P ≤ Q → Q = P

@[expose] def actionCommutator {H P : Type} [Group H] [Group P] (rho : H →* MulAut P)
    (u : P) (x : H) : P := u⁻¹ * rho x⁻¹ u

def IsStableAction (p : ℕ) {H P : Type} [Group H] [Group P] (rho : H →* MulAut P) : Prop :=
  ∀ x : H, (∀ u : P, actionCommutator rho (actionCommutator rho u x) x = 1) →
    x ∈ (Assembly.pCore p rho.range).comap rho.rangeRestrict

structure OriginalData (G : Type) [Group G] [Finite G] where
  n : ℕ
  three_le : 3 ≤ n
  S : Sylow 2 G
  r : G
  s : G
  order_r : orderOf r = 2 ^ (n - 1)
  order_s : orderOf s = 2
  dihedral : s * r * s = r⁻¹
  generators : Subgroup.closure ({r, s} : Set G) = (S : Subgroup G)
  order_S : Nat.card (S : Subgroup G) = 2 ^ n
  R : Subgroup G
  C : Subgroup G
  centralizer : C = Subgroup.centralizer ({r ^ (2 ^ (n - 2))} : Set G)
  decomposition : C = R ⊔ (S : Subgroup G)
  R_le : R ≤ C
  R_normal : (R.subgroupOf C).Normal
  R_odd : Odd (Nat.card R)
  disjoint : R ⊓ (S : Subgroup G) = ⊥
  proper_quotients : ∀ H : Subgroup G, H ≠ ⊤ → GWQuotient H
  index_two : ∀ H : Subgroup G, H ≠ ⊤ → C ≤ H → HasNormalIndexTwo H
  stable : ∀ (H : Subgroup G) (p : ℕ), p.Prime → Odd p →
    ∀ (P : Type) [Group P] [Finite P], IsPGroup p P →
      ∀ rho : H →* MulAut P, IsStableAction p rho
  local_constraint : ∀ p ∈ primeSupport R, ∀ P : Subgroup G, IsSylowIn p P R →
    let N := Subgroup.normalizer (P : Set G)
    let K := oddCoreOf N
    N ≠ ⊤ ∧ P ≤ K ∧
      ∀ T : Subgroup G, IsSylowIn 2 T (C ⊓ N) →
        ∃ Q : Subgroup G, IsSylowIn p Q K ∧ P ≤ Q ∧ NormalizedBy Q T

namespace OriginalData

variable (d : OriginalData G)

@[expose] def t : G := d.r ^ (2 ^ (d.n - 2))
def V (i : Fin 2) : Subgroup G := Subgroup.closure ({d.t, d.s * d.r ^ i.val} : Set G)
def E (i : Fin 2) : Subgroup G := d.R ⊓ Subgroup.centralizer (d.V i : Set G)
@[expose] def commonE : Subgroup G := d.R ⊓ Subgroup.centralizer (d.S : Set G)
@[expose] def N : Subgroup G := Subgroup.normalizer (d.R : Set G)
def HP (_d : OriginalData G) (P : Subgroup G) : Subgroup G :=
  Subgroup.normalizer (((Subgroup.center P).map P.subtype : Subgroup G) : Set G)
def JP (P : Subgroup G) : Subgroup G := oddCoreOf (d.HP P)
@[expose] def invertedSubgroup (H : Subgroup G) (v : G) : Subgroup G :=
  Subgroup.closure {u : G | u ∈ d.R ⊓ H ∧ v⁻¹ * u * v = u⁻¹}

@[expose] def Stationarity : Prop :=
  sigma 2 d.R = ∅ ∧ sigma 3 d.R = ∅ ∧
  primeSupport d.R = sigma 0 d.R ∪ sigma 1 d.R ∧ Disjoint (sigma 0 d.R) (sigma 1 d.R) ∧
  (∀ p ∈ primeSupport d.R, ∀ P : Subgroup G, IsSylowIn p P d.R →
    ∀ T : Subgroup G, IsSylowIn 2 T (d.C ⊓ Subgroup.normalizer (P : Set G)) →
    ∀ Q : Subgroup G, IsSylowIn p Q (oddCoreOf (Subgroup.normalizer (P : Set G))) →
      P ≤ Q → NormalizedBy Q T →
      IsSylowIn p P (oddCoreOf (Subgroup.normalizer (P : Set G))) ∧
      P = (Assembly.pCore p (oddCoreOf (Subgroup.normalizer (P : Set G)))).map
        (oddCoreOf (Subgroup.normalizer (P : Set G))).subtype ∧ Q = P) ∧
  (∀ (V H : Subgroup G), IsFourGroup V → V ≤ (d.S : Subgroup G) →
    V ≤ H → H ≠ ⊤ → Cycles H V →
    oddCoreOf H ≤ d.R ⊓ Subgroup.centralizer (V : Set G) ⊓ H ∧
    ∀ v ∈ V, v ≠ 1 → v ≠ d.t → IsCyclic (d.invertedSubgroup H v)) ∧
  (∀ H : Subgroup G, H ≠ ⊤ → (d.S : Subgroup G) ≤ H →
    (∀ i j : Fin 2, i ≠ j → Cycles H (d.V i) → ¬ Cycles H (d.V j) →
      d.E j ⊓ H = d.commonE ⊓ H ∧ HasPGLCoordinates H ∧ HasNormalIndexTwo H) ∧
    (Cycles H (d.V 0) → Cycles H (d.V 1) →
      oddCoreOf H ≤ Subgroup.centralizer (d.S : Set G) ∧
      (HasCoordinates H ∨ HasAlternatingQuotient H) ∧ ¬ HasNormalIndexTwo H)) ∧
  (∀ H : Subgroup G, H ≠ ⊤ → d.C ≤ H →
    (Cycles H (d.V 0) ∨ Cycles H (d.V 1)) →
    ¬ (Cycles H (d.V 0) ∧ Cycles H (d.V 1)))

@[expose] def CanonicalNormalizers : Prop :=
  (∀ p ∈ primeSupport d.R, ∀ P : Subgroup G, IsSylowIn p P d.R →
    NormalizedBy P (d.S : Subgroup G) →
    IsMaxNormalized p (d.S : Subgroup G) P ∧
    (∀ D : Subgroup G, IsMaxNormalized p (d.S : Subgroup G) D → P ≤ D → D = P) ∧
    d.HP P ≠ ⊤ ∧ (d.S : Subgroup G) ≤ d.HP P ∧
    Subgroup.normalizer (P : Set G) ≤ d.HP P ∧
    IsSylowIn p (P ⊓ d.JP P) (d.JP P) ∧ GWQuotient (d.HP P) ∧
    (p ∈ sigma 0 d.R → IsSylowIn p P ⊤ ∧ ¬ HasAlternatingQuotient (d.HP P) ∧
      (HasCoordinates (d.HP P) ∨ HasSylowTwoQuotient (d.HP P))) ∧
    (p ∈ sigma 1 d.R →
      (∃ V : Subgroup G, IsFourGroup V ∧ V ≤ (d.S : Subgroup G) ∧
        P ≤ Subgroup.centralizer (V : Set G)) ∧
      (∀ V : Subgroup G, IsFourGroup V → V ≤ (d.S : Subgroup G) →
        P ≤ Subgroup.centralizer (V : Set G) →
        FullAutomorphismImage (Subgroup.normalizer (P : Set G) ⊓
          Subgroup.normalizer (V : Set G)) V ∧ Cycles (d.HP P) V ∧
          d.JP P ≤ d.R ⊓ Subgroup.centralizer (V : Set G) ⊓ d.HP P) ∧
      ¬ HasSylowTwoQuotient (d.HP P) ∧
      (HasCoordinates (d.HP P) ∨ HasAlternatingQuotient (d.HP P)) ∧
      (4 ≤ d.n → HasCoordinates (d.HP P))) ∧
    (HasAlternatingQuotient (d.HP P) → p ∈ sigma 1 d.R ∧ d.n = 3 ∧
      d.JP P ≤ d.commonE ∧ ¬ d.C ≤ d.HP P ∧
      ((d.HP P ⊓ d.C).subgroupOf (d.HP P)).index = 105 ∧ d.C.index ≥ 105) ∧
    (P ≤ Subgroup.centralizer (d.S : Set G) →
      Cycles (d.HP P) (d.V 0) ∧ Cycles (d.HP P) (d.V 1) ∧
      d.JP P ≤ d.commonE ∧ ¬ HasNormalIndexTwo (d.HP P) ∧
      ¬ d.C ≤ d.HP P ∧ ¬ (P.subgroupOf d.R).Normal)) ∧
  (∀ p ∈ sigma 1 d.R, ∀ q ∈ sigma 1 d.R, ∀ P Q : Subgroup G,
    IsSylowIn p P d.R → IsSylowIn q Q d.R →
    NormalizedBy P (d.S : Subgroup G) → NormalizedBy Q (d.S : Subgroup G) →
    P ≤ Subgroup.centralizer (d.V 0 : Set G) →
    Q ≤ Subgroup.centralizer (d.V 1 : Set G) → d.JP P ⊓ d.JP Q ≤ d.commonE)

@[expose] def MaximalOddKernel : Prop :=
  (∀ W : Subgroup G, Odd (Nat.card W) → NormalizedBy W (d.S : Subgroup G) →
    primeSupport W ⊆ primeSupport d.R ∧ (d.R ≤ W → W = d.R)) ∧
  oddCoreOf d.N = d.R ∧ d.C ≤ d.N ∧ (d.R ≠ ⊥ → d.N ≠ ⊤) ∧
  (∀ H : Subgroup G, H ≠ ⊤ → d.C ≤ H →
    (H ≤ d.N ↔ d.R ≤ oddCoreOf H) ∧
    (H ≤ d.N → oddCoreOf H = d.R ∧
      (IsPGroup 2 (H ⧸ Assembly.oddCore H) ↔ H = d.C))) ∧
  (∀ H : Subgroup G, H ≠ ⊤ → d.C < H →
    HasCoordinates H ∧ ¬ HasAlternatingQuotient H ∧ ¬ HasSylowTwoQuotient H) ∧
  (d.R ≠ ⊥ → d.N = d.C ∨ HasCoordinates d.N)

@[expose] def PureProjectiveNormalizer : Prop :=
  d.N ≠ ⊤ ∧ oddCoreOf d.N = d.R ∧
  d.N ⊓ Subgroup.centralizer ({d.t} : Set G) = d.C ∧
  (∀ w : CoordinateWitness (d.N ⧸ Assembly.oddCore d.N),
    w.rho.range = pGammaL2PGLRange w.K ∧
    ∀ epsilon : ℤ, (epsilon = 1 ∨ epsilon = -1) →
      (Nat.card w.K : ℤ) % 4 = epsilon % 4 →
      (Nat.card w.K : ℤ) - epsilon = (2 : ℤ) ^ (d.n - 1) ∧
      (d.C.subgroupOf d.N).index =
        ((Nat.card w.K : ℤ) * ((Nat.card w.K : ℤ) + epsilon) / 2).toNat ∧
      d.C.index = d.N.index * (d.C.subgroupOf d.N).index ∧
      (d.C.subgroupOf d.N).index ∣ d.C.index) ∧
  ∃ i : Fin 2, Cycles d.N (d.V i) ∧
    (∀ j : Fin 2, j ≠ i → ¬ Cycles d.N (d.V j) ∧ d.E j = d.commonE) ∧
    d.E i = d.R ∧
    Subgroup.closure ({d.r ^ 2, d.s * d.r ^ i.val} : Set G) ≤
      Subgroup.centralizer (d.R : Set G) ∧
    primeSupport d.R = sigma 1 d.R ∧
    ∀ p ∈ primeSupport d.R, ∀ P : Subgroup G, IsSylowIn p P d.R →
      NormalizedBy P (d.S : Subgroup G) →
      P ≤ Subgroup.centralizer (d.V i : Set G) ∧ d.HP P ≠ ⊤ ∧
      Cycles (Subgroup.normalizer (P : Set G)) (d.V i) ∧ d.JP P ≤ d.R

@[expose] def CosetBounds : Prop :=
  ∀ (w : CoordinateWitness (d.N ⧸ Assembly.oddCore d.N)) (epsilon : ℤ),
    (epsilon = 1 ∨ epsilon = -1) → (Nat.card w.K : ℤ) % 4 = epsilon % 4 →
    ∀ i j : Fin 2, i ≠ j → Cycles d.N (d.V i) →
    let q := Nat.card w.K
    let a := ((q : ℤ) + epsilon).toNat / 2
    let h := (d.commonE.subgroupOf d.R).index
    let m := h / a
    let u := d.s * d.r ^ j.val
    orderOf u = 2 ∧ d.R ⊓ Subgroup.centralizer ({u} : Set G) = d.commonE ∧
    Nat.card (d.N ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) = 4 * a * Nat.card d.commonE ∧
    0 < a ∧ Odd a ∧ a ∣ h ∧ 0 < m ∧ Odd m ∧
    (∀ p : ℕ, p.Prime → p ∣ a → p ∈ sigma 1 d.R) ∧
    (1 < a → d.commonE < d.R) ∧
    (∀ x ∈ d.N, orderOf x = 2 →
      ∃ y ∈ d.N, y * x * y⁻¹ = d.t ∨ y * x * y⁻¹ = u) ∧
    (¬ ∃ y ∈ d.N, y * d.t * y⁻¹ = u) ∧
    Set.ncard {x : G ⧸ d.N | d.t • x = x} = 1 + 2 ^ (d.n - 2) * m ∧
    3 + 2 ^ (d.n - 2) * m ≤ d.N.index ∧
    q * a * (3 + 2 ^ (d.n - 2) * m) ≤ d.C.index

@[expose] def ConditionalOrder : Prop :=
  ∀ k l : Fin 2, k ≠ l → ∀ R0 : Subgroup G, R0 ≤ d.R →
    (R0.subgroupOf d.R).Normal → NormalizedBy R0 (d.S : Subgroup G) →
    ⁅d.R, d.R⁆ ≤ R0 → ⁅d.R, d.V k⁆ ≤ R0 → ⁅d.R, (d.S : Subgroup G)⁆ ⊔ R0 ≠ d.R →
    NormalizedBy (d.E k ⊓ R0) (Subgroup.normalizer (d.V k : Set G)) →
    d.E l = d.commonE → (d.commonE.subgroupOf (d.E k)).index = 3 →
    Nat.card G = 2520 * Nat.card d.commonE * ((d.E k).subgroupOf d.R).index ^ 3 ∧
    Nat.card d.C = 24 * Nat.card d.commonE * ((d.E k).subgroupOf d.R).index ∧
    d.C.index = 105 * ((d.E k).subgroupOf d.R).index ^ 2

@[expose] def CharacterKernelConclusion : Prop :=
  (∃ i : Fin 2, Cycles d.N (d.V i) ∧
    Subgroup.centralizer (d.V i : Set G) = d.R ⊔ d.V i ∧
    d.R ⊓ d.V i = ⊥ ∧ Subgroup.normalizer (d.V i : Set G) ≤ d.N) ∧
  ⁅d.R, d.R⁆ ⊔ ⁅d.R, (d.S : Subgroup G)⁆ = ⁅d.R, d.N⁆ ∧
  ((⁅d.R, d.R⁆ ⊔ ⁅d.R, (d.S : Subgroup G)⁆).subgroupOf d.N).Normal ∧
  ⁅d.R, d.R⁆ ⊔ ⁅d.R, (d.S : Subgroup G)⁆ = d.R ∧
  (∀ mu : d.R →* ℂˣ,
    (∀ s ∈ (d.S : Subgroup G), ∀ r r' : d.R,
      (r' : G) = s⁻¹ * (r : G) * s → mu r' = mu r) → mu = 1) ∧
  (∃ (z : G) (i j : Fin 2), i ≠ j ∧ Cycles d.N (d.V i) ∧ orderOf z = 3 ∧
    (d.s * d.r ^ j.val)⁻¹ * z * (d.s * d.r ^ j.val) = z⁻¹ ∧
    d.R = d.commonE ⊔ Subgroup.zpowers z ∧ d.commonE ⊓ Subgroup.zpowers z = ⊥ ∧
    d.commonE ≤ Subgroup.centralizer (Subgroup.zpowers z : Set G) ∧
    ⁅d.R, d.R⁆ ⊔ ⁅d.R, (d.S : Subgroup G)⁆ =
      ⁅d.commonE, d.commonE⁆ ⊔ Subgroup.zpowers z) ∧
  ⁅d.commonE, d.commonE⁆ = d.commonE

end OriginalData
end
end CFSG.DihedralBlueprint
