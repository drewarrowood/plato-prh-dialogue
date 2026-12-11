# ΑΡΧΥΤΑΣ ἢ περὶ τοῦ κοινοῦ μιμήματος — *Archytas, or On the Common Likeness*
A dialogue on the Platonic Representation Hypothesis (Huh, Cheung, Wang, Isola, ICML 2024, PMLR 235), modelled on Burnet's *Parmenides* (OCT; TEI header date on the shelf file: 1910; `flat/tlg0059.tlg009.perseus-grc2.txt`).

## Target scale (measured 2026-12-11 on the shelf text)
Burnet *Parmenides* 126a–166c: **15,261 Greek words**, 201 Stephanus sections.
| Parmenides span | Content | Greek words | Our counterpart |
|---|---|---|---|
| 126a–127d | Frame (Cephalus, Antiphon, Pythodorus) | 364 | §0 Frame |
| 127d–130a | Zeno's book; Socrates' challenge | 841 | §1 Archytas reads the dream-writing |
| 130a–133a | Extent, whole/part (sail), Third Man, noēma, likeness regress | 1,072 | §§2–6 Aporiai I–V |
| 133a–135a | Greatest difficulty (separation, knowledge, god) | 712 | §7 Aporia VI |
| 135a–135d | Rescue of dialectic | 210 | §8 Rescue |
| 135d–137c | Gymnastic method; hypotheses; transition | 641 | §8 end / bridge to Part II |
| **126a–137c** | **Part I total** | **3,840** | **part1.md** |
| 137c–142b | Hyp. 1 | 1,840 | Part II H1 |
| 142b–155e | Hyp. 2 | 5,384 | Part II H2 |
| 155e–157b | "Third" (the instant, τὸ ἐξαίφνης) | 554 | Part II H2a |
| 157b–159b | Hyp. 3 | 775 | Part II H3 |
| 159b–160b | Hyp. 4 | 395 | Part II H4 |
| 160b–163b | Hyp. 5 | 1,233 | Part II H5 |
| 163b–164b | Hyp. 6 | 378 | Part II H6 |
| 164b–165e | Hyp. 7 | 587 | Part II H7 |
| 165e–166c | Hyp. 8 + conclusion | 275 | Part II H8 |
| **137c–166c** | **Part II total** | **11,421** | **part2.md (Phase 2)** |

## Persons (all adult men; MINORS RULE — no youths, boys, or children appear or are mentioned as speakers)
- **Speusippus** (ΣΠ), narrator of the frame, grown man, head of household in the Academy.
- **Xenocrates** (ΞΕΝ), frame listener, grown man.
- **The Eleatic Stranger** (ΞΕ — as in the *Sophist*; here elderly), in Parmenides' role: examiner.
- **Theaetetus** (ΘΕ), the geometer, presented explicitly as a grown man and established mathematician (not the youth of the *Theaetetus*), in young Socrates' role: proposer of the hypothesis.
- **Archytas of Tarentum** (ΑΡ), mathematician and mechanician, in Zeno's role: reader of the writing.
Dramatic device: the modern doctrine arrives as a **dream** ("ἄκουε δὴ ὄναρ ἀντὶ ὀνείρατος", *Tht.* 201d, verified) — so no Greek character pretends to know modern machine learning; anachronism is named, not hidden. Vocabulary gaps are named in brackets in the English (representation → μίμημα/ἀπεικασία; neural network → μηχανή, *gap*; kernel → μέτρον ὁμοιότητος; alignment → ὁμολογία/συμφωνία τῶν μέτρων; vector → ἀριθμῶν τάξις; Lean → ἀποδείξεως ὄργανον, *gap*).

## Part I — Examination of the hypothesis: the Six Aporiai (written: `part1.md`)
- **§0 Frame** (≈126a–127d). Xenocrates asks Speusippus for the logos; the dream device.
- **§1 The writing** (≈127d–128e). Archytas reads the dream-writing: machines fed on images and on written speech grow alike in how they measure likeness between things, the larger and the more-tasked the more; the three causes (many tasks, capacity, simplicity, Huh et al. §3); the cave named as the source of the word "Platonic"; the honest figure 0.16 (§6).
- **§2 Aporia I — Extent** (≈130b–e; borrow *Rep.* VI 509d–511e Divided Line). Of what is there a common likeness? Hair, mud, dirt; the special-purpose machines; different senses carry different information (eclipse; "freedom of speech").
- **§3 Aporia II — Whole and part, the sail** (≈131a–e). Is the common likeness whole in each machine, or does each have a part? Day vs sail; the cap set by the shared information.
- **§4 Aporia III — The Third Man** (≈132a–b) → **Lean `third_man_infinite_regress`**. A common likeness over the many likenesses yields another over all, without end.
- **§5 Aporia IV — The νόημα** (≈132b–c) → **Lean `noema_dilemma`, `horn_B_absurd`**. "Let it be only a thought in the machines."
- **§6 Aporia V — Paradigm and likeness; the cave wall** (≈132d–133a; *Rep.* VII 514a–515d; *Tht.* 191c–d wax) → **Lean `cave_wall_non_identifiability`**. Agreement of shadows does not identify what casts them.
- **§7 Aporia VI — The greatest: separation, sample, and what always is** (≈133b–134e; *Phaedo* 74a–75b; *Rep.* VII 527b; Gödel 1944 per `recent.md`; *Phdr.* 275d–e) → **Lean `empirical_vs_eternal_gap`**.
- **§8 The rescue and the call to exercise** (≈135a–137c; *Phaedo* 99d–100c; *Meno* 81c–d; *Phdr.* 265d–266b; *Rep.* VII 518c–d) → **Lean `dialectic_hypothesis_rescue`, `hypothesis_underdetermines_world`**. Transition to the gymnastic exercise.

## Part II — The Gymnastic Exercise (Phase 2: `part2.md`)
Eight hypotheses on "εἰ ἓν ἔστι τὸ κοινὸν μίμημα / εἰ μὴ ἔστιν" (If the common likeness is one / is not), each examined for itself and for the others (the machines), in proportion to 137c–166c:
H1 (one, taken strictly: no part, no likeness, not even knowable — the unconditioned limit, no kernel at all); H2 (one that *is*: has parts, many-and-one, like and unlike — the empirical hypothesis with all its pairs); H2a (τὸ ἐξαίφνης: the instant of training where alignment "jumps"); H3–H4 (what follows for the machines if it is one); H5–H6 (if it is not one: the "Aristotelian" / local-structure-only readings, Gröger et al. 2026, Koepke et al. 2026, per `recent.md`); H7–H8 (if it is not: the machines appear to align and do not — the null-calibrated shadows). Closing formula mirroring 166c.
Phase 2 deliverables: `part2.md`, compiled `ARCHYTAS.md` (frame + Part I + Part II), re-run of `lean/PRH.lean`, final word counts against 15,261.
