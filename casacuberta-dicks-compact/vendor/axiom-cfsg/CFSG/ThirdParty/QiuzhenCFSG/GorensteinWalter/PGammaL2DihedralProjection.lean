/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGammaL2DihedralProjection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.NormalDihedralIndex
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2DihedralSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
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
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.GroupTheory.GroupAction.ConjAct

namespace CFSG
end CFSG
open CFSG

/-!
# Dihedral Sylow constraints on subgroups of `PΓL₂`

For `|K| > 3`, the canonical PSL₂ layer is the derived subgroup of the
normal PGL₂ layer, hence is itself normal in `PΓL₂(K)`.  If a subgroup
`A ≤ PΓL₂(K)` contains this layer and has dihedral Sylow `2`-subgroups, the
canonical PSL₂ subgroup has index in `A` not divisible by four.

This is the source-independent first reduction toward proving that the field
automorphism image of `A` has odd order.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open scoped MatrixGroups

universe u

/-- For `|K| > 3`, the canonical PSL₂ layer is normal in `PΓL₂(K)`. -/
public theorem pGammaL2PSLRange_normal
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K) :
    (pGammaL2PSLRange K).Normal := by
  let N : Subgroup (PGammaL2 K) := pGammaL2PGLRange K
  let C : Subgroup N := commutator N
  let L : Subgroup (PGammaL2 K) := C.map N.subtype
  let : C.Characteristic := by
    dsimp [C]
    infer_instance
  let : N.Normal := by
    exact pGammaL2PGLRange_normal K
  have hLnormal : L.Normal := by
    dsimp [L]
    exact ConjAct.normal_of_characteristic_of_normal
  have hL : L = pGammaL2PSLRange K := by
    let e : PGL2 K ≃* N := pGammaL2PGLRangeEquiv K
    let t : PSL2 K →* PGL2 K :=
      Matrix.ProjectiveSpecialLinearGroup.toPGL
    let i : PGL2 K →* PGammaL2 K := SemidirectProduct.inl
    have hcomm : commutator (PGL2 K) = t.range := by
      simpa [t] using
        pgl2_commutator_eq_psl2_range_of_card_gt_three K hK hcard
    have hmapComm :
        (commutator (PGL2 K)).map e.toMonoidHom = commutator N := by
      have heRange : e.toMonoidHom.range = ⊤ :=
        MonoidHom.range_eq_top.mpr e.surjective
      rw [map_commutator_eq, heRange]
      rfl
    change (commutator N).map N.subtype = pGammaL2PSLRange K
    rw [← hmapComm]
    rw [hcomm]
    rw [Subgroup.map_map]
    have hei : N.subtype.comp e.toMonoidHom = i := by
      apply MonoidHom.ext
      intro g
      exact pGammaL2PGLRangeEquiv_coe K g
    rw [hei]
    change t.range.map i = (i.comp t).range
    exact MonoidHom.map_range i t
  rw [← hL]
  exact hLnormal

/-- The canonical PSL₂ layer has dihedral Sylow `2`-subgroups. -/
public theorem pGammaL2PSLRange_hasDihedralSylowTwo
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) :
    HasDihedralSylowTwo (pGammaL2PSLRange K) := by
  let : Finite (pGammaL2PSLRange K) :=
    Finite.of_surjective (pGammaL2PSLRangeEquiv K)
      (pGammaL2PSLRangeEquiv K).surjective
  exact hasDihedralSylowTwo_of_mulEquiv
    (pGammaL2PSLRangeEquiv K).symm
    (psl2_odd_hasDihedralSylowTwo_model K hK)

