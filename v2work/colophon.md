

## D. Lean theorems (v2): what compiles versus what is proved

Lean 4.36.0, core only; both files exit 0; no sorry, admit, native_decide, or custom axiom. **37 theorems** (27 in PRH.lean, 10 in PRH_Part2.lean) and **10 witness examples**. Every theorem with hypotheses has an in-file witness that its hypotheses can hold; for the reductios (third_man_inconsistent, horn_B_absurd, v1_third_man_unsat) the witnesses show that each proper part of the premises can hold. No theorem is vacuously true. Grades follow Aristotle's A–D ledger (A: carries an argument the prose needs; B: correct but narrower than the prose; C: near-tautology or projection of agreements, said so in the prose). Full #print axioms output for all 37 is in lean/VERIFY.log.

| Theorem | Exactly what it proves | Axioms | Grade |
|---|---|---|---|
| kernel_neg_invariant | φ and −φ give the same 1-D product kernel | propext | C |
| orthogonal_preserves_inner | every 2×2 integer Q with QᵀQ = I preserves all inner products | propext, Classical.choice (grind), Quot.sound | B |
| rot90_orthogonal | the quarter-turn and the swap are orthogonal and ≠ I | none | C |
| rot90_preserves_inner | the quarter-turn preserves all inner products (by hand) | propext | B |
| rot90_moves | the quarter-turn fixes no non-zero vector | propext, Classical.choice, Quot.sound | C |
| cave_wall_non_identifiability | any non-zero φ : X → ℤ² yields 4 pairwise-distinct representations with one Gram matrix; kernel-only scores cannot separate them | propext, Classical.choice, Quot.sound | A (orthogonal gauge in ℤ²; not non-isometric worlds) |
| sign_flip_preserves_inner | diagonal ±1 maps preserve inner products in ℤⁿ, for all n | propext | B |
| sign_flip_non_identifiability | in ℤⁿ⁺¹, flipping one coordinate gives a distinct φ with identical kernel | propext, Quot.sound | B |
| v1_third_man_unsat | v1's ThirdMan structure has no model (Aristotle's proof) | none | A (records the v1 defect) |
| third_man_inconsistent | Self-Predication + relative Non-Identity are jointly inconsistent | none | A |
| separation_consistent | One-over-Many + relative Non-Identity has a model, whose Form of the Large is not large | propext, Quot.sound | A |
| immanence_consistent | One-over-Many + Self-Predication has a model | none | B |
| Regress.coll_large / regress_mem / regress_large / regress_partakes | stage lemmas for the regress | none / propext, Quot.sound | B (helpers) |
| Regress.third_man_infinite_regress | on any Regress structure the forms are pairwise distinct | propext, Quot.sound | A (non-vacuous: inhabited) |
| Regress.not_one | there is always a further large Form | propext, Quot.sound | B |
| natForm_gt / natColl_bounded | facts about the ℕ model | propext, Classical.choice, Quot.sound | B (helpers) |
| regress_inhabited | Regress ℕ is inhabited and its forms 0, 1, 3 are distinct | propext, Classical.choice, Quot.sound | A |
| noema_dilemma | projects the granted agreements of 132b–c into the two horns | none | C (said so in §5) |
| horn_B_absurd | stone + composition + "no unthinking thoughts" ⇒ False | none | C (reductio) |
| exists_not_mem | every finite list of ℕ misses a number | propext, Quot.sound | C |
| finite_sample_underdetermination | a function ℕ → ℤ is not fixed by finitely many kernel values | propext, Classical.choice, Quot.sound | B (nothing about k-NN, CKA, or τὸ ἀεὶ ὄν) |
| dialectic_hypothesis_rescue | respecting predicates descend uniquely to the quotient (Quotient.lift) | propext, Quot.sound | B (textbook) |
| hypothesis_underdetermines_world | φ and its quarter-turn induce the same kernel-setoid in ℤ² | propext, Classical.choice, Quot.sound | B |
| strict_one_trivializes_kernel | if V is a point, all kernels are constant | Quot.sound | C |
| quotient_many_from_one / fiber_is_one | elementary quotient facts | Quot.sound | C |
| exaiphnes_switch | a Bool sequence false at 0 and true at N switches between some n and n+1 (discrete; not "in no time") | none | A |
| no_step_is_neither | each step is false or true | propext | C |
| skiagraphia_illusion | coarse-equal, fine-distinct sequences with growing discrepancy | propext, Quot.sound | A |
| nothing_appears_one | modus tollens on an empty "one" | none | C |
| radius_neighbourhood_depends_on_r | v1's theorem, honestly named: radius-ball agreement depends on r | propext | B |
| knn_alignment_depends_on_k | 4 items, strictly ordered distances: kNN lists agree at k = 1 (score 4/4), differ at k = 2 (score 5/8) | propext, Classical.choice, Quot.sound | B |
| contacts_one_fewer | consecutive pairs of n+1 items number n | propext | C |

