/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/InvariantCentralizerImages.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.CentralQuotient
public import CFSG.LocalAnalysis.RankThreeEvenClassification.CoprimeCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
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
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.RankThreeEvenClassification.Helpers

universe u v

theorem exists_centralizer_preimage_in_normalized_prime_complement_subgroup
    {G : Type u} {H : Type v} [Group G] [Group H] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (homomorphism : G →* H)
    (actor subgroup : Subgroup G) (hpgroup : IsPGroup prime actor)
    (hcomplement : ¬prime ∣ Nat.card subgroup)
    (hnormalized : actor ≤ Subgroup.normalizer (subgroup : Set G))
    (target : H) (htarget : target ∈ subgroup.map homomorphism ⊓
      Subgroup.centralizer (actor.map homomorphism : Set H)) :
    ∃ preimage ∈ subgroup ⊓ Subgroup.centralizer (actor : Set G), homomorphism preimage = target := by
  have : Fact prime.Prime := ⟨hprime⟩
  obtain ⟨representative, hrepresentative, hrepresentativeEq⟩ := htarget.1
  let restriction := homomorphism.comp subgroup.subtype
  let internalRepresentative : subgroup := ⟨representative, hrepresentative⟩
  let fiber := {preimage : subgroup // homomorphism preimage = target}
  let action : MulAction actor fiber :=
    { smul := fun member preimage => ⟨⟨member * preimage.1 * (member : G)⁻¹,
        Subgroup.le_normalizer_iff.mp hnormalized member member.property preimage.1 preimage.1.property⟩, by
        change homomorphism ((member : G) * preimage.1 * (member : G)⁻¹) = target
        rw [map_mul, map_mul, map_inv, preimage.property]
        rw [Subgroup.mem_centralizer_iff.mp htarget.2 (homomorphism member)
          (Subgroup.mem_map_of_mem homomorphism member.property), mul_inv_cancel_right]⟩
      one_smul := fun preimage => Subtype.ext (Subtype.ext (by
        change (1 : G) * (preimage.1 : G) * (1 : G)⁻¹ = preimage.1
        simp))
      mul_smul := fun first second preimage => Subtype.ext (Subtype.ext (by
        change ((first : G) * second) * (preimage.1 : G) * ((first : G) * second)⁻¹ =
          first * ((second : G) * preimage.1 * (second : G)⁻¹) * (first : G)⁻¹
        simp [mul_assoc])) }
  let : MulAction actor fiber := action
  have hcard : Nat.card fiber = Nat.card restriction.ker := by
    have hequivalence := kernelEquivFiber restriction internalRepresentative
    change Nat.card {preimage : subgroup // restriction preimage = target} = _
    have hrepresentativeImage : restriction internalRepresentative = target := hrepresentativeEq
    simpa only [hrepresentativeImage] using (Nat.card_congr hequivalence).symm
  have hkernelComplement : ¬prime ∣ Nat.card restriction.ker :=
    fun hdiv => hcomplement (hdiv.trans (Subgroup.card_subgroup_dvd_card restriction.ker))
  obtain ⟨preimage, hfixed⟩ := hpgroup.nonempty_fixed_point_of_prime_not_dvd_card fiber
    (hcard.symm ▸ hkernelComplement)
  refine ⟨preimage.1, ⟨preimage.1.property, ?_⟩, preimage.property⟩
  apply Subgroup.mem_centralizer_iff.mpr
  intro member hmember
  have heq := congrArg (fun value : fiber => ((value.1 : subgroup) : G))
    (MulAction.mem_fixedPoints.mp hfixed ⟨member, hmember⟩)
  change member * (preimage.1 : G) * member⁻¹ = preimage.1 at heq
  have hmul := congrArg (fun value : G => value * member) heq
  simpa only [mul_assoc, inv_mul_cancel, mul_one] using hmul

theorem normalized_prime_complement_centralizer_map_eq
    {G : Type u} {H : Type v} [Group G] [Group H] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (homomorphism : G →* H)
    (actor subgroup : Subgroup G) (hpgroup : IsPGroup prime actor)
    (hcomplement : ¬prime ∣ Nat.card subgroup)
    (hnormalized : actor ≤ Subgroup.normalizer (subgroup : Set G)) :
    (subgroup ⊓ Subgroup.centralizer (actor : Set G)).map homomorphism =
      subgroup.map homomorphism ⊓ Subgroup.centralizer (actor.map homomorphism : Set H) := by
  apply le_antisymm
  · exact le_inf (Subgroup.map_mono inf_le_left)
      ((Subgroup.map_mono inf_le_right).trans
        (Subgroup.map_le_iff_le_comap.mpr (centralizer_le_comap_centralizer_map homomorphism actor)))
  · intro target htarget
    obtain ⟨preimage, hpreimage, heq⟩ :=
      exists_centralizer_preimage_in_normalized_prime_complement_subgroup prime hprime homomorphism
        actor subgroup hpgroup hcomplement hnormalized target htarget
    exact ⟨preimage, hpreimage, heq⟩

theorem normalized_prime_complement_singleton_centralizer_map_eq
    {G : Type u} {H : Type v} [Group G] [Group H] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (homomorphism : G →* H)
    (actor subgroup : Subgroup G) (hpgroup : IsPGroup prime actor)
    (hcomplement : ¬prime ∣ Nat.card subgroup)
    (hnormalized : actor ≤ Subgroup.normalizer (subgroup : Set G))
    (member : G) (hmember : member ∈ actor) :
    (subgroup ⊓ Subgroup.centralizer ({member} : Set G)).map homomorphism =
      subgroup.map homomorphism ⊓ Subgroup.centralizer ({homomorphism member} : Set H) := by
  have hmap := normalized_prime_complement_centralizer_map_eq prime hprime homomorphism
    (Subgroup.zpowers member) subgroup (hpgroup.to_le (Subgroup.zpowers_le_of_mem hmember))
      hcomplement ((Subgroup.zpowers_le_of_mem hmember).trans hnormalized)
  rw [MonoidHom.map_zpowers] at hmap
  simpa only [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure] using hmap

end CFSG.RankThreeEvenClassification.Helpers
