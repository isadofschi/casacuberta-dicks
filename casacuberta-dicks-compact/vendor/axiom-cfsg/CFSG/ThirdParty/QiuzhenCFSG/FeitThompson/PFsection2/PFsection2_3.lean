/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection2/PFsection2_3.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic

namespace CFSG
end CFSG
open CFSG

/-!
# Peterfalvi, Section 2, Proposition (2.3)

This file proves Peterfalvi (2.3).  No result from BG is imported here.
-/

noncomputable section

open scoped BigOperators

attribute [local instance] Fintype.ofFinite

namespace CFSG.Section2

universe u

private theorem elementCentralizer_le_L_of_trivial_Hypothesis2 {G : Type u}
    [Group G] [Finite G] {A : Set G} {L : Subgroup G}
    (h : Hypothesis2 A L (fun _ : G => ⊥)) {a : G} (ha : a ∈ A) :
    elementCentralizer a ≤ L := by
  intro c hc
  have hprod := h.centralizer_eq_product ha
  rcases hprod.mul_surjective c hc with ⟨z, hz, k, hk, hkEq⟩
  have hz1 : z = 1 := by simpa using hz
  subst z
  have hkEq' : c = k := by simpa using hkEq
  have hkL : (k : G) ∈ L := (Subgroup.mem_inf.mp hk).1
  simpa [hkEq'] using hkL

private theorem mem_L_of_intersection_of_trivial_Hypothesis2 {G : Type u}
    [Group G] [Finite G] {A : Set G} {L : Subgroup G}
    (h : Hypothesis2 A L (fun _ : G => ⊥)) {g : G}
    (hg : (A ∩ conjugateImage A g).Nonempty) : g ∈ L := by
  rcases hg with ⟨z, hzA, hzconj⟩
  rcases hzconj with ⟨a, ha, hza⟩
  have hconj : conjugateIn a z := ⟨g, hza.symm⟩
  rcases h.G_conjugate_imp_L_conjugate ha hzA hconj with ⟨x, hxeq⟩
  have hxeq' : conjBy (x : G) a = conjBy g a := hxeq.trans hza
  have hcomm : (x : G)⁻¹ * g * a = a * ((x : G)⁻¹ * g) := by
    have := congrArg (fun t : G => (x : G)⁻¹ * t * g) hxeq'
    simpa [conjBy, mul_assoc] using this.symm
  have hxgCent : (x : G)⁻¹ * g ∈ elementCentralizer a := by
    unfold elementCentralizer
    rw [Subgroup.mem_centralizer_iff]
    intro b hb
    rw [Set.mem_singleton_iff] at hb
    subst hb
    simpa [mul_assoc] using hcomm.symm
  have hxgL : (x : G)⁻¹ * g ∈ L :=
    elementCentralizer_le_L_of_trivial_Hypothesis2 h ha hxgCent
  have hgL : g ∈ L := by
    have := L.mul_mem x.2 hxgL
    simpa [mul_assoc] using this
  exact hgL

public theorem proposition_2_3 {G : Type u} [Group G] [Finite G]
    (A : Set G) (L : Subgroup G) :
    A.Nonempty →
      (IsTISubsetWithNormalizer A L ↔ Hypothesis2 A L (fun _ : G => ⊥)) := by
  intro hAne
  constructor
  · intro hTIL
    rcases hTIL with ⟨hAne', hnontriv, hTI, hnormEq⟩
    refine ⟨?subset_punctured, ?subset_L, ?L_le_normalizer,
      ?G_conjugate_imp_L_conjugate, ?centralizer_eq_product, ?coprime_orders⟩
    · exact hnontriv
    · intro a ha
      have hinter : (A ∩ conjugateImage A a).Nonempty := by
        refine ⟨a, ha, ?_⟩
        refine ⟨a, ha, ?_⟩
        simp [conjBy]
      have hnorm : a ∈ setNormalizer A := by
        simpa [setNormalizer] using hTI a hinter
      simpa [hnormEq] using hnorm
    ·
      simp [hnormEq]
    · intro a b ha hb hconj
      rcases hconj with ⟨g, hg⟩
      have hinter : (A ∩ conjugateImage A g).Nonempty := by
        refine ⟨b, hb, ?_⟩
        exact ⟨a, ha, hg.symm⟩
      have hnorm : g ∈ setNormalizer A := by
        simpa [setNormalizer] using hTI g hinter
      have hgL : g ∈ L := by
        simpa [hnormEq] using hnorm
      exact ⟨⟨g, hgL⟩, hg⟩
    · intro a ha
      refine ⟨?_, ?_, ?_, ?_, ?_⟩
      · intro x hx
        have hx1 : x = 1 := by simpa using hx
        subst hx1
        simp [elementCentralizer]
      · simp [centralizerIn]
      · intro k hk h hh
        have hh1 : h = 1 := by simpa using hh
        subst h
        simp [conjBy]
      · simp [centralizerIn]
      · intro c hc
        have hcomm : a * c = c * a := by
          unfold elementCentralizer at hc
          rw [Subgroup.mem_centralizer_iff] at hc
          exact hc a (by simp)
        have hfix : conjBy c a = a := by
          calc
            conjBy c a = c * a * c⁻¹ := by rfl
            _ = a := by
              calc
                c * a * c⁻¹ = a * c * c⁻¹ := by rw [← hcomm]
                _ = a := by simp [mul_assoc]
        have hinter : (A ∩ conjugateImage A c).Nonempty := by
          refine ⟨a, ha, ?_⟩
          exact ⟨a, ha, hfix.symm⟩
        have hnorm : c ∈ setNormalizer A := by
          simpa [setNormalizer] using hTI c hinter
        have hcL : c ∈ L := by
          simpa [hnormEq] using hnorm
        refine ⟨1, by simp, c, ⟨hcL, hc⟩, by simp⟩
    · intro a b ha hb
      simp
  · intro hH2
    refine ⟨hAne, ?_, ?_, ?_⟩
    · exact hH2.subset_punctured
    · intro g hg
      have hgL : g ∈ L := mem_L_of_intersection_of_trivial_Hypothesis2 hH2 hg
      have hnorm : g ∈ setNormalizer A := hH2.L_le_normalizer hgL
      simpa [setNormalizer] using hnorm
    ·
      apply le_antisymm
      · intro g hg
        rcases hAne with ⟨a, ha⟩
        have hgaA : conjBy g a ∈ A := (hg a).2 ha
        have hinter : (A ∩ conjugateImage A g).Nonempty := by
          refine ⟨conjBy g a, hgaA, ?_⟩
          exact ⟨a, ha, rfl⟩
        exact mem_L_of_intersection_of_trivial_Hypothesis2 hH2 hinter
      · exact hH2.L_le_normalizer

end CFSG.Section2
