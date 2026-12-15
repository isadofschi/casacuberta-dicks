/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/SignalizerFunctorTheorem/NonLocalExc/LemmaR.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedCenterTrivial
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.SimpleRootComplement
public import CFSG.LieType.Chevalley.WeylExchange
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupCommuting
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

namespace CFSG.SignalizerFunctorTheorem.NonLocalExc

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LocalAnalysis.ComponentInitial
open scoped Pointwise

variable {τ : Tag} {K : Type} [Field K]

@[expose] def simpleComplement (τ : Tag) (i : Fin τ.rank) : Set (Fin τ.rank → ℤ) :=
  {γ | IsRoot τ γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1}

@[expose] def unipComplement
    (τ : Tag) (K : Type) [Field K] (i : Fin τ.rank) :
    Subgroup (ModGL τ K) :=
  rootSpan τ K (simpleComplement τ i)

@[expose] def HasCoord
    (i : Fin τ.rank) (y : ModGL τ K) (c : K) : Prop :=
  ∃ b ∈ unipComplement τ K i, y = xUnit τ K i c * b

theorem xUnit_mem_posUnipotent
    (i : Fin τ.rank) (c : K) : xUnit τ K i c ∈ posUnipotent τ K := by
  rw [← pinnedX_single]
  exact pinnedX_mem_rootSpan (S := {α | IsRoot τ α ∧ 0 < height α})
    ⟨isRoot_single τ i, by rw [height_single]; exact one_pos⟩ c

theorem unipComplement_le
    (i : Fin τ.rank) : unipComplement τ K i ≤ posUnipotent τ K :=
  (simple_positive_root_complement τ K i).1

theorem unipComplement_conj_mem
    (i : Fin τ.rank) {u : ModGL τ K} (hu : u ∈ posUnipotent τ K)
    {b : ModGL τ K} (hb : b ∈ unipComplement τ K i) : u * b * u⁻¹ ∈ unipComplement τ K i := by
  have hn := (simple_positive_root_complement τ K i).2.1
  have := hn.conj_mem ⟨b, unipComplement_le i hb⟩ (Subgroup.mem_subgroupOf.2 hb) ⟨u, hu⟩
  exact Subgroup.mem_subgroupOf.1 this

theorem unipComplement_conj_mem'
    (i : Fin τ.rank) {u : ModGL τ K} (hu : u ∈ posUnipotent τ K)
    {b : ModGL τ K} (hb : b ∈ unipComplement τ K i) : u⁻¹ * b * u ∈ unipComplement τ K i := by
  simpa using unipComplement_conj_mem i (inv_mem hu) hb

theorem exists_coord
    (i : Fin τ.rank) {y : ModGL τ K} (hy : y ∈ posUnipotent τ K) :
    ∃ c, HasCoord i y c := by
  have h3 := (simple_positive_root_complement τ K i).2.2.1
  have hy' : y ∈ (rootSubgroup τ K (Pi.single i 1) : Set (ModGL τ K)) *
      (rootSpan τ K (simpleComplement τ i) : Set (ModGL τ K)) := by
    have hy1 : y ∈ (posUnipotent τ K : Set (ModGL τ K)) := hy
    rw [h3] at hy1
    exact hy1
  obtain ⟨a, ha, b, hb, rfl⟩ := hy'
  obtain ⟨c, rfl⟩ := mem_rootSubgroup.1 ha
  exact ⟨c, b, hb, by rw [pinnedX_single]⟩

theorem xUnit_mem_rootSubgroup
    (i : Fin τ.rank) (c : K) :
    xUnit τ K i c ∈ rootSubgroup τ K (Pi.single i 1) :=
  mem_rootSubgroup.2 ⟨c, pinnedX_single τ K i c⟩

theorem xUnit_injective
    (i : Fin τ.rank) : Function.Injective (xUnit τ K i) := by
  intro c d h
  have : pinnedX τ K (Pi.single i 1) c = pinnedX τ K (Pi.single i 1) d := by
    rw [pinnedX_single, pinnedX_single, h]
  exact pinnedX_injective τ K _ this

