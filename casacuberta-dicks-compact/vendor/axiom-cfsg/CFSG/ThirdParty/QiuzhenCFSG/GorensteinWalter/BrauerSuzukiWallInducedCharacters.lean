/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/BrauerSuzukiWallInducedCharacters.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallDefs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.BrauerSuzukiWallIndexK
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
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
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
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
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Initial induced characters in the Brauer--Suzuki--Wall argument

Bender's order calculation starts with two linear characters of `K` that
are moved by the inverting involution `s`.  Index-two induction makes them
distinct irreducible characters of `H`, both of degree two.
-/

namespace CFSG.GorensteinWalter

noncomputable section

universe u

open BenderGlauberman
open Theory.Character

attribute [local instance] Classical.propDecidable

/-- The index-two inductions of Bender's two initial linear characters are
distinct irreducible degree-two characters, with opposite values at `t`.

The non-fixed hypotheses are stated as failure of invariance under inversion.
This is proof-irrelevance-stable and is equivalent here to failure of
invariance under conjugation by `s`, since `s` inverts `K`. -/
public theorem BrauerSuzukiWallHypotheses.induced_linear_characters
    {G : Type u} [Group G] [Fintype G]
    (h : BrauerSuzukiWallHypotheses G)
    {rho sigma : ClassFunction h.K}
    (hrho : IsLinearCharacter rho)
    (hsigma : IsLinearCharacter sigma)
    (hrhoNot : ¬ ∀ x : h.K, rho x⁻¹ = rho x)
    (hsigmaNot : ¬ ∀ x : h.K, sigma x⁻¹ = sigma x)
    (hrhoT : rho ⟨h.t, h.t_mem_K⟩ = 1)
    (hsigmaT : sigma ⟨h.t, h.t_mem_K⟩ = -1) :
    let hKleH : h.K ≤ h.H := by
      rw [h.H_eq_join]
      exact le_sup_left
    let rhoH : ClassFunction h.H := inducedFromSub hKleH rho
    let sigmaH : ClassFunction h.H := inducedFromSub hKleH sigma
    IsIrreducibleCharacter rhoH ∧
      IsIrreducibleCharacter sigmaH ∧
      rhoH ≠ sigmaH ∧
      rhoH 1 = 2 ∧ sigmaH 1 = 2 ∧
      rhoH ⟨h.t, hKleH h.t_mem_K⟩ = 2 ∧
      sigmaH ⟨h.t, hKleH h.t_mem_K⟩ = -2 := by
  classical
  let hKleH : h.K ≤ h.H := by
    rw [h.H_eq_join]
    exact le_sup_left
  let rhoH : ClassFunction h.H := inducedFromSub hKleH rho
  let sigmaH : ClassFunction h.H := inducedFromSub hKleH sigma
  have hsH : h.s ∈ h.H := by
    rw [h.H_eq_join]
    exact _root_.IsConcreteLE.le_iff.mp le_sup_right (Subgroup.mem_zpowers h.s)
  have hsK : ∀ x : h.K, h.s * (x : G) * h.s⁻¹ ∈ h.K := by
    intro x
    rw [h.s_inverts_K (x : G) x.2]
    exact h.K.inv_mem x.2
  have hrhoMove : ¬ ∀ x : G, (hx : x ∈ h.K) →
      (hsx : h.s * x * h.s⁻¹ ∈ h.K) →
      rho ⟨h.s * x * h.s⁻¹, hsx⟩ = rho ⟨x, hx⟩ := by
    intro hfix
    apply hrhoNot
    intro x
    have hv := hfix (x : G) x.2 (hsK x)
    have heq : (⟨h.s * (x : G) * h.s⁻¹, hsK x⟩ : h.K) = x⁻¹ := by
      apply Subtype.ext
      exact h.s_inverts_K (x : G) x.2
    simpa [heq] using hv
  have hsigmaMove : ¬ ∀ x : G, (hx : x ∈ h.K) →
      (hsx : h.s * x * h.s⁻¹ ∈ h.K) →
      sigma ⟨h.s * x * h.s⁻¹, hsx⟩ = sigma ⟨x, hx⟩ := by
    intro hfix
    apply hsigmaNot
    intro x
    have hv := hfix (x : G) x.2 (hsK x)
    have heq : (⟨h.s * (x : G) * h.s⁻¹, hsK x⟩ : h.K) = x⁻¹ := by
      apply Subtype.ext
      exact h.s_inverts_K (x : G) x.2
    simpa [heq] using hv
  have hrhoIrr : IsIrreducibleCharacter rhoH := by
    exact
      (remark_1_4 hKleH h.index_K_H hsH h.s_not_mem_K hrho.1).2
        hrhoMove
  have hsigmaIrr : IsIrreducibleCharacter sigmaH := by
    exact
      (remark_1_4 hKleH h.index_K_H hsH h.s_not_mem_K hsigma.1).2
        hsigmaMove
  have hformula (nu : ClassFunction h.K) (hnu : IsIrreducibleCharacter nu)
      (x : G) (hx : x ∈ h.K) :
      inducedFromSub hKleH nu ⟨x, hKleH hx⟩ =
        nu ⟨x, hx⟩ + nu ⟨h.s * x * h.s⁻¹, hsK ⟨x, hx⟩⟩ := by
    exact
      (remark_1_4 hKleH h.index_K_H hsH h.s_not_mem_K hnu).1
        x hx (hsK ⟨x, hx⟩)
  have htInv : h.t⁻¹ = h.t := by
    exact inv_eq_of_mul_eq_one_right (by
      simpa [pow_two] using h.t_involution.2)
  have hst : h.s * h.t * h.s⁻¹ = h.t := by
    rw [h.s_inverts_K h.t h.t_mem_K, htInv]
  have hrhoOne : rhoH 1 = 2 := by
    have hv := hformula rho hrho.1 1 h.K.one_mem
    have hKone : (⟨(1 : G), h.K.one_mem⟩ : h.K) = 1 := rfl
    have hKconjOne :
        (⟨h.s * (1 : G) * h.s⁻¹, hsK ⟨1, h.K.one_mem⟩⟩ : h.K) = 1 := by
      apply Subtype.ext
      simp
    have hv1 : rho ⟨(1 : G), h.K.one_mem⟩ = 1 :=
      (congrArg rho hKone).trans hrho.2
    have hv2 : rho ⟨h.s * (1 : G) * h.s⁻¹, hsK ⟨1, h.K.one_mem⟩⟩ = 1 :=
      (congrArg rho hKconjOne).trans hrho.2
    rw [hv1, hv2] at hv
    norm_num at hv
    have hHone : (⟨(1 : G), hKleH h.K.one_mem⟩ : h.H) = 1 := rfl
    rw [hHone] at hv
    simpa [rhoH] using hv
  have hsigmaOne : sigmaH 1 = 2 := by
    have hv := hformula sigma hsigma.1 1 h.K.one_mem
    have hKone : (⟨(1 : G), h.K.one_mem⟩ : h.K) = 1 := rfl
    have hKconjOne :
        (⟨h.s * (1 : G) * h.s⁻¹, hsK ⟨1, h.K.one_mem⟩⟩ : h.K) = 1 := by
      apply Subtype.ext
      simp
    have hv1 : sigma ⟨(1 : G), h.K.one_mem⟩ = 1 :=
      (congrArg sigma hKone).trans hsigma.2
    have hv2 : sigma ⟨h.s * (1 : G) * h.s⁻¹, hsK ⟨1, h.K.one_mem⟩⟩ = 1 :=
      (congrArg sigma hKconjOne).trans hsigma.2
    rw [hv1, hv2] at hv
    norm_num at hv
    have hHone : (⟨(1 : G), hKleH h.K.one_mem⟩ : h.H) = 1 := rfl
    rw [hHone] at hv
    simpa [sigmaH] using hv
  have hrhoT' : rhoH ⟨h.t, hKleH h.t_mem_K⟩ = 2 := by
    have hv := hformula rho hrho.1 h.t h.t_mem_K
    have hKt : (⟨h.t, h.t_mem_K⟩ : h.K) = ⟨h.t, h.t_mem_K⟩ := rfl
    have hKconjT :
        (⟨h.s * h.t * h.s⁻¹, hsK ⟨h.t, h.t_mem_K⟩⟩ : h.K) =
          ⟨h.t, h.t_mem_K⟩ := by
      apply Subtype.ext
      exact hst
    have hv1 : rho ⟨h.t, h.t_mem_K⟩ = 1 :=
      (congrArg rho hKt).trans hrhoT
    have hv2 : rho ⟨h.s * h.t * h.s⁻¹, hsK ⟨h.t, h.t_mem_K⟩⟩ = 1 :=
      (congrArg rho hKconjT).trans hrhoT
    rw [hv1, hv2] at hv
    norm_num at hv
    simpa [rhoH] using hv
  have hsigmaT' : sigmaH ⟨h.t, hKleH h.t_mem_K⟩ = -2 := by
    have hv := hformula sigma hsigma.1 h.t h.t_mem_K
    have hKt : (⟨h.t, h.t_mem_K⟩ : h.K) = ⟨h.t, h.t_mem_K⟩ := rfl
    have hKconjT :
        (⟨h.s * h.t * h.s⁻¹, hsK ⟨h.t, h.t_mem_K⟩⟩ : h.K) =
          ⟨h.t, h.t_mem_K⟩ := by
      apply Subtype.ext
      exact hst
    have hv1 : sigma ⟨h.t, h.t_mem_K⟩ = -1 :=
      (congrArg sigma hKt).trans hsigmaT
    have hv2 : sigma ⟨h.s * h.t * h.s⁻¹, hsK ⟨h.t, h.t_mem_K⟩⟩ = -1 :=
      (congrArg sigma hKconjT).trans hsigmaT
    rw [hv1, hv2] at hv
    norm_num at hv
    simpa [sigmaH] using hv
  have hne : rhoH ≠ sigmaH := by
    intro heq
    have hv := congrFun heq ⟨h.t, hKleH h.t_mem_K⟩
    rw [hrhoT', hsigmaT'] at hv
    norm_num at hv
  exact
    ⟨hrhoIrr, hsigmaIrr, hne, hrhoOne, hsigmaOne, hrhoT', hsigmaT'⟩

end

end CFSG.GorensteinWalter
