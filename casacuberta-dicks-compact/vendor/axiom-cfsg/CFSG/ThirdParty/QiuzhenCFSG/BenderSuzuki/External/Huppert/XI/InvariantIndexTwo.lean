/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/External/Huppert/XI/InvariantIndexTwo.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Residual
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.V.Semidirect
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Frattini.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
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
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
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
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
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
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar
import Mathlib.GroupTheory.IndexNormal
import Mathlib.LinearAlgebra.Dual.Lemmas

namespace CFSG
end CFSG
open CFSG

attribute [-instance] instCommGroupOfIsSimpleGroupOfIsNilpotent
  instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

namespace CFSG.BenderSuzuki.External

universe u

/--
Huppert III.8.8, in the exact invariant-index-two form used by XI.2.5.
An involution on a nontrivial finite `2`-group fixes a maximal subgroup.
-/
public theorem huppert_III_8_8_exists_invariant_index_two_of_involutive_aut
    {P : Type u} [Group P] [Finite P]
    (hP : IsPGroup 2 P) (hPne : Nontrivial P)
    (φ : MulAut P) (hφ : Function.Involutive φ) :
    ∃ M : Subgroup P,
      M.Normal ∧ M.index = 2 ∧ ∀ x : P, x ∈ M ↔ φ x ∈ M := by
  classical
  let : Nontrivial P := hPne
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (IsPGroup 2 P) := ⟨hP⟩
  let : (frattini P).Characteristic := frattini_characteristic
  have hΦne : frattini P ≠ ⊤ := by
    intro hΦtop
    have hbotTop : (⊥ : Subgroup P) = ⊤ :=
      frattini_nongenerating (K := (⊥ : Subgroup P)) (by simp [hΦtop])
    exact bot_ne_top hbotTop
  let : Nontrivial (P ⧸ frattini P) :=
    QuotientGroup.nontrivial_iff.mpr hΦne
  have hΦinv : ∀ x : P, x ∈ frattini P ↔ φ x ∈ frattini P :=
    fun x => hkt_characteristic_subgroup_invariant φ (frattini P) x
  let φQ : MulAut (P ⧸ frattini P) :=
    invariantQuotientAut φ (frattini P) hΦinv
  have hφQ : Function.Involutive φQ := by
    intro q
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective (frattini P) q
    simp only [φQ, invariantQuotientAut_mk']
    rw [hφ x]
  have hQelem : IsElementaryAbelian 2 (P ⧸ frattini P) :=
    isElementaryAbelian_quotient_frattini
  let : IsElementaryAbelian 2 (P ⧸ frattini P) := hQelem
  let : CommGroup (P ⧸ frattini P) := IsMulCommutative.instCommGroup
  let V := Additive (P ⧸ frattini P)
  let : AddCommGroup V := Additive.addCommGroup
  let : Module (ZMod 2) V := inferInstance
  let : Finite V := inferInstance
  let : FiniteDimensional (ZMod 2) V := Module.Finite.of_finite
  let : Nontrivial V := inferInstance
  let eAdd : V ≃+ V := MulEquiv.toAdditive φQ
  let eLin : V ≃ₗ[ZMod 2] V :=
    eAdd.toLinearEquiv (fun c x => by
      simpa using (ZMod.map_smul eAdd.toAddMonoidHom c x))
  have heLin : Function.Involutive eLin := by
    intro x
    change Additive.ofMul (φQ (φQ (Additive.toMul x))) = x
    simpa using congrArg Additive.ofMul (hφQ (Additive.toMul x))
  let D := Module.Dual (ZMod 2) V
  let dLin : D ≃ₗ[ZMod 2] D := eLin.dualMap
  have hdLin : Function.Involutive dLin := by
    intro g
    apply LinearMap.ext
    intro x
    change g (eLin (eLin x)) = g x
    rw [heLin x]
  have hDnontrivial : Nontrivial D := by
    obtain ⟨x, hx⟩ := exists_ne (0 : V)
    obtain ⟨g, hg⟩ := Module.Projective.exists_dual_ne_zero (ZMod 2) hx
    apply nontrivial_of_ne g 0
    intro hzero
    apply hg
    rw [hzero]
    simp
  let : Nontrivial D := hDnontrivial
  let : Finite D := Finite.of_injective
    (fun f : D => (f : V → ZMod 2)) (by
      intro f g hfg
      apply LinearMap.ext
      intro x
      exact congrFun hfg x)
  let : Fintype D := Fintype.ofFinite D
  have hfinrankDpos : 0 < Module.finrank (ZMod 2) D := Module.finrank_pos
  have hcardD : Nat.card D = 2 ^ Module.finrank (ZMod 2) D := by
    simpa [D, Nat.card_eq_fintype_card, ZMod.card] using
      (Module.natCard_eq_pow_finrank (K := ZMod 2) (V := D))
  have hDcardEven : 2 ∣ Fintype.card D := by
    rw [← Nat.card_eq_fintype_card, hcardD]
    exact even_iff_two_dvd.mp
      (Nat.even_pow.mpr ⟨even_two, Nat.ne_of_gt hfinrankDpos⟩)
  let σ : Equiv.Perm D := dLin.toEquiv
  have hσsq : σ ^ 2 ^ 1 = 1 := by
    simp only [pow_one, pow_two]
    apply Equiv.Perm.ext
    intro g
    exact hdLin g
  obtain ⟨g, hgfix, hgne⟩ :=
    Equiv.Perm.exists_fixed_point_of_prime'
      (p := 2) (n := 1) hDcardEven hσsq
      (a := (0 : D)) (by simp [σ, dLin])
  have hgsurj : Function.Surjective g :=
    LinearMap.surjective_iff_ne_zero.mpr hgne
  let χ : (P ⧸ frattini P) →* Multiplicative (ZMod 2) :=
    AddMonoidHom.toMultiplicativeRight g.toAddMonoidHom
  have hχsurj : Function.Surjective χ := by
    intro y
    obtain ⟨x, hx⟩ := hgsurj (Multiplicative.toAdd y)
    refine ⟨Additive.toMul x, ?_⟩
    simpa [χ] using congrArg Multiplicative.ofAdd hx
  have hg_invariant (q : P ⧸ frattini P) :
      g (Additive.ofMul (φQ q)) = g (Additive.ofMul q) := by
    have h := congrArg (fun f : D => f (Additive.ofMul q)) hgfix
    change g (Additive.ofMul (φQ q)) = g (Additive.ofMul q) at h
    exact h
  have hχ_invariant (q : P ⧸ frattini P) : χ (φQ q) = χ q := by
    simpa [χ] using congrArg Multiplicative.ofAdd (hg_invariant q)
  let ψ : P →* Multiplicative (ZMod 2) :=
    χ.comp (QuotientGroup.mk' (frattini P))
  have hψsurj : Function.Surjective ψ := by
    intro y
    obtain ⟨q, hq⟩ := hχsurj y
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective (frattini P) q
    exact ⟨x, hq⟩
  have hψrange : ψ.range = ⊤ := MonoidHom.range_eq_top.mpr hψsurj
  have hψindex : ψ.ker.index = 2 := by
    rw [Subgroup.index_ker, hψrange]
    simp [Nat.card_eq_fintype_card, ZMod.card]
  refine ⟨ψ.ker, Subgroup.normal_of_index_eq_two hψindex, hψindex, ?_⟩
  intro x
  rw [MonoidHom.mem_ker, MonoidHom.mem_ker]
  have hψφ : ψ (φ x) = ψ x := by
    calc
      ψ (φ x) = χ (QuotientGroup.mk' (frattini P) (φ x)) := rfl
      _ = χ (φQ (QuotientGroup.mk' (frattini P) x)) := by
        rw [invariantQuotientAut_mk']
      _ = χ (QuotientGroup.mk' (frattini P) x) := hχ_invariant _
      _ = ψ x := rfl
  rw [hψφ]

/--
Huppert XI.2.5(a), residual-quotient step. If the 2-residual is proper, an
involutive automorphism fixes a normal subgroup of index two.
-/
public theorem huppert_XI_2_5_invariantIndexTwo_of_pResidual_ne_top
    {G : Type u} [Group G] [Finite G]
    (φ : MulAut G) (hφ : Function.Involutive φ)
    (hres : hktPResidual 2 G ≠ ⊤) :
    ∃ M : Subgroup G,
      M.Normal ∧ M.index = 2 ∧ ∀ x : G, x ∈ M ↔ φ x ∈ M := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let R : Subgroup G := hktPResidual 2 G
  have hRnormal : R.Normal := by
    simpa [R] using hktPResidual_normal (Q := G) (q := 2)
  let : R.Normal := hRnormal
  have hRinv : ∀ x : G, x ∈ R ↔ φ x ∈ R := by
    simpa [R] using hktPResidual_invariant (p := 2) φ
  let φQ : MulAut (G ⧸ R) := invariantQuotientAut φ R hRinv
  have hφQ : Function.Involutive φQ := by
    intro q
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective R q
    simp only [φQ, invariantQuotientAut_mk']
    rw [hφ x]
  have hQp : IsPGroup 2 (G ⧸ R) := by
    simpa [R] using hktPResidual_quotient_isPGroup (Q := G) (q := 2)
  have hQne : Nontrivial (G ⧸ R) := by
    apply QuotientGroup.nontrivial_iff.mpr
    simpa [R] using hres
  obtain ⟨Mbar, hMbarNormal, hMbarIndex, hMbarInv⟩ :=
    huppert_III_8_8_exists_invariant_index_two_of_involutive_aut
      hQp hQne φQ hφQ
  let π : G →* G ⧸ R := QuotientGroup.mk' R
  let M : Subgroup G := Mbar.comap π
  have hMnormal : M.Normal := by
    simpa [M] using hMbarNormal.comap π
  have hMindex : M.index = 2 := by
    calc
      M.index = Mbar.index := by
        simpa [M, π] using
          (Subgroup.index_comap_of_surjective
            (H := Mbar) (f := π) (QuotientGroup.mk'_surjective R))
      _ = 2 := hMbarIndex
  refine ⟨M, hMnormal, hMindex, ?_⟩
  intro x
  change π x ∈ Mbar ↔ π (φ x) ∈ Mbar
  have hφπ : φQ (π x) = π (φ x) := by
    exact invariantQuotientAut_mk' φ R hRinv x
  rw [← hφπ]
  exact hMbarInv (π x)
end CFSG.BenderSuzuki.External
