/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/Wielandt/StandardCover.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Homocyclic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.HomocyclicFrattini
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt.HomocyclicLift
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
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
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

namespace CFSG
end CFSG
open CFSG

/-!
# Standard homocyclic quotient-cover packages for Wielandt

This file contains the standard homocyclic Frattini quotient-cover data
records and checked adapters used by the Wielandt fixed-point
infrastructure. The source-existence theorems that construct these packages
remain in `FeitThompson.Wielandt`.
-/

noncomputable section

namespace CFSG.Wielandt

universe u

set_option backward.isDefEq.respectTransparency false in
/-- Prime-exponent base case of the homocyclic Frattini quotient-cover
construction.

When `e = 1`, the elementary-abelian group itself is a valid cover: its
Frattini subgroup is trivial, the quotient by the Frattini subgroup is just
`V`, and a `ZMod p` basis supplies the required coordinates. -/
public theorem exists_homocyclic_frattini_quotient_cover_e_one
    {G V : Type u} [Group G] [Finite G] [Group V] [Finite V]
    [MulDistribMulAction G V] [Fintype G] [Nontrivial V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V] :
    Nonempty (HomocyclicFrattiniQuotientCover (G := G) (V := V) (p := p) 1) := by
  classical
  let : Fintype V := Fintype.ofFinite V
  let : DecidableEq V := Classical.decEq V
  have : Fact (IsPGroup p V) := ⟨IsElementaryAbelian.isPGroup p V⟩
  let : CommGroup V := IsMulCommutative.instCommGroup
  have hExp : Monoid.exponent V = p := IsElementaryAbelian.exponent_eq_prime (G := V) (p := p)
  let matrixIndex : Type u := ULift (Fin (Module.finrank (ZMod p) (Additive V)))
  let b : Module.Basis (Fin (Module.finrank (ZMod p) (Additive V))) (ZMod p) (Additive V) :=
    Module.finBasis (ZMod p) (Additive V)
  let reindexEquiv :
      (matrixIndex → ZMod (p ^ 1)) ≃+ (Fin (Module.finrank (ZMod p) (Additive V)) → ZMod (p ^ 1)) := {
    toFun := fun f i => f (ULift.up i)
    invFun := fun f i => f i.down
    left_inv := by
      intro f
      ext i
      cases i
      rfl
    right_inv := by
      intro f
      ext i
      rfl
    map_add' := by
      intro f g
      ext i
      rfl }
  let coordinateEquiv : (matrixIndex → ZMod (p ^ 1)) ≃+ Additive V :=
    (reindexEquiv.trans
      (AddEquiv.piCongrRight fun _ => (ZMod.ringEquivCongr (pow_one p)).toAddEquiv)).trans
      b.equivFun.symm.toAddEquiv
  let frattiniQuotientEquiv : V ⧸ frattini V ≃* V :=
    frattiniQuotientEquivOfIsElementaryAbelian (R := V) (p := p)
  let coverAction : G →* MulAut V := MulDistribMulAction.toMulAut G V
  exact ⟨{
    cover := V
    instGroupCover := inferInstance
    instFiniteCover := inferInstance
    instFintypeCover := inferInstance
    instDecidableEqCover := inferInstance
    cover_isPGroup := IsElementaryAbelian.isPGroup p V
    cover_commutative := inferInstance
    cover_exponent := by simpa using hExp
    matrixIndex := matrixIndex
    instFintypeMatrixIndex := inferInstance
    instDecidableEqMatrixIndex := inferInstance
    coordinateEquiv := coordinateEquiv
    frattiniQuotientEquiv := frattiniQuotientEquiv
    coverAction := coverAction
    quotientEquiv_action := by
      intro g w
      dsimp [frattiniQuotientEquiv, coverAction]
      simp [frattiniQuotientEquivOfIsElementaryAbelian_coe]
    card_matrixIndex := by
      simp [matrixIndex] }⟩


