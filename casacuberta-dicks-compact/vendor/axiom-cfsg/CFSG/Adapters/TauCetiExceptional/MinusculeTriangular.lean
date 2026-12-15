/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeTriangular.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.BigCellLDU
public import CFSG.Adapters.TauCetiExceptional.BigCellNative
public import CFSG.Adapters.TauCetiExceptional.BigCellOp
public import CFSG.Adapters.TauCetiExceptional.MinusculeCell
public import CFSG.Adapters.TauCetiExceptional.MinusculeGenPoint
public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Sparse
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
public import CFSG.LieType.Steinberg.Collection
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Datum
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Universal.RootData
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
public import Mathlib.GroupTheory.NoncommPiCoprod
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
  CFSG.LieType.Chevalley

variable {τ : Tag} {D : MinData τ} (hV : D.Valid) (hA : TauCeti.IsFiniteType τ.cartan)
  (K : Type*) [Field K]

@[expose] def upperUniSubgroup :
    Subgroup (hV.minGroup K) where
  carrier := {g | IsUpperUni (natMat K (hV.endo K g)) ∧ IsUpperUni (natMat K (hV.endo K g⁻¹))}
  one_mem' := by
    simp only [Set.mem_ofPred_eq, inv_one, hV.endo_one, map_one]
    exact ⟨isUpperUni_one, isUpperUni_one⟩
  mul_mem' := fun {g h} hg hh => by
    simp only [Set.mem_ofPred_eq, mul_inv_rev, hV.endo_mul, map_mul] at hg hh ⊢
    exact ⟨hg.1.mul hh.1, hh.2.mul hg.2⟩
  inv_mem' := fun {g} hg => by
    simp only [Set.mem_ofPred_eq, inv_inv] at hg ⊢
    exact ⟨hg.2, hg.1⟩

@[expose] def lowerUniSubgroup :
    Subgroup (hV.minGroup K) where
  carrier := {g | IsLowerUni (natMat K (hV.endo K g)) ∧ IsLowerUni (natMat K (hV.endo K g⁻¹))}
  one_mem' := by
    simp only [Set.mem_ofPred_eq, inv_one, hV.endo_one, map_one]
    exact ⟨isLowerUni_one, isLowerUni_one⟩
  mul_mem' := fun {g h} hg hh => by
    simp only [Set.mem_ofPred_eq, mul_inv_rev, hV.endo_mul, map_mul] at hg hh ⊢
    exact ⟨hg.1.mul hh.1, hh.2.mul hg.2⟩
  inv_mem' := fun {g} hg => by
    simp only [Set.mem_ofPred_eq, inv_inv] at hg ⊢
    exact ⟨hg.2, hg.1⟩

theorem natMat_endo_xm
    (γ : Fin τ.rank → ℤ) (c : K) :
    natMat K (hV.endo K (hV.xm K γ c)) =
      natMat K (rootUnit hV K γ c : Module.End K (Fin D.d →₀ K)) := by
  rw [rootUnit_eq_xu]
  rfl

theorem posUnipotent_le_upperUniSubgroup
    (hord : DegOrdered D) :
    posUnipotent (hV.minDatum hA K) ≤ upperUniSubgroup hV K := by
  refine iSup₂_le fun γ hγ => ?_
  obtain ⟨hγ, hpos⟩ := hγ
  have hγ' := (hV.mem_minDatum_roots hA K).1 hγ
  rintro _ ⟨c, rfl⟩
  refine ⟨?_, ?_⟩
  · change IsUpperUni (natMat K (hV.endo K (hV.xm K γ (Multiplicative.toAdd c))))
    rw [natMat_endo_xm]
    exact isUpperUni_natMat_rootUnit hV hord K hγ' hpos _
  · change IsUpperUni (natMat K (hV.endo K (hV.xm K γ (Multiplicative.toAdd c))⁻¹))
    rw [hV.xm_neg, natMat_endo_xm]
    exact isUpperUni_natMat_rootUnit hV hord K hγ' hpos _

theorem negUnipotent_le_lowerUniSubgroup
    (hord : DegOrdered D) :
    negUnipotent (hV.minDatum hA K) ≤ lowerUniSubgroup hV K := by
  refine iSup₂_le fun γ hγ => ?_
  obtain ⟨hγ, hneg⟩ := hγ
  have hγ' := (hV.mem_minDatum_roots hA K).1 hγ
  rintro _ ⟨c, rfl⟩
  refine ⟨?_, ?_⟩
  · change IsLowerUni (natMat K (hV.endo K (hV.xm K γ (Multiplicative.toAdd c))))
    rw [natMat_endo_xm]
    exact isLowerUni_natMat_rootUnit hV hord K hγ' hneg _
  · change IsLowerUni (natMat K (hV.endo K (hV.xm K γ (Multiplicative.toAdd c))⁻¹))
    rw [hV.xm_neg, natMat_endo_xm]
    exact isLowerUni_natMat_rootUnit hV hord K hγ' hneg _

