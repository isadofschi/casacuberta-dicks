/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/BigCellBruhat.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellOp
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.PositiveRootCollection
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootOps.Sparse
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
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
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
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
public import Mathlib.LinearAlgebra.Matrix.Block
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

namespace CFSG.TauCetiBridge.BigCell

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint
open CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

section Minors

variable {A : Type*} [CommRing A] {n : ℕ}

theorem leadMinor_mul_mul {L M U : Matrix (Fin n) (Fin n) A} (hL : ∀ i j, i < j → L i j = 0)
    (hU : ∀ i j, j < i → U i j = 0) (k : ℕ) :
    leadMinor (L * M * U) k = leadMinor L k * leadMinor M k * leadMinor U k := by
  set p : Fin n → Prop := fun i => i.val < k with hp
  have hl : L.toBlock p (fun i => ¬p i) = 0 := by
    ext i j
    have hi := i.2
    have hj := j.2
    simp only [hp] at hi hj
    exact hL _ _ (Fin.lt_def.2 (by omega))
  have hu : U.toBlock (fun i => ¬p i) p = 0 := by
    ext i j
    have hi := i.2
    have hj := j.2
    simp only [hp] at hi hj
    exact hU _ _ (Fin.lt_def.2 (by omega))
  rw [leadMinor, leadMinor, leadMinor, leadMinor, Matrix.toBlock_mul_eq_add p p p, hu,
    Matrix.mul_zero, add_zero, Matrix.toBlock_mul_eq_add p p p, hl, Matrix.zero_mul, add_zero,
    Matrix.det_mul, Matrix.det_mul]

theorem lower_diag_mul {D L : Matrix (Fin n) (Fin n) A} (hD : ∀ i j, i ≠ j → D i j = 0)
    (hL : ∀ i j, i < j → L i j = 0) (i j : Fin n) (hij : i < j) : (D * L) i j = 0 := by
  rw [Matrix.mul_apply, Finset.sum_eq_single i (fun k _ hk => by rw [hD i k hk.symm, zero_mul])
    (fun hi => absurd (Finset.mem_univ i) hi), hL i j hij, mul_zero]

end Minors

variable {τ : Tag}

abbrev kPos
    (τ : Tag) : ℕ := (Finset.univ.filter fun a : Label τ => 0 < a.weight).card

theorem weight_le_of_precedes {a b : Label τ} (h : b.Precedes a) : a.weight ≤ b.weight := by
  rcases h with h | ⟨h, -⟩
  · exact h.le
  · exact h.ge

theorem position_lt_kPos_iff
    (a : Label τ) : a.position < kPos τ ↔ 0 < a.weight := by
  classical
  constructor
  · intro ha
    by_contra hw
    push Not at hw
    have hsub : (Finset.univ.filter fun b : Label τ => 0 < b.weight) ⊆
        Finset.univ.filter fun b : Label τ => b.Precedes a := by
      intro b hb
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hb ⊢
      exact .inl (by omega)
    have := Finset.card_le_card hsub
    dsimp only [kPos] at ha
    unfold Label.position at ha
    omega
  · intro hw
    have hsub : (Finset.univ.filter fun b : Label τ => b.Precedes a) ⊆
        (Finset.univ.filter fun b : Label τ => 0 < b.weight).erase a := by
      intro b hb
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hb
      refine Finset.mem_erase.2 ⟨fun e => Label.Precedes.irrefl a (e ▸ hb), ?_⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      have := weight_le_of_precedes hb
      omega
    have h1 := Finset.card_le_card hsub
    have h2 := Finset.card_erase_lt_of_mem (s := Finset.univ.filter fun b : Label τ =>
      0 < b.weight) (Finset.mem_filter.2 ⟨Finset.mem_univ a, hw⟩)
    unfold Label.position
    convert lt_of_le_of_lt h1 h2

theorem kPos_pos (τ : Tag) : 0 < kPos τ :=
  Finset.card_pos.2 ⟨Sum.inr ⟨Pi.single (⟨0, τ.rank_pos⟩ : Fin τ.rank) (1 : ℤ),
    isRoot_single τ _⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, by
      simp only [Label.weight, height_single]
      exact one_pos⟩⟩

