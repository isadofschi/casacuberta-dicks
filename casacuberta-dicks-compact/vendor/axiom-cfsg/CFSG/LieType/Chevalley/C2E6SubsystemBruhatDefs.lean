/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/C2E6SubsystemBruhatDefs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Braid
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRadicalLeviRoots
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.ParabolicWeylStabilizer
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.StandardParabolicCells
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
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
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley
open scoped Pointwise

variable (τ : Tag) (K : Type) [Field K] (A : Set (Fin τ.rank))

@[expose] def subsystemGroup
    : Subgroup (ModGL τ K) :=
  Subgroup.closure {g | ∃ i ∈ A, ∃ c : K, g = xUnit τ K i c ∨ g = yUnit τ K i c}

@[expose] def subsystemTorus
    : Subgroup (ModGL τ K) :=
  Subgroup.closure {g | ∃ i ∈ A, ∃ t : Kˣ, g = torusElt τ K i t}

@[expose] def subsystemBorel
    : Subgroup (ModGL τ K) :=
  subsystemTorus τ K A ⊔ parabolicLeviUnipotent τ K A

@[expose] def subsystemCell
    (w : WeylGroup τ) : Set (ModGL τ K) :=
  (subsystemBorel τ K A : Set (ModGL τ K)) * {canonicalRep (coxeterSystem τ) K w} *
    (subsystemBorel τ K A : Set (ModGL τ K))

variable {τ K A}

theorem mem_subsystemCell
    {w : WeylGroup τ} {x : ModGL τ K} :
    x ∈ subsystemCell τ K A w ↔ ∃ b ∈ subsystemBorel τ K A, ∃ b' ∈ subsystemBorel τ K A,
      b * canonicalRep (coxeterSystem τ) K w * b' = x := by
  simp only [subsystemCell, Set.mem_mul, Set.mem_singleton_iff, SetLike.mem_coe]
  constructor
  · rintro ⟨_, ⟨b, hb, _, rfl, rfl⟩, b', hb', rfl⟩
    exact ⟨b, hb, b', hb', rfl⟩
  · rintro ⟨b, hb, b', hb', rfl⟩
    exact ⟨_, ⟨b, hb, _, rfl, rfl⟩, b', hb', rfl⟩

theorem smul_mem_parabolicRoots
    {w : WeylGroup τ} (hw : w ∈ parabolicWeylGroup τ A)
    {α : Fin τ.rank → ℤ} (hα : α ∈ parabolicRoots τ A) : w • α ∈ parabolicRoots τ A :=
  ⟨IsRoot.smul hα.1 w, fun i hi => by rw [smul_apply_of_mem_parabolicWeylGroup hw α hi, hα.2 i hi]⟩

theorem mem_parabolicPosRoots_of {α : Fin τ.rank → ℤ} (hα : α ∈ parabolicRoots τ A)
    (hpos : 0 < height α) : α ∈ parabolicPosRoots τ A :=
  ⟨hα, hα.1, hpos⟩

theorem single_mem_parabolicRoots {i : Fin τ.rank} (hi : i ∈ A) :
    (Pi.single i 1 : Fin τ.rank → ℤ) ∈ parabolicRoots τ A :=
  ⟨isRoot_single τ i, fun k hk => by
    rw [Pi.single_apply, ite_eq_right]
    rintro rfl
    exact hk hi⟩

theorem neg_mem_parabolicRoots
    {α : Fin τ.rank → ℤ} (hα : α ∈ parabolicRoots τ A) :
    -α ∈ parabolicRoots τ A :=
  ⟨IsRoot.neg hα.1, fun i hi => by rw [Pi.neg_apply, hα.2 i hi, neg_zero]⟩

theorem inversionSet_subset_parabolicPosRoots
    {w : WeylGroup τ}
    (hw : w ∈ parabolicWeylGroup τ A) : inversionSet w ⊆ parabolicPosRoots τ A := by
  rintro α ⟨hα, hpos, hwα, hneg⟩
  refine ⟨⟨hα, fun i hi => ?_⟩, hα, hpos⟩
  have h1 := (IsRoot.height_pos_iff hα).1 hpos i
  have h2 := (IsRoot.height_neg_iff hwα).1 hneg i
  rw [smul_apply_of_mem_parabolicWeylGroup hw α hi] at h2
  omega

theorem xUnit_mem_subsystemGroup
    {i : Fin τ.rank} (hi : i ∈ A) (c : K) :
    xUnit τ K i c ∈ subsystemGroup τ K A :=
  Subgroup.subset_closure ⟨i, hi, c, Or.inl rfl⟩

