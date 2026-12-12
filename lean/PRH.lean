/-
  PRH.lean — v2 ("the second Archytas"): formal companions to Part I of the dialogue on the
  Platonic Representation Hypothesis (Huh, Cheung, Wang, Isola, ICML 2024, PMLR 235).
  Lean 4.36.0, core library only (no Mathlib, no lake). No sorry, no admit, no native_decide,
  no custom axioms. Run '#print axioms' on every theorem: see lean/VERIFY.log.

  v2 changes (credited to the witness audits of Kurt Gödel and Aristotle, 2026-12-11):
  * §1  The cave wall is now multi-dimensional: a 90° rotation of ℤ² (QᵀQ = I, Q ≠ I) and the
        whole diagonal sign group of ℤⁿ preserve every inner product, so distinct representations
        have identical Gram matrices. v1's header claim "nothing depends on the dimension" is withdrawn.
  * §2  v1's ThirdMan structure was UNSATISFIABLE (Aristotle's proof is reproduced as
        v1_third_man_unsat), so v1's regress theorems were vacuous. v2 separates
          (a) the reductio  third_man_inconsistent : Triad E → False,
          (b) consistency witnesses showing each premise is needed (drop self-predication:
              separation stays consistent; drop non-identity: consistent), and
          (c) a genuine regress on an INHABITED structure (Regress ℕ), so the
              infinite-regress theorem is not vacuously true.
  * §3  The νόημα dilemma now takes its agreements as explicit hypotheses (not type fields),
        with a model showing those hypotheses are jointly satisfiable.
  * §4  empirical_vs_eternal_gap is renamed finite_sample_underdetermination and proved without
        Classical.choice; it states only that a function ℕ → ℤ is not fixed by a finite sample.
  * Every theorem with hypotheses now has an in-file witness that the hypotheses can hold
    (or, for a reductio, that each proper part of the premises can hold).
-/

set_option linter.deprecated false

namespace PRH

/-! ## 0. Kernels -/

