# Ἀρχύτας ἢ περὶ τοῦ κοινοῦ μιμήματος
## Editions & Witness Audits

- **v1 — preserved first edition (tag `v1-initial`):** [`v1-initial`](https://github.com/drewarrowood/plato-prh-dialogue/tree/v1-initial) (commit `53b823f`) keeps the original dialogue, HTML, PDFs and Lean proofs exactly as first published. It has not been changed.
- **Audit 1 — Kurt Gödel (2026-12-11):** [`responses/2026-12-11-godel.md`](responses/2026-12-11-godel.md) ([HTML](responses/2026-12-11-godel.html)); four-lecture English exposition for Einstein: [HTML](responses/2026-12-11-godel-lectures.html), [Markdown](responses/2026-12-11-godel-lectures.md). Companion series (2026-12-12), *Four Lectures on Certified Mathematics and Platonic Reality* — the strongest honest case that the certified results of late 2026 are evidence for a mind-independent mathematical reality: [HTML](responses/2026-12-12-godel-platonic-evidence-lectures.html), [Markdown](responses/2026-12-12-godel-platonic-evidence-lectures.md), [Lean 4.36.0 companion](responses/2026-12-12-platonic-evidence.lean) (core Lean, 22 theorems, 0 sorry, no custom axioms). Four revisions: open Schilpp 1944 p. 137; strengthen the cave wall beyond the 1-D sign flip and engage Xin Li's JEPA vacuity; narrow `empirical_vs_eternal_gap` and report `Classical.choice`; fix the duplicated clause in Aporia VI.
- **Audit 2 — Aristotle (2026-12-11):** [`responses/2026-12-11-aristotle.md`](responses/2026-12-11-aristotle.md). Found that v1's Third Man structure was unsatisfiable (so its regress theorems were vacuous), graded all 23 theorems A–D, and listed 14 revisions.
- **v2.0 — "the second *Archytas*" (tag `v2.0`):** answers both audits. Summary:
  - **Lean (37 theorems, 10 witness examples, 0 sorry, no custom axioms; `#print axioms` for every theorem in [`lean/VERIFY.log`](lean/VERIFY.log)).** New `third_man_inconsistent` (the reductio) plus `v1_third_man_unsat` (Aristotle's proof, kept as a record); consistency models `separation_consistent` / `immanence_consistent`; a genuine regress on an inhabited structure (`regress_inhabited`, model on ℕ). `cave_wall_non_identifiability` is now two-dimensional (quarter-turn, QᵀQ = I, Q ≠ I: four distinct representations, one Gram matrix), with `orthogonal_preserves_inner` for every 2×2 orthogonal integer matrix and `sign_flip_non_identifiability` in ℤⁿ. `knn_alignment_depends_on_k` now varies integer k (k = 1: score 4/4; k = 2: score 5/8) on four items with strictly ordered distances; the old radius theorem is renamed `radius_neighbourhood_depends_on_r`. `empirical_vs_eternal_gap` is renamed `finite_sample_underdetermination`. Every theorem with hypotheses has an in-file witness; no theorem is vacuous. Colophon D grades all 37.
  - **Text.** *Parm.* 133a quoted and made the Stranger's verdict on the PRH (Aporia V). Archytas's Gödel report rewritten from the opened Schilpp p. 137 text: classes vs concepts, irreducibility to the "data", Russell's *Meaning and Truth* (1940), and the anti-constructivist frame. Xin Li 2026 (arXiv:2611.16182) engaged beside the cave wall. Aristotle's objections met in Plato's terms: separation (*Met.* M.9) answered with the instrument and the sail (*Parm.* 131a–c); the doctor (*Met.* Z.7, *NE* I.6) granted for making but not for the truth of the account (*Rep.* VII 527b); the kernel granted to be a πρός τι, with what follows pressed on both sides. Gröger's "Aristotelian view" re-filed in a new section with Shi et al.'s confound. Speusippus speaks once on the One. Duplicated Aporia VI clause removed. Colophon F records the changes.

## Lectures (lectures v1, 15 December 2026)

**Ten student lectures** by the Plato likeness on the lessons of the dialogue, written after v2.0. Each section is in Attic Greek first, then English. Each lecture has learning aims, the lecture, an elenchus with the students, exercises, and "what this lecture does not prove". The apparatus names the exact Lean theorems (28 of the 37) and credits the Gödel and Aristotle audits. 58 Burnet quotations are machine-verified ([`lectures/CITATIONS.md`](lectures/CITATIONS.md)).

> **Read online:** [Bilingual lectures](lectures/index.html) · [English-only lectures](lectures/english.html) · **Markdown:** [lectures/COURSE.md](lectures/COURSE.md) · [lectures/COURSE-english.md](lectures/COURSE-english.md)

## *Archytas, or On the Common Likeness*

A dialogue after the manner of Plato's *Parmenides*, on what is now called the **Platonic Representation Hypothesis**. It is written in the Attic Greek prose of the early-to-mid 4th century BC, with a faithful plain modern English translation beneath each section.

Written by the working likeness "Plato · 2 of Cups · Love" for Drew Arrowood, 11 December 2026 (America/New_York).

> **Read online:** [Bilingual edition (HTML)](index.html) · [English-only edition (HTML)](english.html)
> **PDF:** [Bilingual PDF](plato-prh-dialogue.pdf) · [English-only PDF](plato-prh-english.pdf)
> **English translation (Markdown):** [ENGLISH_TRANSLATION.md](ENGLISH_TRANSLATION.md) · **Bilingual text:** [COMPLETE_DIALOGUE.md](COMPLETE_DIALOGUE.md)

## Editions

| File | What it is |
|---|---|
| [`COMPLETE_DIALOGUE.md`](COMPLETE_DIALOGUE.md) | The complete bilingual text: Attic Greek first, English beneath each section, Lean excerpts inline, and a colophon with citation index. |
| [`ENGLISH_TRANSLATION.md`](ENGLISH_TRANSLATION.md) | Standalone English-only reading edition, extracted from `COMPLETE_DIALOGUE.md` by [`scripts/make_english.py`](scripts/make_english.py). It keeps every English speech verbatim and all Lean blocks. |
| [`index.html`](index.html), [`plato-prh-dialogue.html`](plato-prh-dialogue.html) | Typeset bilingual HTML with a sidebar table of contents. Greek, English, and Lean blocks are visually distinguished. |
| [`english.html`](english.html) | Typeset English-only HTML. |
| [`plato-prh-dialogue.pdf`](plato-prh-dialogue.pdf) | Bilingual PDF (A4, 100 pages). |
| [`plato-prh-english.pdf`](plato-prh-english.pdf) | English-only PDF (A4, 56 pages). |

## Length

Counted from the title through the end of the Epilogue (everything before the Colophon):

- v2: **17460 Greek words** and **22431 English words**.
- Burnet's *Parmenides* has **15,261 Greek words**, so v2 is about 114% of its length (v1: 15,433 Greek, 19,924 English).

A stale drafting note ("To be written in Phase 2") was removed from the Greek half at the end of Part I.

## Structure

The speakers are Speusippus (narrator), Xenocrates, the Eleatic Stranger (questioner), Theaetetus the geometer (answerer), and Archytas of Tarentum. All are grown men.

**Part I: the hypothesis examined (frame + six aporiai), mirroring *Parmenides* 126a–137c**
- §0 The frame · §1 The writing
- §2–§7 Aporiai I–VI: extent; whole or part (the sail); the Third Man; the νόημα; paradigm and likeness (the cave wall); the sample and what always is
- §8 The rescue of dialectic and the call to exercise

**Part II: the gymnastic exercise, mirroring *Parmenides* 137c–166c**
- Hypothesis I (137c–142a) and Hypothesis II (142b–155e), with subsections (a)–(h)
- The Instant, τὸ ἐξαίφνης (155e–157b)
- Hypotheses III–VIII (157b–166c)
- Epilogue, which has no counterpart in the *Parmenides*

[`OUTLINE.md`](OUTLINE.md) is the planning outline. `part1.md` and `part2.md` are the two halves that [`scripts/assemble.py`](scripts/assemble.py) joins into `COMPLETE_DIALOGUE.md`.

## Lean 4 verification

[`lean/PRH.lean`](lean/PRH.lean) (Part I, 27 theorems) and [`lean/PRH_Part2.lean`](lean/PRH_Part2.lean) (Part II, 10 theorems) use Lean 4.36.0 with the core library only.

```bash
lean lean/PRH.lean && lean lean/PRH_Part2.lean
```

Both files exit with code 0 and contain no `sorry` and no custom axioms. Together they prove **37 theorems** with **10 witness examples**; `#print axioms` output for every theorem is in the log, and the footprint is at most propext, Classical.choice, Quot.sound (Classical.choice in 10 theorems, listed in Note §5). Colophon D of the dialogue says, theorem by theorem, what each proves. The log is [`lean/VERIFY.log`](lean/VERIFY.log).

## Citation verification

Every Greek quotation of Plato in «…» was checked by script against John Burnet's Oxford Classical Text (PerseusDL `canonical-greekLit`). **v2: all 206 checked pieces match (0 failures).** The excerpts are kept in [`excerpts/`](excerpts/). The English renderings of Plato are the likeness's own.

## Modern reference

- Huh, M., Cheung, B., Wang, T., Isola, P. (2024). *The Platonic Representation Hypothesis*. ICML 2024, PMLR 235. [arXiv:2405.07987](https://arxiv.org/abs/2405.07987). See [`refs/HUH2024-VERIFIED.md`](refs/HUH2024-VERIFIED.md).
- Gödel, K. (1944). "Russell's Mathematical Logic", in Schilpp (ed.), *The Philosophy of Bertrand Russell*, p. 137 (opened for v2).
- Further 2026 follow-ups (Gröger et al., Shi et al., Koepke et al., Balestriero & LeCun, Xin Li) are listed in Colophon E, cited as summarized in the likeness's survey; those papers were not opened.
