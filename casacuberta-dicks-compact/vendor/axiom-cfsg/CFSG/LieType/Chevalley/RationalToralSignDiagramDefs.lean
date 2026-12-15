/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RationalToralSignDiagramDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignCharacterMasks
public import CFSG.LieType.Chevalley.SignKernelSimpleWeyl
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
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
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley.ToralSign

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint Matrix

variable {τ : Tag}

@[expose] def natBits (m : ℕ) : Fin τ.rank → Bool :=
  fun j => m.testBit j

variable (τ) in
@[expose] def signMaskChar (m : ℕ) : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ :=
  maskChar (natBits m)

theorem signMaskChar_single (m : ℕ) (j : Fin τ.rank) :
    signMaskChar τ m (Multiplicative.ofAdd (Pi.single j 1)) =
      (-1) ^ ((m / 2 ^ (j : ℕ) % 2 : ℕ) : ℤ) := by
  rw [signMaskChar, maskChar_apply]
  congr 1
  rw [maskPairing, Finset.sum_eq_single j (fun k _ hk => by simp [hk]) (by simp)]
  simp only [natBits, Nat.testBit_eq_decide_div_mod_eq, Pi.single_eq_same]
  rcases Nat.mod_two_eq_zero_or_one (m / 2 ^ (j : ℕ)) with h | h <;> simp [h]

@[expose] def charOrbit
    (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) :
    Set (Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) :=
  {χ' | ∃ t : WeylGroup τ, IsCharConj χ χ' t}

@[expose] def permLatticeHom (π : Equiv.Perm (Fin τ.rank)) :
    (Fin τ.rank → ℤ) →+ (Fin τ.rank → ℤ) where
  toFun := permLattice π
  map_zero' := rfl
  map_add' _ _ := rfl

@[expose] def permChar (ρ : Equiv.Perm (Fin τ.rank)) (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) :
    Multiplicative (Fin τ.rank → ℤ) →* ℤˣ :=
  χ.comp (AddMonoidHom.toMultiplicative (permLatticeHom ρ.symm))

theorem permChar_apply (ρ : Equiv.Perm (Fin τ.rank)) (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ)
    (v : Fin τ.rank → ℤ) :
    permChar ρ χ (Multiplicative.ofAdd v) = χ (Multiplicative.ofAdd (permLattice ρ.symm v)) :=
  rfl

variable (τ) in
@[expose] def wordElt
    (l : List (Fin τ.rank)) : WeylGroup τ :=
  (coxeterSystem τ).wordProd l.reverse

@[expose] def thetaMap
    (ω : WeylGroup τ) (ρ : Equiv.Perm (Fin τ.rank)) (v : Fin τ.rank → ℤ) :
    Fin τ.rank → ℤ :=
  ω • permLattice ρ v

@[expose] def iterOrbit {α : Type*} (f : α → α) (a : α) : Set α :=
  Set.range fun k : ℕ => f^[k] a

@[expose] def simpleUnion (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) : Set (Fin τ.rank → ℤ) :=
  ⋃ i : KernelComponent χ, (simpleRoots (componentRoots χ i) : Set (Fin τ.rank → ℤ))

@[expose] def orbitReflection
    (O : Finset (Fin τ.rank → ℤ)) : WeylGroup τ :=
  (O.toList.map rootReflection).prod

@[expose] def orbitReflectionGroup
    (θ : (Fin τ.rank → ℤ) → Fin τ.rank → ℤ)
    (Δ : Set (Fin τ.rank → ℤ)) : Subgroup (WeylGroup τ) :=
  Subgroup.closure {g | ∃ β ∈ Δ, ∃ O : Finset (Fin τ.rank → ℤ),
    (O : Set (Fin τ.rank → ℤ)) = iterOrbit θ β ∧ g = orbitReflection O}

structure ThetaProperties (ρ : Equiv.Perm (Fin τ.rank)) (p : ℕ)
    (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ) (ω : WeylGroup τ) : Prop where
  image_kernelRoots : thetaMap ω ρ '' kernelRoots χ = kernelRoots χ
  image_simpleUnion : thetaMap ω ρ '' simpleUnion χ = simpleUnion χ
  ncard_iterOrbit : ∀ α ∈ kernelRoots χ,
    (iterOrbit (thetaMap ω ρ) α).ncard = 1 ∨ (iterOrbit (thetaMap ω ρ) α).ncard = p
  pairwise_iterOrbit : ∀ α ∈ kernelRoots χ,
    (iterOrbit (thetaMap ω ρ) α).Pairwise fun x y => x ⬝ᵥ (τ.symmetrizedCartan *ᵥ y) = 0
  commute_rootReflection : ∀ β ∈ simpleUnion χ, ∀ x ∈ iterOrbit (thetaMap ω ρ) β,
    ∀ y ∈ iterOrbit (thetaMap ω ρ) β, Commute (rootReflection x) (rootReflection y)
  smul_mem_kernelRoots : ∀ g ∈ orbitReflectionGroup (thetaMap ω ρ) (simpleUnion χ),
    ∀ α ∈ kernelRoots χ, g • α ∈ kernelRoots χ
  smul_thetaMap : ∀ g ∈ orbitReflectionGroup (thetaMap ω ρ) (simpleUnion χ),
    ∀ v : Fin τ.rank → ℤ, g • thetaMap ω ρ v = thetaMap ω ρ (g • v)
  exists_image_iterOrbit : ∀ α ∈ kernelRoots χ,
    ∃ g ∈ orbitReflectionGroup (thetaMap ω ρ) (simpleUnion χ), ∃ β ∈ simpleUnion χ,
      (g • ·) '' iterOrbit (thetaMap ω ρ) α = iterOrbit (thetaMap ω ρ) β

structure SignRep (τ : Tag) where
  mask : ℕ
  orbitSize : ℕ
  omegaOrder : ℕ
  omegaWords : List (List (Fin τ.rank))

structure RationalToralSignDiagram (τ : Tag) (ρ : Equiv.Perm (Fin τ.rank)) (p : ℕ)
    (reps : List (SignRep τ)) : Prop where
  mask_lt : ∀ e ∈ reps, e.mask < 2 ^ τ.rank
  permChar_eq : ∀ e ∈ reps, permChar ρ (signMaskChar τ e.mask) = signMaskChar τ e.mask
  image_charOrbit : ∀ e ∈ reps,
    permChar ρ '' charOrbit (signMaskChar τ e.mask) = charOrbit (signMaskChar τ e.mask)
  card_charOrbit : ∀ e ∈ reps, Nat.card (charOrbit (signMaskChar τ e.mask)) = e.orbitSize
  pairwise_not_mem : reps.Pairwise fun e e' =>
    signMaskChar τ e'.mask ∉ charOrbit (signMaskChar τ e.mask)
  exists_rep : ∀ χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ, permChar ρ χ ∈ charOrbit χ →
    ∃ e ∈ reps, χ ∈ charOrbit (signMaskChar τ e.mask)
  card_kernelPosStabilizer : ∀ e ∈ reps,
    Nat.card (kernelPosStabilizer (signMaskChar τ e.mask)) = e.omegaOrder
  coe_kernelPosStabilizer : ∀ e ∈ reps,
    (kernelPosStabilizer (signMaskChar τ e.mask) : Set (WeylGroup τ)) =
      {w | ∃ l ∈ e.omegaWords, wordElt τ l = w}
  theta : ∀ e ∈ reps, ∀ l ∈ e.omegaWords,
    ThetaProperties ρ p (signMaskChar τ e.mask) (wordElt τ l)

end CFSG.LieType.Chevalley.ToralSign