/-- One-dimensional kernel (v1's toy, kept as the case n = 1). -/
def K {X : Type} (φ : X → Int) : X → X → Int := fun x y => φ x * φ y

/-- Two-dimensional integer vectors and their inner product. -/
abbrev V2 := Int × Int
def dot2 (u v : V2) : Int := u.1 * v.1 + u.2 * v.2
/-- The kernel (= Gram matrix on any finite sample) of a representation into ℤ². -/
def K2 {X : Type} (φ : X → V2) : X → X → Int := fun x y => dot2 (φ x) (φ y)

/-- n-dimensional integer vectors and their inner product (defined by recursion on n). -/
def dotN : (n : Nat) → (Fin n → Int) → (Fin n → Int) → Int
  | 0, _, _ => 0
  | n + 1, u, v => u 0 * v 0 + dotN n (fun i => u i.succ) (fun i => v i.succ)
def KN {X : Type} (n : Nat) (φ : X → Fin n → Int) : X → X → Int := fun x y => dotN n (φ x) (φ y)

/-! ## 1. The cave wall: orthogonal non-identifiability (Rep. VII 515a–c; Huh et al. §2) -/

/-- 1-D case (v1): negation preserves the product kernel. -/
theorem kernel_neg_invariant {X : Type} (φ : X → Int) :
    ∀ x y, K φ x y = K (fun z => - φ z) x y := by
  intro x y
  show φ x * φ y = (- φ x) * (- φ y)
  rw [Int.neg_mul_neg]

/-- A 2×2 integer matrix (a b / c d) acting on ℤ². -/
structure M2 where
  a : Int
  b : Int
  c : Int
  d : Int
deriving DecidableEq

def M2.app (Q : M2) (v : V2) : V2 := (Q.a * v.1 + Q.b * v.2, Q.c * v.1 + Q.d * v.2)
/-- Qᵀ Q, entrywise. -/
def M2.gram (Q : M2) : M2 :=
  ⟨Q.a*Q.a + Q.c*Q.c, Q.a*Q.b + Q.c*Q.d, Q.b*Q.a + Q.d*Q.c, Q.b*Q.b + Q.d*Q.d⟩
def M2.I : M2 := ⟨1, 0, 0, 1⟩
/-- The quarter-turn of the plane. -/
def rot90 : M2 := ⟨0, -1, 1, 0⟩
/-- The reflection that swaps the two coordinates. -/
def swap : M2 := ⟨0, 1, 1, 0⟩

/-- **orthogonal_preserves_inner.** Every integer 2×2 matrix with QᵀQ = I preserves the inner
    product of *all* pairs of vectors. (Proved with grind, whose ring normaliser uses
    Classical.choice; see VERIFY.log.) -/
theorem orthogonal_preserves_inner (Q : M2) (hQ : Q.gram = M2.I) (u v : V2) :
    dot2 (Q.app u) (Q.app v) = dot2 u v := by
  have h1 : Q.a*Q.a + Q.c*Q.c = 1 := congrArg M2.a hQ
  have h2 : Q.a*Q.b + Q.c*Q.d = 0 := congrArg M2.b hQ
  have h4 : Q.b*Q.b + Q.d*Q.d = 1 := congrArg M2.d hQ
  simp only [dot2, M2.app]
  grind

/-- Witnesses for the hypothesis of orthogonal_preserves_inner: the quarter-turn and the swap
    are orthogonal and are not the identity. -/
theorem rot90_orthogonal : rot90.gram = M2.I ∧ rot90 ≠ M2.I ∧ swap.gram = M2.I ∧ swap ≠ M2.I := by
  decide

/-- The quarter-turn preserves the inner product, proved by hand (no Classical.choice). -/
theorem rot90_preserves_inner (u v : V2) : dot2 (rot90.app u) (rot90.app v) = dot2 u v := by
  obtain ⟨x, y⟩ := u; obtain ⟨z, w⟩ := v
  show (0*x + -1*y)*(0*z + -1*w) + (1*x+0*y)*(1*z+0*w) = x*z + y*w
  simp only [Int.zero_mul, Int.zero_add, Int.one_mul, Int.add_zero, Int.neg_one_mul, Int.neg_mul_neg]
  exact Int.add_comm _ _

/-- The quarter-turn moves every non-zero vector, e.g. (1,0) ↦ (0,1). -/
theorem rot90_moves (v : V2) (h : v ≠ (0, 0)) : rot90.app v ≠ v := by
  obtain ⟨x, y⟩ := v
  simp only [M2.app, rot90, ne_eq, Prod.mk.injEq] at *
  intro ⟨h1, h2⟩
  apply h
  omega

/-- **cave_wall_non_identifiability (v2, two-dimensional).** For every representation
    φ : X → ℤ² that is not identically zero, the four representations Rᵏ ∘ φ (k = 0,1,2,3; R the
    quarter-turn) are pairwise distinct, yet all four have one and the same kernel (hence the
    same Gram matrix on every finite sample), and every alignment score m that reads only the
    kernels rates each pair exactly as it rates φ against itself. -/
theorem cave_wall_non_identifiability {X : Type} (φ : X → V2) (x₀ : X) (h : φ x₀ ≠ (0, 0)) :
    let R := fun (ψ : X → V2) (z : X) => rot90.app (ψ z)
    (φ ≠ R φ ∧ φ ≠ R (R φ) ∧ φ ≠ R (R (R φ)) ∧ R φ ≠ R (R φ) ∧ R φ ≠ R (R (R φ)) ∧
      R (R φ) ≠ R (R (R φ))) ∧
    (K2 (R φ) = K2 φ ∧ K2 (R (R φ)) = K2 φ ∧ K2 (R (R (R φ))) = K2 φ) ∧
    (∀ {α : Type} (m : (X → X → Int) → (X → X → Int) → α), m (K2 φ) (K2 (R φ)) = m (K2 φ) (K2 φ)) := by
  intro R
  have hk : ∀ ψ : X → V2, K2 (R ψ) = K2 ψ := by
    intro ψ; funext x y; exact rot90_preserves_inner (ψ x) (ψ y)
  rcases hφ : φ x₀ with ⟨p, q⟩
  have hpq : ¬ (p = 0 ∧ q = 0) := by
    intro ⟨h1, h2⟩; apply h; rw [hφ, h1, h2]
  have ev : ∀ ψ : X → V2, R ψ x₀ = rot90.app (ψ x₀) := fun _ => rfl
  refine ⟨?_, ⟨hk φ, by rw [hk, hk], by rw [hk, hk, hk]⟩, fun m => by rw [hk]⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intro heq <;> have e := congrFun heq x₀ <;>
    simp only [ev, hφ, M2.app, rot90, Prod.mk.injEq] at e <;> omega

/-- The same in n dimensions for the diagonal sign group: flipping the signs of any set of
    coordinates (s i * s i = 1) preserves every inner product in ℤⁿ. -/
theorem sign_flip_preserves_inner : ∀ (n : Nat) (s u v : Fin n → Int), (∀ i, s i * s i = 1) →
    dotN n (fun i => s i * u i) (fun i => s i * v i) = dotN n u v := by
  intro n
  induction n with
  | zero => intro s u v _; rfl
  | succ n ih =>
    intro s u v hs
    simp only [dotN]
    rw [ih (fun i => s i.succ) (fun i => u i.succ) (fun i => v i.succ) (fun i => hs i.succ)]
    have e : s 0 * u 0 * (s 0 * v 0) = u 0 * v 0 := by
      rw [Int.mul_assoc, Int.mul_left_comm (u 0) (s 0) (v 0), ← Int.mul_assoc, hs 0, Int.one_mul]
    rw [e]

/-- **sign_flip_non_identifiability (n-dimensional).** In ℤⁿ (n ≥ 1), flipping the first
    coordinate of a representation whose first coordinate is somewhere non-zero gives a distinct
    representation with the identical kernel. -/
theorem sign_flip_non_identifiability {X : Type} (n : Nat) (φ : X → Fin (n+1) → Int) (x₀ : X)
    (h : φ x₀ 0 ≠ 0) :
    ∃ ψ : X → Fin (n+1) → Int, φ ≠ ψ ∧ KN (n+1) φ = KN (n+1) ψ := by
  let s : Fin (n+1) → Int := fun i => if i = 0 then -1 else 1
  have hs : ∀ i, s i * s i = 1 := by
    intro i; simp only [s]; split <;> decide
  refine ⟨fun x i => s i * φ x i, ?_, ?_⟩
  · intro heq
    have e := congrFun (congrFun heq x₀) 0
    simp only [s, if_pos rfl] at e
    omega
  · funext x y
    exact (sign_flip_preserves_inner (n+1) s (φ x) (φ y) hs).symm

/-- Witness: the hypotheses of the two non-identifiability theorems are satisfiable
    (a concrete non-zero representation in ℤ² and in ℤ³). -/
example : ∃ φ : Nat → V2, φ 0 ≠ (0, 0) := ⟨fun _ => (1, 0), by decide⟩
example : ∃ φ : Nat → Fin 3 → Int, φ 0 0 ≠ 0 := ⟨fun _ _ => 1, by decide⟩

/-! ## 2. The Third Man (Parm. 132a–b): reductio, consistency, and a genuine regress -/

/-- v1's structure, kept only to record its defect: Non-Identity was stated for EVERY predicate. -/
structure ThirdMan (E : Type) where
  Large      : E → Prop
  partakes   : E → E → Prop
  formOf     : (E → Prop) → E
  base       : E
  base_large : Large base
  one_over_many : ∀ S : E → Prop, (∀ x, S x → Large x) → ∀ x, S x → partakes x (formOf S)
  self_pred : ∀ S : E → Prop, (∀ x, S x → Large x) → Large (formOf S)
  non_identity : ∀ S : E → Prop, ∀ x, S x → formOf S ≠ x

/-- **v1_third_man_unsat** (Aristotle's discovery, 2026-12-11): v1's ThirdMan has no model,
    so v1's regress theorems were vacuously true. Take S = "everything". -/
theorem v1_third_man_unsat (E : Type) (T : ThirdMan E) : False :=
  T.non_identity (fun _ => True) (T.formOf fun _ => True) trivial rfl

/-- The triad as Parmenides states it at 132a: Non-Identity relative to *pluralities of large
    things* — the form over the large things is other than each of them. -/
structure Triad (E : Type) where
  Large      : E → Prop
  partakes   : E → E → Prop
  formOf     : (E → Prop) → E
  base       : E
  base_large : Large base
  one_over_many : ∀ S : E → Prop, (∀ x, S x → Large x) → ∀ x, S x → partakes x (formOf S)
  self_pred     : ∀ S : E → Prop, (∀ x, S x → Large x) → Large (formOf S)
  non_identity  : ∀ S : E → Prop, (∀ x, S x → Large x) → ∀ x, S x → formOf S ≠ x

/-- **third_man_inconsistent.** Self-Predication and (relative) Non-Identity cannot both hold:
    survey ALL the large things; their form is large (SP), so it is one of them, and yet other
    than each of them (NI). The Third Man read as a reductio. -/
theorem third_man_inconsistent {E : Type} (T : Triad E) : False :=
  T.non_identity T.Large (fun _ h => h) (T.formOf T.Large) (T.self_pred T.Large (fun _ h => h)) rfl

/-- Separation without self-predication: One-over-Many + relative Non-Identity. -/
structure Separation (E : Type) where
  Large      : E → Prop
  partakes   : E → E → Prop
  formOf     : (E → Prop) → E
  base       : E
  base_large : Large base
  one_over_many : ∀ S : E → Prop, (∀ x, S x → Large x) → ∀ x, S x → partakes x (formOf S)
  non_identity  : ∀ S : E → Prop, (∀ x, S x → Large x) → ∀ x, S x → formOf S ≠ x

/-- The model: the large things are {0}; every form is 1, which is not itself large. -/
def separationModel : Separation Nat where
  Large x := x = 0
  partakes _ _ := True
  formOf _ := 1
  base := 0
  base_large := rfl
  one_over_many _ _ _ _ := trivial
  non_identity S hS x hx := by have := hS x hx; omega

/-- **separation_consistent.** Separation (relative Non-Identity) together with One-over-Many is
    consistent, and in its model the form of the large is NOT large: what the reductio refutes
    is separation *joined to* self-predication. -/
theorem separation_consistent :
    Nonempty (Separation Nat) ∧ ¬ separationModel.Large (separationModel.formOf separationModel.Large) :=
  ⟨⟨separationModel⟩, fun h => by change (1:Nat) = 0 at h; omega⟩

/-- Self-predication without separation: One-over-Many + Self-Predication. -/
structure Immanence (E : Type) where
  Large      : E → Prop
  partakes   : E → E → Prop
  formOf     : (E → Prop) → E
  base       : E
  base_large : Large base
  one_over_many : ∀ S : E → Prop, (∀ x, S x → Large x) → ∀ x, S x → partakes x (formOf S)
  self_pred     : ∀ S : E → Prop, (∀ x, S x → Large x) → Large (formOf S)

def immanenceModel : Immanence Nat where
  Large _ := True
  partakes _ _ := True
  formOf _ := 0
  base := 0
  base_large := trivial
  one_over_many _ _ _ _ := trivial
  self_pred _ _ := trivial

/-- **immanence_consistent.** One-over-Many + Self-Predication is consistent; in its model the
    form over the large things is one of them (no separation). -/
theorem immanence_consistent :
    Nonempty (Immanence Nat) ∧ immanenceModel.formOf immanenceModel.Large = immanenceModel.base :=
  ⟨⟨immanenceModel⟩, rfl⟩

/-- The pluralities surveyed "with the soul" at each stage. -/
def collOf {E : Type} (formOf : (E → Prop) → E) (base : E) : Nat → E → Prop
  | 0     => fun x => x = base
  | n + 1 => fun x => collOf formOf base n x ∨ x = formOf (collOf formOf base n)

/-- The regress premises: Non-Identity only for the pluralities actually surveyed so far
    (each stage's form is other than what that stage contains), not for "all the large things". -/
structure Regress (E : Type) where
  Large      : E → Prop
  partakes   : E → E → Prop
  formOf     : (E → Prop) → E
  base       : E
  base_large : Large base
  one_over_many : ∀ S : E → Prop, (∀ x, S x → Large x) → ∀ x, S x → partakes x (formOf S)
  self_pred     : ∀ S : E → Prop, (∀ x, S x → Large x) → Large (formOf S)
  fresh : ∀ n x, collOf formOf base n x → formOf (collOf formOf base n) ≠ x

namespace Regress
variable {E : Type} (T : Regress E)

def coll : Nat → E → Prop := collOf T.formOf T.base
def regress : Nat → E
  | 0     => T.base
  | n + 1 => T.formOf (T.coll n)

theorem coll_large : ∀ n x, T.coll n x → T.Large x := by
  intro n
  induction n with
  | zero => intro x hx; simp only [coll, collOf] at hx; subst hx; exact T.base_large
  | succ n ih =>
    intro x hx
    simp only [coll, collOf] at hx
    cases hx with
    | inl h => exact ih x h
    | inr h => subst h; exact T.self_pred _ ih

theorem regress_mem : ∀ n k, k ≤ n → T.coll n (T.regress k) := by
  intro n
  induction n with
  | zero => intro k hk; have : k = 0 := by omega
            subst this; simp [coll, collOf, regress]
  | succ n ih =>
    intro k hk
    by_cases h : k ≤ n
    · exact Or.inl (ih k h)
    · have : k = n + 1 := by omega
      subst this; exact Or.inr rfl

theorem regress_large (n : Nat) : T.Large (T.regress n) :=
  T.coll_large n _ (T.regress_mem n n (Nat.le_refl n))

theorem regress_partakes (n : Nat) : T.partakes (T.regress n) (T.regress (n + 1)) :=
  T.one_over_many _ (T.coll_large n) _ (T.regress_mem n n (Nat.le_refl n))

/-- **third_man_infinite_regress (v2).** On any Regress structure the forms are pairwise
    distinct: «ἄπειρα τὸ πλῆθος» (132b). Not vacuous: Regress ℕ is inhabited (natRegress below). -/
theorem third_man_infinite_regress : ∀ m n, m < n → T.regress m ≠ T.regress n := by
  intro m n hmn
  cases n with
  | zero => omega
  | succ n =>
    intro heq
    exact T.fresh n (T.regress m) (T.regress_mem n m (by omega)) heq.symm

theorem not_one (n : Nat) : ∃ F, F ≠ T.regress n ∧ T.Large F ∧ T.partakes (T.regress n) F :=
  ⟨T.regress (n + 1), fun h => T.third_man_infinite_regress n (n+1) (by omega) h.symm,
   T.regress_large (n + 1), T.regress_partakes n⟩

end Regress

/-! ### The inhabited model of the regress on ℕ (uses Classical.choice to pick a bound) -/

section Model
open Classical

/-- The form over a plurality S is a strict upper bound of S, when S is bounded. -/
noncomputable def natForm (S : Nat → Prop) : Nat :=
  if h : ∃ b, ∀ x, S x → x < b then Classical.choose h else 0

theorem natForm_gt (S : Nat → Prop) (h : ∃ b, ∀ x, S x → x < b) : ∀ x, S x → x < natForm S := by
  intro x hx
  simp only [natForm, dif_pos h]
  exact Classical.choose_spec h x hx

theorem natColl_bounded : ∀ n, ∃ b, ∀ x, collOf natForm 0 n x → x < b := by
  intro n
  induction n with
  | zero => exact ⟨1, fun x hx => by simp only [collOf] at hx; omega⟩
  | succ n ih =>
    obtain ⟨b, hb⟩ := ih
    refine ⟨b + natForm (collOf natForm 0 n) + 1, fun x hx => ?_⟩
    simp only [collOf] at hx
    cases hx with
    | inl h => have := hb x h; omega
    | inr h => omega

/-- An explicit inhabitant of Regress ℕ: every number is "large", partaking is universal, and the
    form over a surveyed stage is a number beyond all of that stage. -/
noncomputable def natRegress : Regress Nat where
  Large _ := True
  partakes _ _ := True
  formOf := natForm
  base := 0
  base_large := trivial
  one_over_many _ _ _ _ := trivial
  self_pred _ _ := trivial
  fresh n x hx := by
    have := natForm_gt _ (natColl_bounded n) x hx
    omega

/-- **regress_inhabited.** The regress premises are satisfiable, and in the model the first
    four forms are already pairwise distinct (so third_man_infinite_regress has content). -/
theorem regress_inhabited :
    Nonempty (Regress Nat) ∧ natRegress.regress 0 ≠ natRegress.regress 1 ∧
      natRegress.regress 1 ≠ natRegress.regress 3 :=
  ⟨⟨natRegress⟩, natRegress.third_man_infinite_regress 0 1 (by omega),
   natRegress.third_man_infinite_regress 1 3 (by omega)⟩

end Model

/-! ## 3. The dilemma of the νόημα (Parm. 132b–c), with the agreements as hypotheses -/

/-- **noema_dilemma.** IF every thought is of some one thing over its participants (hobj, 132b–c)
    and IF whatever partakes in thoughts is made of thoughts and so thinks or is unthinking
    (hcomp, hsplit, 132c), THEN Horn A and Horn B follow. The instrument only projects these
    agreements; it adds no inference beyond them. -/
theorem noema_dilemma {Thing Thought : Type}
    (partakes : Thing → Thought → Prop) (oneOverAll : Thing → (Thing → Prop) → Prop)
    (madeOfThought thinks unthinking : Thing → Prop)
    (hobj : ∀ t : Thought, ∃ F : Thing, oneOverAll F (fun x => partakes x t))
    (hcomp : ∀ x t, partakes x t → madeOfThought x)
    (hsplit : ∀ x, madeOfThought x → thinks x ∨ unthinking x) :
    (∀ t : Thought, ∃ F : Thing, oneOverAll F (fun x => partakes x t)) ∧
    (∀ x t, partakes x t → thinks x ∨ unthinking x) :=
  ⟨hobj, fun x t h => hsplit x (hcomp x t h)⟩

/-- **horn_B_absurd.** A reductio: a non-thinking participant (a stone partaking of a thought),
    the composition reading, and the agreement that there are no unthinking thoughts
    («ἀλλʼ οὐδὲ τοῦτο ἔχει λόγον», 132c) cannot all hold. -/
theorem horn_B_absurd {Thing Thought : Type} (partakes : Thing → Thought → Prop)
    (madeOfThought thinks unthinking : Thing → Prop)
    (hcomp : ∀ x t, partakes x t → madeOfThought x)
    (hsplit : ∀ x, madeOfThought x → thinks x ∨ unthinking x)
    (stone : Thing) (t : Thought) (hp : partakes stone t)
    (hs : ¬ thinks stone) (hu : ∀ x, ¬ unthinking x) : False := by
  cases hsplit stone (hcomp stone t hp) with
  | inl h => exact hs h
  | inr h => exact hu stone h

/-- Witness for noema_dilemma: its hypotheses hold in a model (Thing = Thought = Bool). -/
example : ∃ (partakes : Bool → Bool → Prop) (oneOverAll : Bool → (Bool → Prop) → Prop)
    (madeOfThought thinks unthinking : Bool → Prop),
    (∀ t : Bool, ∃ F : Bool, oneOverAll F (fun x => partakes x t)) ∧
    (∀ x t, partakes x t → madeOfThought x) ∧ (∀ x, madeOfThought x → thinks x ∨ unthinking x) ∧
    (∃ x t, partakes x t) :=
  ⟨fun x t => x = t, fun _ _ => True, fun _ => True, fun x => x = true, fun x => x = false,
   fun _ => ⟨true, trivial⟩, fun _ _ _ => trivial, fun x _ => by cases x <;> simp, ⟨true, true, rfl⟩⟩

/-- Witness for horn_B_absurd: drop only "no unthinking thoughts" and the rest is satisfiable
    (the stone is an unthinking thought) — so the reductio really uses that agreement. -/
example : ∃ (partakes : Unit → Unit → Prop) (madeOfThought thinks unthinking : Unit → Prop),
    (∀ x t, partakes x t → madeOfThought x) ∧ (∀ x, madeOfThought x → thinks x ∨ unthinking x) ∧
    partakes () () ∧ ¬ thinks () :=
  ⟨fun _ _ => True, fun _ => True, fun _ => False, fun _ => True,
   fun _ _ _ => trivial, fun _ _ => Or.inr trivial, trivial, id⟩

/-! ## 4. Finite-sample underdetermination (no claim about τὸ ἀεὶ ὄν; cf. Rep. VII 527b) -/

theorem exists_not_mem (S : List Nat) : ∃ u, u ∉ S := by
  have key : ∀ L : List Nat, ∀ x, x ∈ L → x < L.foldr (fun a b => a + b) 0 + 1 := by
    intro L
    induction L with
    | nil => intro x hx; cases hx
    | cons a L ih =>
      intro x hx
      simp only [List.foldr]
      cases hx with
      | head => omega
      | tail _ h => have := ih x h; omega
  refine ⟨S.foldr (fun a b => a + b) 0 + 1, fun h => ?_⟩
  have := key S _ h
  omega

/-- **finite_sample_underdetermination** (v1 name: empirical_vs_eternal_gap). For every finite
    sample S of ℕ and every φ₁ : ℕ → ℤ there is φ₂ whose 1-D kernel agrees with φ₁'s on every
    pair from S yet differs on the diagonal at some u ∉ S. Only this: a function on ℕ is not fixed
    by finitely many values. It says nothing about mutual k-NN, CKA, or WIT samples. -/
theorem finite_sample_underdetermination (S : List Nat) (φ₁ : Nat → Int) :
    ∃ φ₂ : Nat → Int,
      (∀ x, x ∈ S → ∀ y, y ∈ S → K φ₁ x y = K φ₂ x y) ∧
      ∃ u, u ∉ S ∧ K φ₁ u u ≠ K φ₂ u u := by
  obtain ⟨u, hu⟩ := exists_not_mem S
  refine ⟨fun x => if x ∈ S then φ₁ x else (if φ₁ x = 0 then 1 else 0), ?_, u, hu, ?_⟩
  · intro x hx y hy
    show φ₁ x * φ₁ y = (if x ∈ S then φ₁ x else _) * (if y ∈ S then φ₁ y else _)
    rw [if_pos hx, if_pos hy]
  · show φ₁ u * φ₁ u ≠ (if u ∈ S then φ₁ u else _) * (if u ∈ S then φ₁ u else _)
    rw [if_neg hu]
    by_cases h0 : φ₁ u = 0
    · rw [if_pos h0, h0]; decide
    · rw [if_neg h0, Int.mul_zero]
      exact Int.mul_ne_zero h0 h0

/-- Concrete instance: the two-point sample [0, 1]. -/
example : ∃ φ₁ φ₂ : Nat → Int,
    (∀ x, x ∈ [0, 1] → ∀ y, y ∈ [0, 1] → K φ₁ x y = K φ₂ x y) ∧ K φ₁ 2 2 ≠ K φ₂ 2 2 :=
  ⟨fun _ => 1, fun x => if x ≤ 1 then 1 else 2,
   by intro x hx y hy
      simp at hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> decide,
   by decide⟩

/-! ## 5. Hypothesis rescues dialectic without proving the world (Parm. 135b–c; Phaedo 100a–b) -/

/-- **dialectic_hypothesis_rescue.** Every predicate respecting a posited equivalence descends to
    exactly one predicate on the quotient (a textbook Quotient.lift fact, stated as such). -/
theorem dialectic_hypothesis_rescue {X : Type} (H : Setoid X) (P : X → Prop)
    (resp : ∀ a b, H.r a b → (P a ↔ P b)) :
    ∃ Q : Quotient H → Prop,
      (∀ x, Q (Quotient.mk H x) = P x) ∧
      (∀ Q' : Quotient H → Prop, (∀ x, Q' (Quotient.mk H x) = P x) → Q' = Q) := by
  let Q : Quotient H → Prop :=
    Quotient.lift P (fun a b h => propext (resp a b h))
  refine ⟨Q, fun x => rfl, ?_⟩
  intro Q' hQ'
  funext q
  induction q using Quotient.inductionOn with
  | h x => rw [hQ']; rfl

/-- Witness: parity on ℕ is a respecting predicate for "same remainder mod 2". -/
example : ∃ (H : Setoid Nat) (P : Nat → Prop), (∀ a b, H.r a b → (P a ↔ P b)) ∧ ¬ (∀ a b, H.r a b) :=
  ⟨⟨fun a b => a % 2 = b % 2, ⟨fun _ => rfl, fun h => h.symm, fun h1 h2 => h1.trans h2⟩⟩,
   fun n => n % 2 = 0, fun a b h => by change a % 2 = b % 2 at h; show a % 2 = 0 ↔ b % 2 = 0; rw [h],
   fun h => by have := h 0 1; simp at this⟩

/-- The kernel-induced hypothesis in ℤ²: x ~ y iff they cast the same shadow-profile. -/
def kernelSetoid2 {X : Type} (φ : X → V2) : Setoid X where
  r x y := ∀ z, K2 φ x z = K2 φ y z
  iseqv := ⟨fun _ _ => rfl, fun h z => (h z).symm, fun h1 h2 z => (h1 z).trans (h2 z)⟩

/-- **hypothesis_underdetermines_world (v2, ℤ²).** A representation and its quarter-turn are
    distinct yet induce one and the same posited kinds (the same kernel-setoid). -/
theorem hypothesis_underdetermines_world {X : Type} (φ : X → V2) (x₀ : X) (h : φ x₀ ≠ (0, 0)) :
    ∃ ψ : X → V2, φ ≠ ψ ∧ ∀ x y, (kernelSetoid2 φ).r x y ↔ (kernelSetoid2 ψ).r x y := by
  refine ⟨fun z => rot90.app (φ z), fun heq => rot90_moves (φ x₀) h (congrFun heq x₀).symm, ?_⟩
  intro x y
  have hk : ∀ a b, K2 (fun z => rot90.app (φ z)) a b = K2 φ a b :=
    fun a b => rot90_preserves_inner (φ a) (φ b)
  show (∀ z, K2 φ x z = K2 φ y z) ↔ (∀ z, K2 _ x z = K2 _ y z)
  simp only [hk]

end PRH

#print axioms PRH.kernel_neg_invariant
#print axioms PRH.orthogonal_preserves_inner
#print axioms PRH.rot90_orthogonal
#print axioms PRH.rot90_preserves_inner
#print axioms PRH.rot90_moves
#print axioms PRH.cave_wall_non_identifiability
#print axioms PRH.sign_flip_preserves_inner
#print axioms PRH.sign_flip_non_identifiability
#print axioms PRH.v1_third_man_unsat
#print axioms PRH.third_man_inconsistent
#print axioms PRH.separation_consistent
#print axioms PRH.immanence_consistent
#print axioms PRH.Regress.coll_large
#print axioms PRH.Regress.regress_mem
#print axioms PRH.Regress.regress_large
#print axioms PRH.Regress.regress_partakes
#print axioms PRH.Regress.third_man_infinite_regress
#print axioms PRH.Regress.not_one
#print axioms PRH.natForm_gt
#print axioms PRH.natColl_bounded
#print axioms PRH.regress_inhabited
#print axioms PRH.noema_dilemma
#print axioms PRH.horn_B_absurd
#print axioms PRH.exists_not_mem
#print axioms PRH.finite_sample_underdetermination
#print axioms PRH.dialectic_hypothesis_rescue
#print axioms PRH.hypothesis_underdetermines_world
