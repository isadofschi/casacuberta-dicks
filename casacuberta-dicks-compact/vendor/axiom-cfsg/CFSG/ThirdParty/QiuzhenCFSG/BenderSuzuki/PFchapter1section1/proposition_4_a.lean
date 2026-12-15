/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFchapter1section1/proposition_4_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

namespace CFSG.BenderSuzuki
namespace PFchapter1section1

open PFAppendixIII

/-!
# Peterfalvi, Part II, Chapter I, Section 1, Proposition 4(a)
-/


/-- Peterfalvi use of `H = QD`: every element of `H` has explicit `Q`-then-`D`
coordinates. -/
private theorem proposition_4_a_mem_H_decompose_QD
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) {h : G} (hh : h ∈ H) :
    ∃ q : Q, ∃ d : D, (q : G) * (d : G) = h := by
  let QH : Subgroup H := Q.subgroupOf H
  let DH : Subgroup H := D.subgroupOf H
  have : QH.Normal := by
    simpa [QH] using hA1.Q_normal_in_H
  have hsupH : QH ⊔ DH = ⊤ := by
    rw [← Subgroup.subgroupOf_sup (A := Q) (A' := D) (B := H)
        hA1.Q_le_H hA1.D_le_H]
    rw [hA1.Q_sup_D, Subgroup.subgroupOf_self]
  have hh_sup : (⟨h, hh⟩ : H) ∈ QH ⊔ DH := by
    rw [hsupH]
    trivial
  rcases (Subgroup.mem_sup_of_normal_left
      (s := QH) (t := DH) (x := (⟨h, hh⟩ : H))).1 hh_sup with
    ⟨q, hq, d, hd, hqd⟩
  refine ⟨⟨q, ?_⟩, ⟨d, ?_⟩, ?_⟩
  · simpa [QH, Subgroup.mem_subgroupOf] using hq
  · simpa [DH, Subgroup.mem_subgroupOf] using hd
  · simpa using congrArg Subtype.val hqd

private theorem proposition_4_a_rightConjugateElem_mem_rightConjugate
    {G : Type*} [Group G] {H : Subgroup G} {a t : G}
    (ha : a ∈ H) : rightConjugateElem a t ∈ rightConjugate H t := by
  rw [rightConjugate, rightConjugateElem, Subgroup.conjBy, Subgroup.mem_map]
  exact ⟨a, ha, by simp⟩

private theorem proposition_4_a_rightConjugateElem_mem_of_mem_rightConjugate
    {G : Type*} [Group G] {H : Subgroup G} {a t : G}
    (htinv : t⁻¹ = t) (ha : a ∈ rightConjugate H t) :
    rightConjugateElem a t ∈ H := by
  rw [rightConjugate, Subgroup.conjBy, Subgroup.mem_map] at ha
  rcases ha with ⟨h, hh, rfl⟩
  have hmapped :
      (MulEquiv.toMonoidHom (MulAut.conj t⁻¹)) h =
        rightConjugateElem h t := by
    simp [rightConjugateElem, htinv, mul_assoc]
  rw [hmapped]
  simpa [rightConjugateElem_rightConjugateElem (a := h) htinv] using hh

private theorem proposition_4_a_rightConjugateElem_mem_D
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) {d : G} (hd : d ∈ D) :
    rightConjugateElem d t ∈ D := by
  have htinv : t⁻¹ = t :=
    hA1.involution_t.inv_eq_self
  rw [hA1.D_eq] at hd ⊢
  exact
    ⟨proposition_4_a_rightConjugateElem_mem_of_mem_rightConjugate
        (H := H) htinv hd.2,
      proposition_4_a_rightConjugateElem_mem_rightConjugate (H := H) hd.1⟩

