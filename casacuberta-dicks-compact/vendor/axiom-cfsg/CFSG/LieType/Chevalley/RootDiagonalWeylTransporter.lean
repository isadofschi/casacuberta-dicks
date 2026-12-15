/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/RootDiagonalWeylTransporter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Braid
public import CFSG.LieType.Chevalley.BraidWalk
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.BruhatDecomposition
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedCompatibleDiagonal
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangAdjointDiagonalLift
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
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
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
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

open CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
open scoped Pointwise

variable {τ : Tag} {K : Type} [Field K]

theorem rootChar_smul_eq_rootChar_of_forall_isRoot
    {a b : Fin τ.rank → Kˣ} {w : WeylGroup τ}
    (h : ∀ α, IsRoot τ α → rootChar a (w • α) = rootChar b α) (v : Fin τ.rank → ℤ) :
    rootChar a (w • v) = rootChar b v := by
  have hv : v = ∑ i, v i • (Pi.single i 1 : Fin τ.rank → ℤ) := by
    ext j
    simp [Finset.sum_apply, Pi.single_apply]
  have hw : w • v = ∑ i, v i • (w • (Pi.single i 1 : Fin τ.rank → ℤ)) := by
    conv_lhs => rw [hv]
    rw [Finset.smul_sum]
    exact Finset.sum_congr rfl fun i _ => smul_comm w (v i) _
  rw [hw, rootChar_sum]
  conv_rhs => rw [hv, rootChar_sum]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [rootChar_zsmul, rootChar_zsmul, h _ (.basis i)]

theorem rootDiag_canonicalRep_hVec
    (a : Fin τ.rank → Kˣ) (w : WeylGroup τ) (j : Fin τ.rank) :
    rootDiag a ((canonicalRep (coxeterSystem τ) K w : Module.End K (RootModule τ K))
      (hVec τ K j)) =
      (canonicalRep (coxeterSystem τ) K w : Module.End K (RootModule τ K)) (hVec τ K j) := by
  obtain ⟨ω, hω, rfl⟩ := (coxeterSystem τ).exists_isReduced w
  rw [canonicalRep_wordProd hω, ← RootWalk.hVecSum_single, RootWalk.prod_weylElt_hVecSum]
  simp only [RootWalk.hVecSum, map_sum, map_smul, rootDiag_hVec]

theorem rootDiagUnit_canonicalRep_rootVec
    (a : Fin τ.rank → Kˣ) (w : WeylGroup τ)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) {c : Kˣ}
    (hc : (canonicalRep (coxeterSystem τ) K w : Module.End K (RootModule τ K)) (rootVec τ K α) =
      (c : K) • rootVec τ K (w • α)) :
    ((rootDiagUnit τ a : ModGL τ K) : Module.End K (RootModule τ K))
        ((canonicalRep (coxeterSystem τ) K w : Module.End K (RootModule τ K)) (rootVec τ K α)) =
      ((c : K) * (rootChar a (w • α) : K)) • rootVec τ K (w • α) := by
  rw [hc, map_smul, show ((rootDiagUnit τ a : ModGL τ K) : Module.End K (RootModule τ K)) =
    rootDiag a from rfl, rootDiag_rootVec a (IsRoot.smul hα w), smul_smul]

theorem canonicalRep_rootDiagUnit_rootVec
    (b : Fin τ.rank → Kˣ) (w : WeylGroup τ)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) {c : Kˣ}
    (hc : (canonicalRep (coxeterSystem τ) K w : Module.End K (RootModule τ K)) (rootVec τ K α) =
      (c : K) • rootVec τ K (w • α)) :
    (canonicalRep (coxeterSystem τ) K w : Module.End K (RootModule τ K))
        (((rootDiagUnit τ b : ModGL τ K) : Module.End K (RootModule τ K)) (rootVec τ K α)) =
      ((rootChar b α : K) * (c : K)) • rootVec τ K (w • α) := by
  rw [show ((rootDiagUnit τ b : ModGL τ K) : Module.End K (RootModule τ K)) = rootDiag b from rfl,
    rootDiag_rootVec b hα, map_smul, hc, smul_smul]

