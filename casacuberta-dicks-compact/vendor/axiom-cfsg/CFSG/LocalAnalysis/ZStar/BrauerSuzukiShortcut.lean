/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ZStar/BrauerSuzukiShortcut.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization.commutator_subset_ker` → `commutator_le_ker` (Mathlib rename).
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

public import CFSG.Adapters.QiuzhenLegacy.BenderSuzuki.Background.Suzuki.VI.section_2_2.example_3
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.TerminalIndexTwo
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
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
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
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
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG

namespace ZStar.BrauerSuzukiShortcut

open ZStar.CentralizerInduction
open ZStar
open ZStar.TransferReduction
open BenderSuzuki.PFAppendixIII

universe u

variable {G : Type u} [Group G] [Fintype G]

private theorem orderOf_eq_two_of_ne_one_sq_eq_one_local
    {X : Type*} [Group X] [Finite X] {x : X}
    (hx1 : x ≠ 1) (hx2 : x * x = 1) : orderOf x = 2 := by
  have hdvd : orderOf x ∣ 2 := by
    apply orderOf_dvd_of_pow_eq_one
    simpa [pow_two] using hx2
  have hpos : 0 < orderOf x := (isOfFinOrder_of_finite x).orderOf_pos
  have hneOne : orderOf x ≠ 1 := by
    intro hone
    exact hx1 (orderOf_eq_one_iff.mp hone)
  have hle : orderOf x ≤ 2 := Nat.le_of_dvd (by decide) hdvd
  omega

private theorem not_isCyclic_sylow_two_of_commutator_eq_top
    {t : G} (ht1 : t ≠ 1) (ht2 : t * t = 1)
    (P : Sylow 2 G) (htP : t ∈ (P : Subgroup G))
    (hperfect : commutator G = ⊤) : ¬ IsCyclic P := by
  intro hPcyclic
  let _ : IsCyclic P := hPcyclic
  let : CommGroup P := IsMulCommutative.instCommGroup
  have htOrder : orderOf t = 2 :=
    orderOf_eq_two_of_ne_one_sq_eq_one_local ht1 ht2
  have htwoCard : 2 ∣ Nat.card G := by
    rw [← htOrder]
    exact orderOf_dvd_natCard t
  have hminFac : (Nat.card G).minFac = 2 :=
    (Nat.minFac_eq_two_iff (Nat.card G)).2 htwoCard
  have hnormalizer := IsCyclic.normalizer_le_centralizer hminFac hPcyclic
  let f : G →* P := MonoidHom.transferSylow P hnormalizer
  have hcomplement : f.ker.IsComplement' (P : Subgroup G) :=
    MonoidHom.ker_transferSylow_isComplement' P hnormalizer
  have hkerTop : f.ker = ⊤ := by
    apply top_unique
    rw [← hperfect]
    exact Group.Abelianization.commutator_le_ker (A := P) f
  have hdisjoint : Disjoint (P : Subgroup G) ⊤ := by
    have h := hcomplement.disjoint.symm
    rwa [hkerTop] at h
  have hPbot : (P : Subgroup G) = ⊥ := disjoint_top.mp hdisjoint
  apply ht1
  have : t ∈ (⊥ : Subgroup G) := by
    rw [← hPbot]
    exact htP
  simpa using this

private theorem sylow_two_cyclic_or_quaternion_of_uniqueInvolution
    {t : G} (ht1 : t ≠ 1) (ht2 : t * t = 1)
    (P : Sylow 2 G) (htP : t ∈ (P : Subgroup G))
    (hunique : UniqueInvolutionIn (P : Subgroup G) t) :
    IsCyclic P ∨
      ∃ n : ℕ, 3 ≤ n ∧
        Nonempty (P ≃* QuaternionGroup (2 ^ (n - 2))) := by
  classical
  let z : P := ⟨t, htP⟩
  have hzorder : orderOf z = 2 := by
    rw [Subgroup.orderOf_mk]
    exact orderOf_eq_two_of_ne_one_sq_eq_one_local ht1 ht2
  have huniqueP : ∀ x : P, IsInvolution x → x = z := by
    intro x hx
    apply Subtype.ext
    apply hunique (x : G) x.property
    · intro hx1
      exact hx.ne_one (Subtype.ext hx1)
    · simpa [pow_two] using congrArg Subtype.val hx.sq_eq_one
  let U : Subgroup P := Subgroup.zpowers z
  have hUcard : Nat.card U = 2 := by
    change Nat.card (Subgroup.zpowers z) = 2
    rw [Nat.card_zpowers, hzorder]
  have huniqueU : ∀ V : Subgroup P, Nat.card V = 2 → V = U := by
    intro V hVcard
    have htwoV : 2 ∣ Nat.card V := by
      rw [hVcard]
    obtain ⟨v, hvorder⟩ :=
      exists_prime_orderOf_dvd_card' (G := V) 2 htwoV
    have hvorderP : orderOf (v : P) = 2 := by
      rw [Subgroup.orderOf_coe]
      exact hvorder
    have hvI : IsInvolution (v : P) := by
      have hv := orderOf_eq_prime_iff.mp hvorderP
      exact ⟨hv.2, by simpa [pow_two] using hv.1⟩
    have hzv : z = (v : P) := (huniqueP (v : P) hvI).symm
    have hzp_le : Subgroup.zpowers (v : P) ≤ V :=
      Subgroup.zpowers_le.mpr v.property
    rw [← hzv] at hzp_le
    exact
      (Subgroup.eq_of_le_of_card_ge hzp_le
        (by rw [hUcard, hVcard])).symm
  have hclass :=
    BenderSuzuki.External.huppert_III_8_2_pgroup_unique_order_prime_subgroup
      (G := P) (p := 2) Nat.prime_two P.isPGroup
      ⟨U, hUcard, huniqueU⟩
  exact hclass.2 rfl

private theorem zStarConclusion_of_noncyclic_uniqueInvolution
    {t : G} (ht1 : t ≠ 1) (ht2 : t * t = 1)
    (P : Sylow 2 G) (htP : t ∈ (P : Subgroup G))
    (hunique : UniqueInvolutionIn (P : Subgroup G) t)
    (hPnoncyclic : ¬ IsCyclic P) :
    ZStarConclusion G t := by
  classical
  rcases
      sylow_two_cyclic_or_quaternion_of_uniqueInvolution
        ht1 ht2 P htP hunique with
    hPcyclic | ⟨n, hn, hquat⟩
  · exact (hPnoncyclic hPcyclic).elim
  have htorder : orderOf t = 2 :=
    orderOf_eq_two_of_ne_one_sq_eq_one_local ht1 ht2
  have htcenter :
      QuotientGroup.mk' (pPrimeCore 2 G) t ∈
        Subgroup.center (G ⧸ pPrimeCore 2 G) :=
    CFSG.BenderSuzuki.Background.Suzuki.VI.suzuki_chapter6_section2_2_example3_involution_mem_center
        P hn hquat t htorder
  refine ⟨pPrimeCore 2 G, inferInstance, ?_, ?_⟩
  · exact (pPrimeCore_coprime_card (G := G) (p := 2)).odd_of_left
  · intro g
    apply (QuotientGroup.eq_one_iff
      (N := pPrimeCore 2 G) (g * t * g⁻¹ * t⁻¹)).mp
    have hcomm :=
      Subgroup.mem_center_iff.mp htcenter
        (QuotientGroup.mk' (pPrimeCore 2 G) g)
    calc
      QuotientGroup.mk' (pPrimeCore 2 G) g *
              QuotientGroup.mk' (pPrimeCore 2 G) t *
              (QuotientGroup.mk' (pPrimeCore 2 G) g)⁻¹ *
              (QuotientGroup.mk' (pPrimeCore 2 G) t)⁻¹ =
          QuotientGroup.mk' (pPrimeCore 2 G) t *
              QuotientGroup.mk' (pPrimeCore 2 G) g *
              (QuotientGroup.mk' (pPrimeCore 2 G) g)⁻¹ *
              (QuotientGroup.mk' (pPrimeCore 2 G) t)⁻¹ := by
            rw [hcomm]
      _ = 1 := by simp

theorem zStarConclusion_of_perfect_uniqueInvolution_brauerSuzuki
    {t : G} (ht1 : t ≠ 1) (ht2 : t * t = 1)
    (P : Sylow 2 G) (htP : t ∈ (P : Subgroup G))
    (hunique : UniqueInvolutionIn (P : Subgroup G) t)
    (hperfect : commutator G = ⊤) :
    ZStarConclusion G t := by
  apply zStarConclusion_of_noncyclic_uniqueInvolution
    ht1 ht2 P htP hunique
  exact not_isCyclic_sylow_two_of_commutator_eq_top
    ht1 ht2 P htP hperfect

end ZStar.BrauerSuzukiShortcut

end CFSG