theorem natMat_torus
    {t : hV.minGroup K} (ht : t ∈ ⨆ i, hV.torus K i) {r s : Fin D.d}
    (hrs : r ≠ s) : natMat K (hV.endo K t) r s = 0 := by
  obtain ⟨μ, hμ⟩ := hV.exists_diagOp_of_mem_iSup_torus K ht
  rw [hμ, natMat_apply, diagOp_single, Finsupp.smul_apply, Finsupp.single_eq_of_ne hrs,
    smul_zero]

theorem exists_torusElt_eq
    {t : hV.minGroup K} (ht : t ∈ ⨆ i, hV.torus K i) :
    ∃ s : Fin τ.rank → Kˣ, torusElt hV K s = t := by
  have hendo : ∀ s s', torusElt hV K (s * s') = torusElt hV K s * torusElt hV K s' := by
    intro s s'
    refine Subtype.ext ?_
    rw [Subgroup.coe_mul, coe_torusElt, coe_torusElt, coe_torusElt, ← diagUnit_mul]
    congr 1
    funext a
    rw [Pi.mul_apply, TauCeti.torusCharacter_mul]
  refine Subgroup.iSup_induction _ (C := fun x => ∃ s, torusElt hV K s = x) ht
    (fun i x hx => ?_) ⟨1, ?_⟩ (fun x y ⟨s, hs⟩ ⟨s', hs'⟩ => ⟨s * s', by rw [hendo, hs, hs']⟩)
  · obtain ⟨u, rfl⟩ := (hV.mem_torus K).1 hx
    refine ⟨Pi.mulSingle i u, hV.endo_injective K ?_⟩
    have h1 := coe_torusElt hV K (Pi.mulSingle i u)
    change ((torusElt hV K (Pi.mulSingle i u) : hV.minGroup K) :
      (Module.End K (Fin D.d →₀ K))ˣ).val = _
    rw [h1, hV.endo_hm]
    refine ext_single fun a => ?_
    rw [diagUnit_single, MinData.hDiag_single, TauCeti.torusCharacter_mulSingle]
  · refine Subtype.ext ?_
    rw [coe_torusElt, OneMemClass.coe_one]
    refine Units.ext (ext_single fun a => ?_)
    rw [diagUnit_single, TauCeti.torusCharacter_one, Units.val_one, one_smul, Units.val_one,
      Module.End.one_apply]

theorem torus_conj_mem_negUnipotent
    {t : hV.minGroup K} (htT : t ∈ ⨆ i, hV.torus K i)
    {u : hV.minGroup K} (hu : u ∈ negUnipotent (hV.minDatum hA K)) :
    t * u * t⁻¹ ∈ negUnipotent (hV.minDatum hA K) := by
  set hct := hV.minDatum_isCTGroupDatum hA K
  have hle : negUnipotent (hV.minDatum hA K) ≤
      (negUnipotent (hV.minDatum hA K)).comap (MulAut.conj t).toMonoidHom := by
    refine iSup₂_le fun γ hγ => fun x hx => ?_
    have hn := iSup_le_normalizer_rootGroup hct hγ.1 htT
    have hx' := (Subgroup.mem_normalizer_iff.1 hn x).1 hx
    exact (le_iSup₂ (f := fun γ (_ : γ ∈ {γ | γ ∈ (hV.minDatum hA K).roots ∧ ht γ < 0}) =>
      (hV.minDatum hA K).rootGroup γ) γ hγ) hx'
  exact hle hu

