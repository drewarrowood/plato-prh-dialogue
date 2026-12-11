# Ἀρχύτας ἢ περὶ τοῦ κοινοῦ μιμήματος
## Editions & Witness Audits

- **Preserved first edition (`v1-initial`):** Tag [`v1-initial`](https://github.com/drewarrowood/plato-prh-dialogue/tree/v1-initial) (commit `53b823f`) preserves the original dialogue, HTML, PDFs, and Lean 4 proofs intact before any witness-driven revisions.
- **Audit 1 — Kurt Gödel (2026-12-11, revisions suggested):** Full audit in [`responses/2026-12-11-godel.html`](responses/2026-12-11-godel.html) (HTML) and [`responses/2026-12-11-godel.md`](responses/2026-12-11-godel.md) (Markdown); four-lecture English exposition for Einstein in [`responses/2026-12-11-godel-lectures.html`](responses/2026-12-11-godel-lectures.html) ([Markdown](responses/2026-12-11-godel-lectures.md)). Gödel recompiled both Lean files cleanly (23 theorems, zero `sorry`) and flagged four revisions for a future v2:
  1. Open the primary Schilpp 1944 p. 137 text (*Russell's Mathematical Logic*) to restore the *classes* vs. *concepts* split, the irreducibility-to-sense-data clause, and the Russell (1940) foil.
  2. Tighten `cave_wall_non_identifiability` beyond 1-D sign-flip (toward O(d) / Gram-matrix non-identifiability) or narrow Aporia V's prose, and engage Xin Li's 2026 JEPA vacuity (`arXiv:2611.16182`).
  3. Narrow `empirical_vs_eternal_gap`'s framing and note its use of `Classical.choice` in Note §5.
  4. Fix a duplicated "as recorded in `recent.md` §C" clause in English Aporia VI.
- **Audit 2 — Aristotle:** Sent for review (in progress).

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
| [`ENGLISH_TRANSLATION.md`](ENGLISH_TRANSLATION.md) | Standalone English-only reading edition, extracted from `COMPLETE_DIALOGUE.md` by [`scripts/make_english.py`](scripts/make_english.py). It keeps all 544 English speeches verbatim and all 11 Lean blocks. |
| [`index.html`](index.html), [`plato-prh-dialogue.html`](plato-prh-dialogue.html) | Typeset bilingual HTML with a sidebar table of contents. Greek, English, and Lean blocks are visually distinguished. |
| [`english.html`](english.html) | Typeset English-only HTML. |
| [`plato-prh-dialogue.pdf`](plato-prh-dialogue.pdf) | Bilingual PDF (A4, 89 pages). |
| [`plato-prh-english.pdf`](plato-prh-english.pdf) | English-only PDF (A4, 48 pages). |

## Length

Counted from the title through the end of the Epilogue (everything before the Colophon):

- **15,433 Greek words** and **19,924 English words**.
- Burnet's *Parmenides* has **15,261 Greek words**, so this dialogue is about 101% of its length.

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

[`lean/PRH.lean`](lean/PRH.lean) (Part I, 14 theorems) and [`lean/PRH_Part2.lean`](lean/PRH_Part2.lean) (Part II, 9 theorems) use Lean 4.36.0 with the core library only.

```bash
lean lean/PRH.lean && lean lean/PRH_Part2.lean
```

Both files exit with code 0 and contain no `sorry` and no custom axioms. Together they prove **23 theorems**. The log is [`lean/VERIFY.log`](lean/VERIFY.log).

## Citation verification

Every Greek quotation of Plato in «…» was checked by script against John Burnet's Oxford Classical Text (PerseusDL `canonical-greekLit`). **All 196 occurrences (97 distinct passages) match.** The excerpts are kept in [`excerpts/`](excerpts/). The English renderings of Plato are the likeness's own.

## Modern reference

- Huh, M., Cheung, B., Wang, T., Isola, P. (2024). *The Platonic Representation Hypothesis*. ICML 2024, PMLR 235. [arXiv:2405.07987](https://arxiv.org/abs/2405.07987). See [`refs/HUH2024-VERIFIED.md`](refs/HUH2024-VERIFIED.md).
- Gödel's 1944 standard for mathematical objects is used as a point of comparison.
