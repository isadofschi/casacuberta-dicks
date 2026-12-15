/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/UnitaryHigherRankOneTorus.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalGroups.UnitaryFlag.HyperbolicData
public import CFSG.ClassicalGroups.UnitaryFlag.ModelTransport
public import CFSG.ClassicalGroups.UnitaryFlag.OrderSylow
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.FieldUnitaryNorm
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearUnitaryField
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherOrthogonality
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherPointNormalizer
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherPolarRecovery
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherRankOnePoint
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherRankOneRoot
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherSemilinearData
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Matrix.ColumnRowPartitioned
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
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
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
public import Mathlib.LinearAlgebra.Basis.Bilinear
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical

public section

namespace CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher

open Matrix CFSG.ClassicalGroups.UnitaryFlag CFSG.LinearGroups CFSG.LocalAnalysis.ComponentInitial

variable {p f : ℕ} {K : Type} [Field K]

theorem gcd_sq_sub_one (q : ℕ) (hq : 1 ≤ q) :
    Nat.gcd (q ^ 2 - 1) (2 * q - 1) = Nat.gcd 3 (q + 1) := by
  have hq2 : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ hq
  have hsq : q ^ 2 - 1 = (q + 1) * (q - 1) := by
    zify [hq, hq2]
    ring
  apply Nat.dvd_antisymm
  ·
    set d := Nat.gcd (q ^ 2 - 1) (2 * q - 1) with hd
    have h1 : d ∣ (2 * q + 1) * (2 * q - 1) := Dvd.dvd.mul_left (Nat.gcd_dvd_right _ _) _
    have h2 : d ∣ 4 * (q ^ 2 - 1) := Dvd.dvd.mul_left (Nat.gcd_dvd_left _ _) _
    have h3 : (2 * q + 1) * (2 * q - 1) = 4 * (q ^ 2 - 1) + 3 := by
      have h2q : 1 ≤ 2 * q := by omega
      zify [h2q, hq2]
      ring
    have hd3 : d ∣ 3 := by
      rw [h3] at h1
      exact (Nat.dvd_add_right h2).mp h1
    have h4 : 2 * (q + 1) = (2 * q - 1) + 3 := by omega
    have hd2 : d ∣ 2 * (q + 1) := by
      rw [h4]
      exact Nat.dvd_add (Nat.gcd_dvd_right _ _) hd3
    have hcop : Nat.Coprime d 2 := by
      have := Nat.Coprime.coprime_dvd_left hd3 (by norm_num : Nat.Coprime 3 2)
      exact this
    exact Nat.dvd_gcd hd3 (hcop.dvd_of_dvd_mul_left hd2)
  · set e := Nat.gcd 3 (q + 1) with he
    have he3 : e ∣ 3 := Nat.gcd_dvd_left _ _
    have heq : e ∣ q + 1 := Nat.gcd_dvd_right _ _
    refine Nat.dvd_gcd ?_ ?_
    · rw [hsq]
      exact Dvd.dvd.mul_right heq _
    · have h4 : 2 * q - 1 = 2 * (q + 1) - 3 := by omega
      rw [h4]
      exact Nat.dvd_sub (Dvd.dvd.mul_left heq 2) he3

section Chi

variable (h : UnitaryFieldData p f K)

theorem coe_rkOneChi (s : Kˣ) : (rkOneChi h s : K) = h.bar s ^ 2 / s := by
  change ((Units.map (h.bar : K →* K) s ^ 2 * s⁻¹ : Kˣ) : K) = _
  rw [Units.val_mul, Units.val_pow_eq_pow_val, Units.coe_map, Units.val_inv_eq_inv_val,
    div_eq_mul_inv]
  rfl

theorem norm_rkOneChi (s : Kˣ) : h.norm (rkOneChi h s : K) = h.norm s := by
  have hs : (s : K) ≠ 0 := s.ne_zero
  have hbs : h.bar (s : K) ≠ 0 := (map_ne_zero h.bar).mpr hs
  rw [coe_rkOneChi, UnitaryFieldData.norm, UnitaryFieldData.norm, map_div₀, map_pow, h.bar_bar]
  field_simp