/-- If `A ≤ PΓL₂(K)` contains the canonical PSL₂ layer and has dihedral
Sylow `2`-subgroups, the index of that layer in `A` is not divisible by
four. -/
public theorem pGammaL2_psl_subgroupOf_index_not_dvd_four_of_dihedral
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (A : Subgroup (PGammaL2 K))
    (hPSL : pGammaL2PSLRange K ≤ A)
    (hAd : HasDihedralSylowTwo A) :
    ¬ 4 ∣ ((pGammaL2PSLRange K).subgroupOf A).index := by
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  let : Fintype K := Fintype.ofFinite K
  let : Finite (K ≃+* K) :=
    Finite.of_injective (fun e : K ≃+* K => (e : K → K)) (by
      intro e f hef
      ext x
      exact congrFun hef x)
  let : Finite (PGammaL2 K) :=
    Finite.of_injective
      (fun x : PGammaL2 K => (x.left, x.right)) (by
        intro x y hxy
        exact SemidirectProduct.ext
          (congrArg Prod.fst hxy) (congrArg Prod.snd hxy))
  let : Finite A := inferInstance
  let H : Subgroup A := (pGammaL2PSLRange K).subgroupOf A
  let : Finite H := inferInstance
  have hHnormal : H.Normal := by
    apply (Subgroup.normal_subgroupOf_iff hPSL).2
    intro h a hh ha
    exact (pGammaL2PSLRange_normal K hK hcard).conj_mem h hh a
  let eH : H ≃* pGammaL2PSLRange K :=
    Subgroup.subgroupOfEquivOfLe hPSL
  have hHd : HasDihedralSylowTwo H := by
    let : Finite (pGammaL2PSLRange K) :=
      Finite.of_surjective (pGammaL2PSLRangeEquiv K)
        (pGammaL2PSLRangeEquiv K).surjective
    exact hasDihedralSylowTwo_of_mulEquiv eH
      (pGammaL2PSLRange_hasDihedralSylowTwo K hK)
  exact normal_subgroup_index_not_dvd_four_of_dihedral_sylow
    hAd H hHnormal hHd

