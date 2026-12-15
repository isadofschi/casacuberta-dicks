/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/ToralRootCover.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.ToralRootCoverAlgebra
public import CFSG.LieType.AlgebraicGroups.ToralRootCoverWords
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.AlgebraicGroups.ZariskiPoints
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Poly
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelPositiveRepresentatives
public import CFSG.LieType.Chevalley.SignKernelSimpleWeyl
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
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
public import Mathlib.Algebra.Group.Ext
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
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.Spectrum.Prime.Chevalley
public import Mathlib.RingTheory.Spectrum.Prime.Jacobson
public import Mathlib.RingTheory.Spectrum.Prime.RingHom
public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.RingTheory.TensorProduct.Free
public import Mathlib.RingTheory.TensorProduct.Nontrivial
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
public import Mathlib.Topology.JacobsonSpace
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.AlgebraicGroups

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint WithConv
  CFSG.LocalAnalysis.ComponentInitial CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

variable {τ : Tag} {k : Type} [Field k]

@[expose] def rootCharHom (a : Fin τ.rank → kˣ) : Multiplicative (Fin τ.rank → ℤ) →* kˣ where
  toFun v := rootChar a (Multiplicative.toAdd v)
  map_one' := rootChar_zero a
  map_mul' _ _ := rootChar_add a _ _

theorem kernelRoots_rootCharHom (a : Fin τ.rank → kˣ) :
    kernelRoots (rootCharHom a) = {α | IsRoot τ α ∧ rootChar a α = 1} :=
  rfl