theorem yUnit_mem_subsystemGroup
    {i : Fin τ.rank} (hi : i ∈ A) (c : K) :
    yUnit τ K i c ∈ subsystemGroup τ K A :=
  Subgroup.subset_closure ⟨i, hi, c, Or.inr rfl⟩

theorem weylElt_eq_xUnit_mul
    (i : Fin τ.rank) (t : Kˣ) :
    weylElt τ K i t = xUnit τ K i t * yUnit τ K i (-((t⁻¹ : Kˣ) : K)) * xUnit τ K i t :=
  Units.ext rfl

theorem weylElt_mem_subsystemGroup
    {i : Fin τ.rank} (hi : i ∈ A) (t : Kˣ) :
    weylElt τ K i t ∈ subsystemGroup τ K A := by
  rw [weylElt_eq_xUnit_mul]
  exact mul_mem (mul_mem (xUnit_mem_subsystemGroup hi _) (yUnit_mem_subsystemGroup hi _))
    (xUnit_mem_subsystemGroup hi _)

theorem torusElt_mem_subsystemTorus
    {i : Fin τ.rank} (hi : i ∈ A) (t : Kˣ) :
    torusElt τ K i t ∈ subsystemTorus τ K A :=
  Subgroup.subset_closure ⟨i, hi, t, rfl⟩

theorem subsystemTorus_le_subsystemGroup
    : subsystemTorus τ K A ≤ subsystemGroup τ K A :=
  (Subgroup.closure_le _).2 fun _ ⟨_, hi, t, he⟩ =>
    he ▸ mul_mem (weylElt_mem_subsystemGroup hi t) (weylElt_mem_subsystemGroup hi (-1))

theorem subsystemTorus_le_torusGroup
    : subsystemTorus τ K A ≤ torusGroup τ K :=
  (Subgroup.closure_le _).2 fun _ ⟨i, _, t, he⟩ => he ▸ torusElt_mem_torusGroup i t

theorem canonicalRep_mem_subsystemGroup
    {w : WeylGroup τ} (hw : w ∈ parabolicWeylGroup τ A) :
    canonicalRep (coxeterSystem τ) K w ∈ subsystemGroup τ K A := by
  obtain ⟨ω, hω, rfl, hletters⟩ := (parabolic_Weyl_coordinate_stabilizer τ A).2.1 w hw
  rw [canonicalRep_wordProd hω]
  refine Subgroup.list_prod_mem _ fun x hx => ?_
  obtain ⟨i, hi, rfl⟩ := List.mem_map.1 hx
  exact weylElt_mem_subsystemGroup (hletters i hi) 1

theorem parabolicLeviUnipotent_le_subsystemGroup :
    parabolicLeviUnipotent τ K A ≤ subsystemGroup τ K A := by
  refine iSup₂_le fun α hα => ?_
  obtain ⟨w, hw, j, hj, rfl⟩ := exists_mem_parabolicWeylGroup_smul _ α rfl hα
  rw [← (canonical_weyl_root_transport τ K).2.1 w _ (isRoot_single τ j)]
  rintro _ ⟨u, hu, rfl⟩
  have huS : u ∈ subsystemGroup τ K A := by
    refine (Subgroup.closure_le _).2 ?_ hu
    rintro _ ⟨c, rfl⟩
    rw [pinnedX_single]
    exact xUnit_mem_subsystemGroup hj c
  have hn := canonicalRep_mem_subsystemGroup (K := K) hw
  exact mul_mem (mul_mem hn huS) (inv_mem hn)

theorem subsystemBorel_le_subsystemGroup :
    subsystemBorel τ K A ≤ subsystemGroup τ K A :=
  sup_le subsystemTorus_le_subsystemGroup parabolicLeviUnipotent_le_subsystemGroup

theorem subsystemBorel_le_borelGroup
    : subsystemBorel τ K A ≤ borelGroup τ K :=
  sup_le (subsystemTorus_le_torusGroup.trans le_sup_left)
    ((parabolicLeviUnipotent_le_posUnipotent A).trans le_sup_right)

