/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SectionRank/DerivedQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.BorelTits.DerivedQuotient
public import CFSG.LieType.BorelTits.TitsClause
public import CFSG.LieType.BorelTits.Transfer
public import CFSG.LocalAnalysis.SectionRank.PRank
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.SectionRank

open CFSG.Open CFSG.Blueprint CFSG.LieType.BorelTits

variable {G : Type*} [Group G] [Finite G] {p : ℕ}

theorem exists_isElemAbelian_card_of_le_pRank [hp : Fact p.Prime] {H : Subgroup G} {k : ℕ}
    (hk : k ≤ pRank p H) : ∃ E : Subgroup G, E ≤ H ∧ IsElemAbelian p E ∧ Nat.card E = p ^ k := by
  obtain ⟨E, hEH, hE, hcard⟩ := exists_pRank hp.out.one_lt H
  obtain ⟨F, hF⟩ := Sylow.exists_subgroup_card_pow_prime (G := E) p
    (hcard ▸ pow_dvd_pow p hk)
  have := hE.1
  have hF' : IsElemAbelian p F := ⟨⟨⟨fun a b => Subtype.ext (mul_comm' (a : E) b)⟩⟩,
    fun x _ => Subtype.ext (by rw [Subgroup.coe_pow, hE.2 x x.2, Subgroup.coe_one])⟩
  refine ⟨F.map E.subtype, (Subgroup.map_subtype_le F).trans hEH, isElemAbelian_map hF' _, ?_⟩
  rw [Subgroup.card_map_of_injective Subtype.val_injective, hF]

theorem pRank_derivedCentralQuotient_eq {M Γ : Type} [Group M] [Group Γ] [Finite Γ]
    (H : Subgroup M) [Finite (DerivedCentralQuotient H)] (e : H ≃* Γ) [hp : Fact p.Prime]
    (h : Holds Γ p) (S : Sylow p Γ) (hS : (S : Subgroup Γ) ≤ commutator Γ) :
    pRank p (⊤ : Subgroup (DerivedCentralQuotient H)) =
      pRank p (⊤ : Subgroup (commutator Γ)) := by
  have hc := (h.of_normal_of_coprime_index (coprime_index_commutator S hS)).coprime_card_center
  rw [pRank_top_eq_of_mulEquiv hp.out.one_lt (derivedCentralQuotientEquiv H e),
    pRank_quotient_eq _ fun hdvd => hp.out.one_lt.ne'
      ((Nat.coprime_self p).1 (Nat.Coprime.coprime_dvd_left hdvd hc))]

end CFSG.SectionRank