theorem rootDiagUnit_eq_conj_canonicalRep_iff
    (a b : Fin τ.rank → Kˣ) (w : WeylGroup τ) :
    rootDiagUnit τ a = canonicalRep (coxeterSystem τ) K w * rootDiagUnit τ b *
        (canonicalRep (coxeterSystem τ) K w)⁻¹ ↔
      ∀ v : Fin τ.rank → ℤ, rootChar a (w • v) = rootChar b v := by
  have hmaps := mapsRootLines_canonicalRep (R := K) w
  rw [eq_mul_inv_iff_mul_eq]
  constructor
  · intro h
    refine rootChar_smul_eq_rootChar_of_forall_isRoot fun α hα => ?_
    obtain ⟨c, hc⟩ := hmaps α hα
    have h1 := congrArg (fun f : ModGL τ K => (f : Module.End K (RootModule τ K))
      (rootVec τ K α)) h
    simp only [Units.val_mul, Module.End.mul_apply] at h1
    rw [rootDiagUnit_canonicalRep_rootVec a w hα hc,
      canonicalRep_rootDiagUnit_rootVec b w hα hc] at h1
    have h2 := eq_of_smul_rootVec_eq_smul (IsRoot.smul hα w) h1
    rw [mul_comm] at h2
    exact Units.ext (mul_right_cancel₀ c.ne_zero h2)
  · intro h
    refine Units.ext (rootModule_end_ext (fun j => ?_) fun β hβ => ?_)
    · simp only [Units.val_mul, Module.End.mul_apply]
      rw [show ((rootDiagUnit τ a : ModGL τ K) : Module.End K (RootModule τ K)) = rootDiag a
          from rfl, rootDiag_canonicalRep_hVec,
        show ((rootDiagUnit τ b : ModGL τ K) : Module.End K (RootModule τ K)) = rootDiag b
          from rfl, rootDiag_hVec]
    · obtain ⟨c, hc⟩ := hmaps β hβ
      simp only [Units.val_mul, Module.End.mul_apply]
      rw [rootDiagUnit_canonicalRep_rootVec a w hβ hc,
        canonicalRep_rootDiagUnit_rootVec b w hβ hc, h β, mul_comm]

theorem rootDiagUnit_mem_torusGroup
    [IsAlgClosed K] (a : Fin τ.rank → Kˣ) :
    rootDiagUnit τ a ∈ torusGroup τ K := by
  obtain ⟨t, ht⟩ := (exceptional_Lang_adjoint_diagonal_lift τ K a).2
  rw [ht]
  refine Subgroup.list_prod_mem _ fun g hg => ?_
  obtain ⟨j, -, rfl⟩ := List.mem_map.1 hg
  exact torusElt_mem_torusGroup j _

