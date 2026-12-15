/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PGL2Triple.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.XI.example_1_3
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter4section1.Reconstruction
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2InnerAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2AffineCoordinates
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2RootGroups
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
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
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Three-point normalization on the projective line

The natural `PGL₂` action on the projective line is sharply
three-transitive.  This file exposes that fact for the repository's standard
points `∞`, `0`, and `1`, and packages the normalization of an arbitrary
projective-line permutation.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open scoped LinearAlgebra.Projectivization MatrixGroups Pointwise

universe u

/-- The affine projective point with coordinate `1`. -/
@[expose]
public def psl2ProjectiveOne
    (K : Type u) [Field K] : PSL2ProjectiveLine K :=
  psl2AffinePoint K 1

public theorem psl2ProjectiveInfinity_ne_zero
    (K : Type u) [Field K] :
    psl2ProjectiveInfinity K ≠ psl2ProjectiveZero K := by
  intro h
  exact psl2AffinePoint_ne_infinity (K := K) 0
    ((psl2AffinePoint_zero (K := K)).trans h.symm)

public theorem psl2ProjectiveInfinity_ne_one
    (K : Type u) [Field K] :
    psl2ProjectiveInfinity K ≠ psl2ProjectiveOne K := by
  exact (psl2AffinePoint_ne_infinity (K := K) 1).symm

public theorem psl2ProjectiveZero_ne_one
    (K : Type u) [Field K] :
    psl2ProjectiveZero K ≠ psl2ProjectiveOne K := by
  intro h
  have h01 : (0 : K) = 1 := by
    apply psl2AffinePoint_injective
    simpa [psl2ProjectiveOne] using
      (psl2AffinePoint_zero (K := K)).trans h
  exact zero_ne_one h01

/-- The canonical inclusion `PSL₂ → PGL₂` preserves the natural projective
action. -/
public theorem psl2ToPGL_smul
    {K : Type u} [Field K]
    (h : PSL2 K) (x : PSL2ProjectiveLine K) :
    Matrix.ProjectiveSpecialLinearGroup.toPGL h • x = h • x := by
  induction h using QuotientGroup.induction_on with
  | _ A => rfl