theorem subsystemCell_subset_subsystemGroup
    {w : WeylGroup τ}
    (hw : w ∈ parabolicWeylGroup τ A) : subsystemCell τ K A w ⊆ subsystemGroup τ K A := by
  intro x hx
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_subsystemCell.1 hx
  exact mul_mem (mul_mem (subsystemBorel_le_subsystemGroup hb)
    (canonicalRep_mem_subsystemGroup hw)) (subsystemBorel_le_subsystemGroup hb')

theorem subsystemCell_subset_bruhatCell
    (w : WeylGroup τ) :
    subsystemCell τ K A w ⊆ bruhatCell τ K w := by
  intro x hx
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_subsystemCell.1 hx
  exact mem_bruhatCell.2 ⟨b, subsystemBorel_le_borelGroup hb, b',
    subsystemBorel_le_borelGroup hb', rfl⟩

theorem subsystemTorus_le_normalizer :
    subsystemTorus τ K A ≤
      Subgroup.normalizer (parabolicLeviUnipotent τ K A : Set (ModGL τ K)) :=
  subsystemTorus_le_torusGroup.trans (torusGroup_le_normalizer_rootSpan fun _ hα => hα.1.1)

theorem coe_subsystemBorel :
    (subsystemBorel τ K A : Set (ModGL τ K)) =
      (subsystemTorus τ K A : Set (ModGL τ K)) * (parabolicLeviUnipotent τ K A : Set _) :=
  Subgroup.coe_mul_of_left_le_normalizer_right (subsystemTorus τ K A)
    (parabolicLeviUnipotent τ K A) subsystemTorus_le_normalizer

theorem eq_of_mul_eq_subsystem
    {t t' v v' : ModGL τ K} (ht : t ∈ subsystemTorus τ K A)
    (ht' : t' ∈ subsystemTorus τ K A) (hv : v ∈ parabolicLeviUnipotent τ K A)
    (hv' : v' ∈ parabolicLeviUnipotent τ K A) (h : t * v = t' * v') : t = t' ∧ v = v' :=
  (triangular_borel_structure.{0, 0} τ K).2.2.2.2.2.2.1 t (subsystemTorus_le_torusGroup ht) t'
    (subsystemTorus_le_torusGroup ht') v (parabolicLeviUnipotent_le_posUnipotent A hv) v'
    (parabolicLeviUnipotent_le_posUnipotent A hv') h

theorem weylElt_conj_mem_subsystemTorus
    {i : Fin τ.rank} (hi : i ∈ A) {t : ModGL τ K}
    (ht : t ∈ subsystemTorus τ K A) :
    weylElt τ K i 1 * t * (weylElt τ K i 1)⁻¹ ∈ subsystemTorus τ K A := by
  have hle : (subsystemTorus τ K A).map (MulAut.conj (weylElt τ K i 1)).toMonoidHom ≤
      subsystemTorus τ K A := by
    rw [subsystemTorus, MonoidHom.map_closure, Subgroup.closure_le]
    rintro _ ⟨_, ⟨j, hj, s, rfl⟩, rfl⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    rw [weylElt_one_mul_torusElt_mul_inv]
    exact mul_mem (torusElt_mem_subsystemTorus hj s) (torusElt_mem_subsystemTorus hi _)
  exact hle ⟨t, ht, rfl⟩

theorem list_prod_weylElt_conj_mem_subsystemTorus :
    ∀ ω : List (Fin τ.rank), (∀ i ∈ ω, i ∈ A) → ∀ {t : ModGL τ K}, t ∈ subsystemTorus τ K A →
      (ω.map fun i => weylElt τ K i 1).prod * t * ((ω.map fun i => weylElt τ K i 1).prod)⁻¹ ∈
        subsystemTorus τ K A
  | [], _, t, ht => by simpa using ht
  | i :: ω, hω, t, ht => by
    have h1 := list_prod_weylElt_conj_mem_subsystemTorus ω
      (fun j hj => hω j (List.mem_cons_of_mem _ hj)) ht
    have h2 := weylElt_conj_mem_subsystemTorus (K := K) (hω i List.mem_cons_self) h1
    rw [List.map_cons, List.prod_cons, mul_inv_rev]
    simpa [mul_assoc] using h2

theorem canonicalRep_conj_mem_subsystemTorus
    {w : WeylGroup τ}
    (hw : w ∈ parabolicWeylGroup τ A) {t : ModGL τ K} (ht : t ∈ subsystemTorus τ K A) :
    canonicalRep (coxeterSystem τ) K w * t * (canonicalRep (coxeterSystem τ) K w)⁻¹ ∈
      subsystemTorus τ K A := by
  obtain ⟨ω, hω, rfl, hletters⟩ := (parabolic_Weyl_coordinate_stabilizer τ A).2.1 w hw
  rw [canonicalRep_wordProd hω]
  exact list_prod_weylElt_conj_mem_subsystemTorus ω hletters ht

end CFSG.LieType.Chevalley
