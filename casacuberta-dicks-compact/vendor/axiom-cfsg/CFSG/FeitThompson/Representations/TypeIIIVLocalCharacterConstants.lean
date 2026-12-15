/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIIIVLocalCharacterConstants.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
import CFSG.FeitThompson.Representations.PrimeTIUniformNonprincipalConstants
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Tactic.Basify
public import Std.Tactic.BVDecide.Normalize.Prop

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup CFSG.FeitThompson.Prep06

variable {G : Type*} [Group G] {M W₁ W₂ : Subgroup G}

theorem natCard_subgroupOf_eq_of_le (hle : W₁ ≤ M) :
    Nat.card ↥(W₁.subgroupOf M) = Nat.card ↥W₁ :=
  Nat.card_eq_of_bijective _ (Subgroup.subgroupOfEquivOfLe hle).bijective

theorem IsWitnessedPConfiguration.isPrimeCyclicTIHyp_subgroupOf [Finite G]
    (hodd : Odd (Nat.card G)) {U : Subgroup G} (hc : IsWitnessedPConfiguration M U W₁ W₂) :
    IsPrimeCyclicTIHyp (derivedOf M) (W₁.subgroupOf M) (W₂.subgroupOf M) := by
  have hModd : Odd (Nat.card ↥M) := hodd.of_dvd_nat (Subgroup.card_subgroup_dvd_card M)
  have hKeq : derivedOf M = (⁅M, M⁆ : Subgroup G).subgroupOf M := by
    rw [derivedOf_eq, Subgroup.subgroupOf, ← Subgroup.map_subtype_commutator M,
      Subgroup.comap_map_eq_self_of_injective M.subtype_injective]
  have hcard1 : Nat.card ↥(W₁.subgroupOf M) = Nat.card ↥W₁ :=
    Nat.card_eq_of_bijective _ (Subgroup.subgroupOfEquivOfLe hc.le_M_W₁).bijective
  have hcard2 : Nat.card ↥(W₂.subgroupOf M) = Nat.card ↥W₂ :=
    Nat.card_eq_of_bijective _ (Subgroup.subgroupOfEquivOfLe hc.le_M_W₂).bijective
  have hcardK : Nat.card ↥(derivedOf M) = Nat.card ↥(⁅M, M⁆ : Subgroup G) := by
    rw [hKeq]
    exact Nat.card_eq_of_bijective _
      (Subgroup.subgroupOfEquivOfLe (Subgroup.commutator_le_self M)).bijective
  have hcardW : Nat.card ↥((W₁ ⊔ W₂).subgroupOf M) = Nat.card ↥(W₁ ⊔ W₂ : Subgroup G) :=
    Nat.card_eq_of_bijective _ (Subgroup.subgroupOfEquivOfLe hc.le_M_sup_W₁_W₂).bijective
  have hcompl := hc.isComplement'_subgroupOf_commutator_W₁
  rw [← hKeq] at hcompl
  refine
  { normal := hKeq ▸ normal_subgroupOf_commutator_self M
    mul_eq_univ := Set.eq_univ_of_forall fun g => ?_
    inf_eq_bot := disjoint_iff.1 hcompl.disjoint
    coprime_natCard := by
      rw [hcardK, hcard1]; exact hc.coprime_natCard_W₁_natCard_commutator.symm
    left_ne_bot := fun hbot => hc.ne_bot_W₁ (Subgroup.card_eq_one.1
      (by rw [← hcard1, hbot]; simp))
    right_ne_bot := fun hbot => hc.ne_bot_W₂ (Subgroup.card_eq_one.1
      (by rw [← hcard2, hbot]; simp))
    isCyclic_left := isCyclic_of_surjective (hH := hc.isCyclic_W₁) _
      (Subgroup.subgroupOfEquivOfLe hc.le_M_W₁).symm.surjective
    isCyclic_right := isCyclic_of_surjective (hH := hc.isCyclic_W₂) _
      (Subgroup.subgroupOfEquivOfLe hc.le_M_W₂).symm.surjective
    right_le := hKeq ▸ Subgroup.comap_mono
      (hc.le_hallCore_W₂.trans hc.hallCore_le_commutator)
    centralizer_eq := ?_
    odd_natCard := ?_ }
  ·
    obtain ⟨⟨k, w⟩, hkw, -⟩ := hcompl.existsUnique g
    exact ⟨(k : ↥M), k.2, (w : ↥M), w.2, hkw⟩
  ·
    intro x hx hx1
    have hxG : (x : G) ∈ W₁ := hx
    have hxG1 : (x : G) ≠ 1 := fun hcon => hx1 (Subtype.ext hcon)
    have hkey := hc.inf_centralizer_eq_W₂ (x : G) hxG hxG1
    have hcen : (Subgroup.centralizer ({x} : Set ↥M))
        = (Subgroup.centralizer ({(x : G)} : Set G)).subgroupOf M := by
      ext y
      simp [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, Subgroup.mem_subgroupOf, Subtype.ext_iff]
    rw [hKeq, hcen, Subgroup.subgroupOf, Subgroup.subgroupOf, ← Subgroup.comap_inf, hkey,
      Subgroup.subgroupOf]
  ·
    rw [hcard1, hcard2, ← hc.natCard_sup_W₁_W₂, ← hcardW]
    exact hModd.of_dvd_nat (Subgroup.card_subgroup_dvd_card _)

