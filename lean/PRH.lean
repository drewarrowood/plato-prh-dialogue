/-
  PRH.lean — formal companions to the dialogue on the Platonic Representation Hypothesis
  (Huh, Cheung, Wang, Isola, ICML 2024, PMLR 235).
  Lean 4 core only (no Mathlib). No placeholders, no custom axioms.

  Vocabulary (following Huh et al. §2): a *representation* is a map φ : X → V,
  its *kernel* is K φ x y = ⟨φ x, φ y⟩. Here V = Int and ⟨a, b⟩ = a * b, the
  simplest inner-product space; nothing in the arguments depends on the dimension.
-/

namespace PRH

/-- The kernel (similarity structure) induced by a one-dimensional representation. -/
def K {X : Type} (φ : X → Int) : X → X → Int := fun x y => φ x * φ y

/-! ## 1. The cave wall does not identify the world (Rep. VII 515a–c; Huh et al. §2 kernels) -/

/-- Two latent "worlds" whose observation maps differ by an orthogonal turn
    (here: negation) cast exactly the same shadows on the wall: identical kernels. -/
theorem kernel_neg_invariant {X : Type} (φ : X → Int) :
    ∀ x y, K φ x y = K (fun z => - φ z) x y := by
  intro x y
  show φ x * φ y = (- φ x) * (- φ y)
  rw [Int.neg_mul_neg]

/-- **cave_wall_non_identifiability.** If a representation is not everywhere zero,
    there are two *distinct* representations with *identical* kernels; hence every
    kernel-alignment score `m` (CKA, mutual k-NN, …), being a function of the kernels
    alone, scores them as perfectly aligned, and cannot tell the two worlds apart. -/
theorem cave_wall_non_identifiability {X : Type} (φ₁ : X → Int) (x₀ : X) (h : φ₁ x₀ ≠ 0) :
    ∃ φ₂ : X → Int,
      φ₁ ≠ φ₂ ∧
      (∀ x y, K φ₁ x y = K φ₂ x y) ∧
      (∀ {α : Type} (m : (X → X → Int) → (X → X → Int) → α), m (K φ₁) (K φ₂) = m (K φ₁) (K φ₁)) := by
  refine ⟨fun z => - φ₁ z, ?_, kernel_neg_invariant φ₁, ?_⟩
  · intro heq
    have h1 : φ₁ x₀ = - φ₁ x₀ := congrFun heq x₀
    omega
  · intro α m
    have hk : K φ₁ = K (fun z => - φ₁ z) := by
      funext x y; exact kernel_neg_invariant φ₁ x y
    rw [← hk]

/-! ## 2. The Third Man (Parm. 132a–b) -/

/-- The triad of premises behind Parmenides' regress.
    `Large` : the predicate (μέγα); `formOf S` : the one form over a plurality S;
    `partakes x F` : x participates in F. -/
structure ThirdMan (E : Type) where
  Large      : E → Prop
  partakes   : E → E → Prop
  formOf     : (E → Prop) → E
  base       : E
  base_large : Large base
  /-- One-over-Many: whenever many things are large, there is one form they all partake in. -/
  one_over_many : ∀ S : E → Prop, (∀ x, S x → Large x) → ∀ x, S x → partakes x (formOf S)
  /-- Self-Predication: the form of largeness over large things is itself large. -/
  self_pred : ∀ S : E → Prop, (∀ x, S x → Large x) → Large (formOf S)
  /-- Non-Identity: the form is other than each thing that partakes in it
      ("παρʼ αὐτό τε τὸ μέγεθος γεγονὸς καὶ τὰ μετέχοντα αὐτοῦ", 132a). -/
  non_identity : ∀ S : E → Prop, ∀ x, S x → formOf S ≠ x

namespace ThirdMan
variable {E : Type} (T : ThirdMan E)

/-- The pluralities surveyed "with the soul" at each stage: everything large so far. -/
def coll : Nat → E → Prop
  | 0     => fun x => x = T.base
  | n + 1 => fun x => coll n x ∨ x = T.formOf (coll n)

/-- The regress: the large thing, then the Large over it, then another over both, … -/
def regress : Nat → E
  | 0     => T.base
  | n + 1 => T.formOf (T.coll n)

theorem coll_large : ∀ n x, T.coll n x → T.Large x := by
  intro n
  induction n with
  | zero => intro x hx; simp [coll] at hx; subst hx; exact T.base_large
  | succ n ih =>
    intro x hx
    simp only [coll] at hx
    cases hx with
    | inl h => exact ih x h
    | inr h => subst h; exact T.self_pred _ ih