theorem conj_mem_negUnipotent
    {w : (coxeterMatrix hA).Group}
    (hw : ∀ γ, IsRoot τ γ → 0 < ht γ → ht (weylAction hA w⁻¹ γ) < 0)
    {u : hV.minGroup K} (hu : u ∈ posUnipotent (hV.minDatum hA K)) :
    (nrep (hV.minDatum_isCTGroupDatum hA K) w)⁻¹ * u * nrep (hV.minDatum_isCTGroupDatum hA K) w ∈
      negUnipotent (hV.minDatum hA K) := by
  set hct := hV.minDatum_isCTGroupDatum hA K
  have hle : posUnipotent (hV.minDatum hA K) ≤
      (negUnipotent (hV.minDatum hA K)).comap (MulAut.conj (nrep hct w)⁻¹).toMonoidHom := by
    refine iSup₂_le fun γ hγ => fun x hx => ?_
    have h1 := nrep_inv_conj_mem hct w hγ.1 hx
    have hγ' := (hV.mem_minDatum_roots hA K).1 hγ.1
    have hmem : weylAction hA w⁻¹ γ ∈ {γ | γ ∈ (hV.minDatum hA K).roots ∧ ht γ < 0} :=
      ⟨weylAction_mem_roots hA w⁻¹ hγ.1, hw γ hγ' hγ.2⟩
    have h2 := (le_iSup₂ (f := fun γ (_ : γ ∈ {γ | γ ∈ (hV.minDatum hA K).roots ∧ ht γ < 0}) =>
      (hV.minDatum hA K).rootGroup γ) _ hmem) h1
    change (nrep hct w)⁻¹ * x * (nrep hct w)⁻¹⁻¹ ∈ negUnipotent (hV.minDatum hA K)
    rw [inv_inv]
    exact h2
  exact hle hu

theorem list_prod_xm_coe
    (γ : Fin (nPos τ) → Fin τ.rank → ℤ) (c : Fin (nPos τ) → K) :
    ((((posList τ).map fun j => hV.xm K (γ j) (c j)).prod : hV.minGroup K) :
      (Module.End K (Fin D.d →₀ K))ˣ) =
        ((posList τ).map fun j => rootUnit hV K (γ j) (c j)).prod := by
  rw [SubmonoidClass.coe_list_prod, List.map_map]
  rfl

theorem exists_list_prod_xm_eq
    (φ : (Fin τ.rank → ℤ) →+ ℤ) (γ : Fin (nPos τ) → Fin τ.rank → ℤ)
    (hγ : ∀ j, IsRoot τ (γ j) ∧ 0 < φ (γ j)) (hinj : Function.Injective γ)
    (hclosed : ∀ j j', IsRoot τ (γ j + γ j') → ∃ k, γ k = γ j + γ j')
    (hsort : (posList τ).Pairwise fun j j' => φ (γ j) ≤ φ (γ j'))
    {g : hV.minGroup K} (hg : g ∈ ⨆ v ∈ (posList τ).map γ, hV.rootGroup K v) :
    ∃ c : Fin (nPos τ) → K, ((posList τ).map fun j => hV.xm K (γ j) (c j)).prod = g := by
  have hsort' : ((posList τ).map γ).Pairwise fun a b => φ a ≤ φ b := List.pairwise_map.2 hsort
  obtain ⟨f, hf, rfl⟩ := exists_prod_eq_of_commutator_mem (hV.rootGroup K) (fun v => φ v)
    ((posList_nodup τ).map hinj) hsort' (fun a ha b hb hab x hx y hy => by
      obtain ⟨j, -, rfl⟩ := List.mem_map.1 ha
      obtain ⟨j', -, rfl⟩ := List.mem_map.1 hb
      obtain ⟨c, rfl⟩ := (hV.mem_rootGroup K).1 hx
      obtain ⟨c', rfl⟩ := (hV.mem_rootGroup K).1 hy
      have hne : γ j + γ j' ≠ 0 := fun h => by
        have := congrArg φ h
        rw [map_add, map_zero] at this
        have := (hγ j).2
        have := (hγ j').2
        omega
      obtain ⟨hr, hnr⟩ := hV.commutator_xm K (hγ j).1 (hγ j').1 hne
      by_cases hroot : IsRoot τ (γ j + γ j')
      · obtain ⟨σ, -, hσ⟩ := hr hroot
        rw [hσ]
        obtain ⟨k, hk⟩ := hclosed j j' hroot
        refine (le_iSup₂ (f := fun v (_ : v ∈ (posList τ).map γ) =>
          ⨆ (_ : min (φ (γ j)) (φ (γ j')) < φ v), hV.rootGroup K v) (γ k)
          (List.mem_map_of_mem (mem_posList τ k))) ?_
        refine (le_iSup (fun (_ : min (φ (γ j)) (φ (γ j')) < φ (γ k)) =>
          hV.rootGroup K (γ k)) ?_) ?_
        · rw [hk, map_add]
          have := (hγ j).2
          have := (hγ j').2
          omega
        · rw [hk]
          exact hV.xm_mem_rootGroup K _ _
      · rw [hnr hroot]
        exact one_mem _) g hg
  choose c hc using fun j => (hV.mem_rootGroup K).1 (hf (γ j)
    (List.mem_map_of_mem (mem_posList τ j)))
  refine ⟨c, ?_⟩
  rw [List.map_map]
  exact congrArg List.prod (List.map_congr_left fun j _ => hc j)

end CFSG.TauCetiBridge.Minuscule