variable [Fintype G]

theorem rowData_w_eq
    (h : IsPrimeCyclicTIHyp (derivedOf M) (W₁.subgroupOf M) (W₂.subgroupOf M))
    {σ : ↥(classFun ↥(W₁.subgroupOf M ⊔ W₂.subgroupOf M)) →ₗ[ℂ] ↥(classFun ↥M)}
    {w : ↑(Irr ↥(W₁.subgroupOf M)) → ↑(Irr ↥(W₂.subgroupOf M)) →
      ↥(classFun ↥(W₁.subgroupOf M ⊔ W₂.subgroupOf M))}
    {l : ↑(Irr ↥(W₁.subgroupOf M)) → ↥M → ℂ}
    (hrow : IsRowData M W₁ W₂ σ w l) (i : Irr ↥(W₁.subgroupOf M))
    (j : Irr ↥(W₂.subgroupOf M)) :
    w i j = h.isCyclicTIPair.basisProdIrr (i, j) := by
  refine Subtype.ext (funext fun z => ?_)
  obtain ⟨x, hx, y, hy, hxy⟩ := h.exists_mul_eq_of_mem_sup z.2
  rw [IsCyclicTIPair.coe_basisProdIrr_apply]
  have hz : z = (⟨x * y, hxy ▸ z.2⟩ : ↥(W₁.subgroupOf M ⊔ W₂.subgroupOf M)) :=
    Subtype.ext hxy.symm
  rw [hz, hrow.prod i j ⟨x, hx⟩ ⟨y, hy⟩ _ rfl,
    h.isCyclicTIPair.prodChar_apply_mul _ _ hx hy]

theorem rowData_l_eq
    (h : IsPrimeCyclicTIHyp (derivedOf M) (W₁.subgroupOf M) (W₂.subgroupOf M))
    {σ : ↥(classFun ↥(W₁.subgroupOf M ⊔ W₂.subgroupOf M)) →ₗ[ℂ] ↥(classFun ↥M)}
    {w : ↑(Irr ↥(W₁.subgroupOf M)) → ↑(Irr ↥(W₂.subgroupOf M)) →
      ↥(classFun ↥(W₁.subgroupOf M ⊔ W₂.subgroupOf M))}
    {l : ↑(Irr ↥(W₁.subgroupOf M)) → ↥M → ℂ}
    (hrow : IsRowData M W₁ W₂ σ w l) (i : Irr ↥(W₁.subgroupOf M)) :
    l i = h.inflateLeft i := by
  funext z
  obtain ⟨k, hk, v, hv, rfl⟩ := h.exists_decomp z
  rw [hrow.infl i ⟨k, hk⟩ ⟨v, hv⟩ _ rfl, h.inflateLeft_apply_mul i hk hv]

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson.Prep06

