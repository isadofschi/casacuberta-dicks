/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/PSL2RootGroups.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2RootSylow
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
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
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
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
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
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Projective-line points as root Sylow subgroups of `PSL₂`

The point stabilizer of infinity and the conjugation stabilizer of the
standard defining-characteristic Sylow subgroup are both the standard Borel.
Transitivity therefore identifies projective-line points equivariantly with
defining-characteristic Sylow subgroups.  Transporting the natural action of
`MulAut (PSL₂ K)` on those Sylow subgroups gives the point permutation used in
Dieudonne's automorphism proof.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open scoped MatrixGroups

universe u

/-- The chosen Sylow structure on the standard upper-unipotent root group. -/
public noncomputable def psl2UpperUnipotentSylow
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f) : Sylow p (PSL2 K) :=
  Classical.choose (psl2UpperUnipotent_isSylow K hKcard)

@[simp]
public theorem psl2UpperUnipotentSylow_coe
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f) :
    (psl2UpperUnipotentSylow K hKcard : Subgroup (PSL2 K)) =
      psl2UpperUnipotentSubgroup K :=
  Classical.choose_spec (psl2UpperUnipotent_isSylow K hKcard)

/-- The projective line is equivariantly equivalent to the set of
defining-characteristic Sylow subgroups. -/
public theorem exists_psl2ProjectiveLineEquivSylow
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f) :
    ∃ e : PSL2ProjectiveLine K ≃ Sylow p (PSL2 K),
      ∀ g : PSL2 K, ∀ x : PSL2ProjectiveLine K,
        e (g • x) = g • e x := by
  apply
    BenderSuzuki.PFchapter4section1.exists_equivariant_equiv_of_stabilizer_map_eq
      (MulEquiv.refl (PSL2 K)) (psl2ProjectiveInfinity K)
      (psl2UpperUnipotentSylow K hKcard)
  have hrefl :
      (MulEquiv.refl (PSL2 K)).toMonoidHom =
        MonoidHom.id (PSL2 K) := rfl
  rw [hrefl, Subgroup.map_id]
  change psl2Borel K =
    MulAction.stabilizer (PSL2 K)
      (psl2UpperUnipotentSylow K hKcard)
  rw [Sylow.stabilizer_eq_normalizer,
    ← psl2UpperUnipotent_normalizer_eq_borel]
  congr 1
  exact congrArg (fun H : Subgroup (PSL2 K) => (H : Set (PSL2 K)))
    (psl2UpperUnipotentSylow_coe K hKcard).symm

/-- The chosen equivariant identification of projective-line points with
defining-characteristic Sylow subgroups. -/
public noncomputable def psl2ProjectiveLineEquivSylow
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f) :
    PSL2ProjectiveLine K ≃ Sylow p (PSL2 K) :=
  Classical.choose (exists_psl2ProjectiveLineEquivSylow K hKcard)

public theorem psl2ProjectiveLineEquivSylow_equivariant
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (g : PSL2 K) (x : PSL2ProjectiveLine K) :
    psl2ProjectiveLineEquivSylow K hKcard (g • x) =
      g • psl2ProjectiveLineEquivSylow K hKcard x :=
  Classical.choose_spec (exists_psl2ProjectiveLineEquivSylow K hKcard) g x

/-- Under the projective-line/root-Sylow equivalence, a point stabilizer is
the normalizer of the corresponding Sylow subgroup. -/
public theorem psl2ProjectiveLineEquivSylow_stabilizer
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (x : PSL2ProjectiveLine K) :
    MulAction.stabilizer (PSL2 K) x =
      Subgroup.normalizer
        (psl2ProjectiveLineEquivSylow K hKcard x :
          Subgroup (PSL2 K)) := by
  calc
    MulAction.stabilizer (PSL2 K) x =
        MulAction.stabilizer (PSL2 K)
          (psl2ProjectiveLineEquivSylow K hKcard x) := by
      ext g
      rw [MulAction.mem_stabilizer_iff, MulAction.mem_stabilizer_iff]
      constructor
      · intro hg
        calc
          g • psl2ProjectiveLineEquivSylow K hKcard x =
              psl2ProjectiveLineEquivSylow K hKcard (g • x) :=
            (psl2ProjectiveLineEquivSylow_equivariant K hKcard g x).symm
          _ = psl2ProjectiveLineEquivSylow K hKcard x := by rw [hg]
      · intro hg
        apply (psl2ProjectiveLineEquivSylow K hKcard).injective
        calc
          psl2ProjectiveLineEquivSylow K hKcard (g • x) =
              g • psl2ProjectiveLineEquivSylow K hKcard x :=
            psl2ProjectiveLineEquivSylow_equivariant K hKcard g x
          _ = psl2ProjectiveLineEquivSylow K hKcard x := hg
    _ = Subgroup.normalizer
        (psl2ProjectiveLineEquivSylow K hKcard x :
          Subgroup (PSL2 K)) :=
      Sylow.stabilizer_eq_normalizer _