Not proved anywhere: that non-isometric latent worlds yield equal observed kernels; anything about real WIT samples; Xin Li's JEPA result (reported, not formalized).

## E. Modern references

- Huh, M., Cheung, B., Wang, T., Isola, P. (2024). *The Platonic Representation Hypothesis*. ICML 2024, PMLR 235. arXiv:2405.07987 (opened; refs/).
- Gödel, K. (1944). "Russell's Mathematical Logic", in P. A. Schilpp (ed.), *The Philosophy of Bertrand Russell*, p. 137 (opened for v2).
- Russell, B. (1940). *An Inquiry into Meaning and Truth* (cited via Gödel 1944; not opened).
- Gröger, Wen, Brbić (2026). *Revisiting the Platonic Representation Hypothesis: An Aristotelian View*. arXiv:2602.14486 (summary in recent.md; not opened).
- Shi, Han, Li, Thompson, Hernández-Lobato (2026). *From Plato to Aristotle: Toward a General Theory of Representation Hypotheses*. arXiv:2610.20286 (summary in recent.md; not opened).
- Koepke, Zverev, Ginosar, Efros (2026). *Back into Plato's Cave*. arXiv:2604.18572 (summary in recent.md; not opened).
- Balestriero & LeCun (2026). *Proving and Improving the Platonic Representation Hypothesis with JEPAs*. arXiv:2610.39302 (summary in recent.md; not opened).
- Xin Li (2026). *Same-State Pairs Make One JEPA Proof of the Platonic Representation Hypothesis Vacuous*. arXiv:2611.16182 (summary in recent.md; not opened).
- Aristotle, *Met.* A.9, M.9, Z.7; *NE* I.6: cited as quoted in Aristotle's audit (responses/2026-12-11-aristotle.md); paraphrased in the dialogue, never set in «…».

## F. Editorial note: from v1 to v2 ("the second *Archytas*")

v1 is preserved unchanged at git tag v1-initial (commit 53b823f). v2 answers two witness audits of 11 December 2026: Kurt Gödel (responses/2026-12-11-godel.md) and Aristotle (responses/2026-12-11-aristotle.md). The defects they found are conceded in the text, in Archytas's mouth: the vacuous Third Man formalization, the one-dimensional cave wall, the misnamed finite-sample and k-NN theorems, the missing Classical.choice in Note §5, the second-hand Gödel 1944 report, the missing *Parm.* 133a, the misfiled Gröger result, and the duplicated clause in Aporia VI. Aristotle's philosophical objections are met, not accepted wholesale. Separation is not by itself the cause of the regress: the instrument shows separation alone is consistent and fails only when joined to self-predication, and immanent form meets the sail (*Parm.* 131a–c). The doctor's account in the soul explains the making but not the truth of the account (*Rep.* VII 527b). The kernel is granted to be a relative, and the Stranger presses what follows both for the PRH and for the categories. Speusippus now speaks once in his own voice on the One.
