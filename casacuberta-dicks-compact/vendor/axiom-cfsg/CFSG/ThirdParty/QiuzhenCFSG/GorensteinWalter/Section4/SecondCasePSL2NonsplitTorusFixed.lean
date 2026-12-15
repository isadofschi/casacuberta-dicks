/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCasePSL2NonsplitTorusFixed.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `zpow_*` lemmas qualified with `_root_` (ambiguous with `Matrix.` under `open Matrix`).
-- VENDOR: bare `one_apply`, `mul_apply` → `Matrix.one_apply`, `Matrix.mul_apply` (new root lemmas shadow them).

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearRingEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2ConcreteNonsplitTorusCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2TorusCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2InnerNonsplitTorusFieldFixed
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2NonsplitTorusFieldFixed
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ProjectiveSemilinear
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
public import Mathlib.Algebra.Field.Defs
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
public import Mathlib.Algebra.Order.Ring.GeomSum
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
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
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
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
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
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The nonsplit-half fixed-field divisibility for the semilinear conjugate

This is the nonsplit half of the `hU0fixed` transport used by the
equation-(4) PSL₂ branch, mirroring the split half
`pGammaL2_splitTorus_semilinearConjugate_fixedSubfield`.  Let
`sigma : K ≃+* K` be an odd prime-order coefficient automorphism,
`z : PGL2 K` a projective matrix, `lam` a nonsquare of `K` fixed by
`sigma`, and `A` a subgroup of the concrete nonsplit torus
`U := pgl2ConcreteNonsplitTorus K lam` whose image lies in the derived
`PSL₂` layer.  Assume that for every `x ∈ A` the semilinear conjugate
`z · σ̃(x) · z⁻¹` equals `x`, where `σ̃ := pgl2FieldAut K sigma` applies
`sigma` to the matrix entries.

Then `|A| ∣ (|Fix σ| + 1)/2`.  The proof splits on whether `σ̃` fixes `A`
pointwise:

* diagonal case: `A` embeds into the `σ̃`-fixed part of the torus, which
  has `|R| + 1` elements (`R := Fix σ`); intersecting with the derived
  `PSL₂` layer halves this, so
  `pGammaL2_pureField_innerNonsplitTorus_fixedSubfield` gives the half
  divisibility directly;
* moved case: the matrix conjugation equation
  `M · σ(N) · M⁻¹ = μ · N` for the lift `x = mk N`, `N = !![a, b·lam; b, a]`
  forces, by traces and determinants (with `2 ≠ 0`), the sign-flip
  `σ(a)·b = −σ(b)·a`, i.e. `σ̃(x) = x⁻¹`; an odd-order automorphism cannot
  invert an element (`mulAut_inverted_sq_eq_one` collapses inversion to
  `x² = 1`), so `x = x⁻¹`, contradicting that `x` was moved.  Hence the
  moved case is empty and no parity hypothesis is needed.

Note that the endpoint is `(|R| + 1)/2`, not `(|R| − 1)/2`: the nonsplit
torus has `|K| + 1` elements and its `sigma`-fixed part `|R| + 1`, while the
`(±)`-split that appears in the split half comes from the split torus
`|K| − 1` / fixed units `|R| − 1`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open Matrix
open scoped MatrixGroups

universe u

private lemma two_ne_zero_of_odd_card (K : Type u) [Field K] [Finite K]
    (hodd : Odd (Nat.card K)) : (2 : K) ≠ 0 := by
  intro h2
  let : Fintype K := Fintype.ofFinite K
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hdvd_char : ringChar K ∣ 2 := (CharP.cast_eq_zero_iff K (ringChar K) 2).mp h2
  have hchar2 : ringChar K = 2 := by
    rcases hdvd_char with ⟨c, hc⟩
    cases c with
    | zero => norm_num at hc
    | succ c =>
        cases c with
        | zero => omega
        | succ c =>
            exfalso
            have hrc_pos : 0 < ringChar K := by
              by_contra h
              have hz : ringChar K = 0 := by omega
              rw [hz] at hc
              norm_num at hc
            have hrc_le : ringChar K ≤ 1 := by nlinarith
            have hrc1 : ringChar K = 1 := by omega
            have hsub : Subsingleton K := (ringChar.ringChar_eq_one (R := K)).mp hrc1
            exact not_subsingleton K hsub
  have hdvd_card : 2 ∣ Fintype.card K :=
    (prime_dvd_char_iff_dvd_card (R := K) (p := 2)).mp (by simp [hchar2])
  have hprime_dvd : (2 : ℕ) ∣ Nat.card K := by
    simpa [Nat.card_eq_fintype_card] using hdvd_card
  exact hodd.not_two_dvd_nat hprime_dvd

