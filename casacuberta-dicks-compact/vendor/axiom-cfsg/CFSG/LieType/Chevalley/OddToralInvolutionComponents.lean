/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/OddToralInvolutionComponents.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignCharacterMasks
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SignStabilizerQuotients
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBFixedCentralQuotientComponents
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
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
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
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
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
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
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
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
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
open CFSG.ComponentClassification.CatalogueBFixedCentralQuotient
open scoped commutatorElement

variable {τ : Tag} {K : Type} [Field K]

theorem rootSpan_rootCharKernel_le_toralCentralizer
    (a : Fin τ.rank → Kˣ) :
    rootSpan τ K (rootCharKernel a) ≤ toralCentralizer τ K a :=
  le_trans (le_sup_right : rootSpan τ K (rootCharKernel a) ≤
    torusGroup τ K ⊔ rootSpan τ K (rootCharKernel a)) (toralRootGroup_le a)

theorem canonicalRep_mem_normalizer_rootSpan_rootCharKernel
    {a : Fin τ.rank → Kˣ}
    {w : WeylGroup τ} (hw : w ∈ rootCharStabilizer a) :
    canonicalRep (coxeterSystem τ) K w ∈
      Subgroup.normalizer (rootSpan τ K (rootCharKernel a) : Set (ModGL τ K)) := by
  have hS := (canonical_weyl_root_transport τ K).1 w (rootCharKernel a) fun α hα => hα.1
  rw [image_rootCharKernel hw] at hS
  rw [Subgroup.mem_normalizer_iff_conj_image_eq]
  have h := congrArg SetLike.coe hS
  rw [Subgroup.coe_map] at h
  exact h

theorem toralCentralizer_le_normalizer_rootSpan
    (a : Fin τ.rank → Kˣ) :
    toralCentralizer τ K a ≤
      Subgroup.normalizer (rootSpan τ K (rootCharKernel a) : Set (ModGL τ K)) := by
  rw [(Chevalley_toral_centralizer_Bruhat_factors τ K a).2.2.2]
  refine sup_le (sup_le (torusGroup_le_normalizer_rootSpan fun _ hα => hα.1)
    Subgroup.le_normalizer) ((Subgroup.closure_le _).2 ?_)
  rintro _ ⟨w, hw, rfl⟩
  exact canonicalRep_mem_normalizer_rootSpan_rootCharKernel hw

instance rootSpan_rootCharKernel_normal
    (a : Fin τ.rank → Kˣ) :
    ((rootSpan τ K (rootCharKernel a)).subgroupOf (toralCentralizer τ K a)).Normal :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer
    (rootSpan_rootCharKernel_le_toralCentralizer a)).2 (toralCentralizer_le_normalizer_rootSpan a)

open _root_.Classical in
@[expose] def signTupleBits (a : Fin τ.rank → Kˣ) : Fin τ.rank → Bool :=
  fun i => decide (a i = -1)

variable (K) in
abbrev intUnitsMap : ℤˣ →* Kˣ :=
  Units.map (Int.castRingHom K).toMonoidHom

theorem intUnitsMap_injective (hK : ringChar K ≠ 2) : Function.Injective (intUnitsMap K) := by
  refine (injective_iff_map_eq_one _).2 fun u hu => ?_
  rcases Int.units_eq_one_or u with rfl | rfl
  · rfl
  · exfalso
    refine Ring.neg_one_ne_one_of_char_ne_two hK ?_
    simpa using congrArg (fun x : Kˣ => (x : K)) hu