theorem regress_mem : ∀ n k, k ≤ n → T.coll n (T.regress k) := by
  intro n
  induction n with
  | zero => intro k hk; have : k = 0 := by omega
            subst this; simp [coll, regress]
  | succ n ih =>
    intro k hk
    by_cases h : k ≤ n
    · exact Or.inl (ih k h)
    · have : k = n + 1 := by omega
      subst this; exact Or.inr rfl

/-- Every member of the regress is large (self-predication at every step). -/
theorem regress_large (n : Nat) : T.Large (T.regress n) :=
  T.coll_large n _ (T.regress_mem n n (Nat.le_refl n))

/-- Each stage partakes in the next form up. -/
theorem regress_partakes (n : Nat) : T.partakes (T.regress n) (T.regress (n + 1)) :=
  T.one_over_many _ (T.coll_large n) _ (T.regress_mem n n (Nat.le_refl n))

/-- **third_man_infinite_regress.** The forms so generated are pairwise distinct:
    "οὐκέτι δὴ ἓν ἕκαστόν σοι τῶν εἰδῶν ἔσται, ἀλλὰ ἄπειρα τὸ πλῆθος" (132b). -/
theorem third_man_infinite_regress : ∀ m n, m < n → T.regress m ≠ T.regress n := by
  intro m n hmn
  cases n with
  | zero => omega
  | succ n =>
    intro heq
    exact T.non_identity (T.coll n) (T.regress m) (T.regress_mem n m (by omega)) heq.symm

/-- Hence no form of Largeness is *one*: there is never a last form. -/
theorem not_one (n : Nat) : ∃ F, F ≠ T.regress n ∧ T.Large F ∧ T.partakes (T.regress n) F :=
  ⟨T.regress (n + 1), fun h => T.third_man_infinite_regress n (n+1) (by omega) h.symm,
   T.regress_large (n + 1), T.regress_partakes n⟩

end ThirdMan

/-! ## 3. The dilemma of the νόημα (Parm. 132b–c) -/

/-- Socrates' rescue: let each form be a thought (νόημα) in souls.
    Parmenides' questions become the fields below. -/
structure Noema (Thing Thought : Type) where
  /-- what partakes in which thought -/
  partakes  : Thing → Thought → Prop
  /-- 132b: every thought is a thought *of something*, and of something that *is*. -/
  object    : Thought → Thing
  /-- 132c: "one, always the same over all": a criterion for being a form over a plurality. -/
  oneOverAll : Thing → (Thing → Prop) → Prop
  /-- 132c: what the thought thinks is one idea lying over all the instances. -/
  object_one : ∀ t, oneOverAll (object t) (fun x => partakes x t)
  /-- Reading B of participation: what partakes in thoughts is made of thoughts. -/
  madeOfThought : Thing → Prop
  composition   : ∀ x t, partakes x t → madeOfThought x
  thinks        : Thing → Prop
  unthinking    : Thing → Prop
  /-- 132c: then "either each thing is made of thoughts and all things think,
      or, being thoughts, they are unthinking". -/
  made_split    : ∀ x, madeOfThought x → thinks x ∨ unthinking x

namespace Noema
variable {Thing Thought : Type} (N : Noema Thing Thought)

/-- **noema_dilemma.** Horn A: every thought posits an object, one and the same over all its
    participants, which lives on the side of *things*, not thoughts — the form returns outside
    the representation. Horn B: every participant thinks, or is an unthinking thought. -/
theorem noema_dilemma :
    (∀ t : Thought, ∃ F : Thing, N.oneOverAll F (fun x => N.partakes x t)) ∧
    (∀ x t, N.partakes x t → N.thinks x ∨ N.unthinking x) :=
  ⟨fun t => ⟨N.object t, N.object_one t⟩,
   fun x t h => N.made_split x (N.composition x t h)⟩

/-- Horn B is absurd: one non-thinking participant (a stone partaking of Equal) together with
    the denial of "unthinking thoughts" (ἀλλʼ οὐδὲ τοῦτο ἔχει λόγον, 132c) contradicts the
    composition reading. So only Horn A remains: the form is not merely a thought. -/
theorem horn_B_absurd (stone : Thing) (t : Thought) (hp : N.partakes stone t)
    (hs : ¬ N.thinks stone) (hu : ∀ x, ¬ N.unthinking x) : False := by
  cases (N.noema_dilemma.2 stone t hp) with
  | inl h => exact hs h
  | inr h => exact hu stone h