/-- The natural `PGL₂(K)` action is sharply three-transitive on the
projective line. -/
public theorem pgl2_sharply_three_transitive
    (K : Type u) [Field K] [Finite K]
    (a b c a' b' c' : PSL2ProjectiveLine K)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha'b' : a' ≠ b') (ha'c' : a' ≠ c') (hb'c' : b' ≠ c') :
    ∃! g : PGL2 K,
      g • a = a' ∧ g • b = b' ∧ g • c = c' := by
  obtain ⟨_, rho, _iota, _hrho, _hiota, _hiotaApply,
      hrhoApply, _hNormal, _hIndex, hsharp, _hLarge, _hTwo, _hThree⟩ :=
    BenderSuzuki.External.huppert_blackburn_XI_example_1_3_a K
  have hrhoNatural (g : PGL2 K) (x : PSL2ProjectiveLine K) :
      rho g x = g • x := by
    rcases Matrix.ProjGenLinGroup.mk_surjective g with ⟨A, rfl⟩
    exact hrhoApply _ _ A rfl
  simpa only [hrhoNatural] using
    hsharp a b c a' b' c' hab hac hbc ha'b' ha'c' hb'c'

/-- Every projective-line permutation can be normalized at `∞`, `0`, and `1`
by a unique projective-linear transformation. -/
public theorem existsUnique_pgl2_normalizes_projective_triple
    (K : Type u) [Field K] [Finite K]
    (tau : Equiv.Perm (PSL2ProjectiveLine K)) :
    ∃! g : PGL2 K,
      g • tau (psl2ProjectiveInfinity K) = psl2ProjectiveInfinity K ∧
      g • tau (psl2ProjectiveZero K) = psl2ProjectiveZero K ∧
      g • tau (psl2ProjectiveOne K) = psl2ProjectiveOne K := by
  apply pgl2_sharply_three_transitive K
  · exact tau.injective.ne (psl2ProjectiveInfinity_ne_zero K)
  · exact tau.injective.ne (psl2ProjectiveInfinity_ne_one K)
  · exact tau.injective.ne (psl2ProjectiveZero_ne_one K)
  · exact psl2ProjectiveInfinity_ne_zero K
  · exact psl2ProjectiveInfinity_ne_one K
  · exact psl2ProjectiveZero_ne_one K

/-- Conjugation by `g ∈ PGL₂` induces the literal projective action of `g` on
the projective line reconstructed from defining-characteristic Sylow
subgroups. -/
@[simp]
public theorem psl2MulAutProjectiveLine_pgl2InnerAut
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (g : PGL2 K) (x : PSL2ProjectiveLine K) :
    psl2MulAutProjectiveLine K hKcard
        (pgl2InnerAutPSL2 K hK hcard g) x =
      g • x := by
  let e := psl2ProjectiveLineEquivSylow K hKcard
  let beta := pgl2InnerAutPSL2 K hK hcard g
  let P : Sylow p (PSL2 K) := e x
  let P' : Sylow p (PSL2 K) := beta • P
  let Q : Sylow p (PSL2 K) := e (g • x)
  let B : Subgroup (PSL2 K) :=
    MulAction.stabilizer (PSL2 K) (g • x)
  have hPfix {h : PSL2 K} (hh : h ∈ (P : Subgroup (PSL2 K))) :
      h • x = x := by
    have hnorm : h ∈ Subgroup.normalizer (P : Subgroup (PSL2 K)) :=
      Subgroup.le_normalizer hh
    have hstab := psl2ProjectiveLineEquivSylow_stabilizer K hKcard x
    have hmem : h ∈ MulAction.stabilizer (PSL2 K) x := by
      rw [hstab]
      exact hnorm
    exact MulAction.mem_stabilizer_iff.mp hmem
  have hP'leB : (P' : Subgroup (PSL2 K)) ≤ B := by
    intro y hy
    rw [MulAction.mem_stabilizer_iff]
    change y ∈ beta • (P : Subgroup (PSL2 K)) at hy
    change y ∈ Subgroup.map beta.toMonoidHom (P : Subgroup (PSL2 K)) at hy
    rw [Subgroup.mem_map] at hy
    obtain ⟨h, hh, rfl⟩ := hy
    have hhfix := hPfix hh
    calc
      beta h • (g • x) =
          Matrix.ProjectiveSpecialLinearGroup.toPGL (beta h) • (g • x) :=
        (psl2ToPGL_smul (beta h) (g • x)).symm
      _ = (g * Matrix.ProjectiveSpecialLinearGroup.toPGL h * g⁻¹) •
          (g • x) := by
        rw [toPGL_pgl2InnerAutPSL2_apply]
      _ = g • (h • x) := by
        simp only [mul_smul, inv_smul_smul]
        rw [psl2ToPGL_smul]
      _ = g • x := by rw [hhfix]
  have hBQ : B = Subgroup.normalizer (Q : Subgroup (PSL2 K)) := by
    exact psl2ProjectiveLineEquivSylow_stabilizer K hKcard (g • x)
  have hQleB : (Q : Subgroup (PSL2 K)) ≤ B := by
    rw [hBQ]
    exact Subgroup.le_normalizer
  have hQnormal :
      (((Q : Subgroup (PSL2 K)).subgroupOf B)).Normal := by
    apply (Subgroup.normal_subgroupOf_iff_le_normalizer hQleB).2
    rw [hBQ]
  let QSyl : Sylow p B := Q.subtype hQleB
  let PSyl : Sylow p B := P'.subtype hP'leB
  have hQSylNormal : (QSyl : Subgroup B).Normal := by
    change (((Q : Subgroup (PSL2 K)).subgroupOf B)).Normal
    exact hQnormal
  let : Unique (Sylow p B) := Sylow.unique_of_normal QSyl hQSylNormal
  have hsub : PSyl = QSyl := Subsingleton.elim _ _
  have hP'eqQ : P' = Q := Sylow.subtype_injective hsub
  apply e.injective
  rw [psl2MulAutProjectiveLine_apply, Equiv.apply_symm_apply]
  exact hP'eqQ

