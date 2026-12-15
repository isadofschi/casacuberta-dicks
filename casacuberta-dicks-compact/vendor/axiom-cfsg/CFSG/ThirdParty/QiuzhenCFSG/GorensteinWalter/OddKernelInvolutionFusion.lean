/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/OddKernelInvolutionFusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ComplementConjugacy
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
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
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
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
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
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
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Lifting involution fusion across odd kernels

Conjugacy of quotient involutions lifts across a finite odd normal kernel by
Schur--Zassenhaus conjugacy of the corresponding order-two complements.
-/

namespace CFSG.GorensteinWalter

/-- If two involutions are conjugate modulo an odd normal subgroup, then
they are conjugate in the ambient group. -/
public theorem involutions_conjugate_of_quotient_conjugate_odd_kernel
    {H : Type*} [Group H] [Finite H]
    (N : Subgroup H) [N.Normal] (hNodd : Odd (Nat.card N))
    {x y : H} (hx : IsInvolution x) (hy : IsInvolution y)
    (hconj : ∃ gq : H ⧸ N,
      gq * QuotientGroup.mk' N x * gq⁻¹ = QuotientGroup.mk' N y) :
    ∃ g : H, g * x * g⁻¹ = y := by
  classical
  obtain ⟨gq, hgq⟩ := hconj
  obtain ⟨g, hg⟩ := QuotientGroup.mk'_surjective N gq
  let z : H := g * x * g⁻¹
  have hz : IsInvolution z := by
    constructor
    · intro hzone
      apply hx.1
      have h := congrArg (fun w : H => g⁻¹ * w * g) hzone
      simpa [z, mul_assoc] using h
    · calc
        z ^ 2 = g * (x ^ 2) * g⁻¹ := by
          simp [z, pow_two, mul_assoc]
        _ = 1 := by rw [hx.2]; simp
  have hqzy : QuotientGroup.mk' N z = QuotientGroup.mk' N y := by
    dsimp [z]
    change (QuotientGroup.mk' N g) * (QuotientGroup.mk' N x) *
      (QuotientGroup.mk' N g)⁻¹ = QuotientGroup.mk' N y
    rw [hg]
    exact hgq
  have heq : ∃ a : H, a * z * a⁻¹ = y := by
    let X : Subgroup H := Subgroup.zpowers z
    let Y : Subgroup H := Subgroup.zpowers y
    let S : Subgroup H := N ⊔ X
    let q : H →* H ⧸ N := QuotientGroup.mk' N
    have hzOrder : orderOf z = 2 := orderOf_eq_prime hz.2 hz.1
    have hyOrder : orderOf y = 2 := orderOf_eq_prime hy.2 hy.1
    have hXcard : Nat.card X = 2 := by
      simp [X, Nat.card_zpowers, hzOrder]
    have hYcard : Nat.card Y = 2 := by
      simp [Y, Nat.card_zpowers, hyOrder]
    have hyzN : y * z⁻¹ ∈ N := by
      rw [← QuotientGroup.eq_one_iff (N := N)]
      change q (y * z⁻¹) = 1
      simp [q, map_mul, map_inv, hqzy]
    have hzyN : z * y⁻¹ ∈ N := by
      rw [← QuotientGroup.eq_one_iff (N := N)]
      change q (z * y⁻¹) = 1
      simp [q, map_mul, map_inv, hqzy]
    have hyS : y ∈ S := by
      change y ∈ N ⊔ X
      have h1 : y * z⁻¹ ∈ N ⊔ X :=
        (show N ≤ N ⊔ X from le_sup_left) hyzN
      have h2 : z ∈ N ⊔ X :=
        (show X ≤ N ⊔ X from le_sup_right) (Subgroup.mem_zpowers z)
      have hmul := (N ⊔ X).mul_mem h1 h2
      simpa [mul_assoc] using hmul
    have hzNY : z ∈ N ⊔ Y := by
      have h1 : z * y⁻¹ ∈ N ⊔ Y :=
        (show N ≤ N ⊔ Y from le_sup_left) hzyN
      have h2 : y ∈ N ⊔ Y :=
        (show Y ≤ N ⊔ Y from le_sup_right) (Subgroup.mem_zpowers y)
      have hmul := (N ⊔ Y).mul_mem h1 h2
      simpa [mul_assoc] using hmul
    have hYleS : Y ≤ S := Subgroup.zpowers_le.mpr hyS
    have hXleNY : X ≤ N ⊔ Y := Subgroup.zpowers_le.mpr hzNY
    have hsup : N ⊔ Y = S := by
      apply le_antisymm
      · exact sup_le le_sup_left hYleS
      · change N ⊔ X ≤ N ⊔ Y
        exact sup_le le_sup_left hXleNY
    have hNXcop : Nat.Coprime (Nat.card N) (Nat.card X) := by
      rw [hXcard]
      exact (Nat.coprime_two_left.mpr hNodd).symm
    have hNYcop : Nat.Coprime (Nat.card N) (Nat.card Y) := by
      rw [hYcard]
      exact (Nat.coprime_two_left.mpr hNodd).symm
    have hNXdisj : Disjoint N X :=
      Subgroup.disjoint_of_coprime_natCard hNXcop
    have hNYdisj : Disjoint N Y :=
      Subgroup.disjoint_of_coprime_natCard hNYcop
    have hcompX :
        (N.subgroupOf S).IsComplement' (X.subgroupOf S) := by
      simpa [S] using
        (isComplement'_subgroupOf_sup_of_disjoint N X hNXdisj)
    have hcompY :
        (N.subgroupOf S).IsComplement' (Y.subgroupOf S) := by
      have h0 := isComplement'_subgroupOf_sup_of_disjoint N Y hNYdisj
      rw [hsup] at h0
      exact h0
    have hNnormalS : (N.subgroupOf S).Normal :=
      (inferInstance : N.Normal).subgroupOf S
    have hNcardS : Nat.card (N.subgroupOf S) = Nat.card N :=
      Nat.card_congr
        (Subgroup.subgroupOfEquivOfLe (show N ≤ S from le_sup_left))
    have hNoddS : Odd (Nat.card (N.subgroupOf S)) := by
      rw [hNcardS]
      exact hNodd
    have hXcardS : Nat.card (X.subgroupOf S) = 2 := by
      calc
        Nat.card (X.subgroupOf S) = Nat.card X :=
          Nat.card_congr
            (Subgroup.subgroupOfEquivOfLe (show X ≤ S from le_sup_right))
        _ = 2 := hXcard
    have hNindexS : (N.subgroupOf S).index = 2 := by
      rw [hcompX.symm.index_eq_card, hXcardS]
    have hcopS : Nat.Coprime (Nat.card (N.subgroupOf S))
        (N.subgroupOf S).index := by
      rw [hNindexS]
      exact (Nat.coprime_two_left.mpr hNoddS).symm
    obtain ⟨a, ha⟩ :=
      SchurZassenhaus.complements_conjugate_of_coprime
        (N.subgroupOf S) (X.subgroupOf S) (Y.subgroupOf S)
        hNnormalS hcompX hcompY hcopS
    let yS : S := ⟨y, hyS⟩
    have hyY : yS ∈ Y.subgroupOf S := Subgroup.mem_zpowers y
    rw [ha] at hyY
    obtain ⟨b, hbX, hab⟩ := Subgroup.mem_map.mp hyY
    have hb_ne : b ≠ 1 := by
      intro hb
      subst b
      simp at hab
      exact hy.1 (congrArg Subtype.val hab.symm)
    let bX : X.subgroupOf S := ⟨b, hbX⟩
    let zS : S := ⟨z,
      (show X ≤ S from le_sup_right) (Subgroup.mem_zpowers z)⟩
    let zX : X.subgroupOf S := ⟨zS, Subgroup.mem_zpowers z⟩
    have hbX_ne : bX ≠ 1 := by
      intro hb
      exact hb_ne (congrArg Subtype.val hb)
    have hzX_ne : zX ≠ 1 := by
      intro hzone
      exact hz.1 (congrArg Subtype.val (congrArg Subtype.val hzone))
    obtain ⟨w, _hwne, hwuniq⟩ :=
      (Nat.card_eq_two_iff' (1 : X.subgroupOf S)).mp hXcardS
    have hbz : bX = zX :=
      (hwuniq bX hbX_ne).trans (hwuniq zX hzX_ne).symm
    have hbzS : b = zS := congrArg Subtype.val hbz
    have hconjS : (MulAut.conj a) zS = yS := by
      simpa [hbzS] using hab
    exact ⟨(a : H), congrArg Subtype.val hconjS⟩
  obtain ⟨a, ha⟩ := heq
  refine ⟨a * g, ?_⟩
  calc
    (a * g) * x * (a * g)⁻¹ = a * z * a⁻¹ := by
      simp [z, mul_assoc]
    _ = y := ha

end CFSG.GorensteinWalter