end Noema

/-! ## 4. The sample is not "what always is" (Rep. VII 527b; Gödel 1944 standard) -/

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

/-- **empirical_vs_eternal_gap.** For every finite sample S and every representation φ₁,
    there is a representation φ₂ whose kernel agrees with φ₁'s on *every* pair drawn from S,
    yet differs at an unobserved point u ∉ S. Perfect alignment on the sample is consistent
    with disagreement about what was not sampled. -/
theorem empirical_vs_eternal_gap (S : List Nat) (φ₁ : Nat → Int) :
    ∃ φ₂ : Nat → Int,
      (∀ x, x ∈ S → ∀ y, y ∈ S → K φ₁ x y = K φ₂ x y) ∧
      ∃ u, u ∉ S ∧ K φ₁ u u ≠ K φ₂ u u := by
  obtain ⟨u, hu⟩ := exists_not_mem S
  let φ₂ : Nat → Int := fun x => if x ∈ S then φ₁ x else (if φ₁ x = 0 then 1 else 0)
  refine ⟨φ₂, ?_, u, hu, ?_⟩
  · intro x hx y hy
    simp [K, φ₂, hx, hy]
  · show φ₁ u * φ₁ u ≠ φ₂ u * φ₂ u
    have e : φ₂ u = (if φ₁ u = 0 then 1 else 0) := by simp [φ₂, hu]
    rw [e]
    by_cases h0 : φ₁ u = 0
    · simp [h0]
    · simp only [h0, ite_false]
      intro h
      have : φ₁ u * φ₁ u = 0 := by simpa using h
      exact h0 (by
        cases Int.mul_eq_zero.mp this with
        | inl h => exact h
        | inr h => exact h)

/-- Concrete instance: the two-point sample [0, 1]. -/
example : ∃ φ₁ φ₂ : Nat → Int,
    (∀ x, x ∈ [0, 1] → ∀ y, y ∈ [0, 1] → K φ₁ x y = K φ₂ x y) ∧ K φ₁ 2 2 ≠ K φ₂ 2 2 :=
  ⟨fun _ => 1, fun x => if x ≤ 1 then 1 else 2,
   by intro x hx y hy
      simp at hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> decide,
   by decide⟩

/-! ## 5. Hypothesis rescues dialectic without proving the world (Parm. 135b–c; Phaedo 100a–b) -/

/-- **dialectic_hypothesis_rescue.** Posit a hypothesis: an equivalence ("the same idea,
    always", 135c) on the many. Every predicate that respects it descends to exactly one
    predicate on the quotient, so predication about the posited kinds is stable. -/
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

/-- The kernel-induced hypothesis: x ~ y iff they cast the same shadow-profile. -/
def kernelSetoid {X : Type} (φ : X → Int) : Setoid X where
  r x y := ∀ z, K φ x z = K φ y z
  iseqv := ⟨fun _ _ => rfl, fun h z => (h z).symm, fun h1 h2 z => (h1 z).trans (h2 z)⟩

/-- …but the posited kinds do not decide between worlds: two distinct representations
    induce one and the same hypothesis (the same quotient). Shadow-convergence grounds
    διαλέγεσθαι, not an ontological proof. -/
theorem hypothesis_underdetermines_world {X : Type} (φ : X → Int) (x₀ : X) (h : φ x₀ ≠ 0) :
    ∃ ψ : X → Int, φ ≠ ψ ∧ ∀ x y, (kernelSetoid φ).r x y ↔ (kernelSetoid ψ).r x y := by
  refine ⟨fun z => - φ z, ?_, ?_⟩
  · intro heq
    have h1 : φ x₀ = - φ x₀ := congrFun heq x₀
    omega
  · intro x y
    show (∀ z, K φ x z = K φ y z) ↔ (∀ z, K (fun z => - φ z) x z = K (fun z => - φ z) y z)
    constructor
    · intro hxy z; rw [← kernel_neg_invariant, ← kernel_neg_invariant]; exact hxy z
    · intro hxy z; rw [kernel_neg_invariant φ x z, kernel_neg_invariant φ y z]; exact hxy z

end PRH

#print axioms PRH.cave_wall_non_identifiability
#print axioms PRH.ThirdMan.third_man_infinite_regress
#print axioms PRH.Noema.noema_dilemma
#print axioms PRH.Noema.horn_B_absurd
#print axioms PRH.empirical_vs_eternal_gap
#print axioms PRH.dialectic_hypothesis_rescue
#print axioms PRH.hypothesis_underdetermines_world
