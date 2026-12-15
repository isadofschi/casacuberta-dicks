/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ClassicalInvolution/Generic/SL2Involution.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.CharacterTheory.Semidihedral.OddFieldSL2
public import CFSG.ClassicalInvolution.Generic.SL2Anticommute
public import CFSG.ClassicalInvolution.SL2Facts
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearInnerParameters
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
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
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.Span.Defs
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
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
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.ClassicalInvolution.Generic

open scoped MatrixGroups
open CFSG.ComponentClassification.CatalogueBHigherLinearAction

variable {F : Type*} [Field F] {G : Type*} [Group G]

@[expose] def axisSub (E K : Subgroup G) : Subgroup G :=
  E ⊓ Subgroup.centralizer (K : Set G)

theorem mem_axisSub_iff {E K : Subgroup G} {x : G} :
    x ∈ axisSub E K ↔ x ∈ E ∧ ∀ k ∈ K, k * x = x * k := by
  simp [axisSub, Subgroup.mem_centralizer_iff]

@[expose] def centSub (φ : SL(2, F) →* G) (E : Subgroup G) : Subgroup SL(2, F) :=
  (Subgroup.centralizer (E : Set G)).comap φ

@[expose] def normSub (φ : SL(2, F) →* G) (E : Subgroup G) : Subgroup SL(2, F) :=
  (Subgroup.normalizer (E : Set G)).comap φ

structure DiagData (φ : SL(2, F) →* G) (E : Subgroup G) : Prop where
  inj : Function.Injective φ
  comm : ∀ x ∈ E, ∀ y ∈ E, x * y = y * x
  sq : ∀ x ∈ E, x * x = 1
  neg_mem : φ (-1) ∈ E
  diag : ∀ e ∈ E, ∃ g : GL (Fin 2) F, ∀ s : SL(2, F),
    e * φ s * e⁻¹ = φ (slConjugation 2 F g s)
  index_two : (axisSub E φ.range).relIndex E = 2

structure Witness (φ : SL(2, F) →* G) (E : Subgroup G) where
  a : G
  g : GL (Fin 2) F
  ha : a ∈ E
  na : a ∉ axisSub E φ.range
  split : ∀ x ∈ E, x ∈ axisSub E φ.range ∨ x * a ∈ axisSub E φ.range
  hg : ∀ s : SL(2, F), a * φ s * a⁻¹ = φ (slConjugation 2 F g s)
  inv : IsInvolDiag g

namespace DiagData

variable {φ : SL(2, F) →* G} {E : Subgroup G}

theorem inv_eq_self (hD : DiagData φ E) {a : G} (ha : a ∈ E) : a⁻¹ = a :=
  inv_eq_of_mul_eq_one_right (hD.sq a ha)

theorem nonempty_witness (hD : DiagData φ E) : Nonempty (Witness φ E) := by
  obtain ⟨a, ha, hxor⟩ := Subgroup.relIndex_eq_two_iff.mp hD.index_two
  have hna : a ∉ axisSub E φ.range := by
    intro hmem
    have h1 : (1 : G) ∈ axisSub E φ.range := (axisSub E φ.range).one_mem
    have := hxor 1 E.one_mem
    simp [Xor, hmem, h1] at this
  have hsplit : ∀ x ∈ E, x ∈ axisSub E φ.range ∨ x * a ∈ axisSub E φ.range := by
    intro x hx
    rcases hxor x hx with ⟨h1, _⟩ | ⟨h1, _⟩
    · exact Or.inr h1
    · exact Or.inl h1
  obtain ⟨g, hg⟩ := hD.diag a ha
  have hainv := hD.inv_eq_self ha
  refine ⟨⟨a, g, ha, hna, hsplit, hg, ⟨?_, ?_⟩⟩⟩
  · intro s
    apply hD.inj
    have h1 := hg (slConjugation 2 F g s)
    rw [← hg s] at h1
    rw [← h1, hainv]
    calc a * (a * φ s * a) * a = (a * a) * φ s * (a * a) := by group
      _ = φ s := by rw [hD.sq a ha]; simp
  · by_contra hcon
    push Not at hcon
    apply hna
    rw [mem_axisSub_iff]
    refine ⟨ha, ?_⟩
    rintro _ ⟨s, rfl⟩
    have := hg s
    rw [hcon s] at this
    exact (mul_inv_eq_iff_eq_mul.mp this).symm