/-- A coefficient automorphism acts on the projective image of a matrix by
mapping the matrix entries. -/
private lemma pgl2FieldAut_mk (K : Type u) [Field K]
    (sigma : K ≃+* K) (A : GL (Fin 2) K) :
    pgl2FieldAut K sigma (Matrix.ProjGenLinGroup.mk A) =
      Matrix.ProjGenLinGroup.mk (Matrix.GeneralLinearGroup.map sigma.toRingHom A) := by
  rw [pgl2FieldAut_apply]
  change pgl2RingEquiv sigma (QuotientGroup.mk' (Subgroup.center (GL (Fin 2) K)) A) =
    QuotientGroup.mk' (Subgroup.center (GL (Fin 2) K))
      (Matrix.GeneralLinearGroup.map sigma.toRingHom A)
  rw [pgl2RingEquiv_mk]

/-- The inverse of a general-linear matrix, as a matrix, cancels the matrix
itself. -/
private lemma inv_mul_self_matrix (K : Type u) [Field K]
    (M : GL (Fin 2) K) :
    (M⁻¹ : Matrix (Fin 2) (Fin 2) K) * (M : Matrix (Fin 2) (Fin 2) K) = 1 := by
  simp

/-- A nonzero quotient `sigma x / x` is again nonzero. -/
private lemma sigma_div_ne_zero (K : Type u) [Field K]
    (sigma : K ≃+* K) {x : K} (hx : x ≠ 0) : sigma x / x ≠ 0 := by
  intro h
  apply hx
  have h0 : sigma x = 0 := by
    have h' : sigma x * x⁻¹ = 0 := by simpa [div_eq_mul_inv] using h
    exact (mul_eq_zero.mp h').resolve_right (inv_ne_zero hx)
  exact sigma.injective (by simp [h0])

/-- The projective conjugation equation `z · σ̃(mk N) · z⁻¹ = mk N` lifts to
a matrix-level similarity `M · σ(N) · M⁻¹ = μ • N`. -/
private lemma semilinear_conj_similarity (K : Type u) [Field K]
    (sigma : K ≃+* K) (M N : GL (Fin 2) K)
    (h : Matrix.ProjGenLinGroup.mk M *
          Matrix.ProjGenLinGroup.mk (Matrix.GeneralLinearGroup.map sigma.toRingHom N) *
            (Matrix.ProjGenLinGroup.mk M)⁻¹ =
          Matrix.ProjGenLinGroup.mk N) :
    ∃ mu : Kˣ,
      (M : Matrix (Fin 2) (Fin 2) K) *
          (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
            (M⁻¹ : Matrix (Fin 2) (Fin 2) K) =
        (mu : K) • (N : Matrix (Fin 2) (Fin 2) K) := by
  have hinv : (Matrix.ProjGenLinGroup.mk M)⁻¹ =
      Matrix.ProjGenLinGroup.mk (M⁻¹) := by
    exact (map_inv Matrix.ProjGenLinGroup.mk M).symm
  rw [hinv, ← map_mul, ← map_mul] at h
  rcases (Matrix.ProjGenLinGroup.mk_eq_mk_iff).mp h with ⟨u, hu⟩
  let S : GL (Fin 2) K := Matrix.GeneralLinearGroup.scalar (Fin 2) u
  have huM : ((M * (Matrix.GeneralLinearGroup.map sigma.toRingHom N) * M⁻¹) * S) * M =
      N * M := by
    exact congrArg (fun X : GL (Fin 2) K => X * M) hu
  have hSM : (S : Matrix (Fin 2) (Fin 2) K) = (u : K) • 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [S, Matrix.GeneralLinearGroup.scalar,
      Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
  have hstep : (M * (Matrix.GeneralLinearGroup.map sigma.toRingHom N)) * S = N * M := by
    calc
      (M * (Matrix.GeneralLinearGroup.map sigma.toRingHom N)) * S =
          (M * (Matrix.GeneralLinearGroup.map sigma.toRingHom N)) * (M⁻¹ * M) * S := by group
      _ = (M * (Matrix.GeneralLinearGroup.map sigma.toRingHom N) * M⁻¹) * (M * S) := by group
      _ = (M * (Matrix.GeneralLinearGroup.map sigma.toRingHom N) * M⁻¹) * (S * M) := by
        congr 1
        apply Matrix.GeneralLinearGroup.ext
        intro i j
        fin_cases i <;> fin_cases j <;> simp [S, Matrix.GeneralLinearGroup.scalar,
          Matrix.mul_apply, Fin.sum_univ_two, mul_comm]
      _ = ((M * (Matrix.GeneralLinearGroup.map sigma.toRingHom N) * M⁻¹) * S) * M := by group
      _ = N * M := huM
  have hprod : (M : Matrix (Fin 2) (Fin 2) K) *
      (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (S : Matrix (Fin 2) (Fin 2) K) =
      (N : Matrix (Fin 2) (Fin 2) K) * (M : Matrix (Fin 2) (Fin 2) K) := by
    have hstep' := congrArg
      (fun X : GL (Fin 2) K => (X : Matrix (Fin 2) (Fin 2) K)) hstep
    simpa [map_mul] using hstep'
  rw [hSM] at hprod
  rw [Matrix.mul_smul, Matrix.mul_one] at hprod
  refine ⟨u⁻¹, ?_⟩
  have h1 : (u : K) • ((M : Matrix (Fin 2) (Fin 2) K) *
      (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (M⁻¹ : Matrix (Fin 2) (Fin 2) K)) = (N : Matrix (Fin 2) (Fin 2) K) := by
    calc
      (u : K) • ((M : Matrix (Fin 2) (Fin 2) K) *
          (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
            (M⁻¹ : Matrix (Fin 2) (Fin 2) K))
          = ((u : K) • ((M : Matrix (Fin 2) (Fin 2) K) *
              (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K))) *
              (M⁻¹ : Matrix (Fin 2) (Fin 2) K) := by
            rw [Matrix.smul_mul]
      _ = ((N : Matrix (Fin 2) (Fin 2) K) * (M : Matrix (Fin 2) (Fin 2) K)) *
              (M⁻¹ : Matrix (Fin 2) (Fin 2) K) := by rw [hprod]
      _ = (N : Matrix (Fin 2) (Fin 2) K) := by
            simp [Matrix.mul_assoc]
  have h1' : (u⁻¹ : K) • ((u : K) • ((M : Matrix (Fin 2) (Fin 2) K) *
      (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (M⁻¹ : Matrix (Fin 2) (Fin 2) K))) =
      (u⁻¹ : K) • (N : Matrix (Fin 2) (Fin 2) K) := by
    exact congrArg (fun X : Matrix (Fin 2) (Fin 2) K => (u⁻¹ : K) • X) h1
  have hinv1 : (u⁻¹ : K) * (u : K) = 1 := by
    simp
  simpa [smul_smul, hinv1] using h1'

/-- A pure coefficient automorphism commuting with an element of the
nonsplit torus: from `σ̃(x) = x` the semilinear element `(1, σ)` commutes
with the projective class `x`. -/
private lemma pGammaL2_sigma_commute (K : Type u) [Field K]
    (sigma : K ≃+* K) (x : PGL2 K)
    (hfix : pgl2FieldAut K sigma x = x) :
    Commute (SemidirectProduct.inr sigma : PGammaL2 K)
      (SemidirectProduct.inl x) := by
  change SemidirectProduct.inr sigma *
      SemidirectProduct.inl x =
    SemidirectProduct.inl x * (SemidirectProduct.inr sigma : PGammaL2 K)
  rw [SemidirectProduct.mul_def (SemidirectProduct.inr sigma)
      (SemidirectProduct.inl x),
    SemidirectProduct.mul_def (SemidirectProduct.inl x)
      (SemidirectProduct.inr sigma)]
  apply SemidirectProduct.ext
  · calc
      (1 : PGL2 K) * pgl2FieldAut K sigma x = pgl2FieldAut K sigma x := by simp
      _ = x := hfix
      _ = x * (pgl2FieldAut K (1 : K ≃+* K)) 1 := by simp
  · simp

/-- An odd-order automorphism collapses inversion: if `f` has odd order `p`
and inverts `x`, then `x` is an involution. -/
public theorem mulAut_inverted_sq_eq_one
    {G : Type u} [Group G]
    (f : G ≃* G) (p : ℕ) (hpodd : Odd p) (hfpow : f ^ p = 1)
    (x : G) (hinv : f x = x⁻¹) :
    x * x = 1 := by
  have hf2 : (f ^ 2) x = x := by
    calc
      (f ^ 2) x = f (f x) := by rfl
      _ = f x⁻¹ := by rw [hinv]
      _ = (f x)⁻¹ := map_inv f x
      _ = (x⁻¹)⁻¹ := by rw [hinv]
      _ = x := by simp
  have h2pow (k : ℕ) : ((f ^ 2) ^ k) x = x ∧ ((f ^ 2) ^ k) (x⁻¹) = x⁻¹ := by
    induction k with
    | zero => simp
    | succ k ih =>
        constructor
        · calc
            ((f ^ 2) ^ (k + 1)) x = (f ^ 2) (((f ^ 2) ^ k) x) := by
              rw [pow_succ']
              simp
            _ = (f ^ 2) x := by rw [ih.1]
            _ = x := hf2
        · calc
            ((f ^ 2) ^ (k + 1)) (x⁻¹) = (f ^ 2) (((f ^ 2) ^ k) (x⁻¹)) := by
              rw [pow_succ']
              simp
            _ = (f ^ 2) (x⁻¹) := by rw [ih.2]
            _ = x⁻¹ := by
              calc
                ((f ^ 2) (x⁻¹)) = f (f (x⁻¹)) := by rfl
                _ = f ((f x)⁻¹) := by rw [map_inv]
                _ = (f (f x))⁻¹ := map_inv f (f x)
                _ = ((f ^ 2) x)⁻¹ := by rfl
                _ = x⁻¹ := by rw [hf2]
  rcases hpodd with ⟨m, hm⟩
  have hfp : (f ^ p) x = x⁻¹ := by
    calc
      (f ^ p) x = (f ^ (2 * m + 1)) x := by rw [hm]
      _ = (f ^ (2 * m)) (f x) := by
        rw [pow_succ]
        simp
      _ = (f ^ (2 * m)) (x⁻¹) := by rw [hinv]
      _ = ((f ^ 2) ^ m) (x⁻¹) := by rw [← pow_mul]
      _ = x⁻¹ := (h2pow m).2
  have hfpid : (f ^ p) x = x := by
    rw [hfpow]
    simp
  have hxx : x = x⁻¹ := by
    calc
      x = (f ^ p) x := hfpid.symm
      _ = x⁻¹ := hfp
  calc
    x * x = x * x⁻¹ := by rw [← hxx]
    _ = 1 := by exact mul_inv_cancel x

/-- A moved nonsplit-torus element under a semilinear conjugate is inverted:
the matrix equation `M · σ(N) · M⁻¹ = μ • N` for the lift `x = mk N`,
`N = !![a, b·lam; b, a]`, forces by traces and determinants the sign-flip
`σ(a)·b = −σ(b)·a`, i.e. `σ̃(x) = x⁻¹`. -/
private lemma moved_nonsplitTorus_element_inverted
    {K : Type u} [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K))
    (sigma : K ≃+* K) (lam : K) (hlamσ : sigma lam = lam) (hlam0 : lam ≠ 0)
    (z : PGL2 K) (x : PGL2 K)
    (hxU : x ∈ pgl2ConcreteNonsplitTorus K lam)
    (hconj : z * pgl2FieldAut K sigma x * z⁻¹ = x)
    (hmoved : pgl2FieldAut K sigma x ≠ x) :
    pgl2FieldAut K sigma x = x⁻¹ := by
  classical
  have htwo : (2 : K) ≠ 0 := two_ne_zero_of_odd_card K (by
    rcases hK with ⟨q, n, hq, hqodd, hn, hKcard⟩
    rw [hKcard]
    exact hqodd.pow)
  have hxU' : x ∈ pGammaL2NonsplitTorus K lam := by
    rw [← pgl2ConcreteNonsplitTorus_eq_pGammaL2NonsplitTorus K lam]
    exact hxU
  rcases (mem_pGammaL2NonsplitTorus_iff.mp hxU') with ⟨N, a, b, hx, hN⟩
  rcases Matrix.ProjGenLinGroup.mk_surjective z with ⟨M, rfl⟩

  have hMk : pgl2FieldAut K sigma (Matrix.ProjGenLinGroup.mk N) =
      Matrix.ProjGenLinGroup.mk (Matrix.GeneralLinearGroup.map sigma.toRingHom N) :=
    pgl2FieldAut_mk K sigma N
  have hconjMk : Matrix.ProjGenLinGroup.mk M *
      Matrix.ProjGenLinGroup.mk (Matrix.GeneralLinearGroup.map sigma.toRingHom N) *
        (Matrix.ProjGenLinGroup.mk M)⁻¹ = Matrix.ProjGenLinGroup.mk N := by
    simpa [hx, hMk] using hconj
  rcases semilinear_conj_similarity K sigma M N hconjMk with ⟨mu, hmu⟩
  have hσN : (Matrix.GeneralLinearGroup.map sigma.toRingHom N :
      Matrix (Fin 2) (Fin 2) K) = !![sigma a, sigma b * lam; sigma b, sigma a] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.GeneralLinearGroup.map, hN, hlamσ]
  have hb_ne : b ≠ 0 := by
    intro hb0
    apply hmoved
    rw [hx]
    have hNscalar : (N : Matrix (Fin 2) (Fin 2) K) = (a : K) • 1 := by
      rw [hN, hb0]
      ext i j
      fin_cases i <;> fin_cases j <;> simp [Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
    have ha_ne0 : a ≠ 0 := by
      intro ha0
      apply N.det_ne_zero
      rw [hN, hb0, ha0]
      simp
    have hNscalarGL : N = Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 a ha_ne0) := by
      apply Matrix.GeneralLinearGroup.ext
      intro i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.GeneralLinearGroup.scalar, hNscalar, Matrix.smul_apply,
          Matrix.one_apply, smul_eq_mul]
    have hσNscalar : (Matrix.GeneralLinearGroup.map sigma.toRingHom N :
        Matrix (Fin 2) (Fin 2) K) = (sigma a : K) • 1 := by
      rw [hσN, hb0]
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
    have hσa_ne : sigma a ≠ 0 := by
      intro hsa
      exact ha_ne0 (sigma.injective (by simp [hsa]))
    have hσNscalarGL : Matrix.GeneralLinearGroup.map sigma.toRingHom N =
        Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 (sigma a) hσa_ne) := by
      apply Matrix.GeneralLinearGroup.ext
      intro i j
      change ((Matrix.GeneralLinearGroup.map sigma.toRingHom N :
        Matrix (Fin 2) (Fin 2) K) i j) =
        ((Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 (sigma a) hσa_ne) :
          GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) i j
      rw [hσN]
      fin_cases i <;> fin_cases j <;>
        simp [hb0, Matrix.GeneralLinearGroup.scalar]
    have h1 : Matrix.ProjGenLinGroup.mk N = 1 := by
      rw [hNscalarGL]
      simp
    have h2 : Matrix.ProjGenLinGroup.mk (Matrix.GeneralLinearGroup.map sigma.toRingHom N) = 1 := by
      rw [hσNscalarGL]
      simp
    rw [hMk, h1, h2]
  have ha_ne : a ≠ 0 := by
    intro ha0
    apply hmoved
    rw [hx, hMk]
    have hσb_ne : sigma b ≠ 0 := by
      intro hsb
      exact hb_ne (sigma.injective (by simp [hsb]))
    apply Matrix.ProjGenLinGroup.mk_eq_mk_iff.mpr
    refine ⟨Units.mk0 (b / sigma b) (div_ne_zero hb_ne hσb_ne), ?_⟩
    apply Matrix.GeneralLinearGroup.ext
    intro i j
    change ((Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 (b / sigma b) (div_ne_zero hb_ne hσb_ne)) :
          Matrix (Fin 2) (Fin 2) K)) i j =
      (N : Matrix (Fin 2) (Fin 2) K) i j
    rw [hσN, hN]
    fin_cases i <;> fin_cases j <;>
      simp [ha0, Matrix.GeneralLinearGroup.scalar, Matrix.mul_apply, Fin.sum_univ_two,
        div_eq_mul_inv] <;> field_simp [hb_ne, hσb_ne]
  have htr := congrArg Matrix.trace hmu
  have htrL : Matrix.trace ((M : Matrix (Fin 2) (Fin 2) K) *
      (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (M⁻¹ : Matrix (Fin 2) (Fin 2) K)) = 2 * sigma a := by
    calc
      Matrix.trace ((M : Matrix (Fin 2) (Fin 2) K) *
          (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
            (M⁻¹ : Matrix (Fin 2) (Fin 2) K))
          = Matrix.trace ((M⁻¹ : Matrix (Fin 2) (Fin 2) K) *
              ((M : Matrix (Fin 2) (Fin 2) K) *
                (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K))) := by
            exact Matrix.trace_mul_comm
              ((M : Matrix (Fin 2) (Fin 2) K) *
                (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K))
              (M⁻¹ : Matrix (Fin 2) (Fin 2) K)
      _ = Matrix.trace (Matrix.GeneralLinearGroup.map sigma.toRingHom N :
          Matrix (Fin 2) (Fin 2) K) := by
            simp
      _ = 2 * sigma a := by
            rw [hσN]
            simp
            ring
  have htrR : Matrix.trace ((mu : K) • (N : Matrix (Fin 2) (Fin 2) K)) =
      (mu : K) * (2 * a) := by
    rw [Matrix.trace_smul]
    simp [hN]
    ring
  have htr' : 2 * sigma a = (mu : K) * (2 * a) := by
    calc
      2 * sigma a = Matrix.trace ((M : Matrix (Fin 2) (Fin 2) K) *
          (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
            (M⁻¹ : Matrix (Fin 2) (Fin 2) K)) := htrL.symm
      _ = Matrix.trace ((mu : K) • (N : Matrix (Fin 2) (Fin 2) K)) := htr
      _ = (mu : K) * (2 * a) := htrR
  have hσa : sigma a = (mu : K) * a := by
    apply mul_left_cancel₀ htwo
    calc
      (2 : K) * sigma a = (mu : K) * (2 * a) := htr'
      _ = 2 * ((mu : K) * a) := by ring
  have hdet := congrArg Matrix.det hmu
  have hdetL : Matrix.det ((M : Matrix (Fin 2) (Fin 2) K) *
      (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (M⁻¹ : Matrix (Fin 2) (Fin 2) K)) = sigma a ^ 2 - sigma b ^ 2 * lam := by
    calc
      Matrix.det ((M : Matrix (Fin 2) (Fin 2) K) *
          (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
            (M⁻¹ : Matrix (Fin 2) (Fin 2) K))
          = Matrix.det ((M⁻¹ : Matrix (Fin 2) (Fin 2) K) *
              ((M : Matrix (Fin 2) (Fin 2) K) *
                (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K))) := by
            exact Matrix.det_mul_comm
              ((M : Matrix (Fin 2) (Fin 2) K) *
                (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K))
              (M⁻¹ : Matrix (Fin 2) (Fin 2) K)
      _ = Matrix.det (Matrix.GeneralLinearGroup.map sigma.toRingHom N :
          Matrix (Fin 2) (Fin 2) K) := by
            simp
      _ = sigma a ^ 2 - sigma b ^ 2 * lam := by
            rw [hσN]
            simp [Matrix.det_fin_two]
            ring
  have hdetR : Matrix.det ((mu : K) • (N : Matrix (Fin 2) (Fin 2) K)) =
      (mu : K) ^ 2 * (a ^ 2 - b ^ 2 * lam) := by
    rw [Matrix.det_smul, hN]
    simp [Matrix.det_fin_two]
    ring
  have hdet' : sigma a ^ 2 - sigma b ^ 2 * lam =
      (mu : K) ^ 2 * (a ^ 2 - b ^ 2 * lam) := by
    calc
      sigma a ^ 2 - sigma b ^ 2 * lam =
          Matrix.det ((M : Matrix (Fin 2) (Fin 2) K) *
            (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
              (M⁻¹ : Matrix (Fin 2) (Fin 2) K)) := hdetL.symm
      _ = Matrix.det ((mu : K) • (N : Matrix (Fin 2) (Fin 2) K)) := hdet
      _ = (mu : K) ^ 2 * (a ^ 2 - b ^ 2 * lam) := hdetR
  have hσb : sigma b ^ 2 = (mu : K) ^ 2 * b ^ 2 := by
    have h' : sigma b ^ 2 * lam = (mu : K) ^ 2 * b ^ 2 * lam := by
      calc
        sigma b ^ 2 * lam = sigma a ^ 2 - (sigma a ^ 2 - sigma b ^ 2 * lam) := by ring
        _ = sigma a ^ 2 - (mu : K) ^ 2 * (a ^ 2 - b ^ 2 * lam) := by rw [hdet']
        _ = (mu : K) ^ 2 * b ^ 2 * lam := by rw [hσa]; ring
    exact mul_left_cancel₀ hlam0 (by simpa [mul_comm, mul_left_comm, mul_assoc] using h')
  have hsq : (sigma a * b) ^ 2 = (sigma b * a) ^ 2 := by
    calc
      (sigma a * b) ^ 2 = (sigma a) ^ 2 * b ^ 2 := by ring
      _ = (mu : K) ^ 2 * (a ^ 2 * b ^ 2) := by rw [hσa]; ring
      _ = (sigma b) ^ 2 * a ^ 2 := by rw [hσb]; ring
      _ = (sigma b * a) ^ 2 := by ring
  have hne : sigma a * b ≠ sigma b * a := by
    intro h
    apply hmoved
    rw [hx, hMk]
    have hσa_ne : sigma a ≠ 0 := by
      intro hsa
      exact ha_ne (sigma.injective (by simp [hsa]))
    apply Matrix.ProjGenLinGroup.mk_eq_mk_iff.mpr
    refine ⟨Units.mk0 (a / sigma a) (div_ne_zero ha_ne hσa_ne), ?_⟩
    apply Matrix.GeneralLinearGroup.ext
    intro i j
    change ((Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.mk0 (a / sigma a) (div_ne_zero ha_ne hσa_ne)) :
          Matrix (Fin 2) (Fin 2) K)) i j =
      (N : Matrix (Fin 2) (Fin 2) K) i j
    rw [hσN, hN]
    fin_cases i <;> fin_cases j
    · simp [Matrix.GeneralLinearGroup.scalar, Matrix.mul_apply, Fin.sum_univ_two,
        div_eq_mul_inv]; field_simp [ha_ne, hσa_ne]
    · simp [Matrix.GeneralLinearGroup.scalar, Matrix.mul_apply, Fin.sum_univ_two,
        div_eq_mul_inv]; field_simp [ha_ne, hσa_ne];
          (try rw [h])
    · simp [Matrix.GeneralLinearGroup.scalar, Matrix.mul_apply, Fin.sum_univ_two,
        div_eq_mul_inv]; field_simp [ha_ne, hσa_ne];
          (try rw [h])
    · simp [Matrix.GeneralLinearGroup.scalar, Matrix.mul_apply, Fin.sum_univ_two,
        div_eq_mul_inv]; field_simp [ha_ne, hσa_ne]
  have hneg : sigma a * b = -(sigma b * a) := by
    have hfac : (sigma a * b - sigma b * a) * (sigma a * b + sigma b * a) = 0 := by
      calc
        (sigma a * b - sigma b * a) * (sigma a * b + sigma b * a) =
            (sigma a * b) ^ 2 - (sigma b * a) ^ 2 := by ring
        _ = 0 := by rw [hsq]; ring
    have hsub_ne : sigma a * b - sigma b * a ≠ 0 := sub_ne_zero.mpr hne
    have hsum0 : sigma a * b + sigma b * a = 0 :=
      (mul_eq_zero.mp hfac).resolve_left hsub_ne
    exact eq_neg_of_add_eq_zero_left hsum0
  have hinverted : Matrix.ProjGenLinGroup.mk
      (Matrix.GeneralLinearGroup.map sigma.toRingHom N) =
      (Matrix.ProjGenLinGroup.mk N)⁻¹ := by
    have hprod : (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (N : Matrix (Fin 2) (Fin 2) K) = (sigma a * a + sigma b * lam * b) • 1 := by
      rw [hσN, hN]
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.mul_apply, Fin.sum_univ_two, hneg] <;>
          try (ring; try linear_combination lam * hneg)
    have hc_ne : sigma a * a + sigma b * lam * b ≠ 0 := by
      intro hc
      have hd0 : Matrix.det ((Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
          (N : Matrix (Fin 2) (Fin 2) K)) = 0 := by
        rw [hprod, hc]
        simp
      have hd_ne : Matrix.det ((Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
          (N : Matrix (Fin 2) (Fin 2) K)) ≠ 0 := by
        rw [Matrix.det_mul]
        exact mul_ne_zero (Matrix.GeneralLinearGroup.map sigma.toRingHom N).det_ne_zero N.det_ne_zero
      exact hd_ne hd0
    have hcommMat : (N : Matrix (Fin 2) (Fin 2) K) *
        (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) =
      (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) *
        (N : Matrix (Fin 2) (Fin 2) K) := by
      rw [hN, hσN]
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring
    have hprod' : (N : Matrix (Fin 2) (Fin 2) K) *
        (Matrix.GeneralLinearGroup.map sigma.toRingHom N : Matrix (Fin 2) (Fin 2) K) =
      (sigma a * a + sigma b * lam * b) • 1 := hcommMat.trans hprod
    apply eq_inv_of_mul_eq_one_right
    rw [← map_mul]
    apply Matrix.ProjGenLinGroup.mk_eq_one.mpr
    rw [Matrix.GeneralLinearGroup.center_eq_range_scalar]
    refine ⟨Units.mk0 (sigma a * a + sigma b * lam * b) hc_ne, ?_⟩
    apply Matrix.GeneralLinearGroup.ext
    intro i j
    have hp := congrArg (fun A : Matrix (Fin 2) (Fin 2) K => A i j) hprod'
    fin_cases i <;> fin_cases j <;>
      simpa [Matrix.GeneralLinearGroup.scalar, Matrix.smul_apply, Matrix.one_apply,
        smul_eq_mul] using hp.symm
  simpa [hx, hMk] using hinverted

/-- The matrix conjugation dichotomy for the semilinear conjugate on the
concrete nonsplit torus: for an element `x ∈ U` with
`z · σ̃(x) · z⁻¹ = x`, the parameter of `x` is either fixed by `sigma`
(`σ̃(x) = x`) or inverted (`σ̃(x) = x⁻¹`). -/
public theorem pGammaL2_nonsplitTorus_semilinearConjugate_dichotomy
    {K : Type u} [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K))
    (sigma : K ≃+* K) (lam : K) (hlamσ : sigma lam = lam) (hlam0 : lam ≠ 0)
    (z : PGL2 K) (x : PGL2 K)
    (hxU : x ∈ pgl2ConcreteNonsplitTorus K lam)
    (hconj : z * pgl2FieldAut K sigma x * z⁻¹ = x) :
    pgl2FieldAut K sigma x = x ∨ pgl2FieldAut K sigma x = x⁻¹ := by
  by_cases hdiag : pgl2FieldAut K sigma x = x
  · exact Or.inl hdiag
  · exact Or.inr (moved_nonsplitTorus_element_inverted hK sigma lam hlamσ hlam0 z x
      hxU hconj hdiag)

set_option maxHeartbeats 8000000 in
/-- The nonsplit half of the `hU0fixed` transport: a subgroup `A` of the
concrete nonsplit torus whose image lies in the derived `PSL₂` layer and
whose elements are semilinearly conjugated by `(z, σ)` has order dividing
`(|Fix σ| + 1)/2`. -/
public theorem pGammaL2_nonsplitTorus_semilinearConjugate_fixedSubfield
    {K : Type u} [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (sigma : K ≃+* K) (p : ℕ) (hp : p.Prime) (hpodd : Odd p)
    (hord : orderOf sigma = p)
    (lam : K)
    (hlamFixed : lam ∈ FixedPoints.subfield (Subgroup.zpowers sigma) K)
    (hlamNS : ¬ IsSquare (⟨lam, hlamFixed⟩ :
      FixedPoints.subfield (Subgroup.zpowers sigma) K))
    (z : PGL2 K)
    (A : Subgroup (PGL2 K))
    (hAtorus : A ≤ pgl2ConcreteNonsplitTorus K lam)
    (hAinner : A ≤ commutator (PGL2 K))
    (hconj : ∀ x : PGL2 K, x ∈ A →
      z * pgl2FieldAut K sigma x * z⁻¹ = x) :
    let R := FixedPoints.subfield (Subgroup.zpowers sigma) K
    Nat.card A ∣ (Nat.card R + 1) / 2 := by
  classical
  by_cases hdiag : ∀ x : PGL2 K, x ∈ A → pgl2FieldAut K sigma x = x
  · -- DIAGONAL CASE: σ̃ fixes A pointwise
    have hAtorus' : A ≤ pGammaL2NonsplitTorus K lam := by
      simpa only [pgl2ConcreteNonsplitTorus_eq_pGammaL2NonsplitTorus] using hAtorus
    have hcommA : ∀ x : PGL2 K, x ∈ A →
        Commute (SemidirectProduct.inr sigma : PGammaL2 K)
          (SemidirectProduct.inl x) := by
      intro x hx
      exact pGammaL2_sigma_commute K sigma x (hdiag x hx)
    exact pGammaL2_pureField_innerNonsplitTorus_fixedSubfield
      K hK hcard sigma p hp hpodd hord lam hlamFixed hlamNS
      A hAtorus' hAinner hcommA
  · -- MOVED CASE: a moved element would be inverted, and odd prime order
    -- collapses inversion, contradicting that it was moved; hence empty
    have hnot' : ∃ x : PGL2 K, x ∈ A ∧ pgl2FieldAut K sigma x ≠ x := by
      by_contra h
      apply hdiag
      intro x hx
      by_contra hne
      apply h
      exact ⟨x, hx, hne⟩
    rcases hnot' with ⟨x₀, hx₀A, hx₀moved⟩
    have hlam0 : lam ≠ 0 := by
      intro hlam0
      apply hlamNS
      subst hlam0
      refine ⟨0, ?_⟩
      apply Subtype.ext
      simp
    have hlamσ : sigma lam = lam := by
      have hfp : lam ∈ MulAction.fixedPoints (Subgroup.zpowers sigma) K := by
        change lam ∈ (FixedPoints.subfield (Subgroup.zpowers sigma) K : Set K)
        exact hlamFixed
      have h := (MulAction.mem_fixedPoints.mp hfp) ⟨sigma, Subgroup.mem_zpowers sigma⟩
      change sigma lam = lam
      simpa using h
    have hinv : pgl2FieldAut K sigma x₀ = x₀⁻¹ :=
      moved_nonsplitTorus_element_inverted hK sigma lam hlamσ hlam0 z x₀
        (hAtorus hx₀A) (hconj x₀ hx₀A) hx₀moved
    have hsq : x₀ * x₀ = 1 :=
      mulAut_inverted_sq_eq_one (pgl2FieldAut K sigma) p hpodd (by
        rw [← map_pow]
        have hσp : sigma ^ p = 1 := by
          rw [← hord]
          exact pow_orderOf_eq_one sigma
        rw [hσp]
        simp) x₀ hinv
    have hxx : x₀ = x₀⁻¹ := by
      calc
        x₀ = x₀ * 1 := by simp
        _ = x₀ * (x₀ * x₀⁻¹) := by simp
        _ = (x₀ * x₀) * x₀⁻¹ := by group
        _ = 1 * x₀⁻¹ := by rw [hsq]
        _ = x₀⁻¹ := by simp
    exact False.elim (hx₀moved (by simpa [hinv] using hxx.symm))

end CFSG.GorensteinWalter