theorem rkOneChi_eq_pow (s : Kˣ) : rkOneChi h s = s ^ (2 * p ^ f - 1) := by
  have hq : 1 ≤ p ^ f := Nat.one_le_pow _ _ h.prime.pos
  refine Units.ext ?_
  rw [coe_rkOneChi, UnitaryFieldData.bar_apply, Units.val_pow_eq_pow_val,
    pow_sub₀ _ s.ne_zero (by omega), pow_one, ← pow_mul, mul_comm, div_eq_mul_inv]

theorem rkOneM_eq_zpowers {g : Kˣ} (hg : ∀ x, x ∈ Subgroup.zpowers g) :
    rkOneM h = Subgroup.zpowers (g ^ (2 * p ^ f - 1)) := by
  have hcomm : ∀ k : ℤ, (g ^ (2 * p ^ f - 1)) ^ k = (g ^ k) ^ (2 * p ^ f - 1) := fun k => by
    rw [← zpow_natCast (g ^ k), ← zpow_natCast g, ← _root_.zpow_mul, ← _root_.zpow_mul,
      mul_comm]
  ext x
  constructor
  · rintro ⟨s, rfl⟩
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg s)
    change rkOneChi h (g ^ k) ∈ _
    rw [rkOneChi_eq_pow, ← hcomm]
    exact Subgroup.zpow_mem_zpowers _ _
  · intro hx
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    refine ⟨g ^ k, ?_⟩
    change rkOneChi h (g ^ k) = _
    rw [rkOneChi_eq_pow, hcomm]

theorem card_rkOneM : Nat.card (rkOneM h) = ((p ^ f) ^ 2 - 1) / rkOneDelta p f := by
  have := h.finite
  have hq : 1 ≤ p ^ f := Nat.one_le_pow _ _ h.prime.pos
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := Kˣ)
  rw [rkOneM_eq_zpowers h hg, Nat.card_zpowers, orderOf_pow' _ (by omega),
    orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, UnitaryFieldData.card_eq_sq h,
    gcd_sq_sub_one _ hq, rkOneDelta]

theorem map_norm_rkOneM : (rkOneM h).map (Units.map h.normHom) = ⊤ := by
  refine eq_top_iff.mpr fun y _ => ?_
  obtain ⟨s, rfl⟩ := (unitary_field_norm h).2.1 y
  refine ⟨rkOneChi h s, ⟨s, rfl⟩, Units.ext (Subtype.ext ?_)⟩
  simp only [Units.coe_map, UnitaryFieldData.coe_normHom]
  exact norm_rkOneChi h s

theorem card_rkOneM_inf_ker : Nat.card ↥(rkOneM h ⊓ (Units.map h.normHom).ker) =
    (p ^ f + 1) / rkOneDelta p f := by
  have := h.finite
  have hq : 2 ≤ p ^ f := two_le_q h
  set Nm : rkOneM h →* h.fixedFieldˣ := (Units.map h.normHom).comp (rkOneM h).subtype
  have hNm : Function.Surjective Nm := by
    intro y
    have hy : y ∈ (rkOneM h).map (Units.map h.normHom) := by
      rw [map_norm_rkOneM h]
      exact Subgroup.mem_top y
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨⟨x, hx⟩, rfl⟩
  have hcard := Subgroup.card_eq_card_quotient_mul_card_subgroup Nm.ker
  rw [Nat.card_congr (QuotientGroup.quotientKerEquivOfSurjective Nm hNm).toEquiv,
    Nat.card_units, UnitaryFieldData.card_fixedField, card_rkOneM h] at hcard
  have hker : Nat.card Nm.ker = Nat.card ↥(rkOneM h ⊓ (Units.map h.normHom).ker) := by
    rw [← Nat.card_congr (Subgroup.subgroupOfEquivOfLe (inf_le_left :
      rkOneM h ⊓ (Units.map h.normHom).ker ≤ rkOneM h)).toEquiv, Subgroup.inf_subgroupOf_left]
    rfl
  rw [hker] at hcard
  have hδ : rkOneDelta p f ∣ p ^ f + 1 := Nat.gcd_dvd_right _ _
  have hsq : (p ^ f) ^ 2 - 1 = (p ^ f - 1) * (p ^ f + 1) := by
    have hq2 : 1 ≤ (p ^ f) ^ 2 := Nat.one_le_pow _ _ (by omega)
    have hq1 : 1 ≤ p ^ f := by omega
    zify [hq1, hq2]
    ring
  rw [hsq, Nat.mul_div_assoc _ hδ] at hcard
  exact (Nat.eq_of_mul_eq_mul_left (by omega) hcard).symm