/-- The reconstructed root Sylow attached to infinity is the chosen standard
upper-unipotent Sylow subgroup. -/
public theorem psl2ProjectiveLineEquivSylow_infinity
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f) :
    psl2ProjectiveLineEquivSylow K hKcard
        (psl2ProjectiveInfinity K) =
      psl2UpperUnipotentSylow K hKcard := by
  let P : Sylow p (PSL2 K) :=
    psl2ProjectiveLineEquivSylow K hKcard
      (psl2ProjectiveInfinity K)
  let U : Sylow p (PSL2 K) := psl2UpperUnipotentSylow K hKcard
  let B : Subgroup (PSL2 K) := psl2Borel K
  have hBP : B = Subgroup.normalizer (P : Subgroup (PSL2 K)) := by
    exact psl2ProjectiveLineEquivSylow_stabilizer K hKcard
      (psl2ProjectiveInfinity K)
  have hPleB : (P : Subgroup (PSL2 K)) ≤ B := by
    rw [hBP]
    exact Subgroup.le_normalizer
  have hPnormal : (((P : Subgroup (PSL2 K)).subgroupOf B)).Normal := by
    apply (Subgroup.normal_subgroupOf_iff_le_normalizer hPleB).2
    rw [hBP]
  have hUleB : (U : Subgroup (PSL2 K)) ≤ B := by
    rw [psl2UpperUnipotentSylow_coe]
    exact psl2UpperUnipotent_le_borel
  let PSyl : Sylow p B := P.subtype hPleB
  let USyl : Sylow p B := U.subtype hUleB
  have hPSylNormal : (PSyl : Subgroup B).Normal := by
    change (((P : Subgroup (PSL2 K)).subgroupOf B)).Normal
    exact hPnormal
  let : Unique (Sylow p B) := Sylow.unique_of_normal PSyl hPSylNormal
  have hsub : PSyl = USyl := Subsingleton.elim _ _
  exact Sylow.subtype_injective hsub

/-- The permutation of the projective line induced by an arbitrary group
automorphism of `PSL₂`, obtained from its action on defining-characteristic
Sylow subgroups. -/
@[expose]
public def psl2MulAutProjectiveLine
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f) :
    MulAut (PSL2 K) →* Equiv.Perm (PSL2ProjectiveLine K) :=
  (psl2ProjectiveLineEquivSylow K hKcard).symm.permCongrHom.toMonoidHom.comp
    (MulAction.toPermHom (MulAut (PSL2 K)) (Sylow p (PSL2 K)))

@[simp]
public theorem psl2MulAutProjectiveLine_apply
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (alpha : MulAut (PSL2 K)) (x : PSL2ProjectiveLine K) :
    psl2MulAutProjectiveLine K hKcard alpha x =
      (psl2ProjectiveLineEquivSylow K hKcard).symm
      (alpha • psl2ProjectiveLineEquivSylow K hKcard x) :=
  rfl

/-- The projective-line permutation reconstructed from an automorphism
intertwines the original `PSL₂` action with the action twisted by that
automorphism. -/
public theorem psl2MulAutProjectiveLine_smul
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (alpha : MulAut (PSL2 K)) (g : PSL2 K)
    (x : PSL2ProjectiveLine K) :
    psl2MulAutProjectiveLine K hKcard alpha (g • x) =
      alpha g • psl2MulAutProjectiveLine K hKcard alpha x := by
  apply (psl2ProjectiveLineEquivSylow K hKcard).injective
  rw [psl2MulAutProjectiveLine_apply,
    psl2MulAutProjectiveLine_apply, Equiv.apply_symm_apply]
  rw [psl2ProjectiveLineEquivSylow_equivariant,
    psl2ProjectiveLineEquivSylow_equivariant]
  rw [Equiv.apply_symm_apply]
  have hconj :
      alpha * MulAut.conj g = MulAut.conj (alpha g) * alpha := by
    ext y
    simp [MulAut.conj_apply]
  rw [Sylow.smul_def, Sylow.smul_def,
    ← mul_smul, ← mul_smul, hconj]

/-- An automorphism of `PSL₂(K)` is determined by its induced permutation of
the reconstructed projective line. -/
public theorem psl2MulAutProjectiveLine_injective
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f) :
    Function.Injective (psl2MulAutProjectiveLine K hKcard) := by
  apply (MonoidHom.ker_eq_bot_iff _).mp
  rw [Subgroup.eq_bot_iff_forall]
  intro alpha halpha
  change psl2MulAutProjectiveLine K hKcard alpha = 1 at halpha
  apply MulEquiv.ext
  intro g
  apply FaithfulSMul.eq_of_smul_eq_smul
    (α := PSL2ProjectiveLine K)
  intro x
  have h := psl2MulAutProjectiveLine_smul K hKcard alpha g x
  rw [halpha] at h
  simpa using h.symm

/-- For an inner automorphism, the induced point permutation is the original
projective action. -/
@[simp]
public theorem psl2MulAutProjectiveLine_conj
    (K : Type u) [Field K] [Finite K]
    {p f : ℕ} [Fact p.Prime]
    (hKcard : Nat.card K = p ^ f)
    (g : PSL2 K) (x : PSL2ProjectiveLine K) :
    psl2MulAutProjectiveLine K hKcard (MulAut.conj g) x = g • x := by
  apply (psl2ProjectiveLineEquivSylow K hKcard).injective
  rw [psl2MulAutProjectiveLine_apply, Equiv.apply_symm_apply]
  exact (psl2ProjectiveLineEquivSylow_equivariant K hKcard g x).symm

end CFSG.GorensteinWalter