theorem exceptional_toral_root_subgroup_regular_cover
    (τ : Tag) (k : Type) [Field k]
    [IsAlgClosed k] (_hk : ringChar k ≠ 2) (a : Fin τ.rank → kˣ)
    (_ha : ∀ i, a i = 1 ∨ a i = -1) {nI : ℕ} (κ : Fin nI → KernelComponent (rootCharHom a))
    (hκ : Function.Bijective κ) {m : Fin nI → ℕ}
    (α : (l : Fin nI) → Fin (m l) → Fin τ.rank → ℤ) (hα : ∀ l, Function.Injective (α l))
    (hαr : ∀ l, Set.range (α l) = posRoots (componentRoots (rootCharHom a) (κ l)))
    (v : (Fin τ.rank → ℤ) → WeylGroup τ) (j : (Fin τ.rank → ℤ) → Fin τ.rank)
    (hvj : ∀ i, ∀ β ∈ simpleRoots (componentRoots (rootCharHom a) i),
      v β • (Pi.single (j β) 1 : Fin τ.rank → ℤ) = β)
    (ω : KernelComponent (rootCharHom a) → WeylGroup τ → List (Fin τ.rank → ℤ))
    (hω : ∀ i, ∀ w ∈ componentWeylGroup (componentRoots (rootCharHom a) i),
      IsComponentWord (componentRoots (rootCharHom a) i) (ω i w) ∧
        reflectionWordProd (ω i w) = w) :
    (∀ (w : Fin nI → WeylGroup τ) (t : Fin τ.rank → kˣ) (e : Fin (∑ l, (m l + m l)) → k),
      (modGLPoint τ k).symm (toConv ((torusAffinePoint t e).comp
          (toralCoverCo τ k α v j fun l => ω (κ l) (w l)))) =
        toralCoverElt τ k α v j (fun l => ω (κ l) (w l)) t
          (fun l p => e (finSigmaFinEquiv ⟨l, Fin.castAdd (m l) p⟩))
          (fun l p => e (finSigmaFinEquiv ⟨l, Fin.natAdd (m l) p⟩))) ∧
    Finite ((l : Fin nI) → componentWeylGroup (componentRoots (rootCharHom a) (κ l))) ∧
    (∀ w : Fin nI → WeylGroup τ,
      (∀ l, w l ∈ componentWeylGroup (componentRoots (rootCharHom a) (κ l))) →
      ∀ t c d, toralCoverElt τ k α v j (fun l => ω (κ l) (w l)) t c d ∈
        torusGroup τ k ⊔ rootSpan τ k (kernelRoots (rootCharHom a))) ∧
    (∀ g ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots (rootCharHom a)),
      ∃ w : Fin nI → WeylGroup τ,
        (∀ l, w l ∈ componentWeylGroup (componentRoots (rootCharHom a) (κ l))) ∧
        ∃ t c d, toralCoverElt τ k α v j (fun l => ω (κ l) (w l)) t c d = g) ∧
    transportPoints (modGLPoint τ k)
        ((torusGroup τ k ⊔ rootSpan τ k (kernelRoots (rootCharHom a)) : Subgroup (ModGL τ k)) :
          Set (ModGL τ k)) =
      (⋃ w : (l : Fin nI) → componentWeylGroup (componentRoots (rootCharHom a) (κ l)),
        Set.range fun z : TorusAffine k τ.rank (∑ l, (m l + m l)) →ₐ[k] k =>
          z.comp (toralCoverCo τ k α v j fun l => ω (κ l) (w l))) ∧
    (∀ w : Fin nI → WeylGroup τ,
      (∀ l, w l ∈ componentWeylGroup (componentRoots (rootCharHom a) (κ l))) →
      ∀ t c d, toralCoverElt τ k α v j (fun l => ω (κ l) (w l)) t c d ∈
        bruhatCell τ k (List.ofFn w).prod) ∧
    Subgroup.closure (rootReflection '' kernelRoots (rootCharHom a)) =
      ⨆ i, componentWeylGroup (componentRoots (rootCharHom a) i) ∧
    (∀ i i' : KernelComponent (rootCharHom a), i ≠ i' →
      ∀ x ∈ componentWeylGroup (componentRoots (rootCharHom a) i),
        ∀ y ∈ componentWeylGroup (componentRoots (rootCharHom a) i'), Commute x y) ∧
    (∀ g ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots (rootCharHom a)),
      ∃ w ∈ Subgroup.closure (rootReflection '' kernelRoots (rootCharHom a)),
        g ∈ bruhatCell τ k w) ∧
    IsPointIrreducible k (transportPoints (modGLPoint τ k)
      ((torusGroup τ k ⊔ rootSpan τ k (kernelRoots (rootCharHom a)) : Subgroup (ModGL τ k)) :
        Set (ModGL τ k))) ∧
    IsPointConstructible k (transportPoints (modGLPoint τ k)
      ((torusGroup τ k ⊔ rootSpan τ k (kernelRoots (rootCharHom a)) : Subgroup (ModGL τ k)) :
        Set (ModGL τ k))) := by
  have hpoint := fun (w : Fin nI → WeylGroup τ) (t : Fin τ.rank → kˣ)
    (e : Fin (∑ l, (m l + m l)) → k) => point_toralCoverCo (k := k) α v j
      (fun l => ω (κ l) (w l)) t e
  have hcover := fun {g : ModGL τ k}
    (hg : g ∈ torusGroup τ k ⊔ rootSpan τ k (kernelRoots (rootCharHom a))) =>
    exists_toralCoverElt_eq (κ := κ) hvj hω hαr hκ hα hg
  have hbruhat := fun (w : Fin nI → WeylGroup τ)
    (hw : ∀ l, w l ∈ componentWeylGroup (componentRoots (rootCharHom a) (κ l)))
    (t : Fin τ.rank → kˣ) (c d : (l : Fin nI) → Fin (m l) → k) =>
    toralCoverElt_mem_bruhatCell (k := k) hvj hω hαr hκ.1 hw t c d
  have hunion : transportPoints (modGLPoint τ k)
      ((torusGroup τ k ⊔ rootSpan τ k (kernelRoots (rootCharHom a)) : Subgroup (ModGL τ k)) :
        Set (ModGL τ k)) =
      ⋃ w : (l : Fin nI) → componentWeylGroup (componentRoots (rootCharHom a) (κ l)),
        Set.range fun z : TorusAffine k τ.rank (∑ l, (m l + m l)) →ₐ[k] k =>
          z.comp (toralCoverCo τ k α v j fun l => ω (κ l) (w l)) := by
    ext y
    simp only [Set.mem_iUnion, Set.mem_range]
    constructor
    · rintro ⟨g, hg, rfl⟩
      obtain ⟨w, hw, t, c, d, rfl⟩ := hcover hg
      let F : ((l : Fin nI) × Fin (m l + m l)) → k := fun x => Fin.append (c x.1) (d x.1) x.2
      let e : Fin (∑ l, (m l + m l)) → k := fun n => F (finSigmaFinEquiv.symm n)
      have he : ∀ x, e (finSigmaFinEquiv x) = F x := fun x =>
        congrArg F (finSigmaFinEquiv.symm_apply_apply x)
      refine ⟨fun l => ⟨w l, hw l⟩, torusAffinePoint t e, ?_⟩
      refine (eq_ofConv_of_symm_eq (hpoint w t e)).trans ?_
      simp only [he, F, Fin.append_left, Fin.append_right]
    · rintro ⟨w, z, rfl⟩
      obtain ⟨⟨t, e⟩, rfl⟩ := torusAffinePointEquiv.surjective z
      rw [torusAffinePointEquiv_apply]
      refine ⟨_, toralCoverElt_mem hvj hω hαr (fun l => (w l).2) t
        (fun l p => e (finSigmaFinEquiv ⟨l, Fin.castAdd (m l) p⟩))
        (fun l p => e (finSigmaFinEquiv ⟨l, Fin.natAdd (m l) p⟩)), ?_⟩
      exact (eq_ofConv_of_symm_eq (hpoint (fun l => (w l : WeylGroup τ)) t e)).symm
  refine ⟨hpoint, inferInstance, fun w hw t c d => toralCoverElt_mem hvj hω hαr hw t c d,
    fun g hg => hcover hg, hunion, hbruhat, closure_rootReflection_kernelRoots,
    fun i i' h x hx y hy => commute_of_mem_componentWeylGroup h hx hy, fun g hg => ?_,
    isPointIrreducible_torusGroup_sup_rootSpan fun β h => h.1, ?_⟩
  · obtain ⟨w, hw, t, c, d, rfl⟩ := hcover hg
    refine ⟨(List.ofFn w).prod, ?_, hbruhat w hw t c d⟩
    rw [closure_rootReflection_kernelRoots]
    refine Subgroup.list_prod_mem _ fun x hx => ?_
    obtain ⟨l, rfl⟩ := List.mem_ofFn.1 hx
    exact Subgroup.mem_iSup_of_mem (κ l) (hw l)
  · have h := isPointConstructible_iUnion_range (k := k) (A := GLCoord k (Label τ))
      (J := (l : Fin nI) → componentWeylGroup (componentRoots (rootCharHom a) (κ l)))
      (fun _ => TorusAffine k τ.rank (∑ l, (m l + m l)))
      fun w => toralCoverCo τ k α v j fun l => ω (κ l) (w l)
    convert h using 1

end CFSG.LieType.AlgebraicGroups