end Chi

section TorusIso

variable (h : UnitaryFieldData p f K)

@[expose] noncomputable def rkOneTHom : Kˣ →* Equiv.Perm (hypIsotropicLines h 1 1) :=
  (hypProjLineAction h 1 1).comp ((hypProj h 1 1).comp (rkOneDHomSU h))

theorem rkOneTHom_apply (s : Kˣ) : rkOneTHom h s = rkOneTElt h s :=
  rfl

theorem rkOneChi_param (s : Kˣ) {a b : K} (hab : h.norm a + h.trace b = 0) :
    h.norm ((rkOneChi h s : K) * a) + h.trace (h.norm (rkOneChi h s : K) * b) = 0 := by
  have e : h.norm (s : K) = s * h.bar s := rfl
  rw [norm_rkOneChi, coe_rkOneChi, e]
  exact rkOneT_param h s.ne_zero hab

theorem rkOneTElt_conj_chi (s : Kˣ) {a b : K} (hab : h.norm a + h.trace b = 0) :
    rkOneTElt h s * rkOneU h a b hab * (rkOneTElt h s)⁻¹ =
      rkOneU h ((rkOneChi h s : K) * a) (h.norm (rkOneChi h s : K) * b)
        (rkOneChi_param h s hab) := by
  rw [rkOneTElt_conj]
  exact rkOneU_congr h _ (by rw [coe_rkOneChi]) (by rw [norm_rkOneChi]; rfl)