theorem kPos_le (τ : Tag) : kPos τ ≤ nLab τ :=
  (Finset.card_le_card (Finset.subset_univ _)).trans (Finset.card_univ.le)

theorem leadMinor_kPos_eq_zero
    {K : Type} [CommRing K] {g : (Module.End K (RootModule τ K))ˣ}
    {w : WeylGroup τ} (hg : MapsRootLines g w) (hw : w ≠ 1) :
    leadMinor (natMat τ K g) (kPos τ) = 0 := by
  obtain ⟨i, hi⟩ := exists_height_neg_of_ne_one hw
  obtain ⟨c, hc⟩ := hg _ (isRoot_single τ i)
  set b : Label τ := Sum.inr ⟨Pi.single i 1, isRoot_single τ i⟩
  have hb : (posEquiv τ b).val < kPos τ := by
    rw [posEquiv_val, position_lt_kPos_iff]
    simp only [b, Label.weight, height_single]
    exact one_pos
  refine Matrix.det_eq_zero_of_column_eq_zero ⟨posEquiv τ b, hb⟩ fun r => ?_
  rw [Matrix.toBlock_apply, natMat_apply, Equiv.symm_apply_apply]
  have hv : Finsupp.single b (1 : K) = rootVec τ K (Pi.single i 1) := by
    rw [rootVec, dite_eq_left (isRoot_single τ i)]
  rw [hv, hc, rootVec, dite_eq_left (IsRoot.smul (isRoot_single τ i) w), Finsupp.smul_apply,
    Finsupp.single_eq_of_ne, smul_zero]
  intro e
  have hpos : ((posEquiv τ).symm (r : Fin (nLab τ))).position < kPos τ := by
    rw [← posEquiv_val, Equiv.apply_symm_apply]
    exact r.2
  have hr' := (position_lt_kPos_iff _).1 hpos
  rw [e] at hr'
  simp only [Label.weight] at hr'
  omega

theorem bigCellDet_eq_zero_of_leadMinor_kPos {K : Type} [CommRing K]
    {M : Matrix (Fin (nLab τ)) (Fin (nLab τ)) K} (h : leadMinor M (kPos τ) = 0) :
    bigCellDet M = 0 := by
  have h1 := kPos_pos τ
  have h2 := kPos_le τ
  refine Finset.prod_eq_zero (Finset.mem_univ (⟨kPos τ - 1, by omega⟩ : Fin (nLab τ))) ?_
  rw [show kPos τ - 1 + 1 = kPos τ by omega]
  exact h

theorem natMat_borel_upper
    {K : Type} [Field K] {b : ModGL τ K} (hb : b ∈ borelGroup τ K)
    (i j : Fin (nLab τ)) (hji : j < i) :
    natMat τ K (b : Module.End K (RootModule τ K)) i j = 0 := by
  rw [natMat_apply]
  exact (triangular_borel_structure.{0, 0} τ K).2.2.2.2.2.2.2.2.2.1 b hb _ _
    ((precedes_iff_posEquiv_lt _ _).2 (by simpa using hji))

