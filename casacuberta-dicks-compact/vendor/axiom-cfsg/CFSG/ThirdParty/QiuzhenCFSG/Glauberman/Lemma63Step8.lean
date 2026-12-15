/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/Glauberman/Lemma63Step8.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdMulEquivOfComplement
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.GroupTheory.Complement
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic

namespace CFSG
end CFSG
open CFSG

noncomputable section

namespace CFSG.Glauberman

universe u

open scoped IsMulCommutative Pointwise

/-- Glauberman Lemma 6.3, step 8.  If the Step 7 Sylow normalizer is a
complement to `H`, then the compatible Step 6 linear coordinates identify the
ambient group with `Qd(p)`. -/
public theorem qd_equiv_of_step7_complement_data
    {p : ℕ} [Fact p.Prime]
    {Q : Type u} [Group Q]
    (H C K : Subgroup Q) [C.Normal]
    (hHnormal : H.Normal)
    [IsMulCommutative H] [Module (ZMod p) (Additive H)]
    (hgen : K ⊔ H = ⊤)
    (hE : C ⊓ K = ⊥)
    (hCH : C = H)
    (rho : Q ⧸ C →*
      LinearMap.GeneralLinearGroup (ZMod p) (Additive H))
    (hrho_eval : ∀ (g : Q) (v : Additive H),
      Additive.toMul
          (((rho (QuotientGroup.mk' C g) :
            Additive H →ₗ[ZMod p] Additive H) v)) =
        MulAut.conjNormal (H := H) g (Additive.toMul v))
    (coord : Additive H ≃ₗ[ZMod p] qdSpace p)
    (e : (Q ⧸ C) ≃* qdSL p)
    (hintertwine :
      ∀ (g : Q ⧸ C) (v : Additive H),
        coord (((rho g : Additive H →ₗ[ZMod p] Additive H) v)) =
          Matrix.SpecialLinearGroup.toLin' (e g) (coord v)) :
    Nonempty (Q ≃* Qd p) := by
  subst C
  let : H.Normal := hHnormal
  have hdisj : Disjoint H K := by
    rw [disjoint_iff]
    exact hE
  have hcomp : H.IsComplement' K := by
    refine ⟨Subgroup.mul_injective_of_disjoint hdisj, ?_⟩
    intro g
    have hg : g ∈ (H : Set Q) * (K : Set Q) := by
      rw [← Subgroup.normal_mul H K, sup_comm, hgen]
      trivial
    rcases hg with ⟨h, hh, k, hk, rfl⟩
    exact ⟨⟨⟨h, hh⟩, ⟨k, hk⟩⟩, rfl⟩
  let eH : H ≃* Multiplicative (qdSpace p) :=
    AddEquiv.toMultiplicativeRight coord.toAddEquiv
  let eK : K ≃* qdSL p :=
    (hcomp.symm.QuotientMulEquiv).symm.trans e
  have heK (k : K) :
      eK k = e (QuotientGroup.mk' H (k : Q)) := by
    rfl
  have haction : ∀ k : K,
      (((H.normalizerMonoidHom).comp
          (Subgroup.inclusion (H.normalizer_eq_top ▸ le_top))) k).trans eH =
        eH.trans (qdAction p (eK k)) := by
    intro k
    apply MulEquiv.ext
    intro h
    apply Multiplicative.ext
    change coord
        (Additive.ofMul
          (MulAut.conjNormal (H := H) (k : Q) h)) =
      Matrix.SpecialLinearGroup.toLin' (eK k) (coord (Additive.ofMul h))
    rw [heK]
    rw [← hintertwine (QuotientGroup.mk' H (k : Q)) (Additive.ofMul h)]
    congr 1
    exact congrArg Additive.ofMul
      (hrho_eval (k : Q) (Additive.ofMul h)).symm
  exact ⟨qd_mulEquiv_of_complement H K hcomp eH eK haction⟩

end CFSG.Glauberman