theorem rkOneTElt_eq_one_iff (s : Kˣ) : rkOneTElt h s = 1 ↔ rkOneChi h s = 1 := by
  constructor
  · intro ht
    obtain ⟨b, hb⟩ := exists_norm_add_trace_eq_zero h 1
    have h1 := rkOneTElt_conj_chi h s hb
    rw [ht, one_mul, inv_one, mul_one] at h1
    have h2 := (rkOneU_injective h1).1
    exact Units.ext (by rw [Units.val_one]; linear_combination -h2)
  · intro hc
    have hc' : (rkOneChi h s : K) = 1 := by rw [hc, Units.val_one]
    have hcomm : ∀ (a b : K) (hab : h.norm a + h.trace b = 0),
        rkOneTElt h s * rkOneU h a b hab = rkOneU h a b hab * rkOneTElt h s := by
      intro a b hab
      have h1 := rkOneTElt_conj_chi h s hab
      rw [rkOneU_congr h (rkOneChi_param h s hab) (by rw [hc', one_mul])
        (by rw [hc', UnitaryFieldData.norm, map_one, one_mul, one_mul])] at h1
      exact mul_inv_eq_iff_eq_mul.mp h1
    refine Equiv.ext fun L => ?_
    by_cases hL : L = infL h
    · rw [hL, rkOneTElt_infL]
      rfl
    · obtain ⟨a, b, hab, rfl⟩ := exists_rkPtL_eq L hL
      rw [← rkOneU_zeroL h hab, ← Equiv.Perm.mul_apply, hcomm, Equiv.Perm.mul_apply,
        rkOneTElt_zeroL]
      rfl

theorem ker_rkOneTHom : (rkOneTHom h).ker = (rkOneChi h).ker := by
  ext s
  rw [MonoidHom.mem_ker, MonoidHom.mem_ker, rkOneTHom_apply, rkOneTElt_eq_one_iff]

@[expose] noncomputable def rkOneTEquivM : rkOneT h ≃* rkOneM h :=
  (QuotientGroup.quotientKerEquivRange (rkOneTHom h)).symm.trans
    ((QuotientGroup.quotientMulEquivOfEq (ker_rkOneTHom h)).trans
      (QuotientGroup.quotientKerEquivRange (rkOneChi h)))

theorem rkOneTEquivM_apply (s : Kˣ) :
    (rkOneTEquivM h ⟨rkOneTElt h s, ⟨s, rfl⟩⟩ : Kˣ) = rkOneChi h s := by
  have h1 : (QuotientGroup.quotientKerEquivRange (rkOneTHom h)).symm ⟨rkOneTElt h s, ⟨s, rfl⟩⟩ =
      (s : Kˣ ⧸ (rkOneTHom h).ker) := by
    rw [MulEquiv.symm_apply_eq]
    rfl
  change ((QuotientGroup.quotientKerEquivRange (rkOneChi h))
    ((QuotientGroup.quotientMulEquivOfEq (ker_rkOneTHom h))
      ((QuotientGroup.quotientKerEquivRange (rkOneTHom h)).symm
        ⟨rkOneTElt h s, ⟨s, rfl⟩⟩)) : Kˣ) = _
  rw [h1, QuotientGroup.quotientMulEquivOfEq_mk]
  rfl

end TorusIso

theorem unitary_rank_one_torus_action (h : UnitaryFieldData p f K) :
    (∀ (s : Kˣ) (a b : K) (hab : h.norm a + h.trace b = 0),
      rkOneTElt h s * rkOneU h a b hab * (rkOneTElt h s)⁻¹ =
        rkOneU h ((rkOneChi h s : K) * a) (h.norm (rkOneChi h s : K) * b)
          (rkOneChi_param h s hab)) ∧
    (∃ e : rkOneT h ≃* rkOneM h, ∀ s : Kˣ,
      (e ⟨rkOneTElt h s, ⟨s, rfl⟩⟩ : Kˣ) = rkOneChi h s) ∧
    Nat.card (rkOneM h) = ((p ^ f) ^ 2 - 1) / rkOneDelta p f ∧
    (rkOneM h).map (Units.map h.normHom) = ⊤ ∧
    Nat.card ↥(rkOneM h ⊓ (Units.map h.normHom).ker) = (p ^ f + 1) / rkOneDelta p f ∧
    (2 < p ^ f → p ^ f - 1 < Nat.card (rkOneM h) ∧
      ∃ m ∈ rkOneM h ⊓ (Units.map h.normHom).ker, m ≠ 1) := by
  refine ⟨fun s a b hab => rkOneTElt_conj_chi h s hab,
    ⟨rkOneTEquivM h, rkOneTEquivM_apply h⟩, card_rkOneM h, map_norm_rkOneM h,
    card_rkOneM_inf_ker h, fun hq => ?_⟩
  have := h.finite
  set q := p ^ f with hqdef
  have hδ : rkOneDelta p f ∣ q + 1 := Nat.gcd_dvd_right _ _
  have hδ3 : rkOneDelta p f ≤ 3 := Nat.le_of_dvd (by norm_num) (Nat.gcd_dvd_left _ _)
  have hX : 2 ≤ (q + 1) / rkOneDelta p f := by
    by_contra hX
    have h1 := Nat.div_mul_cancel hδ
    have h2 : (q + 1) / rkOneDelta p f * rkOneDelta p f ≤ 1 * 3 :=
      Nat.mul_le_mul (by omega) hδ3
    omega
  have hsq : q ^ 2 - 1 = (q - 1) * (q + 1) := by
    have hq2 : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ (by omega)
    have hq1 : 1 ≤ q := by omega
    zify [hq1, hq2]
    ring
  refine ⟨?_, ?_⟩
  · rw [card_rkOneM h, ← hqdef, hsq, Nat.mul_div_assoc _ hδ]
    calc q - 1 < (q - 1) * 2 := by omega
      _ ≤ (q - 1) * ((q + 1) / rkOneDelta p f) := Nat.mul_le_mul_left _ hX
  · have hcard := card_rkOneM_inf_ker h
    rw [← hqdef] at hcard
    have h1 : 1 < Nat.card ↥(rkOneM h ⊓ (Units.map h.normHom).ker) := by omega
    obtain ⟨⟨m, hm⟩, hm1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp
      ((Subgroup.one_lt_card_iff_ne_bot _).mp h1)
    exact ⟨m, hm, fun h0 => hm1 (Subtype.ext h0)⟩

end CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher
