/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/E6ToralGraphInvolution.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.ExactNormalFormE
public import CFSG.LieType.Chevalley.GraphFixedCompatibleDiagonal
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedF4Canonical
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangAdjointDiagonalLift
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.TwistMap
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedE6.Generation
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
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
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

variable {K : Type} [Field K]

theorem diagramMap_mul_rootDiagUnit
    {t : TwistTag} (b : Fin t.tag.rank → Kˣ) :
    diagramMap t K * rootDiagUnit t.tag b =
      rootDiagUnit t.tag (fun i => b (t.perm.symm i)) * diagramMap t K :=
  Units.ext (diagramMap_mul_rootDiag b)

theorem rootDiagUnit_conj_rootDiagUnit_mul_diagramMap
    {t : TwistTag} (c a : Fin t.tag.rank → Kˣ) :
    rootDiagUnit t.tag c * (rootDiagUnit t.tag a * diagramMap t K) * (rootDiagUnit t.tag c)⁻¹ =
      rootDiagUnit t.tag (fun i => c i * a i * (c (t.perm.symm i))⁻¹) * diagramMap t K := by
  rw [rootDiagUnit_inv, mul_assoc, mul_assoc, diagramMap_mul_rootDiagUnit, ← mul_assoc,
    ← mul_assoc, ← rootDiagUnit_mul, ← rootDiagUnit_mul]
  rfl

theorem weylElt_conj_rootDiagUnit
    {τ : Tag} (a : Fin τ.rank → Kˣ) (i : Fin τ.rank) :
    weylElt τ K i 1 * rootDiagUnit τ a * (weylElt τ K i 1)⁻¹ =
      rootDiagUnit τ (fun j => a j * a i ^ (-τ.cartan i j)) := by
  have h := rootDiagUnit_conj_weylElt_one a i
  have h1 : rootDiagUnit τ a * weylElt τ K i 1 =
      torusElt τ K i (a i) * weylElt τ K i 1 * rootDiagUnit τ a := by
    calc rootDiagUnit τ a * weylElt τ K i 1 =
          (rootDiagUnit τ a * weylElt τ K i 1 * (rootDiagUnit τ a)⁻¹) * rootDiagUnit τ a := by
          group
      _ = _ := by rw [h]
  have h2 : weylElt τ K i 1 * rootDiagUnit τ a * (weylElt τ K i 1)⁻¹ =
      (torusElt τ K i (a i))⁻¹ * rootDiagUnit τ a := by
    rw [eq_inv_mul_iff_mul_eq]
    calc torusElt τ K i (a i) * (weylElt τ K i 1 * rootDiagUnit τ a * (weylElt τ K i 1)⁻¹) =
          (torusElt τ K i (a i) * weylElt τ K i 1 * rootDiagUnit τ a) *
            (weylElt τ K i 1)⁻¹ := by group
      _ = rootDiagUnit τ a := by rw [← h1]; group
  rw [h2, torusElt_eq_rootDiagUnit, rootDiagUnit_inv, ← rootDiagUnit_mul]
  congr 1
  funext j
  simp only [Pi.mul_apply, Pi.inv_apply, zpow_neg]
  rw [mul_comm]

theorem diagramMap_mul_weylElt_one
    {t : TwistTag} (i : Fin t.tag.rank) :
    diagramMap t K * weylElt t.tag K i 1 = weylElt t.tag K (t.perm i) 1 * diagramMap t K := by
  have h := twistHom_weylElt_one t K (RingHom.id K) i
  rw [← conj_diagramMap_eq_twistHom] at h
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at h
  rw [← h]
  group