open _root_.Classical in
theorem rootChar_eq_intUnitsMap (hK : ringChar K ≠ 2) {a : Fin τ.rank → Kˣ}
    (ha : ∀ i, a i = 1 ∨ a i = -1) (v : Fin τ.rank → ℤ) :
    rootChar a v = intUnitsMap K (maskChar (signTupleBits a) (Multiplicative.ofAdd v)) := by
  let ψ : Multiplicative (Fin τ.rank → ℤ) →* Kˣ :=
    { toFun := fun v => rootChar a (Multiplicative.toAdd v)
      map_one' := rootChar_zero a
      map_mul' := fun u v => rootChar_add a _ _ }
  have h1 : (1 : Kˣ) ≠ -1 := fun h =>
    Ring.neg_one_ne_one_of_char_ne_two hK (congrArg Units.val h).symm
  have h : ψ = (intUnitsMap K).comp (maskChar (signTupleBits a)) := by
    refine lattice_hom_ext fun j => ?_
    have hj : rootChar a (Pi.single j 1) = a j := by
      simpa using rootChar_nsmul_single a j 1
    have hp : maskPairing (signTupleBits a) (Pi.single j 1) =
        if signTupleBits a j then 1 else 0 := by
      simpa using maskPairing_zsmul_single (signTupleBits a) 1 j
    change rootChar a (Pi.single j 1) =
      intUnitsMap K ((-1) ^ maskPairing (signTupleBits a) (Pi.single j 1))
    rw [hj, hp]
    rcases ha j with e | e
    · rw [e, signTupleBits, e, decide_eq_false h1]
      simp
    · rw [e, signTupleBits, e, decide_eq_true rfl]
      ext
      simp
  exact DFunLike.congr_fun h (Multiplicative.ofAdd v)

theorem rootCharKernel_eq_kernelRoots
    (hK : ringChar K ≠ 2) {a : Fin τ.rank → Kˣ}
    (ha : ∀ i, a i = 1 ∨ a i = -1) :
    rootCharKernel a = kernelRoots (maskChar (signTupleBits a)) := by
  ext α
  refine and_congr_right fun _ => ?_
  rw [rootChar_eq_intUnitsMap hK ha, map_eq_one_iff _ (intUnitsMap_injective hK)]

theorem mem_rootCharStabilizer_iff
    (hK : ringChar K ≠ 2) {a : Fin τ.rank → Kˣ}
    (ha : ∀ i, a i = 1 ∨ a i = -1) {w : WeylGroup τ} :
    w ∈ rootCharStabilizer a ↔ w ∈ charStabilizer (maskChar (signTupleBits a)) := by
  rw [mem_charStabilizer]
  refine forall_congr' fun v => ?_
  rw [rootChar_eq_intUnitsMap hK ha, rootChar_eq_intUnitsMap hK ha]
  exact (intUnitsMap_injective hK).eq_iff

theorem kernelReflectionGroup_eq_kernelWeylGroup
    (hK : ringChar K ≠ 2) {a : Fin τ.rank → Kˣ}
    (ha : ∀ i, a i = 1 ∨ a i = -1) :
    kernelReflectionGroup a = kernelWeylGroup (maskChar (signTupleBits a)) := by
  rw [kernelReflectionGroup, kernelWeylGroup, rootCharKernel_eq_kernelRoots hK ha]

theorem orderOf_dvd_two_of_charQuotient
    (χ : Multiplicative (Fin τ.rank → ℤ) →* ℤˣ)
    (q : CharQuotient χ) : orderOf q ∣ 2 := by
  obtain ⟨-, -, h1, h2, h3⟩ := sign_character_Weyl_stabilizer_quotients τ χ
  by_cases hE7 : τ = .E7
  · exact (orderOf_dvd_natCard q).trans (h2 hE7)
  by_cases hD4 : τ = .D4
  · have := (h3 hD4).2
    exact (Monoid.order_dvd_exponent q).trans (CFSG.IsElementaryAbelian.exponent_dvd_p 2 _)
  have heq := h1 (by cases τ <;> simp_all)
  obtain ⟨⟨w, hw⟩, rfl⟩ := QuotientGroup.mk_surjective q
  have hq : (QuotientGroup.mk ⟨w, hw⟩ : CharQuotient χ) = 1 := by
    rw [QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf, ← heq]
    exact hw
  rw [hq, orderOf_one]
  exact one_dvd 2

theorem weylQuotient_mul_comm
    (hK : ringChar K ≠ 2) {a : Fin τ.rank → Kˣ}
    (ha : ∀ i, a i = 1 ∨ a i = -1)
    (q q' : rootCharStabilizerSubgroup a ⧸
      (kernelReflectionGroup a).subgroupOf (rootCharStabilizerSubgroup a)) :
    q * q' = q' * q := by
  obtain ⟨⟨w, hw⟩, rfl⟩ := QuotientGroup.mk_surjective q
  obtain ⟨⟨w', hw'⟩, rfl⟩ := QuotientGroup.mk_surjective q'
  have hc := Commute.of_orderOf_dvd_two (orderOf_dvd_two_of_charQuotient _)
    (QuotientGroup.mk ⟨w, (mem_rootCharStabilizer_iff hK ha).1 hw⟩ :
      CharQuotient (maskChar (signTupleBits a)))
    (QuotientGroup.mk ⟨w', (mem_rootCharStabilizer_iff hK ha).1 hw'⟩)
  rw [Commute, SemiconjBy, ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, QuotientGroup.eq,
    Subgroup.mem_subgroupOf] at hc
  rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, QuotientGroup.eq, Subgroup.mem_subgroupOf,
    kernelReflectionGroup_eq_kernelWeylGroup hK ha]
  exact hc

theorem toralQuotient_mul_comm
    (hK : ringChar K ≠ 2) {a : Fin τ.rank → Kˣ}
    (ha : ∀ i, a i = 1 ∨ a i = -1)
    (x y : toralCentralizer τ K a ⧸ (toralRootGroup τ K a).subgroupOf (toralCentralizer τ K a)) :
    x * y = y * x := by
  obtain ⟨-, -, -, -, φ, hφ, -⟩ := Chevalley_toral_centralizer_root_generated_quotient τ K a
  obtain ⟨q, rfl⟩ := hφ x
  obtain ⟨q', rfl⟩ := hφ y
  rw [← map_mul, ← map_mul, weylQuotient_mul_comm hK ha]

