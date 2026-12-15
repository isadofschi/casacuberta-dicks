/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeCoreUniqueness/SectionTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open
open CFSG.Open

namespace CFSG.RankThreeCoreUniqueness.Helpers

theorem kProper_simple_surjective_image_order
    {G : Type*} [Group G] (hK : IsKProperByOrder G)
    (overgroup : Subgroup G) (hproper : overgroup ≠ ⊤)
    {Target : Type*} [Group Target] [IsSimpleGroup Target]
    (homomorphism : overgroup →* Target) (hsurjective : Function.Surjective homomorphism)
    (hnonab : ∃ first second : Target, first * second ≠ second * first) :
    Nat.card Target ∈ knownSimpleOrders :=
  CFSG.KCore.KProperNonab.catalogue_of_surjective_transfer knownSimpleOrders_isoTransfer hK
    overgroup hproper hnonab homomorphism hsurjective

theorem kProper_proper_subgroup_image_simple_subgroup_image_order
    {G : Type*} [Group G] (hK : IsKProperByOrder G)
    (overgroup : Subgroup G) (hproper : overgroup ≠ ⊤)
    {Image : Type*} [Group Image]
    (homomorphism : overgroup →* Image) (hsurjective : Function.Surjective homomorphism)
    (sectionGroup : Subgroup Image)
    {Target : Type*} [Group Target] [IsSimpleGroup Target]
    (sectionMap : sectionGroup →* Target) (hsectionSurjective : Function.Surjective sectionMap)
    (hnonab : ∃ first second : Target, first * second ≠ second * first) :
    Nat.card Target ∈ knownSimpleOrders :=
  ((CFSG.KCore.KProperNonab.kGroupNonab knownSimpleOrders_isoInvariant hK overgroup hproper
    ).of_surjective_transfer knownSimpleOrders_isoTransfer homomorphism hsurjective
    ).catalogue_of_surjective_transfer knownSimpleOrders_isoTransfer sectionGroup hnonab sectionMap
    hsectionSurjective

theorem kProper_proper_subgroup_surjective_image_isKProper
    {G : Type*} [Group G] (hK : IsKProperByOrder G)
    (overgroup : Subgroup G) (hproper : overgroup ≠ ⊤)
    {Image : Type*} [Group Image]
    (homomorphism : overgroup →* Image) (hsurjective : Function.Surjective homomorphism) :
    IsKProperByOrder Image :=
  ((CFSG.KCore.KProperNonab.kGroupNonab knownSimpleOrders_isoInvariant hK overgroup hproper
    ).of_surjective_transfer knownSimpleOrders_isoTransfer homomorphism hsurjective).kProperNonab

theorem kProper_proper_subgroup_isKProper
    {G : Type*} [Group G] (hK : IsKProperByOrder G)
    (overgroup : Subgroup G) (hproper : overgroup ≠ ⊤) : IsKProperByOrder overgroup :=
  kProper_proper_subgroup_surjective_image_isKProper hK overgroup hproper
    (MonoidHom.id overgroup) Function.surjective_id

theorem kProper_proper_subgroup_quotient_isKProper
    {G : Type*} [Group G] (hK : IsKProperByOrder G)
    (overgroup : Subgroup G) (hproper : overgroup ≠ ⊤)
    (normalGroup : Subgroup overgroup) [normalGroup.Normal] :
    IsKProperByOrder (overgroup ⧸ normalGroup) :=
  kProper_proper_subgroup_surjective_image_isKProper hK overgroup hproper
    (QuotientGroup.mk' normalGroup) (QuotientGroup.mk'_surjective _)

end CFSG.RankThreeCoreUniqueness.Helpers
