/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/CurtisTits/Conclusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Amalgam
public import CFSG.LieType.CurtisTits.AmalgamPresentation
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.RootSystem.Cartan
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Extras
public import CFSG.LieType.Steinberg.Presentation
public import CFSG.LieType.Universal.RootData
public import CFSG.Models
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedAPI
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic

public section

namespace CFSG.LieType.CurtisTits

open CFSG.LieType.Universal CFSG.LieType.RootSystem CFSG.Assembly.LowTwoRank CFSG.Blueprint

universe w

theorem statedClassicalModel_of_mulEquiv {G G' : Type} [Group G] [Group G'] (e : G ≃* G')
    {t : StatedLieTag} {n p f : ℕ} (h : StatedClassicalModel G t n p f) :
    StatedClassicalModel G' t n p f :=
  CFSG.Open.StatedAPI.statedClassicalModel_of_mulEquiv e h

theorem lieModel_of_mulEquiv {G G' : Type} [Group G] [Group G'] (e : G ≃* G')
    {t : StatedLieTag} {n p f : ℕ} (h : LieModel G t n p f) : LieModel G' t n p f :=
  CFSG.Blueprint.LieModel.of_mulEquiv e h

noncomputable def centerQuotientEquivOfSurjective {K G : Type*} [Group K] [Group G]
    (ψ : K →* G) (hsurj : Function.Surjective ψ) (hker : ψ.ker ≤ Subgroup.center K)
    (hZ : Subgroup.center G = (Subgroup.center K).map ψ) :
    K ⧸ Subgroup.center K ≃* G ⧸ Subgroup.center G := by
  have hcomp : Function.Surjective ((QuotientGroup.mk' (Subgroup.center G)).comp ψ) :=
    (QuotientGroup.mk'_surjective _).comp hsurj
  have hkerc : ((QuotientGroup.mk' (Subgroup.center G)).comp ψ).ker = Subgroup.center K := by
    rw [← MonoidHom.comap_ker, QuotientGroup.ker_mk', hZ,
      Subgroup.comap_map_eq_self (by simpa using hker)]
  exact (QuotientGroup.quotientMulEquivOfEq hkerc.symm).trans
    (QuotientGroup.quotientKerEquivOfSurjective _ hcomp)

@[expose] def CurtisTitsConclusion {K : Type} [Group K] (D : UniversalRootDatum K)
    (t : StatedLieTag) (n p f : ℕ) : Prop :=
  ((⨆ J, D.leviAmalgam J = ⊤) ∧ IsQuasisimple K ∧
    LieModel (K ⧸ Subgroup.center K) t n p f) ∧
  (IsUniversalCompletion.{0, 0, w} D.leviAmalgam ∧ IsPresentedByAmalgam D.leviAmalgam) ∧
  (∀ (G : Type) [Group G] (φ : ∀ J, D.leviAmalgam J →* G), IsCompatible D.leviAmalgam φ →
    (⨆ J, (φ J).range = ⊤) → (∃ J, ∃ x, φ J x ≠ 1) →
    ∃ ψ : K →* G, (∀ J (x : D.leviAmalgam J), ψ x = φ J x) ∧ Function.Surjective ψ ∧
      ψ.ker ≤ Subgroup.center K ∧ IsQuasisimple G ∧
      Subgroup.center G = (Subgroup.center K).map ψ ∧ Nonempty (K ⧸ ψ.ker ≃* G) ∧
      LieModel (G ⧸ Subgroup.center G) t n p f) ∧
  (∀ (G : Type) [Group G] (M : {J : Finset (Fin D.rank) // J.card ≤ 2} → Subgroup G),
    (⨆ J, M J = ⊤) → ∀ ψ : ∀ J, D.leviAmalgam J ≃* M J,
    (∀ I J, I ≤ J → ∀ (x : D.leviAmalgam I) (y : D.leviAmalgam J), (x : K) = y →
      (ψ I x : G) = ψ J y) →
    ∃ θ : K →* G, (∀ J (x : D.leviAmalgam J), θ x = ψ J x) ∧ Function.Surjective θ ∧
      θ.ker ≤ Subgroup.center K)

theorem exists_leviAmalgam_ne_bot {K : Type*} [Group K] {D : UniversalRootDatum K}
    {n : Fin D.rank → K} {H : Fin D.rank → Subgroup K} (hext : Steinberg.SteinbergExtras D n H)
    (hrank : 0 < D.rank) : ∃ J, D.leviAmalgam J ≠ ⊥ := by
  refine ⟨⟨{⟨0, hrank⟩}, by simp⟩, fun hbot => ?_⟩
  have hle : D.rootGroup (Pi.single ⟨0, hrank⟩ 1) ≤ levi D.rootGroup {⟨0, hrank⟩} :=
    le_trans le_sup_left (rankOne_le_levi D.rootGroup (Finset.mem_singleton_self _))
  have hbot' : levi D.rootGroup {⟨0, hrank⟩} = ⊥ := hbot
  have hroot : (Pi.single ⟨0, hrank⟩ 1 : Fin D.rank → ℤ) ∈ D.roots :=
    (isCTRootSystem D.isFiniteType D.divisible).single_mem _
  rw [hbot', le_bot_iff] at hle
  exact hext.ne_bot _ hroot hle

theorem curtisTitsConclusion_of {K : Type} [Group K] {D : UniversalRootDatum K}
    {nw : Fin D.rank → K} {H : Fin D.rank → Subgroup K}
    (hct : IsCTGroupDatum (coxeterMatrix D.isFiniteType).toCoxeterSystem
      (weylAction D.isFiniteType) D.roots D.rootGroup nw H)
    (hext : Steinberg.SteinbergExtras D nw H) (hrank : 0 < D.rank) (hK : IsQuasisimple K)
    {t : StatedLieTag} {n p f : ℕ} (hmodel : LieModel (K ⧸ Subgroup.center K) t n p f) :
    CurtisTitsConclusion.{w} D t n p f := by
  have hgen : ⨆ J, D.leviAmalgam J = ⊤ :=
    iSup_leviAmalgam_eq_top (isCTRootSystem D.isFiniteType D.divisible) hct
  have hU1 : IsUniversalCompletion.{0, 0, 0} D.leviAmalgam :=
    D.isUniversalCompletion_of_steinbergPresentation hct
      (Steinberg.steinbergPresentation_of_extras hct hext)
  refine ⟨⟨hgen, hK, hmodel⟩, ⟨D.isUniversalCompletion_of_steinbergPresentation hct
    (Steinberg.steinbergPresentation_of_extras hct hext), isPresentedByAmalgam_of hgen hU1⟩,
    ?_, ?_⟩
  · intro G _ φ hφ hGgen hnt
    obtain ⟨ψ, hψ, hsurj, hker, hGq, hZ, hiso⟩ :=
      recognition_of_isUniversalCompletion hgen hK hU1 φ hφ hGgen hnt
    exact ⟨ψ, hψ, hsurj, hker, hGq, hZ, hiso,
      lieModel_of_mulEquiv (centerQuotientEquivOfSurjective ψ hsurj hker hZ) hmodel⟩
  · intro G _ M hMgen ψ hψ
    exact exists_surjective_ker_le_center_of_isUniversalCompletion hgen hK hU1
      (exists_leviAmalgam_ne_bot hext hrank) M hMgen ψ hψ

end CFSG.LieType.CurtisTits