theorem Subgroup.derivedSeries_two_toralCentralizer_quotient
    (hK : ringChar K ≠ 2)
    {a : Fin τ.rank → Kˣ} (ha : ∀ i, a i = 1 ∨ a i = -1) :
    Subgroup.derivedSeries (toralCentralizer τ K a ⧸
      (rootSpan τ K (rootCharKernel a)).subgroupOf (toralCentralizer τ K a)) 2 = ⊥ := by
  set X := toralCentralizer τ K a
  set N := (rootSpan τ K (rootCharKernel a)).subgroupOf X
  set π := QuotientGroup.mk' N
  have h1 : ⁅(⊤ : Subgroup X), ⊤⁆ ≤ (toralRootGroup τ K a).subgroupOf X := by
    refine Subgroup.commutator_le.2 fun g _ h _ => ?_
    rw [← QuotientGroup.eq_one_iff]
    change QuotientGroup.mk' _ ⁅g, h⁆ = 1
    rw [map_commutatorElement, commutatorElement_eq_one_iff_mul_comm]
    exact toralQuotient_mul_comm hK ha _ _
  have h2 : (toralRootGroup τ K a).subgroupOf X = (torusGroup τ K).subgroupOf X ⊔ N :=
    Subgroup.subgroupOf_sup (torusGroup_le_toralCentralizer a)
      (rootSpan_rootCharKernel_le_toralCentralizer a)
  have hN : N.map π = ⊥ := by
    rw [Subgroup.map_eq_bot_iff, QuotientGroup.ker_mk']
  have h3 : ⁅(torusGroup τ K).subgroupOf X, (torusGroup τ K).subgroupOf X⁆ = ⊥ := by
    rw [Subgroup.commutator_eq_bot_iff_le_centralizer]
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact Subtype.ext ((triangular_borel_structure.{0, 0} τ K).1 _
      (Subgroup.mem_subgroupOf.1 hy) _ (Subgroup.mem_subgroupOf.1 hx))
  have hD1 : Subgroup.derivedSeries (X ⧸ N) 1 ≤ ((torusGroup τ K).subgroupOf X).map π := by
    rw [Subgroup.derivedSeries_succ, Subgroup.derivedSeries_zero,
      ← Subgroup.map_top_of_surjective π (QuotientGroup.mk'_surjective N),
      ← Subgroup.map_commutator]
    refine (Subgroup.map_mono h1).trans ?_
    rw [h2, Subgroup.map_sup, hN, sup_bot_eq]
  rw [Subgroup.derivedSeries_succ, eq_bot_iff]
  refine (Subgroup.commutator_mono hD1 hD1).trans ?_
  rw [← Subgroup.map_commutator, h3, Subgroup.map_bot]

theorem odd_toral_involution_centralizer_p_component_root_reduction
    (τ : Tag) (K : Type)
    [Field K] [Finite K] (hK : ringChar K ≠ 2) (a : Fin τ.rank → Kˣ)
    (ha : ∀ i, a i = 1 ∨ a i = -1) :
    rootSpan τ K (rootCharKernel a) ≤ toralCentralizer τ K a ∧
    ((rootSpan τ K (rootCharKernel a)).subgroupOf (toralCentralizer τ K a)).Normal ∧
    Group.IsSolvable (toralCentralizer τ K a ⧸
      (rootSpan τ K (rootCharKernel a)).subgroupOf (toralCentralizer τ K a)) ∧
    Subgroup.derivedSeries (toralCentralizer τ K a ⧸
      (rootSpan τ K (rootCharKernel a)).subgroupOf (toralCentralizer τ K a)) 2 = ⊥ ∧
    ∀ p : ℕ, p.Prime → ∀ L : Subgroup (toralCentralizer τ K a),
      (CFSG.IsPComponent p L ↔
        L ≤ (rootSpan τ K (rootCharKernel a)).subgroupOf (toralCentralizer τ K a) ∧
          CFSG.IsPComponent p
            (L.subgroupOf ((rootSpan τ K (rootCharKernel a)).subgroupOf
              (toralCentralizer τ K a)))) := by
  have hD := Subgroup.derivedSeries_two_toralCentralizer_quotient hK ha
  have hsolv : Group.IsSolvable (toralCentralizer τ K a ⧸
      (rootSpan τ K (rootCharKernel a)).subgroupOf (toralCentralizer τ K a)) := ⟨⟨2, hD⟩⟩
  have : Finite (ModGL τ K) := finite_modGL
  refine ⟨rootSpan_rootCharKernel_le_toralCentralizer a, inferInstance, hsolv, hD,
    fun p hp L => ?_⟩
  exact p_components_solvable_quotient_invariance p hp _ L

end CFSG.LieType.Chevalley
