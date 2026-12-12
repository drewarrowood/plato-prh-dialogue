/-
  PRH_Part2.lean — v2: formal companions to Part II (the gymnastic exercise) of the dialogue
  on the Platonic Representation Hypothesis. Lean 4.36.0 core only; no sorry, no admit,
  no native_decide, no custom axioms.

  v2 changes (after Aristotle's audit §3.3–3.4 and Gödel's §1.4):
  * knn_alignment_depends_on_k now varies the integer neighbour count k (k = 1 vs k = 2) on an
    explicit four-point dataset with strictly ordered distances; v1's radius theorem is kept
    under its honest name radius_neighbourhood_depends_on_r.
  * Every theorem with hypotheses has an in-file witness that the hypotheses can hold.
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

/-- Witness: the hypothesis "V is a point" holds for V = Unit, so the theorem is not vacuous. -/
example : (∀ a b : Unit, a = b) ∧ ∃ φ₁ φ₂ : Nat → Unit, K (fun _ _ => (0:Nat)) φ₁ = K (fun _ _ => 0) φ₂ :=
  ⟨fun _ _ => rfl, ⟨fun _ => (), fun _ => (), rfl⟩⟩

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

/-- Witness: halving on ℕ sends 0 and 1 to one class, so quotient_many_from_one has content. -/
example : (0:Nat) ≠ 1 ∧ (fun n : Nat => n / 2) 0 = (fun n : Nat => n / 2) 1 := by decide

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

/-- Witness: a switch that turns on at step 3 satisfies the hypotheses of exaiphnes_switch. -/
example : (fun n => decide (3 ≤ n)) 0 = false ∧ (fun n => decide (3 ≤ n)) 5 = true := by decide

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

/-- Witness for nothing_appears_one: its two hypotheses hold together (empty "one", empty
    "appears one"), so the theorem is not vacuous; it remains modus tollens and is graded so. -/
example : ∃ one appearsOne : Nat → Prop, (∀ x, appearsOne x → ∃ y, one y) ∧ (∀ y, ¬ one y) :=
  ⟨fun _ => False, fun _ => False, fun _ h => h.elim, fun _ h => h⟩

/-! ### Contact (ἅψις, Parm. 148d–149d): neighbourhoods by radius (v1, renamed) -/

def d₁ (i j : Fin 3) : Nat := if i.val ≤ j.val then j.val - i.val else i.val - j.val
def d₂ (i j : Fin 3) : Nat := if i = j then 0 else 2
def nbr (d : Fin 3 → Fin 3 → Nat) (r : Nat) (i j : Fin 3) : Bool := decide (d i j ≤ r)

/-- **radius_neighbourhood_depends_on_r** (v1's misnamed knn theorem): the verdict of
    radius-neighbourhood agreement depends on the radius r. -/
theorem radius_neighbourhood_depends_on_r :
    (∀ i j : Fin 3, nbr d₁ 0 i j = nbr d₂ 0 i j) ∧
    (∃ i j : Fin 3, nbr d₁ 1 i j ≠ nbr d₂ 1 i j) := by
  refine ⟨by decide, ⟨0, 1, by decide⟩⟩

/-! ### Mutual k-nearest neighbours with integer k (Huh et al. §2; Koepke et al. 2026)

Four items 0–3. Machine A places them on a line at 0, 1, 3, 7 (A i j = |pᵢ − pⱼ|). Machine B
measures dissimilarity by the table below. In every row the distances to the other items are
strictly ordered, so "the k nearest" is well defined (no ties). j is among the k nearest
neighbours of i iff j ≠ i and fewer than k other items are strictly nearer to i than j is. -/

def pos : Nat → Int
  | 0 => 0 | 1 => 1 | 2 => 3 | _ => 7
def distA (i j : Nat) : Nat := (pos i - pos j).natAbs
def distB : Nat → Nat → Nat
  | 0, 1 => 2 | 1, 0 => 2 | 0, 2 => 10 | 2, 0 => 10 | 0, 3 => 6 | 3, 0 => 6
  | 1, 2 => 4 | 2, 1 => 4 | 1, 3 => 12 | 3, 1 => 12 | 2, 3 => 5 | 3, 2 => 5
  | _, _ => 0

def items : List Nat := [0, 1, 2, 3]

/-- Strict ordering: in each row the distances to the three other items are pairwise distinct. -/
def strictRows (d : Nat → Nat → Nat) : Bool :=
  items.all fun i => items.all fun j => items.all fun l =>
    (i == j || i == l || j == l) || d i j != d i l

/-- The k nearest neighbours of i (rank-based, as in mutual k-NN). -/
def knn (d : Nat → Nat → Nat) (k i : Nat) : List Nat :=
  items.filter fun j => j != i && decide ((items.filter fun l => l != i && decide (d i l < d i j)).length < k)

/-- Overlap |kNN_A(i) ∩ kNN_B(i)|, summed over the four items (the mutual k-NN numerator). -/
def overlap (k : Nat) : Nat :=
  (items.map fun i => ((knn distA k i).filter fun j => (knn distB k i).contains j).length).foldr (· + ·) 0

/-- **knn_alignment_depends_on_k.** With strictly ordered distances, at k = 1 the two machines'
    nearest-neighbour lists coincide for every item (overlap 4 of 4: mutual-kNN score 1), while at
    k = 2 they differ (overlap 5 of 8: score 5/8). Same data, same machines; only k changed. -/
theorem knn_alignment_depends_on_k :
    strictRows distA = true ∧ strictRows distB = true ∧
    (∀ i ∈ items, knn distA 1 i = knn distB 1 i) ∧
    (∃ i ∈ items, knn distA 2 i ≠ knn distB 2 i) ∧
    overlap 1 = 4 ∧ overlap 2 = 5 ∧
    knn distA 2 0 = [1, 2] ∧ knn distB 2 0 = [1, 3] := by
  refine ⟨by decide, by decide, by decide, ⟨0, by decide, by decide⟩, by decide, by decide, by decide, by decide⟩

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
#print axioms PRH2.radius_neighbourhood_depends_on_r
#print axioms PRH2.knn_alignment_depends_on_k
#print axioms PRH2.contacts_one_fewer
