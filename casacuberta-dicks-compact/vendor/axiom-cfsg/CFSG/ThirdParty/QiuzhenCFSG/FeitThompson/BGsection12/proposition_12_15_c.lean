/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection12/proposition_12_15_c.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.proposition_12_15_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.MinCE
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
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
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
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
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

open scoped Pointwise

/-!
# proposition_12_15_c
-/

section Section12

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

omit [IsMinCE G] in
private theorem CFSG.section12_sylow_inf_comm {M N : Subgroup G} {p : Nat.Primes}
    (R : Sylow p.val (M ⊓ N : Subgroup G)) :
    ∃ R' : Sylow p.val (N ⊓ M : Subgroup G),
      section10AmbientSylowSubgroup (N ⊓ M) R' =
        section10AmbientSylowSubgroup (M ⊓ N) R := by
  classical
  have : Fact (Nat.Prime p.val) := ⟨p.property⟩
  let e : (M ⊓ N : Subgroup G) ≃* (N ⊓ M : Subgroup G) :=
    MulEquiv.subgroupCongr (by rw [inf_comm])
  let Rsub : Subgroup (N ⊓ M : Subgroup G) :=
    (R : Subgroup (M ⊓ N : Subgroup G)).map e.toMonoidHom
  have hcard_Rsub :
      Nat.card Rsub = p.val ^ Nat.factorization (Nat.card (N ⊓ M : Subgroup G)) p.val := by
    have hmap : Nat.card Rsub = Nat.card (R : Subgroup (M ⊓ N : Subgroup G)) := by
      simpa [Rsub] using
        Subgroup.card_map_of_injective (K := (R : Subgroup (M ⊓ N : Subgroup G)))
          (f := e.toMonoidHom) e.injective
    have hcard_inf :
        Nat.card (M ⊓ N : Subgroup G) = Nat.card (N ⊓ M : Subgroup G) :=
      Nat.card_congr e.toEquiv
    rw [hmap, Sylow.card_eq_multiplicity R, hcard_inf]
  let R' : Sylow p.val (N ⊓ M : Subgroup G) := Sylow.ofCard Rsub hcard_Rsub
  refine ⟨R', ?_⟩
  ext x
  constructor
  · intro hx
    change x ∈ (R' : Subgroup (N ⊓ M : Subgroup G)).map (N ⊓ M : Subgroup G).subtype at hx
    change x ∈ Rsub.map (N ⊓ M : Subgroup G).subtype at hx
    rcases Subgroup.mem_map.mp hx with ⟨y, hy, rfl⟩
    change y ∈ Rsub at hy
    rcases Subgroup.mem_map.mp hy with ⟨z, hz, hyz⟩
    exact Subgroup.mem_map.mpr ⟨z, hz, by
      calc
        (z : G) = (e z : G) := by rfl
        _ = (y : G) := congrArg Subtype.val hyz⟩
  · intro hx
    rcases Subgroup.mem_map.mp hx with ⟨z, hz, rfl⟩
    change ((z : (M ⊓ N : Subgroup G)) : G) ∈
      (R' : Subgroup (N ⊓ M : Subgroup G)).map (N ⊓ M : Subgroup G).subtype
    change ((z : (M ⊓ N : Subgroup G)) : G) ∈
      Rsub.map (N ⊓ M : Subgroup G).subtype
    refine Subgroup.mem_map.mpr ?_
    refine ⟨e z, ?_, ?_⟩
    · exact Subgroup.mem_map_of_mem e.toMonoidHom hz
    · rfl

omit [IsMinCE G] in
private theorem CFSG.section12_exists_sylow_left_eq_inf_sylow_comm
    {M N : Subgroup G} {p : Nat.Primes}
    (S : Sylow p.val (M ⊓ N : Subgroup G))
    (hnorm : Subgroup.normalizer
        (section10AmbientSylowSubgroup (M ⊓ N) S : Set G) ≤ M) :
    ∃ P : Sylow p.val N,
      section10AmbientSylowSubgroup N P =
        section10AmbientSylowSubgroup (M ⊓ N) S := by
  classical
  have : Fact (Nat.Prime p.val) := ⟨p.property⟩
  rcases section12_sylow_inf_comm (M := M) (N := N) (p := p) S with ⟨S', hS'⟩
  have hnorm10' :
      Subgroup.normalizer
          (section10AmbientSylowSubgroup (N ⊓ M) S' : Set G) ≤ M := by
    rw [hS']
    exact hnorm
  have hnorm' :
      Subgroup.normalizer
          (section8SubgroupInAmbient (S' : Subgroup (N ⊓ M : Subgroup G)) : Set G) ≤ M := by
    simpa [section10AmbientSylowSubgroup, section8SubgroupInAmbient] using hnorm10'
  rcases section8_exists_sylow_left_eq_inf_sylow_of_normalizer_le
      (G := G) (p := p.val) (M := M) (N := N) S' hnorm' with ⟨P, hP⟩
  refine ⟨P, ?_⟩
  calc
    section10AmbientSylowSubgroup N P = section10AmbientSylowSubgroup (N ⊓ M) S' := by
      simpa [section10AmbientSylowSubgroup, section8SubgroupInAmbient] using hP
    _ = section10AmbientSylowSubgroup (M ⊓ N) S := hS'

/-- Proposition 12.15(c). -/
public theorem CFSG.proposition_12_15_c
    {M Mstar X : Subgroup G} {q : Nat.Primes}
    {S : Sylow q.val (M ⊓ Mstar : Subgroup G)}
    (hM : M ∈ section9MaximalSubgroups G)
    (hq : q ∈ section10SigmaPrimes M)
    (hX : X ≤ M) (hXne : X ≠ ⊥) (hXq : IsPGroup q.val X)
    (hMstar : Mstar ∈ section9MaximalSubgroupsContaining (Subgroup.normalizer (X : Set G)))
    (hMstar_ne : Mstar ≠ M)
    (hXS : X ≤ section10AmbientSylowSubgroup (M ⊓ Mstar) S) :
    section12SylowSubgroupIn q (section10AmbientSylowSubgroup (M ⊓ Mstar) S) Mstar := by
  classical
  have hnorm :
      Subgroup.normalizer
          ((section10AmbientSylowSubgroup (M ⊓ Mstar) S : Subgroup G) : Set G) ≤ M :=
    proposition_12_15_b (G := G) (M := M) (Mstar := Mstar) (X := X) (q := q)
      (S := S) hM hq hX hXne hXq hMstar hMstar_ne hXS
  exact section12_exists_sylow_left_eq_inf_sylow_comm
    (M := M) (N := Mstar) (p := q) S hnorm

end Section12
