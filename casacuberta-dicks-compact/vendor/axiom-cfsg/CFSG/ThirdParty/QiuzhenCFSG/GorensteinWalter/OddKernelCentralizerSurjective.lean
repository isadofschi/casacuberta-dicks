/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/OddKernelCentralizerSurjective.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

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
# Centralizers lift across odd normal kernels

The correction conjugator in the Schur--Zassenhaus lifting argument can be
chosen in the odd kernel.  Consequently a quotient element centralizing an
involution has a representative centralizing the involution itself.
-/

namespace CFSG.GorensteinWalter

/-- The quotient map from the centralizer of an involution is surjective
onto the centralizer of its image modulo an odd normal subgroup. -/
public theorem exists_centralizer_lift_of_odd_kernel
    {H : Type*} [Group H] [Finite H]
    (O : Subgroup H) [O.Normal] (hOodd : Odd (Nat.card O))
    {t : H} (ht : IsInvolution t)
    (y : H ⧸ O)
    (hy : y ∈ Subgroup.centralizer
      ({QuotientGroup.mk' O t} : Set (H ⧸ O))) :
    ∃ x : H, x ∈ Subgroup.centralizer ({t} : Set H) ∧
      QuotientGroup.mk' O x = y := by
  classical
  obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective O y
  let z : H := g * t * g⁻¹
  have hz : IsInvolution z := by
    constructor
    · intro hzone
      apply ht.1
      have h := congrArg (fun w : H => g⁻¹ * w * g) hzone
      simpa [z, mul_assoc] using h
    · calc
        z ^ 2 = g * (t ^ 2) * g⁻¹ := by simp [z, pow_two, mul_assoc]
        _ = 1 := by rw [ht.2]; simp
  have hqzt : QuotientGroup.mk' O z = QuotientGroup.mk' O t := by
    dsimp [z]
    have hc := Subgroup.mem_centralizer_iff.mp hy
      (QuotientGroup.mk' O t) (by simp)
    change QuotientGroup.mk' O g * QuotientGroup.mk' O t *
      (QuotientGroup.mk' O g)⁻¹ = QuotientGroup.mk' O t
    calc
      QuotientGroup.mk' O g * QuotientGroup.mk' O t *
          (QuotientGroup.mk' O g)⁻¹ =
        QuotientGroup.mk' O t * QuotientGroup.mk' O g *
          (QuotientGroup.mk' O g)⁻¹ := by rw [hc]
      _ = QuotientGroup.mk' O t := by group
  let X : Subgroup H := Subgroup.zpowers z
  let Y : Subgroup H := Subgroup.zpowers t
  let S : Subgroup H := O ⊔ X
  have htS : t ∈ S := by
    have htzO : t * z⁻¹ ∈ O := by
      rw [← QuotientGroup.eq_one_iff (N := O)]
      calc
        QuotientGroup.mk' O (t * z⁻¹) =
            QuotientGroup.mk' O t * (QuotientGroup.mk' O z)⁻¹ := by
              rw [map_mul, map_inv]
        _ = 1 := by rw [hqzt]; simp
    have h1 : t * z⁻¹ ∈ O ⊔ X :=
      (show O ≤ O ⊔ X from le_sup_left) htzO
    have h2 : z ∈ O ⊔ X :=
      (show X ≤ O ⊔ X from le_sup_right) (Subgroup.mem_zpowers z)
    simpa [mul_assoc] using S.mul_mem h1 h2
  have hYleS : Y ≤ S := Subgroup.zpowers_le.mpr htS
  have hzOY : z ∈ O ⊔ Y := by
    have hztO : z * t⁻¹ ∈ O := by
      rw [← QuotientGroup.eq_one_iff (N := O)]
      calc
        QuotientGroup.mk' O (z * t⁻¹) =
            QuotientGroup.mk' O z * (QuotientGroup.mk' O t)⁻¹ := by
              rw [map_mul, map_inv]
        _ = 1 := by rw [hqzt]; simp
    have h1 : z * t⁻¹ ∈ O ⊔ Y :=
      (show O ≤ O ⊔ Y from le_sup_left) hztO
    have h2 : t ∈ O ⊔ Y :=
      (show Y ≤ O ⊔ Y from le_sup_right) (Subgroup.mem_zpowers t)
    simpa [mul_assoc] using (O ⊔ Y).mul_mem h1 h2
  have hXleOY : X ≤ O ⊔ Y := Subgroup.zpowers_le.mpr hzOY
  have hsup : O ⊔ Y = S := by
    apply le_antisymm
    · exact sup_le le_sup_left hYleS
    · exact sup_le le_sup_left hXleOY
  have hzOrder : orderOf z = 2 := orderOf_eq_prime hz.2 hz.1
  have htOrder : orderOf t = 2 := orderOf_eq_prime ht.2 ht.1
  have hXcard : Nat.card X = 2 := by simp [X, Nat.card_zpowers, hzOrder]
  have hYcard : Nat.card Y = 2 := by simp [Y, Nat.card_zpowers, htOrder]
  have hOXdisj : Disjoint O X :=
    Subgroup.disjoint_of_coprime_natCard (by
      rw [hXcard]
      exact (Nat.coprime_two_left.mpr hOodd).symm)
  have hOYdisj : Disjoint O Y :=
    Subgroup.disjoint_of_coprime_natCard (by
      rw [hYcard]
      exact (Nat.coprime_two_left.mpr hOodd).symm)
  have hcompX : (O.subgroupOf S).IsComplement' (X.subgroupOf S) := by
    simpa [S] using isComplement'_subgroupOf_sup_of_disjoint O X hOXdisj
  have hcompY : (O.subgroupOf S).IsComplement' (Y.subgroupOf S) := by
    have h := isComplement'_subgroupOf_sup_of_disjoint O Y hOYdisj
    rw [hsup] at h
    exact h
  have hOnormalS : (O.subgroupOf S).Normal :=
    (inferInstance : O.Normal).subgroupOf S
  have hOcardS : Nat.card (O.subgroupOf S) = Nat.card O :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe
      (show O ≤ S from le_sup_left)).toEquiv
  have hXcardS : Nat.card (X.subgroupOf S) = 2 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe
      (show X ≤ S from le_sup_right)).toEquiv]
    exact hXcard
  have hOindexS : (O.subgroupOf S).index = 2 := by
    rw [hcompX.symm.index_eq_card, hXcardS]
  have hcopS : Nat.Coprime (Nat.card (O.subgroupOf S))
      (O.subgroupOf S).index := by
    rw [hOcardS, hOindexS]
    exact (Nat.coprime_two_left.mpr hOodd).symm
  obtain ⟨a, ha⟩ := SchurZassenhaus.exists_mem_normal_conjugator_of_coprime
    (O.subgroupOf S) (X.subgroupOf S) (Y.subgroupOf S)
    hOnormalS hcompX hcompY hcopS
  let zS : S := ⟨z,
    (show X ≤ S from le_sup_right) (Subgroup.mem_zpowers z)⟩
  have hzY : (MulAut.conj (a : S)) zS ∈ Y.subgroupOf S := by
    rw [ha]
    exact Subgroup.mem_map.mpr
      ⟨zS, Subgroup.mem_zpowers z, rfl⟩
  have hconj : (a : H) * z * (a : H)⁻¹ = t := by
    have hmem : (a : H) * z * (a : H)⁻¹ ∈ Y :=
      Subgroup.mem_subgroupOf.mp hzY
    have hne : (a : H) * z * (a : H)⁻¹ ≠ 1 := by
      intro h1
      apply hz.1
      have h := congrArg (fun w : H => (a : H)⁻¹ * w * (a : H)) h1
      simpa [mul_assoc] using h
    let v : Y := ⟨(a : H) * z * (a : H)⁻¹, hmem⟩
    let tY : Y := ⟨t, Subgroup.mem_zpowers t⟩
    have hcardY : Nat.card Y = 2 := hYcard
    obtain ⟨w, _hw, hwuniq⟩ := (Nat.card_eq_two_iff' (1 : Y)).mp hcardY
    exact congrArg Subtype.val ((hwuniq v (fun hv => hne (congrArg Subtype.val hv))).trans
      (hwuniq tY (fun ht1 => ht.1 (congrArg Subtype.val ht1))).symm)
  refine ⟨(a : H) * g, ?_, ?_⟩
  · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hxconj : ((a : H) * g) * t * ((a : H) * g)⁻¹ = t := by
      calc
        ((a : H) * g) * t * ((a : H) * g)⁻¹ =
            (a : H) * z * (a : H)⁻¹ := by simp [z, mul_assoc]
        _ = t := hconj
    exact mul_inv_eq_iff_eq_mul.mp hxconj
  · rw [map_mul]
    have haO : (a : H) ∈ O := by
      exact (a.2 : (a : S) ∈ O.subgroupOf S)
    have hqa : QuotientGroup.mk' O (a : H) = 1 :=
      (QuotientGroup.eq_one_iff (N := O) (a : H)).mpr haO
    rw [hqa]
    simp

end CFSG.GorensteinWalter