public structure StandardHomocyclicFrattiniQuotientCoverData
    (G V : Type u) [Group G] [Group V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    (e : ℕ) : Type (u + 1) where
  matrixIndex : Type u
  [instFintypeMatrixIndex : Fintype matrixIndex]
  [instDecidableEqMatrixIndex : DecidableEq matrixIndex]
  [instNonemptyMatrixIndex : Nonempty matrixIndex]
  frattiniQuotientEquiv :
    StandardHomocyclicCover matrixIndex (p ^ e) ⧸
      frattini (StandardHomocyclicCover matrixIndex (p ^ e)) ≃* V
  coverAction : G →* MulAut (StandardHomocyclicCover matrixIndex (p ^ e))
  quotientEquiv_action :
    ∀ (g : G) (w : StandardHomocyclicCover matrixIndex (p ^ e)),
      frattiniQuotientEquiv
          (QuotientGroup.mk' (frattini (StandardHomocyclicCover matrixIndex (p ^ e)))
            (coverAction g w)) =
        g • frattiniQuotientEquiv
          (QuotientGroup.mk' (frattini (StandardHomocyclicCover matrixIndex (p ^ e))) w)
  card_matrixIndex :
    let : CommGroup V := IsMulCommutative.instCommGroup
    Fintype.card matrixIndex = Module.finrank (ZMod p) (Additive V)


public structure StandardHomocyclicFrattiniQuotientCoverActionData
    (G V : Type u) [Group G] [Group V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    (e : ℕ) : Type (u + 1) where
  matrixIndex : Type u
  [instFintypeMatrixIndex : Fintype matrixIndex]
  [instDecidableEqMatrixIndex : DecidableEq matrixIndex]
  [instNonemptyMatrixIndex : Nonempty matrixIndex]
  height_pos : 1 ≤ e
  quotientToV : StandardHomocyclicCover matrixIndex p ≃* V
  coverAction : G →* MulAut (StandardHomocyclicCover matrixIndex (p ^ e))
  quotientEquiv_action :
    ∀ (g : G) (w : StandardHomocyclicCover matrixIndex (p ^ e)),
      quotientToV (standardHomocyclicCoverReduction matrixIndex p e height_pos
          (coverAction g w)) =
        g • quotientToV (standardHomocyclicCoverReduction matrixIndex p e height_pos w)
  card_matrixIndex :
    let : CommGroup V := IsMulCommutative.instCommGroup
    Fintype.card matrixIndex = Module.finrank (ZMod p) (Additive V)

/-- Source-hard standard cover data at the coordinate-linear interface.

This is the part of the higher-exponent standard cover construction before
turning the linear automorphisms of the free `ZMod (p ^ e)` coordinates into
multiplicative automorphisms of `StandardHomocyclicCover`. -/
public structure StandardHomocyclicFrattiniQuotientCoverLinearData
    (G V : Type u) [Group G] [Group V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    (e : ℕ) : Type (u + 1) where
  matrixIndex : Type u
  [instFintypeMatrixIndex : Fintype matrixIndex]
  [instDecidableEqMatrixIndex : DecidableEq matrixIndex]
  [instNonemptyMatrixIndex : Nonempty matrixIndex]
  height_pos : 1 ≤ e
  quotientToV : StandardHomocyclicCover matrixIndex p ≃* V
  linearLift : G →* (Module.End (ZMod (p ^ e)) (matrixIndex → ZMod (p ^ e)))ˣ
  quotientEquiv_linear :
    ∀ (g : G) (w : StandardHomocyclicCover matrixIndex (p ^ e)),
      quotientToV (standardHomocyclicCoverReduction matrixIndex p e height_pos
          (Multiplicative.ofAdd
            (((linearLift g :
                (Module.End (ZMod (p ^ e)) (matrixIndex → ZMod (p ^ e)))ˣ) :
              Module.End (ZMod (p ^ e)) (matrixIndex → ZMod (p ^ e)))
              (Multiplicative.toAdd w)))) =
        g • quotientToV (standardHomocyclicCoverReduction matrixIndex p e height_pos w)
  card_matrixIndex :
    let : CommGroup V := IsMulCommutative.instCommGroup
    Fintype.card matrixIndex = Module.finrank (ZMod p) (Additive V)


public structure StandardHomocyclicFrattiniQuotientCoverMatrixData
    (G V : Type u) [Group G] [Group V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    (e : ℕ) : Type (u + 1) where
  matrixIndex : Type u
  [instFintypeMatrixIndex : Fintype matrixIndex]
  [instDecidableEqMatrixIndex : DecidableEq matrixIndex]
  [instNonemptyMatrixIndex : Nonempty matrixIndex]
  height_pos : 1 ≤ e
  quotientToV : StandardHomocyclicCover matrixIndex p ≃* V
  matrixLift : G → Matrix matrixIndex matrixIndex (ZMod (p ^ e))
  matrixLift_one : matrixLift 1 = 1
  matrixLift_mul : ∀ g h : G, matrixLift (g * h) = matrixLift g * matrixLift h
  quotientEquiv_matrix :
    ∀ (g : G) (w : StandardHomocyclicCover matrixIndex (p ^ e)),
      quotientToV (standardHomocyclicCoverReduction matrixIndex p e height_pos
          (Multiplicative.ofAdd
            (Matrix.toLin' (matrixLift g) (Multiplicative.toAdd w)))) =
        g • quotientToV (standardHomocyclicCoverReduction matrixIndex p e height_pos w)
  card_matrixIndex :
    let : CommGroup V := IsMulCommutative.instCommGroup
    Fintype.card matrixIndex = Module.finrank (ZMod p) (Additive V)


/-- A matrix representation of the source-chosen standard cover gives the
coordinate-linear source package, using inverse matrices supplied by the group
law. -/
public noncomputable def
    StandardHomocyclicFrattiniQuotientCoverMatrixData.toStandardHomocyclicFrattiniQuotientCoverLinearData
    {G V : Type u} [Group G] [Group V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    {e : ℕ}
    (D : StandardHomocyclicFrattiniQuotientCoverMatrixData
      (G := G) (V := V) (p := p) e) :
    StandardHomocyclicFrattiniQuotientCoverLinearData
      (G := G) (V := V) (p := p) e := by
  classical
  let : Fintype D.matrixIndex := D.instFintypeMatrixIndex
  let : DecidableEq D.matrixIndex := D.instDecidableEqMatrixIndex
  let : Nonempty D.matrixIndex := D.instNonemptyMatrixIndex
  let linearLift :
      G →*
        (Module.End (ZMod (p ^ e)) (D.matrixIndex → ZMod (p ^ e)))ˣ := by
    let toUnit : G →
        (Module.End (ZMod (p ^ e)) (D.matrixIndex → ZMod (p ^ e)))ˣ := fun g => {
      val := Matrix.toLin' (D.matrixLift g)
      inv := Matrix.toLin' (D.matrixLift g⁻¹)
      val_inv := by
        rw [Module.End.mul_eq_comp, ← Matrix.toLin'_mul, ← D.matrixLift_mul, mul_inv_cancel,
          D.matrixLift_one, Matrix.toLin'_one]
        rfl
      inv_val := by
        rw [Module.End.mul_eq_comp, ← Matrix.toLin'_mul, ← D.matrixLift_mul, inv_mul_cancel,
          D.matrixLift_one, Matrix.toLin'_one]
        rfl }
    exact {
      toFun := toUnit
      map_one' := by
        apply Units.ext
        change Matrix.toLin' (D.matrixLift 1) =
          (1 : Module.End (ZMod (p ^ e)) (D.matrixIndex → ZMod (p ^ e)))
        rw [D.matrixLift_one, Matrix.toLin'_one]
        rfl
      map_mul' := by
        intro g h
        apply Units.ext
        change Matrix.toLin' (D.matrixLift (g * h)) =
          Matrix.toLin' (D.matrixLift g) * Matrix.toLin' (D.matrixLift h)
        rw [D.matrixLift_mul, Module.End.mul_eq_comp, ← Matrix.toLin'_mul] }
  exact {
    matrixIndex := D.matrixIndex
    instFintypeMatrixIndex := D.instFintypeMatrixIndex
    instDecidableEqMatrixIndex := D.instDecidableEqMatrixIndex
    instNonemptyMatrixIndex := D.instNonemptyMatrixIndex
    height_pos := D.height_pos
    quotientToV := D.quotientToV
    linearLift := linearLift
    quotientEquiv_linear := by
      intro g w
      simpa [linearLift] using D.quotientEquiv_matrix g w
    card_matrixIndex := D.card_matrixIndex }

/-- Canonical-index source data for the higher-exponent standard cover.

The index and quotient equivalence are fixed by a basis of `Additive V` over
`ZMod p`; the remaining source-hard datum is the lifted linear action and its
compatibility with coordinatewise reduction. -/
public structure StandardHomocyclicFrattiniQuotientCoverCanonicalLinearData
    (G V : Type u) [Group G] [Group V] [Finite V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    (e : ℕ) (he : 1 ≤ e) : Type (u + 1) where
  linearLift :
    G →*
      (Module.End (ZMod (p ^ e))
        (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)))ˣ
  quotientEquiv_linear :
    ∀ (g : G)
      (w : StandardHomocyclicCover
        (StandardHomocyclicCanonicalIndex (p := p) V) (p ^ e)),
      standardHomocyclicCoverToElementaryAbelianEquiv (p := p) V
          (standardHomocyclicCoverReduction
            (StandardHomocyclicCanonicalIndex (p := p) V) p e he
            (Multiplicative.ofAdd
              (((linearLift g :
                  (Module.End (ZMod (p ^ e))
                    (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)))ˣ) :
                Module.End (ZMod (p ^ e))
                  (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)))
                (Multiplicative.toAdd w)))) =
        g • standardHomocyclicCoverToElementaryAbelianEquiv (p := p) V
          (standardHomocyclicCoverReduction
            (StandardHomocyclicCanonicalIndex (p := p) V) p e he w)

/-- Canonical-index source data reduced to an additive linear lifting condition.

This is the direct linear form of the source construction: a
`ZMod (p ^ e)` representation whose coordinatewise additive reduction is the
checked mod-`p` linear action. -/
public structure StandardHomocyclicFrattiniQuotientCoverCanonicalAdditiveLinearReductionData
    (G V : Type u) [Group G] [Group V] [Finite V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    (e : ℕ) (he : 1 ≤ e) : Type (u + 1) where
  linearLift :
    G →*
      (Module.End (ZMod (p ^ e))
        (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)))ˣ
  reduction_linear :
    ∀ (g : G)
      (x : StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)),
      standardHomocyclicCoverAddReduction
          (StandardHomocyclicCanonicalIndex (p := p) V) p e he
          (((linearLift g :
              (Module.End (ZMod (p ^ e))
                (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)))ˣ) :
            Module.End (ZMod (p ^ e))
              (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e))) x) =
        (((standardHomocyclicCoverModPLinearAction G V (p := p) g :
            (Module.End (ZMod p)
              (StandardHomocyclicCanonicalIndex (p := p) V → ZMod p))ˣ) :
          Module.End (ZMod p)
            (StandardHomocyclicCanonicalIndex (p := p) V → ZMod p))
          (standardHomocyclicCoverAddReduction
            (StandardHomocyclicCanonicalIndex (p := p) V) p e he x))


/-- Canonical-index source data reduced to the genuine lifting condition.

The mod-`p` action is already checked by
`standardHomocyclicCoverModPAction`; the source-hard datum is a linear action
over `ZMod (p ^ e)` whose coordinatewise reduction is that mod-`p` action. -/
public structure StandardHomocyclicFrattiniQuotientCoverCanonicalLinearReductionData
    (G V : Type u) [Group G] [Group V] [Finite V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    (e : ℕ) (he : 1 ≤ e) : Type (u + 1) where
  linearLift :
    G →*
      (Module.End (ZMod (p ^ e))
        (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)))ˣ
  reduction_compat :
    ∀ (g : G)
      (w : StandardHomocyclicCover (StandardHomocyclicCanonicalIndex (p := p) V) (p ^ e)),
      standardHomocyclicCoverReduction
          (StandardHomocyclicCanonicalIndex (p := p) V) p e he
          (Multiplicative.ofAdd
            (((linearLift g :
                (Module.End (ZMod (p ^ e))
                  (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)))ˣ) :
              Module.End (ZMod (p ^ e))
                (StandardHomocyclicCanonicalIndex (p := p) V → ZMod (p ^ e)))
              (Multiplicative.toAdd w))) =
        standardHomocyclicCoverModPAction G V (p := p) g
          (standardHomocyclicCoverReduction
            (StandardHomocyclicCanonicalIndex (p := p) V) p e he w)

/-- Pass from additive linear reduction compatibility to the multiplicative
standard-cover compatibility used by the quotient-cover adapter. -/
public noncomputable def
    StandardHomocyclicFrattiniQuotientCoverCanonicalAdditiveLinearReductionData.toStandardHomocyclicFrattiniQuotientCoverCanonicalLinearReductionData
    {G V : Type u} [Group G] [Group V] [Finite V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    {e : ℕ} {he : 1 ≤ e}
    (L : StandardHomocyclicFrattiniQuotientCoverCanonicalAdditiveLinearReductionData
      (G := G) (V := V) (p := p) e he) :
    StandardHomocyclicFrattiniQuotientCoverCanonicalLinearReductionData
      (G := G) (V := V) (p := p) e he := by
  classical
  refine {
    linearLift := L.linearLift
    reduction_compat := ?_ }
  intro g w
  apply Multiplicative.toAdd.injective
  rw [standardHomocyclicCoverReduction_toAdd]
  let y :=
    standardHomocyclicCoverAddReduction
      (StandardHomocyclicCanonicalIndex (p := p) V) p e he (Multiplicative.toAdd w)
  have hred :
      standardHomocyclicCoverReduction
          (StandardHomocyclicCanonicalIndex (p := p) V) p e he w =
        Multiplicative.ofAdd y := by
    apply Multiplicative.toAdd.injective
    simp [y, standardHomocyclicCoverReduction_toAdd]
  rw [hred]
  have hcoord := congrArg Multiplicative.toAdd
    (standardHomocyclicCoverModPLinearAction_coordinate
      (G := G) (V := V) (p := p) g y)
  rw [← hcoord]
  simpa using L.reduction_linear g (Multiplicative.toAdd w)

/-- Assemble reduction-compatible canonical linear data into the previous
canonical linear-data interface. -/
public noncomputable def
    StandardHomocyclicFrattiniQuotientCoverCanonicalLinearReductionData.toStandardHomocyclicFrattiniQuotientCoverCanonicalLinearData
    {G V : Type u} [Group G] [Group V] [Finite V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    {e : ℕ} {he : 1 ≤ e}
    (L : StandardHomocyclicFrattiniQuotientCoverCanonicalLinearReductionData
      (G := G) (V := V) (p := p) e he) :
    StandardHomocyclicFrattiniQuotientCoverCanonicalLinearData
      (G := G) (V := V) (p := p) e he := by
  classical
  refine {
    linearLift := L.linearLift
    quotientEquiv_linear := ?_ }
  intro g w
  rw [L.reduction_compat]
  exact standardHomocyclicCoverModPAction_quotientToV
    (G := G) (V := V) (p := p) g _

/-- Assemble canonical-index source data into the general coordinate-linear
standard source package. -/
public noncomputable def
    StandardHomocyclicFrattiniQuotientCoverCanonicalLinearData.toStandardHomocyclicFrattiniQuotientCoverLinearData
    {G V : Type u} [Group G] [Finite V] [Group V] [MulDistribMulAction G V]
    [Nontrivial V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    {e : ℕ} {he : 1 ≤ e}
    (L : StandardHomocyclicFrattiniQuotientCoverCanonicalLinearData
      (G := G) (V := V) (p := p) e he) :
    StandardHomocyclicFrattiniQuotientCoverLinearData
      (G := G) (V := V) (p := p) e := by
  classical
  exact {
    matrixIndex := StandardHomocyclicCanonicalIndex (p := p) V
    instFintypeMatrixIndex := inferInstance
    instDecidableEqMatrixIndex := inferInstance
    instNonemptyMatrixIndex := standardHomocyclicCanonicalIndex_nonempty (p := p) V
    height_pos := he
    quotientToV := standardHomocyclicCoverToElementaryAbelianEquiv (p := p) V
    linearLift := L.linearLift
    quotientEquiv_linear := L.quotientEquiv_linear
    card_matrixIndex := standardHomocyclicCanonicalIndex_card (p := p) V }

/-- Assemble coordinate-linear standard source data into the action-only
standard cover package. -/
public noncomputable def
    StandardHomocyclicFrattiniQuotientCoverLinearData.toStandardHomocyclicFrattiniQuotientCoverActionData
    {G V : Type u} [Group G] [Finite V] [Group V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    {e : ℕ}
    (L : StandardHomocyclicFrattiniQuotientCoverLinearData
      (G := G) (V := V) (p := p) e) :
    StandardHomocyclicFrattiniQuotientCoverActionData
      (G := G) (V := V) (p := p) e := by
  classical
  let : Fintype L.matrixIndex := L.instFintypeMatrixIndex
  let : DecidableEq L.matrixIndex := L.instDecidableEqMatrixIndex
  let : Nonempty L.matrixIndex := L.instNonemptyMatrixIndex
  let coverAction : G →* MulAut (StandardHomocyclicCover L.matrixIndex (p ^ e)) := {
    toFun := fun g =>
      AddEquiv.toMultiplicative
        ((LinearMap.GeneralLinearGroup.toLinearEquiv (L.linearLift g)).toAddEquiv)
    map_one' := by
      ext w i
      simp
    map_mul' := by
      intro g h
      ext w i
      simp [LinearMap.GeneralLinearGroup.toLinearEquiv_mul] }
  exact {
    matrixIndex := L.matrixIndex
    instFintypeMatrixIndex := L.instFintypeMatrixIndex
    instDecidableEqMatrixIndex := L.instDecidableEqMatrixIndex
    instNonemptyMatrixIndex := L.instNonemptyMatrixIndex
    height_pos := L.height_pos
    quotientToV := L.quotientToV
    coverAction := coverAction
    quotientEquiv_action := by
      intro g w
      dsimp [coverAction]
      exact L.quotientEquiv_linear g w
    card_matrixIndex := L.card_matrixIndex }

/-- Assemble action-only standard source data into the older standard
quotient-cover package. -/
public noncomputable def
    StandardHomocyclicFrattiniQuotientCoverActionData.toStandardHomocyclicFrattiniQuotientCoverData
    {G V : Type u} [Group G] [Finite V] [Group V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    {e : ℕ}
    (D : StandardHomocyclicFrattiniQuotientCoverActionData
      (G := G) (V := V) (p := p) e) :
    StandardHomocyclicFrattiniQuotientCoverData
      (G := G) (V := V) (p := p) e := by
  classical
  let : Fintype D.matrixIndex := D.instFintypeMatrixIndex
  let : DecidableEq D.matrixIndex := D.instDecidableEqMatrixIndex
  let : Nonempty D.matrixIndex := D.instNonemptyMatrixIndex
  exact {
    matrixIndex := D.matrixIndex
    instFintypeMatrixIndex := D.instFintypeMatrixIndex
    instDecidableEqMatrixIndex := D.instDecidableEqMatrixIndex
    instNonemptyMatrixIndex := D.instNonemptyMatrixIndex
    frattiniQuotientEquiv :=
      (standardHomocyclicCoverFrattiniQuotientEquiv D.matrixIndex p e D.height_pos).trans
        D.quotientToV
    coverAction := D.coverAction
    quotientEquiv_action := by
      intro g w
      dsimp [MulEquiv.trans]
      change D.quotientToV
          (standardHomocyclicCoverReduction D.matrixIndex p e D.height_pos
            (D.coverAction g w)) =
        g • D.quotientToV
          (standardHomocyclicCoverReduction D.matrixIndex p e D.height_pos w)
      exact D.quotientEquiv_action g w
    card_matrixIndex := D.card_matrixIndex }

/-- Assemble standard homocyclic quotient-cover source data into the cover
package used downstream. -/
public noncomputable def
    StandardHomocyclicFrattiniQuotientCoverData.toHomocyclicFrattiniQuotientCover
    {G V : Type u} [Group G] [Group V] [MulDistribMulAction G V]
    {p : ℕ} [Fact p.Prime] [IsElementaryAbelian p V]
    {e : ℕ}
    (D : StandardHomocyclicFrattiniQuotientCoverData
      (G := G) (V := V) (p := p) e) :
    HomocyclicFrattiniQuotientCover (G := G) (V := V) (p := p) e := by
  classical
  let : Fintype D.matrixIndex := D.instFintypeMatrixIndex
  let : DecidableEq D.matrixIndex := D.instDecidableEqMatrixIndex
  let : Nonempty D.matrixIndex := D.instNonemptyMatrixIndex
  exact {
    cover := StandardHomocyclicCover D.matrixIndex (p ^ e)
    instGroupCover := inferInstance
    instFiniteCover := inferInstance
    instFintypeCover := inferInstance
    instDecidableEqCover := inferInstance
    cover_isPGroup := standardHomocyclicCover_isPGroup D.matrixIndex p e
    cover_commutative := standardHomocyclicCover_commutative D.matrixIndex (p ^ e)
    cover_exponent := standardHomocyclicCover_exponent D.matrixIndex (p ^ e)
    matrixIndex := D.matrixIndex
    instFintypeMatrixIndex := D.instFintypeMatrixIndex
    instDecidableEqMatrixIndex := D.instDecidableEqMatrixIndex
    coordinateEquiv := standardHomocyclicCoverCoordinateEquiv D.matrixIndex (p ^ e)
    frattiniQuotientEquiv := D.frattiniQuotientEquiv
    coverAction := D.coverAction
    quotientEquiv_action := D.quotientEquiv_action
    card_matrixIndex := D.card_matrixIndex }


end CFSG.Wielandt
