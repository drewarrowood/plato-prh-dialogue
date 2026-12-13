/-
  PlatonicEvidence.lean — companion file to
  "Four Lectures on Certified Mathematics and Platonic Reality" (Kurt Gödel likeness, 12 Dec 2026).

  Standalone CORE Lean 4.36.0. No Mathlib, no imports, no sorry, no custom axioms.

  HONEST LABEL. Every theorem below is an elementary illustration of a STRUCTURE or MECHANISM
  discussed in the lectures. Nothing here proves, or approaches, the Riemann Hypothesis, any
  Navier–Stokes statement, or Holtz's arithmetic bound. Nothing here concerns incompleteness.
-/

namespace PlatonicEvidence

/-! ## Lecture I — Prime reality and proof-search independence -/

/-- Our own definition of primality (core Lean has none). -/
def IsPrime (p : Nat) : Prop := 2 ≤ p ∧ ∀ m, m ∣ p → m = 1 ∨ m = p

/-- Every n ≥ 2 has a prime factor (strong induction: if n is not prime, it has a
proper divisor m with 2 ≤ m < n, and a prime factor of m divides n). -/
theorem exists_prime_factor (n : Nat) (h : 2 ≤ n) : ∃ p, IsPrime p ∧ p ∣ n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hp : IsPrime n
    · exact ⟨n, hp, Nat.dvd_refl n⟩
    · have hnot : ¬ ∀ m, m ∣ n → m = 1 ∨ m = n := fun hall => hp ⟨h, hall⟩
      obtain ⟨m, hm⟩ := Classical.not_forall.mp hnot
      have hmd : m ∣ n := Classical.byContradiction fun hc => hm (fun hd => absurd hd hc)
      have hne : ¬ (m = 1 ∨ m = n) := fun ho => hm (fun _ => ho)
      have hm1 : m ≠ 1 := fun e => hne (Or.inl e)
      have hmn : m ≠ n := fun e => hne (Or.inr e)
      have hmle : m ≤ n := Nat.le_of_dvd (by omega) hmd
      have hm0 : m ≠ 0 := by
        intro e
        subst e
        obtain ⟨k, hk⟩ := hmd
        omega
      obtain ⟨p, hp', hpm⟩ := ih m (by omega) (by omega)
      exact ⟨p, hp', Nat.dvd_trans hpm hmd⟩

/-- Factorial, defined here because core Lean does not export one. -/
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

theorem fact_pos : ∀ n, 0 < fact n
  | 0 => by decide
  | n + 1 => Nat.mul_pos (Nat.succ_pos n) (fact_pos n)

theorem dvd_fact : ∀ {m n : Nat}, 1 ≤ m → m ≤ n → m ∣ fact n
  | m, 0, h1, h2 => by omega
  | m, n + 1, h1, h2 => by
    by_cases hmn : m = n + 1
    · subst hmn
      exact Nat.dvd_mul_right (n + 1) (fact n)
    · have : m ≤ n := by omega
      exact Nat.dvd_trans (dvd_fact h1 this) (Nat.dvd_mul_left (fact n) (n + 1))

/-- Euclid: above every bound there is a prime. (Take a prime factor p of n! + 1;
if p ≤ n then p divides n!, hence p divides 1, which is absurd.) -/
theorem exists_prime_gt (n : Nat) : ∃ p, n < p ∧ IsPrime p := by
  have h2 : 2 ≤ fact n + 1 := by have := fact_pos n; omega
  obtain ⟨p, hp, hpd⟩ := exists_prime_factor (fact n + 1) h2
  refine ⟨p, ?_, hp⟩
  apply Classical.byContradiction
  intro hle
  have hpn : p ≤ n := by omega
  have hpf : p ∣ fact n := dvd_fact (by have := hp.1; omega) hpn
  have hp1 : p ∣ 1 := (Nat.dvd_add_right hpf).mp hpd
  have := Nat.le_of_dvd (by decide) hp1
  have := hp.1
  omega

/-- A "human" proof that some prime exceeds 10: exhibit 11 and check it by hand
(here: by a finite decision procedure over the divisors below 12). -/
theorem eleven_prime : IsPrime 11 := by
  refine ⟨by decide, ?_⟩
  intro m hm
  have hle : m ≤ 11 := Nat.le_of_dvd (by decide) hm
  have key : ∀ k, k < 12 → k ∣ 11 → k = 1 ∨ k = 11 := by decide
  exact key m (by omega) hm