/-- Peterfalvi use of normality of `Q` in `H`: the `H = QD` coordinates may be
reordered as `H = DQ`. -/
private theorem proposition_4_a_mem_H_decompose_DQ
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) {h : G} (hh : h ∈ H) :
    ∃ d : D, ∃ q : Q, (d : G) * (q : G) = h := by
  rcases proposition_4_a_mem_H_decompose_QD H D Q t hA1 hh with ⟨q, d, hqd⟩
  let qH : H := ⟨q, hA1.Q_le_H q.property⟩
  let dH : H := ⟨d, hA1.D_le_H d.property⟩
  have hqH : qH ∈ Q.subgroupOf H := by
    simp [qH, Subgroup.mem_subgroupOf]
  have hq_conj_H :=
    hA1.Q_normal_in_H.conj_mem qH hqH dH⁻¹
  have hq_conj : (d : G)⁻¹ * (q : G) * (d : G) ∈ Q := by
    simp [qH, dH, Subgroup.mem_subgroupOf] at hq_conj_H ⊢
    exact hq_conj_H
  refine ⟨d, ⟨(d : G)⁻¹ * (q : G) * (d : G), hq_conj⟩, ?_⟩
  calc
    (d : G) * ((d : G)⁻¹ * (q : G) * (d : G)) = (q : G) * (d : G) := by
      group
    _ = h := hqd

/--
Peterfalvi: Proposition 4(a), first sentence of the proof:
`G - H = HtH = HtQ`, using double transitivity, `t` normalizing `D`, and
`H = QD`.
-/
private theorem proposition_4_a_exists
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) :
    ∀ g : G, g ∉ H →
      ∃ p : H × Q, g = (p.1 : G) * t * (p.2 : G) := by
  intro g hg
  rcases hA1.point_stabilizer with ⟨point, hpoint⟩
  have ht_ne : t • point ≠ point := by
    intro htfix
    exact hA1.t_not_mem_H (by simpa [hpoint, MulAction.mem_stabilizer_iff] using htfix)
  have hg_ne : ∀ g : G, g ∉ H → g • point ≠ point := by
    intro g hg hgfix
    exact hg (by simpa [hpoint, MulAction.mem_stabilizer_iff] using hgfix)
  obtain ⟨x, hxt_point, hx_point⟩ :=
    (MulAction.is_two_pretransitive_iff (G := G) (α := Ω)).1
      hA1.two_transitive ht_ne (hg_ne g hg)
  have hx_mem_H : x ∈ H := by
    rw [hpoint]
    exact (MulAction.mem_stabilizer_iff (G := G) (a := point) (g := x)).2 hx_point
  have hgt_mem_H : g⁻¹ * x * t ∈ H := by
    rw [hpoint]
    rw [MulAction.mem_stabilizer_iff]
    simpa [mul_smul] using congrArg (fun z : Ω => g⁻¹ • z) hxt_point
  obtain ⟨d, q, hdq⟩ :=
    proposition_4_a_mem_H_decompose_DQ H D Q t hA1 (H.inv_mem hgt_mem_H)
  have htinv : t⁻¹ = t :=
    hA1.involution_t.inv_eq_self
  have ht2 : t * t = 1 := by
    simpa [pow_two] using hA1.involution_t.sq_eq_one
  have htd_mem_D : rightConjugateElem (d : G) t ∈ D :=
    proposition_4_a_rightConjugateElem_mem_D H D Q t hA1 d.property
  let left : H := ⟨x * rightConjugateElem (d : G) t,
    H.mul_mem hx_mem_H (hA1.D_le_H htd_mem_D)⟩
  refine ⟨(left, q), ?_⟩
  calc
    g = x * t * (g⁻¹ * x * t)⁻¹ := by
      group
    _ = x * t * ((d : G) * (q : G)) := by
      rw [hdq]
    _ = x * t * (d : G) * (q : G) := by
      group
    _ = (left : G) * t * (q : G) := by
      simp [left, rightConjugateElem, htinv, ht2, mul_assoc]