theorem exists_bigCellMat_eq_natMat
    {K : Type} [Field K] {z : ModGL τ K}
    (hz : z ∈ adjointGroup τ K) (hΔ : bigCellDet (natMat τ K z) ≠ 0) :
    ∃ (cm : Fin (nPos τ) → K) (a : Fin τ.rank → Kˣ) (cp : Fin (nPos τ) → K),
      bigCellMat cm a cp = natMat τ K z := by
  have hBS := triangular_borel_structure.{0, 0} τ K
  have hnz : nLong K * z ∈ (adjointGroup τ K : Set (ModGL τ K)) :=
    mul_mem (canonicalRep_mem_adjointGroup _ K _) hz
  rw [adjointGroup_eq_iUnion_bruhatCell] at hnz
  obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hnz
  obtain ⟨b, hb, b', hb', hbb⟩ := mem_bruhatCell.1 hw
  have hz' : z = (nLong K)⁻¹ * b * canonicalRep (coxeterSystem τ) K w * b' := by
    rw [mul_assoc, mul_assoc, ← mul_assoc b, hbb, inv_mul_cancel_left]
  have hTU : ∀ x ∈ borelGroup τ K, ∃ t ∈ torusGroup τ K, ∃ u ∈ posUnipotent τ K, t * u = x := by
    intro x hx
    have hx' : x ∈ (borelGroup τ K : Set (ModGL τ K)) := hx
    rw [hBS.2.2.2.2.1] at hx'
    obtain ⟨t, ht, u, hu, e⟩ := Set.mem_mul.1 hx'
    exact ⟨t, ht, u, hu, e⟩
  obtain ⟨t₁, ht₁, u₁, hu₁, rfl⟩ := hTU b hb
  obtain ⟨t₂, ht₂, u₂, hu₂, rfl⟩ := hTU b' hb'
  have hN : nLong K ∈ Subgroup.normalizer (torusGroup τ K : Set (ModGL τ K)) :=
    (canonical_weyl_root_transport τ K).2.2 (longest τ)
  have ht₁' : (nLong K)⁻¹ * t₁ * nLong K ∈ torusGroup τ K := by
    have := (Subgroup.mem_normalizer_iff.1 (inv_mem hN) t₁).1 ht₁
    rwa [inv_inv] at this
  by_cases hww : w = longest τ
  · subst hww
    have hu₁' : t₁ * u₁ * t₁⁻¹ ∈ posUnipotent τ K :=
      (Subgroup.mem_normalizer_iff.1 (hBS.2.2.1 ht₁) u₁).1 hu₁
    have hbij := (positive_root_collection τ K).2 (posRootEnum τ) (posRootEnum_injective τ)
      (range_posRootEnum τ)
    obtain ⟨cm, -, hcm⟩ := hbij.2.2 hu₁'
    obtain ⟨cp, -, hcp⟩ := hbij.2.2 hu₂
    obtain ⟨a, ha⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup (mul_mem ht₁' ht₂)
    refine ⟨cm, a, cp, ?_⟩
    rw [bigCellMat_eq_natMat]
    congr 2
    change (nLong K)⁻¹ * uProd K cm * nLong K * rootDiagUnit τ a * uProd K cp = z
    have e1 : uProd K cm = t₁ * u₁ * t₁⁻¹ := hcm
    have e2 : uProd K cp = u₂ := hcp
    rw [e1, e2, ← ha, hz']
    group
  · exfalso
    apply hΔ
    have hmaps := ((mapsRootLines_canonicalRep (R := K) (longest τ)).inv).mul
      (mapsRootLines_canonicalRep (R := K) w)
    have hne : (longest τ)⁻¹ * w ≠ 1 := fun e => hww (inv_mul_eq_one.1 e).symm
    have hzf : (z : Module.End K (RootModule τ K)) =
        ((((nLong K)⁻¹ * t₁ * nLong K) * ((nLong K)⁻¹ * u₁ * nLong K) :
          (Module.End K (RootModule τ K))ˣ) : Module.End K (RootModule τ K)) *
        ((((nLong K)⁻¹ * canonicalRep (coxeterSystem τ) K w) :
          (Module.End K (RootModule τ K))ˣ) : Module.End K (RootModule τ K)) *
        (((t₂ * u₂) : (Module.End K (RootModule τ K))ˣ) : Module.End K (RootModule τ K)) := by
      rw [← Units.val_mul, ← Units.val_mul, hz']
      congr 1
      group
    have hL : ∀ i j, i < j → natMat τ K ((((nLong K)⁻¹ * t₁ * nLong K) *
        ((nLong K)⁻¹ * u₁ * nLong K) : (Module.End K (RootModule τ K))ˣ) :
          Module.End K (RootModule τ K)) i j = 0 := by
      intro i j hij
      rw [Units.val_mul, map_mul]
      exact lower_diag_mul (natMat_torusGroup ht₁')
        (natMat_negUnipotent (conj_mem_negUnipotent hu₁)).2 i j hij
    apply bigCellDet_eq_zero_of_leadMinor_kPos
    rw [hzf, map_mul, map_mul, leadMinor_mul_mul hL (natMat_borel_upper hb'),
      leadMinor_kPos_eq_zero hmaps hne, mul_zero, zero_mul]

end CFSG.TauCetiBridge.BigCell
