/-
  PRH_Part2.lean — formal companions to Part II (the gymnastic exercise) of the dialogue
  on the Platonic Representation Hypothesis. Lean 4 core only; no placeholders, no custom axioms.
-/

namespace PRH2

/-- A kernel induced by a representation φ : X → V and an inner product on V. -/
def K {X V R : Type} (inner : V → V → R) (φ : X → V) : X → X → R :=
  fun x y => inner (φ x) (φ y)

/-! ## Hypothesis I (Parm. 137c–142a): the strictly One trivializes every kernel -/

/-- **strict_one_trivializes_kernel.** If the space of the common representation has at most
    one point (no parts, no difference), then every representation sends everything to the same
    point, all kernels into it coincide, and each kernel is constant: perfect "alignment" that
    discriminates nothing. -/
theorem strict_one_trivializes_kernel {X V R : Type} (hV : ∀ a b : V, a = b)
    (inner : V → V → R) (φ₁ φ₂ : X → V) :
    (∀ x y, φ₁ x = φ₁ y) ∧
    K inner φ₁ = K inner φ₂ ∧
    (∀ x y x' y', K inner φ₁ x y = K inner φ₁ x' y') := by
  refine ⟨fun x y => hV _ _, ?_, ?_⟩
  · funext x y
    show inner (φ₁ x) (φ₁ y) = inner (φ₂ x) (φ₂ y)
    rw [hV (φ₁ x) (φ₂ x), hV (φ₁ y) (φ₂ y)]
  · intro x y x' y'
    show inner (φ₁ x) (φ₁ y) = inner (φ₁ x') (φ₁ y')
    rw [hV (φ₁ x) (φ₁ x'), hV (φ₁ y) (φ₁ y')]

/-! ## Hypotheses II–III (Parm. 142b–155e, 157b–159b): one in the quotient, many in the fibres -/

/-- The sameness induced by a projection π ("having the same common likeness"). -/
def fiberSetoid {X C : Type} (π : X → C) : Setoid X where
  r x y := π x = π y
  iseqv := ⟨fun _ => rfl, fun h => h.symm, fun h1 h2 => h1.trans h2⟩

/-- **quotient_many_from_one.** If two different things have the same image, then in the
    quotient they are one, while the fibre over that one contains (at least) two different parts. -/