theorem weylElt_conj_rootDiagUnit_mul_diagramMap
    {t : TwistTag} (a : Fin t.tag.rank → Kˣ)
    {i : Fin t.tag.rank} (hi : t.perm i = i) :
    weylElt t.tag K i 1 * (rootDiagUnit t.tag a * diagramMap t K) * (weylElt t.tag K i 1)⁻¹ =
      rootDiagUnit t.tag (fun j => a j * a i ^ (-t.tag.cartan i j)) * diagramMap t K := by
  have hP : weylElt t.tag K i 1 * diagramMap t K * (weylElt t.tag K i 1)⁻¹ = diagramMap t K := by
    have := diagramMap_mul_weylElt_one (K := K) i
    rw [hi] at this
    rw [← this]
    group
  calc weylElt t.tag K i 1 * (rootDiagUnit t.tag a * diagramMap t K) * (weylElt t.tag K i 1)⁻¹ =
        (weylElt t.tag K i 1 * rootDiagUnit t.tag a * (weylElt t.tag K i 1)⁻¹) *
          (weylElt t.tag K i 1 * diagramMap t K * (weylElt t.tag K i 1)⁻¹) := by group
    _ = _ := by rw [weylElt_conj_rootDiagUnit, hP]

theorem units_eq_one_or_neg_one_of_mul_self {u : Kˣ} (h : u * u = 1) : u = 1 ∨ u = -1 := by
  have h' : (u : K) * u = 1 := by rw [← Units.val_mul, h, Units.val_one]
  rcases mul_self_eq_one_iff.1 h' with h1 | h1
  · exact Or.inl (Units.ext h1)
  · exact Or.inr (Units.ext (by rw [h1, Units.val_neg, Units.val_one]))

theorem E6_cartan_row_one :
    ∀ j : Fin 6, Tag.E6.cartan (1 : Fin 6) j = (![0, 2, 0, -1, 0, 0] : Fin 6 → ℤ) j := by
  intro j
  fin_cases j <;> decide

theorem E6_cartan_row_three :
    ∀ j : Fin 6, Tag.E6.cartan (3 : Fin 6) j = (![0, -1, -1, 2, -1, 0] : Fin 6 → ℤ) j := by
  intro j
  fin_cases j <;> decide

theorem E6_perm_symm :
    ∀ i : Fin 6, TwistTag.E6.perm.symm i = (![5, 1, 4, 3, 2, 0] : Fin 6 → Fin 6) i := by
  intro i
  fin_cases i <;> rfl

theorem E6_perm_one : TwistTag.E6.perm (1 : Fin 6) = (1 : Fin 6) := rfl

theorem E6_perm_three : TwistTag.E6.perm (3 : Fin 6) = (3 : Fin 6) := rfl

theorem E6_diagramMap_mul_rootDiagUnit
    (b : Fin 6 → Kˣ) :
    diagramMap TwistTag.E6 K * rootDiagUnit TwistTag.E6.tag b =
      rootDiagUnit TwistTag.E6.tag (fun i : Fin 6 => b (TwistTag.E6.perm.symm i)) *
        diagramMap TwistTag.E6 K :=
  diagramMap_mul_rootDiagUnit (t := TwistTag.E6) b

theorem E6_rootDiagUnit_mul (a b : Fin 6 → Kˣ) :
    rootDiagUnit TwistTag.E6.tag (a * b) =
      rootDiagUnit TwistTag.E6.tag a * rootDiagUnit TwistTag.E6.tag b :=
  rootDiagUnit_mul (τ := TwistTag.E6.tag) a b

theorem E6_rootDiagUnit_one : rootDiagUnit TwistTag.E6.tag (1 : Fin 6 → Kˣ) = 1 :=
  rootDiagUnit_one (τ := TwistTag.E6.tag)

theorem E6_rootDiagUnit_conj
    (c a : Fin 6 → Kˣ) :
    rootDiagUnit TwistTag.E6.tag c * (rootDiagUnit TwistTag.E6.tag a * diagramMap TwistTag.E6 K) *
        (rootDiagUnit TwistTag.E6.tag c)⁻¹ =
      rootDiagUnit TwistTag.E6.tag (fun i : Fin 6 => c i * a i * (c (TwistTag.E6.perm.symm i))⁻¹) *
        diagramMap TwistTag.E6 K :=
  rootDiagUnit_conj_rootDiagUnit_mul_diagramMap (t := TwistTag.E6) c a