universe u

open scoped Classical in
theorem FPF_type_iii_v_local_character_constants
    (hprime : Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    Statements.FPF_type_iii_v_local_character_constants.{u} := by
  intro G _ _ hG M U W₁ W₂ hM htype hc
  have h := hc.isPrimeCyclicTIHyp_subgroupOf hG.odd
  have hModd : Odd (Nat.card ↥M) := hG.odd.of_dvd_nat (Subgroup.card_subgroup_dvd_card M)
  have hcard1 : Nat.card ↥(W₁.subgroupOf M) = Nat.card ↥W₁ :=
    natCard_subgroupOf_eq_of_le hc.le_M_W₁
  have hcard2 : Nat.card ↥(W₂.subgroupOf M) = Nat.card ↥W₂ :=
    natCard_subgroupOf_eq_of_le hc.le_M_W₂
  have hp : (Nat.card ↥(W₂.subgroupOf M)).Prime := by
    rw [hcard2]; exact hprime G hG M U W₁ W₂ hM htype hc
  have hW₂le : W₂.subgroupOf M ≤ commutator ↥M := derivedOf_eq M ▸ h.right_le
  refine ⟨h.exists_isCyclicTIIsometry, ?_, ?_⟩
  ·
    intro σ w l hrow j
    rw [rowData_w_eq h hrow]
    exact h.existsUnique_primeTISign hrow.isometry j
  ·
    intro σ w l δ μ hsetup
    have hσ := hsetup.isometry
    have hδ : ∀ j, δ j = h.primeTISign σ j := by
      intro j
      refine (h.existsUnique_primeTISign hσ j).unique ⟨hsetup.sign j, ?_⟩
        ⟨h.primeTISign_eq_one_or_eq_neg_one j, ?_⟩
      · rw [← rowData_w_eq h hsetup.toIsRowData]
        exact hsetup.mu_zero_mem j
      · exact h.primeTIirr_principal_left (σ := σ) j ▸
          h.primeTIirr_principal_left_mem_Irr hσ j
    have hμ : ∀ i j, μ i j = h.primeTIirr σ i j := by
      intro i j
      rw [hsetup.mu_eq i j, rowData_l_eq h hsetup.toIsRowData i,
        rowData_w_eq h hsetup.toIsRowData, hδ j, h.primeTIirr_eq_mul i j,
        h.primeTIirr_principal_left]
    obtain ⟨d, hdodd, hd1, s, hspm, n, hneven, hn2, hdn, hall⟩ :=
      h.exists_primeTIirr_constants hσ hModd hp hW₂le
    have hdt : ((d.toNat : ℤ)) = d := Int.toNat_of_nonneg (by omega)
    have hnt : ((n.toNat : ℤ)) = n := Int.toNat_of_nonneg (by omega)
    refine ⟨d.toNat, n.toNat, (s : ℂ), ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · obtain ⟨t, ht⟩ := hdodd; exact ⟨t.toNat, by omega⟩
    · omega
    · rcases hspm with h1 | h1 <;> rw [h1] <;> norm_num
    · obtain ⟨t, ht⟩ := hneven; exact ⟨t.toNat, by omega⟩
    · omega
    · intro i j hj
      rw [hμ i j, (hall i j hj).1]
      exact_mod_cast hdt.symm
    · intro j hj
      rw [hδ j, (hall (principalIrr _) j hj).2.2]
    · have hz : (d.toNat : ℤ) - s = (n.toNat : ℤ) * (Nat.card ↥W₁ : ℤ) := by
        rw [hdt, hnt, hdn, hcard1]
      exact_mod_cast congrArg (fun z : ℤ => (z : ℂ)) hz

end CFSG.FeitThompson.Proofs