end DiagData

theorem sl2_sq_eq_one (h2 : (2 : F) ≠ 0) {u : SL(2, F)} (hu : u * u = 1) : u = 1 ∨ u = -1 :=
  CFSG.Semidihedral.OddFieldSL2.eq_one_or_minusIdentity_of_inv_eq_self F h2 u
    (inv_eq_of_mul_eq_one_right hu)

namespace Witness

variable {φ : SL(2, F) →* G} {E : Subgroup G} (W : Witness φ E)

theorem mul_phi (s : SL(2, F)) : W.a * φ s = φ (slConjugation 2 F W.g s) * W.a :=
  mul_inv_eq_iff_eq_mul.mp (W.hg s)

theorem phi_conj_a (s : SL(2, F)) :
    φ s * W.a * (φ s)⁻¹ = φ (s * (slConjugation 2 F W.g s)⁻¹) * W.a := by
  have h := W.mul_phi s⁻¹
  simp only [map_inv] at h
  rw [mul_assoc, h, map_mul, map_inv, mul_assoc]

theorem axis_comm {x : G} (hx : x ∈ axisSub E φ.range) (s : SL(2, F)) :
    φ s * x = x * φ s :=
  (mem_axisSub_iff.mp hx).2 (φ s) ⟨s, rfl⟩