theorem E6_weylElt_conj
    (a : Fin 6 → Kˣ) {i : Fin 6} (hi : TwistTag.E6.perm i = i) :
    weylElt TwistTag.E6.tag K i 1 * (rootDiagUnit TwistTag.E6.tag a * diagramMap TwistTag.E6 K) *
        (weylElt TwistTag.E6.tag K i 1)⁻¹ =
      rootDiagUnit TwistTag.E6.tag (fun j : Fin 6 => a j * a i ^ (-Tag.E6.cartan i j)) *
        diagramMap TwistTag.E6 K :=
  weylElt_conj_rootDiagUnit_mul_diagramMap (t := TwistTag.E6) a hi

theorem E6_toral_graph_involution_two_representatives
    (k : Type) [Field k] [IsAlgClosed k]
    (a : Fin TwistTag.E6.tag.rank → kˣ)
    (ha : (rootDiagUnit TwistTag.E6.tag a * diagramMap TwistTag.E6 k) ^ 2 = 1) :
    ∃ g ∈ adjointGroup TwistTag.E6.tag k,
      g * (rootDiagUnit TwistTag.E6.tag a * diagramMap TwistTag.E6 k) * g⁻¹ =
          diagramMap TwistTag.E6 k ∨
        g * (rootDiagUnit TwistTag.E6.tag a * diagramMap TwistTag.E6 k) * g⁻¹ =
          rootDiagUnit TwistTag.E6.tag ![1, -1, 1, 1, 1, 1] * diagramMap TwistTag.E6 k := by
  suffices H : ∀ a : Fin 6 → kˣ,
      (rootDiagUnit TwistTag.E6.tag a * diagramMap TwistTag.E6 k) ^ 2 = 1 →
      ∃ g ∈ adjointGroup TwistTag.E6.tag k,
        g * (rootDiagUnit TwistTag.E6.tag a * diagramMap TwistTag.E6 k) * g⁻¹ =
            diagramMap TwistTag.E6 k ∨
          g * (rootDiagUnit TwistTag.E6.tag a * diagramMap TwistTag.E6 k) * g⁻¹ =
            rootDiagUnit TwistTag.E6.tag ![1, -1, 1, 1, 1, 1] * diagramMap TwistTag.E6 k from
    H a ha
  clear a ha
  intro a ha
  set P := diagramMap TwistTag.E6 k with hP
  let R : (Fin 6 → kˣ) → (Fin 6 → kˣ) → Prop := fun a a' =>
    ∃ g ∈ adjointGroup TwistTag.E6.tag k,
      g * (rootDiagUnit TwistTag.E6.tag a * P) * g⁻¹ = rootDiagUnit TwistTag.E6.tag a' * P
  have Rtrans : ∀ a a' a'', R a a' → R a' a'' → R a a'' := by
    rintro a a' a'' ⟨g, hg, h⟩ ⟨g', hg', h'⟩
    refine ⟨g' * g, mul_mem hg' hg, ?_⟩
    rw [← h', ← h]
    group
  have RC : ∀ a c a' : Fin 6 → kˣ,
      (∀ i, c i * a i * (c (TwistTag.E6.perm.symm i))⁻¹ = a' i) → R a a' := by
    intro a c a' h
    refine ⟨_, (exceptional_Lang_adjoint_diagonal_lift TwistTag.E6.tag k c).1,
      (E6_rootDiagUnit_conj c a).trans ?_⟩
    congr 2
    exact funext h
  have RN : ∀ (i : Fin 6) (a a' : Fin 6 → kˣ), TwistTag.E6.perm i = i →
      (∀ j, a j * a i ^ (-Tag.E6.cartan i j) = a' j) → R a a' := by
    intro i a a' hi h
    refine ⟨_, weylElt_mem_adjointGroup (τ := TwistTag.E6.tag) i 1,
      (E6_weylElt_conj a hi).trans ?_⟩
    congr 2
    exact funext h
  have hsq : ∀ i, a i * a (TwistTag.E6.perm.symm i) = 1 := by
    have e : (rootDiagUnit TwistTag.E6.tag a * P) ^ 2 =
        rootDiagUnit TwistTag.E6.tag (a * fun i : Fin 6 => a (TwistTag.E6.perm.symm i)) := by
      rw [sq, E6_rootDiagUnit_mul]
      calc rootDiagUnit TwistTag.E6.tag a * P * (rootDiagUnit TwistTag.E6.tag a * P) =
            rootDiagUnit TwistTag.E6.tag a * (P * rootDiagUnit TwistTag.E6.tag a) * P := by
            group
        _ = rootDiagUnit TwistTag.E6.tag a *
            (rootDiagUnit TwistTag.E6.tag (fun i : Fin 6 => a (TwistTag.E6.perm.symm i)) * P) *
              P := by
            rw [hP, E6_diagramMap_mul_rootDiagUnit]
        _ = rootDiagUnit TwistTag.E6.tag a *
            rootDiagUnit TwistTag.E6.tag (fun i : Fin 6 => a (TwistTag.E6.perm.symm i)) *
              (P * P) := by
            group
        _ = _ := by rw [hP, diagramMap_E6_mul_self, mul_one]
    rw [e, ← E6_rootDiagUnit_one] at ha
    exact congrFun (rootDiagUnit_injective ha)
  have h05 : a 0 * a 5 = 1 := by simpa [E6_perm_symm] using hsq 0
  have h11 : a 1 * a 1 = 1 := by simpa [E6_perm_symm] using hsq 1
  have h24 : a 2 * a 4 = 1 := by simpa [E6_perm_symm] using hsq 2
  have h33 : a 3 * a 3 = 1 := by simpa [E6_perm_symm] using hsq 3
  have hnorm : R a ![1, a 1, 1, a 3, 1, 1] := by
    refine RC a ![(a 0)⁻¹, 1, (a 2)⁻¹, 1, 1, 1] _ fun i => ?_
    fin_cases i <;> simp [E6_perm_symm]
    all_goals first
      | (rw [mul_comm]; exact h05)
      | (rw [mul_comm]; exact h24)
  suffices hfin : R a 1 ∨ R a ![1, -1, 1, 1, 1, 1] by
    rcases hfin with ⟨g, hg, h⟩ | ⟨g, hg, h⟩
    · exact ⟨g, hg, Or.inl (by rw [h, E6_rootDiagUnit_one, one_mul])⟩
    · exact ⟨g, hg, Or.inr h⟩
  have hone : (![1, 1, 1, 1, 1, 1] : Fin 6 → kˣ) = 1 := by
    funext i
    fin_cases i <;> rfl
  rcases units_eq_one_or_neg_one_of_mul_self h11 with hA | hA <;>
    rcases units_eq_one_or_neg_one_of_mul_self h33 with hB | hB <;> rw [hA, hB] at hnorm
  ·
    left
    rwa [hone] at hnorm
  ·
    right
    have h1 : R ![1, 1, 1, -1, 1, 1] ![1, -1, -1, -1, -1, 1] :=
      RN 3 _ _ E6_perm_three fun j => by fin_cases j <;> simp [E6_cartan_row_three]
    have h2 : R ![1, -1, -1, -1, -1, 1] ![1, -1, -1, 1, -1, 1] :=
      RN 1 _ _ E6_perm_one fun j => by fin_cases j <;> simp [E6_cartan_row_one]
    have h3 : R ![1, -1, -1, 1, -1, 1] ![1, -1, 1, 1, 1, 1] :=
      RC _ ![1, 1, -1, 1, 1, 1] _ fun i => by fin_cases i <;> simp [E6_perm_symm]
    exact Rtrans _ _ _ hnorm (Rtrans _ _ _ h1 (Rtrans _ _ _ h2 h3))
  ·
    right
    exact hnorm
  ·
    right
    refine Rtrans _ _ _ hnorm (RN 1 _ _ E6_perm_one fun j => ?_)
    fin_cases j <;> simp [E6_cartan_row_one]

end CFSG.LieType.Chevalley