theorem humanProof : ∃ p, 10 < p ∧ IsPrime p := ⟨11, by decide, eleven_prime⟩

/-- A "machine-style" proof: the general Euclid argument, which goes through 10! + 1
and an unnamed prime factor of it. -/
theorem machineProof : ∃ p, 10 < p ∧ IsPrime p := exists_prime_gt 10

/-- Proof irrelevance: the two proofs, found by entirely different routes and naming
different witnesses internally, are equal as proofs of the same proposition. The
proposition proved does not depend on who or what found the proof. -/
theorem proof_irrelevance_illustration : humanProof = machineProof := rfl

/-! ## Lecture II — Resistance: statements do not bend to a dropped side condition -/

/-- True under the exact side condition b ≤ a (truncated subtraction on Nat). -/
theorem sub_add_cancel_of_le (a b : Nat) (h : b ≤ a) : a - b + b = a := by omega

/-- Refuted the moment the side condition is dropped: a = 0, b = 1 gives 0 - 1 + 1 = 1. -/
theorem sub_add_cancel_fails : ¬ ∀ a b : Nat, a - b + b = a :=
  fun hall => absurd (hall 0 1) (by decide)

/-- True under the side condition b ∣ a. -/
theorem div_mul_cancel_of_dvd (a b : Nat) (h : b ∣ a) : a / b * b = a :=
  Nat.div_mul_cancel h

/-- Refuted without it: 1 / 2 * 2 = 0 ≠ 1. -/
theorem div_mul_cancel_fails : ¬ ∀ a b : Nat, a / b * b = a :=
  fun hall => absurd (hall 1 2) (by decide)

/-! ## Lecture III — Answering the formalist: soundness from a model; a fourth-power inequality -/

/-- A tiny propositional language. -/
inductive Fml where
  | top : Fml
  | bot : Fml
  | and : Fml → Fml → Fml
  | imp : Fml → Fml → Fml

/-- Truth in the intended two-valued structure. -/
def Holds : Fml → Prop
  | .top => True
  | .bot => False
  | .and a b => Holds a ∧ Holds b
  | .imp a b => Holds a → Holds b

/-- A Hilbert-style proof system: pure syntax, rules about strings of symbols. -/
inductive Provable : Fml → Prop where
  | topI : Provable .top
  | andI {a b : Fml} : Provable a → Provable b → Provable (.and a b)
  | andL {a b : Fml} : Provable (.and a b) → Provable a
  | andR {a b : Fml} : Provable (.and a b) → Provable b
  | mp {a b : Fml} : Provable (.imp a b) → Provable a → Provable b
  | axK {a b : Fml} : Provable (.imp a (.imp b a))
  | axS {a b c : Fml} :
      Provable (.imp (.imp a (.imp b c)) (.imp (.imp a b) (.imp a c)))
  | exFalso {a : Fml} : Provable (.imp .bot a)

/-- Soundness: whatever the rules derive is true in the structure. -/
theorem soundness {φ : Fml} (h : Provable φ) : Holds φ := by
  induction h with
  | topI => trivial
  | andI _ _ iha ihb => exact ⟨iha, ihb⟩
  | andL _ ih => exact ih.1
  | andR _ ih => exact ih.2
  | mp _ _ ihf iha => exact ihf iha
  | axK => exact fun ha _ => ha
  | axS => exact fun f g x => f x (g x)
  | exFalso => exact fun hb => hb.elim

/-- Consistency follows: the rules can never reach falsum, because falsum is not true
in the structure. The consistency of the syntax is explained by a model. -/
theorem consistency : ¬ Provable .bot := fun h => soundness h

/-- A genuine derivation inside the system: a → a, by S K K. -/
theorem derive_id (a : Fml) : Provable (.imp a a) :=
  Provable.mp (Provable.mp Provable.axS (Provable.axK (b := .imp a a))) Provable.axK

/-- Elementary fourth-power inequality on Int: 2·a²·b² ≤ a⁴ + b⁴,
because a⁴ + b⁴ − 2a²b² = (a² − b²)² ≥ 0. -/
theorem fourth_power_am_gm (a b : Int) : 2 * (a ^ 2 * b ^ 2) ≤ a ^ 4 + b ^ 4 := by
  have hsq : 0 ≤ (a ^ 2 - b ^ 2) * (a ^ 2 - b ^ 2) := by
    rcases Int.le_total 0 (a ^ 2 - b ^ 2) with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  have hid : (a ^ 2 - b ^ 2) * (a ^ 2 - b ^ 2) = a ^ 4 + b ^ 4 - 2 * (a ^ 2 * b ^ 2) := by
    grind
  omega