theorem mem_centSub_iff (hD : DiagData φ E) (s : SL(2, F)) :
    s ∈ centSub φ E ↔ slConjugation 2 F W.g s = s := by
  rw [centSub, Subgroup.mem_comap, Subgroup.mem_centralizer_iff]
  constructor
  · intro h
    apply hD.inj
    rw [← W.hg s]
    exact mul_inv_eq_iff_eq_mul.mpr (h W.a W.ha)
  · intro h x hx
    rcases W.split x hx with hxc | hxc
    · exact (axis_comm hxc s).symm
    · obtain ⟨c, hcdef⟩ : ∃ c, c = x * W.a := ⟨_, rfl⟩
      have hcax : c ∈ axisSub E φ.range := hcdef ▸ hxc
      have hx' : x = c * W.a := by rw [hcdef, mul_assoc, hD.sq _ W.ha, mul_one]
      have hcomm : W.a * φ s = φ s * W.a := by rw [W.mul_phi s, h]
      rw [hx', mul_assoc, hcomm, ← mul_assoc, ← axis_comm hcax s, mul_assoc]

@[expose] def InS (s : SL(2, F)) : Prop :=
  slConjugation 2 F W.g s = s ∨ slConjugation 2 F W.g s = s * (-1)

theorem InS.inv {W : Witness φ E} {s : SL(2, F)} (hs : W.InS s) : W.InS s⁻¹ := by
  rcases hs with hs | hs
  · left
    rw [map_inv, hs]
  · right
    rw [map_inv, hs, _root_.mul_inv_rev, neg_one_inv]
    exact (mul_neg_one_comm _).symm

theorem conj_a_mem (hD : DiagData φ E) {s : SL(2, F)} (hs : W.InS s) :
    φ s * W.a * (φ s)⁻¹ ∈ E := by
  rw [W.phi_conj_a s]
  refine E.mul_mem ?_ W.ha
  rcases hs with hs | hs
  · rw [hs, mul_inv_cancel, map_one]
    exact E.one_mem
  · have h1 : s * (slConjugation 2 F W.g s)⁻¹ = -1 := by
      rw [hs, _root_.mul_inv_rev, neg_one_inv, ← mul_assoc, mul_neg_one_comm s, mul_assoc,
        mul_inv_cancel, mul_one]
    rw [h1]
    exact hD.neg_mem

theorem conj_mem (hD : DiagData φ E) {s : SL(2, F)} (hs : W.InS s) {x : G} (hx : x ∈ E) :
    φ s * x * (φ s)⁻¹ ∈ E := by
  rcases W.split x hx with hxc | hxc
  · rw [axis_comm hxc s]
    simpa using hx
  · obtain ⟨c, hcdef⟩ : ∃ c, c = x * W.a := ⟨_, rfl⟩
    have hcax : c ∈ axisSub E φ.range := hcdef ▸ hxc
    have hx' : x = c * W.a := by rw [hcdef, mul_assoc, hD.sq _ W.ha, mul_one]
    have hcE : c ∈ E := (mem_axisSub_iff.mp hcax).1
    have : φ s * x * (φ s)⁻¹ = c * (φ s * W.a * (φ s)⁻¹) := by
      rw [hx', ← mul_assoc (φ s) c W.a, axis_comm hcax s]
      group
    rw [this]
    exact E.mul_mem hcE (W.conj_a_mem hD hs)

theorem mem_normSub_iff (hD : DiagData φ E) (h2 : (2 : F) ≠ 0) (s : SL(2, F)) :
    s ∈ normSub φ E ↔ W.InS s := by
  rw [normSub, Subgroup.mem_comap, Subgroup.mem_normalizer_iff]
  constructor
  · intro hs
    have h1 : φ s * W.a * (φ s)⁻¹ ∈ E := (hs W.a).mp W.ha
    rw [W.phi_conj_a s] at h1
    have hu : φ (s * (slConjugation 2 F W.g s)⁻¹) ∈ E := by
      have := E.mul_mem h1 (E.inv_mem W.ha)
      simpa using this
    have huu : (s * (slConjugation 2 F W.g s)⁻¹) * (s * (slConjugation 2 F W.g s)⁻¹) = 1 := by
      apply hD.inj
      rw [map_mul, map_one]
      exact hD.sq _ hu
    rcases sl2_sq_eq_one h2 huu with h | h
    · left
      exact (mul_inv_eq_one.mp h).symm
    · right
      have h3 : (slConjugation 2 F W.g s)⁻¹ = s⁻¹ * (-1) := eq_inv_mul_iff_mul_eq.mpr h
      have h4 := inv_eq_iff_eq_inv.mp h3
      rw [h4, _root_.mul_inv_rev, neg_one_inv, inv_inv]
      exact (mul_neg_one_comm s).symm
  · intro hs x
    constructor
    · intro hx
      exact W.conj_mem hD hs hx
    · intro hx
      have := W.conj_mem hD hs.inv hx
      rw [map_inv] at this
      simpa [mul_assoc] using this

end Witness

namespace DiagData

variable {φ : SL(2, F) →* G} {E : Subgroup G}

theorem centSub_le_normSub : centSub φ E ≤ normSub φ E :=
  Subgroup.comap_mono (Subgroup.centralizer_le_normalizer _)

theorem exists_mem_normSub_not_mem_centSub [Finite F] (hD : DiagData φ E)
    (hodd : Odd (Nat.card F)) (h5 : 5 ≤ Nat.card F) :
    ∃ w ∈ normSub φ E, w ∉ centSub φ E := by
  obtain ⟨W⟩ := hD.nonempty_witness
  have h2 := CFSG.Semidihedral.OddFieldSL2.two_ne_zero_of_odd_card F hodd
  obtain ⟨w, hw⟩ := W.inv.exists_anticomm hodd h5
  refine ⟨w, (W.mem_normSub_iff hD h2 w).mpr (Or.inr hw), ?_⟩
  rw [W.mem_centSub_iff hD]
  exact IsInvolDiag.ne_of_anticomm (A := W.g) (sl2_neg_one_ne_one hodd) hw

theorem Witness.anticomm_of_mem [Finite F] {W : Witness φ E} (hD : DiagData φ E)
    (h2 : (2 : F) ≠ 0) {s : SL(2, F)} (hs : s ∈ normSub φ E) (hs' : s ∉ centSub φ E) :
    slConjugation 2 F W.g s = s * (-1) := by
  rcases (W.mem_normSub_iff hD h2 s).mp hs with h | h
  · exact absurd ((W.mem_centSub_iff hD s).mpr h) hs'
  · exact h

theorem sq_eq_neg_one_of_mem [Finite F] (hD : DiagData φ E) (hodd : Odd (Nat.card F))
    {s : SL(2, F)} (hs : s ∈ normSub φ E) (hs' : s ∉ centSub φ E) : s * s = -1 := by
  obtain ⟨W⟩ := hD.nonempty_witness
  have h2 := CFSG.Semidihedral.OddFieldSL2.two_ne_zero_of_odd_card F hodd
  exact IsInvolDiag.sq_eq_neg_one (A := W.g) h2 (Witness.anticomm_of_mem hD h2 hs hs')

theorem mul_inv_mul_inv [Finite F] (hD : DiagData φ E) (hodd : Odd (Nat.card F))
    {s k : SL(2, F)} (hs : s ∈ normSub φ E) (hs' : s ∉ centSub φ E) (hk : k ∈ centSub φ E) :
    s * k * s⁻¹ = k⁻¹ := by
  obtain ⟨W⟩ := hD.nonempty_witness
  have h2 := CFSG.Semidihedral.OddFieldSL2.two_ne_zero_of_odd_card F hodd
  exact W.inv.mul_inv_eq_inv h2 (Witness.anticomm_of_mem hD h2 hs hs')
    ((W.mem_centSub_iff hD k).mp hk)

theorem inv_mul_mem_centSub [Finite F] (hD : DiagData φ E) (hodd : Odd (Nat.card F))
    {s t : SL(2, F)} (hs : s ∈ normSub φ E) (hs' : s ∉ centSub φ E) (ht : t ∈ normSub φ E)
    (ht' : t ∉ centSub φ E) : s⁻¹ * t ∈ centSub φ E := by
  obtain ⟨W⟩ := hD.nonempty_witness
  have h2 := CFSG.Semidihedral.OddFieldSL2.two_ne_zero_of_odd_card F hodd
  rw [W.mem_centSub_iff hD]
  exact IsInvolDiag.fixed_of_anticomm_inv_mul (A := W.g) (Witness.anticomm_of_mem hD h2 hs hs')
    (Witness.anticomm_of_mem hD h2 ht ht')

theorem relIndex_centSub_normSub [Finite F] (hD : DiagData φ E) (hodd : Odd (Nat.card F))
    (h5 : 5 ≤ Nat.card F) : (centSub φ E).relIndex (normSub φ E) = 2 := by
  obtain ⟨w, hw, hw'⟩ := hD.exists_mem_normSub_not_mem_centSub hodd h5
  refine Subgroup.relIndex_eq_two_iff.mpr ⟨w, hw, fun b hb => ?_⟩
  by_cases hbC : b ∈ centSub φ E
  · refine Or.inr ⟨hbC, fun h => hw' ?_⟩
    have := (centSub φ E).mul_mem ((centSub φ E).inv_mem hbC) h
    simpa using this
  · refine Or.inl ⟨?_, hbC⟩
    have hbinv : b⁻¹ ∈ normSub φ E := (normSub φ E).inv_mem hb
    have hbinv' : b⁻¹ ∉ centSub φ E := fun h => hbC (by simpa using (centSub φ E).inv_mem h)
    simpa using hD.inv_mul_mem_centSub hodd hbinv hbinv' hw hw'

theorem natCard_normSub [Finite F] (hD : DiagData φ E) (hodd : Odd (Nat.card F))
    (h5 : 5 ≤ Nat.card F) : Nat.card (normSub φ E) = 2 * Nat.card (centSub φ E) := by
  have h := Subgroup.relIndex_mul_card (H := centSub φ E) (K := normSub φ E)
  rw [hD.relIndex_centSub_normSub hodd h5, inf_eq_left.mpr centSub_le_normSub] at h
  exact h.symm

theorem orderOf_phi_eq_four [Finite F] (hD : DiagData φ E) (hodd : Odd (Nat.card F))
    {s : SL(2, F)} (hs : s ∈ normSub φ E) (hs' : s ∉ centSub φ E) : orderOf (φ s) = 4 := by
  have h2 : s ^ 2 = -1 := by
    rw [pow_two]
    exact hD.sq_eq_neg_one_of_mem hodd hs hs'
  have hne : (-1 : SL(2, F)) ≠ 1 := sl2_neg_one_ne_one hodd
  have h4 : s ^ 2 ^ (1 + 1) = 1 := by
    have e : s ^ 2 ^ (1 + 1) = (s ^ 2) ^ 2 := by
      rw [← pow_mul]
      norm_num
    rw [e, h2]
    have := pow_orderOf_eq_one (-1 : SL(2, F))
    rwa [sl2_orderOf_neg_one hodd] at this
  have hord : orderOf s = 2 ^ (1 + 1) :=
    orderOf_eq_prime_pow (p := 2) (n := 1) (by simpa [h2] using hne) h4
  exact (orderOf_injective φ hD.inj s).trans (hord.trans (by norm_num))

theorem conj_mem_axis {x : G} (hx : x ∈ axisSub E φ.range) (s : SL(2, F)) :
    φ s * x * (φ s)⁻¹ = x := by
  rw [Witness.axis_comm hx s]
  simp

theorem conj_not_mem_axis [Finite F] (hD : DiagData φ E) (hodd : Odd (Nat.card F))
    {s : SL(2, F)} (hs : s ∈ normSub φ E) (hs' : s ∉ centSub φ E) {x : G} (hx : x ∈ E)
    (hx' : x ∉ axisSub E φ.range) : φ s * x * (φ s)⁻¹ = x * φ (-1) := by
  obtain ⟨W⟩ := hD.nonempty_witness
  have h2 := CFSG.Semidihedral.OddFieldSL2.two_ne_zero_of_odd_card F hodd
  have hα := Witness.anticomm_of_mem (W := W) hD h2 hs hs'
  have hxc : x * W.a ∈ axisSub E φ.range := (W.split x hx).resolve_left hx'
  obtain ⟨c, hcdef⟩ : ∃ c, c = x * W.a := ⟨_, rfl⟩
  have hcax : c ∈ axisSub E φ.range := hcdef ▸ hxc
  have hx2 : x = c * W.a := by rw [hcdef, mul_assoc, hD.sq _ W.ha, mul_one]
  have h1 : s * (slConjugation 2 F W.g s)⁻¹ = -1 := by
    rw [hα, _root_.mul_inv_rev, neg_one_inv, ← mul_assoc, mul_neg_one_comm s, mul_assoc,
      mul_inv_cancel, mul_one]
  have h3 : φ s * W.a * (φ s)⁻¹ = φ (-1) * W.a := by rw [W.phi_conj_a s, h1]
  have hcomm : W.a * φ (-1) = φ (-1) * W.a := hD.comm _ W.ha _ hD.neg_mem
  have h4 : φ s * x * (φ s)⁻¹ = c * (φ s * W.a * (φ s)⁻¹) := by
    rw [hx2, ← mul_assoc (φ s) c W.a, Witness.axis_comm hcax s]
    group
  rw [h4, h3, ← hcomm, hx2, mul_assoc]

theorem mem_axis_or_mul_mem [Finite F] (hD : DiagData φ E) {x : G} (hx : x ∈ E) :
    ∃ a ∈ E, a ∉ axisSub E φ.range ∧ (x ∈ axisSub E φ.range ∨ x * a ∈ axisSub E φ.range) := by
  obtain ⟨W⟩ := hD.nonempty_witness
  exact ⟨W.a, W.ha, W.na, W.split x hx⟩

end DiagData

end CFSG.ClassicalInvolution.Generic
