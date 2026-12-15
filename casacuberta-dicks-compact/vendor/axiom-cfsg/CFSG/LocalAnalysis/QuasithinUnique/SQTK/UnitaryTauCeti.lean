/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/QuasithinUnique/SQTK/UnitaryTauCeti.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `blueprintCatalog_of_twistedA` and the `CFSG.Blueprint.Catalog` import dropped by `axiom_stage_fixes.sh` (Catalog needs all native sporadic carriers).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.QuasithinUnique.SQTK.UnitaryCarrier
public import CFSG.LocalAnalysis.QuasithinUnique.SQTK.UnitaryFixed
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.FixedSubgroup
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.FieldCoordinates
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.GraphAutomorphism
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.GraphAutomorphism
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
import all TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
import all TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Index
import all TauCeti.LinearAlgebra.RootSystem.DynkinType

public section

namespace CFSG.QuasithinUnique.SQTK

open TauCeti CFSG.Assembly.LowTwoRank

noncomputable section

theorem specialLinearSteinberg_ofTwistedA (r : ℕ) (q : PrimePower)
    (hv : (LieTypeIndex.twistedA r q).Valid) :
    (TypeALieIndex.ofTwistedA r q hv).specialLinearSteinberg =
      unitarySteinberg r (TypeALieIndex.ofTwistedA r q hv).1.characteristic
        (TypeALieIndex.ofTwistedA r q hv).1.fieldExponent
        (TypeALieIndex.ofTwistedA r q hv).1.Closure := by
  rw [TypeALieIndex.specialLinearSteinberg, TypeALieIndex.specialLinearGraphAut_ofTwistedA]
  rfl

def typeTwistedAGroupEquivStatedProj (r : ℕ) (q : PrimePower)
    (hv : (LieTypeIndex.twistedA r q).Valid) :
    ValidLieTypeIndex.Group ⟨.twistedA r q, hv⟩ ≃*
      StatedProj (StatedSU (r + 1)
        (ValidLieTypeIndex.characteristic ⟨.twistedA r q, hv⟩ ^
          ValidLieTypeIndex.fieldExponent ⟨.twistedA r q, hv⟩)
        (GaloisField (ValidLieTypeIndex.characteristic ⟨.twistedA r q, hv⟩)
          (2 * ValidLieTypeIndex.fieldExponent ⟨.twistedA r q, hv⟩))) :=
  let d := TypeALieIndex.ofTwistedA r q hv
  have hrange := (LieTypeIndex.inStandardRange_iff _).1 ((LieTypeIndex.valid_iff _).1 hv).1
  have hdup := ((LieTypeIndex.valid_iff _).1 hv).2
  have hr : 2 ≤ r := hrange.1
  have hk : ValidLieTypeIndex.fieldExponent ⟨.twistedA r q, hv⟩ ≠ 0 :=
    (ValidLieTypeIndex.fieldExponent_pos _).ne'
  have hnq : (r + 1, ValidLieTypeIndex.characteristic ⟨.twistedA r q, hv⟩ ^
      ValidLieTypeIndex.fieldExponent ⟨.twistedA r q, hv⟩) ≠ (3, 2) := by
    intro h
    simp only [Prod.mk.injEq] at h
    have h3 := hrange.2 (by omega)
    have h2 : q.p ^ q.exponent = 2 := h.2
    simp only [PrimePower.card_def] at h3
    omega
  have hψ : (d.carrierEquivSpecialLinear : d.AmbientGroup →* d.StandardGroup).comp d.steinberg =
      (unitarySteinberg r d.1.characteristic d.1.fieldExponent d.1.Closure).comp
        (d.carrierEquivSpecialLinear : d.AmbientGroup →* d.StandardGroup) := by
    refine MonoidHom.ext fun g => ?_
    have key := d.carrierEquivSpecialLinear_steinberg g
    rw [specialLinearSteinberg_ofTwistedA r q hv] at key
    exact key
  (FixedPointCandidate.congr d.carrierEquivSpecialLinear hψ).trans
    (unitaryCandidateEquivStatedProj hk (by omega) hnq)

theorem statedClassicalModel_twistedA (r : ℕ) (q : PrimePower)
    (hv : (LieTypeIndex.twistedA r q).Valid) {G : Type} [Group G]
    (e : G ≃* ValidLieTypeIndex.Group ⟨.twistedA r q, hv⟩) :
    StatedClassicalModel G .PSU (r + 1) q.p q.exponent := by
  have hrange := (LieTypeIndex.inStandardRange_iff _).1 ((LieTypeIndex.valid_iff _).1 hv).1
  have hr : 2 ≤ r := hrange.1
  have : Fact q.p.Prime := ⟨q.prime_p⟩
  refine ⟨⟨q.prime_p, q.exponent_pos, by omega, ?_⟩, GaloisField q.p (2 * q.exponent),
    inferInstance, inferInstance, ?_, ⟨e.trans (typeTwistedAGroupEquivStatedProj r q hv)⟩⟩
  · intro h
    simp only [Prod.mk.injEq] at h
    have h3 := hrange.2 (by omega)
    simp only [PrimePower.card_def] at h3
    omega
  · rw [GaloisField.card q.p (2 * q.exponent) (by have := q.exponent_pos; omega), pow_mul']


end

end CFSG.QuasithinUnique.SQTK
