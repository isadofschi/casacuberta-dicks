/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourRecordDataAudit.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianGeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourCharacterCoordinates
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupCertificate
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LargeEvenClassification.Helpers

theorem c8Four_record_rank_le_five
    (r : C8FourSubgroupRecord) (hr : c8FourRecordValid r) :
    pGeneratorRank 2 (c8FourRecordSubgroup r hr) ≤ 5 := by
  exact (c8FourRecord_generator_rank_le r hr).trans hr.2.2.2.2.2.2.2

@[expose] def c8FourRecordBinaryHom
    (r : C8FourSubgroupRecord) (hr : c8FourRecordValid r) :
    c8FourRecordSubgroup r hr →* Multiplicative (Fin 5 → ZMod 2) where
  toFun g := Multiplicative.ofAdd (fun k => c8FourPairing (c8FourVector r g.val)
    (Fin.ofNat 32 (2 ^ k.val)))
  map_one' := by
    apply Multiplicative.ofAdd.symm.injective
    funext k
    change c8FourPairing (c8FourVector r 1) _ = 0
    rw [hr.2.2.2.2.2.1, c8FourPairing_zero]
  map_mul' g h := by
    apply Multiplicative.ofAdd.symm.injective
    funext k
    have hmult := hr.2.2.2.2.2.2.1
    have hg := (hr.1 g.val).mp g.property
    have hh := (hr.1 h.val).mp h.property
    have hv := (certificateListAll_iff _ _).mp
      ((certificateListAll_iff _ _).mp hmult g.val hg) h.val hh
    change c8FourVector r (g.val * h.val) = _ at hv
    change c8FourPairing (c8FourVector r (g.val * h.val)) _ =
      c8FourPairing (c8FourVector r g.val) _ + c8FourPairing (c8FourVector r h.val) _
    rw [hv, c8FourPairing_xor]

@[expose] def c8FourRecordBinaryImages (r : C8FourSubgroupRecord) : Finset (Fin 5 → ZMod 2) :=
  (r.elements.map (fun g => fun k : Fin 5 => c8FourPairing (c8FourVector r g)
    (Fin.ofNat 32 (2 ^ k.val)))).toFinset

theorem c8FourRecordBinaryHom_card_range
    (r : C8FourSubgroupRecord) (hr : c8FourRecordValid r) :
    Nat.card (c8FourRecordBinaryHom r hr).range = (c8FourRecordBinaryImages r).card := by
  classical
  let image := c8FourRecordBinaryImages r
  let e : (c8FourRecordBinaryHom r hr).range ≃ image := {
    toFun := fun g => ⟨g.val.toAdd, by
      obtain ⟨x, hx⟩ := g.property
      rw [← hx]
      exact List.mem_toFinset.mpr (List.mem_map.mpr ⟨x.val, (hr.1 x.val).mp x.property, rfl⟩)⟩
    invFun := fun g => ⟨Multiplicative.ofAdd g.val, by
      obtain ⟨x, hx, hvalue⟩ := List.mem_map.mp (List.mem_toFinset.mp g.property)
      exact ⟨⟨x, (hr.1 x).mpr hx⟩, congrArg Multiplicative.ofAdd hvalue⟩⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_coe]

theorem c8FourRecord_rank_lower_bound
    (r : C8FourSubgroupRecord) (hr : c8FourRecordValid r) :
    Nat.log 2 (c8FourRecordBinaryImages r).card ≤ pGeneratorRank 2 (c8FourRecordSubgroup r hr) := by
  let f := c8FourRecordBinaryHom r hr
  let R := f.range
  let : CommGroup R := { (inferInstance : Group R) with
    mul_comm := fun x y => by apply Subtype.ext; exact mul_comm x.val y.val }
  have hR : ∀ x : R, x ^ 2 = 1 := by
    intro x
    apply Subtype.ext
    rw [Subgroup.coe_pow, Subgroup.coe_one, pow_two]
    apply Multiplicative.ofAdd.symm.injective
    funext k
    change x.val.toAdd k + x.val.toAdd k = 0
    exact CharTwo.add_self_eq_zero _
  have hbound := pGeneratorRank_surjective_le Nat.prime_two
    (c8Four_code_isPGroup.to_subgroup (c8FourRecordSubgroup r hr)) f.rangeRestrict f.rangeRestrict_surjective
  change pGeneratorRank 2 R ≤ _ at hbound
  rw [elementary_pGeneratorRank_eq_log_card (Ambient := R) Nat.prime_two hR,
    c8FourRecordBinaryHom_card_range] at hbound
  exact hbound

end CFSG.LargeEvenClassification.Helpers
