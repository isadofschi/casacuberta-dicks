/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/C8FourSubgroupChecks.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourCharacterCoordinates
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupCertificate
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupData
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

instance c8FourRecordInhabited : Inhabited C8FourSubgroupRecord := ⟨c8FourRecordData0⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
@[expose, irreducible] def c8FourRecord (i : Fin 896) : C8FourSubgroupRecord :=
  match i.val / 64 with
  | 0 => c8FourRecordChunk0[i.val % 64]!
  | 1 => c8FourRecordChunk1[i.val % 64]!
  | 2 => c8FourRecordChunk2[i.val % 64]!
  | 3 => c8FourRecordChunk3[i.val % 64]!
  | 4 => c8FourRecordChunk4[i.val % 64]!
  | 5 => c8FourRecordChunk5[i.val % 64]!
  | 6 => c8FourRecordChunk6[i.val % 64]!
  | 7 => c8FourRecordChunk7[i.val % 64]!
  | 8 => c8FourRecordChunk8[i.val % 64]!
  | 9 => c8FourRecordChunk9[i.val % 64]!
  | 10 => c8FourRecordChunk10[i.val % 64]!
  | 11 => c8FourRecordChunk11[i.val % 64]!
  | 12 => c8FourRecordChunk12[i.val % 64]!
  | 13 => c8FourRecordChunk13[i.val % 64]!
  | _ => c8FourRecordData0

@[expose] def c8FourKernelListsValid (r : C8FourSubgroupRecord) : Prop :=
  ∀ q : Fin 32,
    let child := c8FourRecord (r.children[q.val]!)
    child.elements = r.elements.filter (fun g => c8FourPairing (c8FourVector r g) q = 0)

instance c8FourKernelListsValid_decidable (r : C8FourSubgroupRecord) :
    Decidable (c8FourKernelListsValid r) :=
  Fintype.decidableForallFintype

@[expose] def c8FourGeneratorVectorsValid (r : C8FourSubgroupRecord) : Prop :=
  ∀ k : Fin 5, k.val < r.generators.length →
    c8FourVector r r.generators[k.val]! = Fin.ofNat 32 (2 ^ k.val)

instance c8FourGeneratorVectorsValid_decidable (r : C8FourSubgroupRecord) :
    Decidable (c8FourGeneratorVectorsValid r) := inferInstanceAs (Decidable (∀ k : Fin 5,
      k.val < r.generators.length → c8FourVector r r.generators[k.val]! = Fin.ofNat 32 (2 ^ k.val)))

end CFSG.LargeEvenClassification.Helpers
