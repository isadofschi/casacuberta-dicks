/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `Certificates/Certificate91.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupCertificate
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChecks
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

open CFSG CFSG.LargeEvenClassification CFSG.LargeEvenClassification.Helpers

namespace CertificateChecks.Batch91

open CFSG CFSG.LargeEvenClassification CFSG.LargeEvenClassification.Helpers

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData320_kernels : c8FourKernelListsValid c8FourRecordData320 := by
  decide +kernel

private theorem c8FourRecordData320_vectors : c8FourGeneratorVectorsValid c8FourRecordData320 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData321_kernels : c8FourKernelListsValid c8FourRecordData321 := by
  decide +kernel

private theorem c8FourRecordData321_vectors : c8FourGeneratorVectorsValid c8FourRecordData321 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData322_kernels : c8FourKernelListsValid c8FourRecordData322 := by
  decide +kernel

private theorem c8FourRecordData322_vectors : c8FourGeneratorVectorsValid c8FourRecordData322 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData323_kernels : c8FourKernelListsValid c8FourRecordData323 := by
  decide +kernel

private theorem c8FourRecordData323_vectors : c8FourGeneratorVectorsValid c8FourRecordData323 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData324_kernels : c8FourKernelListsValid c8FourRecordData324 := by
  decide +kernel

private theorem c8FourRecordData324_vectors : c8FourGeneratorVectorsValid c8FourRecordData324 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData325_kernels : c8FourKernelListsValid c8FourRecordData325 := by
  decide +kernel

private theorem c8FourRecordData325_vectors : c8FourGeneratorVectorsValid c8FourRecordData325 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData326_kernels : c8FourKernelListsValid c8FourRecordData326 := by
  decide +kernel

private theorem c8FourRecordData326_vectors : c8FourGeneratorVectorsValid c8FourRecordData326 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData327_kernels : c8FourKernelListsValid c8FourRecordData327 := by
  decide +kernel

private theorem c8FourRecordData327_vectors : c8FourGeneratorVectorsValid c8FourRecordData327 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData328_kernels : c8FourKernelListsValid c8FourRecordData328 := by
  decide +kernel

private theorem c8FourRecordData328_vectors : c8FourGeneratorVectorsValid c8FourRecordData328 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData329_kernels : c8FourKernelListsValid c8FourRecordData329 := by
  decide +kernel

private theorem c8FourRecordData329_vectors : c8FourGeneratorVectorsValid c8FourRecordData329 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData330_kernels : c8FourKernelListsValid c8FourRecordData330 := by
  decide +kernel

private theorem c8FourRecordData330_vectors : c8FourGeneratorVectorsValid c8FourRecordData330 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData331_kernels : c8FourKernelListsValid c8FourRecordData331 := by
  decide +kernel

private theorem c8FourRecordData331_vectors : c8FourGeneratorVectorsValid c8FourRecordData331 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData332_kernels : c8FourKernelListsValid c8FourRecordData332 := by
  decide +kernel

private theorem c8FourRecordData332_vectors : c8FourGeneratorVectorsValid c8FourRecordData332 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData333_kernels : c8FourKernelListsValid c8FourRecordData333 := by
  decide +kernel

private theorem c8FourRecordData333_vectors : c8FourGeneratorVectorsValid c8FourRecordData333 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData334_kernels : c8FourKernelListsValid c8FourRecordData334 := by
  decide +kernel

private theorem c8FourRecordData334_vectors : c8FourGeneratorVectorsValid c8FourRecordData334 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData335_kernels : c8FourKernelListsValid c8FourRecordData335 := by
  decide +kernel

private theorem c8FourRecordData335_vectors : c8FourGeneratorVectorsValid c8FourRecordData335 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData336_kernels : c8FourKernelListsValid c8FourRecordData336 := by
  decide +kernel

private theorem c8FourRecordData336_vectors : c8FourGeneratorVectorsValid c8FourRecordData336 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData337_kernels : c8FourKernelListsValid c8FourRecordData337 := by
  decide +kernel

private theorem c8FourRecordData337_vectors : c8FourGeneratorVectorsValid c8FourRecordData337 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData338_kernels : c8FourKernelListsValid c8FourRecordData338 := by
  decide +kernel

private theorem c8FourRecordData338_vectors : c8FourGeneratorVectorsValid c8FourRecordData338 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData339_kernels : c8FourKernelListsValid c8FourRecordData339 := by
  decide +kernel

private theorem c8FourRecordData339_vectors : c8FourGeneratorVectorsValid c8FourRecordData339 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData340_kernels : c8FourKernelListsValid c8FourRecordData340 := by
  decide +kernel

private theorem c8FourRecordData340_vectors : c8FourGeneratorVectorsValid c8FourRecordData340 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData341_kernels : c8FourKernelListsValid c8FourRecordData341 := by
  decide +kernel

private theorem c8FourRecordData341_vectors : c8FourGeneratorVectorsValid c8FourRecordData341 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData342_kernels : c8FourKernelListsValid c8FourRecordData342 := by
  decide +kernel

private theorem c8FourRecordData342_vectors : c8FourGeneratorVectorsValid c8FourRecordData342 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData343_kernels : c8FourKernelListsValid c8FourRecordData343 := by
  decide +kernel

private theorem c8FourRecordData343_vectors : c8FourGeneratorVectorsValid c8FourRecordData343 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData344_kernels : c8FourKernelListsValid c8FourRecordData344 := by
  decide +kernel

private theorem c8FourRecordData344_vectors : c8FourGeneratorVectorsValid c8FourRecordData344 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData345_kernels : c8FourKernelListsValid c8FourRecordData345 := by
  decide +kernel

private theorem c8FourRecordData345_vectors : c8FourGeneratorVectorsValid c8FourRecordData345 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData346_kernels : c8FourKernelListsValid c8FourRecordData346 := by
  decide +kernel

private theorem c8FourRecordData346_vectors : c8FourGeneratorVectorsValid c8FourRecordData346 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData347_kernels : c8FourKernelListsValid c8FourRecordData347 := by
  decide +kernel

private theorem c8FourRecordData347_vectors : c8FourGeneratorVectorsValid c8FourRecordData347 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData348_kernels : c8FourKernelListsValid c8FourRecordData348 := by
  decide +kernel

private theorem c8FourRecordData348_vectors : c8FourGeneratorVectorsValid c8FourRecordData348 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData349_kernels : c8FourKernelListsValid c8FourRecordData349 := by
  decide +kernel

private theorem c8FourRecordData349_vectors : c8FourGeneratorVectorsValid c8FourRecordData349 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData350_kernels : c8FourKernelListsValid c8FourRecordData350 := by
  decide +kernel

private theorem c8FourRecordData350_vectors : c8FourGeneratorVectorsValid c8FourRecordData350 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData351_kernels : c8FourKernelListsValid c8FourRecordData351 := by
  decide +kernel

private theorem c8FourRecordData351_vectors : c8FourGeneratorVectorsValid c8FourRecordData351 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData352_kernels : c8FourKernelListsValid c8FourRecordData352 := by
  decide +kernel

private theorem c8FourRecordData352_vectors : c8FourGeneratorVectorsValid c8FourRecordData352 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData353_kernels : c8FourKernelListsValid c8FourRecordData353 := by
  decide +kernel

private theorem c8FourRecordData353_vectors : c8FourGeneratorVectorsValid c8FourRecordData353 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData354_kernels : c8FourKernelListsValid c8FourRecordData354 := by
  decide +kernel

private theorem c8FourRecordData354_vectors : c8FourGeneratorVectorsValid c8FourRecordData354 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData355_kernels : c8FourKernelListsValid c8FourRecordData355 := by
  decide +kernel

private theorem c8FourRecordData355_vectors : c8FourGeneratorVectorsValid c8FourRecordData355 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData356_kernels : c8FourKernelListsValid c8FourRecordData356 := by
  decide +kernel

private theorem c8FourRecordData356_vectors : c8FourGeneratorVectorsValid c8FourRecordData356 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData357_kernels : c8FourKernelListsValid c8FourRecordData357 := by
  decide +kernel

private theorem c8FourRecordData357_vectors : c8FourGeneratorVectorsValid c8FourRecordData357 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData358_kernels : c8FourKernelListsValid c8FourRecordData358 := by
  decide +kernel

private theorem c8FourRecordData358_vectors : c8FourGeneratorVectorsValid c8FourRecordData358 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData359_kernels : c8FourKernelListsValid c8FourRecordData359 := by
  decide +kernel

private theorem c8FourRecordData359_vectors : c8FourGeneratorVectorsValid c8FourRecordData359 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData360_kernels : c8FourKernelListsValid c8FourRecordData360 := by
  decide +kernel

private theorem c8FourRecordData360_vectors : c8FourGeneratorVectorsValid c8FourRecordData360 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData361_kernels : c8FourKernelListsValid c8FourRecordData361 := by
  decide +kernel

private theorem c8FourRecordData361_vectors : c8FourGeneratorVectorsValid c8FourRecordData361 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData362_kernels : c8FourKernelListsValid c8FourRecordData362 := by
  decide +kernel

private theorem c8FourRecordData362_vectors : c8FourGeneratorVectorsValid c8FourRecordData362 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData363_kernels : c8FourKernelListsValid c8FourRecordData363 := by
  decide +kernel

private theorem c8FourRecordData363_vectors : c8FourGeneratorVectorsValid c8FourRecordData363 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData364_kernels : c8FourKernelListsValid c8FourRecordData364 := by
  decide +kernel

private theorem c8FourRecordData364_vectors : c8FourGeneratorVectorsValid c8FourRecordData364 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData365_kernels : c8FourKernelListsValid c8FourRecordData365 := by
  decide +kernel

private theorem c8FourRecordData365_vectors : c8FourGeneratorVectorsValid c8FourRecordData365 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData366_kernels : c8FourKernelListsValid c8FourRecordData366 := by
  decide +kernel

private theorem c8FourRecordData366_vectors : c8FourGeneratorVectorsValid c8FourRecordData366 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData367_kernels : c8FourKernelListsValid c8FourRecordData367 := by
  decide +kernel

private theorem c8FourRecordData367_vectors : c8FourGeneratorVectorsValid c8FourRecordData367 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData368_kernels : c8FourKernelListsValid c8FourRecordData368 := by
  decide +kernel

private theorem c8FourRecordData368_vectors : c8FourGeneratorVectorsValid c8FourRecordData368 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData369_kernels : c8FourKernelListsValid c8FourRecordData369 := by
  decide +kernel

private theorem c8FourRecordData369_vectors : c8FourGeneratorVectorsValid c8FourRecordData369 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData370_kernels : c8FourKernelListsValid c8FourRecordData370 := by
  decide +kernel

private theorem c8FourRecordData370_vectors : c8FourGeneratorVectorsValid c8FourRecordData370 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData371_kernels : c8FourKernelListsValid c8FourRecordData371 := by
  decide +kernel

private theorem c8FourRecordData371_vectors : c8FourGeneratorVectorsValid c8FourRecordData371 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData372_kernels : c8FourKernelListsValid c8FourRecordData372 := by
  decide +kernel

private theorem c8FourRecordData372_vectors : c8FourGeneratorVectorsValid c8FourRecordData372 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData373_kernels : c8FourKernelListsValid c8FourRecordData373 := by
  decide +kernel

private theorem c8FourRecordData373_vectors : c8FourGeneratorVectorsValid c8FourRecordData373 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData374_kernels : c8FourKernelListsValid c8FourRecordData374 := by
  decide +kernel

private theorem c8FourRecordData374_vectors : c8FourGeneratorVectorsValid c8FourRecordData374 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData375_kernels : c8FourKernelListsValid c8FourRecordData375 := by
  decide +kernel

private theorem c8FourRecordData375_vectors : c8FourGeneratorVectorsValid c8FourRecordData375 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData376_kernels : c8FourKernelListsValid c8FourRecordData376 := by
  decide +kernel

private theorem c8FourRecordData376_vectors : c8FourGeneratorVectorsValid c8FourRecordData376 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData377_kernels : c8FourKernelListsValid c8FourRecordData377 := by
  decide +kernel

private theorem c8FourRecordData377_vectors : c8FourGeneratorVectorsValid c8FourRecordData377 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData378_kernels : c8FourKernelListsValid c8FourRecordData378 := by
  decide +kernel

private theorem c8FourRecordData378_vectors : c8FourGeneratorVectorsValid c8FourRecordData378 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData379_kernels : c8FourKernelListsValid c8FourRecordData379 := by
  decide +kernel

private theorem c8FourRecordData379_vectors : c8FourGeneratorVectorsValid c8FourRecordData379 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData380_kernels : c8FourKernelListsValid c8FourRecordData380 := by
  decide +kernel

private theorem c8FourRecordData380_vectors : c8FourGeneratorVectorsValid c8FourRecordData380 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData381_kernels : c8FourKernelListsValid c8FourRecordData381 := by
  decide +kernel

private theorem c8FourRecordData381_vectors : c8FourGeneratorVectorsValid c8FourRecordData381 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData382_kernels : c8FourKernelListsValid c8FourRecordData382 := by
  decide +kernel

private theorem c8FourRecordData382_vectors : c8FourGeneratorVectorsValid c8FourRecordData382 := by
  decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 8000000 in
private theorem c8FourRecordData383_kernels : c8FourKernelListsValid c8FourRecordData383 := by
  decide +kernel

private theorem c8FourRecordData383_vectors : c8FourGeneratorVectorsValid c8FourRecordData383 := by
  decide +kernel

end CertificateChecks.Batch91

namespace Certificates

open CertificateChecks

open CFSG CFSG.LargeEvenClassification CFSG.LargeEvenClassification.Helpers in
theorem certificate91 : (c8FourKernelListsValid c8FourRecordData320)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData320)
    ∧ (c8FourKernelListsValid c8FourRecordData321)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData321)
    ∧ (c8FourKernelListsValid c8FourRecordData322)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData322)
    ∧ (c8FourKernelListsValid c8FourRecordData323)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData323)
    ∧ (c8FourKernelListsValid c8FourRecordData324)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData324)
    ∧ (c8FourKernelListsValid c8FourRecordData325)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData325)
    ∧ (c8FourKernelListsValid c8FourRecordData326)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData326)
    ∧ (c8FourKernelListsValid c8FourRecordData327)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData327)
    ∧ (c8FourKernelListsValid c8FourRecordData328)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData328)
    ∧ (c8FourKernelListsValid c8FourRecordData329)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData329)
    ∧ (c8FourKernelListsValid c8FourRecordData330)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData330)
    ∧ (c8FourKernelListsValid c8FourRecordData331)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData331)
    ∧ (c8FourKernelListsValid c8FourRecordData332)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData332)
    ∧ (c8FourKernelListsValid c8FourRecordData333)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData333)
    ∧ (c8FourKernelListsValid c8FourRecordData334)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData334)
    ∧ (c8FourKernelListsValid c8FourRecordData335)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData335)
    ∧ (c8FourKernelListsValid c8FourRecordData336)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData336)
    ∧ (c8FourKernelListsValid c8FourRecordData337)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData337)
    ∧ (c8FourKernelListsValid c8FourRecordData338)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData338)
    ∧ (c8FourKernelListsValid c8FourRecordData339)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData339)
    ∧ (c8FourKernelListsValid c8FourRecordData340)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData340)
    ∧ (c8FourKernelListsValid c8FourRecordData341)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData341)
    ∧ (c8FourKernelListsValid c8FourRecordData342)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData342)
    ∧ (c8FourKernelListsValid c8FourRecordData343)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData343)
    ∧ (c8FourKernelListsValid c8FourRecordData344)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData344)
    ∧ (c8FourKernelListsValid c8FourRecordData345)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData345)
    ∧ (c8FourKernelListsValid c8FourRecordData346)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData346)
    ∧ (c8FourKernelListsValid c8FourRecordData347)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData347)
    ∧ (c8FourKernelListsValid c8FourRecordData348)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData348)
    ∧ (c8FourKernelListsValid c8FourRecordData349)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData349)
    ∧ (c8FourKernelListsValid c8FourRecordData350)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData350)
    ∧ (c8FourKernelListsValid c8FourRecordData351)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData351)
    ∧ (c8FourKernelListsValid c8FourRecordData352)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData352)
    ∧ (c8FourKernelListsValid c8FourRecordData353)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData353)
    ∧ (c8FourKernelListsValid c8FourRecordData354)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData354)
    ∧ (c8FourKernelListsValid c8FourRecordData355)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData355)
    ∧ (c8FourKernelListsValid c8FourRecordData356)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData356)
    ∧ (c8FourKernelListsValid c8FourRecordData357)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData357)
    ∧ (c8FourKernelListsValid c8FourRecordData358)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData358)
    ∧ (c8FourKernelListsValid c8FourRecordData359)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData359)
    ∧ (c8FourKernelListsValid c8FourRecordData360)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData360)
    ∧ (c8FourKernelListsValid c8FourRecordData361)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData361)
    ∧ (c8FourKernelListsValid c8FourRecordData362)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData362)
    ∧ (c8FourKernelListsValid c8FourRecordData363)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData363)
    ∧ (c8FourKernelListsValid c8FourRecordData364)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData364)
    ∧ (c8FourKernelListsValid c8FourRecordData365)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData365)
    ∧ (c8FourKernelListsValid c8FourRecordData366)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData366)
    ∧ (c8FourKernelListsValid c8FourRecordData367)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData367)
    ∧ (c8FourKernelListsValid c8FourRecordData368)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData368)
    ∧ (c8FourKernelListsValid c8FourRecordData369)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData369)
    ∧ (c8FourKernelListsValid c8FourRecordData370)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData370)
    ∧ (c8FourKernelListsValid c8FourRecordData371)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData371)
    ∧ (c8FourKernelListsValid c8FourRecordData372)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData372)
    ∧ (c8FourKernelListsValid c8FourRecordData373)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData373)
    ∧ (c8FourKernelListsValid c8FourRecordData374)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData374)
    ∧ (c8FourKernelListsValid c8FourRecordData375)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData375)
    ∧ (c8FourKernelListsValid c8FourRecordData376)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData376)
    ∧ (c8FourKernelListsValid c8FourRecordData377)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData377)
    ∧ (c8FourKernelListsValid c8FourRecordData378)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData378)
    ∧ (c8FourKernelListsValid c8FourRecordData379)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData379)
    ∧ (c8FourKernelListsValid c8FourRecordData380)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData380)
    ∧ (c8FourKernelListsValid c8FourRecordData381)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData381)
    ∧ (c8FourKernelListsValid c8FourRecordData382)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData382)
    ∧ (c8FourKernelListsValid c8FourRecordData383)
    ∧ (c8FourGeneratorVectorsValid c8FourRecordData383) := by
  exact ⟨CertificateChecks.Batch91.c8FourRecordData320_kernels, CertificateChecks.Batch91.c8FourRecordData320_vectors, CertificateChecks.Batch91.c8FourRecordData321_kernels, CertificateChecks.Batch91.c8FourRecordData321_vectors, CertificateChecks.Batch91.c8FourRecordData322_kernels, CertificateChecks.Batch91.c8FourRecordData322_vectors, CertificateChecks.Batch91.c8FourRecordData323_kernels, CertificateChecks.Batch91.c8FourRecordData323_vectors, CertificateChecks.Batch91.c8FourRecordData324_kernels, CertificateChecks.Batch91.c8FourRecordData324_vectors, CertificateChecks.Batch91.c8FourRecordData325_kernels, CertificateChecks.Batch91.c8FourRecordData325_vectors, CertificateChecks.Batch91.c8FourRecordData326_kernels, CertificateChecks.Batch91.c8FourRecordData326_vectors, CertificateChecks.Batch91.c8FourRecordData327_kernels, CertificateChecks.Batch91.c8FourRecordData327_vectors, CertificateChecks.Batch91.c8FourRecordData328_kernels, CertificateChecks.Batch91.c8FourRecordData328_vectors, CertificateChecks.Batch91.c8FourRecordData329_kernels, CertificateChecks.Batch91.c8FourRecordData329_vectors, CertificateChecks.Batch91.c8FourRecordData330_kernels, CertificateChecks.Batch91.c8FourRecordData330_vectors, CertificateChecks.Batch91.c8FourRecordData331_kernels, CertificateChecks.Batch91.c8FourRecordData331_vectors, CertificateChecks.Batch91.c8FourRecordData332_kernels, CertificateChecks.Batch91.c8FourRecordData332_vectors, CertificateChecks.Batch91.c8FourRecordData333_kernels, CertificateChecks.Batch91.c8FourRecordData333_vectors, CertificateChecks.Batch91.c8FourRecordData334_kernels, CertificateChecks.Batch91.c8FourRecordData334_vectors, CertificateChecks.Batch91.c8FourRecordData335_kernels, CertificateChecks.Batch91.c8FourRecordData335_vectors, CertificateChecks.Batch91.c8FourRecordData336_kernels, CertificateChecks.Batch91.c8FourRecordData336_vectors, CertificateChecks.Batch91.c8FourRecordData337_kernels, CertificateChecks.Batch91.c8FourRecordData337_vectors, CertificateChecks.Batch91.c8FourRecordData338_kernels, CertificateChecks.Batch91.c8FourRecordData338_vectors, CertificateChecks.Batch91.c8FourRecordData339_kernels, CertificateChecks.Batch91.c8FourRecordData339_vectors, CertificateChecks.Batch91.c8FourRecordData340_kernels, CertificateChecks.Batch91.c8FourRecordData340_vectors, CertificateChecks.Batch91.c8FourRecordData341_kernels, CertificateChecks.Batch91.c8FourRecordData341_vectors, CertificateChecks.Batch91.c8FourRecordData342_kernels, CertificateChecks.Batch91.c8FourRecordData342_vectors, CertificateChecks.Batch91.c8FourRecordData343_kernels, CertificateChecks.Batch91.c8FourRecordData343_vectors, CertificateChecks.Batch91.c8FourRecordData344_kernels, CertificateChecks.Batch91.c8FourRecordData344_vectors, CertificateChecks.Batch91.c8FourRecordData345_kernels, CertificateChecks.Batch91.c8FourRecordData345_vectors, CertificateChecks.Batch91.c8FourRecordData346_kernels, CertificateChecks.Batch91.c8FourRecordData346_vectors, CertificateChecks.Batch91.c8FourRecordData347_kernels, CertificateChecks.Batch91.c8FourRecordData347_vectors, CertificateChecks.Batch91.c8FourRecordData348_kernels, CertificateChecks.Batch91.c8FourRecordData348_vectors, CertificateChecks.Batch91.c8FourRecordData349_kernels, CertificateChecks.Batch91.c8FourRecordData349_vectors, CertificateChecks.Batch91.c8FourRecordData350_kernels, CertificateChecks.Batch91.c8FourRecordData350_vectors, CertificateChecks.Batch91.c8FourRecordData351_kernels, CertificateChecks.Batch91.c8FourRecordData351_vectors, CertificateChecks.Batch91.c8FourRecordData352_kernels, CertificateChecks.Batch91.c8FourRecordData352_vectors, CertificateChecks.Batch91.c8FourRecordData353_kernels, CertificateChecks.Batch91.c8FourRecordData353_vectors, CertificateChecks.Batch91.c8FourRecordData354_kernels, CertificateChecks.Batch91.c8FourRecordData354_vectors, CertificateChecks.Batch91.c8FourRecordData355_kernels, CertificateChecks.Batch91.c8FourRecordData355_vectors, CertificateChecks.Batch91.c8FourRecordData356_kernels, CertificateChecks.Batch91.c8FourRecordData356_vectors, CertificateChecks.Batch91.c8FourRecordData357_kernels, CertificateChecks.Batch91.c8FourRecordData357_vectors, CertificateChecks.Batch91.c8FourRecordData358_kernels, CertificateChecks.Batch91.c8FourRecordData358_vectors, CertificateChecks.Batch91.c8FourRecordData359_kernels, CertificateChecks.Batch91.c8FourRecordData359_vectors, CertificateChecks.Batch91.c8FourRecordData360_kernels, CertificateChecks.Batch91.c8FourRecordData360_vectors, CertificateChecks.Batch91.c8FourRecordData361_kernels, CertificateChecks.Batch91.c8FourRecordData361_vectors, CertificateChecks.Batch91.c8FourRecordData362_kernels, CertificateChecks.Batch91.c8FourRecordData362_vectors, CertificateChecks.Batch91.c8FourRecordData363_kernels, CertificateChecks.Batch91.c8FourRecordData363_vectors, CertificateChecks.Batch91.c8FourRecordData364_kernels, CertificateChecks.Batch91.c8FourRecordData364_vectors, CertificateChecks.Batch91.c8FourRecordData365_kernels, CertificateChecks.Batch91.c8FourRecordData365_vectors, CertificateChecks.Batch91.c8FourRecordData366_kernels, CertificateChecks.Batch91.c8FourRecordData366_vectors, CertificateChecks.Batch91.c8FourRecordData367_kernels, CertificateChecks.Batch91.c8FourRecordData367_vectors, CertificateChecks.Batch91.c8FourRecordData368_kernels, CertificateChecks.Batch91.c8FourRecordData368_vectors, CertificateChecks.Batch91.c8FourRecordData369_kernels, CertificateChecks.Batch91.c8FourRecordData369_vectors, CertificateChecks.Batch91.c8FourRecordData370_kernels, CertificateChecks.Batch91.c8FourRecordData370_vectors, CertificateChecks.Batch91.c8FourRecordData371_kernels, CertificateChecks.Batch91.c8FourRecordData371_vectors, CertificateChecks.Batch91.c8FourRecordData372_kernels, CertificateChecks.Batch91.c8FourRecordData372_vectors, CertificateChecks.Batch91.c8FourRecordData373_kernels, CertificateChecks.Batch91.c8FourRecordData373_vectors, CertificateChecks.Batch91.c8FourRecordData374_kernels, CertificateChecks.Batch91.c8FourRecordData374_vectors, CertificateChecks.Batch91.c8FourRecordData375_kernels, CertificateChecks.Batch91.c8FourRecordData375_vectors, CertificateChecks.Batch91.c8FourRecordData376_kernels, CertificateChecks.Batch91.c8FourRecordData376_vectors, CertificateChecks.Batch91.c8FourRecordData377_kernels, CertificateChecks.Batch91.c8FourRecordData377_vectors, CertificateChecks.Batch91.c8FourRecordData378_kernels, CertificateChecks.Batch91.c8FourRecordData378_vectors, CertificateChecks.Batch91.c8FourRecordData379_kernels, CertificateChecks.Batch91.c8FourRecordData379_vectors, CertificateChecks.Batch91.c8FourRecordData380_kernels, CertificateChecks.Batch91.c8FourRecordData380_vectors, CertificateChecks.Batch91.c8FourRecordData381_kernels, CertificateChecks.Batch91.c8FourRecordData381_vectors, CertificateChecks.Batch91.c8FourRecordData382_kernels, CertificateChecks.Batch91.c8FourRecordData382_vectors, CertificateChecks.Batch91.c8FourRecordData383_kernels, CertificateChecks.Batch91.c8FourRecordData383_vectors⟩

end Certificates
