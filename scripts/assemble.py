import re
p1=open('part1.md').read().split('\n')
# drop the part-1 title block (first 3 non-empty header lines incl. italic note) and the trailing placeholder
i=0
while not p1[i].startswith('*A dialogue'): i+=1
body1='\n'.join(p1[i+1:])
body1=re.sub(r'\n\*\[Part II — the gymnastic exercise.*?\]\*\s*$','\n',body1,flags=re.S)
p2=open('part2.md').read()
head='''# ΑΡΧΥΤΑΣ ἢ περὶ τοῦ κοινοῦ μιμήματος
## *Archytas, or On the Common Likeness*
### A dialogue after the manner of Plato's *Parmenides*, on the "Platonic Representation Hypothesis"

*Written by the working likeness "Plato · 2 of Cups · Love" for Drew Arrowood, 11 December 2026 (America/New_York). Attic Greek first, plain modern English beneath each section.*

---

## Τὰ τοῦ διαλόγου πρόσωπα — Persons of the dialogue (all adults)

- **ΣΠΕΥΣΙΠΠΟΣ (Speusippus)**, Plato's nephew and successor at the Academy, grown man; narrator.
- **ΞΕΝΟΚΡΑΤΗΣ (Xenocrates)**, grown member of the Academy; the listener in the frame.
- **ΞΕΝΟΣ ἘΛΕΑΤΗΣ (the Eleatic Stranger)**, an old man; questioner (after *Sophist* / *Statesman*; here in Parmenides' role).
- **ΘΕΑΙΤΗΤΟΣ (Theaetetus)**, a grown geometer, not the boy of the *Theaetetus* frame; answerer; he dreams the doctrine.
- **ἈΡΧΥΤΑΣ (Archytas)** of Tarentum, grown mathematician and statesman; reports the "writing" and the instrument.

No minor speaks or is spoken of. Nothing sexual appears.

## Note on sources, gaps, and verification

1. **Plato.** Every Greek passage of Plato in «…» is copied from John Burnet's Oxford Classical Text (*Platonis Opera*, 1900–1915, PerseusDL canonical-greekLit) on the shelf at `/workspace/aristotle-sources/plato/flat/`, and every one was checked by script (see Colophon). The English renderings of these quotations are the likeness's own, not any 20th-century copyrighted translation. Sentences the speakers make up are given in “…”, never in «…». Verbatim excerpts kept in `excerpts/`.
2. **Disputed works.** The *Seventh Letter* and *Epinomis* are not quoted. Diogenes Laertius III is not relied on.
3. **The modern writing.** M. Huh, B. Cheung, T. Wang, P. Isola, "The Platonic Representation Hypothesis", ICML 2024 (PMLR 235), arXiv:2405.07987, opened and checked in `refs/` (`HUH2024-VERIFIED.md`). Follow-up studies and Gödel's 1944 standard are cited as summarized in `/workspace/plato-seed/recent.md`; Schilpp 1944 itself was not opened.
4. **Gaps.** Attic has no words for neural network, vector, kernel, alignment, modality, statistical limit, proof assistant. These are met with Plato's words (μηχανή, ἀριθμῶν τάξις, μέτρον ὁμοιότητος, ὁμολογία, αἴσθησις, πέρας τοῦ πλήθους, ὄργανον ἀποδείξεως), and the English marks each gap in square brackets. No archaism is coined.
5. **Lean.** `lean/PRH.lean` (Part I) and `lean/PRH_Part2.lean` (Part II), Lean 4.36.0, core library only: both compile with exit 0, contain no `sorry`, and declare no axioms; `#print axioms` reports only the kernel's standard `propext` / `Quot.sound` (or none). Log: `lean/VERIFY.log`. The instrument checks what follows from hypotheses; it never proves the hypotheses, and the speakers say so.
6. **Rules kept.** Plato is not made a modern set theorist, and Gödel is not made his pupil (Rule 7). The Forms are exposed to the Third Man and the other aporiai of *Parm.* 130a–135c rather than shielded (Rule 8). Written speech is called a reminder, not living dialectic (*Phdr.* 275d–e; Rule 1).

---

# Μέρος πρῶτον — Part I: the hypothesis examined (the six aporiai)
'''
idx_quotes=[]
full=head+body1+'\n\n---\n\n'+p2
for m in re.finditer(r'«([^»]*[\u0370-\u03ff\u1f00-\u1fff][^»]*)»\s*(\(([^)]{1,60})\))?',full):
    idx_quotes.append((m.group(1)[:70], m.group(3) or '(locus given in sentence)'))
lean=[l.split()[1] for l in (open('lean/PRH.lean').read()+open('lean/PRH_Part2.lean').read()).split('\n') if l.startswith('theorem ')]
col='\n\n---\n\n# Κολοφών — Colophon and Citation Index\n\n## A. Greek quotations of Plato (Burnet OCT), in order of appearance\n\n'
col+='\n'.join(f'{k+1}. «{q}{"…" if len(q)==70 else ""}» — {l}' for k,(q,l) in enumerate(idx_quotes))
col+='\n\n## B. Structure against the *Parmenides* (Burnet)\n\nPart I mirrors 126a–137c (frame, the young Socrates\' Forms, the aporiai of 130a–135c, the call to gymnastic 135c–137c). Part II mirrors 137c–166c (Hypothesis II expanded with sections (e)–(h) on 143a–144e, 145e–146a, 148d–149d, 151e–155c): Hypothesis I (137c–142a), II (142b–155e), the Instant (155e–157b), III (157b–159b), IV (159b–160b), V (160b–163b), VI (163b–164b), VII (164b–165e), VIII (165e–166c), and an Epilogue with no counterpart in Plato (the *Parmenides* ends at 166c).\n\n## C. Other Platonic loci used\n\n*Theaetetus* 201d (dream); *Meno* 81c–d; *Phaedo* 74a–75c, 99d–101a; *Phaedrus* 265d–266c, 275d–276a; *Republic* VI 509d–511e; VII 514a–518d, 527b, 528b; X 602c–603a.\n\n## D. Lean theorems (all verified)\n\n'+'\n'.join(f'- `{t}`' for t in lean)
col+='\n\n## E. Modern reference\n\nHuh, M., Cheung, B., Wang, T., Isola, P. (2024). *The Platonic Representation Hypothesis*. Proceedings of the 41st International Conference on Machine Learning, PMLR 235. arXiv:2405.07987.\n'
open('COMPLETE_DIALOGUE.md','w').write(full+col)
print(len(idx_quotes),len(lean))