/-- Weighted version: a nonnegative weight preserves the inequality. (A finite,
elementary picture of "extract positivity from a weighted sum of squares" — NOT Holtz's
inert-prime criterion, and not a step toward RH.) -/
theorem weighted_fourth_power (w a b : Int) (hw : 0 ≤ w) :
    w * (2 * (a ^ 2 * b ^ 2)) ≤ w * (a ^ 4 + b ^ 4) :=
  Int.mul_le_mul_of_nonneg_left (fourth_power_am_gm a b) hw

/-! ## Lecture IV — Finite data versus universal truth -/

def bound : List Nat → Nat
  | [] => 0
  | x :: xs => x + bound xs

theorem le_bound : ∀ {S : List Nat} {x : Nat}, x ∈ S → x ≤ bound S
  | [], _, h => by cases h
  | y :: ys, x, h => by
    cases h with
    | head => simp only [bound]; omega
    | tail _ h' => have := le_bound h'; simp only [bound]; omega

/-- Every finite list of naturals misses some natural. -/
theorem exists_not_mem (S : List Nat) : ∃ n, n ∉ S :=
  ⟨bound S + 1, fun h => by have := le_bound h; omega⟩

/-- Underdetermination: if P has been verified on every case in a finite list S, there are
two predicates Q and R, each agreeing with P on S, such that Q holds everywhere and R
fails somewhere. Finite verification alone cannot decide between "∀ n" and "∃ n, ¬". -/
theorem finite_data_underdetermines (S : List Nat) (P : Nat → Prop) (hS : ∀ x ∈ S, P x) :
    ∃ Q R : Nat → Prop,
      (∀ x ∈ S, (Q x ↔ P x) ∧ (R x ↔ P x)) ∧ (∀ n, Q n) ∧ (∃ n, ¬ R n) := by
  refine ⟨fun _ => True, fun n => n ∈ S, ?_, fun _ => trivial, ?_⟩
  · intro x hx
    exact ⟨⟨fun _ => hS x hx, fun _ => trivial⟩, ⟨fun _ => hS x hx, fun _ => hx⟩⟩
  · obtain ⟨n, hn⟩ := exists_not_mem S
    exact ⟨n, hn⟩

/-- Euler's polynomial n² + n + 41 at n = 40 equals 41², so it is not prime:
a pattern that survives forty checks fails at the forty-first. -/
theorem euler_poly_40 : 40 ^ 2 + 40 + 41 = 41 * 41 := by decide

theorem euler_poly_40_not_prime : ¬ IsPrime (40 ^ 2 + 40 + 41) := by
  intro h
  have hd : 41 ∣ 40 ^ 2 + 40 + 41 := ⟨41, by decide⟩
  rcases h.2 41 hd with h1 | h1 <;> revert h1 <;> decide

end PlatonicEvidence

-- Axiom audit of every headline theorem.
#print axioms PlatonicEvidence.exists_prime_factor
#print axioms PlatonicEvidence.exists_prime_gt
#print axioms PlatonicEvidence.eleven_prime
#print axioms PlatonicEvidence.humanProof
#print axioms PlatonicEvidence.machineProof
#print axioms PlatonicEvidence.proof_irrelevance_illustration
#print axioms PlatonicEvidence.sub_add_cancel_of_le
#print axioms PlatonicEvidence.sub_add_cancel_fails
#print axioms PlatonicEvidence.div_mul_cancel_of_dvd
#print axioms PlatonicEvidence.div_mul_cancel_fails
#print axioms PlatonicEvidence.soundness
#print axioms PlatonicEvidence.consistency
#print axioms PlatonicEvidence.derive_id
#print axioms PlatonicEvidence.fourth_power_am_gm
#print axioms PlatonicEvidence.weighted_fourth_power
#print axioms PlatonicEvidence.exists_not_mem
#print axioms PlatonicEvidence.finite_data_underdetermines
#print axioms PlatonicEvidence.euler_poly_40
#print axioms PlatonicEvidence.euler_poly_40_not_prime
