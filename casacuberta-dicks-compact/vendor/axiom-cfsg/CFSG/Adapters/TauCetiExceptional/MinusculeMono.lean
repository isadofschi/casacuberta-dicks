/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeMono.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculePeel
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.RootSystem.Parabolic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.BruhatExtras
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Datum
public import CFSG.LieType.Steinberg.Minuscule.Form
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import Mathlib.RingTheory.Localization.Away.Basic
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
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.TauCetiBridge.Minuscule

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Minuscule CFSG.LieType.Steinberg
  CFSG.TauCetiBridge.BigCell CFSG.LieType.Universal CFSG.LieType.RootSystem MinData

section Mono

variable {d : ℕ} {K : Type*} [Field K]

@[expose] def IsMono (f : Module.End K (Fin d →₀ K)) : Prop :=
  ∀ a, ∃ b, ∃ c : K, f (Finsupp.single a 1) = c • Finsupp.single b 1

theorem IsMono.mul {f g : Module.End K (Fin d →₀ K)} (hf : IsMono f) (hg : IsMono g) :
    IsMono (f * g) := fun a => by
  obtain ⟨b, c, hb⟩ := hg a
  obtain ⟨b', c', hb'⟩ := hf b
  exact ⟨b', c * c', by rw [Module.End.mul_apply, hb, map_smul, hb', smul_smul]⟩

theorem isMono_one : IsMono (1 : Module.End K (Fin d →₀ K)) := fun a => ⟨a, 1, by simp⟩

theorem isMono_diagOp
    (μ : Fin d → K) : IsMono (diagOp μ) := fun a => ⟨a, μ a, diagOp_single μ a⟩

theorem natMat_apply_eq_zero_of_bigCellDet_ne_zero
    {f : (Module.End K (Fin d →₀ K))ˣ}
    {σ : Fin d → Fin d} {c : Fin d → K}
    (hσ : ∀ a, (f : Module.End K (Fin d →₀ K)) (Finsupp.single a 1) = c a • Finsupp.single (σ a) 1)
    (hinj : Function.Injective σ)
    (hΔ : bigCellDet (natMat K (f : Module.End K (Fin d →₀ K))) ≠ 0) (s : Fin d) : σ s = s := by
  suffices H : ∀ m : ℕ, ∀ s : Fin d, s.val = m → σ s = s from H s.val s rfl
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro s hs
  by_contra hne
  have hgt : s < σ s := by
    rcases lt_or_gt_of_ne hne with h | h
    · exact absurd (hinj (ih (σ s).val (hs ▸ Fin.lt_def.1 h) (σ s) rfl)) hne
    · exact h
  apply hΔ
  refine Finset.prod_eq_zero (Finset.mem_univ s) ?_
  refine Matrix.det_eq_zero_of_column_eq_zero ⟨s, by simp⟩ fun r => ?_
  rw [Matrix.toBlock_apply, natMat_apply, hσ, Finsupp.smul_apply,
    Finsupp.single_eq_of_ne, smul_zero]
  intro e
  have hr := r.2
  rw [← e] at hgt
  exact absurd (Fin.lt_def.1 hgt) (by omega)

theorem natMat_eq_zero_of_isMono {f : (Module.End K (Fin d →₀ K))ˣ}
    (hf : IsMono (f : Module.End K (Fin d →₀ K)))
    (hΔ : bigCellDet (natMat K (f : Module.End K (Fin d →₀ K))) ≠ 0) {r s : Fin d}
    (hrs : r ≠ s) : natMat K (f : Module.End K (Fin d →₀ K)) r s = 0 := by
  choose σ c hσ using hf
  have hc : ∀ a, c a ≠ 0 := fun a h => by
    have e := congrArg (f⁻¹ : (Module.End K (Fin d →₀ K))ˣ).val (hσ a)
    rw [h, zero_smul, map_zero, ← Module.End.mul_apply, Units.inv_mul, Module.End.one_apply]
      at e
    simpa using congrArg (fun v => v a) e
  have hinj : Function.Injective σ := fun a a' h => by
    by_contra hne
    have e : (f : Module.End K (Fin d →₀ K)) (c a' • Finsupp.single a 1 -
        c a • Finsupp.single a' 1) = 0 := by
      rw [map_sub, map_smul, map_smul, hσ, hσ, h, smul_smul, smul_smul, mul_comm, sub_self]
    have e' := congrArg (f⁻¹ : (Module.End K (Fin d →₀ K))ˣ).val e
    rw [map_zero, ← Module.End.mul_apply, Units.inv_mul, Module.End.one_apply] at e'
    have := congrArg (fun v => v a) e'
    simp [Ne.symm hne] at this
    exact hc a' this
  rw [natMat_apply, hσ, natMat_apply_eq_zero_of_bigCellDet_ne_zero hσ hinj hΔ s,
    Finsupp.smul_apply, Finsupp.single_eq_of_ne hrs, smul_zero]

theorem apply_single_eq_of_diag {f : Module.End K (Fin d →₀ K)}
    (hdiag : ∀ r s, r ≠ s → natMat K f r s = 0) (s : Fin d) :
    f (Finsupp.single s 1) = natMat K f s s • Finsupp.single s 1 := by
  ext r
  rw [Finsupp.smul_apply, smul_eq_mul, Finsupp.single_apply]
  by_cases h : s = r
  · subst h
    rw [natMat_apply, ite_eq_left rfl, mul_one]
  · rw [ite_eq_right h, mul_zero, ← natMat_apply, hdiag r s (Ne.symm h)]

end Mono

section Group

variable {τ : Tag} {D : MinData τ} (hV : D.Valid) (hA : TauCeti.IsFiniteType τ.cartan)
  (K : Type*) [Field K]

include hV in
theorem isMono_nOp
    (i : Fin τ.rank) : IsMono (D.nOp K i) := fun a => by
  rw [hV.nOp_single]
  split_ifs
  · exact ⟨_, -1, by rw [neg_one_smul]⟩
  · exact ⟨_, 1, by rw [one_smul]⟩

include hA in
theorem isMono_of_mem_weylN
    {x : hV.minGroup K} (hx : x ∈ weylN (hV.nm K) (hV.torus K)) :
    IsMono (hV.endo K x) := by
  obtain ⟨t, ht, ω, rfl⟩ := (mem_weylN_iff (hV.minDatum_isCTGroupDatum hA K)).1 hx
  rw [hV.endo_mul]
  obtain ⟨μ, hμ⟩ := hV.exists_diagOp_of_mem_iSup_torus K ht
  refine hμ ▸ (isMono_diagOp μ).mul ?_
  clear hx
  induction ω with
  | nil => exact isMono_one
  | cons i ω ih =>
    rw [List.map_cons, List.prod_cons, hV.endo_mul, hV.endo_nm]
    exact (isMono_nOp hV K i).mul ih

include hA in
theorem mem_iSup_torus_of_diag
    (hpd : (τ.cartan.map (Int.cast : ℤ → ℚ)).PosDef)
    {m : hV.minGroup K} (hm : m ∈ weylN (hV.nm K) (hV.torus K))
    (hdiag : ∀ r s, r ≠ s → natMat K (hV.endo K m) r s = 0) : m ∈ ⨆ i, hV.torus K i := by
  set hct := hV.minDatum_isCTGroupDatum hA K
  have hext := hV.minDatum_steinbergExtras hA K hpd
  obtain ⟨v, hv⟩ := exists_actsAs hct hm
  refine mem_iSup_of_actsAs_one hct hext hm fun γ hγ => ?_
  rw [hv γ hγ, map_one, Module.End.one_apply]
  have hγ' : IsRoot τ γ := (hV.mem_minDatum_roots hA K).1 hγ
  have hvγ : IsRoot τ (weylAction hA v γ) :=
    (hV.mem_minDatum_roots hA K).1 (weylAction_mem_roots hA v hγ)
  suffices e : weylAction hA v γ = γ by rw [e]
  have hmx : m * hV.xm K γ 1 * m⁻¹ ∈ hV.rootGroup K (weylAction hA v γ) := by
    rw [show hV.rootGroup K (weylAction hA v γ) = _ from (hv γ hγ).symm]
    exact ⟨_, hV.xm_mem_rootGroup K γ 1, rfl⟩
  obtain ⟨c, hc⟩ := (hV.mem_rootGroup K).1 hmx
  set μ := fun s => natMat K (hV.endo K m) s s
  have hscale : ∀ s, hV.endo K m (Finsupp.single s 1) = μ s • Finsupp.single s 1 :=
    apply_single_eq_of_diag hdiag
  have hmm : hV.endo K m⁻¹ * hV.endo K m = 1 := hV.endo_inv_mul K m
  have hμ : ∀ s, μ s ≠ 0 := fun s h0 => by
    have e1 := congrArg (fun f : Module.End K (Fin D.d →₀ K) => f (Finsupp.single s 1)) hmm
    simp only [Module.End.mul_apply, hscale, h0, zero_smul, map_zero, Module.End.one_apply] at e1
    simpa using congrArg (fun v => v s) e1
  have hinv : ∀ s, hV.endo K m⁻¹ (Finsupp.single s 1) = (μ s)⁻¹ • Finsupp.single s 1 := by
    intro s
    have e1 := congrArg (fun f : Module.End K (Fin D.d →₀ K) => f
      ((μ s)⁻¹ • Finsupp.single s 1)) hmm
    simp only [Module.End.mul_apply, map_smul, hscale, smul_smul, inv_mul_cancel₀ (hμ s),
      one_smul, Module.End.one_apply] at e1
    exact e1
  obtain ⟨a, ha⟩ : ∃ a, D.rootOp K γ (Finsupp.single a 1) ≠ 0 := by
    by_contra h
    push Not at h
    exact hV.rootOp_ne_zero (R := K) hγ' (ext_single fun a => by rw [h a, LinearMap.zero_apply])
  obtain ⟨b, hab, hs⟩ := (hV.isSignedMap_rootOp (R := K) hγ' a).resolve_left ha
  obtain ⟨σ, hσ, hEa⟩ : ∃ σ : K, σ ≠ 0 ∧
      D.rootOp K γ (Finsupp.single a 1) = σ • Finsupp.single b 1 := by
    rcases hs with h | h
    · exact ⟨1, one_ne_zero, by rw [h, one_smul]⟩
    · exact ⟨-1, neg_ne_zero.2 one_ne_zero, by rw [h, neg_one_smul]⟩
  have hL : hV.endo K (hV.xm K (weylAction hA v γ) c) (Finsupp.single a 1) b =
      Finsupp.single a (1 : K) b + c * D.rootOp K (weylAction hA v γ) (Finsupp.single a 1) b := by
    rw [hV.endo_xm]
    simp
  have hR : hV.endo K (m * hV.xm K γ 1 * m⁻¹) (Finsupp.single a 1) b =
      Finsupp.single a (1 : K) b + (μ a)⁻¹ * σ * μ b := by
    rw [hV.endo_mul, hV.endo_mul, Module.End.mul_apply, Module.End.mul_apply, hinv, hV.endo_xm,
      map_smul,
      LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply, one_smul, hEa, map_smul,
      map_add, map_smul, hscale, hscale]
    simp only [Finsupp.smul_apply, Finsupp.add_apply, smul_eq_mul]
    rw [Finsupp.single_eq_same]
    field_simp [hμ a]
  rw [hc, hR] at hL
  have hne : D.rootOp K (weylAction hA v γ) (Finsupp.single a 1) b ≠ 0 := fun h0 => by
    rw [h0, mul_zero, add_zero, add_eq_left] at hL
    exact mul_ne_zero (mul_ne_zero (inv_ne_zero (hμ a)) hσ) (hμ b) hL
  exact toWeight_injective hpd (add_left_cancel
    ((wt_eq_of_rootOp_single_apply_ne_zero hV hvγ hne).symm.trans hab))

end Group

end CFSG.TauCetiBridge.Minuscule
