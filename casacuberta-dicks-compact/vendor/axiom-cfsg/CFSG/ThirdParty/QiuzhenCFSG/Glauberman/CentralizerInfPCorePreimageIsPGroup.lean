/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/Glauberman/CentralizerInfPCorePreimageIsPGroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.CentralizerInfQuotientCentralizerIsPGroup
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
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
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
public import Mathlib.GroupTheory.Subgroup.Centralizer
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
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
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

/-!
# The p-core preimage centralizing a normal p-subgroup

This packages the p-group extension at the end of paper step 4 of
Glauberman Lemma 6.3.  With `D = C_Q(H/K)` and `N/D = O_p(Q/D)`, the group
`C_N(K)` is a `p`-group once `H` and `C_Q(H)` are `p`-groups.
-/

namespace CFSG.Glauberman

universe u

public theorem centralizer_inf_pCorePreimage_isPGroup
    {p : ℕ} [Fact p.Prime]
    {Q : Type u} [Group Q] [Finite Q]
    (H : Subgroup Q) [H.Normal] (hHp : IsPGroup p H)
    (hCp : IsPGroup p (Subgroup.centralizer (H : Set Q)))
    (K : Subgroup Q) [K.Normal] (hKH : K ≤ H) :
    let qK : Q →* Q ⧸ K := QuotientGroup.mk' K
    let Hbar : Subgroup (Q ⧸ K) := H.map qK
    let D : Subgroup Q :=
      (Subgroup.centralizer (Hbar : Set (Q ⧸ K))).comap qK
    let qD : Q →* Q ⧸ D := QuotientGroup.mk' D
    let N : Subgroup Q := (pCore p (Q ⧸ D)).comap qD
    IsPGroup p (↑(Subgroup.centralizer (K : Set Q) ⊓ N)) := by
  classical
  let qK : Q →* Q ⧸ K := QuotientGroup.mk' K
  let Hbar : Subgroup (Q ⧸ K) := H.map qK
  let D : Subgroup Q :=
    (Subgroup.centralizer (Hbar : Set (Q ⧸ K))).comap qK
  have hHbarNormal : Hbar.Normal :=
    Subgroup.Normal.map (inferInstance : H.Normal) qK
      (QuotientGroup.mk'_surjective K)
  let : Hbar.Normal := hHbarNormal
  have hDnormal : D.Normal :=
    Subgroup.Normal.comap (Subgroup.normal_centralizer (H := Hbar)) qK
  let : D.Normal := hDnormal
  let qD : Q →* Q ⧸ D := QuotientGroup.mk' D
  let N : Subgroup Q := (pCore p (Q ⧸ D)).comap qD
  let CK : Subgroup Q := Subgroup.centralizer (K : Set Q)
  let CN : Subgroup Q := CK ⊓ N
  let E : Subgroup Q := CK ⊓ D
  have hEp : IsPGroup p E := by
    simpa [E, CK, D, Hbar, qK] using
      (centralizer_inf_quotientCentralizer_isPGroup
        (p := p) H hHp hCp K hKH)
  let phi0 : CN →* Q ⧸ D := qD.comp CN.subtype
  let phi : CN →* pCore p (Q ⧸ D) :=
    phi0.codRestrict (pCore p (Q ⧸ D)) (by
      intro z
      exact z.2.2)
  have hker_mem_E : ∀ z : phi.ker, (z : Q) ∈ E := by
    intro z
    constructor
    · exact z.1.2.1
    · have hzphi : phi z.1 = 1 := z.2
      have hzq : qD (z : Q) = 1 := congrArg Subtype.val hzphi
      exact (QuotientGroup.eq_one_iff (z : Q)).mp hzq
  let kerToE : phi.ker →* E :=
    (CN.subtype.comp phi.ker.subtype).codRestrict E hker_mem_E
  have hkerToE_inj : Function.Injective kerToE := by
    intro a b hab
    apply Subtype.ext
    apply Subtype.ext
    exact congrArg (fun e : E => (e : Q)) hab
  have hkerp : IsPGroup p phi.ker :=
    hEp.of_injective kerToE hkerToE_inj
  have hcomap : IsPGroup p ((⊤ : Subgroup (pCore p (Q ⧸ D))).comap phi) :=
    ((pCore_isPGroup (p := p) (G := Q ⧸ D)).to_subgroup
      (⊤ : Subgroup (pCore p (Q ⧸ D)))).comap_of_ker_isPGroup phi hkerp
  have hcomapEq :
      (⊤ : Subgroup (pCore p (Q ⧸ D))).comap phi = (⊤ : Subgroup CN) := by
    ext z
    simp
  have htopCN : IsPGroup p (⊤ : Subgroup CN) := by
    rw [← hcomapEq]
    exact hcomap
  have hCNp : IsPGroup p CN :=
    htopCN.of_equiv (Subgroup.topEquiv : (⊤ : Subgroup CN) ≃* CN)
  simpa [CN, CK, N, qD, D, Hbar, qK] using hCNp

end CFSG.Glauberman