/-- If the restricted field-automorphism image is even, then the
projective-linear kernel of a dihedral-Sylow subgroup containing the canonical
PSL₂ layer is exactly that PSL₂ layer.  Thus the remaining even-image case is
the pure semilinear extension of PSL₂, not an extension of PGL₂. -/
public theorem pGammaL2_even_field_projection_linearKernel_eq_psl
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (A : Subgroup (PGammaL2 K))
    (hPSL : pGammaL2PSLRange K ≤ A)
    (hAd : HasDihedralSylowTwo A)
    (heven : 2 ∣ Nat.card (pGammaL2FieldProjection K A).range) :
    pGammaL2LinearKernel K A =
      (pGammaL2PSLRange K).subgroupOf A := by
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  let : Fintype K := Fintype.ofFinite K
  let : Finite (K ≃+* K) :=
    Finite.of_injective (fun e : K ≃+* K => (e : K → K)) (by
      intro e f hef
      ext x
      exact congrFun hef x)
  let : Finite (PGammaL2 K) :=
    Finite.of_injective
      (fun x : PGammaL2 K => (x.left, x.right)) (by
        intro x y hxy
        exact SemidirectProduct.ext
          (congrArg Prod.fst hxy) (congrArg Prod.snd hxy))
  let : Finite A := inferInstance
  let H : Subgroup A := (pGammaL2PSLRange K).subgroupOf A
  let L : Subgroup A := pGammaL2LinearKernel K A
  let M : Subgroup (PGammaL2 K) := L.map A.subtype
  have hHL : H ≤ L := by
    intro x hx
    rw [mem_pGammaL2LinearKernel_iff]
    change SemidirectProduct.rightHom (x : PGammaL2 K) = 1
    have hxPSL : (x : PGammaL2 K) ∈ pGammaL2PSLRange K := hx
    rcases (mem_pGammaL2PSLRange_iff K (x : PGammaL2 K)).mp hxPSL with
      ⟨y, hy⟩
    rw [← hy]
    simp
  have hPSLM : pGammaL2PSLRange K ≤ M := by
    intro x hx
    have hxA : x ∈ A := hPSL hx
    refine ⟨⟨x, hxA⟩, ?_, rfl⟩
    exact hHL hx
  have hMPGL : M ≤ pGammaL2PGLRange K := by
    rintro _x ⟨a, ha, rfl⟩
    change (a : PGammaL2 K) ∈ pGammaL2PGLRange K
    rw [pGammaL2PGLRange, SemidirectProduct.range_inl_eq_ker_rightHom]
    change SemidirectProduct.rightHom (a : PGammaL2 K) = 1
    exact (mem_pGammaL2LinearKernel_iff K A a).mp ha
  have hHmap : H.map A.subtype = pGammaL2PSLRange K := by
    simpa [H] using
      (Subgroup.map_subgroupOf_eq_of_le hPSL)
  have hrelMap : H.relIndex L =
      (pGammaL2PSLRange K).relIndex M := by
    rw [← hHmap]
    exact (Subgroup.relIndex_map_map_of_injective H L
      A.subtype_injective).symm
  have hrelPGL :
      (pGammaL2PSLRange K).relIndex (pGammaL2PGLRange K) = 2 :=
    pGammaL2_psl_range_relIndex_pgl_eq_two K hK
  have hrelMul := Subgroup.relIndex_mul_relIndex
    (pGammaL2PSLRange K) M (pGammaL2PGLRange K) hPSLM hMPGL
  rw [hrelPGL] at hrelMul
  have hrelDvd : H.relIndex L ∣ 2 := by
    refine ⟨M.relIndex (pGammaL2PGLRange K), ?_⟩
    rw [hrelMap]
    exact hrelMul.symm
  have hLindex : L.index =
      Nat.card (pGammaL2FieldProjection K A).range := by
    exact pGammaL2LinearKernel_index_eq_card_range K A
  have hLeven : 2 ∣ L.index := by
    rwa [hLindex]
  have hnotFour : ¬ 4 ∣ H.index := by
    exact pGammaL2_psl_subgroupOf_index_not_dvd_four_of_dihedral
      K hK hcard A hPSL hAd
  have hrelOne : H.relIndex L = 1 := by
    rcases (Nat.dvd_prime Nat.prime_two).mp hrelDvd with hrel | hrel
    · exact hrel
    · exfalso
      apply hnotFour
      rcases hLeven with ⟨n, hn⟩
      refine ⟨n, ?_⟩
      have hmul := Subgroup.relIndex_mul_index hHL
      rw [hrel, hn] at hmul
      omega
  apply le_antisymm
  · exact Subgroup.relIndex_eq_one.mp hrelOne
  · exact hHL

/-- For a faithful embedding of a group with dihedral Sylow `2`-subgroups
into `PΓL₂(K)` whose range contains the canonical PSL₂ layer, either the
field image is odd or the linear kernel is exactly PSL₂. -/
public theorem pGammaL2_embedding_field_projection_odd_or_linearKernel_eq_psl
    {R : Type u} [Group R] [Finite R]
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (hSylow : HasDihedralSylowTwo R)
    (f : R →* PGammaL2 K) (hf : Function.Injective f)
    (hPSL : pGammaL2PSLRange K ≤ f.range) :
    Odd (Nat.card (pGammaL2FieldProjection K f.range).range) ∨
      pGammaL2LinearKernel K f.range =
        (pGammaL2PSLRange K).subgroupOf f.range := by
  let eR : R ≃* f.range :=
    MulEquiv.ofBijective f.rangeRestrict
      ⟨fun a b hab => hf (congrArg Subtype.val hab),
        f.rangeRestrict_surjective⟩
  let : Finite f.range := Finite.of_surjective eR eR.surjective
  have hRange : HasDihedralSylowTwo f.range :=
    hasDihedralSylowTwo_of_mulEquiv eR.symm hSylow
  rcases Nat.even_or_odd
      (Nat.card (pGammaL2FieldProjection K f.range).range) with
    heven | hodd
  · right
    exact pGammaL2_even_field_projection_linearKernel_eq_psl
      K hK hcard f.range hPSL hRange heven.two_dvd
  · exact Or.inl hodd

end CFSG.GorensteinWalter