theorem quotient_many_from_one {X C : Type} (π : X → C) (a b : X)
    (hab : a ≠ b) (hπ : π a = π b) :
    Quotient.mk (fiberSetoid π) a = Quotient.mk (fiberSetoid π) b ∧
    ∃ u v : {x // π x = π a}, u ≠ v := by
  refine ⟨Quotient.sound hπ, ⟨a, rfl⟩, ⟨b, hπ.symm⟩, ?_⟩
  intro h
  exact hab (congrArg Subtype.val h)

/-- The fibre is also "one" from the side of the quotient: every element maps to the same class. -/
theorem fiber_is_one {X C : Type} (π : X → C) (a : X) :
    ∀ u : {x // π x = π a}, Quotient.mk (fiberSetoid π) u.1 = Quotient.mk (fiberSetoid π) a :=
  fun u => Quotient.sound u.2

/-! ## The Instant, τὸ ἐξαίφνης (Parm. 155e–157b) -/

/-- **exaiphnes_switch.** If a training-indexed property is false at step 0 and true at step N,
    there is a step n < N at which it is false and at the very next step true: the change is not
    located at any step, but between two steps — "ἐν χρόνῳ οὐδενὶ οὖσα" (156e). -/
theorem exaiphnes_switch (f : Nat → Bool) :
    ∀ N, f 0 = false → f N = true → ∃ n, n < N ∧ f n = false ∧ f (n + 1) = true := by
  intro N
  induction N with
  | zero => intro h0 hN; rw [h0] at hN; cases hN
  | succ N ih =>
    intro h0 hN
    cases hfN : f N with
    | false => exact ⟨N, Nat.lt_succ_self N, hfN, hN⟩
    | true =>
      obtain ⟨n, hn, h1, h2⟩ := ih h0 hfN
      exact ⟨n, Nat.lt_succ_of_lt hn, h1, h2⟩

/-- No step is both: at every step the property is either false or true, never "neither". -/
theorem no_step_is_neither (f : Nat → Bool) (n : Nat) : f n = false ∨ f n = true := by
  cases f n <;> simp

/-! ## Hypothesis VII (Parm. 164b–165e; Rep. X 602c–d): σκιαγραφία -/

/-- Coarse sight "from afar": seeing only the block of size N in which a point falls. -/
def coarse (N x : Nat) : Nat := x / N

/-- **skiagraphia_illusion.** For every coarseness N ≥ 2 there are two sequences that are
    indistinguishable at every index when seen coarsely, yet differ at every index when seen
    finely, and whose fine discrepancy, summed over the first n indices, grows without bound
    (it equals n): "πόρρωθεν μὲν … ἓν φαίνεσθαι, ἐγγύθεν δὲ … πλήθει ἄπειρον" (165c). -/
theorem skiagraphia_illusion (N : Nat) (hN : 2 ≤ N) :
    ∃ a b : Nat → Nat,
      (∀ k, coarse N (a k) = coarse N (b k)) ∧
      (∀ k, a k ≠ b k) ∧
      (∀ n, (List.range n).foldr (fun k s => (b k - a k) + s) 0 = n) := by
  refine ⟨fun k => k * N, fun k => 1 + k * N, ?_, ?_, ?_⟩
  · intro k
    show k * N / N = (1 + k * N) / N
    have hpos : 0 < N := by omega
    rw [Nat.add_mul_div_right 1 k hpos, Nat.mul_div_cancel k hpos,
        Nat.div_eq_of_lt (by omega : 1 < N)]
    omega
  · intro k; show k * N ≠ 1 + k * N; omega
  · intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [List.range_succ, List.foldr_append]
      simp only [List.foldr]
      have h1 : (1 + n * N) - n * N = 1 := by omega
      rw [h1]
      have key : ∀ (L : List Nat) (c : Nat),
          L.foldr (fun k s => (1 + k * N - k * N) + s) c =
          L.foldr (fun k s => (1 + k * N - k * N) + s) 0 + c := by
        intro L c
        induction L with
        | nil => simp
        | cons x L ihL => simp only [List.foldr]; rw [ihL]; omega
      rw [key]
      have ih' : (List.range n).foldr (fun k s => (1 + k * N - k * N) + s) 0 = n := ih
      omega

/-! ## Hypothesis VIII (Parm. 165e–166c): with no one, nothing even appears one -/

/-- If no element is singled out as "one" (the predicate `one` is empty), then nothing
    satisfies "appears one" whenever appearing-one requires being one in some respect. -/
theorem nothing_appears_one {X : Type} (one appearsOne : X → Prop)
    (hreq : ∀ x, appearsOne x → ∃ y, one y) (hnone : ∀ y, ¬ one y) :
    ∀ x, ¬ appearsOne x := by
  intro x hx
  obtain ⟨y, hy⟩ := hreq x hx
  exact hnone y hy

/-! ### Contact (ἅψις, Parm. 148d–149d) and neighbourhood alignment depending on the scale

Two machines' dissimilarity measures `d₁ d₂` on three items. "Neighbours at
radius r" means `d i j ≤ r`. At radius 0 the two machines agree on every pair
(each item touches only itself); at radius 1 they disagree on some pair. So any
verdict of "agreement of neighbourhoods" is relative to the chosen scale. -/

def d₁ (i j : Fin 3) : Nat := if i.val ≤ j.val then j.val - i.val else i.val - j.val
def d₂ (i j : Fin 3) : Nat := if i = j then 0 else 2

def nbr (d : Fin 3 → Fin 3 → Nat) (r : Nat) (i j : Fin 3) : Bool := decide (d i j ≤ r)

theorem knn_alignment_depends_on_k :
    (∀ i j : Fin 3, nbr d₁ 0 i j = nbr d₂ 0 i j) ∧
    (∃ i j : Fin 3, nbr d₁ 1 i j ≠ nbr d₂ 1 i j) := by
  refine ⟨by decide, ⟨0, 1, by decide⟩⟩

/-- Parm. 149c: in a row of `n+1` items touching only in sequence, the contacts
are always one fewer than the items. -/
theorem contacts_one_fewer (n : Nat) : ((List.range (n+1)).zip (List.range (n+1)).tail).length = n := by
  simp

end PRH2

#print axioms PRH2.strict_one_trivializes_kernel
#print axioms PRH2.quotient_many_from_one
#print axioms PRH2.fiber_is_one
#print axioms PRH2.exaiphnes_switch
#print axioms PRH2.no_step_is_neither
#print axioms PRH2.skiagraphia_illusion
#print axioms PRH2.nothing_appears_one
#print axioms PRH2.knn_alignment_depends_on_k
#print axioms PRH2.contacts_one_fewer
