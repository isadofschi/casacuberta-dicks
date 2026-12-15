/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/Glauberman/TheoremB.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Cardinalities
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.InvolvedQuotient
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.TheoremA
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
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
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Glauberman's Theorem B

The strong-induction proof of condition `(C_p)` from non-involvement of `Qd(p)`.
The trivial-`p`-core branch uses Theorem 5.1; the nontrivial-`p`-core branch uses
Theorem 5.2, Theorem A, and Lemma 6.3 on smaller subquotients.
-/

open scoped Pointwise commutatorElement

namespace CFSG.Glauberman

universe u

/-- Glauberman's Theorem B ([6], §2, p. 1105): if `p` is odd and `Qd(p)` is not
involved in the finite group `G`, then the ZJ characteristic functor satisfies
condition `(C_p)` on every Sylow `p`-subgroup of `G`. -/
public theorem theoremB {p : ℕ} [Fact p.Prime] (hpodd : p ≠ 2)
    {G : Type u} [Group G] [Finite G] (S : Sylow p G) :
    ¬ Involved (Qd p) G →
      ∀ W : Set G, W.Nonempty → W ⊆ (S : Subgroup G) →
        ∀ g : G, conjSubset g W ⊆ (S : Subgroup G) →
          ∃ c n : G,
            c ∈ Subgroup.centralizer W ∧
              n ∈ Subgroup.normalizer ((ZJ (G := G) S.toSubgroup : Subgroup G) : Set G) ∧
                g = c * n := by
  classical
  intro hInvG
  change Cp (zjCharacteristicFunctor p) S
  let P : ℕ → Prop := fun n =>
    ∀ (G : Type u) [Group G] [Finite G], Nat.card G = n →
      ¬ Involved (Qd p) G → SatisfiesCp (zjCharacteristicFunctor p) G
  have hP : ∀ n, P n := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
        dsimp only [P]
        intro G _ _ hGcard hInv
        by_cases hpdiv : p ∣ Nat.card G
        · by_cases hcore : pCore p G = ⊥
          · intro S
            apply theorem5_1 S
            left
            intro S₂ H hZleH hHleS₂
            let N : Subgroup G := Subgroup.normalizer (H : Set G)
            have hS₂ne : (S₂ : Subgroup G) ≠ ⊥ :=
              Sylow.ne_bot_of_dvd_card S₂ hpdiv
            have hZne : Zsub (S₂ : Subgroup G) ≠ ⊥ := by
              change centerIn (G := G) (S₂ : Subgroup G) ≠ ⊥
              have : Nontrivial ↥(S₂ : Subgroup G) :=
                (Subgroup.nontrivial_iff_ne_bot (S₂ : Subgroup G)).2 hS₂ne
              have hcenter_ne_bot : Subgroup.center ↥(S₂ : Subgroup G) ≠ ⊥ :=
                ne_of_gt (IsPGroup.bot_lt_center (p := p)
                  (G := ↥(S₂ : Subgroup G)) S₂.isPGroup)
              intro hcenterIn_bot
              apply hcenter_ne_bot
              ext z
              constructor
              · intro hz
                have hzCenterIn : ((z : ↥(S₂ : Subgroup G)) : G) ∈
                    centerIn (G := G) (S₂ : Subgroup G) := by
                  refine ⟨z.property, ?_⟩
                  intro y hy
                  have hcomm := Subgroup.mem_center_iff.mp hz ⟨y, hy⟩
                  exact congrArg Subtype.val hcomm
                have hzBot : ((z : ↥(S₂ : Subgroup G)) : G) ∈
                    (⊥ : Subgroup G) := by
                  simpa [hcenterIn_bot] using hzCenterIn
                have hz_one : ((z : ↥(S₂ : Subgroup G)) : G) = 1 := by
                  simpa using hzBot
                exact Subtype.ext hz_one
              · intro hz
                rw [Subgroup.mem_bot] at hz
                simp [hz]
            have hHne : H ≠ ⊥ := by
              intro hHbot
              apply hZne
              apply le_bot_iff.mp
              simpa [hHbot] using hZleH
            have hNne : N ≠ ⊤ := by
              intro hNtop
              have hHnormal : H.Normal :=
                Subgroup.normalizer_eq_top_iff.mp (by simpa [N] using hNtop)
              have hHp : IsPGroup p H := IsPGroup.to_le S₂.isPGroup hHleS₂
              have hHcore : H ≤ pCore p G :=
                le_pCore_of_normal_isPGroup hHnormal hHp
              apply hHne
              apply le_bot_iff.mp
              simpa [hcore] using hHcore
            have hNcard : Nat.card ↥N < Nat.card G := by
              have hNlt : N < (⊤ : Subgroup G) := lt_top_iff_ne_top.mpr hNne
              simpa using natCard_lt_of_subgroup_lt hNlt
            have hNcard_n : Nat.card ↥N < n := by
              simpa [← hGcard] using hNcard
            have hInvN : ¬ Involved (Qd p) ↥N := by
              intro h
              exact hInv (involved_of_involved_subgroup h)
            exact ih (Nat.card ↥N) hNcard_n (↥N) rfl hInvN
          · apply theorem5_2 (zjCharacteristicFunctor p)
            · intro H N _ hcentral S₀
              have hstable : pStable p (H ⧸ N) :=
                (lemma6_3 (p := p) hpodd (G := G)).mp hInv H N
              change (ZJ (G := H ⧸ N) (S₀ : Subgroup (H ⧸ N))).Normal
              let : (ZJ (G := H ⧸ N) (S₀ : Subgroup (H ⧸ N))).Characteristic :=
                TheoremA.theoremA hpodd S₀ hstable hcentral
              infer_instance
            · intro H N _ hcard
              have hcard_n : Nat.card (H ⧸ N) < n := by
                simpa [← hGcard] using hcard
              have hInvHN : ¬ Involved (Qd p) (H ⧸ N) := by
                intro h
                exact hInv (involved_of_involved_subgroup
                  (involved_of_involved_quotient N h))
              exact ih (Nat.card (H ⧸ N)) hcard_n (H ⧸ N) rfl hInvHN
            · exact hcore
        · intro S
          have hScard : Nat.card (S : Subgroup G) = 1 := by
            rw [Sylow.card_eq_multiplicity S,
              Nat.factorization_eq_zero_of_not_dvd hpdiv, pow_zero]
          have hSbot : (S : Subgroup G) = ⊥ :=
            Subgroup.card_eq_one.mp hScard
          intro W hWne hWle g hWg
          refine ⟨g, 1, ?_, by simp, by simp⟩
          rw [Subgroup.mem_centralizer_iff]
          intro w hw
          have hwS := hWle hw
          rw [hSbot] at hwS
          have hw1 : w = 1 := by simpa using hwS
          simp [hw1]
  exact hP (Nat.card G) G rfl hInvG S

#print axioms theoremB

end CFSG.Glauberman