/--
Peterfalvi: Proposition 4(a), uniqueness paragraph: if
`x₁ t y₁ = x₂ t y₂`, then `H^(t y₁) = H^(t y₂)`, and the regular action of
`Q` on `Ω - {H}` gives `y₁ = y₂`, hence `x₁ = x₂`.
-/
private theorem proposition_4_a_unique
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) :
    ∀ p₁ p₂ : H × Q,
      (p₁.1 : G) * t * (p₁.2 : G) = (p₂.1 : G) * t * (p₂.2 : G) →
        p₁ = p₂ := by
  intro p₁ p₂ heq
  have htinv : t⁻¹ = t :=
    hA1.involution_t.inv_eq_self
  let qdiff : G := (p₂.2 : G) * (p₁.2 : G)⁻¹
  have hqdiff_Q : qdiff ∈ Q := by
    exact Q.mul_mem p₂.2.property (Q.inv_mem p₁.2.property)
  have hleft_H : (p₂.1 : G)⁻¹ * (p₁.1 : G) ∈ H := by
    exact H.mul_mem (H.inv_mem p₂.1.property) p₁.1.property
  have hcalc :
      (p₂.1 : G)⁻¹ * (p₁.1 : G) = t * qdiff * t⁻¹ := by
    calc
      (p₂.1 : G)⁻¹ * (p₁.1 : G) =
          (p₂.1 : G)⁻¹ * ((p₁.1 : G) * t * (p₁.2 : G)) *
            (p₁.2 : G)⁻¹ * t⁻¹ := by
            group
      _ = (p₂.1 : G)⁻¹ * ((p₂.1 : G) * t * (p₂.2 : G)) *
            (p₁.2 : G)⁻¹ * t⁻¹ := by
            rw [heq]
      _ = t * qdiff * t⁻¹ := by
            simp [qdiff, mul_assoc]
  have hconjD : rightConjugateElem qdiff t ∈ D := by
    rw [hA1.D_eq]
    refine ⟨?_, ?_⟩
    · have hright_eq :
          rightConjugateElem qdiff t = (p₂.1 : G)⁻¹ * (p₁.1 : G) := by
        simpa [rightConjugateElem, htinv, mul_assoc] using hcalc.symm
      simpa [hright_eq] using hleft_H
    · exact
        proposition_4_a_rightConjugateElem_mem_rightConjugate
          (H := H) (hA1.Q_le_H hqdiff_Q)
  have hqdiff_D : qdiff ∈ D := by
    have hback := proposition_4_a_rightConjugateElem_mem_D H D Q t hA1 hconjD
    simpa [qdiff, rightConjugateElem_rightConjugateElem
      (a := qdiff) htinv] using hback
  have hqdiff_one : qdiff = 1 := by
    have hmem : qdiff ∈ Q ⊓ D := ⟨hqdiff_Q, hqdiff_D⟩
    have := hA1.Q_disjoint_D.le_bot hmem
    simpa using this
  have hq₂_eq_q₁ : (p₂.2 : G) = (p₁.2 : G) := by
    exact mul_inv_eq_one.mp hqdiff_one
  have hq_eq : p₁.2 = p₂.2 := by
    exact Subtype.ext hq₂_eq_q₁.symm
  have hh_eq : p₁.1 = p₂.1 := by
    have htq_eq :
        (p₁.1 : G) * t * (p₁.2 : G) =
          (p₂.1 : G) * t * (p₁.2 : G) := by
      simpa [hq₂_eq_q₁] using heq
    have ht_eq : (p₁.1 : G) * t = (p₂.1 : G) * t :=
      mul_right_cancel htq_eq
    exact Subtype.ext (mul_right_cancel ht_eq)
  exact Prod.ext hh_eq hq_eq

public theorem proposition_4_a
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) :
    ∀ g : G, g ∉ H →
      ∃! p : H × Q, g = (p.1 : G) * t * (p.2 : G) := by
  intro g hg
  rcases proposition_4_a_exists H D Q t hA1 g hg with ⟨p, hp⟩
  refine ⟨p, hp, ?_⟩
  intro q hq
  exact proposition_4_a_unique H D Q t hA1 q p (hq.symm.trans hp)

end PFchapter1section1
end CFSG.BenderSuzuki