theorem rootDiagUnit_eq_conj_canonicalRep_of_mem_bruhatCell
    [IsAlgClosed K]
    (a b : Fin τ.rank → Kˣ) {w : WeylGroup τ} {g : ModGL τ K} (hg : g ∈ bruhatCell τ K w)
    (hconj : g * rootDiagUnit τ b * g⁻¹ = rootDiagUnit τ a) :
    rootDiagUnit τ a = canonicalRep (coxeterSystem τ) K w * rootDiagUnit τ b *
      (canonicalRep (coxeterSystem τ) K w)⁻¹ := by
  have hTB := triangular_borel_structure.{0, 0} τ K
  have hTa := rootDiagUnit_mem_torusGroup (τ := τ) a
  have hTb := rootDiagUnit_mem_torusGroup (τ := τ) b
  set n := canonicalRep (coxeterSystem τ) K w with hn
  set da := rootDiagUnit τ a with hda
  set db := rootDiagUnit τ b with hdb
  obtain ⟨⟨bb, v⟩, ⟨hbb, hv⟩, hbv⟩ := ((bruhat_cell_factorization τ K).1 w).2.2 hg
  have hbb' : bb ∈ (torusGroup τ K : Set (ModGL τ K)) * (posUnipotent τ K : Set (ModGL τ K)) := by
    rw [← hTB.2.2.2.2.1]
    exact hbb
  obtain ⟨h, hh, u, hu, rfl⟩ := hbb'
  simp only at hbv
  subst hbv
  have hconj' : h * u * n * v * db * (h * u * n * v)⁻¹ = da := hconj
  set s := n * db * n⁻¹ with hs
  have hsT : s ∈ torusGroup τ K :=
    (Subgroup.mem_normalizer_iff.1 (canonicalRep_mem_normalizer (R := K) w) db).1 hTb
  set t := da * s⁻¹ with ht
  have htT : t ∈ torusGroup τ K := mul_mem hTa (inv_mem hsT)
  have hdu : da * u * da⁻¹ ∈ posUnipotent τ K := by
    have := ((chevalley_root_character_and_field_conjugation τ K).2.2.2.1 a).2.1
    rw [← this]
    exact ⟨u, hu, rfl⟩
  have hdv : db * v * db⁻¹ ∈ rootSpan τ K (inversionSet w) := by
    have : (rootSpan τ K (inversionSet w)).map (MulAut.conj db).toMonoidHom =
        rootSpan τ K (inversionSet w) :=
      map_rootSpan_of_forall fun α hα => map_conj_rootDiagUnit_rootSubgroup b hα.1
    rw [← this]
    exact ⟨v, hv, rfl⟩
  have hu' : t⁻¹ * (da * u * da⁻¹) * t ∈ posUnipotent τ K := by
    have hN := hTB.2.2.1 (inv_mem htT)
    have := (Subgroup.mem_normalizer_iff.1 hN (da * u * da⁻¹)).1 hdu
    simpa using this
  have hg' : da * (h * u * n * v) * db⁻¹ = h * u * n * v := by
    rw [← hconj']
    group
  have heq : h * t * (t⁻¹ * (da * u * da⁻¹) * t) * n * (db * v * db⁻¹) = h * u * n * v := by
    calc h * t * (t⁻¹ * (da * u * da⁻¹) * t) * n * (db * v * db⁻¹) =
        (h * da) * u * n * v * db⁻¹ := by
          simp only [ht, hs]
          group
      _ = da * (h * u * n * v) * db⁻¹ := by
          have hcomm : da * h = h * da := rootDiagUnit_mul_comm_of_mem_torusGroup a hh
          rw [← hcomm]
          group
      _ = h * u * n * v := hg'
  obtain ⟨-, h1, -⟩ := (Chevalley_toral_centralizer_Bruhat_factors τ K a).2.1 w w (h * t) h _ u _ v
    (mul_mem hh htT) hh hu' hu hdv hv heq
  have ht1 : t = 1 := by
    rwa [mul_eq_left] at h1
  rw [ht, mul_inv_eq_one] at ht1
  exact ht1

theorem exceptional_root_diagonal_conjugacy_Weyl_transporter
    (τ : Tag) (K : Type) [Field K]
    [IsAlgClosed K] (a b : Fin τ.rank → Kˣ) :
    ((∃ g ∈ adjointGroup τ K, g * rootDiagUnit τ b * g⁻¹ = rootDiagUnit τ a) ↔
      ∃ w : WeylGroup τ, ∀ v : Fin τ.rank → ℤ, rootChar a (w • v) = rootChar b v) ∧
    (∀ (w : WeylGroup τ) (g : ModGL τ K), g ∈ bruhatCell τ K w →
      g * rootDiagUnit τ b * g⁻¹ = rootDiagUnit τ a →
        rootDiagUnit τ a = canonicalRep (coxeterSystem τ) K w * rootDiagUnit τ b *
          (canonicalRep (coxeterSystem τ) K w)⁻¹) ∧
    (∀ w : WeylGroup τ, rootDiagUnit τ a = canonicalRep (coxeterSystem τ) K w *
        rootDiagUnit τ b * (canonicalRep (coxeterSystem τ) K w)⁻¹ ↔
      ∀ v : Fin τ.rank → ℤ, rootChar a (w • v) = rootChar b v) ∧
    ∀ w : WeylGroup τ, canonicalRep (coxeterSystem τ) K w ∈ adjointGroup τ K := by
  refine ⟨⟨fun ⟨g, hg, hconj⟩ => ?_, fun ⟨w, hw⟩ => ?_⟩, fun w g hg hconj =>
    rootDiagUnit_eq_conj_canonicalRep_of_mem_bruhatCell a b hg hconj,
    fun w => rootDiagUnit_eq_conj_canonicalRep_iff a b w,
    fun w => canonicalRep_mem_adjointGroup _ K w⟩
  · have hg' : g ∈ (adjointGroup τ K : Set (ModGL τ K)) := hg
    rw [(bruhat_decomposition τ K).1, Set.mem_iUnion] at hg'
    obtain ⟨w, hw⟩ := hg'
    exact ⟨w, (rootDiagUnit_eq_conj_canonicalRep_iff a b w).1
      (rootDiagUnit_eq_conj_canonicalRep_of_mem_bruhatCell a b hw hconj)⟩
  · exact ⟨_, canonicalRep_mem_adjointGroup _ K w,
      ((rootDiagUnit_eq_conj_canonicalRep_iff a b w).2 hw).symm⟩

end CFSG.LieType.Chevalley