theorem HasCoord.unique
    {i : Fin τ.rank} {y : ModGL τ K} {c c' : K} (h : HasCoord i y c)
    (h' : HasCoord i y c') : c = c' := by
  obtain ⟨b, hb, hy⟩ := h
  obtain ⟨b', hb', hy'⟩ := h'
  have hu := (simple_positive_root_complement τ K i).2.2.2.2.2.1
  exact xUnit_injective i (hu _ (xUnit_mem_rootSubgroup i c) _ (xUnit_mem_rootSubgroup i c') b hb
    b' hb' (hy.symm.trans hy')).1

theorem HasCoord.mul
    {i : Fin τ.rank} {y y' : ModGL τ K} {c c' : K} (h : HasCoord i y c)
    (h' : HasCoord i y' c') : HasCoord i (y * y') (c + c') := by
  obtain ⟨b, hb, rfl⟩ := h
  obtain ⟨b', hb', rfl⟩ := h'
  refine ⟨(xUnit τ K i c')⁻¹ * b * xUnit τ K i c' * b', mul_mem
    (unipComplement_conj_mem' i (xUnit_mem_posUnipotent i c') hb) hb', ?_⟩
  rw [xUnit_add]
  group

theorem HasCoord.inv
    {i : Fin τ.rank} {y : ModGL τ K} {c : K} (h : HasCoord i y c) :
    HasCoord i y⁻¹ (-c) := by
  obtain ⟨b, hb, rfl⟩ := h
  refine ⟨xUnit τ K i c * b⁻¹ * (xUnit τ K i c)⁻¹, ?_, ?_⟩
  · exact unipComplement_conj_mem i (xUnit_mem_posUnipotent i c) (inv_mem hb)
  · have h1 : xUnit τ K i (-c) = (xUnit τ K i c)⁻¹ := by
      rw [eq_inv_iff_mul_eq_one, ← xUnit_add, neg_add_cancel, xUnit_zero]
    rw [h1]
    group

theorem hasCoord_xUnit
    (i : Fin τ.rank) (c : K) : HasCoord i (xUnit τ K i c) c :=
  ⟨1, one_mem _, by rw [mul_one]⟩

theorem HasCoord.conj_posUnipotent
    {i : Fin τ.rank} {y : ModGL τ K} {c : K} (h : HasCoord i y c)
    {u : ModGL τ K} (hu : u ∈ posUnipotent τ K) : HasCoord i (u⁻¹ * y * u) c := by
  obtain ⟨d, hd⟩ := exists_coord i hu
  have h1 := (hd.inv.mul h).mul hd
  have h2 : -d + c + d = c := by ring
  rwa [h2] at h1

theorem torus_conj_mem_rootSpan
    {h : ModGL τ K} (hh : h ∈ torusGroup τ K)
    {S : Set (Fin τ.rank → ℤ)} (hS : ∀ α ∈ S, IsRoot τ α) {b : ModGL τ K}
    (hb : b ∈ rootSpan τ K S) : h * b * h⁻¹ ∈ rootSpan τ K S := by
  obtain ⟨l, hl⟩ := exists_torus_characters hh
  have hle : rootSpan τ K S ≤ (rootSpan τ K S).comap (MulAut.conj h).toMonoidHom := by
    refine iSup₂_le fun α hα g hg => ?_
    obtain ⟨c, rfl⟩ := mem_rootSubgroup.1 hg
    rw [Subgroup.mem_comap, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, (hl α (hS α hα)).2]
    exact pinnedX_mem_rootSpan hα _
  exact hle hb

theorem HasCoord.conj_torus
    {i : Fin τ.rank} {y : ModGL τ K} {c : K} (h : HasCoord i y c)
    {t : ModGL τ K} (ht : t ∈ torusGroup τ K) :
    ∃ s : K, s ≠ 0 ∧ HasCoord i (t * y * t⁻¹) (s * c) := by
  obtain ⟨l, hl⟩ := exists_torus_characters ht
  obtain ⟨b, hb, rfl⟩ := h
  set s : K := ((∏ j, l j ^ (Pi.single i 1 : Fin τ.rank → ℤ) j : Kˣ) : K) with hs
  refine ⟨s, Units.ne_zero _, t * b * t⁻¹, torus_conj_mem_rootSpan ht
    (S := simpleComplement τ i) (fun α hα => hα.1) hb, ?_⟩
  have h1 := (hl (Pi.single i 1) (isRoot_single τ i)).2 c
  simp only [pinnedX_single] at h1
  calc t * (xUnit τ K i c * b) * t⁻¹ = (t * xUnit τ K i c * t⁻¹) * (t * b * t⁻¹) := by group
    _ = xUnit τ K i (s * c) * (t * b * t⁻¹) := by rw [h1]

theorem borel_le_normalizer_posUnipotent :
    borelGroup τ K ≤ Subgroup.normalizer (posUnipotent τ K : Set (ModGL τ K)) :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_right).1
    (triangular_borel_structure.{0, 0} τ K).2.2.2.2.2.2.2.2.1

theorem conj_mem_posUnipotent_of_mem_borel
    {b : ModGL τ K} (hb : b ∈ borelGroup τ K)
    {u : ModGL τ K} (hu : u ∈ posUnipotent τ K) : b * u * b⁻¹ ∈ posUnipotent τ K :=
  (Subgroup.mem_normalizer_iff.1 (borel_le_normalizer_posUnipotent hb) u).1 hu

theorem pos_of_coord_of_conj_mem
    {i : Fin τ.rank} {w : WeylGroup τ} {y : ModGL τ K} {c : K}
    (hc : c ≠ 0) (hy : HasCoord i y c) (hyU : y ∈ posUnipotent τ K)
    (hconj : (canonicalRep (coxeterSystem τ) K w)⁻¹ * y * canonicalRep (coxeterSystem τ) K w ∈
      posUnipotent τ K) :
    0 < height (w⁻¹ • (Pi.single i 1 : Fin τ.rank → ℤ)) := by
  by_contra hneg
  set n := canonicalRep (coxeterSystem τ) K w with hn
  have hu : n⁻¹ * y * n ∈ (posUnipotent τ K : Set (ModGL τ K)) := hconj
  rw [posUnipotent_eq_mul_rootSpan w] at hu
  obtain ⟨uJ, huJ, uI, huI, huu⟩ := hu
  have hUB : posUnipotent τ K ≤ borelGroup τ K := le_sup_right
  have hbij := bijOn_bruhatCell (K := K) w
  have hmem1 : (y, (1 : ModGL τ K)) ∈
      (borelGroup τ K : Set (ModGL τ K)) ×ˢ
        (rootSpan τ K (inversionSet w) : Set (ModGL τ K)) :=
    ⟨hUB hyU, one_mem _⟩
  have hmem2 : (n * uJ * n⁻¹, uI) ∈
      (borelGroup τ K : Set (ModGL τ K)) ×ˢ
        (rootSpan τ K (inversionSet w) : Set (ModGL τ K)) :=
    ⟨hUB (canonicalRep_conj_mem_posUnipotent huJ), huI⟩
  have heq : y * n * 1 = (n * uJ * n⁻¹) * n * uI := by
    have h1 : y * n = n * (n⁻¹ * y * n) := by group
    rw [mul_one, h1, ← huu]
    group
  have hpair := hbij.injOn hmem1 hmem2 heq
  have hyeq : y = n * uJ * n⁻¹ := congrArg Prod.fst hpair
  have hyspan : y ∈ rootSpan τ K ((fun α => w • α) '' nonInversionSet w) := by
    rw [hyeq]
    exact canonicalRep_conj_mem_rootSpan (fun α (h : α ∈ nonInversionSet w) => h.1) huJ
  have hsub : (fun α => w • α) '' nonInversionSet w ⊆ simpleComplement τ i := by
    rintro _ ⟨α, ⟨hα, hαpos, hwα⟩, rfl⟩
    refine ⟨IsRoot.smul hα w, hwα, fun h => hneg ?_⟩
    have : α = w⁻¹ • (Pi.single i 1 : Fin τ.rank → ℤ) := by
      rw [← h, inv_smul_smul]
    rw [← this]
    exact hαpos
  have hle : rootSpan τ K ((fun α => w • α) '' nonInversionSet w) ≤ unipComplement τ K i :=
    biSup_mono hsub
  have hyU' : y ∈ unipComplement τ K i := hle hyspan
  obtain ⟨b, hb, hyb⟩ := hy
  have hxb : xUnit τ K i c ∈ unipComplement τ K i := by
    have : xUnit τ K i c = y * b⁻¹ := by rw [hyb]; group
    rw [this]
    exact mul_mem hyU' (inv_mem hb)
  have hinf : rootSubgroup τ K (Pi.single i 1) ⊓ unipComplement τ K i = ⊥ :=
    (simple_positive_root_complement τ K i).2.2.2.2.1
  have hx1 : xUnit τ K i c ∈ rootSubgroup τ K (Pi.single i 1) ⊓ unipComplement τ K i :=
    Subgroup.mem_inf.2 ⟨xUnit_mem_rootSubgroup i c, hxb⟩
  rw [hinf, Subgroup.mem_bot, ← xUnit_zero i] at hx1
  exact hc (xUnit_injective i hx1)

theorem mem_borelGroup_of_conj_simple_mem_posUnipotent
    {g : ModGL τ K}
    (hg : g ∈ adjointGroup τ K)
    (h : ∀ i : Fin τ.rank, g⁻¹ * xUnit τ K i 1 * g ∈ posUnipotent τ K) :
    g ∈ borelGroup τ K := by
  have hg' : g ∈ ⋃ w, bruhatCell τ K w := by
    rw [← adjointGroup_eq_iUnion_bruhatCell]
    exact hg
  obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hg'
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hw
  by_cases hw1 : w = 1
  · subst hw1
    rw [canonicalRep_one, mul_one]
    exact mul_mem hb hb'
  · exfalso
    obtain ⟨i, hroot, hneg⟩ := (weyl_exchange_condition τ).2.2.2 w⁻¹ (inv_ne_one.2 hw1)
    set n := canonicalRep (coxeterSystem τ) K w with hn
    have hx : xUnit τ K i 1 ∈ posUnipotent τ K := xUnit_mem_posUnipotent i 1
    have hyU : b⁻¹ * xUnit τ K i 1 * b ∈ posUnipotent τ K := by
      simpa using conj_mem_posUnipotent_of_mem_borel (inv_mem hb) hx
    have hb2 : b ∈ (posUnipotent τ K : Set (ModGL τ K)) * (torusGroup τ K : Set (ModGL τ K)) := by
      rw [← (triangular_borel_structure.{0, 0} τ K).2.2.2.2.2.1]
      exact hb
    obtain ⟨u, hu, t, ht, rfl⟩ := hb2
    have hcoord1 : HasCoord i (u⁻¹ * xUnit τ K i 1 * u) 1 :=
      (hasCoord_xUnit i 1).conj_posUnipotent hu
    obtain ⟨s, hs, hcoord2⟩ := hcoord1.conj_torus (inv_mem ht)
    have hy : (u * t)⁻¹ * xUnit τ K i 1 * (u * t) =
        t⁻¹ * (u⁻¹ * xUnit τ K i 1 * u) * t⁻¹⁻¹ := by group
    have hconj : n⁻¹ * ((u * t)⁻¹ * xUnit τ K i 1 * (u * t)) * n ∈ posUnipotent τ K := by
      have h1 := conj_mem_posUnipotent_of_mem_borel hb' (h i)
      have h2 : b' * ((u * t * n * b')⁻¹ * xUnit τ K i 1 * (u * t * n * b')) * b'⁻¹ =
          n⁻¹ * ((u * t)⁻¹ * xUnit τ K i 1 * (u * t)) * n := by group
      rwa [h2] at h1
    have hyU' : t⁻¹ * (u⁻¹ * xUnit τ K i 1 * u) * t⁻¹⁻¹ ∈ posUnipotent τ K := by
      rw [← hy]
      exact hyU
    rw [hy] at hconj
    rw [mul_one] at hcoord2
    have hpos := pos_of_coord_of_conj_mem hs hcoord2 hyU' hconj
    have := hneg
    omega

end CFSG.SignalizerFunctorTheorem.NonLocalExc