/-- The unique projective-linear factor that normalizes the point permutation
induced by `alpha` at `∞`, `0`, and `1`. -/
@[expose]
public noncomputable def psl2MulAutNormalizerPGL
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (alpha : MulAut (PSL2 K)) : PGL2 K :=
  Classical.choose
    (existsUnique_pgl2_normalizes_projective_triple K
      (psl2MulAutProjectiveLine K hKcard alpha))

public theorem psl2MulAutNormalizerPGL_spec
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (alpha : MulAut (PSL2 K)) :
    psl2MulAutNormalizerPGL K hKcard alpha •
          psl2MulAutProjectiveLine K hKcard alpha
            (psl2ProjectiveInfinity K) = psl2ProjectiveInfinity K ∧
      psl2MulAutNormalizerPGL K hKcard alpha •
          psl2MulAutProjectiveLine K hKcard alpha
            (psl2ProjectiveZero K) = psl2ProjectiveZero K ∧
      psl2MulAutNormalizerPGL K hKcard alpha •
          psl2MulAutProjectiveLine K hKcard alpha
            (psl2ProjectiveOne K) = psl2ProjectiveOne K :=
  (Classical.choose_spec
    (existsUnique_pgl2_normalizes_projective_triple K
      (psl2MulAutProjectiveLine K hKcard alpha))).1

/-- Compose `alpha` with its projective-linear normalizing factor. -/
@[expose]
public noncomputable def psl2NormalizedMulAut
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (alpha : MulAut (PSL2 K)) : MulAut (PSL2 K) :=
  pgl2InnerAutPSL2 K hK hcard
      (psl2MulAutNormalizerPGL K hKcard alpha) * alpha

public theorem psl2NormalizedMulAut_projectiveLine
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (alpha : MulAut (PSL2 K)) (x : PSL2ProjectiveLine K) :
    psl2MulAutProjectiveLine K hKcard
        (psl2NormalizedMulAut K hKcard hK hcard alpha) x =
      psl2MulAutNormalizerPGL K hKcard alpha •
        psl2MulAutProjectiveLine K hKcard alpha x := by
  rw [psl2NormalizedMulAut, map_mul]
  change psl2MulAutProjectiveLine K hKcard
      (pgl2InnerAutPSL2 K hK hcard
        (psl2MulAutNormalizerPGL K hKcard alpha))
      (psl2MulAutProjectiveLine K hKcard alpha x) = _
  rw [psl2MulAutProjectiveLine_pgl2InnerAut]

public theorem psl2NormalizedMulAut_fixes_standard_triple
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (alpha : MulAut (PSL2 K)) :
    psl2MulAutProjectiveLine K hKcard
          (psl2NormalizedMulAut K hKcard hK hcard alpha)
          (psl2ProjectiveInfinity K) = psl2ProjectiveInfinity K ∧
      psl2MulAutProjectiveLine K hKcard
          (psl2NormalizedMulAut K hKcard hK hcard alpha)
          (psl2ProjectiveZero K) = psl2ProjectiveZero K ∧
      psl2MulAutProjectiveLine K hKcard
          (psl2NormalizedMulAut K hKcard hK hcard alpha)
          (psl2ProjectiveOne K) = psl2ProjectiveOne K := by
  simpa only [psl2NormalizedMulAut_projectiveLine] using
    psl2MulAutNormalizerPGL_spec K hKcard alpha

end CFSG.GorensteinWalter
