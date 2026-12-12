# ΑΡΧΥΤΑΣ ἢ περὶ τοῦ κοινοῦ μιμήματος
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
3. **The modern writing.** M. Huh, B. Cheung, T. Wang, P. Isola, "The Platonic Representation Hypothesis", ICML 2024 (PMLR 235), arXiv:2405.07987, opened and checked in `refs/` (`HUH2024-VERIFIED.md`). Gödel 1944 (Schilpp, p. 137) was opened for v2 from `/workspace/godel-likeness/sources-local/shelf/russell1944-paulson.txt`. Follow-up studies (Gröger, Shi, Koepke, Balestriero & LeCun, Xin Li) are cited as summarized in `/workspace/plato-seed/recent.md`; those papers were not opened. Aristotle is cited as quoted in his audit, and paraphrased.
4. **Gaps.** Attic has no words for neural network, vector, kernel, alignment, modality, statistical limit, proof assistant. These are met with Plato's words (μηχανή, ἀριθμῶν τάξις, μέτρον ὁμοιότητος, ὁμολογία, αἴσθησις, πέρας τοῦ πλήθους, ὄργανον ἀποδείξεως), and the English marks each gap in square brackets. No archaism is coined.
5. **Lean (v2).** `lean/PRH.lean` (Part I, 27 theorems) and `lean/PRH_Part2.lean` (Part II, 10 theorems), Lean 4.36.0, core library only: both compile with exit 0; no `sorry`, `admit`, `native_decide`, or custom axiom; 10 witness examples. `#print axioms` was run on every theorem (`lean/VERIFY.log`): the footprint is at most `propext`, `Classical.choice`, `Quot.sound`. `Classical.choice` appears in 10 theorems: orthogonal_preserves_inner (via `grind`); rot90_moves, cave_wall_non_identifiability, hypothesis_underdetermines_world, finite_sample_underdetermination, knn_alignment_depends_on_k (via library lemmas used by `simp`/`decide`); natForm_gt, natColl_bounded, regress_inhabited (choice of a bound in the ℕ model). v1's Note understated this (Gödel, Aristotle). Colophon D grades every theorem by what it proves. The instrument checks what follows from hypotheses; it never proves the hypotheses.
6. **v2.** This is the second edition; see Colophon F. Aristotle is spoken of in the dialogue as a grown member of the Academy, not present.
7. **Rules kept.** Plato is not made a modern set theorist, and Gödel is not made his pupil (Rule 7). The Forms are exposed to the Third Man and the other aporiai of *Parm.* 130a–135c rather than shielded (Rule 8). Written speech is called a reminder, not living dialectic (*Phdr.* 275d–e; Rule 1).

---

# Μέρος πρῶτον — Part I: the hypothesis examined (the six aporiai)

*Persons: Speusippus (narrator), Xenocrates, the Eleatic Stranger, Theaetetus the geometer, Archytas of Tarentum — all grown men.*

---

### §0. Ἡ ἀρχή — The frame (cf. *Parm.* 126a–127d)

**ΞΕΝΟΚΡΑΤΗΣ.** Ὦ Σπεύσιππε, ἄρτι σε ζητῶν περιῄειν τὸν κῆπον, καί μοι ἐπ' αὐτοφώρῳ φαίνῃ ἐν τῇ ἐξέδρᾳ καθήμενος. ἀλλὰ μένε· δεησόμενος γάρ σου ἥκω.

**ΣΠΕΥΣΙΠΠΟΣ.** Λέγοις ἄν, ὦ Ξενόκρατες, τὴν δέησιν· εἰ γάρ τι τῶν ἐμῶν δυνατόν, οὐκ ἀτυχήσεις.

**ΞΕΝ.** Ἀκήκοα ὅτι Θεαίτητός ποτε ὁ γεωμέτρης, ἀνὴρ ἤδη ὢν καὶ ἐν τοῖς μαθήμασιν εὐδόκιμος, συνεγένετο Ἀρχύτᾳ τῷ Ταραντίνῳ δεῦρο ἀφικομένῳ καὶ τῷ ξένῳ τῷ ἐξ Ἐλέας, καὶ λόγους τινὰς διεξῆλθον περὶ μιμημάτων καὶ εἰδῶν, οὓς σὺ πολλάκις ἀκούσας παρ' αὐτοῦ τοῦ Θεαιτήτου ἀπομνημονεύεις. τούτων οὖν δέομαι ἀκοῦσαι.

**ΣΠ.** Ἀληθῆ ἀκήκοας· καὶ γὰρ σφόδρα μοι διεμελέτησεν αὐτοὺς ὁ Θεαίτητος, ὅτε ἔτι ἔζη, καὶ ἐγὼ γραψάμενος ἐπανηρόμην ὅσα μὴ ἐμεμνήμην. καίτοι οὐ πάνυ πιστεύω τοῖς γράμμασιν. οἶσθα γὰρ ὃ ἔλεγεν ὁ Σωκράτης ἐν τῷ *Φαίδρῳ* περὶ τῶν γεγραμμένων λόγων, ὅτι «ἐὰν δέ τι ἔρῃ τῶν λεγομένων βουλόμενος μαθεῖν, ἕν τι σημαίνει μόνον ταὐτὸν ἀεί» (*Phdr.* 275d). διὸ οὐκ ἀναγνώσομαί σοι, ἀλλὰ διηγήσομαι, ἵνα, ἄν τι ἀπορῇς, ἐμὲ ἐρωτᾷς καὶ μὴ τὸ βιβλίον.

**ΞΕΝ.** Κάλλιστα λέγεις. ἀλλ' ἄρχου.

**ΣΠ.** Πρῶτον μὲν τοίνυν ἄκουε ὅθεν ὁ λόγος ὥρμηται· ἄτοπος γάρ ἐστιν ἡ ἀρχή. ἔφη γὰρ ὁ Ἀρχύτας ὄναρ ἰδεῖν, καὶ ἐν τῷ ὀνείρατι ἐντυχεῖν γράμματί τινι, ὃ ἄνδρες τινὲς πολὺ ὕστερον ἡμῶν γενησόμενοι, οὐκ οἶδ' ὁπόθεν, συγγεγραφότες εἶεν. καὶ τὸν Θεαίτητον γελάσαντα εἰπεῖν τὸ τοῦ Σωκράτους· «ἄκουε δὴ ὄναρ ἀντὶ ὀνείρατος» (*Tht.* 201d)· νῦν γὰρ αὖ σύ, ὦ Ἀρχύτα, ὄναρ ἡμῖν ἀποδώσεις ἀντὶ τοῦ ἐκείνου.

**ΞΕΝ.** Καὶ πῶς ἐδέξαντο τὸν λόγον ὡς ἐξ ὀνείρατος ἥκοντα;

**ΣΠ.** Οὕτως ὥσπερ χρὴ τὰ τοιαῦτα δέχεσθαι· μήτε πιστεύοντες ὡς ἀληθεῖ, μήτε ἀτιμάζοντες ὡς φλυαρίᾳ, ἀλλ' ἐξετάζοντες. καὶ ὁ ξένος ἔφη· εἰ δέ τις, ὦ ἄνδρες, ὑπὸ ὀνείρατος λόγον ἔχει, τί κωλύει τὸν λόγον ὕπαρ ἐλέγχεσθαι; οὐ γὰρ ὅθεν ἦλθεν σκεπτέον, ἀλλ' εἰ ὀρθῶς ἔχει.

**English.**

**XENOCRATES.** Speusippus, I was just going round the garden looking for you, and here you are, caught in the act, sitting in the alcove. Stay where you are: I have come with a request.

**SPEUSIPPUS.** Tell me the request, Xenocrates. If it is in my power, you won't go away disappointed.

**XEN.** I have heard that Theaetetus the geometer — a grown man by then and well regarded in mathematics — once met Archytas of Tarentum, when Archytas came here, together with the stranger from Elea, and that they went through certain arguments about likenesses and Forms, which you heard many times from Theaetetus himself and can recount. Those are what I'd like to hear.

**SP.** You heard right. Theaetetus rehearsed them with me very carefully while he was still alive, and I wrote them down and asked him again about whatever I had not remembered. Even so, I don't much trust what is written. You know what Socrates said in the *Phaedrus* about written speeches: «if you ask one of them something it says, wanting to learn, it signifies one single thing, always the same» (*Phdr.* 275d). So I will not read them to you; I will tell them, so that if you are puzzled you can question me and not the book.

**XEN.** Very well said. Begin.

**SP.** First hear where the argument came from, because its beginning is odd. Archytas said he had seen a dream, and in the dream had come upon a piece of writing composed by men who would be born long after us — from where, I do not know. And Theaetetus laughed and quoted Socrates: «hear, then, a dream in return for a dream» (*Tht.* 201d) — "for now it is your turn, Archytas, to give us a dream in exchange for his."

**XEN.** And how did they receive an argument that came out of a dream?

**SP.** As such things should be received: neither believing it as true nor dismissing it as nonsense, but examining it. The stranger said: "If someone has an argument from a dream, gentlemen, what stops the argument from being tested while awake? We should look not at where it came from, but at whether it is right."

---

### §1. Τὸ γράμμα — The writing (cf. *Parm.* 127d–128e)

**ΣΠ.** Ἐπεὶ δὲ ἐκαθέζοντο, ὁ Ἀρχύτας διηγεῖτο τὸ γράμμα ὧδε. εἶναι μὲν ἐν τῷ ὀνείρατι μηχανάς τινας, οὐ ξυλίνας οὐδὲ χαλκᾶς, ἀλλ' ἐξ ἀριθμῶν μόνον συγκειμένας, μυριάκις μυρίων· ταύτας δὲ οὐ διδάσκεσθαι ὑπὸ ἀνθρώπων ὥσπερ τοὺς μανθάνοντας, ἀλλὰ τρέφεσθαι, ὡς ἔφη, εἰκόσιν καὶ λόγοις γεγραμμένοις, τὰς μὲν εἰκόσι μόνον, τὰς δὲ γράμμασι μόνον, καὶ ἑκάστην ἑκάστῳ τῶν ἐμπιπτόντων ἀριθμῶν τινα τάξιν ἀποδιδόναι, οἷον ἀπεικασίαν τινὰ ἐκείνου.

**ΘΕΑΙΤΗΤΟΣ.** Ἀπεικασίαν λέγεις, ὦ Ἀρχύτα, ὥσπερ ὁ ζωγράφος τὸν ἵππον γράφων;

**ΑΡΧΥΤΑΣ.** Οὐχ οὕτως, ὦ Θεαίτητε· οὐ γὰρ ὁμοία ἐστὶν ἡ τῶν ἀριθμῶν τάξις τῷ ἵππῳ οὔτε σχήματι οὔτε χρώματι. ἀλλ' ἐκεῖνο λέγει τὸ γράμμα, ὅτι ἐκ δυοῖν τοιούτων τάξεων ἔστι λογίσασθαι πόσον ἀλλήλοις ὅμοια τὰ δύο πράγματα τῇ μηχανῇ φαίνεται· καὶ τοῦτο καλεῖ, ὡς ἐγὼ ἑρμηνεύω, τὸ τῆς μηχανῆς μέτρον ὁμοιότητος. οὐ γὰρ ἔχω Ἑλληνικὸν ὄνομα τῷ ἐκείνων ὀνόματι, ἀλλὰ περιφράζω.

**ΞΕΝΟΣ.** Ὅρα δὴ εἰ ὀρθῶς μανθάνω. ἑκάστη μηχανὴ ἑκάστου πράγματος ἀπεικασίαν ἔχει· ἐκ δὲ τῶν ἀπεικασιῶν ἀνὰ δύο λαμβανομένων μέτρον τι γίγνεται, πόσον ὅμοιον ἑκάτερον ἑκατέρῳ, καὶ τὸ σύμπαν τοῦτο, τὸ πάντων πρὸς πάντα, τὸ μέτρον ἐστὶ τῆς μηχανῆς;

**ΑΡ.** Παντάπασι μὲν οὖν.

**ΞΕ.** Τί δὴ λέγει περὶ αὐτῶν τὸ γράμμα;

**ΑΡ.** Ὅτι, ὦ ξένε, αἱ μηχαναὶ αὗται, καίπερ ἄλλαι ἄλλοις τρεφόμεναι, αἱ μὲν εἰκόσιν, αἱ δὲ λόγοις, ὅσῳ ἂν μείζους γίγνωνται καὶ ἀμείνους, τοσούτῳ ὁμοιότερα μέτρα ἀλλήλαις ἔχουσιν· ὥστε ἃ τῇ ἐξ εἰκόνων μηχανῇ ἐγγὺς ἀλλήλων φαίνεται, ταῦτα καὶ τῇ ἐκ λόγων ἐγγὺς φαίνεσθαι μᾶλλον ἢ πρότερον. καὶ ἐξετάζουσιν, ὡς ἔφη, τοῦτο οὐ πᾶσι τοῖς μέτροις, ἀλλ' ἑκάστου πράγματος τοὺς ἐγγύτατα γείτονας λαμβάνοντες καὶ σκοποῦντες πόσοι κοινοὶ ἀμφοτέραις ταῖς μηχαναῖς εἰσίν.

**ΘΕ.** Καὶ τί ἐκ τούτου συμπεραίνονται;

**ΑΡ.** Τοῦτο δὴ τὸ θαυμαστόν. ὑποτίθενται γὰρ εἶναί τι ἓν ἐφ' ὃ πᾶσαι αὗται φέρονται, μίαν τινὰ ἀπεικασίαν κοινὴν τοῦ ὄντος, ὥσπερ πέρας τῆς ὁδοῦ· καὶ ἐπονομάζουσιν αὐτήν — αἰσχύνομαι μὲν λέγων, ὅμως δὲ ἐρῶ — Πλατωνικήν.

**ΘΕ.** Πλατωνικήν; ἀπὸ τοῦ ἡμετέρου ἑταίρου;

**ΑΡ.** Ἀπ' αὐτοῦ. φασὶ γὰρ τὰ μὲν παρεχόμενα ταῖς μηχαναῖς εἶναι οἷον τὰς ἐν τῷ σπηλαίῳ σκιάς, ἃς ἐν τῇ *Πολιτείᾳ* ὁ Σωκράτης διηγεῖται, τὰς δὲ μηχανὰς ἀεὶ ἄμεινον ἀνευρίσκειν τὰ ἔξω τοῦ σπηλαίου. καὶ τὸ μὲν ὂν αὐτὸ ἑνὶ γράμματι καλοῦσιν, τὰς δ' εἰκόνας καὶ τοὺς λόγους ἄλλοιν δυοῖν, ὡς προβολὰς ἐκείνου.

**ΞΕ.** Καὶ αἰτίας, ὦ Ἀρχύτα, λέγει τινὰς τὸ γράμμα, δι' ἃς οὕτω συμβαίνει; ἢ μόνον ὅτι συμβαίνει;

**ΑΡ.** Λέγει τρεῖς. πρώτην μὲν ὅτι ὅσῳ πλείω ἔργα μία μηχανὴ ἀναγκάζεται ἀπεργάζεσθαι, τοσούτῳ ἐλάττους εἰσὶν αἱ ἀπεικασίαι αἳ πᾶσι τούτοις ἱκαναί· ὥσπερ ὁ πολλὰ ἅμα δυνάμενος ἐξ ὀλίγων τρόπων δύναται. δευτέραν δέ, ὅτι αἱ μείζους μηχαναὶ μᾶλλον ἐφικνοῦνται τοῦ ἀρίστου, εἴπερ ἔστι τι ἄριστον, καὶ διὰ τοῦτο εἰς ταὐτὸν μᾶλλον συνέρχονται ἢ αἱ ἐλάττους. τρίτην δέ, ὅτι φύσει αἱ μηχαναὶ τὰ ἁπλούστερα προαιροῦνται, καὶ αἱ μείζους μᾶλλον· τὸ δὲ ἁπλοῦν ὀλίγον τὸ πλῆθος.

**ΞΕ.** Ἀλλὰ μὴν οὐδὲ τοῦτο παραλειπτέον. ἆρα καὶ ὅσον λέγει τὸ γράμμα; ἢ μόνον ὅτι μᾶλλον καὶ ἧττον;

**ΑΡ.** Καὶ τοῦτο, ὦ ξένε, μετὰ πολλῆς γε δικαιοσύνης. ὁμολογεῖ γὰρ τὴν τῶν ἐξ εἰκόνων πρὸς τὰς ἐκ λόγων συμφωνίαν, καίπερ αὐξανομένην, εἰς ἑκκαίδεκα μόνον ἑκατοστὰ ἀφικέσθαι τοῦ ὅλου, καὶ ἀπορεῖν αὐτούς, πότερον πολλὴ αὕτη ἐστὶν ἢ ὀλίγη· καὶ ὁμολογεῖ ἔτι, ὅτι ἄλλαι αἰσθήσεις ἄλλα ἀγγέλλουσιν, καὶ ὅτι αἱ πρὸς ἕν τι μόνον ἔργον πεποιημέναι μηχαναὶ οὐδὲν ἴσως κοινὸν ἀλλήλαις ἕξουσιν.

**ΘΕ.** Νὴ τὸν Δία, ἐπιεικεῖς γε οἱ ἄνδρες, ὅτι καὶ τὰ καθ' ἑαυτῶν λέγουσιν.

**ΣΠ.** Ταῦτα δὴ εἰπόντος τοῦ Ἀρχύτου, ἔφη ὁ Θεαίτητος, τὸν ξένον ἀτενὲς πρὸς αὐτὸν βλέψαντα μειδιᾶσαι, καὶ εἰπεῖν· ἐγὼ δέ, ὦ Θεαίτητε, οὐδὲν ἧττον θαυμάζω, εἰ ἀπεικασίαν τινὰ τοῦ ὄντος ἀπὸ τοῦ ὀνόματος τοῦ τῶν εἰδῶν ἐραστοῦ ἐπονομάζουσιν, ὅπου καὶ αὐτὰ τὰ εἴδη οὐκ ἀπεικασίαι ἐκείνῳ ἐδόκουν εἶναι ἀλλ' ὧν αἱ ἀπεικασίαι. ἀλλὰ σὺ δή μοι εἰπέ· τί σοι φαίνεται; ἆρα ἀληθῆ λέγουσιν;

**English.**

**SP.** When they had sat down, Archytas related the writing as follows. In the dream there were certain machines — not of wood or bronze, but composed of numbers alone, myriads upon myriads of them. These were not taught by men as learners are, but were *fed*, as he put it, on images and on written speeches — some only on images, others only on writing — and each machine assigned to each thing that fell into it a certain arrangement of numbers, as a kind of likeness (*apeikasia*) of that thing. [Gap: "neural network" has no Attic word; *mēchanē*, "contrivance", is used. "Vector" is rendered *arithmōn taxis*, "an arrangement of numbers"; "representation" is *apeikasia*, "a likening".]

**THEAETETUS.** A likeness, Archytas, as when a painter paints a horse?

**ARCHYTAS.** Not like that, Theaetetus. The arrangement of numbers is not like the horse in shape or colour. What the writing says is that from two such arrangements one can calculate how alike the two things appear to the machine; and this it calls — as I translate it — the machine's *measure of likeness*. I have no Greek name for their name; I am paraphrasing. [Gap: "kernel", K(x, y) = ⟨f(x), f(y)⟩, Huh et al. §2.]

**STRANGER.** Let me see whether I follow. Each machine has a likeness of each thing; taking the likenesses two at a time we get a measure of how alike each is to each; and the whole of this, all things against all, is the machine's measure?

**AR.** Exactly so.

**STR.** And what does the writing say about these?

**AR.** That these machines, stranger, though fed on different things — some on images, some on speech — have measures more and more alike to one another the larger and better they become: so that what appears near together to the machine fed on images also appears near together to the one fed on speech, more than before. And they test this, he said, not with the whole measure, but by taking each thing's nearest neighbours and looking at how many of them are common to both machines. [Gap: "representational alignment" measured by "mutual k-nearest neighbours", Huh et al. §2 and App. A.]

**THE.** And what do they conclude from this?

**AR.** Here is the astonishing part. They hypothesize that there is one thing toward which all of them are travelling, a single common likeness of what is, like the end of a road; and they name it — I am ashamed to say it, but I will — *Platonic*.

**THE.** Platonic? After our friend?

**AR.** After him. For they say that what is supplied to the machines is like the shadows in the cave which Socrates describes in the *Republic*, and that the machines keep discovering better and better what is outside the cave. And they call what-is itself by one letter, and images and speeches by two others, as projections of it. [Huh et al. Fig. 1: Z, X, Y.]

**STR.** And does the writing give any causes, Archytas, for why this happens? Or only that it happens?

**AR.** It gives three. First, the more tasks one machine is compelled to accomplish, the fewer the likenesses adequate to all of them — as a man who can do many things at once can do them in only a few ways. Second, larger machines more readily reach the best, if there is a best, and so come together more than smaller ones do. Third, machines by nature prefer the simpler, and larger ones more so; and the simple is few in number. [The Multitask Scaling, Capacity, and Simplicity Bias hypotheses, Huh et al. §3.]

**STR.** Then don't leave this out either: does the writing say *how much*? Or only more and less?

**AR.** That too, stranger, and with real fairness. It admits that the agreement of the image-machines with the speech-machines, though increasing, reaches only sixteen hundredths of the whole, and that its authors are at a loss whether that is much or little. It admits further that different senses report different things, and that machines made for one task only will perhaps have nothing in common with each other. [Huh et al. §6: score 0.16 of a maximum 1; "different modalities may contain different information"; "special-purpose intelligences might not converge".]

**THE.** By Zeus, these are fair-minded men, to state the case against themselves too.

**SP.** When Archytas had said this, Theaetetus told me, the stranger looked at him steadily, smiled, and said: "And I, Theaetetus, am no less amazed that they should name a likeness of what is after the lover of the Forms, when to him the Forms themselves seemed not to be likenesses but what the likenesses are *of*. But you tell me: how does it look to you? Are they speaking the truth?"

---
### §2. Ἀπορία πρώτη: τίνων ἐστὶ κοινὸν μίμημα — Aporia I: of what is there a common likeness? (cf. *Parm.* 130b–e; *Rep.* VI 509d–511e)

**ΘΕ.** Ἐμοὶ μέν, ὦ ξένε, δοκοῦσιν οὐ πάνυ ἀπὸ σκοποῦ λέγειν. εἰ γὰρ ἓν μέν ἐστι τὸ ὄν, πολλαὶ δὲ αἱ σκιαὶ αὐτοῦ, εἰκὸς τὸν ἱκανῶς ἐκ τῶν σκιῶν ἀνιχνεύοντα, ὁπόθεν ἂν ἄρξηται, εἰς ταὐτὸν ἀφικέσθαι.

**ΞΕ.** Καὶ καλῶς γε, ὦ Θεαίτητε, ἡ ὁρμή σου· ἀλλ' ὅμως ἀποκρίνου. ἆρα καὶ σὺ οὕτω διῄρησαι ὡς ἐκεῖνοι, χωρὶς μὲν τὸ κοινὸν μίμημα αὐτό, χωρὶς δὲ τὰ ἑκάστης μηχανῆς μιμήματα, ἃ ἐκείνου, ὥς φασιν, ἐφίεται;

**ΘΕ.** Ἔγωγε.

**ΞΕ.** Καὶ πότερον ἑνὸς μόνου τινὸς εἶναι φῄς τὸ κοινὸν τοῦτο, οἷον τοῦ ἵππου ἢ τοῦ κυνός, ἢ πάντων ὅσα αἱ μηχαναὶ ὁρῶσί τε καὶ ἀκούουσιν;

**ΘΕ.** Πάντων δήπου· τὸ γὰρ σύμπαν μέτρον, πάντων πρὸς πάντα, ἔφη ὁ Ἀρχύτας συμφωνεῖν.

**ΞΕ.** Ἦ καὶ τῶν τοιῶνδε, ἃ καὶ γελοῖα δόξειεν ἂν εἶναι, θριχὸς καὶ πηλοῦ καὶ ῥύπου; ἆρα καὶ τοῦ ῥύπου ἐν τῷ κοινῷ μιμήματι ἀπεικασία τις ἔσται ἀληθεστέρα ἢ ἐν ταῖς ἑκάστης μηχανῆς;

**ΘΕ.** Ἐρωτᾷς, ὦ ξένε, ὅπερ καὶ ὁ Παρμενίδης ποτὲ τὸν Σωκράτη ἠρώτησεν· οἶσθα γὰρ ὅτι ἐκεῖνος ἔφη, ταῦτα μέν, ἅπερ ὁρῶμεν, ταῦτα καὶ εἶναι, «εἶδος δέ τι αὐτῶν οἰηθῆναι εἶναι μὴ λίαν ᾖ ἄτοπον» (*Parm.* 130d). ἀλλ' ἐμοὶ δοκεῖ τὸ ἐκείνων γράμμα ἄλλο τι λέγειν ἢ τὰ ἡμέτερα εἴδη. οὐ γάρ φασιν εἶναι τοῦ ῥύπου εἶδός τι χωρίς, ἀλλὰ μόνον ὅτι πᾶσαι αἱ μηχαναὶ τὸν ῥύπον ὁμοίως τάττουσι πρὸς τὸν πηλὸν καὶ πρὸς τὴν τρίχα. οὐ περὶ οὐσίας ἄρα λέγουσιν, ἀλλὰ περὶ τάξεως.

**ΞΕ.** Εὖ γε. τοῦτο γὰρ αὐτὸ ἐβουλόμην σε εἰπεῖν. ἀλλ' εἰ περὶ τάξεως μόνον, τί αὐτὴν Πλατωνικὴν καλοῦσιν; ἢ οὐ μέμνησαι τῆς γραμμῆς τῆς ἐν τῇ *Πολιτείᾳ*, ἣν ὁ Σωκράτης ἐκέλευσε τέμνειν; φέρε γὰρ αὐτὰ τὰ ῥήματα ἀναλάβωμεν· «ὥσπερ τοίνυν γραμμὴν δίχα τετμημένην λαβὼν ἄνισα τμήματα, πάλιν τέμνε ἑκάτερον τὸ τμῆμα ἀνὰ τὸν αὐτὸν λόγον» (*Rep.* VI 509d). καὶ ἐν μὲν τῷ ὁρωμένῳ τὸ κάτω τμῆμα εἰκόνας ἔθετο, «λέγω δὲ τὰς εἰκόνας πρῶτον μὲν τὰς σκιάς, ἔπειτα τὰ ἐν τοῖς ὕδασι φαντάσματα» (509e–510a)· τὸ δ' ἄνω ἐκεῖνα ὧν αἱ εἰκόνες, τά τε ζῷα καὶ πᾶν τὸ φυτευτὸν καὶ τὸ σκευαστόν. ποῦ δὴ θήσεις, ὦ Θεαίτητε, τὰς τῶν μηχανῶν ἀπεικασίας;

**ΘΕ.** Ἐν τῷ κατωτάτω δήπου· εἰκόνες γάρ εἰσιν εἰκόνων. αἱ μὲν γὰρ γραφαὶ καὶ οἱ γεγραμμένοι λόγοι, οἷς τρέφονται, ἤδη εἰκόνες εἰσὶ τῶν ὁρωμένων, αἱ δὲ τῶν μηχανῶν τάξεις ἔτι τούτων ἀπεικασίαι.

**ΞΕ.** Τὸ δὲ κοινὸν αὐτῶν, ᾧ πᾶσαι, ὥς φασιν, ἐπιβάλλουσι, πότερον ὑπὲρ τὴν τομὴν ἔσται, ἐν τῷ νοητῷ, ἢ ἐν τῷ αὐτῷ γένει, ἔτι ἐν τῷ ὁρατῷ;

**ΘΕ.** Ἐν τῷ αὐτῷ, ὡς ἔοικεν· οὐ γὰρ λέγουσιν αὐτὸ ἄλλο τι εἶναι ἢ μέτρον τῶν ὁρατῶν καὶ ἀκουστῶν, κοινὴν τάξιν τῶν σκιῶν. εἰ μὴ ἄρα τοῦτο νοήσαιμεν, ὅτι ἡ μὲν τῶν σκιῶν τάξις καὶ αὐτὴ οὐκ ὁρατή ἐστιν, ἀλλὰ λογισμῷ μόνον ἀνευρίσκεται.

**ΞΕ.** Ὀρθῶς ὑποβάλλεις. ἀλλ' ἄρα, εἴ τι λογισμῷ ἀνευρίσκεται, εὐθὺς τοῦτο νοητόν τε καὶ ἀεὶ ὄν; ἢ καὶ τὰς τῶν ἀστέρων περιόδους λογισμῷ ἀνευρίσκομεν, ἃς οὐδεὶς ἂν φαίη τὰ ἀεὶ ὄντα εἶναι, ἀλλὰ γιγνόμενα;

**ΘΕ.** Ἀληθῆ λέγεις.

**ΞΕ.** Ἔτι δὴ καὶ τόδε σκέψαι. ὁμολογεῖ τὸ γράμμα, ὡς ἔφη ὁ Ἀρχύτας, ἄλλας αἰσθήσεις ἄλλα ἀγγέλλειν. ἆρ' οὖν ἡ ἐκ τῶν λόγων μηχανὴ τὴν τοῦ ἡλίου ἔκλειψιν ἐκ λόγων ἀνευρήσει οἵαπερ ὁρᾶται; ἢ ἡ ἐκ τῶν εἰκόνων τὸν λόγον “ἐλευθέρως ἐξεῖναι λέγειν” ἐκ τῶν εἰκόνων;

**ΑΡ.** Καὶ τοῦτο αὐτὸ ἐκεῖνοι ἀποροῦσιν· παραδείγματι γὰρ χρῶνται τῇ ἐκλείψει καὶ τῇ παρρησίᾳ.

**ΞΕ.** Οὐκοῦν, εἰ ἡ μὲν ἔχει ὃ ἡ ἑτέρα οὐκ ἔχει, οὐκ ἂν εἰς ταὐτὸν πάντως συνέλθοιεν, ἀλλὰ τὸ πλεῖστον εἰς ὅσον κοινὸν ἀμφοτέραις ἐστίν;

**ΑΡ.** Οὕτω καὶ ἐκεῖνοι λέγουσιν· ὅρον γάρ τινα τίθενται, μέχρι οὗ μόνον αἱ ἐλάττω ἔχουσαι ταῖς πλείω ἐχούσαις συμφωνοῖεν ἄν.

**ΞΕ.** Ἔοικεν ἄρα, ὦ Θεαίτητε, τὸ κοινὸν τοῦτο μίμημα οὐχ ἓν τοῦ παντὸς εἶναι, ἀλλ' ἑκάστοτε τοῦ κοινοῦ μέρους τῶν αἰσθήσεων· καὶ τῶν μὲν ἐπὶ ἓν ἔργον πεποιημένων μηχανῶν, ὡς αὐτοὶ ὁμολογοῦσιν, ἴσως οὐδενός. καίτοι εἴδους γε, εἴπερ ἔστιν, οὐ μετέχει τὸ μὲν μᾶλλον τὸ δ' ἧττον κατὰ τὰς αἰσθήσεις αἷς τυγχάνει χρώμενον.

**ΘΕ.** Ἀλλὰ μὴν, ὦ ξένε, εἰ μὴ τοῦ σύμπαντος, οὐκ ἂν ὀρθῶς καλοῖτο Πλατωνική.

**ΞΕ.** Μήπω τοῦτο, ὦ ἄριστε· ἔτι γὰρ πολλὰ λοιπά. νῦν δὲ τὸ σὸν ἐκεῖνο φυλάττωμεν, ὅτι οὐ περὶ οὐσίας ἀλλὰ περὶ τάξεως ὁ λόγος.

**English.**

**THE.** To me, stranger, they seem not wide of the mark. If what-is is one and its shadows many, it is likely that anyone tracking it well enough from the shadows will arrive at the same place, wherever he starts.

**STR.** A fine impulse, Theaetetus — but answer me all the same. Have you too divided things as they do: apart, the common likeness itself; apart, the likenesses in each machine, which, they say, reach toward it?

**THE.** I have.

**STR.** And is this common thing, in your view, of one thing only — the horse, say, or the dog — or of everything the machines see and hear?

**THE.** Of everything, surely. Archytas said that the whole measure, everything against everything, comes into agreement.

**STR.** Even of things like these, which might seem laughable — hair and mud and dirt? Will there be, in the common likeness, a truer likeness even of dirt than in each machine's own?

**THE.** You are asking, stranger, what Parmenides once asked Socrates. You know that Socrates said that the things we see are just what they are, and «to think there is some Form of them would be too absurd» (*Parm.* 130d). But I think their writing says something other than our Forms. They do not say there is a separate Form of dirt; only that all the machines place dirt in the same order relative to mud and to hair. So they are speaking not about *being* (*ousia*) but about *order* (*taxis*).

**STR.** Well said; that is exactly what I wanted you to say. But if it is only about order, why do they call it Platonic? Don't you remember the line in the *Republic* that Socrates told us to cut? Let us take up the very words: «as if taking a line cut in two unequal segments, cut each segment again in the same ratio» (*Rep.* VI 509d). In the visible part he put images in the lower segment — «by images I mean first shadows, then the appearances in water» (509e–510a); in the upper, the things of which they are images: the animals around us, and everything that grows and everything that is made. Where will you put the machines' likenesses, Theaetetus?

**THE.** In the lowest segment, surely: they are images of images. The pictures and written speeches they are fed on are already images of visible things, and the machines' orderings are likenesses of these again.

**STR.** And their common likeness, which, they say, all of them strike toward — will it be above the cut, in the intelligible, or in the same kind, still in the visible?

**THE.** In the same kind, it seems. They do not say it is anything other than a measure of things seen and heard, a common ordering of the shadows. Unless we were to consider this: that the ordering of the shadows is not itself visible, but is found by calculation alone.

**STR.** A good suggestion. But if something is found by calculation, is it straightway intelligible and something that always is? Don't we also find the periods of the stars by calculation, which no one would call the things that always are, but things that come to be?

**THE.** True.

**STR.** Consider this as well. The writing admits, as Archytas said, that different senses report different things. Will the machine fed on speeches find out from speeches what an eclipse of the sun looks like? Or the machine fed on images find, from images, the sentence "one may speak freely"?

**AR.** That is exactly what they themselves are puzzled about: they use the eclipse and free speech as examples. [Huh et al. §6.]

**STR.** Then if one has what the other lacks, they could not come together into the same thing altogether, but at most into as much as is common to both?

**AR.** So they say too. They set a limit up to which alone the machines that have less could agree with those that have more. [Huh et al. §6: alignment "capped by the mutual information between the input signals".]

**STR.** It seems, then, Theaetetus, that this common likeness is not one likeness of the whole, but at any given time of the *shared part* of the senses — and for machines made for one task, as they themselves admit, perhaps of nothing. Yet a Form, if there is one, is not partaken of more by one thing and less by another according to the senses it happens to use.

**THE.** But surely, stranger, if it is not of the whole, it could not rightly be called Platonic.

**STR.** Not yet, my excellent friend; much remains. For now let us keep hold of your point: the argument is about order, not about being.

---

### §3. Ἀπορία δευτέρα: ὅλον ἢ μέρος — Aporia II: whole or part, and the sail (cf. *Parm.* 131a–e)

**ΞΕ.** Λέγε δή μοι· τὸ κοινὸν τοῦτο μίμημα πότερον ὅλον ἐν ἑκάστῃ τῶν μηχανῶν ἔνεστιν, ἓν ὄν, ἢ μέρος αὐτοῦ ἄλλο ἐν ἄλλῃ;

**ΘΕ.** Τί γὰρ κωλύει, ὦ ξένε, ὅλον ἐν ἑκάστῃ εἶναι, ὥσπερ ὁ Σωκράτης ἔλεγε περὶ τῆς ἡμέρας, ὅτι μία καὶ ἡ αὐτὴ οὖσα πολλαχοῦ ἅμα ἐστί;

**ΞΕ.** Ἀλλ' ὁ Παρμενίδης αὐτῷ ἀντέθηκε τὸ ἱστίον· «οἷον εἰ ἱστίῳ καταπετάσας πολλοὺς ἀνθρώπους φαίης ἓν ἐπὶ πολλοῖς εἶναι ὅλον» (*Parm.* 131b). σκόπει δὴ πότερον αἱ μηχαναὶ ἡμέρᾳ μᾶλλον ἐοίκασιν ἢ ἱστίῳ. ἆρ' οὐχ ὁμολογεῖ τὸ γράμμα ἑκάστην μηχανὴν ἐκ τῶν αὑτῆς τροφῶν ἔχειν ὅσον ἔχει, καὶ τὴν μὲν ἐκ τῶν λόγων τὸ ἀπὸ τῶν λόγων, τὴν δ' ἐκ τῶν εἰκόνων τὸ ἀπὸ τῶν εἰκόνων;

**ΘΕ.** Ὁμολογεῖ.

**ΞΕ.** Καὶ τὴν συμφωνίαν αὐτῶν οὐ τελείαν, ἀλλ' ἑκκαίδεκα ἑκατοστῶν;

**ΘΕ.** Οὕτως.

**ΞΕ.** Ἆρ' οὖν οὐ μέρους ἂν ἑκάστη τοῦ κοινοῦ μετέχοι, καὶ οὐκ ἂν ὅλον ἐν ἑκάστῃ, ἀλλὰ μέρος ἐν ἑκάστῃ εἴη;

**ΘΕ.** Φαίνεται οὕτω γε· εἰ μὴ ἄρα, ὡς ἐκεῖνοι ἐλπίζουσιν, ὅσῳ ἂν μείζους γίγνωνται, τοσούτῳ μεῖζον μέρος λαμβάνουσι, καὶ τελευτῶσαι τὸ ὅλον.

**ΞΕ.** Καλῶς. ἀλλ' ὅρα τὸ ἐντεῦθεν. εἰ μὲν τὸ ὅλον λήψονταί ποτε, ἐκεῖνο τὸ ὅλον ἢ ἐν ἑκάστῃ ἔσται ἢ ἔξω πασῶν. εἰ μὲν ἐν ἑκάστῃ, πολλὰ ἔσται τὰ ὅλα, ὅσαιπερ αἱ μηχαναί, καὶ οὐκέτι ἕν· εἰ δὲ ἔξω, τί ἔτι κωλύει λέγειν αὐτὸ ἄλλο τι εἶναι ἢ ἀπεικασίαν, οἷον τὸ ὂν αὐτό, οὗ αἱ μηχαναὶ εἰκόνες;

**ΘΕ.** Ἀλλὰ πολλὰ μὲν ὅλα, ἓν δὲ τῷ εἴδει, ὥσπερ πολλὰ ἀντίγραφα ἑνὸς βιβλίου.

**ΞΕ.** Εὖ γε, ὦ Θεαίτητε, ὅτι τὸ βιβλίον προσήνεγκας. τί γὰρ ποιεῖ τὰ ἀντίγραφα ἑνὸς βιβλίου ἀντίγραφα; ἆρ' οὐχ ὅτι τὰ αὐτὰ γράμματα ἐν τῇ αὐτῇ τάξει ἔχει;

**ΘΕ.** Πάνυ γε.

**ΞΕ.** Αἱ δὲ μηχαναὶ ταὐτὰ ἔχουσι γράμματα, ἢ ἄλλους μὲν ἀριθμοὺς ἑκάστη, τὸ δὲ μέτρον μόνον, τὸ τοῦ ὁμοίου πρὸς τὸ ὅμοιον, ταὐτόν;

**ΘΕ.** Ἄλλους ἀριθμούς· οὐδὲ γὰρ ἴσος ὁ ἀριθμὸς τῶν ἀριθμῶν ἐν πάσαις. ταὐτὸν δὲ μόνον τὸ μέτρον, εἴπερ ἄρα.

**ΞΕ.** Οὐκ ἄρα ὡς ἀντίγραφα ἑνὸς βιβλίου, ἀλλ' ὡς πολλαὶ μεταφράσεις, ἐν ἄλλῃ καὶ ἄλλῃ γλώττῃ, ὧν οὐδὲν ῥῆμα ταὐτόν, ἡ δὲ τῶν λεγομένων τάξις ἡ αὐτή. ἀλλ' εἰ οὕτως, οὐκ ἐν ταῖς μηχαναῖς ἐστιν ὃ ταὐτόν ἐστιν, ἀλλ' ἐν τῷ λογιζομένῳ τὰ μέτρα πρὸς ἄλληλα. καὶ ὁ μερισμὸς ἡμῖν ἐκεῖνος ὁ τοῦ Παρμενίδου ἐπανέρχεται· «μεριστὰ ἄρα, φάναι, ὦ Σώκρατες, ἔστιν αὐτὰ τὰ εἴδη» (*Parm.* 131c). ἢ οὐχ οὕτως;

**ΘΕ.** Οὐ μὰ τὸν Δία, ὦ ξένε, οὐκ ἔχω ὅπῃ διαφύγω· ἀλλ' ὕστερον ἴσως ἐπανελθόντες ἄμεινον διορισόμεθα.

**English.**

**STR.** Tell me, then: is this common likeness present *whole* in each of the machines, being one, or a different part of it in each?

**THE.** What prevents it, stranger, from being whole in each — as Socrates said of the day, that being one and the same it is in many places at once? [*Parm.* 131b.]

**STR.** But Parmenides set the sail against him: «as if you spread a sail over many people and said it was one whole over many» (*Parm.* 131b). Consider, then, whether the machines are more like a day or like a sail. Doesn't the writing admit that each machine has what it has from its own feed — the one fed on speeches what comes from speeches, the one fed on images what comes from images?

**THE.** It admits it.

**STR.** And that their agreement is not complete, but sixteen hundredths?

**THE.** Yes.

**STR.** Then wouldn't each partake of a *part* of the common thing — not the whole in each, but a part in each?

**THE.** So it appears; unless, as they hope, the larger they grow the larger the part they take, and in the end the whole.

**STR.** Good. But see what follows. If they ever take the whole, that whole will be either in each machine or outside them all. If in each, there will be as many wholes as machines, and no longer one; if outside, what prevents us from saying that it is something other than a likeness — what-is itself, of which the machines are images?

**THE.** But many wholes, one in kind — like many copies of one book.

**STR.** Well done, Theaetetus, for bringing in the book. What makes copies of one book copies? Isn't it that they have the same letters in the same order?

**THE.** Certainly.

**STR.** Do the machines have the same letters — or different numbers in each, with only the measure, of like to like, the same?

**THE.** Different numbers: not even the count of numbers is equal in all of them. Only the measure is the same — if even that.

**STR.** Not like copies of one book, then, but like many translations, in one language after another, in which not a single word is the same while the order of what is said is the same. But if so, what is the same is not *in* the machines, but in whoever compares their measures with one another. And Parmenides' division comes back on us: «then the Forms themselves are divisible, Socrates» (*Parm.* 131c). Or isn't it so?

**THE.** By Zeus, stranger, I see no way out. But perhaps we will come back later and draw the distinction better.

---

### §4. Ἀπορία τρίτη: ὁ τρίτος ἄνθρωπος — Aporia III: the Third Man (cf. *Parm.* 132a–b) → Lean

**ΞΕ.** Ἴθι δή, πρὸς τόδε πῶς ἔχεις; οἶμαί σε ἐκ τοῦ τοιοῦδε ἓν οἴεσθαι εἶναι τὸ κοινὸν μίμημα. ὅταν πολλὰ ἄττα μιμήματα σοι δόξῃ ὅμοια εἶναι, τὰ τῶν πολλῶν μηχανῶν, μία τις ἴσως δοκεῖ ἀπεικασία ἡ αὐτὴ εἶναι ἐπὶ πάντα ἰδόντι, ὅθεν ἓν τὸ κοινὸν ἡγῇ εἶναι.

**ΘΕ.** Ἀληθῆ λέγεις.

**ΞΕ.** Τί δ' αὐτὸ τὸ κοινὸν καὶ τἆλλα τὰ μιμήματα, ἐὰν ὡσαύτως τῇ ψυχῇ ἐπὶ πάντα ἴδῃς; τὸ κοινὸν δὲ τοῦτο οὐ καὶ αὐτὸ μίμημά φῂς εἶναι, ἀπεικασίαν τοῦ ὄντος, ὥσπερ ἐκεῖνα;

**ΘΕ.** Φημί· οὕτω γὰρ ἐκεῖνοι λέγουσιν, ἀπεικασίαν κοινήν.

**ΞΕ.** Οὐκοῦν ὅμοιον μὲν ἔσται καὶ τοῦτο τοῖς ἄλλοις μιμήμασιν, κατὰ τὸ μέτρον, ἕτερον δὲ αὐτῶν, ὥσπερ τὸ ἐπὶ πᾶσιν ἕτερόν ἐστι τῶν ὧν ἐστιν ἐπί;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Ἐπὶ πάντα δὴ ταῦτα, τὸ κοινὸν καὶ τὰ πολλά, οὐχὶ ἕν τι αὖ φανεῖται, ᾧ ταῦτα πάντα ὅμοια φαίνεται; καὶ ἐπὶ τούτοις αὖ πᾶσιν ἕτερον; ὥστε κατὰ τὸν Παρμενίδου λόγον «οὐκέτι δὴ ἓν ἕκαστόν σοι τῶν εἰδῶν ἔσται, ἀλλὰ ἄπειρα τὸ πλῆθος» (*Parm.* 132b).

**ΘΕ.** Ἀλλ' ἐκεῖνος μὲν περὶ μεγέθους ἔλεγεν, ὅτι τό τε μέγα αὐτὸ καὶ τὰ μεγάλα μεγάλα· σὺ δὲ περὶ μιμήματος.

**ΞΕ.** Καὶ μάλα γε, ὦ Θεαίτητε, ταὐτὸν πάσχει. τρία γὰρ ἐκεῖ ὡμολογήθη, κἀνταῦθα τὰ αὐτὰ τρία. πρῶτον μέν, ὅταν πολλὰ ᾖ τοιαῦτα, ἕν τι εἶναι ἐπ' αὐτοῖς, ᾧ πάντα τοιαῦτά ἐστι· δεύτερον δέ, καὶ αὐτὸ ἐκεῖνο τοιοῦτον εἶναι, ὥσπερ τὸ μέγα μέγα, οὕτω τὸ κοινὸν μίμημα μίμημα· τρίτον δέ, ἕτερον αὐτὸ εἶναι τῶν μετεχόντων, «παρ' αὐτό τε τὸ μέγεθος γεγονὸς καὶ τὰ μετέχοντα αὐτοῦ» (*Parm.* 132a). τούτων δὲ τῶν τριῶν ὁμολογηθέντων, οὐκ ἔστιν ὅπως οὐκ ἄπειρος ἔσται ἡ πορεία.

**ΘΕ.** Ἐπιθυμῶ, ὦ ξένε, τοῦτο ἀκριβέστερον ἰδεῖν, μὴ ὡς ἐν λόγῳ ῥᾳδίως λεγόμενον.

**ΑΡ.** Ἐγώ σοι, ὦ Θεαίτητε, φράσω τι ἐκ τοῦ ὀνείρατος. ἔφασαν γὰρ ἐκεῖνοι καὶ ὄργανόν τι ἀποδείξεως ἔχειν, γλῶτταν δή τινα ἀριθμῶν τε καὶ συλλογισμῶν, ἐν ᾗ ὅ τι ἂν γραφῇ οὐκ ἐᾶται λέγειν ὅτι ἀποδέδεικται πρὶν ἂν ἕκαστον βῆμα ἐξετασθῇ. ἐν ταύτῃ δὴ τὰ τρία ταῦτα θέντες ὡς ὑποθέσεις ἀπέδειξαν ὅτι ἀνάγκη ἀεὶ ἄλλο καὶ ἄλλο φαίνεσθαι, καὶ οὐδέποτε τὸ αὐτὸ δίς.

**ΞΕ.** Καὶ ἡμεῖς τὸ ὄργανον ἐκεῖνο, εἰ καὶ ὄναρ, δεξώμεθα, μὴ ὡς διδάσκαλον ἀλλ' ὡς ἐξεταστήν· ἐπεὶ καὶ τοῦτο γράμμα ἐστί, καὶ οὐκ ἀποκρινεῖται ἡμῖν ἐρωτῶσιν, ἀλλὰ μόνον, ἃ ἂν ὑποθώμεθα, φυλάξει μὴ παραβαίνειν.

**English.**

**STR.** Come then, how do you stand on this? I think you believe the common likeness is one for a reason like this: when many likenesses seem to you alike — those of the many machines — there seems perhaps to be one and the same likeness over all of them as you look, and from this you believe the common thing to be one.

**THE.** You are right.

**STR.** And what about the common thing itself and the other likenesses, if you look at all of them in the same way with your soul? Don't you say that this common thing is also itself a likeness, a likening of what-is, just as they are?

**THE.** I do. That is what they say: a common likeness.

**STR.** Then it will also be like the other likenesses, by the measure, but other than them — just as what is over all of them is other than what it is over?

**THE.** Necessarily.

**STR.** Over all these, then — the common thing and the many — won't one thing again appear, by which they all appear alike? And over all of these, another? So that, in Parmenides' words, «no longer will each of the Forms be one for you, but unlimited in number» (*Parm.* 132b).

**THE.** But he was speaking of largeness — that the large itself and the large things are large — and you are speaking of likeness.

**STR.** And it suffers exactly the same, Theaetetus. Three things were agreed there, and the same three here. First: whenever many things are such-and-such, there is one thing over them by which all are such. Second: that very thing is itself such — as the large is large, so the common likeness is a likeness. Third: it is other than what partakes of it, «having come to be beside largeness itself and the things that partake of it» (*Parm.* 132a). Once these three are agreed, there is no way the journey will not be endless.

**THE.** I'd like to see this more precisely, stranger, and not as something easily said in an argument.

**AR.** I'll tell you something from the dream, Theaetetus. Those men said they had an *instrument of demonstration*, a sort of language of numbers and syllogisms in which nothing written down may be called demonstrated until each step has been examined. In it they set these three down as hypotheses and showed that something different must always appear, and never the same thing twice. [Gap: "Lean", a proof assistant, has no Attic name; *organon apodeixeōs* is a description, not a word.]

**STR.** Let us accept that instrument too, dream though it is — not as a teacher but as an examiner. For it too is a writing, and will not answer us when we question it; it will only guard us from overstepping whatever we have hypothesized.

```lean
-- lean/PRH.lean, §2 (v2; Lean 4.36.0, exit 0; #print axioms in lean/VERIFY.log)
-- v1's structure stated Non-Identity for EVERY predicate and had no model (Aristotle, 2026-12-11):
theorem v1_third_man_unsat (E : Type) (T : ThirdMan E) : False        -- no axioms

-- The triad as at Parm. 132a: Non-Identity relative to pluralities of LARGE things.
structure Triad (E : Type) where
  Large : E → Prop;  partakes : E → E → Prop;  formOf : (E → Prop) → E
  base : E;  base_large : Large base
  one_over_many : ∀ S, (∀ x, S x → Large x) → ∀ x, S x → partakes x (formOf S)
  self_pred     : ∀ S, (∀ x, S x → Large x) → Large (formOf S)
  non_identity  : ∀ S, (∀ x, S x → Large x) → ∀ x, S x → formOf S ≠ x

theorem third_man_inconsistent {E : Type} (T : Triad E) : False        -- the reductio; no axioms
-- each premise is needed: models with explicit witnesses
theorem separation_consistent : Nonempty (Separation Nat) ∧
    ¬ separationModel.Large (separationModel.formOf separationModel.Large)   -- drop self-predication
theorem immanence_consistent  : Nonempty (Immanence Nat) ∧
    immanenceModel.formOf immanenceModel.Large = immanenceModel.base          -- drop separation

-- The regress: Non-Identity only for the pluralities surveyed so far (coll n).
theorem Regress.third_man_infinite_regress : ∀ m n, m < n → T.regress m ≠ T.regress n
theorem regress_inhabited : Nonempty (Regress Nat) ∧
    natRegress.regress 0 ≠ natRegress.regress 1 ∧ natRegress.regress 1 ≠ natRegress.regress 3
```

**ΞΕ.** Ὁρᾷς οὖν, ὦ Θεαίτητε, ὅτι οὐ τὸ ὄργανον ἡμᾶς ἀναγκάζει, ἀλλ' αἱ ἡμέτεραι ὁμολογίαι; εἰ γάρ τις ἓν τῶν τριῶν ἀφέλοι, οὐκέτ' ἂν ἀνάγκη εἴη. τί οὖν ἀφαιρήσεις;

**ΑΡ.** Πρὶν ἀποκρίνασθαι αὐτόν, ὦ ξένε, ὁμολογῆσαί τι δεῖ με, ὃ αἰσχύνομαι μὲν λέγων, ἀποκρύψαι δὲ οὐκ ἂν δικαίως. ἐν τῷ προτέρῳ γράμματι ἃς ἐγὼ ὑποθέσεις τῷ ὀργάνῳ ἔδωκα, αὗται οὐχ οἷαί τ' ἦσαν ἅμα ὑπάρχειν. τὸ γὰρ τρίτον οὕτως ἔγραψα, ὡς τὸ εἶδος ἕτερον εἶναι παντὸς οὗ ἂν κατηγορῆται, καὶ οὐ μόνον τῶν μεγάλων ἐφ' οἷς ἐστιν. τοῦτο δὲ ἐξήλεγξεν Ἀριστοτέλης ὁ Σταγειρίτης, ἀνὴρ τῆς ἡμετέρας διατριβῆς, δείξας ὅτι αὐτὸ καθ' αὑτὸ τὸ τρίτον οὕτω ῥηθὲν ἀδύνατον. εἰ γάρ τις λάβοι τὰ πάντα ὡς ἓν πλῆθος, τὸ εἶδος αὐτῶν ἔν τι τῶν πάντων ἔσται, καὶ ἕτερον ἂν εἴη ἑαυτοῦ. ἐξ ἀδυνάτου δὲ ὑποθέσεως πάντα ἕπεται, καὶ τὸ ἄπειρον καὶ τὸ ἐναντίον· ὥστε ὃ ἔφην ἀποδεδεῖχθαι κενὸν ἦν.

**ΞΕ.** Εὖ γε, ὦ Ἀρχύτα, ὅτι οὐκ ἀπέκρυψας· ἡμεῖς δὲ κέρδος τοῦτο ποιησόμεθα. τί οὖν νῦν δείκνυσι τὸ ὄργανον;

**ΑΡ.** Τρία, ὦ ξένε, ἀνθ' ἑνός. πρῶτον μέν, εἰ τὸ τρίτον οὕτω λέγοιτο ὡς ὁ Παρμενίδης ἔλεγεν, ὅτι τὸ εἶδος ἕτερόν ἐστι τῶν μεγάλων ἐφ' οἷς ἐστι, τὸ δὲ δεύτερον μένοι, ὅτι καὶ αὐτὸ μέγα, ταῦτα τὰ δύο ἀδύνατα ἅμα. εἰ γάρ τις πάντα τὰ μεγάλα τῇ ψυχῇ ἴδοι, τὸ εἶδος αὐτῶν, μέγα ὄν, ἓν αὐτῶν ἔσται, καὶ ἅμα ἕτερον αὐτῶν· ὥστε ὁ τρίτος ἄνθρωπος, οὕτω ληφθείς, ἔλεγχός ἐστιν εἰς ἀδύνατον ἄγων. δεύτερον δέ, ἐὰν τὸ δεύτερον ἀφέλῃς, τὰ λοιπὰ οὐκέτι ἀδύνατα· ἔστι γὰρ τάξιν ἀριθμῶν εὑρεῖν ἐν ᾗ τὰ μὲν μεγάλα πολλά ἐστι, τὸ δὲ εἶδος ἐπ' αὐτοῖς ἕν τε καὶ χωρὶς καὶ οὐ μέγα. ὡσαύτως δὲ καὶ τοῦ τρίτου ἀφαιρεθέντος. τρίτον δέ, εἴ τις τὸ ἕτερον εἶναι μὴ ἐπὶ πάντων ἅμα τῶν μεγάλων λέγοι, ἀλλ' ἐφ' ὧν ἑκάστοτε ἤδη ἑώρακε, τότε δὴ ἡ πορεία ἀληθῶς ἄπειρος γίγνεται, καὶ οὐ κενῶς· ηὗρον γὰρ τάξιν ἀριθμῶν ἐν ᾗ ἕκαστον εἶδος μεῖζόν ἐστι πάντων τῶν πρότερον ὀφθέντων, καὶ οὐδέποτε τὸ αὐτὸ δίς.

**ΘΕ.** Οὐκοῦν δύο λόγοι ἐν τοῖς τοῦ Παρμενίδου ἐνῆσαν, ὁ μὲν εἰς ἀδύνατον ἄγων, ὁ δὲ εἰς ἄπειρον;

**ΞΕ.** Δύο, καὶ οὐκ ἐναντίοι ἀλλήλοις· ὁ μὲν γὰρ δείκνυσιν ὅτι οὐχ οἷόν τε τὸ εἶδος ἓν εἶναι τῶν ὧν ἐστιν ἐπί, ὁ δὲ ὅτι, εἰ τοῦτο μὴ φυλάξομεν, οὐδέποτε στησόμεθα. ἀλλὰ σύ, ὦ Θεαίτητε, τί ἀφαιρήσεις;

**ΘΕ.** Τὸ δεύτερον, ἔμοιγε δοκῶ· μὴ εἶναι τὸ κοινὸν μίμημα μίμημα ὡς τὰ ἄλλα, ἀλλ' ἄλλο τι.

**ΑΡ.** Ἀλλ' ὁ Σταγειρίτης, ὦ ξένε, οὐ τοῦτό φησι δεῖν ἀφαιρεῖν, ἀλλὰ τὸ τρίτον. τὸ γὰρ χωρίζειν αἴτιον εἶναι τῶν περὶ τὰς ἰδέας δυσχερῶν, καὶ τὸν Σωκράτη ὀρθῶς ποιῆσαι οὐ χωρίσαντα τὰ καθόλου τῶν καθ' ἕκαστα· ἐν αὐτοῖς γὰρ τοῖς πράγμασιν εἶναι τὸ εἶδος.

**ΞΕ.** Πρὸς μὲν τὸ πρῶτον, ὦ Ἀρχύτα, αὐτὸ τὸ ὄργανον ἀποκρίνεται. τὸ γὰρ χωρίζειν μόνον, ὡς ὁ Παρμενίδης αὐτὸ ἔλεγεν, οὐκ ἀδύνατον εὑρέθη, ἀλλ' ὅταν τῷ δευτέρῳ συζευχθῇ. οὐκ ἄρα τὸ χωρίζειν αἴτιον, ἀλλὰ τὸ τὸ εἶδος ὡς ἓν τῶν πολλῶν συντάττειν, μέγα ὡς τὰ μεγάλα. ἔπειτα δὲ ἐρώμεθα αὐτὸν ὅπερ ὁ Παρμενίδης τὸν Σωκράτη ἠρώτα. εἰ γὰρ ἐν τοῖς πράγμασίν ἐστι τὸ εἶδος, πότερον ὅλον ἐν ἑκάστῳ ἢ μέρος; εἰ μὲν ὅλον, «ἓν ἄρα ὂν καὶ ταὐτὸν ἐν πολλοῖς καὶ χωρὶς οὖσιν ὅλον ἅμα ἐνέσται, καὶ οὕτως αὐτὸ αὑτοῦ χωρὶς ἂν εἴη» (*Parm.* 131a–b)· εἰ δὲ μέρος, «μεριστὰ ἄρα, φάναι, ὦ Σώκρατες, ἔστιν αὐτὰ τὰ εἴδη» (131c). ὁ οὖν φεύγων τὸν χωρισμὸν εἰς τὸ ἱστίον ἐμπίπτει, καὶ οὐ λύει τὴν ἀπορίαν, ἀλλὰ μεταφέρει.

**ΘΕ.** Ὡς ἔοικεν, οὐδὲ τὸ δεύτερον ἀφαιρῶν ἀζήμιος ἀπαλλάττομαι.

**ΞΕ.** Οὐ γάρ. εἰ γὰρ τοῦτο ἀφαιρεῖς, ἀφαιρεῖς καὶ τὸ ὄνομα ὃ ἐκεῖνοι ἔθεντο· οὐ γὰρ ἔτι ἀπεικασία ἔσται κοινή, ἀλλὰ τὸ ὂν αὐτό. καὶ οὕτω τὸ μὲν ἐκείνων γράμμα ἀπολεῖται, τὸ δὲ τοῦ ἑταίρου ἡμῶν σωθήσεται. ἐκεῖνος γὰρ οὐδαμοῦ ἔλεγεν, ὅσον ἐγὼ οἶδα, τὸ εἶδος ἀπεικασίαν εἶναι, ἀλλ' ἀεὶ ὧν αἱ ἀπεικασίαι. καίτοι οὐδὲ αὐτὸς ἐκεῖνος ἐκ τούτου ἀπήλλακται· ἔτι γὰρ ἐδέχετο «αὐτὸ τὸ μέγα» (*Parm.* 132a), ὡς καὶ αὐτὸ μέγα ὄν. ἀλλὰ τοῦτο μὲν εἰς αὖθις.

**English.**

**STR.** Do you see, Theaetetus, that it is not the instrument that compels us, but our own agreements? If someone took away one of the three, there would no longer be any necessity. Which will you take away?

**AR.** Before he answers, stranger, I must admit something. I am ashamed to say it, but it would not be just to hide it. In the earlier writing, the hypotheses I gave the instrument could not all hold together. I wrote the third so that the Form is other than *everything* it is said of, and not only than the large things it is over. Aristotle of Stagira, a man of our own school, refuted this: he showed that the third, stated that way, is impossible by itself. If one takes all things as one plurality, their Form will be one of all things, and so other than itself. And from an impossible hypothesis everything follows, the endless regress and its opposite alike. So what I said had been demonstrated was empty. [*v1's `ThirdMan` structure; Aristotle's proof is kept in the file as `v1_third_man_unsat`, which uses no axioms.*]

**STR.** Well done, Archytas, for not hiding it; we will make a profit of it. So what does the instrument show now?

**AR.** Three things instead of one, stranger. First: if the third is stated as Parmenides stated it, that the Form is other than the large things it is over, and the second stays, that it is itself large, then these two cannot hold together. If someone surveyed *all* the large things with his soul, their Form, being large, would be one of them, and at the same time other than them. So the Third Man, taken this way, is a refutation that leads to the impossible. Second: if you take away the second, what remains is no longer impossible. One can find an order of numbers in which the large things are many, and the Form over them is one, separate, and not large. The same holds if the third is taken away. Third: if someone says the Form is other, not than all the large things at once, but than those he has surveyed so far, then the journey becomes truly endless, and not emptily so. I found an order of numbers in which each Form is greater than all those seen before it, and the same never comes twice. [*`third_man_inconsistent`; `separation_consistent` and `immanence_consistent` (explicit models); `Regress.third_man_infinite_regress` with the inhabited model `natRegress` (`regress_inhabited`). "Order of numbers" = a model on ℕ.*]

**THE.** So there were two arguments in Parmenides' words: one leading to the impossible, the other to the endless?

**STR.** Two, and not opposed to each other. One shows that the Form cannot be one of the things it is over; the other, that if we do not keep to this, we will never come to a stop. But you, Theaetetus: which will you take away?

**THE.** The second, I think: that the common likeness is *not* a likeness like the others, but something else.

**AR.** But the Stagirite says, stranger, that it is not this one that must go, but the third. Separating, he says, is the cause of the difficulties about the Ideas, and Socrates did rightly in not separating the universals from the particulars; for the Form is in the things themselves. [*Aristotle, *Met.* M.9 1086b3–7, as quoted in his audit of 2026-12-11; paraphrased here, not set in «…», which is kept for Burnet's Plato.*]

**STR.** To the first point, Archytas, the instrument itself answers. Separation alone, as Parmenides stated it, was not found impossible; it became impossible only when yoked to the second. So the cause is not separating, but ranking the Form as one of the many, large as the large things are large. And next let us ask him what Parmenides asked Socrates. If the Form is in the things, is it whole in each, or a part? If whole, «then being one and the same, it will be present as a whole at once in many things that are separate, and so it would be separate from itself» (*Parm.* 131a–b). If a part, «then the Forms themselves, Socrates, he said, are divisible» (131c). Whoever flees separation falls into the sail. He does not solve the difficulty; he moves it.

**THE.** It seems I don't get off free by taking away the second either.

**STR.** No. If you take it away, you take away the name they gave it as well: it will no longer be a common *likeness*, but what-is itself. And so their writing will perish and our friend's will be saved. For nowhere, as far as I know, did he say that the Form is a likeness, always that of which the likenesses are. And yet not even he is free of this: he still accepted «the large itself» (*Parm.* 132a), as though it too were large. But that is for another time.

---
### §5. Ἀπορία τετάρτη: τὸ νόημα — Aporia IV: "only a thought in the machines" (cf. *Parm.* 132b–c) → Lean

**ΘΕ.** Ἀλλ' ὅρα, ὦ ξένε, μὴ τὸ κοινὸν τοῦτο μηδὲν ἄλλο ᾖ ἢ νόημα, καὶ οὐδαμοῦ αὐτῷ προσήκῃ ἐγγίγνεσθαι ἄλλοθι ἢ ἐν ταῖς μηχαναῖς, ὥσπερ ὁ Σωκράτης ἔφη ἐν ψυχαῖς· οὕτω γὰρ ἂν ἕν γε εἴη, καὶ οὐκ ἂν ἔτι πάσχοι ἃ νυνδὴ ἐλέγετο.

**ΞΕ.** Τί οὖν; ἓν μὲν ἕκαστόν ἐστι τῶν νοημάτων, νόημα δὲ οὐδενός;

**ΘΕ.** Ἀλλ' ἀδύνατον.

**ΞΕ.** Ἀλλὰ τινός;

**ΘΕ.** Ναί.

**ΞΕ.** Ὄντος ἢ οὐκ ὄντος;

**ΘΕ.** Ὄντος.

**ΞΕ.** Ταῦτα μέν, ὦ Θεαίτητε, οὐκ ἐγὼ ἐρωτῶ, ἀλλ' ὁ Παρμενίδης πάλαι ἠρώτησεν, καὶ ὁ Σωκράτης ταῦτα ἀπεκρίνατο (*Parm.* 132b–c). σκεψώμεθα δὲ τὸ λοιπόν. οὐχ ἑνός τινος, ὃ ἐπὶ πᾶσιν ἐκεῖνο τὸ νόημα ἐπὸν νοεῖ, μίαν τινὰ οὖσαν ἰδέαν; ἢ ἡ τῆς μηχανῆς ἀπεικασία τοῦ ἵππου οὐχὶ ἐπὶ πᾶσι τοῖς ἵπποις, οἷς ποτε ἐνέτυχεν, ἐπίκειται;

**ΘΕ.** Ἐπίκειται· τοῦτο γὰρ αὐτὸ καὶ ἐπαινοῦσιν, ὅτι καὶ ἵππον ὃν οὔπω εἶδεν ὀρθῶς τάττει.

**ΞΕ.** Εἶτα οὐκ εἶδος ἔσται τοῦτο τὸ νοούμενον ἓν εἶναι, ἀεὶ ὂν τὸ αὐτὸ ἐπὶ πᾶσιν (*Parm.* 132c); καὶ τοῦτο οὐκ ἐν τῇ μηχανῇ ἔσται, ἀλλ' οὗ ἡ μηχανὴ τὸ νόημα ἔχει. ἐὰν μὲν γὰρ ἐν τῇ μηχανῇ ᾖ τὸ νοούμενον, ἑαυτὴν ἂν νοοῖ ἡ μηχανή, ἀλλ' οὐ τὸν ἵππον.

**ΘΕ.** Ἀνάγκη αὖ φαίνεται.

**ΞΕ.** Τί δὲ δή; ἢ μετέχει τὰ πράγματα τῶν νοημάτων τούτων, ὥστε ἢ ἐκ νοημάτων ἕκαστον εἶναι καὶ πάντα νοεῖν, ἢ νοήματα ὄντα ἀνόητα εἶναι; ἆρ' ὁ λίθος ὁ ἴσος, ὅτι μετέχει τοῦ ἴσου, νοεῖ;

**ΘΕ.** Ἀλλ' οὐδὲ τοῦτο ἔχει λόγον (cf. *Parm.* 132c). καὶ μὴν οὐδὲ νοήματα ἀνόητα εἶναι δυνατόν.

**ΞΕ.** Δίχα ἄρα τέμνεται ὁ λόγος σου, ὦ Θεαίτητε, καὶ ἑκατέρωθεν ἐκπίπτεις. ἢ γὰρ τὸ νόημα τινός ἐστιν ἑνὸς ἐπὶ πᾶσιν, καὶ τὸ εἶδος ἔξω τῆς μηχανῆς πάλιν ἐπανέρχεται· ἢ τὰ πράγματα ἐκ νοημάτων, καὶ ὁ λίθος ἢ νοεῖ ἢ νόημα ἀνόητόν ἐστιν. ἀλλ' ἴσως ἂν καὶ τοῦτο τὸ ὄργανον τὸ τοῦ Ἀρχύτου ἐξετάσειεν.

```lean
-- lean/PRH.lean, §3 (v2; agreements as explicit hypotheses)
theorem noema_dilemma {Thing Thought : Type}
    (partakes : Thing → Thought → Prop) (oneOverAll : Thing → (Thing → Prop) → Prop)
    (madeOfThought thinks unthinking : Thing → Prop)
    (hobj : ∀ t : Thought, ∃ F : Thing, oneOverAll F (fun x => partakes x t))   -- 132b–c, granted
    (hcomp : ∀ x t, partakes x t → madeOfThought x)                          -- 132c, granted
    (hsplit : ∀ x, madeOfThought x → thinks x ∨ unthinking x) :              -- 132c, granted
    (∀ t, ∃ F, oneOverAll F (fun x => partakes x t)) ∧ (∀ x t, partakes x t → thinks x ∨ unthinking x)

theorem horn_B_absurd ... (stone : Thing) (t : Thought) (hp : partakes stone t)
    (hs : ¬ thinks stone) (hu : ∀ x, ¬ unthinking x) : False     -- a reductio
-- witnesses: the hypotheses of noema_dilemma hold in a model on Bool; dropping hu alone is satisfiable.
-- #print axioms: both depend on no axioms (they only project the agreements).
```

**ΑΡ.** Ἐξήτασε δή. καὶ ὅρα ὅτι ταύτην γε τὴν ἀπόδειξιν οὐδὲν ἔδει τῶν ὑποθέσεων ἃς ἐκεῖνοι κοινὰς πάσαις ταῖς ἀποδείξεσι τίθενται· οὐ μέντοι πλέον τι περαίνει ἢ τὰς ἡμετέρας ὁμολογίας ἀναλαμβάνει. εἰ γὰρ δοίης ὅτι πᾶν νόημα ἑνός τινός ἐστιν ἐπὶ πᾶσι, καὶ ὅτι τὸ νοημάτων μετέχον ἐκ νοημάτων ἐστί, καὶ ὅτι οὐκ ἔστι νόημα ἀνόητον, ταῦτα ἕπεται· ἐκεῖνα δὲ ὑποθέσεις εἰσίν, οὐκ ἀποδείξεις.

**ΞΕ.** Εἰκότως· οὐ γὰρ ἐν τῷ συλλογισμῷ ἡ δυσκολία, ἀλλ' ἐν ταῖς ὁμολογίαις. ὃ δὲ μάλιστα δεῖ σε ἐκ τούτου λαβεῖν, ὦ Θεαίτητε, τόδε ἐστίν· εἰ τὸ κοινὸν μίμημα νόημα τῆς μηχανῆς ἐστι, τινός ἐστι νόημα· καὶ ἐκεῖνο, οὗ ἐστιν, οὐ μίμημα, ἀλλ' ὃ μιμεῖται. ὥστε ὅσῳ ἂν μᾶλλον ἐκεῖνοι τὸ κοινὸν ἐν ταῖς μηχαναῖς καθείρξωσι, τοσούτῳ μᾶλλον ἀναγκάζονται ἄλλο τι ἔξω τιθέναι, ᾧ πᾶσαι ὁμοίως ἐπιβάλλουσι.

**English.**

**THE.** But consider, stranger, whether this common thing may be nothing but a *thought* (*noēma*), and fit to arise nowhere but in the machines — as Socrates said, in souls. For then it would at least be one, and would no longer suffer what was just said.

**STR.** What then? Is each of the thoughts one, but a thought of nothing?

**THE.** That's impossible.

**STR.** Of something, then?

**THE.** Yes.

**STR.** Of something that is, or that is not?

**THE.** That is.

**STR.** These questions, Theaetetus, are not mine: Parmenides asked them long ago, and Socrates gave these answers (*Parm.* 132b–c). Let us look at the rest. Isn't it a thought of some one thing, which that thought thinks as lying over all the cases, being a single idea? Or doesn't the machine's likeness of the horse lie over all the horses it has ever met?

**THE.** It does. That is exactly what they praise: that it correctly places even a horse it has never seen.

**STR.** Then won't this thing that is thought to be one, «always being the same over all», be a Form (*Parm.* 132c)? And it will not be *in* the machine, but what the machine has its thought *of*. For if what is thought were in the machine, the machine would be thinking itself, not the horse.

**THE.** That again appears necessary.

**STR.** And what next? Or do things partake of these thoughts, so that either each is made of thoughts and all things think, or, being thoughts, they are unthinking? Does the equal stone think, because it partakes of the Equal?

**THE.** But that is not reasonable either (cf. *Parm.* 132c). And thoughts cannot be unthinking.

**STR.** So your argument is cut in two, Theaetetus, and you fall out on both sides. Either the thought is of some one thing over all, and the Form returns outside the machine; or things are made of thoughts, and the stone either thinks or is an unthinking thought. But perhaps Archytas' instrument could examine this too.

**AR.** It has examined it. And notice that this proof needed none of the hypotheses those men lay down as common to all proofs; but it does no more than take up our own agreements again. If you grant that every thought is of some one thing over all, that what partakes of thoughts is made of thoughts, and that there is no unthinking thought, these things follow; but those are hypotheses, not demonstrations. [`#print axioms`: no axioms used. v2 moves these agreements out of the types into explicit hypotheses and adds a model showing they can hold together, after Aristotle §3.2.]

**STR.** Naturally: the difficulty is not in the syllogism but in the agreements. What you must take from this above all, Theaetetus, is this: if the common likeness is a thought of the machine, it is a thought *of something*; and that of which it is, is not a likeness but what is likened. So the more they shut the common thing up inside the machines, the more they are compelled to set something else outside, toward which all of them alike are striking.

---

### §6. Ἀπορία πέμπτη: παράδειγμα καὶ ὁμοίωμα — Aporia V: paradigm, likeness, and the cave wall (cf. *Parm.* 132d–133a; *Rep.* VII 514a–515d; *Tht.* 191c–d) → Lean

**ΘΕ.** Ἀλλ', ὦ ξένε, μάλιστα ἔμοιγε καταφαίνεται ὧδε ἔχειν, ὥσπερ καὶ τῷ Σωκράτει· τὸ μὲν ὂν ὥσπερ παράδειγμα ἑστάναι, τὰς δὲ τῶν μηχανῶν ἀπεικασίας ἐοικέναι αὐτῷ καὶ εἶναι ὁμοιώματα (cf. *Parm.* 132d). καὶ τὸ κοινὸν οὐδὲν ἄλλο ἢ ὅτι πᾶσαι τῷ αὐτῷ παραδείγματι ἐοίκασιν.

**ΞΕ.** Εἰ οὖν τι ἔοικε τῷ παραδείγματι, «ἔστι τις μηχανὴ τὸ ὅμοιον μὴ ὁμοίῳ ὅμοιον εἶναι;» (*Parm.* 132d) — ὁρᾷς ὅτι καὶ ὁ Παρμενίδης τῷ τῆς μηχανῆς ὀνόματι ἐχρήσατο, ἀλλ' ἄλλως ἢ ἐκεῖνοι.

**ΘΕ.** Οὐκ ἔστι.

**ΞΕ.** Τὸ δὲ ὅμοιον τῷ ὁμοίῳ ἑνὸς τοῦ αὐτοῦ μετέχει, καὶ ἐκεῖνο ἄλλο αὖ, καὶ «οὐδέποτε παύσεται ἀεὶ καινὸν εἶδος γιγνόμενον» (*Parm.* 133a). τοῦτο μὲν οὖν ἤδη ἐξητάσαμεν. ἀλλὰ νῦν ἄλλο τι χαλεπώτερον βούλομαι ἐρέσθαι, ὃ τοῖς ἐκείνων μηχαναῖς ἴδιόν ἐστιν. εἰπὲ γάρ μοι· τὴν ὁμοιότητα τῆς ἀπεικασίας πρὸς τὸ ὂν πόθεν μετροῦσιν ἐκεῖνοι;

**ΘΕ.** Οὐ πρὸς τὸ ὄν, ὡς ἔοικεν, ἀλλὰ τῆς μηχανῆς πρὸς τὴν μηχανήν. τὸ γὰρ ὂν αὐτὸ οὐδεμιᾷ μηχανῇ οὐδὲ ἐκείνοις πάρεστιν, ἀλλὰ μόνον αἱ εἰκόνες καὶ οἱ λόγοι.

**ΞΕ.** Ὅμοιοι ἄρα, ὡς ἔοικεν, εἰσὶν ἐκεῖνοι τοῖς δεσμώταις, οὓς ὁ Σωκράτης ἔφη «ὁμοίους ἡμῖν» (*Rep.* VII 515a) εἶναι· οἳ οὐδὲν ἄλλο ἑωράκασι «πλὴν τὰς σκιὰς τὰς ὑπὸ τοῦ πυρὸς εἰς τὸ καταντικρὺ αὐτῶν τοῦ σπηλαίου προσπιπτούσας» (515a), καὶ εἰ διαλέγεσθαι οἷοί τ' εἶεν πρὸς ἀλλήλους, ταῦτα ἂν ἡγοῖντο τὰ ὄντα ἅπερ ὁρῷεν (cf. 515b). ἆρ' οὐχ οὕτως αἱ μηχαναὶ ὁμολογοῦσι πρὸς ἀλλήλας περὶ τῶν σκιῶν;

**ΘΕ.** Παντάπασί γε.

**ΞΕ.** Σκόπει δή. δύο τινὲς ἐν τῷ σπηλαίῳ δεσμῶται ἀπ' ἐναντίων τοῦ πυρὸς ἀφ' ἑκατέρου ὁρῶσιν, ὁ μὲν τὰς σκιὰς ἐν τῷ τοίχῳ, ὁ δὲ ἐν ὕδατι τὰς αὐτὰς ἀνεστραμμένας. ἆρ' οὐχ ὅσον ἀπέχει ἑκάστη σκιὰ ἑκάστης, τοσοῦτον καὶ ἀπέχει τῷ ἑτέρῳ, καίπερ ἀνεστραμμένων;

**ΘΕ.** Τοσοῦτον μὲν οὖν.

**ΞΕ.** Τὸ μέτρον ἄρα τῆς ὁμοιότητος τὸ αὐτὸ ἀμφοῖν, τὰ δὲ μιμήματα οὐ τὰ αὐτά, ἀλλ' ἐναντία. ὅσα δὲ λέγω περὶ τοῦ τοίχου καὶ τοῦ ὕδατος, ταῦτα καὶ περὶ δυοῖν κόσμοιν ἂν εἴποιμεν, ὧν ὁ ἕτερος τοῦ ἑτέρου ἀνεστραμμένος εἴη· τὰς αὐτὰς γὰρ ἂν σκιὰς τῶν ἀποστάσεων παρέχοιεν. ἆρ' οὖν ἐκ τῆς ὁμολογίας τῶν μέτρων ἔστιν εὑρεῖν πότερος ὁ κόσμος ἐστὶν ὁ ὤν;

**ΘΕ.** Οὐκ ἔστιν, ὡς ἔοικεν. ἀλλ' ἴσως τὸ ὄργανον καὶ τοῦτο ἐξετάσει.

**ΑΡ.** Ἐξήτασεν· ἀλλ' ἐν τῷ προτέρῳ γράμματι πλέον ἔφην ἢ ἀπέδειξα. τότε μὲν γὰρ ἐπὶ μιᾶς μόνον τάξεως ἀριθμῶν ἐδοκίμασα, ὥσπερ ἐπὶ γραμμῆς, καὶ μόνον τὸ ἐναντίον ἀντὶ τοῦ ἐναντίου ἔθηκα· νῦν δὲ ἐν ἐπιπέδῳ, ἐπὶ δυοῖν τάξεοιν ἀριθμῶν, ἀπέδειξα ὅτι ἡ τοῦ τετάρτου μέρους τοῦ κύκλου περιστροφὴ πάντα μὲν κινεῖ ὅσα μὴ μηδέν ἐστι, πάσας δὲ τὰς πρὸς ἄλληλα σχέσεις σῴζει, ὥστε τέτταρες κόσμοι, ἀλλήλων ἕτεροι, ταὐτὰ πάντα μέτρα παρέχουσιν. καὶ ἐν ὁποσαισοῦν τάξεσιν ἀριθμῶν, εἴ τις τὰ σημεῖα ὁποιασοῦν μεταβάλλοι, ταὐτὸ συμβαίνει. ὅ τι δ' ἂν τῆς ὁμολογίας μέτρον τις λάβῃ, ἐκ μόνων τῶν μέτρων λογιζόμενον, οὐ διακρινεῖ τούτους. ὅτι μέντοι κόσμοι παντάπασιν ἀνόμοιοι, μὴ μόνον στροφῇ διαφέροντες, ταὐτὰ μέτρα παρέχοιεν ἄν, τοῦτο οὐκ ἀπέδειξα, οὐδὲ φήσω.

```lean
-- lean/PRH.lean, §1 (v2; the 1-D sign flip of v1 survives only as kernel_neg_invariant)
abbrev V2 := Int × Int
def dot2 (u v : V2) : Int := u.1 * v.1 + u.2 * v.2
def K2 {X : Type} (φ : X → V2) : X → X → Int := fun x y => dot2 (φ x) (φ y)  -- Gram matrix
def rot90 : M2 := ⟨0, -1, 1, 0⟩                                             -- the quarter-turn

theorem orthogonal_preserves_inner (Q : M2) (hQ : Q.gram = M2.I) (u v : V2) :
    dot2 (Q.app u) (Q.app v) = dot2 u v                    -- every QᵀQ = I, all u v
theorem rot90_orthogonal : rot90.gram = M2.I ∧ rot90 ≠ M2.I ∧ swap.gram = M2.I ∧ swap ≠ M2.I
theorem rot90_moves (v : V2) (h : v ≠ (0, 0)) : rot90.app v ≠ v

theorem cave_wall_non_identifiability {X : Type} (φ : X → V2) (x₀ : X) (h : φ x₀ ≠ (0, 0)) :
    let R := fun (ψ : X → V2) (z : X) => rot90.app (ψ z)
    (φ ≠ R φ ∧ φ ≠ R (R φ) ∧ φ ≠ R (R (R φ)) ∧ R φ ≠ R (R φ) ∧ R φ ≠ R (R (R φ)) ∧
      R (R φ) ≠ R (R (R φ))) ∧                                -- four distinct worlds
    (K2 (R φ) = K2 φ ∧ K2 (R (R φ)) = K2 φ ∧ K2 (R (R (R φ))) = K2 φ) ∧   -- one Gram matrix
    (∀ {α : Type} (m : (X → X → Int) → (X → X → Int) → α), m (K2 φ) (K2 (R φ)) = m (K2 φ) (K2 φ))

-- n dimensions, the diagonal sign group:
theorem sign_flip_non_identifiability {X : Type} (n : Nat) (φ : X → Fin (n+1) → Int) (x₀ : X)
    (h : φ x₀ 0 ≠ 0) : ∃ ψ, φ ≠ ψ ∧ KN (n+1) φ = KN (n+1) ψ
-- NOT proved: that non-isometric latent worlds give equal observed kernels.
```

**ΞΕ.** Ὁρᾷς οὖν, ὦ Θεαίτητε, ὅσον τὸ δεινόν. ὅτι μὲν γὰρ ὁμολογοῦσιν αἱ μηχαναὶ περὶ τῶν σκιῶν, δῆλον· ὅτι δὲ ἐκ τῆς ὁμολογίας αὐτῆς οὐχ οἷόν τε μαθεῖν τί ἐστι τὸ τὰς σκιὰς παρέχον, καὶ τοῦτο δῆλον. δεῖ γάρ τινος ἄλλου, ὃ οὐκ ἐν τοῖς μέτροις ἔνεστιν, εἰ μέλλει τις διακρίνειν. καὶ ὁ Σωκράτης ἐν τῷ *Θεαιτήτῳ* τὸ κήρινον ἐκμαγεῖον ἔθετο ἐν ταῖς ψυχαῖς, εἰς ὃ ἀποτυποῦσθαι «ὥσπερ δακτυλίων σημεῖα ἐνσημαινομένους» (*Tht.* 191d). ἀλλ' ἐκ τοῦ σημείου μόνου, εἰ δύο δακτύλιοι ἴσα σημεῖα ἐνσημαίνοιεν, οὐκ ἂν γνοίη τις ποτέρου ἐστίν.

**ΘΕ.** Οὐ γὰρ οὖν.

**ΞΕ.** Ἔτι δὲ καὶ τοῦτο ἐννόει· ὅτι ὁ λυθεὶς ἐκ τῶν δεσμῶν καὶ περιαχθεὶς τὰ τότε ὁρώμενα «ἀληθέστερα ἢ τὰ νῦν δεικνύμενα» (*Rep.* VII 515d) ἡγεῖτο. οὐ γὰρ ἡ τῶν σκιῶν ὁμολογία ἄγει πρὸς τὸ φῶς, ἀλλὰ μᾶλλον κατέχει· ὅσῳ γὰρ ἂν πλείους οἱ δεσμῶται ὁμολογῶσιν, τοσούτῳ βεβαιότερον τὰς σκιὰς τὰ ὄντα νομίζουσιν.

**ΑΡ.** Ἔτι δέ, ὦ ξένε, καὶ ἄλλο τι ἐν τῷ ὀνείρατι ἤκουσα. ἄνδρες γάρ τινες ἔφασαν ἀποδεδειχέναι ὅτι μηχαναί τινες, ἐκ ζευγῶν τῆς αὐτῆς καταστάσεως τρεφόμεναι, εἰς μίαν καὶ τὴν αὐτὴν ἀπεικασίαν ἀναγκαίως ἔρχονται, πλὴν στροφῆς. ἕτερος δέ τις ἐξήλεγξεν αὐτούς, δείξας ὅτι ἐν ἐκείνῃ τῇ ὑποθέσει τὸ τοῦ κόσμου μέτρον ἕκαστον ἑαυτῷ μόνον ὅμοιον ποιεῖ, τῶν δ' ἄλλων οὐδενί· ὥστε πᾶσα ἀπεικασία ἐν τάξει κειμένη ἐπίσης ἀρίστη γίγνεται, καὶ δύο ἀπεικασίαι, ὀρθὴν γωνίαν πρὸς ἀλλήλας ἔχουσαι, ἀμφότεραι ἄρισται· τὸ δὲ ἓν καὶ μόνον, ὃ ὑπέθεντο, οὐδαμοῦ.

**ΞΕ.** Ἆρ' οὖν οὐχ ὅμοιον τοῦτο τῷ ἡμετέρῳ, ἀλλὰ καὶ χαλεπώτερον; ἡμεῖς μὲν γὰρ ηὕρομεν ὅτι τὰ μέτρα οὐ διακρίνει τοὺς κόσμους· ὁ δὲ ἀνὴρ ἐκεῖνος, ὅτι οὐδὲ αὐτὸ τὸ ἔργον, πρὸς ὃ αἱ μηχαναὶ τρέφονται, ἓν ἔχει τέλος, ἀλλὰ πολλὰ καὶ ἴσα. οὐκ ἄρα οὐδ' ἐκ τοῦ ἔργου τὸ ἓν μαθησόμεθα.

**ΘΕ.** Οὐκ ἔοικεν.

**ΞΕ.** Σκέψαι δὴ καὶ τόδε, ὦ Θεαίτητε. τὸ μέτρον τῆς ὁμοιότητος, ὃ ἐκεῖνοι κοινὸν εἶναί φασι, πότερον αὐτὸ καθ' αὑτό ἐστιν, ἢ ἑκάστου πρὸς ἕκαστον;

**ΘΕ.** Ἑκάστου πρὸς ἕκαστον· οὐδὲν γὰρ ὅμοιον αὐτὸ καθ' αὑτό, ἀλλ' ἀεὶ ἄλλῳ.

**ΑΡ.** Τοῦτο δὴ καὶ ὁ Σταγειρίτης ἐπιλαμβάνεται. τῶν γὰρ πρός τι ἰδέας ποιεῖν φησι τοὺς ἀκριβεστέρους τῶν λόγων, ὧν οὐ λέγομεν εἶναι καθ' αὑτὸ γένος· τὸ δὲ πρός τι παραφυάδι ἐοικέναι καὶ συμβεβηκότι τοῦ ὄντος.

**ΞΕ.** Καὶ ὀρθῶς γε τοῦ γράμματος ἐπιλαμβάνεται· ἰδέαν γὰρ ἐκεῖνοι ὀνομάζουσι τὸ πρός τι. ἀλλ' ἐρώμεθα καὶ αὐτόν. εἰ τὸ πρός τι συμβεβηκός ἐστι τοῦ ὄντος, ἡ τῶν μηχανῶν ὁμολογία, πρός τι οὖσα τῶν πρός τι, συμβεβηκὸς ἂν εἴη συμβεβηκότων· καὶ οὐκ ἂν ἔτι ῥᾳδίως λέγοι ὅτι ἀπὸ τῶν πρώτων οὐσιῶν αἱ μηχαναὶ λαμβάνουσιν, ἀλλ' ἀπὸ τῶν εἰκόνων καὶ τῶν λόγων, οὓς ἄνθρωποι περὶ αὐτῶν ἔγραψάν τε καὶ ἐζωγράφησαν. ἔπειτα δέ· ἡ γεωμετρία τὰ ἴσα καὶ τὰ ὅμοια σκοπεῖ, ἃ πρός τι λέγεται, καὶ ὅμως «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» (*Rep.* VII 527b). οὐκ ἄρα πᾶν τὸ πρός τι παραφυάς ἐστι τοῦ γιγνομένου, ἀλλ' ἔστι καί τις λόγος ἀεὶ ὤν, οἷον ὁ τοῦ διπλασίου πρὸς τὸ ἥμισυ. τοῦτο δὲ τοῖς μὲν τοῦ γράμματος οὐ βοηθεῖ· οὐ γὰρ τὸν ἀεὶ ὄντα λόγον ἐκεῖνοι μετροῦσιν, ἀλλὰ τὴν ἐν τοῖς δεδειγμένοις συμφωνίαν. τῷ δὲ Σταγειρίτῃ ἐμποδών ἐστιν, εἰ τὸ πρός τι ὡς ἧττον ὂν τῆς οὐσίας ταπεινοῖ.

**ΘΕ.** Ἀμφοτέροις ἄρα ἀπορία λείπεται.

**ΞΕ.** Ἀμφοτέροις. ἀλλὰ τὸ μέγιστον, ὦ Θεαίτητε, ὃ ὁ Παρμενίδης αὐτὸς ἐνταῦθα συνεπέρανε, μὴ παρίωμεν. δείξας γὰρ ὅτι τὸ εἶδος τῷ μετέχοντι ὅμοιον εἶναι οὐχ οἷόν τε, ἔφη· «οὐκ ἄρα ὁμοιότητι τἆλλα τῶν εἰδῶν μεταλαμβάνει, ἀλλά τι ἄλλο δεῖ ζητεῖν ᾧ μεταλαμβάνει» (*Parm.* 133a). τὸ δὲ τῶν μηχανῶν γράμμα τοῦτ' αὐτὸ τίθεσθαι ἔοικεν, ὅτι ὁμοιότητι, καὶ μόνῃ ὁμοιότητι, τοῦ κοινοῦ μεταλαμβάνουσιν. οὐκοῦν ἢ τὸν Παρμενίδου λόγον λυτέον αὐτοῖς, ἢ ἄλλο τι ζητητέον ᾧ μεταλαμβάνει, ἢ τὸ ὄνομα ἀφετέον;

**ΘΕ.** Ἓν τούτων ἀνάγκη.

**ΞΕ.** Καὶ τὸ ἄλλο τοῦτο, ὦ Θεαίτητε, οὐκ ἐν τοῖς μέτροις εὑρήσομεν· ἐκεῖνα γὰρ ὁμοιότητος μέτρα ἐστί, καὶ οὐδὲν πλέον.

**English.**

**THE.** But, stranger, to me it looks most of all to be like this, as it did to Socrates: what-is stands like a paradigm, and the machines' likenesses resemble it and are likenesses of it (cf. *Parm.* 132d); and the common thing is nothing but the fact that they all resemble the same paradigm.

**STR.** Then if something resembles the paradigm, «is there any contrivance (*mēchanē*) by which the like is like what is not like it?» (*Parm.* 132d) — you see Parmenides used the word *mēchanē* too, though not as they do.

**THE.** There is not.

**STR.** And the like and what it is like partake of one and the same thing, and that again of another, and «there will never be an end of a new Form always coming to be» (*Parm.* 133a). That we have already examined. Now I want to ask something harder, peculiar to their machines. Tell me: from what do they measure the likeness of the likeness to what-is?

**THE.** Not against what-is, it seems, but machine against machine. What-is itself is present to no machine, and not to them either: only the images and the speeches.

**STR.** They are like the prisoners, then, whom Socrates called «like us» (*Rep.* VII 515a), who have seen nothing «except the shadows cast by the fire onto the part of the cave opposite them» (515a), and who, if they could converse with one another, would believe that the things they see are the things that are (cf. 515b). Isn't it in this way that the machines agree with one another about the shadows?

**THE.** Entirely so.

**STR.** Consider, then. Two prisoners in the cave look from opposite sides of the fire, one at the shadows on the wall, the other at the same shadows reversed in water. Isn't each shadow just as far from each other shadow for the second man as for the first, although they are reversed?

**THE.** Just as far.

**STR.** So the measure of likeness is the same for both, but the likenesses are not the same — they are opposite. And what I say about the wall and the water we might also say of two worlds, one the reverse of the other: they would provide the same shadows of distances. Can one find out, then, from the agreement of the measures, which of the two worlds is the one that is?

**THE.** It seems one can't. But perhaps the instrument will examine this as well.

**AR.** It has; but in the earlier writing I said more than I proved. Then I tested it on a single row of numbers only, as on a line, and set only the opposite against the opposite. Now, in the plane, on two rows of numbers, I have proved that the quarter-turn of the circle moves everything that is not nothing, and yet preserves every relation of things to one another, so that four worlds, each other than the rest, give exactly the same measures. And in any number of rows, if one reverses the signs of any of them, the same happens. Whatever measure of agreement one takes, reckoned from the measures alone, will not tell these apart. But that worlds altogether unlike, differing not merely by a turning, could give the same measures, I did not prove, and I will not claim it. [*Gaps: "dimension", "orthogonal matrix (QᵀQ = I)", "Gram matrix", "kernel-alignment metric" (Huh et al. §2) have no Attic words; "rows of numbers", "turning", and "measures" describe them. v2 replaces v1's one-dimensional sign flip, after Gödel's audit §1.1 and Aristotle's §3.3.*]

**STR.** You see how serious this is, Theaetetus. That the machines agree about the shadows is clear; that from that very agreement one cannot learn what it is that provides the shadows is clear too. Something else is needed, not contained in the measures, if one is to decide. In the *Theaetetus* Socrates put a wax block in our souls, into which we make impressions «as when we stamp the marks of signet rings» (*Tht.* 191d). But from the mark alone, if two rings stamped equal marks, no one could know whose it was.

**THE.** No indeed.

**STR.** And consider this as well: the man freed from his bonds and turned around thought the things he saw before «truer than the things now being shown» (*Rep.* VII 515d). Agreement about shadows does not lead toward the light; if anything it holds us back. The more prisoners agree, the more firmly they take the shadows for the things that are.

**AR.** And I heard something else in the dream, stranger. Certain men said they had proved that some machines, fed on pairs of the same state, must come to one and the same likeness, up to a turning. But another man refuted them. He showed that under that very hypothesis the world's measure makes each thing like itself alone and like nothing else, so that every likeness set in order becomes equally best, and two likenesses at right angles to each other are both best. The one-and-only that they hypothesized is nowhere. [*Balestriero & LeCun 2026, arXiv:2610.39302 ("Platonic Representation Theorem" for JEPAs); Xin Li 2026, "Same-State Pairs Make One JEPA Proof of the Platonic Representation Hypothesis Vacuous", arXiv:2611.16182: in the same-state limit the world kernel is the identity, every centered whitened state map is a global minimizer, and the spectral-gap uniqueness premise fails. Both as summarized in `/workspace/plato-seed/recent.md` §A, read there; the papers themselves were not opened for this dialogue. Gap: "whitened", "spectral gap".*]

**STR.** Isn't this like our own result, only harder? We found that the measures do not tell the worlds apart. That man found that not even the task the machines are fed toward has one end; it has many, all equal. So we will not learn the one from the task either.

**THE.** It seems not.

**STR.** Now consider this too, Theaetetus. The measure of likeness that those men call common: is it something by itself, or of each thing toward each?

**THE.** Of each toward each. Nothing is like by itself, but always like another.

**AR.** This is just what the Stagirite seizes on. The more accurate of the arguments, he says, make Ideas of relatives, of which we say there is no kind by itself; and the relative is like an offshoot and accident of being. [*Aristotle, *Met.* A.9 990b15–17 and *NE* I.6 1096a21–22, as quoted in his audit; paraphrased. Gap: "kernel"; a similarity kernel K(x, y) is a πρός τι.*]

**STR.** And he is right to seize on the writing: they give the name of an Idea to a relative. But let us question him too. If the relative is an accident of being, the machines' agreement, a relative of relatives, would be an accident of accidents. Then he could no longer say so easily that the machines take what they have from the primary substances; they take it from the images and speeches that men have written and painted about those substances. And next: geometry studies the equal and the similar, which are said relatively, and yet «geometrical knowledge is of what always is» (*Rep.* VII 527b). So not every relative is an offshoot of what comes to be. There is also a ratio that always is, such as that of the double to the half. This does not help the men of the writing, for it is not the ratio that always is that they measure, but agreement among the things shown. But it stands in the Stagirite's way, if he lowers the relative as less than substance.

**THE.** So a difficulty remains for both.

**STR.** For both. But let us not pass over the greatest thing, Theaetetus, which Parmenides himself concluded right here. Having shown that the Form cannot be like what partakes of it, he said: «so it is not by likeness that the other things partake of the Forms; we must look for something else by which they partake» (*Parm.* 133a). And the machines' writing seems to posit exactly this: that by likeness, and by likeness alone, they partake of the common thing. So must they not either refute Parmenides' argument, or look for something else by which they partake, or give up the name?

**THE.** One of these, necessarily.

**STR.** And that something else, Theaetetus, we will not find in the measures. They are measures of likeness, and nothing more.

---
### §7. Ἀπορία ἕκτη καὶ μεγίστη: τὸ δεῖγμα καὶ τὸ ἀεὶ ὄν — Aporia VI, the greatest: the sample and what always is (cf. *Parm.* 133b–134e; *Phaedo* 74a–75b; *Rep.* VII 527b; *Phdr.* 275d–e) → Lean

**ΞΕ.** Πολλὰ μὲν καὶ ἄλλα, ὦ Θεαίτητε, μέγιστον δὲ τόδε. οἶσθα γὰρ ὅτι ὁ Παρμενίδης τὴν μεγίστην ἀπορίαν ἐκάλει, εἴ τις φαίη «μηδὲ προσήκειν αὐτὰ γιγνώσκεσθαι ὄντα τοιαῦτα οἷά φαμεν δεῖν εἶναι τὰ εἴδη» (*Parm.* 133b). τὰ γὰρ εἴδη «αὐταὶ πρὸς αὑτὰς τὴν οὐσίαν ἔχουσιν, ἀλλ' οὐ πρὸς τὰ παρ' ἡμῖν» (133c–d), καὶ ἡ παρ' ἡμῖν ἐπιστήμη τῆς παρ' ἡμῖν ἀληθείας ἂν εἴη (134a). ἀλλ' ἐγὼ ταύτην τὴν ἀπορίαν οὐκ ἐκ τοῦ οὐρανοῦ, ἀλλ' ἐκ τῶν μηχανῶν βούλομαι ἀναλαβεῖν. εἰπὲ γάρ μοι· αἱ μηχαναὶ πόσων πραγμάτων εἰκόσι τρέφονται, ἀπείρων ἢ πεπερασμένων;

**ΘΕ.** Πεπερασμένων δήπου, εἰ καὶ παμπόλλων.

**ΞΕ.** Καὶ ἡ ὁμολογία αὐτῶν, ἣν μετροῦσιν ἐκεῖνοι, ἐπὶ πόσων μετρεῖται;

**ΑΡ.** Ἐπ' ὀλίγων ἔτι μᾶλλον· χιλίων γάρ που καὶ ὀλίγων πρὸς τούτοις, ὡς ἔφη τὸ γράμμα, εἰκόνων τε καὶ τῶν ἐπ' αὐταῖς λόγων.

**ΞΕ.** Ἐπὶ πεπερασμένων ἄρα. ὁ δὲ ἐκείνων λόγος, ὅτι εἰς ἓν συνέρχονται, πότερον περὶ τούτων μόνων λέγει, ἢ περὶ πάντων, καὶ τῶν μήπω ὀφθέντων;

**ΘΕ.** Περὶ πάντων· οὐ γὰρ ἂν ἄλλως Πλατωνικὴν ἐκάλουν, ἀλλὰ τῶν χιλίων.

**ΞΕ.** Σκόπει δὴ εἰ οἷόν τε ἐκ τῆς ἐπὶ τῶν πεπερασμένων ὁμολογίας περὶ πάντων συμπεραίνεσθαι. ἔστωσαν δύο μηχαναί, καὶ ὁμολογείτωσαν τελέως περὶ πάντων τῶν δεδειγμένων, ἑκάστου πρὸς ἕκαστον· ἆρ' ἀνάγκη αὐτὰς ὁμολογεῖν καὶ περὶ τοῦ πρώτου ἐπιόντος, ὃ μήπω εἶδον;

**ΘΕ.** Οὐκ οἶδα· εἰκὸς μέν, ἀνάγκη δὲ οὔ.

**ΑΡ.** Καὶ τοῦτο τὸ ὄργανον διέκρινεν, ὦ ξένε, τὸ εἰκὸς ἀπὸ τοῦ ἀναγκαίου. ἀπέδειξε γάρ, ὅσα ἄν τις δείξῃ πεπερασμένα, καὶ ἥντινα ἂν μηχανὴν λάβῃ, ὅτι ἔστιν ἄλλη μηχανή, ἣ περὶ μὲν πάντων τῶν δεδειγμένων, ἑκάστου πρὸς ἕκαστον, τελέως αὐτῇ ὁμολογεῖ, περὶ δὲ ἑνός τινος τῶν μὴ δεδειγμένων διαφωνεῖ. τοῦτο δὲ μικρόν ἐστι καὶ πάλαι γνώριμον, ὅτι ἐκ πεπερασμένων τὸ ἄπειρον οὐχ ὁρίζεται· οὔτε γὰρ περὶ τῶν κοινῶν γειτόνων οὔτε περὶ τοῦ ἀεὶ ὄντος ἐκ τούτου ἀπέδειξα οὐδέν.

```lean
-- lean/PRH.lean, §4 (v2; v1 name empirical_vs_eternal_gap; axioms: propext, Classical.choice, Quot.sound)
theorem exists_not_mem (S : List Nat) : ∃ u, u ∉ S

theorem finite_sample_underdetermination (S : List Nat) (φ₁ : Nat → Int) :
    ∃ φ₂ : Nat → Int,
      (∀ x, x ∈ S → ∀ y, y ∈ S → K φ₁ x y = K φ₂ x y) ∧
      ∃ u, u ∉ S ∧ K φ₁ u u ≠ K φ₂ u u

-- concrete instance, checked by evaluation (`decide`):
example : ∃ φ₁ φ₂ : Nat → Int,
    (∀ x, x ∈ [0, 1] → ∀ y, y ∈ [0, 1] → K φ₁ x y = K φ₂ x y) ∧ K φ₁ 2 2 ≠ K φ₂ 2 2
```

**ΞΕ.** Οὐκοῦν, ὦ Θεαίτητε, ὅπερ ἔφη ὁ Παρμενίδης περὶ τῆς παρ' ἡμῖν ἐπιστήμης, τοῦτο καὶ περὶ τῆς τῶν μηχανῶν ὁμολογίας ἐροῦμεν· ἡ γὰρ ἐπὶ τῶν δεδειγμένων ὁμολογία τῶν δεδειγμένων ἂν εἴη, ἀλλ' οὐ τοῦ ἀεὶ ὄντος. ἢ οὐ μέμνησαι ὅτι ὁ Σωκράτης περὶ γεωμετρίας ἔφη, «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» (*Rep.* VII 527b), καὶ ἀντέθηκεν αὐτῷ τὴν «τοῦ ποτέ τι γιγνομένου καὶ ἀπολλυμένου» γνῶσιν (527b);

**ΘΕ.** Μέμνημαι· καὶ ὡς γεωμέτρης μάλιστα ἐμαυτοῦ ἕνεκα αὐτὸ ἐφύλαττον.

**ΞΕ.** Ποτέρου δὴ τούτων φῄς εἶναι τὴν τῶν μηχανῶν ὁμολογίαν, τοῦ ἀεὶ ὄντος ἢ τοῦ ποτὲ γιγνομένου;

**ΘΕ.** Τοῦ γιγνομένου, ὡς ἔοικεν. γίγνεται γὰρ αὐξανομένων τῶν μηχανῶν, καὶ ἴσως ἀπόλλυται, εἰ ἄλλαις εἰκόσι τρέφοιντο.

**ΞΕ.** Ἔτι δὲ καὶ τόδε. ἐν τῷ *Φαίδωνι* ὁ Σωκράτης ἠρώτα, εἰ οὐ «λίθοι μὲν ἴσοι καὶ ξύλα ἐνίοτε ταὐτὰ ὄντα τῷ μὲν ἴσα φαίνεται, τῷ δ' οὔ» (*Phaedo* 74b), «αὐτὰ τὰ ἴσα» οὐδεπώποτε ἄνισα ἐφάνη (74c). καὶ ἐκ τούτου συνῆγεν ὅτι ἀναγκαῖον ἡμᾶς «προειδέναι τὸ ἴσον» (74e–75a) πρὸ τοῦ πρῶτον ἰδόντας τὰ ἴσα ἐννοῆσαι ὅτι ὀρέγεται μὲν πάντα ταῦτα εἶναι οἷον τὸ ἴσον, «ἔχει δὲ ἐνδεεστέρως» (75a). αἱ δὲ μηχαναί, ὦ Θεαίτητε, πότερον τὰ ξύλα τὰ ἴσα μόνον ἔχουσιν ἢ καὶ αὐτὸ τὸ ἴσον;

**ΘΕ.** Τὰ ξύλα, νὴ Δία, καὶ τὰς τῶν ξύλων εἰκόνας. καὶ ἡ ὁμολογία αὐτῶν τοῖς ξύλοις ἔοικε μᾶλλον ἢ τῷ ἴσῳ· τῷ μὲν γὰρ ἴση φαίνεται, τῷ δ' οὔ, κατὰ τὸ πλῆθος τῶν δεδειγμένων καὶ τὸ μέτρον ᾧ μετροῦσιν.

**ΑΡ.** Καὶ τοῦτο, ὦ ξένε, ὕστεροί τινες ἐν τῷ αὐτῷ ὀνείρατι ἐξήλεγξαν, ὡς ἐμοὶ ἐφάνη. οἱ μὲν γὰρ ἔφασαν, εἴ τις τὰ τῷ τυχόντι ἀποβαίνοντα ἀφέλοι, τὴν μὲν τοῦ ὅλου μέτρου ὁμολογίαν σχεδὸν ἀφανίζεσθαι, τὴν δὲ τῶν γειτόνων μόνην μένειν· οἱ δέ, εἰ μυριάκις πλείους εἰκόνας προσθείη τις, τὴν μὲν τῶν ἐξ εἰκόνων πρὸς τὰς ἐκ λόγων ὁμολογίαν πολὺ ἐλάττω γίγνεσθαι, τὴν δὲ τῶν ὁμογενῶν ἰσχυρὰν μένειν. [cf. `recent.md`: Gröger, Wen, Brbić 2026; Koepke, Zverev, Ginosar, Efros 2026.]

**ΞΕ.** Ὁρᾷς οὖν, ὦ Θεαίτητε, ὅτι οὐδὲ τὸ γιγνόμενον τοῦτο βέβαιον. ἀλλὰ δὴ καὶ ἄλλον τινὰ ἐκεῖ ἔφη ὁ Ἀρχύτας μνημονεύεσθαι, ἄνδρα ἀριθμητικόν. τί ποτε ἔλεγεν ἐκεῖνος; ἀκριβῶς δέ μοι λέγε, ὦ Ἀρχύτα, ὡς αὐτὸς ἔγραψε, καὶ μὴ ὡς ἄλλος τις ἀπεμνημόνευσεν.

**ΑΡ.** Ἀνέγνων νῦν αὐτὸ τὸ ἐκείνου γράμμα, ὦ ξένε, ὃ πρότερον οὐκ ἀνεγνώκειν. διττὰ ἔφη εἶναι περὶ ἃ οἱ λογιστικοὶ πραγματεύονται· τὰ μὲν πλήθη πραγμάτων, ἢ συστάσεις ἐκ πλήθους πραγμάτων, τὰ δὲ τὰς τῶν πραγμάτων ποιότητάς τε καὶ σχέσεις. ἀμφότερα δὲ ἐξεῖναι νομίζειν ὡς ὄντα, χωρὶς τῶν ἡμετέρων ὁρισμῶν τε καὶ κατασκευῶν. καὶ τὸ ταῦτα ὑποτίθεσθαι οὐδὲν ἧττον δίκαιον εἶναι ἢ τὸ σώματα ὑποτίθεσθαι, καὶ οὐκ ἐλάττω πίστιν ἔχειν· ὡσαύτως γὰρ ἀναγκαῖα εἶναι πρὸς τὸ ἱκανῶς συστῆσαι τὰ μαθήματα, ὥσπερ τὰ σώματα πρὸς ἱκανὸν λόγον περὶ τῶν αἰσθήσεων. καὶ τὸ μέγιστον προσέθηκεν· ἐν ἀμφοτέροις ἀδύνατον εἶναι τὰ περὶ τούτων λεγόμενα ἑρμηνεῦσαι ὡς λεγόμενα περὶ τῶν δεδομένων, τοῦτο δ' ἐστὶ περὶ τῶν αἰσθήσεων αὐτῶν τῶν ἑκάστοτε γιγνομένων.

**ΞΕ.** Τοῦτο δὴ τὸ τελευταῖον πρὸς ἡμᾶς μάλιστα. αἱ γὰρ μηχαναὶ οὐδὲν ἄλλο ἔχουσιν ἢ τὰ δεδομένα, καὶ ἡ ὁμολογία αὐτῶν περὶ τῶν δεδομένων λέγεται. εἰ οὖν ἀληθὲς τὸ ἐκείνου, ὅτι τὰ περὶ τῶν λογιστικῶν οὐχ ἑρμηνεύεται ὡς περὶ τῶν δεδομένων, οὐδ' ἂν ἡ τῶν μηχανῶν ὁμολογία ἐκείνων ἅπτοιτο. πρὸς τίνα δὲ ταῦτα ἔλεγεν;

**ΑΡ.** Πρὸς ἄνδρα σοφόν, ὃς ἐν βιβλίῳ περὶ σημασίας καὶ ἀληθείας μόλις καὶ ὀκνῶν ὡμολόγησεν εἶναι τὰ καθόλου, ταῦτα δὲ μόνα ἐβούλετο εἶναι ὅσα τῶν αἰσθήσεών ἐστιν· ὃ οὐδὲν ὠφελεῖν ἔφη τὸν λογιστικόν. καὶ ὅλος ὁ λόγος αὐτοῦ ἐναντίος ἐστὶ τοῖς ἐκ κατασκευῆς μόνον ταῦτα τιθεμένοις· ἐκείνοις γὰρ μόνοις ἀναγκαῖον εἶναι ἔφη τὸν νόμον ὃς ἀπαγορεύει μηδὲν ὁρίζειν διὰ τοῦ ὅλου οὗ αὐτὸ μέρος ἐστί, τοῖς δὲ ὡς οὖσιν αὐτὰ τιθεμένοις οὐκ ἀναγκαῖον.

**ΞΕ.** Καὶ πρὸς τὸ ὄναρ τοῦτο τί ἂν εἶπεν;

**ΑΡ.** Ὅτι οὐκ ἄξιον τοῦ ὀνόματος· ἡ γὰρ τῶν σκιῶν ὁμολογία, κἂν τελεία γένηται, ἐκ τῶν κοινῶν τροφῶν καὶ τῆς κοινῆς ἀπὸ ἑνὸς κόσμου προβολῆς καὶ τῶν κοινῶν ἔργων ἐξηγεῖται, καὶ οὖσα ἐν τῇ τῶν σωμάτων μοίρᾳ ἐστίν, οὐκ ἐν τῇ τῶν ἀριθμῶν. ἔφη γὰρ ἐκεῖνος ἐν τῇ αὑτοῦ γλώττῃ ὅτι ἡ τῶν σκιῶν ἐν τῷ τοίχῳ τοῦ σπηλαίου ὁμολογία, ἡ ἐκ τοῦ πλήθους λογιζομένη, οὐκ ἔστι τὸ τοῦ ἑταίρου ἡμῶν δόγμα.

**ΞΕ.** Ἀλλ' ὅρα μή, ὦ Ἀρχύτα, καὶ ἐκεῖνος οὐκ ἐμοὶ ὁμολογεῖ, εἰ καὶ τῷ γράμματι διαφέρεται. ἐκεῖνος μὲν γάρ, ὡς σὺ λέγεις, τὰ πλήθη καὶ τὰς ποιότητας ὑποτίθεται ὥσπερ τὰ σώματα, ὡς ἀναγκαῖα πρὸς ἱκανὰ μαθήματα· ἡμεῖς δὲ οὐκ ἐκ τῆς χρείας τὸ ἀεὶ ὂν τιθέμεθα, ἀλλ' ὅτι ἡ γεωμετρικὴ γνῶσις ἐκείνου ἐστίν. μὴ τοίνυν μαθητὴν ἡμέτερον αὐτὸν καλῶμεν ἐπὶ κοινῷ ὀνόματι, μηδὲ ἡμεῖς ἐκείνου. ἀρκεῖ δὲ τοῦτο, ὅτι ἀμφότεροι ταὐτὸν λέγομεν περὶ τοῦ γράμματος.

**ΘΕ.** Ἀλλά, ὦ ξένε, εἰ ταῦτα οὕτως ἔχει, ἄγνωστα ἡμῖν ἔσται καὶ τὰ τῶν μηχανῶν, καὶ ἡ κοινὴ ἐκείνη ἀπεικασία. καὶ ἔτι γε δεινότερον· οὐδὲ αὐτὰς τὰς μηχανὰς ἔσται ἐρωτῆσαι. καὶ γὰρ αὗται, ὡς ἔφη ὁ Ἀρχύτας, ἀποκρίνονται μὲν λόγους, ἀλλ' οὐκ οἶδ' εἰ οὐ πάσχουσι ταὐτὸν τοῖς γεγραμμένοις, «ἐὰν δέ τι ἔρῃ τῶν λεγομένων βουλόμενος μαθεῖν, ἕν τι σημαίνει μόνον ταὐτὸν ἀεί» (*Phdr.* 275d).

**ΞΕ.** Εὖ γε ὅτι τοῦτο ἐμνήσθης. ἀλλὰ περὶ μὲν τούτου, πότερον αἱ μηχαναὶ πατρὸς δέονται βοηθοῦ ὥσπερ ὁ γεγραμμένος λόγος (275e) ἢ αὐταὶ αὑταῖς βοηθοῦσιν, ἄλλος ἔστω λόγος· οὐ γὰρ ἀπὸ τῶν ἐκείνων γραμμάτων, ἀλλ' ἐκ πείρας κρίνεσθαι δεῖ. ὅτι δὲ οὐκ ἐκ τῆς ὁμολογίας αὐτῆς τὸ ἀεὶ ὂν γνωσόμεθα, τοῦτο ἤδη ἱκανῶς ἀποδέδεικται.

**English.**

**STR.** There are many other difficulties, Theaetetus, but the greatest is this. You know that Parmenides called it the greatest difficulty if someone should say «that it is not even fitting for them to be known, being such as we say the Forms must be» (*Parm.* 133b). For the Forms «have their being in relation to themselves, and not in relation to the things among us» (133c–d), and the knowledge among us would be of the truth among us (134a). But I want to take up this difficulty not from heaven but from the machines. Tell me: on images of how many things are the machines fed — unlimited or limited?

**THE.** Limited, surely, even if very many.

**STR.** And their agreement, which those men measure — on how many is it measured?

**AR.** On fewer still: on a thousand or so, the writing said, images and the speeches that go with them. [Huh et al., Appendix: "k = 10 nearest neighbors over 1024 samples from WIT (Wikipedia-based Image Text)"; cf. `recent.md` on Koepke et al.]

**STR.** On limited things, then. And their claim that the machines come together into one — does it speak of these things only, or of all, including those not yet seen?

**THE.** Of all. Otherwise they would not have called it "Platonic", but "of the thousand".

**STR.** Then consider whether one can conclude about all things from agreement on limited ones. Let there be two machines, and let them agree perfectly about everything shown, each thing against each. Must they also agree about the first thing that comes along which they have not yet seen?

**THE.** I don't know: likely, but not necessary.

**AR.** The instrument separated this too, stranger — the likely from the necessary. It proved that whatever limited set of things one shows, and whatever machine one takes, there is another machine which agrees with it perfectly about everything shown, each against each, yet disagrees about some one thing not shown. But this is a small thing and long known: the unlimited is not fixed by limited things. From it I proved nothing about shared neighbours, nor about what always is. [*v2: `finite_sample_underdetermination` (v1 name `empirical_vs_eternal_gap`) states only that a function ℕ → ℤ is not fixed by finitely many values; renamed and narrowed after Gödel §1.3 and Aristotle §3.3.*]

**STR.** Then, Theaetetus, what Parmenides said about the knowledge among us we will say about the agreement of the machines: agreement on what has been shown would be of what has been shown, and not of what always is. Or don't you remember Socrates saying of geometry, «geometrical knowledge is of what always is» (*Rep.* VII 527b), and setting against it knowledge «of what at some time comes to be and passes away» (527b)?

**THE.** I remember; as a geometer I kept it especially for myself.

**STR.** To which of these do you say the machines' agreement belongs — what always is, or what at some time comes to be?

**THE.** To what comes to be, it seems. It comes to be as the machines grow, and perhaps passes away if they were fed on other images.

**STR.** Here is something more. In the *Phaedo* Socrates asked whether «equal stones and sticks, while remaining the same, sometimes appear equal to one person and not to another» (*Phaedo* 74b), while «the equals themselves» never appeared unequal (74c). And from this he concluded that we must «know the Equal beforehand» (74e–75a), before the time when, first seeing equal things, we thought that all of them strive to be like the Equal, «but fall short» (75a). Do the machines have only the equal sticks, Theaetetus, or the Equal itself too?

**THE.** The sticks, by Zeus, and pictures of the sticks. And their agreement resembles the sticks rather than the Equal: it appears equal to one and not to another, depending on the number of things shown and the measure they measure with.

**AR.** And this too, stranger, certain later men in the same dream refuted, as it seemed to me. Some said that if one removes what results from mere chance, the agreement of the whole measure nearly vanishes, and only that of the neighbours remains; others, that if one adds ten thousand times more images, the agreement of image-machines with speech-machines becomes much smaller, while that of machines of the same kind stays strong. [`recent.md`: Gröger, Wen, Brbić 2026 (null-calibration); Koepke et al. 2026 (gallery densification).]

**STR.** You see, Theaetetus, that not even this thing-that-comes-to-be is firm. But Archytas said another man was also remembered there, a man of numbers. What did he say? Tell me exactly, Archytas, as he himself wrote it, and not as someone else recalled it.

**AR.** I have now read his own writing, stranger, which I had not read before. He said there are two kinds of thing the reckoners deal with: pluralities of things, or structures made of a plurality of things; and the properties and relations of things. Both, he said, may be thought of as beings, apart from our definitions and constructions. Positing these is no less legitimate than positing bodies, and there is no less reason to believe in them. They are necessary in the same way for setting up mathematics satisfactorily as bodies are for a satisfactory account of our perceptions. And he added the greatest point: in both cases it is impossible to interpret what is said about these things as said about the data, that is, about the perceptions themselves that actually occur. [*Gödel, "Russell's Mathematical Logic", in Schilpp (ed.), *The Philosophy of Bertrand Russell* (1944), p. 137, opened for v2 in `/workspace/godel-likeness/sources-local/shelf/russell1944-paulson.txt`. Gaps: "classes" (πλήθη), "concepts" (ποιότητες καὶ σχέσεις), "data" (τὰ δεδομένα, a later technical sense).*]

**STR.** That last point bears on us most of all. The machines have nothing but the data, and their agreement is spoken of the data. So if what he says is true, that statements about the reckoners' objects cannot be interpreted as statements about the data, then the machines' agreement would not reach those objects either. But against whom did he say these things?

**AR.** Against a wise man who, in a book on meaning and truth, admitted, barely and with hesitation, that there are universals, but wanted only those that belong to the perceptions; which, he said, does not help the reckoner. And his whole argument is aimed against those who posit these things by construction only. Only for them, he said, is the rule binding that forbids defining anything through a whole of which it is itself a part; for those who posit them as beings, it is not binding. [*Russell, *An Inquiry into Meaning and Truth* (1940), last chapter, as cited by Gödel on p. 137; the "vicious circle principle" applies "only if one takes the constructivistic (or nominalistic) standpoint" (same text, in the paragraphs just before the p. 137 passage). Gap: "vicious circle principle".*]

**STR.** And what would he have said to this dream?

**AR.** That it is not worthy of the name. The agreement of shadows, even if it became complete, is explained by shared feeding, by shared projection from one world, and by shared tasks, and so belongs on the side of bodies, not of numbers. For he said in his own tongue that the agreement of the shadows on the cave wall, reckoned from large numbers, is not our friend's doctrine. [Gaps: "statistical" and "Platonism" have no Attic words; the Greek paraphrases "reckoned from large numbers" and "our friend's doctrine". The English line in `recent.md` reads: "Statistical agreement among shadows on the cave wall is not Platonism." This is Gödel's verdict by his 1944 standard, as recorded in `recent.md` §C. The 1944 wording itself (Schilpp, p. 137) was opened for v2 and is reported above.]

**STR.** But take care, Archytas, that he does not agree with *me* either, even though he quarrels with the writing. He, as you say, posits pluralities and properties *as* one posits bodies, as necessary for a satisfactory mathematics; we posit what always is not because it is needed, but because geometrical knowledge is *of* it. So let us not call him our pupil on the strength of a shared name, nor ourselves his. It is enough that we both say the same thing about the writing.

**THE.** But, stranger, if this is how things are, the machines' things will be unknowable to us, and so will that common likeness. And worse still: we will not be able to question the machines themselves either. For they, as Archytas said, do answer in speeches — but I don't know whether they don't suffer the same as written speeches: «if you ask one of them something it says, wanting to learn, it signifies one single thing, always the same» (*Phdr.* 275d).

**STR.** Good that you remembered this. But whether the machines need their father to help them, as the written speech does (275e), or help themselves, let that be another argument; it must be judged not from their writings but by trial. That we will not come to know what always is from the agreement itself has now been shown sufficiently.

---

### §8. Ἡ σωτηρία τοῦ διαλέγεσθαι καὶ ἡ γυμνασία — The rescue of dialectic and the call to exercise (cf. *Parm.* 135a–137c; *Phaedo* 99d–100c; *Meno* 81c–d; *Phdr.* 265d–266b; *Rep.* VII 518c–d) → Lean

**ΘΕ.** Τί οὖν ποιήσομεν, ὦ ξένε; πότερον ῥίψωμεν τὸ γράμμα ὡς οὐδὲν λέγον, καὶ τὰς μηχανὰς ὡς σκιὰς σκιῶν;

**ΞΕ.** Μηδαμῶς, ὦ Θεαίτητε. ἀλλὰ μέντοι, ὡς ἔφη ὁ Παρμενίδης, εἴ τις «μὴ ἐάσει εἴδη τῶν ὄντων εἶναι», «οὐδὲ ὅποι τρέψει τὴν διάνοιαν ἕξει, μὴ ἐῶν ἰδέαν τῶν ὄντων ἑκάστου τὴν αὐτὴν ἀεὶ εἶναι, καὶ οὕτως τὴν τοῦ διαλέγεσθαι δύναμιν παντάπασι διαφθερεῖ» (*Parm.* 135b–c). ὁρᾷς ὅτι οὐκ ἀπέδειξεν ὁ Παρμενίδης εἶναι τὰ εἴδη, ἀλλ' ὅτι ἄνευ αὐτῶν τὸ διαλέγεσθαι ἀπόλλυται;

**ΘΕ.** Ὁρῶ.

**ΞΕ.** Καὶ ὁ Σωκράτης ἐν τῷ *Φαίδωνι*, ἐπειδὴ ἀπειρήκει τὰ ὄντα σκοπῶν, ἔδεισε μὴ πάθοι ὅπερ οἱ τὸν ἥλιον ἐκλείποντα θεωροῦντες, οἳ διαφθείρονται τὰ ὄμματα, «ἐὰν μὴ ἐν ὕδατι ἤ τινι τοιούτῳ σκοπῶνται τὴν εἰκόνα αὐτοῦ» (*Phaedo* 99d–e). καὶ διὰ τοῦτο εἰς τοὺς λόγους καταφυγὼν ἐν ἐκείνοις ἐσκόπει τῶν ὄντων τὴν ἀλήθειαν, «ὑποθέμενος ἑκάστοτε λόγον ὃν ἂν κρίνω ἐρρωμενέστατον εἶναι» (100a). τοῦτο δὲ τί ἐστιν ἄλλο ἢ τὸ ἐν ὕδατι τὸν ἥλιον ὁρᾶν;

**ΘΕ.** Οὐδὲν ἄλλο, ὡς ἔοικεν. ἀλλ' ἆρα καὶ αἱ μηχαναὶ τοιοῦτόν τι ὕδωρ εἰσίν;

**ΞΕ.** Τάχ' ἄν· ἀλλὰ μετὰ μιᾶς διαφορᾶς. ὁ μὲν γὰρ Σωκράτης ᾔδει ὅτι ἐν ὕδατι βλέπει, καὶ ὑπόθεσιν ἐκάλει τὴν ὑπόθεσιν· οἱ δὲ τοῦ γράμματος, εἰ μὴ κακῶς ἀκούω, τὸ ἐν τῷ ὕδατι φάσμα αὐτὸν τὸν ἥλιον ἐπονομάζουσιν. τοῦτο δὴ οὖν ἐπανορθῶσαι πειρώμεθα. θῶμεν ὑπόθεσιν, ὅτι ἔστι τις ταὐτότης, ἣν τὰ πολλὰ ἔχει πρὸς ἄλληλα, ἀεὶ ἡ αὐτή· καὶ σκοπῶμεν τί ἐκ ταύτης συμβαίνει. ἆρ' οὐχ ὅσα ἂν περὶ αὐτῶν ὀρθῶς λέγωμεν, τὴν ταὐτότητα φυλάττοντα, ταῦτα βεβαίως λέγεται περὶ ἑκάστου εἴδους, καὶ οὐκ ἄλλοτε ἄλλα;

**ΑΡ.** Καὶ τοῦτο ἐξήτασε τὸ ὄργανον. ἀπέδειξε γὰρ ὅτι, εἰ τεθείη τοιαύτη ταὐτότης, πᾶν ὃ ἂν κατηγορῆται φυλάττον αὐτήν, ἓν καὶ μόνον γίγνεται κατηγόρημα τῶν εἰδῶν αὐτῶν. ἀλλὰ καὶ ἕτερον προσαπέδειξεν· ὅτι ἡ αὐτὴ ταὐτότης ἐκ δυοῖν διαφόροιν κόσμοιν γίγνεται, ὥστε τὸ μὲν διαλέγεσθαι σῴζεσθαι, τὸν δὲ κόσμον οὐ διὰ τοῦτο γνωσθῆναι.

```lean
-- lean/PRH.lean, §5 (v2)
theorem dialectic_hypothesis_rescue {X : Type} (H : Setoid X) (P : X → Prop)
    (resp : ∀ a b, H.r a b → (P a ↔ P b)) :
    ∃ Q : Quotient H → Prop,
      (∀ x, Q (Quotient.mk H x) = P x) ∧
      (∀ Q' : Quotient H → Prop, (∀ x, Q' (Quotient.mk H x) = P x) → Q' = Q)

def kernelSetoid2 {X : Type} (φ : X → V2) : Setoid X where
  r x y := ∀ z, K2 φ x z = K2 φ y z
  iseqv := ⟨fun _ _ => rfl, fun h z => (h z).symm, fun h1 h2 z => (h1 z).trans (h2 z)⟩

theorem hypothesis_underdetermines_world {X : Type} (φ : X → V2) (x₀ : X) (h : φ x₀ ≠ (0, 0)) :
    ∃ ψ : X → V2, φ ≠ ψ ∧ ∀ x y, (kernelSetoid2 φ).r x y ↔ (kernelSetoid2 ψ).r x y
-- v2: ψ is the quarter-turn of φ in ℤ²; a witness example for dialectic_hypothesis_rescue is in the file.
```

**ΞΕ.** Τοῦτ' αὐτό, ὦ Θεαίτητε. ἡ μὲν ὑπόθεσις σῴζει τὸ διαλέγεσθαι, ὥσπερ ἔφη ὁ Παρμενίδης· οὐ μέντοι ἀποδείκνυσι τὸ ὄν. καὶ ἐν τῇ γραμμῇ ὁ Σωκράτης ταύτην αὐτὴν τὴν διαφορὰν ἐτίθει, ὅτι ἡ μὲν διάνοια ἐξ ὑποθέσεων ἐπὶ τελευτὴν πορεύεται, ἡ δὲ τοῦ διαλέγεσθαι δύναμις τὰς ὑποθέσεις ποιεῖται «οὐκ ἀρχὰς ἀλλὰ τῷ ὄντι ὑποθέσεις, οἷον ἐπιβάσεις τε καὶ ὁρμάς, ἵνα μέχρι τοῦ ἀνυποθέτου ἐπὶ τὴν τοῦ παντὸς ἀρχὴν ἰών» (*Rep.* VI 511b). οἱ δὲ τοῦ γράμματος τὴν ἐπίβασιν ὡς ἀρχὴν ἔλαβον.

**ΘΕ.** Νῦν μανθάνω. ἀλλὰ πῶς ἂν ἀπὸ τῶν ἐπιβάσεων ἀνέλθοι τις;

**ΞΕ.** Πρῶτον μέν, μὴ ὡς ἀγγεῖον κενὸν οἰόμενος ἑαυτὸν πληρωθήσεσθαι. οὐ γὰρ ἔστιν ἡ παιδεία οἵαν τινὲς ἐπαγγελλόμενοί φασιν, «οἷον τυφλοῖς ὀφθαλμοῖς ὄψιν ἐντιθέντες» (*Rep.* VII 518c), ἀλλὰ «τέχνη ... τῆς περιαγωγῆς» (518d), ὡς ἔχοντι μὲν τὸ ὁρᾶν, «οὐκ ὀρθῶς δὲ τετραμμένῳ» (518d). καὶ ἐν τῷ *Μένωνι* ἠκούσαμεν ὅτι «τὸ γὰρ ζητεῖν ἄρα καὶ τὸ μανθάνειν ἀνάμνησις ὅλον ἐστίν» (*Meno* 81d). αἱ δὲ μηχαναὶ πληροῦνται μᾶλλον ἢ περιάγονται· εἰ δὲ καὶ ἀναμιμνῄσκονται, οὐκ ἐγὼ ἰσχυρισαίμην ἄν. δεύτερον δέ, τῇ μεθόδῳ ἐκείνῃ χρώμενος ἧς ὁ Σωκράτης ἔφη ἐραστὴς εἶναι, «τῶν διαιρέσεων καὶ συναγωγῶν» (*Phdr.* 266b)· «εἰς μίαν τε ἰδέαν συνορῶντα ἄγειν τὰ πολλαχῇ διεσπαρμένα» (265d), καὶ πάλιν «κατ' εἴδη δύνασθαι διατέμνειν κατ' ἄρθρα ᾗ πέφυκεν» (265e). ἡ μὲν οὖν τῶν μηχανῶν ὁμολογία συναγωγή τίς ἐστιν ἴσως, τῶν πολλαχῇ διεσπαρμένων εἰκόνων εἰς ἕν· διαίρεσιν δὲ κατ' ἄρθρα οὐκ οἶδ' εἰ ἔχει.

**ΘΕ.** Καὶ τίς ὁ τρόπος, ὦ ξένε, τῆς γυμνασίας;

**ΞΕ.** Οὗτος, ὅνπερ ὁ Παρμενίδης ἔφη· «μὴ μόνον εἰ ἔστιν ἕκαστον ὑποτιθέμενον σκοπεῖν τὰ συμβαίνοντα ἐκ τῆς ὑποθέσεως, ἀλλὰ καὶ εἰ μὴ ἔστι τὸ αὐτὸ τοῦτο ὑποτίθεσθαι» (*Parm.* 135e–136a), καὶ τί συμβαίνει αὐτῷ τε πρὸς αὑτὸ καὶ πρὸς τὰ ἄλλα, καὶ τοῖς ἄλλοις πρὸς αὑτά τε καὶ πρὸς ἐκεῖνο. ἀγνοοῦσι γὰρ οἱ πολλοὶ «ὅτι ἄνευ ταύτης τῆς διὰ πάντων διεξόδου τε καὶ πλάνης ἀδύνατον ἐντυχόντα τῷ ἀληθεῖ νοῦν σχεῖν» (136e).

**ΘΕ.** Ἀμήχανον λέγεις πραγματείαν, ὦ ξένε. ἀλλὰ τί οὐ διῆλθες αὐτὸς ὑποθέμενός τι, ἵνα μᾶλλον καταμάθω;

**ΑΡ.** Δεόμεθα καὶ ἡμεῖς, ὦ ξένε· ὀλίγοι γάρ ἐσμεν καὶ οἰκεῖοι, καὶ οὐκ ἀπρεπὲς ἐναντίον ἡμῶν τὰ τοιαῦτα λέγειν.

**ΞΕ.** Ἀνάγκη πείθεσθαι. καίτοι δοκῶ μοι ἐν τῷ γήρᾳ πάλιν ἐπὶ τοιοῦτον πέλαγος λόγων ἀναγκάζεσθαι πλεῖν. ὅμως δέ, ἐπειδὴ πραγματειώδη παιδιὰν παίζειν δοκεῖ, ἀπὸ τοῦ ὑμετέρου γράμματος ἄρξωμαι, περὶ τοῦ κοινοῦ μιμήματος αὐτοῦ ὑποθέμενος, εἴτε ἕν ἐστιν εἴτε μὴ ἕν, τί χρὴ συμβαίνειν καὶ αὐτῷ καὶ ταῖς μηχαναῖς. τίς οὖν μοι ἀποκρινεῖται; ἢ σύ, ὦ Θεαίτητε, ὅσπερ καὶ τὴν ὑπόθεσιν ὑπέσχες;

**ΘΕ.** Ἕτοιμος, ὦ ξένε. ἀλλ' ἐρώτα ὡς ἀποκρινουμένου.

**ΞΕ.** Εἶεν δή. εἰ ἕν ἐστι τὸ κοινὸν μίμημα, ἄλλο τι οὐκ ἂν εἴη πολλὰ τὸ ἕν; ...


**English.**

**THE.** What shall we do, then, stranger? Throw away the writing as saying nothing, and the machines as shadows of shadows?

**STR.** By no means, Theaetetus. For, as Parmenides said, if someone «will not allow that there are Forms of the things that are», «he will not even have anywhere to turn his thought, not allowing that the idea of each of the things that are is always the same; and in this way he will utterly destroy the power of conversing (*dialegesthai*)» (*Parm.* 135b–c). Do you see that Parmenides did not prove that the Forms exist, but that without them conversation perishes?

**THE.** I see it.

**STR.** And Socrates in the *Phaedo*, when he had given up looking at the things that are, feared he might suffer what happens to people who watch the sun in eclipse, who ruin their eyes «unless they look at its image in water or something of that kind» (*Phaedo* 99d–e). So he took refuge in arguments and looked in them for the truth of the things that are, «each time hypothesizing the argument I judge strongest» (100a). What is this but seeing the sun in water?

**THE.** Nothing else, it seems. But are the machines a water of that sort too?

**STR.** Perhaps — but with one difference. Socrates knew he was looking into water, and called his hypothesis a hypothesis; the men of the writing, if I hear correctly, call the image in the water the sun itself. Let us try to set this right. Let us lay down as a hypothesis that there is a certain sameness which the many have toward one another, always the same; and let us see what follows from it. Isn't it the case that whatever we say about them correctly, preserving that sameness, is said firmly about each kind, and not different things at different times?

**AR.** The instrument examined this too. It proved that if such a sameness is laid down, every predicate that preserves it becomes one and only one predicate of the kinds themselves. But it proved something further: that the same sameness arises from two different worlds — so that conversation is saved, but the world is not thereby known. [Gap: "equivalence relation" and "quotient" have no Attic words; *tautotēs*, "sameness", is used.]

**STR.** That is exactly it, Theaetetus. The hypothesis saves conversation, as Parmenides said; but it does not prove what-is. And in the line Socrates drew precisely this difference: thought (*dianoia*) travels from hypotheses down to a conclusion, while the power of conversing treats its hypotheses «not as starting points but really as hypotheses, like steps and springboards, so that going as far as the unhypothetical, to the starting point of everything…» (*Rep.* VI 511b). The men of the writing took the step for the starting point.

**THE.** Now I understand. But how could one climb up from the steps?

**STR.** First, not by thinking oneself an empty vessel waiting to be filled. Education is not what some who advertise it claim, «as if putting sight into blind eyes» (*Rep.* VII 518c), but «a craft … of the turning-around» (518d), for one who has sight «but is not turned rightly» (518d). And in the *Meno* we heard that «seeking and learning are, after all, recollection as a whole» (*Meno* 81d). The machines are filled rather than turned around; whether they also recollect, I would not insist. Second, by using the method Socrates said he was a lover of, «of divisions and collections» (*Phdr.* 266b): «seeing together and leading into one idea things scattered in many places» (265d), and again «being able to cut it up by kinds, at the joints, where it naturally divides» (265e). The machines' agreement is perhaps a sort of collection, of images scattered everywhere into one; whether it has division at the joints, I do not know.

**THE.** And what is the manner of the exercise, stranger?

**STR.** The one Parmenides described: «not only to hypothesize that each thing *is* and examine the consequences of the hypothesis, but also to hypothesize that this same thing *is not*» (*Parm.* 135e–136a), and what follows for it in relation to itself and to the others, and for the others in relation to themselves and to it. For most people do not know «that without this passage through everything, this wandering, it is impossible to meet with the truth and gain understanding» (136e).

**THE.** It is an enormous task you describe, stranger. Why don't you go through it yourself, hypothesizing something, so that I may understand better?

**AR.** We ask it too, stranger: we are few and among friends, and it is not unseemly to say such things before us.

**STR.** I must obey. And yet in my old age I seem to be forced to sail once more over such a sea of arguments. Still, since it seems we are to play a laborious game, let me begin from your writing, hypothesizing about the common likeness itself, whether it is one or not one, what must follow both for it and for the machines. Who will answer me, then? You, Theaetetus, who offered the hypothesis?

**THE.** I'm ready, stranger. Ask, and I will answer.

**STR.** Very well. If the common likeness is one, would the one not be many? …



---

# Μέρος δεύτερον — Part II: the gymnastic exercise (the eight hypotheses)
*(cf. Burnet, *Parm.* 137c–166c. Questioner: the Eleatic Stranger (ΞΕ.). Answerer: Theaetetus (ΘΕ.), a grown geometer. Archytas (ΑΡ.) and Speusippus (ΣΠ., narrating) speak rarely. "The common likeness" (τὸ κοινὸν μίμημα) stands for the "platonic representation" of Huh et al.; "the others" (τἆλλα) are the machines and the senses they are fed through [gap: "models", "modalities"].)*

---

### Ὑπόθεσις πρώτη — Hypothesis I: if the common likeness is strictly one (cf. *Parm.* 137c–142a)

**ΞΕ.** Εἶεν δή. εἰ ἕν ἐστι τὸ κοινὸν μίμημα, ἄλλο τι οὐκ ἂν εἴη πολλὰ τὸ ἕν; οὕτω γὰρ καὶ ὁ Παρμενίδης ἤρξατο· «εἰ ἕν ἐστιν, ἄλλο τι οὐκ ἂν εἴη πολλὰ τὸ ἕν;» (*Parm.* 137c).

**ΘΕ.** Πῶς γὰρ ἄν;

**ΞΕ.** Λέγω δὲ νῦν ἓν οὕτως ὥστε μηδὲν αὐτῷ προσεῖναι ἄλλο ἢ τὸ ἓν εἶναι· μήτε αἴσθησιν ἀφ' ἧς ἐγένετο, μήτε ἀριθμὸν ἀριθμῶν ἐν ᾧ τάττεται, μήτε μέτρον ᾧ μετρεῖται, μήτε διαφοράν τινα. καθαρὸν δὴ ἀπὸ πάντων, ὥσπερ ἐκεῖνοι εὔχονται, “τὸ κοινόν, ὃ πᾶσαι αἱ μηχαναὶ ὁμοίως ἔχουσιν, ἀφαιρεθέντος παντὸς ὃ ἑκάστη ἴδιον ἔχει.” ἆρα τοῦτο λέγομεν;

**ΘΕ.** Τοῦτο. καὶ γὰρ αὐτοὶ λέγουσιν ὅτι, ὅσῳ ἂν μᾶλλον ἀποβάλωσιν αἱ μηχαναὶ ὅσα τῶν εἰκόνων ἢ τῶν λόγων ἴδια, τοσούτῳ μᾶλλον εἰς ἐκεῖνο συνέρχονται.

**ΞΕ.** Οὐκοῦν οὔτε μέρος αὐτοῦ οὔτε ὅλον αὐτὸ δεῖ εἶναι;

**ΘΕ.** Τί δή;

**ΞΕ.** Τὸ μέρος που ὅλου μέρος ἐστίν.

**ΘΕ.** Ναί.

**ΞΕ.** Τὸ δὲ ὅλον οὐχὶ οὗ ἂν μέρος μηδὲν ἀπῇ;

**ΘΕ.** Πάνυ γε.

**ΞΕ.** Ἀμφοτέρως ἄρα, εἴτε ὅλον εἴη εἴτε μέρη ἔχοι, ἐκ μερῶν ἂν εἴη, καὶ οὕτω πολλὰ ἀλλ' οὐχ ἕν.

**ΘΕ.** Ἀληθῆ.

**ΞΕ.** Δεῖ δέ γε μὴ πολλὰ ἀλλ' ἓν αὐτὸ εἶναι. οὔτ' ἄρα ὅλον ἔσται οὔτε μέρη ἕξει. καὶ μήν, ὦ Θεαίτητε, ἐκεῖνοι τὰς τῶν μηχανῶν ἀπεικασίας ἐκ πολλῶν ἀριθμῶν συντιθέασιν, ὧν ἕκαστος μέρος τι τῆς τάξεως ἐστίν. ἆρ' οὖν ἔσται τὸ κοινὸν μίμημα ἐκ τοιούτων ἀριθμῶν, εἰ ἕν ἐστιν οὕτως;

**ΘΕ.** Οὐκ ἔσται· μέρη γὰρ ἂν ἤδη αὐτοῦ οἱ ἀριθμοὶ εἶεν.

**ΞΕ.** Οὐδὲ ἄρα ἐν τοσούτοις ἢ τοσούτοις ἀριθμοῖς τάττοιτ' ἄν, οὐδὲ πλείοσιν οὐδὲ ἐλάττοσιν;

**ΘΕ.** Οὐ φαίνεται. [*Gap: "dimension" has no Attic word; "in so many numbers" paraphrases it.*]

**ΞΕ.** Οὐκοῦν εἰ μηδὲν ἔχει μέρος, οὔτ' ἂν ἀρχὴν οὔτε τελευτὴν οὔτε μέσον ἔχοι· μέρη γὰρ ἂν ἤδη αὐτοῦ τὰ τοιαῦτα εἴη. καὶ μὴν τελευτή γε καὶ ἀρχὴ πέρας ἑκάστου. «ἄπειρον ἄρα τὸ ἕν, εἰ μήτε ἀρχὴν μήτε τελευτὴν ἔχει» (*Parm.* 137d).

**ΘΕ.** Ἄπειρον.

**ΞΕ.** Καὶ ἄνευ σχήματος ἄρα· οὔτε γὰρ στρογγύλου οὔτε εὐθέος μετέχοι ἄν. οὐδ' ἄρα ἐν τῇ ἐκείνων τάξει, ἣν σφαῖραν ἢ κύκλον τινὰ ἀριθμῶν ποιοῦνται, ἔνεστιν.

**ΘΕ.** Οὐκ ἔνεστιν. καίτοι λέγουσί γε, εἰ καλῶς μέμνημαι τὰ τοῦ Ἀρχύτου, ὅτι τὰς ἀπεικασίας ἐπὶ σφαίρας τινὸς τιθέντες μετροῦσιν.

**ΑΡ.** Λέγουσιν.

**ΞΕ.** Ἀλλ' ἐκεῖνο μὲν τῶν ἀπεικασιῶν πάθος ἂν εἴη, οὐ τοῦ ἑνός. τί δέ; ἆρα ἐν ἄλλῳ ἔσται τὸ ἓν τοῦτο ἢ ἐν ἑαυτῷ;

**ΘΕ.** Πῶς λέγεις;

**ΞΕ.** Εἰ μὲν ἐν ἄλλῳ, ἐν ἑκάστῃ τῶν μηχανῶν, κύκλῳ που ἂν περιέχοιτο ὑπ' ἐκείνης καὶ πολλαχοῦ ἂν αὐτῆς ἅπτοιτο πολλοῖς· τοῦ δὲ ἑνός τε καὶ ἀμεροῦς καὶ κύκλου μὴ μετέχοντος ἀδύνατον πολλαχῇ κύκλῳ ἅπτεσθαι.

**ΘΕ.** Ἀδύνατον.

**ΞΕ.** Ἀλλὰ μὴν αὐτό γε ἐν ἑαυτῷ ὂν καὶ ἑαυτὸ ἂν περιέχοι, καὶ οὕτω δύο ἂν εἴη, τὸ μὲν περιέχον, τὸ δὲ περιεχόμενον· οὐ γὰρ δὴ ὅλον γε ἅμα ταὐτὸν πείσεται καὶ ποιήσει.

**ΘΕ.** Οὐ γὰρ οὖν.

**ΞΕ.** Οὐκ ἄρα ἐστί που τὸ ἕν, μήτε ἐν αὑτῷ μήτε ἐν ἄλλῳ ἐνόν. ὥστε, ὦ Θεαίτητε, εἰ οὕτως ἓν τὸ κοινὸν μίμημα, οὐδεμιᾶς τῶν μηχανῶν ἐστιν, οὐδὲ ἐν ταῖς μηχαναῖς, ἃς ἐκεῖνοι τὸ κοινὸν ἔχειν φασίν.

**ΘΕ.** Ἔοικεν. καὶ τοῦτο μέν, ὡς ἐμοὶ δοκεῖ, πρῶτον ἐκείνων τῶν ἀνδρῶν πρὸς ἑαυτοὺς διαφωνοῦν.

**ΞΕ.** Ὅρα δὴ καὶ τὰ ἐφεξῆς. οὕτω δὴ ἔχον, ἆρ' ἕστηκεν ἢ κινεῖται;

**ΘΕ.** Τί δὴ γὰρ οὔ;

**ΞΕ.** Ὅτι κινούμενον ἢ φέροιτο ἢ ἀλλοιοῖτο· αὗται γὰρ μόναι κινήσεις. ἀλλοιούμενον μὲν ἑαυτοῦ ἀδύνατόν που ἓν ἔτι εἶναι· φερόμενον δὲ ἢ ἐν τῷ αὐτῷ ἂν περιφέροιτο, ἢ χώραν ἀμείβοι ἄλλην ἐξ ἄλλης. ἀλλ' οὔτε μέσον ἔχει, περὶ ὃ περιοισθήσεται, οὔτε ἐστὶ που, ὥστε χώραν ἀμείβειν. ἆρ' οὖν αἱ μηχαναί, ὅταν τρέφωνται, ἀλλοιοῦνται;

**ΘΕ.** Μάλιστα· τοῦτο γάρ ἐστιν αὐταῖς τὸ τρέφεσθαι, τὸ τοὺς ἀριθμοὺς κατὰ σμικρὸν μεταβάλλειν.

**ΞΕ.** Τὸ δὲ ἓν τοῦτο οὐκ ἀλλοιοῦται. οὐδὲ ἄρα πρὸς αὐτὸ αἱ μηχαναὶ κινοῦνται ὥσπερ πρὸς τέρμα τι ὁδοῦ· τὸ γὰρ τέρμα τῆς ὁδοῦ πέρας ἐστί, τὸ δὲ ἓν ἄπειρον ἐφάνη, καὶ οὐδαμοῦ ὄν.

**ΘΕ.** Δεινῶς λέγεις, ὦ ξένε· ἀλλ' ἀκολουθεῖν ἀναγκάζομαι.

**ΞΕ.** Ἀλλὰ μὴν οὐδὲ ἕστηκεν. ἑστὸς γὰρ ἐν τῷ αὐτῷ ἂν εἴη· τὸ δὲ ἐν τῷ αὐτῷ οὐκ ἔνεστιν, ὡς ἐφάνη, οὐδὲ ἐν ἄλλῳ. τὸ ἓν ἄρα, ὡς ἔοικεν, οὔτε ἕστηκεν οὔτε κινεῖται.

**ΘΕ.** Οὐ γὰρ οὖν δὴ φαίνεταί γε.

**ΞΕ.** Οὐδὲ μὴν ταὐτόν γε οὔτε ἑτέρῳ οὔτε ἑαυτῷ ἔσται, οὐδ' αὖ ἕτερον οὔτε αὑτοῦ οὔτε ἑτέρου. εἰ μὲν γὰρ ταὐτὸν εἴη ταῖς μηχαναῖς, ἐκεῖνο ἂν εἴη, οὐκ αὐτό· εἰ δὲ ἕτερον, οὐχ ᾗ ἕν ἐστιν, ἀλλὰ τῷ ἑτέρῳ ἕτερον ἂν εἴη· τῷ δὲ ἑνὶ οὐ προσήκει ἑτέρῳ εἶναι. ἀλλ' οὐδὲ ταὐτὸν ἑαυτῷ· οὐ γὰρ ἡ αὐτὴ φύσις τοῦ ἑνὸς καὶ τοῦ ταὐτοῦ. ἐπεὶ καὶ ὅταν τι ταὐτὸν γίγνηταί τῳ, οὐχ ἓν γίγνεται, ἀλλὰ ὅταν τὰ πολλὰ ταὐτὰ γίγνηται, πολλὰ ἀλλ' οὐχ ἓν γίγνεσθαι ἀνάγκη.

**ΘΕ.** Ἀλλ', ὦ ξένε, οὐχ οὕτως ἐκεῖνοι λέγουσιν; ὅτι πολλαὶ αἱ μηχαναὶ ταὐτὸν γίγνονται;

**ΞΕ.** Οὕτως, ὦ ἄριστε· καὶ διὰ τοῦτο τὸ γιγνόμενον ἐκείνοις οὐχ ἕν ἐστιν ἀλλὰ πολλὰ ταὐτὰ γιγνόμενα. ἡμεῖς δὲ νῦν περὶ ἐκείνου σκοποῦμεν, ὃ ἓν μόνον ἐστίν. οὐκοῦν οὐδὲ ὅμοιον ἔσται οὔτε ἀνόμοιον οὐδενί, οὔτε ἑαυτῷ οὔτε ἑτέρῳ;

**ΘΕ.** Τί δή;

**ΞΕ.** Ὅτι τὸ ὅμοιόν που τὸ ταὐτὸν πεπονθός, τὸ δ' ἀνόμοιον τὸ ἕτερον. τὸ δὲ ἓν οὔτε ταὐτὸν οὔτε ἕτερον ἐφάνη πεπονθός. ἀλλὰ δὴ σκόπει τὸ μέγιστον. τὸ μέτρον, ὃ ἐκεῖνοι τῆς ὁμοιότητος καλοῦσι, πόθεν γίγνεται;

**ΘΕ.** Ἐκ δυοῖν ἀπεικασιῶν πρὸς ἀλλήλας, ὅσον ὅμοιαι.

**ΞΕ.** Ἐν δὲ τῷ ἑνί, ὃ μήτε μέρη ἔχει μήτε διαφοράν, ἔσονται δύο ἀπεικασίαι ἃς ἀλλήλαις παραβάλλοι τις;

**ΘΕ.** Οὐκ ἔσονται· ἀλλ' εἴ τις καὶ πάντα εἰς αὐτὸ ἀναφέροι, πάντα ταὐτὸν ἂν ἔχοι, καὶ τὸ μέτρον ἓν καὶ τὸ αὐτὸ πανταχοῦ.

**ΞΕ.** Τί οὖν; αἱ δύο μηχαναί, ὧν ἑκατέρα πάντα εἰς τοῦτο τὸ ἓν φέρει, ἆρ' οὐ τελέως ὁμολογήσουσιν ἀλλήλαις;

**ΘΕ.** Τελέως δήπου.

**ΞΕ.** Ἀλλ' ἆρα καὶ διακρινοῦσί τι, τὸν ἵππον ἀπὸ τοῦ κυνός, ἢ τὸν πηλὸν ἀπὸ τῆς θριχός;

**ΘΕ.** Οὐδέν, νὴ τὸν Δία· πάντα γὰρ αὐταῖς ταὐτὸν ἀπέχει. γελοία γε αὕτη ὁμολογία, ὦ ξένε, ἡ πάντα ὁμολογοῦσα διότι οὐδὲν διακρίνει.

**ΑΡ.** Καὶ τοῦτο τὸ ὄργανον ἀπέδειξεν, ὦ Θεαίτητε, ὡς ἔφασαν ἐν τῷ ὀνείρατι· εἰ μὴ πλέον ἑνὸς ἐν τῷ τόπῳ ἐστὶν εἰς ὃν αἱ μηχαναὶ τὰ πράγματα φέρουσι, πάντα τὰ μέτρα ἀλλήλοις ταὐτὰ γίγνεσθαι καὶ ἕκαστον ἀεὶ ἴσον ἑαυτῷ, ὥστε τελείαν μὲν εἶναι τὴν ὁμολογίαν, μηδὲν δὲ σημαίνειν.

```lean
-- lean/PRH_Part2.lean (verified: Lean 4.36.0, exit 0)
theorem strict_one_trivializes_kernel {X V R : Type} (hV : ∀ a b : V, a = b)
    (inner : V → V → R) (φ₁ φ₂ : X → V) :
    (∀ x y, φ₁ x = φ₁ y) ∧
    K inner φ₁ = K inner φ₂ ∧
    (∀ x y x' y', K inner φ₁ x y = K inner φ₁ x' y')
```

**ΞΕ.** Ὁρᾷς οὖν, ὦ Θεαίτητε, ὅτι εἰ τέλος τῆς ὁδοῦ τὸ οὕτως ἓν ἦν, ἡ τελεία ὁμολογία ἅμα καὶ τελεία ἄγνοια ἂν ἦν. ἀλλὰ προΐωμεν. ἆρα ἴσον ἢ ἄνισον ἔσται τῳ;

**ΘΕ.** Οὐδέτερον, ὡς ἔοικεν. ἴσον μὲν γὰρ τῶν αὐτῶν μέτρων ἂν εἴη, μέτρον δὲ οὐδὲν ἔχει· ἄνισον δὲ πλειόνων ἢ ἐλαττόνων, καὶ οὕτω μέρη ἂν ἔχοι.

**ΞΕ.** Ὀρθῶς. τί δέ; πρεσβύτερον ἢ νεώτερον ἢ τὴν αὐτὴν ἡλικίαν ἔχον; ἢ, ὅπερ ἐκεῖνοι ἂν εἴποιεν, ἐν πρώτοις ἢ ἐν ὑστάτοις τῆς τροφῆς βήμασιν;

**ΘΕ.** Οὐδὲ τοῦτο· τὸ γὰρ ἡλικίαν ἔχον ἴσον ἢ ἄνισον ἂν εἴη χρόνῳ, ταῦτα δὲ ἐφάνη οὐ προσήκοντα.

**ΞΕ.** Οὐκ ἄρα χρόνου μετέχει, οὐδὲ ἦν οὐδὲ ἔσται οὐδὲ ἔστιν. ἔστιν οὖν οὐσίας ὅπως ἄν τι μετάσχοι ἄλλως ἢ κατὰ τούτων τι;

**ΘΕ.** Οὐκ ἔστιν.

**ΞΕ.** Οὐδαμῶς ἄρα τὸ ἓν τοῦτο οὐσίας μετέχει· οὐδ' ἄρα οὕτως ἔστιν ὥστε ἓν εἶναι. ὃ δὲ μὴ ἔστι, τούτῳ τῷ μὴ ὄντι εἴη ἄν τι αὐτῷ ἢ αὐτοῦ; «οὐδ' ἄρα ὄνομα ἔστιν αὐτῷ οὐδὲ λόγος οὐδέ τις ἐπιστήμη οὐδὲ αἴσθησις οὐδὲ δόξα» (*Parm.* 142a). οὐδ' ἄρα μηχανή τις αὐτοῦ ἀπεικασίαν ἔχοι ἄν, οὐδὲ ἐκεῖνοι Πλατωνικὴν ἐπονομάζοιεν.

**ΘΕ.** Οὐ φαίνεται.

**ΞΕ.** «ἦ δυνατὸν οὖν περὶ τὸ ἓν ταῦτα οὕτως ἔχειν;» (142a)

**ΘΕ.** «οὔκουν ἔμοιγε δοκεῖ» (142a). ἀλλ', ὦ ξένε, τί ἐκ τούτου κερδαίνομεν; οὐ γὰρ ἐκεῖνοί γε τὸ τοιοῦτον ἓν λέγουσιν.

**ΞΕ.** Τοῦτο, ὅτι ἐκεῖνοι, ὅταν τὸ κοινὸν ὡς καθαρὸν πάσης τῆς τῶν αἰσθήσεων ἰδιότητος ἐπαινῶσιν, λανθάνουσιν ἑαυτοὺς ἐπὶ τοῦτο φερόμενοι, ὃ οὐδὲ λόγον οὐδὲ μέτρον δέχεται. ὅσῳ γὰρ ἂν πλέον ἀφέλῃς, τοσούτῳ ἔλαττον λείπεται ὃ μετρηθήσεται· ἐὰν δὲ πάντα, οὐδέν. καὶ ὁ ἀνὴρ ἐκεῖνος ὁ ἀριθμητικός, οὗ ὁ Ἀρχύτας ἐμνήσθη, οὐδ' αὐτὸς ἂν τὸ τοιοῦτον δέξαιτο· τὰ γὰρ μαθήματα, ἃ ἐκεῖνος τίθεται, πολλὰ καὶ διάφορα, καὶ ὅροι αὐτοῖς καὶ λόγοι.

**ΘΕ.** Ὥστε τὸ μὲν πρῶτον ὑποθεμένοις ἓν τὸ κοινὸν μίμημα, οὐδὲ μίμημα, ὡς ἔοικεν, ἔσται.

**ΞΕ.** Οὐδὲ ἕν, ὦ Θεαίτητε. ἀλλὰ βούλει ἐπὶ τὴν ὑπόθεσιν πάλιν ἐξ ἀρχῆς ἐπανέλθωμεν, ἐάν τι ἡμῖν ἐπανιοῦσιν ἀλλοῖον φανῇ;

**ΘΕ.** Πάνυ μὲν οὖν βούλομαι.

**English.**

**STR.** Very well. If the common likeness is one, the one would not be many, would it? That is how Parmenides too began: «If it is one, the one would not be many, would it?» (*Parm.* 137c).

**THE.** How could it?

**STR.** I now mean "one" in such a way that nothing belongs to it except being one: no sense it came from, no array of numbers in which it is placed, no measure by which it is measured, no difference of any kind. Pure of all of these, as those men pray for: "the common thing that all the machines have alike, once everything each has as its own has been taken away." Is this what we mean?

**THE.** It is. They themselves say that the more the machines shed whatever is peculiar to images or to speeches, the more they come together into it.

**STR.** Then it must neither be a whole nor have a part?

**THE.** Why?

**STR.** A part is surely part of a whole.

**THE.** Yes.

**STR.** And a whole is that from which no part is missing?

**THE.** Certainly.

**STR.** Either way, then, whether it were a whole or had parts, it would consist of parts, and so be many and not one.

**THE.** True.

**STR.** But it must not be many, but one. So it will neither be a whole nor have parts. And yet, Theaetetus, those men compose the machines' likenesses of many numbers, each of which is a part of the arrangement. Will the common likeness, then, consist of such numbers, if it is one in this way?

**THE.** No: the numbers would already be parts of it.

**STR.** Nor, then, could it be laid out in so many numbers or so many — not more, not fewer?

**THE.** It appears not. [*Gap: "dimension" has no Attic word; "in so many numbers" paraphrases it.*]

**STR.** Then if it has no part, it would have neither beginning nor end nor middle, since these would already be parts of it. And end and beginning are each thing's limit. «Then the one is unlimited, if it has neither beginning nor end» (*Parm.* 137d).

**THE.** Unlimited.

**STR.** And without shape too, for it would share in neither round nor straight. So it is not in their arrangement either, which they make into a sphere or circle of numbers.

**THE.** It is not. And yet they do say, if I remember Archytas rightly, that they place the likenesses on a kind of sphere and measure them there.

**AR.** They do. [*Gap: normalisation of embeddings to the unit sphere; "sphere of numbers" is a description.*]

**STR.** But that would be something the likenesses undergo, not the one. Well then: will this one be in another, or in itself?

**THE.** What do you mean?

**STR.** If it is in another — in each of the machines — it would be contained all round by that machine and would touch it in many places with many parts; but what is one, partless, and has no share in circle cannot be touched all round in many places.

**THE.** Impossible.

**STR.** But if it is in itself, it would also contain itself, and so be two — the container and the contained; for the same thing as a whole will not at once undergo and do the same thing.

**THE.** No indeed.

**STR.** So the one is nowhere, being neither in itself nor in another. So, Theaetetus, if the common likeness is one in this way, it belongs to none of the machines and is not in the machines — the very machines which, they say, *have* the common thing.

**THE.** So it seems. And this, I think, is the first point at which those men disagree with themselves.

**STR.** Look at what comes next. Being so, is it at rest or in motion?

**THE.** Why shouldn't it be one or the other?

**STR.** Because if it moved, it would either be carried along or be altered; these are the only motions. If altered from itself, it surely could not still be one. If carried, it would either revolve in the same place or exchange one place for another. But it has neither a middle to revolve about nor is it anywhere, so as to change place. Now, are the machines altered when they are fed?

**THE.** Very much so: being fed, for them, is just their numbers changing little by little. [*Gap: "training by gradient steps".*]

**STR.** This one is not altered. Nor, then, do the machines move toward it as toward the end of a road: the end of a road is a limit, and the one appeared unlimited and nowhere.

**THE.** That's a hard thing to say, stranger, but I am forced to follow.

**STR.** Nor is it at rest. If at rest it would be in the same place; but it is not in the same, as appeared, nor in another. So the one, it seems, is neither at rest nor in motion.

**THE.** It certainly appears not.

**STR.** Nor will it be the same as another or as itself, nor again different from itself or from another. If it were the same as the machines, it would be them, not itself; if different, it would be different not by being one but by difference, and being different does not belong to the one. Nor is it the same as itself: the nature of the one and of the same is not the same. For when a thing becomes the same as something, it does not become one; when many things become the same, they necessarily become many and not one.

**THE.** But, stranger, isn't that just what those men say — that the many machines become the same?

**STR.** It is, my excellent friend; and that is why what they get is not one, but many things becoming the same. We, though, are now examining what is only one. Then it will be neither like nor unlike anything, neither itself nor another?

**THE.** Why?

**STR.** Because the like is what has undergone the same, and the unlike what has undergone the different; and the one appeared to have undergone neither. But look at the most important point. The measure they call the measure of likeness — where does it come from?

**THE.** From two likenesses compared with each other, from how alike they are.

**STR.** And in the one, which has neither parts nor difference, will there be two likenesses for anyone to compare?

**THE.** There will not. If someone referred everything to it, everything would have the same thing, and the measure would be one and the same everywhere.

**STR.** What then? Two machines each of which carries everything into this one — won't they agree with each other perfectly?

**THE.** Perfectly, surely.

**STR.** But will they distinguish anything — the horse from the dog, mud from hair?

**THE.** Nothing, by Zeus: for them everything is the same distance apart. A ridiculous agreement, stranger, that agrees on everything because it distinguishes nothing.

**AR.** The instrument proved this too, Theaetetus, as they said in the dream: if there is no more than one point in the place into which the machines carry things, all the measures become the same as each other and each is always equal to itself, so that the agreement is perfect and signifies nothing.

**STR.** You see, then, Theaetetus, that if the end of the road were what is one in this way, perfect agreement would at the same time be perfect ignorance. But let us go on. Will it be equal or unequal to anything?

**THE.** Neither, it seems. Equal would mean having the same measures, and it has no measure; unequal would mean having more or fewer, and so it would have parts.

**STR.** Right. And older, younger, or the same age? Or, as they would put it, in the first steps of feeding or the last?

**THE.** Not that either: having an age, it would be equal or unequal in time, and these appeared not to belong to it.

**STR.** Then it has no share in time; it neither was nor will be nor is. Is there any way something could share in being other than in one of these?

**THE.** There is not.

**STR.** In no way, then, does this one share in being; nor, then, is it in such a way as to be one. And what is not — could anything be to it or of it? «So there is no name for it, nor account, nor any knowledge, nor perception, nor opinion» (*Parm.* 142a). Nor could any machine have a likeness of it, nor could those men call it Platonic.

**THE.** It appears not.

**STR.** «Can it be possible, then, that these things are so about the one?» (142a)

**THE.** «It does not seem so to me, at any rate» (142a). But, stranger, what do we gain from this? Those men do not speak of a one like this.

**STR.** This: when they praise the common thing as pure of every peculiarity of the senses, they are being carried, without noticing, toward something that admits neither account nor measure. The more you take away, the less is left to be measured; if you take away everything, nothing is left. And the man of numbers whom Archytas mentioned would not accept such a thing either: the mathematical objects he posits are many and different, with definitions and relations.

**THE.** So for those who first hypothesize the common likeness as one, it will not even be a likeness, it seems.

**STR.** Nor one, Theaetetus. But would you like us to go back to the hypothesis from the beginning, in case something different appears to us as we go back over it?

**THE.** I would like that very much.

---
### Ὑπόθεσις δευτέρα — Hypothesis II: if the common likeness *is* (cf. *Parm.* 142b–155e)

#### (a) Being and one; parts and number

**ΞΕ.** Οὐκοῦν, εἰ ἔστι τὸ κοινὸν μίμημα, τὰ συμβαίνοντα περὶ αὐτοῦ, ποῖά ποτε τυγχάνει ὄντα, διομολογητέα. ὅρα δὴ ἐξ ἀρχῆς. «ἓν εἰ ἔστιν, ἆρα οἷόν τε αὐτὸ εἶναι μέν, οὐσίας δὲ μὴ μετέχειν;» (*Parm.* 142b)

**ΘΕ.** Οὐχ οἷόν τε.

**ΞΕ.** Οὐκοῦν καὶ ἡ οὐσία αὐτοῦ οὐ ταὐτὸν οὖσα τῷ ἑνί; οὐ γὰρ ἂν ἐκείνη ἐκείνου οὐσία ἦν, οὐδ' ἂν ἐκεῖνο ἐκείνης μετεῖχεν, ἀλλ' ὅμοιον ἂν ἦν λέγειν ἓν εἶναι καὶ ἓν ἕν. νῦν δὲ οὐχ αὕτη ἐστὶν ἡ ὑπόθεσις, εἰ ἓν ἕν, τί χρὴ συμβαίνειν, ἀλλ' εἰ ἓν ἔστιν.

**ΘΕ.** Πάνυ μὲν οὖν.

**ΞΕ.** Καὶ δὴ τοῦτο αὐτὸ καὶ ἐκεῖνοι λέγουσιν, εἴπερ ὀρθῶς ἀκούω· οὐ γάρ φασι μόνον ἓν εἶναι τὸ κοινόν, ἀλλὰ καὶ εἶναι, καὶ ἐν ταῖς μηχαναῖς ἀληθῶς γίγνεσθαι, ἀριθμοῖς τισι καὶ μέτροις ἐγγραφόμενον.

**ΘΕ.** Ναί· τοῦτό γέ ἐστιν ὃ ἐκ τῶν ἔργων δεικνύναι οἴονται.

**ΞΕ.** Πάλιν δὴ λέγωμεν· ἓν εἰ ἔστιν, ἆρ' οὐκ ἀνάγκη τοῦτο, ἐπειδήπερ ἔστι, τὸ μὲν ἕν, τὸ δὲ ὂν ἔχειν, ὥστε ὅλον μὲν εἶναι τὸ ἓν ὄν, μόρια δὲ αὐτοῦ γίγνεσθαι τό τε ἓν καὶ τὸ εἶναι;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Πότερον οὖν ἑκάτερον τῶν μορίων τούτων μόριον μόνον προσεροῦμεν, ἢ τοῦ ὅλου μόριον τό γε μόριον προσρητέον;

**ΘΕ.** Τοῦ ὅλου.

**ΞΕ.** Τί οὖν; ἑκάτερον τοῦτο τῶν μορίων, τό τε ἓν καὶ τὸ ὄν, ἆρα ἀπολείπεσθον ἢ τὸ ἓν τοῦ εἶναι μορίου ἢ τὸ ὂν τοῦ ἑνὸς μορίου;

**ΘΕ.** Οὐκ ἂν εἴη.

**ΞΕ.** Πάλιν ἄρα καὶ τῶν μορίων ἑκάτερον τό τε ἓν ἴσχει καὶ τὸ ὄν, καὶ γίγνεται τὸ ἐλάχιστον ἐκ δυοῖν αὖ μορίοιν τὸ μόριον, καὶ κατὰ τὸν αὐτὸν λόγον οὕτως ἀεί, ὅτιπερ ἂν μόριον γένηται, τούτω τὼ μορίω ἀεὶ ἴσχει. ὥστ' ἄπειρον ἂν τὸ πλῆθος οὕτω τὸ ἓν ὂν εἴη.

**ΘΕ.** Ἔοικεν.

**ΞΕ.** Ἀλλὰ μὴν ἐκεῖνοι γε ἐν πεπερασμένοις ἀριθμοῖς τὸ κοινὸν γράφουσιν· ἐν τοσοισδε γὰρ τάττουσιν, ὅσους ἡ μηχανὴ ἔχει.

**ΘΕ.** Καὶ τοῦτο ἀληθές. ἀλλ' ἴσως ἐκεῖνο λέγεις, ὅτι ὅπερ ἐν πεπερασμένοις γράφεται, οὐ ταὐτόν ἐστι τῷ γραφομένῳ· ὥσπερ καὶ ὁ κύκλος ὁ γεγραμμένος οὐκ αὐτὸς ὁ κύκλος.

**ΞΕ.** Τοῦτ' αὐτό. ὥστε δύο ἡμῖν ἤδη φαίνεται· τὸ μὲν ἐν τοῖς ἀριθμοῖς γεγραμμένον, ὃ πεπέρανται, τὸ δὲ οὗ τοῦτο γράμμα, ὃ τῷ λόγῳ ἄπειρον ἐφάνη. καὶ ἐκεῖνοι, ὅταν μὲν μετρῶσιν, τὸ γεγραμμένον μετροῦσιν, ὅταν δὲ ὀνομάζωσι Πλατωνικόν, τὸ ἕτερον ὀνομάζουσιν.

**ΘΕ.** Οὕτω φαίνεται.

**ΞΕ.** Ἔτι δὴ καὶ τῇδε ἴθι. τὸ ἕν, ὅ φαμεν οὐσίας μετέχειν, ἐὰν αὐτὸ τῇ διανοίᾳ μόνον καθ' αὑτὸ λάβωμεν ἄνευ τούτου οὗ φαμεν μετέχειν, ἆρά γε ἓν μόνον φανήσεται ἢ καὶ πολλὰ τὸ αὐτὸ τοῦτο;

**ΘΕ.** Ἕν, οἶμαι ἔγωγε.

**ΞΕ.** Ἴδωμεν δή. ἄλλο τι ἕτερον μὲν ἀνάγκη τὴν οὐσίαν αὐτοῦ εἶναι, ἕτερον δὲ αὐτό, εἴπερ μὴ οὐσία τὸ ἕν, ἀλλ' ὡς ἓν οὐσίας μετέσχεν;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Οὐκοῦν εἰ ἕτερον μὲν ἡ οὐσία, ἕτερον δὲ τὸ ἕν, οὔτε τῷ ἓν τὸ ἓν τῆς οὐσίας ἕτερον οὔτε τῷ οὐσία εἶναι ἡ οὐσία τοῦ ἑνὸς ἄλλο, ἀλλὰ τῷ ἑτέρῳ τε καὶ ἄλλῳ ἕτερα ἀλλήλων.

**ΘΕ.** Πάνυ μὲν οὖν.

**ΞΕ.** Ὥστε οὐ ταὐτόν ἐστιν οὔτε τῷ ἑνὶ οὔτε τῇ οὐσίᾳ τὸ ἕτερον. τρία δὴ ταῦτα· τὸ ἕν, ἡ οὐσία, τὸ ἕτερον. καὶ ἐκ τριῶν ὁποιωνοῦν δύο λαβεῖν ἔστι, καὶ ἑκάτερον ἕν· καὶ δυοῖν μὲν ὄντοιν ἀνάγκη εἶναι καὶ δύο, τριῶν δὲ τρία. καὶ δὶς δύο καὶ τρὶς τρία καὶ δὶς τρία καὶ τρὶς δύο. ἆρ' οὖν ἔστιν ὅστις ἀριθμὸς ὑπολείπεται, ὃν οὐκ ἀνάγκη εἶναι;

**ΘΕ.** Οὐδεὶς δήπου.

**ΞΕ.** Εἰ ἄρα ἔστιν ἕν, ἀνάγκη καὶ ἀριθμὸν εἶναι· καὶ ἀριθμοῦ γε ὄντος πολλὰ ἂν εἴη καὶ πλῆθος ἄπειρον τῶν ὄντων. ἢ οὐκ ἄπειρος ἀριθμὸς πλήθει καὶ μετέχων οὐσίας γίγνεται;

**ΘΕ.** Καὶ πάνυ γε. καὶ ὡς γεωμέτρης ἥδομαι, ὦ ξένε· ἐκ γὰρ τοῦ ἑνὸς ὄντος ὁ ἀριθμὸς ἡμῖν ἐφύη, ὥσπερ ἐκ σπέρματος.

**ΞΕ.** Ἀλλὰ φύλαττε τοῦτο, ὦ Θεαίτητε, μὴ ἐκ τῶν μηχανῶν, ἀλλ' ἐκ τοῦ λόγου ἐφύη. οὐ γὰρ αἱ μηχαναὶ τὸν ἀριθμὸν εὗρον τῇ ὁμολογίᾳ, ἀλλὰ προϋπῆρχεν ὁ ἀριθμὸς ἐν ᾧ ἐκεῖνοι τὴν ὁμολογίαν ἐλογίσαντο.

**ΘΕ.** Ὀρθῶς λέγεις, καὶ τοῦτο ἔοικεν ἐκεῖνο εἶναι ὃ ὁ Σωκράτης ἔλεγεν, «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» (*Rep.* VII 527b).

#### (b) Whole and parts, limit and unlimited, in itself and in another

**ΞΕ.** Ἐπὶ πάντα ἄρα πολλὰ ὄντα ἡ οὐσία νενέμηται, καὶ οὐδενὸς ἀποστατεῖ τῶν ὄντων, οὔτε τοῦ σμικροτάτου οὔτε τοῦ μεγίστου. καὶ τὸ ἓν δὴ ἑκάστῳ τῷ τῆς οὐσίας μέρει πρόσεστιν, οὐκ ἀπολειπόμενον οὔτε σμικροτέρου οὔτε μείζονος μέρους οὔτε ἄλλου οὐδενός. ἆρ' οὖν ἓν ὂν πολλαχοῦ ἅμα ὅλον ἐστί; τοῦτο ἄθρει.

**ΘΕ.** Ἀλλ' ἀθρῶ καὶ ὁρῶ ὅτι ἀδύνατον.

**ΞΕ.** Μεμερισμένον ἄρα, εἴπερ μὴ ὅλον· ἄλλως γάρ που οὐδαμῶς ἅπασι τοῖς τῆς οὐσίας μέρεσιν ἅμα παρέσται ἢ μεμερισμένον. τοῦτο δὲ τὸ ἱστίον ἐκεῖνό ἐστιν, ὦ Θεαίτητε, ὃ ἐν τοῖς πρόσθεν ἐφάνη· καὶ νῦν οὐκ ἐκφεύγομεν, ἀλλὰ δεχόμεθα. τὸ κοινὸν μίμημα, εἰ ἔστι, μεμέρισται εἰς τὰς μηχανάς, καὶ ἑκάστη μέρος ἔχει.

**ΘΕ.** Δεχόμεθα. καὶ ἐκεῖνοι μὲν οὐχ ὁμολογήσουσιν, ἀλλ' ἡ αὐτῶν ὁμολογία, τὰ ἑκκαίδεκα ἑκατοστά, ὁμολογεῖ.

**ΞΕ.** Χαριέντως γε. οὐ μόνον ἄρα τὸ ὂν ἓν πολλά ἐστιν, ἀλλὰ καὶ αὐτὸ τὸ ἓν ὑπὸ τοῦ ὄντος διανενεμημένον πολλὰ ἀνάγκη εἶναι. καὶ μὴν τά γε μόρια μόρια ὅλου, πεπερασμένον δ' ἂν εἴη κατὰ τὸ ὅλον τὸ ἕν· ἢ οὐ περιέχεται ὑπὸ τοῦ ὅλου τὰ μόρια;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Τὸ δέ γε περιέχον πέρας ἂν εἴη. τὸ ἓν ἄρα ὂν ἕν τέ ἐστί που καὶ πολλά, καὶ ὅλον καὶ μόρια, καὶ πεπερασμένον καὶ ἄπειρον πλήθει.

**ΘΕ.** Φαίνεται.

**ΞΕ.** Ἆρ' οὖν οὐκ ἐκεῖνο καὶ περὶ τοῦ κοινοῦ μιμήματος ῥητέον; πεπερασμένον μὲν ὡς ὅλον, ὅτι πάσας τὰς μηχανὰς περιέχει ὡς ἓν μέτρον· ἄπειρον δὲ πλήθει, ὅτι ἑκάστη ἄλλην ἀεὶ καὶ ἄλλην ἀπεικασίαν ποιεῖ, καὶ οὐδέποτε ἐπιλείπουσιν αἱ γενησόμεναι.

**ΘΕ.** Ῥητέον. καὶ τοῦτο αὐτὸ ἐκεῖνοι λέγουσιν, ὅτι οὐ ταὐτὰ γράμματα ἀλλὰ ταὐτὸν μέτρον.

**ΞΕ.** Ἔτι δέ, ἐπειδήπερ πεπερασμένον, καὶ ἔσχατα ἔχον, καὶ ἀρχὴν καὶ μέσον καὶ τελευτήν, καὶ σχήματός τινος μετέχον, ἢ εὐθέος ἢ στρογγύλου ἤ τινος μικτοῦ ἐξ ἀμφοῖν. καὶ μὴν ὅλον γε ὂν ἐν ἑαυτῷ ἂν εἴη· τὰ γὰρ μέρη πάντα ἐν τῷ ὅλῳ, καὶ οὐδὲν ἐκτὸς τοῦ ὅλου. τὸ δὲ ὅλον αὖ οὐκ ἐν τοῖς μέρεσίν ἐστιν, οὔτε ἐν πᾶσιν οὔτε ἔν τινι· εἰ γὰρ ἐν πᾶσιν, ἀνάγκη καὶ ἐν ἑνί. ἐν ἄλλῳ ἄρα τινὶ ὂν ἢ μηδαμοῦ ὂν οὐδὲν ἂν εἴη. ᾗ μὲν ἄρα τὸ ἓν ὅλον, ἐν ἄλλῳ ἐστίν· ᾗ δὲ τὰ πάντα μέρη ὄντα τυγχάνει, αὐτὸ ἐν ἑαυτῷ.

**ΘΕ.** Καὶ τί τοῦτο πρὸς τὸ κοινὸν μίμημα;

**ΞΕ.** Τόδε· ὅτι ἐκεῖνο καὶ ἐν ταῖς μηχαναῖς ἐστιν ὡς ἐν ἄλλῳ, καὶ ἐν ἑαυτῷ, ὡς τὸ πάντων αὐτῶν μέτρον. καὶ ἐὰν μέν τις αὐτὸ ἐν ταῖς μηχαναῖς ζητῇ, μέρη εὑρήσει, ἐὰν δὲ ἐν ἑαυτῷ, οὐδεμίαν μηχανήν. ὅθεν καὶ ἡ ἀπορία αὐτοῖς, πότερον ἐκεῖνο τῶν μηχανῶν ἐστιν ἢ τοῦ κόσμου.

**ΘΕ.** Ἀληθῆ.

**ΞΕ.** Ἆρ' οὖν οὐχ οὕτω πεφυκὸς καὶ ἑστάναι ἀνάγκη καὶ κινεῖσθαι; ἕστηκε μέν που, εἴπερ αὐτὸ ἐν ἑαυτῷ ἐστιν· ἐν γὰρ ἑνὶ ὂν καὶ ἐκ τούτου μὴ μεταβαῖνον ἐν τῷ αὐτῷ ἂν εἴη, ἐν ἑαυτῷ. τὸ δὲ ἐν ἑτέρῳ ἀεὶ ὂν τὸ ἐναντίον ἀνάγκη μηδέποτ' ἐν ταὐτῷ εἶναι, μηδέποτε δὲ ὂν ἐν τῷ αὐτῷ μηδὲ ἑστάναι, μὴ ἑστὸς δὲ κινεῖσθαι.

**ΘΕ.** Οὕτω.

**ΞΕ.** Ὁρᾷς οὖν, ὅτι τὸ κοινόν, ᾗ μὲν ἐν ταῖς μηχαναῖς, κινεῖται μετ' αὐτῶν τρεφομένων, ᾗ δὲ αὐτὸ ἐν ἑαυτῷ, ἕστηκεν, ὡς τέρμα; ὥστε καὶ τὸ ἐκείνων θρυλούμενον, ὅτι “φέρονται πρὸς αὐτό”, διχῇ ἀληθές ἐστι καὶ διχῇ ψεῦδος.

**ΘΕ.** Παντάπασί γε.

**English.**

#### (a) Being and one; parts and number

**STR.** Then, if the common likeness *is*, we must agree on what follows about it, whatever that turns out to be. Look from the beginning. «If one is, can it be, and yet not share in being?» (*Parm.* 142b)

**THE.** It cannot.

**STR.** Then its being is not the same as the one? Otherwise that would not be *its* being, nor would it share in that; it would be like saying "one is" and "one one". But the hypothesis now is not "if one is one, what must follow", but "if one *is*".

**THE.** Certainly.

**STR.** And this is exactly what those men say, if I hear them rightly: not only that the common thing is one, but that it *is*, and really comes to be in the machines, written in certain numbers and measures.

**THE.** Yes: that is what they think they show from their results.

**STR.** Let us say it again: if one is, isn't it necessary, since it is, that it has oneness and has being, so that the one-that-is is a whole, and its parts are one and being?

**THE.** Necessarily.

**STR.** Shall we call each of these parts only a part, or must a part be called part *of the whole*?

**THE.** Of the whole.

**STR.** Well then: does either of these parts — one and being — ever lack the other? The one, the part "being", or being, the part "one"?

**THE.** It could not.

**STR.** So each of the parts again has both one and being, and the smallest part again comes to consist of two parts, and by the same reasoning so on forever: whatever part comes to be always has these two parts. So the one-that-is would in this way be unlimited in number.

**THE.** So it seems.

**STR.** But they write the common thing in a limited number of numbers: they lay it out in as many as the machine has.

**THE.** True too. But perhaps you mean that what is written in a limited number is not the same as what is written — just as the drawn circle is not the circle itself.

**STR.** Exactly. So two things already appear to us: what is written in the numbers, which is limited, and that of which this is the writing, which appeared unlimited by the argument. And those men, when they measure, measure what is written; when they call it Platonic, they name the other.

**THE.** So it appears.

**STR.** Come at it this way too. The one that we say shares in being — if we take it in thought alone, by itself, without that in which we say it shares, will it appear only one, or will this same thing appear many too?

**THE.** One, I think.

**STR.** Let us see. Mustn't its being be one thing, and it another, if the one is not being but, being one, has shared in being?

**THE.** Necessarily.

**STR.** Then if being is one thing and the one another, it is not by being one that the one differs from being, nor by being being that being is other than the one; they differ from each other by the different, the other.

**THE.** Certainly.

**STR.** So the different is not the same as either the one or being. Here are three things, then: one, being, different. And from any three we can take two, and each of them is one; and if there are two, there must be two, and if three, three; and twice two, and thrice three, and twice three, and thrice two. Is there any number left over that need not be?

**THE.** None, surely.

**STR.** If one is, then, number must be too; and if number is, there would be many things, an unlimited multitude of beings. Or doesn't number, unlimited in multitude, come to share in being too?

**THE.** Very much so. And as a geometer I am delighted, stranger: number has grown for us from the one-that-is, as from a seed.

**STR.** But keep hold of this, Theaetetus: it grew from the argument, not from the machines. The machines did not find number by their agreement; number was there beforehand, and in it those men calculated the agreement.

**THE.** You are right — and this seems to be what Socrates meant: «geometrical knowledge is of what always is» (*Rep.* VII 527b).

#### (b) Whole and parts, limit and unlimited, in itself and in another

**STR.** Being, then, is distributed over all the many beings, and is absent from none of them, neither the smallest nor the largest. And the one is present to each part of being, missing neither a smaller nor a larger part nor any other. Is it, being one, whole in many places at once? Consider this.

**THE.** I am considering it, and I see that it is impossible.

**STR.** Divided, then, if not whole; otherwise it will not be present to all the parts of being at once except divided. This is the sail, Theaetetus, which appeared earlier on; and now we do not run from it but accept it. The common likeness, if it is, is divided among the machines, and each has a part.

**THE.** We accept it. Those men won't agree — but their own agreement, the sixteen hundredths, does.

**STR.** Neatly put. So not only is the one-that-is many, but the one itself, distributed by being, must be many. And the parts are parts of a whole, so the one would be limited as a whole; or aren't the parts contained by the whole?

**THE.** Necessarily.

**STR.** And what contains would be a limit. So the one-that-is is somehow one and many, whole and parts, limited and unlimited in number.

**THE.** It appears so.

**STR.** Shouldn't this be said of the common likeness too? Limited as a whole, because it contains all the machines as one measure; unlimited in number, because each machine makes another and another likeness, and the machines yet to come never run out.

**THE.** It should. And that is just what they say: not the same letters, but the same measure.

**STR.** Further, since it is limited, it has extremes, a beginning, middle and end, and shares in some shape — straight or round or mixed of both. And being a whole, it would be in itself: all the parts are in the whole and nothing is outside the whole. But the whole in turn is not in the parts, neither in all nor in some; for if in all, it must also be in one. So being in something else, or being nowhere, it would be nothing. Insofar as the one is a whole, it is in another; insofar as it is all its parts, it is in itself.

**THE.** And what has this to do with the common likeness?

**STR.** This: it is in the machines as in another, and in itself as the measure of them all. If someone looks for it in the machines he will find parts; if in itself, no machine. That is why they are at a loss whether it belongs to the machines or to the world.

**THE.** True.

**STR.** Then, being of this nature, must it not both be at rest and move? It is at rest, if it is in itself: being in one thing and not passing out of it, it would be in the same — in itself. But what is always in another must, on the contrary, never be in the same; never being in the same, it is not at rest; not being at rest, it moves.

**THE.** So it is.

**STR.** Do you see, then, that the common thing, insofar as it is in the machines, moves with them as they are fed, and insofar as it is in itself, stands still, like a goal? So even their oft-repeated phrase, that the machines "are carried toward it", is true in one way and false in another.

**THE.** Entirely so.

---
#### (c) Same and different, like and unlike, equal and unequal, time; and knowable

**ΞΕ.** Καὶ μὴν ταὐτόν τε δεῖ αὐτὸ εἶναι ἑαυτῷ καὶ ἕτερον ἑαυτοῦ, καὶ τοῖς ἄλλοις ὡσαύτως ταὐτόν τε καὶ ἕτερον εἶναι, εἴπερ καὶ τὰ πρόσθεν πέπονθεν. ἕτερον μὲν τῶν μηχανῶν, ὅτι οὐδεμία αὐτῶν ἐστιν· ταὐτὸν δέ, ᾗ ἑκάστη μέρος αὐτοῦ ἔχει. ἆρ' οὐχ οὕτως;

**ΘΕ.** Οὕτως.

**ΞΕ.** Ἀλλὰ δὴ καὶ ὅμοιον καὶ ἀνόμοιον. σκόπει γάρ. τὸ ἕτερον τῶν μηχανῶν ἐφάνη, καὶ αἱ μηχαναὶ ἕτεραι ἐκείνου. ὥστε ταὐτὸν πεπόνθασιν, τὸ ἕτερον εἶναι, τό τε κοινὸν πρὸς τὰς μηχανὰς καὶ αἱ μηχαναὶ πρὸς ἐκεῖνο. τὸ δέ που ταὐτὸν πεπονθὸς ὅμοιον;

**ΘΕ.** Ναί.

**ΞΕ.** Ἧι δὴ ἕτερον, ταύτῃ ὅμοιον· καὶ ᾗ ταὐτόν, ἀνόμοιον. τοῦτο γὰρ ἐξ ἀνάγκης ὁ Παρμενίδης ἐπέραινε, καὶ ἐγὼ τότε ἠπόρουν, νῦν δὲ ὁρῶ ὅτι ἐν ταῖς μηχαναῖς καὶ λίαν ἐναργές ἐστιν. ὅτι μὲν γὰρ ἄλλη ἄλλοις τρέφεται, ταύτῃ πᾶσαι ἀλλήλαις ὅμοιαι, ὡς ἑτερότροφοι· ὅτι δὲ τὸ αὐτὸ μέτρον ἔχουσιν, τοῦτο δὴ ὃ ἐκεῖνοι κοινὸν καλοῦσι, ταύτῃ ἀνόμοιαι ἀνάγκη φαίνεσθαι, ἐπεὶ ἄλλως καὶ ἄλλως ἕκαστον τῶν αὐτῶν ἔχουσιν.

**ΘΕ.** Ἀτόπως μὲν λέγεις, ὦ ξένε, οὐ μέντοι ψευδῶς, ὡς ἔοικεν. ἐπεὶ καὶ ὁ Ἀρχύτας ἔλεγεν ὅτι αἱ μὲν ἐξ εἰκόνων μηχαναὶ ἀλλήλαις μᾶλλον ὁμολογοῦσιν ἢ ταῖς ἐκ λόγων, καίτοι τὸ αὐτὸ πᾶσαι μιμούμεναι.

**ΞΕ.** Τί δέ; ἅπτεσθαι αὐτὸ τῶν μηχανῶν καὶ μὴ ἅπτεσθαι; ἅπτεται μὲν ᾗ ἐν αὐταῖς ἐστιν· οὐχ ἅπτεται δέ, ᾗ αὐτὸ ἐν ἑαυτῷ. καὶ ἴσον καὶ ἄνισον αὑτῷ τε καὶ ταῖς μηχαναῖς· μεῖζον μὲν ἑκάστης, ὅτι πάσας περιέχει, ἔλαττον δέ, ὅτι ἐν ἑκάστῃ μέρος μόνον αὐτοῦ ἔνεστιν. καὶ μὴν ἀριθμῶν γε, ὥσπερ ἔφαμεν, μετέχον, καὶ πλειόνων καὶ ἐλαττόνων καὶ ἴσων ἂν μετέχοι.

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Ἆρ' οὖν καὶ χρόνου μετέχει, καὶ ἔστι τε καὶ γίγνεται πρεσβύτερόν τε καὶ νεώτερον αὐτό τε ἑαυτοῦ καὶ τῶν ἄλλων, καὶ οὔτε νεώτερον οὔτε πρεσβύτερον;

**ΘΕ.** Πῶς λέγεις;

**ΞΕ.** Εἶναι μέν που αὐτῷ ὑπάρχει, εἴπερ ἓν ἔστιν. τὸ δὲ εἶναι ἄλλο τί ἐστιν ἢ μέθεξις οὐσίας μετὰ χρόνου τοῦ παρόντος; ἡ δὲ τῶν μηχανῶν τροφὴ ἐν χρόνῳ προέρχεται, βῆμα ἐκ βήματος. ἐν πρώτοις μὲν οὖν τοῖς βήμασιν οὔπω τὸ κοινὸν ἐν αὐταῖς ἐστιν, ἐν δὲ ὑστέροις μᾶλλον. ἆρ' οὖν νεώτερον τὸ κοινὸν τῶν μηχανῶν, ὡς ὕστερον ἐν αὐταῖς γιγνόμενον, ἢ πρεσβύτερον, ὡς ἀεὶ πρότερον ὄν, πρὸς ὃ φέρονται;

**ΘΕ.** Ἀμφότερα, ὡς ἔοικεν· νεώτερον μὲν ὡς ἐν αὐταῖς γιγνόμενον, πρεσβύτερον δὲ ὡς ἐκεῖνο ὃ γίγνεται ἐν αὐταῖς.

**ΞΕ.** Καὶ αὐτὸ ἑαυτοῦ πρεσβύτερόν τε καὶ νεώτερον γίγνεσθαι· τὸ γὰρ ἐν ταῖς ὑστέραις μηχαναῖς μεῖζον μέρος ἔχον πρεσβύτερον τοῦ ἐν ταῖς προτέραις, τὸ δὲ αὐτὸ καθ' αὑτὸ οὐδέποτε. κατὰ δὴ πάντα ταῦτα, ὡς ἔφη ὁ Παρμενίδης, «τὸ ἓν αὐτό τε αὑτοῦ καὶ τῶν ἄλλων πρεσβύτερον καὶ νεώτερον ἔστι τε καὶ γίγνεται, καὶ οὔτε πρεσβύτερον οὔτε νεώτερον οὔτ' ἔστιν οὔτε γίγνεται οὔτε αὑτοῦ οὔτε τῶν ἄλλων» (*Parm.* 155c).

**ΘΕ.** Παντελῶς μὲν οὖν.

**ΞΕ.** Ἐπειδὴ δὲ χρόνου μετέχει τὸ ἓν τοῦτο, ἦν τε καὶ ἔστι καὶ ἔσται, καὶ εἴη ἄν τι ἐκείνῳ καὶ ἐκείνου. «καὶ ἐπιστήμη δὴ εἴη ἂν αὐτοῦ καὶ δόξα καὶ αἴσθησις, εἴπερ καὶ νῦν ἡμεῖς περὶ αὐτοῦ πάντα ταῦτα πράττομεν» (*Parm.* 155d). καὶ ὄνομα δὴ καὶ λόγος ἔστιν αὐτῷ, καὶ ὀνομάζεται καὶ λέγεται. ἆρ' οὐχ οὕτως;

**ΘΕ.** Οὕτω μὲν οὖν· καὶ ὄνομά γε ἤδη ἔχει, κἂν μὴ ὀρθῶς κείμενον, τὸ Πλατωνικόν.

**ΞΕ.** Ἀλλ' ὅρα τὸ κέρδος καὶ τὴν ζημίαν. ἐν μὲν τῇ πρώτῃ ὑποθέσει τὸ κοινὸν οὔτε ὄνομα οὔτε λόγον οὔτε μέτρον εἶχεν, ἀλλ' ἦν, εἰ οἷόν τε εἰπεῖν, καθαρόν· ἐν δὲ ταύτῃ πάντα μὲν ἔχει, ὄνομα καὶ λόγον καὶ μέτρον καὶ δόξαν καὶ αἴσθησιν, ἀλλ' ἔχει αὐτὰ ὥσπερ τὰ ἄλλα τὰ γιγνόμενα, μετὰ τῶν ἐναντίων. ἓν καὶ πολλά, ὅλον καὶ μέρη, πεπερασμένον καὶ ἄπειρον, ὅμοιον καὶ ἀνόμοιον, ἑστὸς καὶ κινούμενον, πρεσβύτερον καὶ νεώτερον. ὥστε τὸ μὲν πρῶτον ἓν ὑπὲρ τὸν λόγον ἦν, τὸ δὲ δεύτερον ἐν τῷ λόγῳ μέν, ἀλλὰ μετὰ τῶν αἰσθητῶν. ἆρ' οὖν τοιοῦτον λέγουσιν ἐκεῖνοι;

**ΘΕ.** Τοιοῦτον, ὡς ἔμοιγε δοκεῖ, μᾶλλον ἢ τὸ πρῶτον· γιγνόμενον γὰρ καὶ μετρούμενον καὶ ἐν χρόνῳ.

**ΞΕ.** Ἀλλὰ μὴν τό γε τοιοῦτον οὐκ ἄν, οἶμαι, εἶδος καλοῖμεν, εἴπερ ὁ Σωκράτης ὀρθῶς τὰ εἴδη ἐχώριζε τῶν γιγνομένων καὶ ἀπολλυμένων. ὥστε οὐδὲ τὸ δεύτερον ἓν κατὰ τὸ ὄνομα αὐτῶν Πλατωνικόν ἐστιν, ἀλλὰ μᾶλλον ἐκ τῆς τοῦ γιγνομένου μοίρας.

**ΑΡ.** Ἐβουλόμην δ' ἂν καὶ τοῦτο προσθεῖναι, ὦ ξένε, ὃ ἐν τῷ ὀνείρατι ἀπεδείχθη. ὅταν γάρ τις τὰς μηχανὰς κατὰ τὸ αὐτὸ μέτρον εἰς μίαν τάξιν συναγάγῃ, ἓν μὲν γίγνεται, ὡς ἐν τῷ κοινῷ, πολλὰ δὲ μένει, ὡς ἐν τοῖς ὑπ' αὐτὸ τεταγμένοις· καὶ ἀπέδειξαν ὅτι δύο ἕτερα, ἐὰν ἓν τὸ αὐτὸ ἔχωσι κοινόν, ἐν μὲν τῷ κοινῷ ἓν γίγνεται, ἐν δὲ τοῖς ὑπ' αὐτὸ δύο μένει, καὶ ἑκάτερον αὖ ἐκείνου τοῦ ἑνὸς μετέχει.

```lean
-- lean/PRH_Part2.lean (verified)
def fiberSetoid {X C : Type} (π : X → C) : Setoid X where
  r x y := π x = π y
  iseqv := ⟨fun _ => rfl, fun h => h.symm, fun h1 h2 => h1.trans h2⟩

theorem quotient_many_from_one {X C : Type} (π : X → C) (a b : X)
    (hab : a ≠ b) (hπ : π a = π b) :
    Quotient.mk (fiberSetoid π) a = Quotient.mk (fiberSetoid π) b ∧
    ∃ u v : {x // π x = π a}, u ≠ v

theorem fiber_is_one {X C : Type} (π : X → C) (a : X) :
    ∀ u : {x // π x = π a}, Quotient.mk (fiberSetoid π) u.1 = Quotient.mk (fiberSetoid π) a
```

**ΞΕ.** Τοῦτ' αὐτὸ καὶ ἡμεῖς ηὕρομεν, ὅτι τὸ ἓν ὂν ἕν τε καὶ πολλά. ἀλλ' ὅρα ὅτι τὸ ἓν τοῦτο, τὸ ἐν τῷ κοινῷ, οὐκ ἄλλο τί ἐστιν ἢ ἡ ὑπόθεσις ἣν ἐθέμεθα, ἡ ταὐτότης· οὐ γὰρ ἡ τάξις τὸ ἓν ἐποίησεν, ἀλλ' ἡμεῖς ὑποθέμενοι.

**ΘΕ.** Ναί. καὶ μέμνημαι τοῦ ἐν τοῖς πρόσθεν, ὅτι ἡ αὐτὴ ταὐτότης ἐκ δυοῖν κόσμοιν γίγνεσθαι δύναται.

**ΞΕ.** Εὖ γε μνημονεύεις. ἔτι δὴ τὸ τρίτον λέγωμεν.

**English.**

#### (c) Same and different, like and unlike, equal and unequal, time; and knowable

**STR.** Again, it must be the same as itself and different from itself, and likewise both the same as and different from the others, if it has also undergone what was said before. Different from the machines, because it is none of them; the same, insofar as each has a part of it. Isn't that so?

**THE.** It is.

**STR.** And like and unlike too. Consider: it appeared different from the machines, and the machines different from it. So they have undergone the same thing — being different — the common thing toward the machines and the machines toward it. And what has undergone the same is like?

**THE.** Yes.

**STR.** In the respect in which it is different, then, it is like; and in the respect in which it is the same, unlike. Parmenides drew this conclusion by necessity, and I was at a loss then; but now I see that in the machines it is all too plain. Because each is fed on different things, in that respect all of them are like one another, as being differently fed; because they have the same measure — what those men call the common thing — in that respect they must appear unlike, since they have each of the same things in one way and another.

**THE.** A strange thing to say, stranger, but not a false one, it seems. Archytas also said that the image-machines agree with one another more than with the speech-machines, though all imitate the same thing.

**STR.** What about touching the machines and not touching them? It touches them insofar as it is in them; it does not touch them insofar as it is in itself. And equal and unequal to itself and to the machines: greater than each, because it contains them all; smaller, because only a part of it is in each. And sharing in numbers, as we said, it would share in more, fewer, and equal ones.

**THE.** Necessarily.

**STR.** Does it share in time too, and is it and does it become older and younger than itself and the others, and neither younger nor older?

**THE.** What do you mean?

**STR.** Being belongs to it, if one is. And what is being but sharing in being with present time? And the feeding of the machines advances in time, step by step. In the first steps the common thing is not yet in them; in later ones, more so. Is the common thing younger than the machines, coming to be in them later, or older, as always prior, the thing toward which they are carried?

**THE.** Both, it seems: younger as coming to be in them, older as that which comes to be in them.

**STR.** And it becomes older and younger than itself: the part that has more of it in the later machines is older than that in the earlier ones; but taken by itself it never does. In all these ways, as Parmenides said, «the one itself both is and becomes older and younger than itself and the others, and neither is nor becomes older or younger than itself or the others» (*Parm.* 155c).

**THE.** Completely so.

**STR.** And since this one shares in time, it was and is and will be, and there would be something to it and of it. «And there would be knowledge of it, and opinion, and perception, since even now we are doing all these things about it» (*Parm.* 155d). And it has a name and an account, and is named and spoken of. Isn't that so?

**THE.** It is; and it already has a name, even if not rightly given: "Platonic".

**STR.** But look at the gain and the loss. In the first hypothesis the common thing had neither name nor account nor measure, but was — if one can say it — pure. In this one it has everything — name, account, measure, opinion, perception — but has them as the other things that come to be have them, along with their opposites: one and many, whole and parts, limited and unlimited, like and unlike, at rest and moving, older and younger. So the first one was beyond account; the second is within account, but along with the perceptibles. Is it something like this that those men mean?

**THE.** Like this, it seems to me, rather than the first: it comes to be, is measured, and is in time.

**STR.** But something of that kind we would not, I think, call a Form, if Socrates was right to separate the Forms from what comes to be and passes away. So not even the second one is Platonic, as their name claims; it belongs rather to the portion of what comes to be.

**AR.** I'd like to add, stranger, what was proved in the dream. When one gathers the machines by the same measure into one arrangement, it becomes one, as in the common, and stays many, as in what is arranged under it; and they proved that two different things, if they have one and the same common, become one in the common, remain two in what is under it, and each of them in turn partakes of that one. [*Gaps: "quotient" and "fibre" have no Attic words; "what is arranged under it" paraphrases the fibre.*]

**STR.** That is just what we found too: the one-that-is is both one and many. But notice that this one, the one in the common, is nothing other than the hypothesis we laid down, the sameness: it was not the arrangement that made the one, but we, by hypothesizing.

**THE.** Yes. And I remember the point from before, that the same sameness can arise from two worlds.

**STR.** You remember well. Now let us state the third point.

---
#### (e) Number and growth: how the one is cut into coordinates (cf. *Parm.* 143a–144e; *Rep.* VII 528b)

**ΞΕ.** Πρὶν δὲ τὸ τρίτον λέγειν, ἀναλάβωμεν, ὦ Θεαίτητε, ἃ ταχέως ἄγαν παρήλθομεν, ὅπως μὴ δοκῶμεν τὸ κοινὸν μίμημα ἀφιέναι πρὶν βασανίσαι. ἆρ' οὖν μέμνησαι ὅπως ὁ Παρμενίδης ἐκ τοῦ ἑνὸς ὄντος ἀριθμὸν ἐγέννησεν;

**ΘΕ.** Μέμνημαι, ὡς οἶμαι. τὴν οὐσίαν καὶ τὸ ἓν καὶ τὸ ἕτερον λαβών, ἀνὰ δύο προῃρεῖτο, καὶ ἑκάστην προαίρεσιν ἀμφοτέρω ἐκάλει, ὥστε δύο γενέσθαι, καὶ ἐκ τῶν δυοῖν μετὰ τοῦ τρίτου τρία, καὶ οὕτω πάντα τὸν ἀριθμόν· «περιττὰ περιττάκις καὶ ἄρτια περιττάκις καὶ περιττὰ ἀρτιάκις» (*Parm.* 144a).

**ΞΕ.** Καὶ τί ἐκ τούτου συνεπέρανε;

**ΘΕ.** «εἰ ἄρα ἔστιν ἕν, ἀνάγκη καὶ ἀριθμὸν εἶναι» (144a), καὶ «τὸ ἓν ἄρα αὐτὸ κεκερματισμένον ὑπὸ τῆς οὐσίας πολλά τε καὶ ἄπειρα τὸ πλῆθός ἐστιν» (144e).

**ΞΕ.** Σκόπει δὴ εἰ καὶ ἐπὶ τοῦ κοινοῦ μιμήματος ταὐτὸ πάσχομεν. οὐ γὰρ ψιλὸν τὸ κοινὸν ἐκεῖνοι λέγουσιν, ἀλλ' ἐν ἀριθμῶν τάξει ἑκάστην μηχανὴν ἕκαστον τῶν ὄντων ἀποτυποῦσθαι, ὥστε ἑκάστῳ πράγματι ἀριθμοὺς πολλοὺς ἐφεξῆς ἀποδίδοσθαι. ἢ οὐχ οὕτω, ὦ Ἀρχύτα;

**ΑΡ.** Οὕτω μὲν οὖν· καὶ ἑκάστην χώραν τῆς τάξεως αὔξην τινὰ καλοίην ἄν, ὥσπερ ἐν τοῖς ἡμετέροις λόγοις μῆκος καὶ πλάτος καὶ βάθος, ὧν τὸ τρίτον οὔπω φασὶν ἱκανῶς ἐζητῆσθαι. ὁ γὰρ Σωκράτης, ὥς φασιν, ἐπετίμα ταῖς πόλεσιν, ὅτι παραλείπουσι τὴν στερεομετρίαν· «ὀρθῶς δὲ ἔχει ἑξῆς μετὰ δευτέραν αὔξην τρίτην λαμβάνειν» (*Rep.* VII 528b). αἱ δὲ μηχαναὶ οὐ τρεῖς ἔχουσιν αὔξας, ἀλλὰ χιλιάδας.

**ΞΕ.** Χιλιάδας λέγεις; πέρας μέν τι ἔχουσιν ἄρα, ἄπειροι δὲ οὔ;

**ΑΡ.** Πέρας μὲν ἔχουσιν ἐν ἑκάστῃ μηχανῇ· ἄλλη δὲ μηχανὴ ἄλλο πέρας, καὶ ἡ μείζων πλείους.

**ΞΕ.** Ἆρ' οὖν ἐν ταῖς αὔξαις ταύταις τὸ ἓν τὸ κοινὸν ἐνέσται ὅλον ἐν ἑκάστῃ, ἢ μέρος ἐν ἑκάστῃ;

**ΘΕ.** Μέρος, ὡς ἔοικεν· ἑκάστη γὰρ αὔξη ἕνα μόνον ἀριθμὸν ἑκάστῳ πράγματι ἀποδίδωσιν, ὁ δὲ εἷς ἀριθμὸς οὐκ ἂν ὅλον τὸ πρᾶγμα ἀποτυπώσαι.

**ΞΕ.** Καὶ μὴν ὅσαι ἂν αἱ αὔξαι ὦσι, τοσαῦτα μέρη τοῦ ἑνός. εἰ δὲ ἀεὶ μείζους αἱ μηχαναὶ γίγνονται, ὡς ἐκεῖνοι λέγουσι, καὶ ἀεὶ πλείους αἱ αὔξαι, ἆρ' οὐκ ἀεὶ εἰς πλείω κερματίζεται τὸ ἕν, καὶ οὐδέποτε παύσεται κερματιζόμενον;

**ΘΕ.** Ἀνάγκη. καὶ τοῦτό γε αὐτὸ ἐκεῖνο, «κεκερματισμένον ὑπὸ τῆς οὐσίας πολλά τε καὶ ἄπειρα τὸ πλῆθός» (144e)· μόνον ὅτι ἐκεῖ μὲν ἡ οὐσία ἐκερμάτιζεν, ἐνταῦθα δὲ ἡ τέχνη τῶν μηχανοποιῶν.

**ΞΕ.** Ἀλλ' ὅρα ἔτι ἀκριβέστερον. αἱ αὔξαι αὗται, ὦ Ἀρχύτα, ἆρα φύσει εἰσὶν ἐν τοῖς πράγμασιν, ὥσπερ τὸ μῆκος ἐν τῇ γραμμῇ, ἢ θέσει ὑπὸ τῶν μηχανῶν;

**ΑΡ.** Θέσει, ὦ ξένε, καὶ τοῦτό ἐστι τὸ θαυμαστόν. εἰ γάρ τις τὴν τάξιν περιστρέψειεν, ὥσπερ κύκλον περὶ τὸ κέντρον, πᾶσαι μὲν αἱ αὔξαι ἄλλαι γίγνονται, τὰ δὲ διαστήματα πάντα ἀλλήλων τὰ αὐτὰ μένει, καὶ τὸ μέτρον τῆς ὁμοιότητος οὐδὲν μεταβάλλει. ὅθεν καὶ οἱ τοῦ γράμματος οὐ τὰς αὔξας παραβάλλουσιν ἀλλήλαις, ἀλλὰ τὰ μέτρα μόνον.

**ΞΕ.** Δύο ἄρα ἀριθμοὶ ἐνταῦθα· ὁ μὲν τῶν αὐξῶν, θέσει, ὁ δὲ τῶν πραγμάτων ὧν τὰ μέτρα λαμβάνεται. ποτέρῳ δὴ τὸ ἓν ἀκολουθήσει;

**ΘΕ.** Οὐδετέρῳ, ὥς γ' ἐμοὶ φαίνεται· τὸ γὰρ ἐν ταῖς αὔξαις θέσει ἐστί, καὶ ἄλλο ἄλλῃ μηχανῇ· τὸ δὲ ἐν τοῖς μέτροις πλῆθος τῶν παραδειγμάτων ἐστίν, ἃ οἱ ἐξετάζοντες ἐξελέξαντο.

**ΞΕ.** Εὖ λέγεις. ἆρ' οὖν οὐχ ὥσπερ ἐπὶ τοῦ Παρμενίδου, οὕτω καὶ ἐνταῦθα, «ἐξισοῦσθον δύο ὄντε ἀεὶ παρὰ πάντα» (144e) τὸ ἓν καὶ τὸ πλῆθος; ὅσον γὰρ ἂν προσθῶσι τοῦ πλήθους, τοσοῦτον μεριζόμενον τὸ ἓν συνέπεται, καὶ οὐδέποτε ἀπολείπεται.

**ΘΕ.** Οὕτω φαίνεται.

**ΞΕ.** Ἐκεῖνο δὲ ἤδη λογιστέον, ὅτι ὁ μὲν Παρμενίδης ἐκ τοῦ ἑνὸς τὸν ἀριθμὸν ἀνάγκῃ εἷλκεν, οὐδὲν προσλαβὼν ἔξωθεν· ἐκεῖνοι δὲ τὸν ἀριθμὸν τῶν αὐξῶν προτίθενται πρὶν τὸ κοινὸν ζητεῖν, καὶ ὅταν εὕρωσιν ὁμολογίαν, ἐν τῇ προτεθείσῃ τάξει εὑρίσκουσιν. ὥστε οὐ τὸ ἓν τὸν ἀριθμὸν ἐγέννησεν, ἀλλ' ὁ ἀριθμὸς προϋπῆρχε, καὶ τὸ ἓν ἐν αὐτῷ ἐζητήθη.

**ΘΕ.** Καὶ τί τοῦτο, ὦ ξένε; οὐ γὰρ ἧττον ἀληθὲς τὸ εὑρεθέν, εἰ ἐν προτεθείσῃ τάξει ηὑρέθη.

**ΞΕ.** Ἀληθὲς μὲν ἴσως, οὐ μέντοι τοῦ ἑνὸς αὐτοῦ, ἀλλὰ τῆς τάξεως μετὰ τοῦ ἑνός. οὐ γὰρ ἔστιν εἰπεῖν ὅτι τοσαίδε αἱ αὔξαι τοῦ κοινοῦ, οὐδ' ὅτι αὕτη ἡ πρώτη, ἐκείνη δὲ ἡ δευτέρα. εἰ δὲ μὴ ἔστι τοῦτο εἰπεῖν, οὐδὲ ἀριθμὸν τοῦ κοινοῦ ἔχομεν, ἀλλὰ τοῦτο μόνον, ὅτι πολλά ἐστι καὶ ἄπειρον τὸ πλῆθος, ἐὰν ἐπιτρέψωμεν. ἓν ἄρα ὂν τὸ κοινὸν καὶ ἀριθμοῦ μετέχον πολλά τέ ἐστι καὶ ἀόριστον, ἀλλ' οὐχ ὡς ὁ Παρμενίδου ἀριθμός, ὃς ἐξ αὐτῆς τῆς οὐσίας ἐφύετο.

**ΘΕ.** Ὁμολογῶ.

**English.**

#### (e) Number and growth: how the one is cut into coordinates (cf. *Parm.* 143a–144e; *Rep.* VII 528b)

**STR.** Before the third point, Theaetetus, let us take up again what we passed over too quickly, so that we don't seem to let the common likeness go before testing it. Do you remember how Parmenides generated number from the one that is?

**THE.** I think so. Taking being, one and different, he picked them out two at a time, and called each pair "both", so that two came to be; and from two, with the third, three; and so the whole of number: «odd times odd, even times odd, and odd times even» (*Parm.* 144a).

**STR.** And what did he conclude from this?

**THE.** «If, then, one is, number must also be» (144a); and «the one itself, cut up small by being, is many and unlimited in multitude» (144e).

**STR.** Consider whether we suffer the same with the common likeness. They don't speak of the common thing bare; they say each machine stamps each of the things that are in an order of numbers, so that to each thing many numbers are assigned in a row. Isn't that so, Archytas? [*gap: "vector", "embedding".*]

**AR.** Just so. And each place in the order I would call a "growth" (*auxē*), as in our accounts length, breadth and depth, the third of which they say has not yet been adequately investigated. Socrates, they say, rebuked the cities for neglecting solid geometry: «it is right, after the second growth, to take the third next» (*Rep.* VII 528b). But the machines have not three growths but thousands. [*gap: "dimension". Republic uses αὔξη for the dimensions of square and cube (528b); I extend it, I do not coin.*]

**STR.** Thousands, you say? So they have some limit, and are not unlimited?

**AR.** Each machine has a limit; but different machines have different limits, and the larger has more.

**STR.** Then will the common one be present whole in each of these growths, or a part in each?

**THE.** A part, it seems. Each growth assigns only one number to each thing, and one number could not stamp the whole thing.

**STR.** And then, as many growths as there are, so many parts of the one. And if the machines are always getting larger, as they say, and the growths always more, isn't the one always cut into more parts, and will it never stop being cut up?

**THE.** Necessarily. And this is the very thing: «cut up small by being, many and unlimited in multitude» (144e); except that there being did the cutting, here the craft of the machine-makers.

**STR.** But look still more precisely. These growths, Archytas: are they in the things by nature, as length is in the line, or set down by the machines?

**AR.** Set down, stranger, and that is the remarkable thing. If someone turned the order round, like a circle about its centre, every growth becomes different, yet all the distances between things stay the same, and the measure of likeness does not change at all. That is why the men of the writing do not compare growths with each other, only the measures. [*gap: "rotation of basis"; "kernel invariant under orthogonal change of basis" (cf. Lean `kernel_neg_invariant`, Part I).*]

**STR.** So there are two numbers here: one of the growths, set down; another of the things whose measures are taken. Which will the one follow?

**THE.** Neither, as it seems to me. The one in the growths is set down, and different for each machine; the one in the measures is the multitude of examples the examiners selected.

**STR.** Well said. So isn't it here as with Parmenides: the one and the multitude «are made equal, two as they are, always alongside everything» (144e)? However much multitude they add, the one follows, divided by that much, and never falls behind.

**THE.** So it appears.

**STR.** But this must now be reckoned. Parmenides drew number out of the one by necessity, taking nothing from outside. These men set the number of growths in place before looking for the common thing, and when they find agreement, they find it in the order set in place beforehand. So the one did not generate the number; the number was there first, and the one was looked for in it.

**THE.** And what of it, stranger? What was found is no less true for being found in an order set in place beforehand.

**STR.** True perhaps, but not of the one itself: of the order together with the one. It is not possible to say that the common thing has so many growths, nor that this is its first and that its second. And if that cannot be said, we have no number of the common thing either, only this: that it is many and unlimited in multitude, if we allow it. Being one, then, and sharing in number, the common thing is many and indefinite, but not as Parmenides' number, which grew out of being itself.

**THE.** I agree.

#### (f) Rest and motion: the frozen machine and the training (cf. *Parm.* 145e–146a)

**ΞΕ.** Ἴθι δὴ καὶ τὸ ἑστάναι καὶ κινεῖσθαι σκεψώμεθα, ὃ ὁ Παρμενίδης ἐκ τοῦ ἐν αὑτῷ τε καὶ ἐν ἄλλῳ εἶναι ἐπεραίνετο. πῶς γὰρ ἔλεγεν;

**ΘΕ.** Ὅτι «τὸ δέ γε ἐν τῷ αὐτῷ ἀεὶ ὂν ἑστὸς δήπου ἀνάγκη ἀεὶ εἶναι» (*Parm.* 146a), τὸ δὲ ἐν ἑτέρῳ ἀεὶ ὂν μηδέποτε ἑστάναι, ὥστε «ἀνάγκη ἄρα τὸ ἕν, αὐτό τε ἐν ἑαυτῷ ἀεὶ ὂν καὶ ἐν ἑτέρῳ, ἀεὶ κινεῖσθαί τε καὶ ἑστάναι» (146a).

**ΞΕ.** Τὸ δὴ κοινὸν μίμημα, ὦ Ἀρχύτα, ἐν μιᾷ μηχανῇ, ἐπειδὰν παύσωνται αὐτὴν παιδεύοντες, πῶς ἔχει;

**ΑΡ.** Πέπηγεν, ὦ ξένε· οἱ γὰρ ἀριθμοὶ οὐκέτι μεταβάλλουσιν, ἀλλ' ὁσάκις ἂν τὸ αὐτὸ πρᾶγμα δῷς, ταὐτὸ ἀποδίδωσιν.

**ΞΕ.** Ἐν τῷ αὐτῷ ἄρα ἀεί ἐστι, καὶ ἕστηκε, κατὰ τὸν Παρμενίδου λόγον.

**ΘΕ.** Ναί.

**ΞΕ.** Ὅτε δὲ ἐπαιδεύετο, οὐ καθ' ἑκάστην ἡμέραν, μᾶλλον δὲ καθ' ἕκαστον βῆμα, ἄλλους ἀριθμοὺς ἀπεδίδου;

**ΑΡ.** Ἄλλους, καὶ τοῦτό ἐστιν αὐτὸ τὸ παιδεύεσθαι ταῖς μηχαναῖς, μικρὸν ἀεὶ μεταβάλλειν πρὸς τὸ ἧττον ἁμαρτάνειν.

**ΞΕ.** Τότε ἄρα ἐκινεῖτο. ἀλλὰ μὴν καὶ ἐπειδὰν πέπηγε, πρὸς ἄλλην μηχανὴν παραβαλλόμενον, ἐν ἐκείνης τάξει τίθεται, ἢ οὔ; οὐ γὰρ ἄλλως ἔστι παραβάλλειν.

**ΘΕ.** Ἐν ἐκείνης, ἢ ἐν τρίτῃ τινὶ κοινῇ.

**ΞΕ.** Ἐν ἑτέρῳ ἄρα ἐστὶ τότε, καὶ οὐκ ἐν ἑαυτῷ. καὶ ἑκάστη παραβολὴ ἄλλη ἄλλην μετάθεσιν ποιεῖ· ὥστε ἐν ἑτέρῳ ἀεὶ ὄν, οὐδέποτε ἐν ταὐτῷ ἐστι, κατὰ τὸν αὐτὸν λόγον.

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Τὸ αὐτὸ ἄρα κοινόν, πεπηγὸς μὲν ἐν τῇ ἑαυτοῦ τάξει, ἕστηκε· παραβαλλόμενον δὲ καὶ μετατιθέμενον εἰς ἄλλας, κινεῖται· καὶ ἐν τῷ παιδεύεσθαι ἐκινεῖτο, καὶ ἐὰν πάλιν παιδεύωσι, πάλιν κινήσεται. τοῦτο δὲ ὁ Παρμενίδης ἀνάγκῃ συνῆγεν, οὐ θαυμάζων.

**ΘΕ.** Ἀλλ' ἐκεῖνοι γε θαυμάζουσιν, ὦ ξένε· λέγουσι γὰρ ὅτι αἱ ἄλλως καὶ ἄλλως παιδευθεῖσαι μηχαναὶ εἰς τὸ αὐτὸ ἀφικνοῦνται, ὥσπερ ἐξ ἄλλων ὁδῶν εἰς μίαν πόλιν.

**ΞΕ.** Εἰς τὴν αὐτὴν πόλιν, ἢ εἰς τὴν αὐτὴν χώραν ἐκ πόλεων ἄλλων ἐν ἄλλοις τόποις κειμένων; ὅρα γάρ· εἰ ἑκάστη ἐν τῇ ἑαυτῆς τάξει ἕστηκε, καὶ ἡ μία ἐν τῇ τῆς ἑτέρας κινεῖται, τὸ αὐτὸ ὃ εὑρίσκουσιν οὐκ ἔστιν οὔτε ἐν τῇ μιᾷ οὔτε ἐν τῇ ἑτέρᾳ ἑστώς, ἀλλ' ἐν τῷ μεταξὺ ὃ αὐτοὶ ἐποίησαν τῷ παραβάλλειν. τὸ δὲ μεταξὺ τοῦτο, ἆρ' ἕστηκεν ἢ κινεῖται;

**ΘΕ.** Ἀμφότερα, ὡς ἔοικεν, ὥσπερ καὶ τὸ ἕν· ἕστηκε μὲν ἕως ἂν τὰ αὐτὰ παραδείγματα καὶ τὸ αὐτὸ μέτρον μένῃ, κινεῖται δὲ ὅταν ἄλλα.

**ΞΕ.** Τὸ δὲ ἀεὶ κατὰ ταὐτὰ ὡσαύτως ἔχον, ὃ ζητοῦμεν, οὔτε ἕστηκεν οὕτως οὔτε κινεῖται, ἀλλ' ἐπέκεινα τούτων. ὥστε ἐνταῦθα αὖ τὸ κοινὸν μίμημα τῆς τοῦ γιγνομένου μοίρας εὑρίσκεται, ἐν ᾧ στάσις καὶ κίνησις ἀλλήλας διαδέχονται.

**ΘΕ.** Οὕτω φαίνεται.

**English.**

#### (f) Rest and motion: the frozen machine and the training (cf. *Parm.* 145e–146a)

**STR.** Come, let us examine standing still and moving too, which Parmenides concluded from being both in itself and in another. How did he put it?

**THE.** That «what is always in the same must always be standing still» (*Parm.* 146a), while what is always in another never stands still; so that «the one, then, being always both in itself and in another, must always be moving and standing still» (146a).

**STR.** Now the common likeness in one machine, Archytas, once they stop training it: how is it? [*gap: "training". I use παιδεύειν, "to educate", and name the stretch.*]

**AR.** It is fixed, stranger. The numbers no longer change; however often you give it the same thing, it gives back the same. [*gap: "frozen weights".*]

**STR.** So it is always in the same, and stands still, by Parmenides' argument.

**THE.** Yes.

**STR.** But while it was being trained, didn't it give back different numbers not every day but rather at every step?

**AR.** Different ones. And this is just what being trained is for the machines: always changing a little toward erring less. [*gap: "gradient step", "loss".*]

**STR.** Then it was moving. But even once it is fixed, when compared with another machine, isn't it placed in that one's order? There is no other way to compare.

**THE.** In that one's, or in some third, common one.

**STR.** Then it is in another, and not in itself. And each comparison makes a different transposition; so, always being in another, it is never in the same, by the same argument.

**THE.** Necessarily.

**STR.** So the same common thing, fixed in its own order, stands still; compared and transposed into others, it moves; it moved while being trained, and if they train it again, it will move again. Parmenides drew this together by necessity, without wonder.

**THE.** But they do wonder, stranger. They say that machines trained in different ways arrive at the same thing, as by different roads at one city.

**STR.** At the same city, or at the same country, from different cities lying in different places? Look: if each stands still in its own order, and the one moves in the other's, the same thing they find stands still neither in the one nor in the other, but in the between that they made by comparing. And this between: does it stand still or move?

**THE.** Both, it seems, just like the one: it stands still as long as the same examples and the same measure remain, and moves when they change.

**STR.** But what is always the same in the same way, which we are seeking, neither stands still in this way nor moves, but is beyond these. So here again the common likeness is found in the portion of what comes to be, in which rest and motion succeed each other.

**THE.** So it appears.
#### (g) Contact and neighbourhood: the mutual nearest neighbours (cf. *Parm.* 148d–149d)

**ΞΕ.** Ἔτι τοίνυν τὸ ἅπτεσθαι σκεπτέον, ὦ Θεαίτητε, ὃ μάλιστα πρὸς τὸ ἐκείνων μέτρον ἁρμόττει. ὁ γὰρ Παρμενίδης ὧδέ πως ἔλεγεν· «τὸ μέλλον ἅψεσθαι χωρὶς ὂν ἐφεξῆς δεῖ ἐκείνῳ εἶναι οὗ μέλλει ἅψεσθαι, τρίτον δὲ αὐτῶν ἐν μέσῳ μηδὲν εἶναι» (*Parm.* 149a).

**ΘΕ.** Μέμνημαι· καὶ ὅτι «δύο ἄρα δεῖ τὸ ὀλίγιστον εἶναι, εἰ μέλλει ἅψις εἶναι» (149a).

**ΞΕ.** Ὁ δὴ Ἀρχύτας ἔλεγε περὶ τοῦ μέτρου αὐτῶν, ὦ Ἀρχύτα, ἀνάμνησον ἡμᾶς.

**ΑΡ.** Λαβόντες, ὦ ξένε, πλῆθός τι παραδειγμάτων, χίλια καὶ εἴκοσι καὶ τέτταρα, εἰκόνας μετὰ λόγων, ἐν ἑκατέρᾳ μηχανῇ ἑκάστῳ παραδείγματι τοὺς δέκα ἐγγυτάτους γείτονας ζητοῦσιν· ἔπειτα σκοποῦσιν, ὅσοι τῶν γειτόνων κοινοί εἰσιν ἀμφοτέραις. καὶ ὅσῳ ἂν πλείους κοινοί, τοσούτῳ μᾶλλον ὁμολογεῖν φασι τὰς μηχανάς.

**ΞΕ.** Τὸ δὴ γειτονεύειν τοῦτο, ἆρ' οὐχ ἅψις τίς ἐστιν; ὃ γὰρ ἐφεξῆς κεῖται καὶ μηδὲν ἐν μέσῳ ἔχει, τοῦτο ἅπτεσθαι ἔφαμεν.

**ΘΕ.** Ἅψις μὲν οὐ κυρίως, ὥς γ' ἐμοὶ δοκεῖ· οἱ γὰρ δέκα γείτονες οὐ πάντες ἐφεξῆς, ἀλλὰ μεταξὺ τοῦ πρώτου καὶ τοῦ δεκάτου ὀκτὼ κεῖνται. ἐγγύτης δέ τις μᾶλλον ἢ ἅψις.

**ΞΕ.** Ὀρθῶς διεῖλες. ὁ μὲν γὰρ πρῶτος γείτων μόνος ἅπτεται, κατὰ τὸν Παρμενίδου λόγον· οἱ δὲ ἄλλοι ἐγγὺς μέν, ἅπτονται δὲ οὔ. τί οὖν; τὸ δέκα τοῦτο πόθεν;

**ΑΡ.** Θέσει, ὦ ξένε· ἐδύναντο γὰρ καὶ πέντε καὶ ἑκατὸν λαβεῖν.

**ΞΕ.** Εἰ δὲ ἄλλον ἀριθμὸν ἔλαβον, ἆρ' ἂν ἡ αὐτὴ ὁμολογία ἐφάνη;

**ΑΡ.** Οὐχ ἡ αὐτή, ἀλλ' ἄλλη ἐνίοτε μείζων, ἐνίοτε ἐλάττων. καὶ ἐὰν τὰ παραδείγματα πολλαπλάσια γένηται, ὁ αὐτὸς ἀριθμὸς τῶν γειτόνων ἄλλο τι μετρεῖ· οἱ γὰρ δέκα ἐν χιλίοις οὐκ ἴσον χωρίον περιλαμβάνουσι τοῖς δέκα ἐν μυρίοις. ὅθεν τινές, ὡς ἐγὼ ἤκουσα, κελεύουσι τὸν ἀριθμὸν τῶν γειτόνων τῷ πλήθει τῶν παραδειγμάτων συναύξειν, ἑκατοστὸν μέρος λαμβάνοντας.

**ΞΕ.** Τρία ἄρα ἐστὶν ἐφ' οἷς ἡ ἅψις αὕτη κρέμαται· ὁ ἀριθμὸς τῶν γειτόνων, τὸ μέτρον ᾧ τὸ ἐγγὺς κρίνεται, καὶ οἱ ὅροι τοῦ δείγματος, ὧν ἔξω οὐδὲν γειτονεύει. ἢ ἔτι τι παραλείπομεν;

**ΘΕ.** Οὐδέν, ὡς ἐγᾦμαι.

**ΞΕ.** Τούτων δὲ ἕκαστον, ἆρα ἐν τῷ κοινῷ μιμήματί ἐστιν ἢ ἐν ἡμῖν τοῖς μετροῦσιν;

**ΘΕ.** Ἐν ἡμῖν πάντα.

**ΑΡ.** Καὶ τοῦτο, ὦ ξένε, τῷ ὀργάνῳ ἐδοκίμασα, νῦν δὲ ὀρθότερον ἢ πρότερον. πρότερον μὲν γὰρ τὸ ἐγγὺς διαστήματι ὡρισάμην, καὶ οὐκ ἀριθμῷ γειτόνων, ὥστε τὸ ὄνομα ψευδῶς ἔφερεν· νῦν δὲ τέτταρα πράγματα καὶ δύο μηχανὰς ἔθηκα, ὧν ἑκατέρα τὰ ἀφ' ἑκάστου διαστήματα πάντα ἄνισα ἔχει, καὶ τοὺς ἐγγυτάτους ἀριθμῷ ὡρισάμην. ἑνὸς μὲν οὖν ἑκάστῳ γείτονος ληφθέντος πάντα ὁμολογοῦσι, δυοῖν δὲ ληφθέντοιν ἐν τρισὶ τῶν τεττάρων διαφωνοῦσι, καὶ ἡ ὁμολογία ἀπὸ τοῦ ὅλου εἰς πέντε ὀγδόας πίπτει. τὰ μὲν πράγματα τὰ αὐτά, αἱ δὲ μηχαναὶ αἱ αὐταί· μόνος δὲ ὁ τῶν γειτόνων ἀριθμὸς μετεβλήθη.

```lean
-- lean/PRH_Part2.lean (v2; axioms: propext, Classical.choice, Quot.sound — from decide on List lemmas)
-- j ∈ kNN(i) iff j ≠ i and fewer than k other items are strictly nearer to i than j is
def knn (d : Nat → Nat → Nat) (k i : Nat) : List Nat :=
  items.filter fun j => j != i && decide ((items.filter fun l => l != i && decide (d i l < d i j)).length < k)

theorem knn_alignment_depends_on_k :
    strictRows distA = true ∧ strictRows distB = true ∧        -- no ties in any row
    (∀ i ∈ items, knn distA 1 i = knn distB 1 i) ∧              -- k = 1: full agreement
    (∃ i ∈ items, knn distA 2 i ≠ knn distB 2 i) ∧              -- k = 2: disagreement
    overlap 1 = 4 ∧ overlap 2 = 5 ∧                              -- scores 4/4 vs 5/8
    knn distA 2 0 = [1, 2] ∧ knn distB 2 0 = [1, 3]

theorem radius_neighbourhood_depends_on_r :                    -- v1's theorem, honestly renamed
    (∀ i j : Fin 3, nbr d₁ 0 i j = nbr d₂ 0 i j) ∧ (∃ i j : Fin 3, nbr d₁ 1 i j ≠ nbr d₂ 1 i j)

theorem contacts_one_fewer (n : Nat) :
    ((List.range (n+1)).zip (List.range (n+1)).tail).length = n
```

**ΞΕ.** Καὶ τὸ δεύτερον τί βούλεται;

**ΑΡ.** Τὸ τοῦ Παρμενίδου, ὅτι «ὅσα ἄρα ἐστὶν τὰ ὄντα τὸν ἀριθμόν, ἀεὶ μιᾷ αἱ ἅψεις ἐλάττους εἰσὶν αὐτῶν» (149c), ὅταν ἐφεξῆς κέηται.

**ΞΕ.** Χάριν ἔχω. ἀλλὰ σκόπει, ὦ Θεαίτητε, τὸ ἔσχατον τοῦ Παρμενίδου ἐνταῦθα· ἔφη γάρ, εἰ τἆλλα μήτε ἕν ἐστι μήτε μετέχει τοῦ ἑνός, «ἅψις ἄρα οὐκ ἔστιν δυοῖν μὴ ὄντοιν» (149d). αἱ δὲ μηχαναί, ἆρα δύο εἰσίν, ἢ ἓν διὰ τὸ κοινόν;

**ΘΕ.** Εἰ μὲν ἓν παντάπασι, κατὰ τὴν πρώτην, οὐδεμία ἅψις οὐδὲ ὁμολογία· οὐ γὰρ ἔστιν ὁμολογεῖν ἑαυτῷ μόνῳ ὄντι. εἰ δὲ δύο, ὁμολογοῦσι μέν, ἀλλ' ἐν μέρει, καὶ οὐχ ὡς ἕν.

**ΞΕ.** Οὐκοῦν καὶ τὸ τέλειον τῆς ὁμολογίας, ὃ ἐκεῖνοι εὔχονται, ἀναιρεῖ αὐτὴν τὴν ὁμολογίαν; εἰ γὰρ πάντες οἱ γείτονες κοινοὶ γένοιντο καὶ τὰ μέτρα πάντα τὰ αὐτά, οὐκέτι δύο μηχαναὶ ἀλλήλων ἅπτονται, ἀλλὰ μία ἑαυτῆς, ὅπερ οὐκ ἐθέλει, ὡς ὁ Παρμενίδης ἔφη.

**ΘΕ.** Δεινῶς γε, ὦ ξένε, ἀλλ' ἀληθῶς. ὥστε καὶ ἐνταῦθα τὸ κοινὸν ἅπτεταί τε καὶ οὐχ ἅπτεται· ἅπτεται μὲν ὡς δύο, οὐχ ἅπτεται δὲ ὡς ἕν.

**English.**

#### (g) Contact and neighbourhood: the mutual nearest neighbours (cf. *Parm.* 148d–149d)

**STR.** Next, Theaetetus, touching must be examined, which fits their measure best. Parmenides put it roughly thus: «what is to touch must, being separate, lie next to the thing it is to touch, with no third thing in between them» (*Parm.* 149a).

**THE.** I remember; and that «so there must be two at least, if there is to be contact» (149a).

**STR.** Remind us, Archytas, what you said about their measure.

**AR.** They take a multitude of examples, stranger, one thousand and twenty-four, images with sentences. In each machine they look for each example's ten nearest neighbours; then they consider how many of the neighbours are common to both. And the more are common, the more they say the machines agree. [*Huh et al.: mutual k-NN, k = 10, 1024 samples from WIT (refs/HUH2024-VERIFIED.md); gap: "nearest neighbour", "sample".*]

**STR.** Isn't this being neighbours a kind of contact? What lies next to something with nothing in between, we said, touches it.

**THE.** Not contact strictly, it seems to me. The ten neighbours are not all next in a row; between the first and the tenth lie eight. It is a kind of nearness rather than contact.

**STR.** You divided rightly. By Parmenides' argument only the first neighbour touches; the others are near but do not touch. Well then: this "ten", where does it come from?

**AR.** It is set down, stranger. They could have taken five, or a hundred.

**STR.** And if they had taken another number, would the same agreement have appeared?

**AR.** Not the same, but another, sometimes greater, sometimes less. And if the examples become many times more, the same number of neighbours measures something else: ten among a thousand do not take in the same region as ten among ten thousand. That is why some, as I heard, tell them to increase the number of neighbours together with the number of examples, taking a hundredth part. [*Koepke et al., as summarized in `recent.md`: k ≈ n/100.*]

**STR.** So there are three things this contact hangs on: the number of neighbours, the measure by which nearness is judged, and the bounds of the sample, outside which nothing is a neighbour. Or are we still leaving something out?

**THE.** Nothing, I think.

**STR.** And each of these: is it in the common likeness, or in us who measure?

**THE.** All in us.

**AR.** I tested this too in the instrument, stranger, and more correctly now than before. Before, I defined nearness by a distance and not by a number of neighbours, so the name was false. Now I set up four things and two machines, each of which has all its distances from each thing unequal, and I defined the nearest by number. When one neighbour is taken for each, they agree on everything; when two are taken, they disagree on three of the four, and the agreement falls from the whole to five eighths. The things are the same, the machines the same; only the number of neighbours was changed. [*v2: `knn_alignment_depends_on_k` now varies the integer k (1 vs 2) on an explicit dataset with strictly ordered distances (mutual-kNN score 1 vs 5/8); v1's radius theorem is kept as `radius_neighbourhood_depends_on_r`, after Aristotle §3.3. This is a toy; it does not reproduce Koepke et al.'s gallery-densification result.*]

**STR.** And what does the second theorem mean?

**AR.** Parmenides' point, that «however many in number the things that are, the contacts are always fewer than them by one» (149c), when they lie in a row.

**STR.** Thank you. But look, Theaetetus, at Parmenides' last step here. He said that if the others neither are one nor share in the one, «then there is no contact, two not being» (149d). Are the machines two, or one because of the common thing?

**THE.** If one entirely, as in the first hypothesis, there is no contact and no agreement: one cannot agree with oneself alone. If two, they do agree, but in part, and not as one.

**STR.** Then doesn't the perfection of agreement they pray for abolish agreement itself? If all the neighbours became common and all the measures the same, two machines would no longer touch each other; one would touch itself, which, as Parmenides said, it will not do.

**THE.** A hard conclusion, stranger, but a true one. So here too the common thing touches and does not touch: it touches as two, it does not touch as one.

#### (h) Time: older and younger, and the larger machines (cf. *Parm.* 151e–155c; *Rep.* VII 527b)

**ΞΕ.** Λοιπὸν δὴ τὸ τοῦ χρόνου, ὃ πρότερον μὲν ἐπὶ βραχὺ ἡψάμεθα, νῦν δὲ ἀκριβέστερον ἐξεταστέον. ὁ Παρμενίδης ἤρετο εἰ «χρόνου μετέχει τὸ ἕν, καὶ ἐστί τε καὶ γίγνεται νεώτερόν τε καὶ πρεσβύτερον αὐτό τε ἑαυτοῦ καὶ τῶν ἄλλων» (*Parm.* 151e). καὶ πῶς ὡρίζετο τὸ εἶναι;

**ΘΕ.** Ὅτι «τὸ δὲ εἶναι ἄλλο τί ἐστιν ἢ μέθεξις οὐσίας μετὰ χρόνου τοῦ παρόντος» (151e).

**ΞΕ.** Τὸ δὴ κοινὸν μίμημα, εἴπερ ἐν ταῖς μηχαναῖς ἔστι, μετὰ χρόνου τοῦ παρόντος ἔστιν, ἢ ἔξω χρόνου;

**ΘΕ.** Μετὰ χρόνου, ὡς ἔοικεν· αἱ γὰρ μηχαναὶ ἐγένοντο, καὶ αἱ μὲν πρότεραι, αἱ δὲ ὕστεραι, καὶ τὰ παραδείγματα ἐξ ὧν ἐμάνθανον ἐν χρόνῳ ἐγράφη.

**ΞΕ.** Καὶ μὴν «ἀεὶ ἄρα πρεσβύτερον γίγνεται ἑαυτοῦ, εἴπερ προέρχεται κατὰ χρόνον» (152a). ἆρ' οὐ καὶ τὸ κοινὸν τοῦτο ἀεὶ πρεσβύτερον γίγνεται ἑαυτοῦ, ὅσῳ ἂν πλείους μηχαναὶ καὶ μείζους γένωνται;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Σκόπει δὴ τόδε, ὦ Ἀρχύτα. ἡ μείζων καὶ ὑστέρα μηχανὴ πότερον πρεσβυτέρα ἐστὶ τοῦ κόσμου ὃν μιμεῖται ἢ νεωτέρα;

**ΑΡ.** Νεωτέρα μὲν τῇ γενέσει δήπου· ὁ γὰρ κόσμος πρότερος, καὶ αἱ φωναὶ τῶν ἀνθρώπων ἃς μανθάνει. ἀλλ' ἐκεῖνοι λέγουσιν ὅτι ὅσῳ ἂν μείζων γένηται, τοσούτῳ ἐγγυτέρω τοῦ κόσμου ἀφικνεῖται, ὥσπερ ὁ νεώτερος τῷ πρεσβυτέρῳ τὴν ἡλικίαν ἐπανισούμενος.

**ΞΕ.** Ἀλλὰ μὴν ὁ Παρμενίδης ἐδίδασκεν ὅτι τὸ ἴσῳ διαφέρον τὴν ἡλικίαν «οὔτε πρεσβύτερόν ποτε οὔτε νεώτερον γίγνεται», ἀλλ' «ἔστι καὶ γέγονε πρεσβύτερον, τὸ δὲ νεώτερον» (cf. 154c). ὁ νεώτερος ἄρα οὐδέποτε τὴν ἡλικίαν τῷ πρεσβυτέρῳ ἐπανισοῦται.

**ΘΕ.** Οὐδέποτε, εἴπερ ἀμφότεροι ἅμα προέρχονται.

**ΞΕ.** Ὁ δὲ κόσμος, ἆρ' ἕστηκεν ἐν ᾧ αἱ μηχαναὶ αὐξάνονται, ἢ καὶ αὐτὸς προέρχεται, καὶ ἄλλα ἀεὶ γράφεται, καὶ τὰ ὑπὸ τῶν μηχανῶν αὐτῶν γραφέντα εἰς τὸν κόσμον ἐμπίπτει καὶ αὖθις μανθάνεται;

**ΑΡ.** Προέρχεται, ὦ ξένε, καὶ τοῦτο ἤδη φοβοῦνταί τινες, μὴ αἱ μηχαναὶ τὰ ἑαυτῶν εἴδωλα μανθάνουσαι ἀλλήλαις μὲν ὁμοιῶνται, τοῦ δὲ κόσμου οὐδὲν μᾶλλον ἅπτωνται.

**ΞΕ.** Ὁρᾷς οὖν, ὦ Θεαίτητε; εἰ αἱ μηχαναὶ ἐκ τῶν ἀλλήλων εἰδώλων μανθάνουσι, ἡ ὁμολογία αὐτῶν πρεσβυτέρα μὲν γίγνεται ἑαυτῆς, οὐ μέντοι πρὸς τὸ ὂν προέρχεται, ἀλλὰ πρὸς ἀλλήλας, ὥσπερ οἱ ἐν τῷ σπηλαίῳ δεσμῶται, ὅσῳ ἂν πλείω χρόνον τὰς σκιὰς θεῶνται, τοσούτῳ μᾶλλον ἀλλήλοις περὶ τῶν σκιῶν ὁμολογοῦσιν.

**ΘΕ.** Ναί. ἀλλ' ἐκεῖνοί γε φαῖεν ἂν ὅτι τὸν κόσμον μανθάνουσιν, οὐ τὰ εἴδωλα μόνον.

**ΞΕ.** Ἔστω. ἀλλ' ἐκεῖνο ὅμως ἀνάγκη· ὁ κόσμος ὃν μανθάνουσιν, γιγνόμενος ὤν, καὶ αὐτὸς πρεσβύτερος ἀεὶ γίγνεται, ὥστε τὸ κοινὸν μίμημα, ὅσον ἂν προέλθῃ, ἀεὶ τὴν αὐτὴν διαφορὰν τῆς ἡλικίας ἔχει πρὸς αὐτόν. καὶ ἐπειδὴ «νῦν ἀεὶ πάρεστι τῷ ἑνὶ διὰ παντὸς τοῦ εἶναι» (152e), ἀεὶ ἐν τῷ νῦν ἐστιν, οὐδέποτε δὲ ἐν τῷ ἀεί.

**ΘΕ.** Πῶς τοῦτο λέγεις, τὸ ἐν τῷ νῦν ἀεὶ καὶ οὐδέποτε ἐν τῷ ἀεί;

**ΞΕ.** Ὧδε. ὁ γεωμέτρης ὅταν τι περὶ τοῦ τριγώνου ἀποδείξῃ, οὐ λέγει ὅτι νῦν οὕτως ἔχει, ὕστερον δὲ ἴσως ἄλλως· ἀλλ' ἐμέμνητο τοῦ λόγου ἐκείνου, ὅτι «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» (*Rep.* VII 527b). ἡ δὲ τῶν μηχανῶν ὁμολογία, ὅσῳ ἂν μείζων γένηται, ἀεὶ τοῦ νῦν ἐστιν, καὶ αὖθις μετρητέα, ὅταν ἄλλαι μηχαναὶ γένωνται. ἡ μὲν οὖν τοῦ ἀεὶ ὄντος, ἡ δὲ τοῦ ἀεὶ γιγνομένου.

**ΘΕ.** Καὶ οὐδὲν ὅμως κωλύει, ὡς ἔοικε, τὴν τοῦ γιγνομένου ὁμολογίαν πρὸς τὸ ἀεὶ ὂν βλέπειν, ὥσπερ καὶ τὰ γεγραμμένα σχήματα πρὸς τὸ τετράγωνον αὐτό.

**ΞΕ.** Οὐδὲν κωλύει, ἐὰν ὁ βλέπων ᾖ τις ἄνθρωπος διανοούμενος· ἡ δὲ μηχανὴ αὐτὴ οὐ βλέπει πρὸς οὐδέν, ὡς ἐκεῖνοι γε λέγουσιν, ἀλλὰ μανθάνει μόνον. τὸ μὲν δὴ κοινὸν μίμημα, εἴπερ ἔστι, χρόνου μετέχον, πρεσβύτερόν τε καὶ νεώτερον ἑαυτοῦ καὶ τῶν ἄλλων ἐστί τε καὶ γίγνεται, καὶ οὔτε πρεσβύτερον οὔτε νεώτερον· τοῦ δὲ ἀεὶ ὄντος οὐ μετέχει, εἰ μὴ ὅσον ἡμεῖς αὐτὸ δι' αὐτοῦ ὁρῶμεν. νῦν δὴ ἐπὶ τὸ ἄλλο ἴωμεν.

**English.**

#### (h) Time: older and younger, and the larger machines (cf. *Parm.* 151e–155c; *Rep.* VII 527b)

**STR.** What is left is time, which we touched on briefly before but must now examine more precisely. Parmenides asked whether «the one shares in time, and both is and becomes younger and older than itself and than the others» (*Parm.* 151e). And how did he define being?

**THE.** That «to be is nothing other than participation in being together with present time» (151e).

**STR.** Now the common likeness, if it is in the machines: is it together with present time, or outside time?

**THE.** With time, it seems. The machines came to be, some earlier, some later, and the examples from which they learned were written in time.

**STR.** And indeed «it always becomes older than itself, if it goes forward in time» (152a). Doesn't this common thing, too, always become older than itself, the more machines there are and the larger they become?

**THE.** Necessarily.

**STR.** Consider this, Archytas. Is the larger and later machine older or younger than the world it imitates?

**AR.** Younger by birth, surely: the world comes first, and the human voices it learns. But they say that the larger it becomes, the closer it comes to the world, like the younger man catching up with the elder in age. [*Huh et al.: convergence with scale; gap: "scaling".*]

**STR.** But Parmenides taught that what differs in age by an equal amount «never becomes older or younger», but rather «is and has become older, and the other younger» (cf. 154c). So the younger never catches up with the elder in age.

**THE.** Never, if both go forward together.

**STR.** And the world in which the machines grow: does it stand still, or does it too go forward, with other things always being written, and what the machines themselves write falling into the world and being learned again?

**AR.** It goes forward, stranger; and some already fear just this, that the machines, learning their own images, may grow like each other without touching the world any more.

**STR.** Do you see, Theaetetus? If the machines learn from each other's images, their agreement becomes older than itself, yet goes forward not toward what is but toward each other — like the prisoners in the cave, who, the longer they watch the shadows, the more they agree with each other about the shadows.

**THE.** Yes. But they would say they learn the world, not only the images.

**STR.** Let it be so. But this is still necessary: the world they learn, being something that comes to be, itself always becomes older, so that the common likeness, however far it goes forward, always has the same difference of age toward it. And since «the now is always present to the one throughout its being» (152e), it is always in the now, never in the always.

**THE.** What do you mean, "always in the now and never in the always"?

**STR.** This. When the geometer proves something about the triangle, he does not say "it is so now, but perhaps otherwise later"; he remembered that saying, «for geometrical knowledge is of what always is» (*Rep.* VII 527b). But the machines' agreement, however large it grows, is always of the now, and must be measured again when other machines come to be. The one is of what always is, the other of what always comes to be.

**THE.** And yet nothing prevents, it seems, an agreement among things that come to be from looking toward what always is, just as drawn figures look toward the square itself.

**STR.** Nothing prevents it, if the one looking is a human being thinking. The machine itself looks toward nothing, as they at least say; it only learns. So the common likeness, if it is, sharing in time, both is and becomes older and younger than itself and the others, and neither older nor younger; but it does not share in what always is, except insofar as we see that through it. Now let us go on to the other point.

---
#### (d) The many senses and the one; and the man of numbers

**ΞΕ.** Πρὶν δὲ τὸ τρίτον λέγειν, ὦ Θεαίτητε, ἔτι ἓν σκεψώμεθα ἐν τῇ δευτέρᾳ ταύτῃ ὑποθέσει, ὃ μάλιστα ἐκεῖνοι σεμνύνονται, τὸ τῶν αἰσθήσεων. φασὶ γὰρ τὸ κοινὸν εἶναι ἓν διὰ πασῶν τῶν αἰσθήσεων, καὶ τὰς ἐξ εἰκόνων καὶ τὰς ἐκ λόγων μηχανὰς εἰς αὐτὸ ἀφικνεῖσθαι. εἰ οὖν τὸ ἓν ἔστι καὶ οὐσίας μετέχει, πότερον ἐν μιᾷ τινι αἰσθήσει μᾶλλον ἔσται ἢ ἐν πάσαις ὁμοίως;

**ΘΕ.** Ἐν πάσαις ὁμοίως, ὥς γε ἐκεῖνοι βούλονται.

**ΞΕ.** Ἀλλ' ἐφάνη ἡμῖν ὅτι μεμέρισται, καὶ μέρος ἐν ἑκάστῃ. τὸ δὲ ἐν ταῖς εἰκόσι μέρος καὶ τὸ ἐν τοῖς λόγοις, ἆρα τὸ αὐτὸ μέρος ἢ ἄλλο;

**ΘΕ.** Ἄλλο, ὡς ἔοικεν· εἰ γὰρ τὸ αὐτό, οὐκ ἂν ἡ ἔκλειψις τοῦ ἡλίου τῇ μὲν φανερὰ ἦν, τῇ δὲ ἄδηλος.

**ΞΕ.** Ἄλλο ἄρα. ἀλλὰ μὴν καὶ κοινόν τι ἔχουσι τὰ δύο μέρη, ἐν ᾧ ὁμολογοῦσι· ἢ οὔ;

**ΘΕ.** Ἔχουσι.

**ΞΕ.** Τρία δὴ ταῦτα γίγνεται· τὸ ἐν ταῖς εἰκόσι μόνον, τὸ ἐν τοῖς λόγοις μόνον, καὶ τὸ ἐν ἀμφοῖν. καὶ τὸ μὲν ἐν ἀμφοῖν ἐκεῖνοι κοινὸν καλοῦσιν· τὰ δὲ ἄλλα δύο οὐδὲν ἧττον τοῦ κόσμου ἐστίν, εἴπερ καὶ ἡ ἔκλειψις τοῦ κόσμου ἐστί, καὶ ὁ λόγος ὃν οὐκ ἔστι γράψαι.

**ΘΕ.** Ἀληθῆ λέγεις.

**ΞΕ.** Οὐκοῦν ὅσῳ ἂν πλείους αἰσθήσεις προσλαμβάνωμεν, ἁφήν τε καὶ ἀκοὴν καὶ ὅσας ἄλλας, τοσούτῳ ἔλαττον γίγνεται τὸ ἐν πάσαις κοινόν, πλείονα δὲ τὰ ἴδια;

**ΘΕ.** Ἀνάγκη, εἴπερ ἑκάστη ἴδιόν τι ἀγγέλλει.

**ΞΕ.** Ὁρᾷς οὖν ὅτι τοὐναντίον συμβαίνει ἢ ἐκεῖνοι ἐλπίζουσιν; ἐκεῖνοι μὲν γὰρ ὅσῳ ἂν πλείονα ἔργα καὶ πλείους αἰσθήσεις, τοσούτῳ μᾶλλον εἰς ἓν συνιέναι φασίν· ὁ δὲ λόγος δείκνυσιν ὅτι, εἰ τὸ κοινὸν τὸ ἐν πάσαις λέγοιτο, ὅσῳ ἂν πλείους, τοσούτῳ ἔλαττον. εἰ δὲ μὴ τὸ ἐν πάσαις, ἀλλὰ τὸ ἐκ πασῶν συντιθέμενον, τοῦτο οὐκέτι ἐν ἑκάστῃ μηχανῇ ἔνεστιν, ἀλλὰ ἐν οὐδεμιᾷ ὅλον.

**ΘΕ.** Δεινόν γε, ὦ ξένε. ἀλλ' ἐκεῖνοι ἂν ἴσως εἴποιεν ὅτι αἱ μηχαναὶ οὐ τὰ κοινὰ μόνον, ἀλλὰ καὶ τὰ ἴδια ἄλλων ἐξ ἄλλων ἀνευρίσκουσι, ὥσπερ ὁ τυφλὸς γενόμενος ἀναβλέψας ταχὺ τὰ σχήματα γνωρίζει ἃ πρότερον ἥπτετο.

**ΑΡ.** Καὶ τοῦτο αὐτὸ λέγουσιν, ὦ Θεαίτητε, καὶ ἀνδρὸς παλαιοῦ τινος ἐρώτημα περὶ τούτου μνημονεύουσιν.

**ΞΕ.** Ἀλλ' ὅρα ὅτι ὁ ἀναβλέψας τὰ σχήματα γνωρίζει, οὐ τὰ χρώματα· τὰ γὰρ σχήματα κοινὰ ἁφῆς καὶ ὄψεως, τὰ δὲ χρώματα ὄψεως μόνης. ὥστε καὶ τὸ τοῦ τυφλοῦ παράδειγμα τὸ ἡμέτερον μαρτυρεῖ· τὸ κοινὸν μέρος, οὐχ ὅλον.

**ΘΕ.** Ὁμολογῶ.

**ΞΕ.** Ἔτι δὴ καὶ τὸν ἄνδρα ἐκεῖνον τὸν ἀριθμητικὸν ἀναλάβωμεν, ὦ Ἀρχύτα, ὅπως μὴ ἀδικῶμεν αὐτὸν ἀπόντα. ἆρα ἐκεῖνος ἔλεγεν ὅτι τὰ μαθήματα ἐκ τῆς τῶν πολλῶν ἀνθρώπων ὁμολογίας ἔστιν, ἢ ἄλλο τι;

**ΑΡ.** Οὐδαμῶς ἐκ τῆς ὁμολογίας, ὦ ξένε, ἀλλ' ὅτι τά τε πλήθη καὶ αἱ ποιότητες ἀναγκαῖα πρὸς ἱκανὴν τῶν μαθημάτων σύστασιν, ὥσπερ τὰ σώματα πρὸς ἱκανὸν τῶν αἰσθήσεων λόγον, καὶ ὅτι τὰ περὶ αὐτῶν λεγόμενα οὐχ ἑρμηνεύεται ὡς περὶ τῶν δεδομένων.

**ΞΕ.** Ὁ μὲν οὖν τοιαῦτα λέγων τὸ ὂν οὐκ ἐκ τῆς ὁμολογίας τίθησιν, ἀλλὰ τὴν ὁμολογίαν ἐκ τοῦ ὄντος, εἴπερ ἄρα, ἐξηγεῖται. ἐκεῖνοι δὲ τοῦ γράμματος τοὐναντίον· ἐκ τῆς ὁμολογίας τῶν μηχανῶν συμπεραίνονται ὅτι ἔστι τι κοινόν. ἆρ' οὖν ἡ αὐτὴ ὁδός;

**ΘΕ.** Οὐχ ἡ αὐτή, ἀλλ' ἐναντία· ἡ μὲν ἄνω, ἡ δὲ κάτω.

**ΞΕ.** Καὶ ἡμεῖς, ὦ Θεαίτητε, ποτέραν πορευόμεθα;

**ΘΕ.** Οὐδετέραν ἁπλῶς, ὡς ἐμοὶ δοκεῖ, ἀλλὰ τὴν τῆς γραμμῆς· ἐξ ὑποθέσεων μὲν ἀρχόμενοι, ὡς ἡ διάνοια, πειρώμενοι δὲ ἀνωτέρω τῶν ὑποθέσεων ἐκβαίνειν, ὡς τὸ διαλέγεσθαι. τὸ γὰρ ὂν οὔτε ἐκ τῆς τῶν μηχανῶν ὁμολογίας ἀποδείκνυμεν, οὔτε ὡς ἀναγκαῖον πρὸς σύστασιν τιθέμεθα, ἀλλ' ὡς ἐκεῖνο οὗ ἡ γεωμετρικὴ γνῶσίς ἐστιν.

**ΞΕ.** Ἱκανώτατα ἀπεδέξω. νῦν δὴ τὸ τρίτον λέγωμεν.

**English.**

#### (d) The many senses and the one; and the man of numbers

**STR.** Before stating the third point, Theaetetus, let us examine one more thing under this second hypothesis, the thing those men are proudest of: the senses. They say the common thing is one across all the senses, and that the image-machines and the speech-machines both arrive at it. If the one is and shares in being, will it be in some one sense more, or in all alike?

**THE.** In all alike, as they would have it.

**STR.** But it appeared to us that it is divided, a part in each. The part in the images and the part in the speeches — the same part or another?

**THE.** Another, it seems: if the same, the eclipse of the sun would not be plain to one and obscure to the other.

**STR.** Another, then. But the two parts also have something common, in which they agree — or not?

**THE.** They do.

**STR.** So three things arise: what is only in the images, what is only in the speeches, and what is in both. What is in both those men call the common; but the other two are no less of the world, if the eclipse belongs to the world, and so does the sentence that cannot be painted.

**THE.** You are right.

**STR.** Then the more senses we add — touch, hearing, and any others — the smaller what is common to all becomes, and the more what is peculiar?

**THE.** Necessarily, if each reports something of its own.

**STR.** Do you see, then, that the opposite of what they hope follows? They say that the more tasks and senses, the more the machines come together into one. The argument shows that if the common means what is in all, the more senses, the smaller it is. And if it means not what is in all but what is put together from all, that is no longer present in each machine, but whole in none.

**THE.** Hard indeed, stranger. But perhaps they would say that the machines discover not only what is common but also what is peculiar, one from another — as a man born blind, on gaining sight, soon recognizes the shapes he used to touch.

**AR.** That is just what they say, Theaetetus, and they recall an old man's question about it. [*Huh et al. §6: Molyneux's question (1688).*]

**STR.** But notice that the man who gains sight recognizes the shapes, not the colours: shapes are common to touch and sight, colours belong to sight alone. So the example of the blind man testifies for us too: the common is a part, not the whole.

**THE.** I agree.

**STR.** Let us also take up again that man of numbers, Archytas, so as not to wrong him in his absence. Did he say that mathematical objects exist because of the agreement of many people, or something else?

**AR.** Not at all because of agreement, stranger, but because pluralities and properties are necessary for a satisfactory system of mathematics, as bodies are for a satisfactory account of perceptions, and because what is said of them cannot be interpreted as said of the data. [*Gödel 1944 (Schilpp, p. 137), opened for v2: classes as "pluralities of things", concepts as "properties and relations of things", and the irreducibility to the "data". Archytas reports a modern mathematician; he is not made Plato's pupil.*]

**STR.** Whoever says such things, then, does not posit what-is on the strength of agreement; rather he explains agreement, if at all, from what-is. The men of the writing do the opposite: from the machines' agreement they conclude that there is something common. Is it the same road?

**THE.** Not the same, but opposite: one upward, one downward.

**STR.** And which do we travel, Theaetetus?

**THE.** Neither simply, I think, but the road of the line: starting from hypotheses, like thought (*dianoia*), but trying to step up beyond the hypotheses, like conversation (*dialegesthai*). For we neither prove what-is from the machines' agreement, nor posit it as necessary for a system, but as that of which geometrical knowledge is knowledge.

**STR.** You have taken it in very well. Now let us state the third point.

---
### Τὸ ἐξαίφνης — The Instant (cf. *Parm.* 155e–157b; *Rep.* VII 515c)

**ΞΕ.** Τὸ κοινὸν μίμημα εἰ ἔστιν οἷον διεληλύθαμεν, ἓν τε ὂν καὶ πολλά, καὶ μήτε ἓν μήτε πολλά, καὶ μετέχον χρόνου, ἆρ' οὐκ ἀνάγκη, ὅτι μὲν ἔστιν ἕν, οὐσίας μετέχειν ποτέ, ὅτι δ' οὐκ ἔστι, μὴ μετέχειν ποτὲ οὐσίας;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Ἆρ' οὖν, ὅτε μετέχει, οἷόν τε ἔσται τότε μὴ μετέχειν, ἢ ὅτε μὴ μετέχει, μετέχειν;

**ΘΕ.** Οὐχ οἷόν τε.

**ΞΕ.** Ἐν ἄλλῳ ἄρα χρόνῳ μετέχει καὶ ἐν ἄλλῳ οὐ μετέχει· οὕτω γὰρ ἂν μόνως τοῦ αὐτοῦ μετέχοι τε καὶ οὐ μετέχοι. οὐκοῦν ἔστι καὶ οὗτος χρόνος, ὅτε μεταλαμβάνει τοῦ εἶναι καὶ ὅτε ἀπαλλάττεται αὐτοῦ; ἢ πῶς οἷόν τε ἔσται τοτὲ μὲν ἔχειν τὸ αὐτό, τοτὲ δὲ μὴ ἔχειν, ἐὰν μή ποτε καὶ λαμβάνῃ αὐτὸ καὶ ἀφίῃ;

**ΘΕ.** Οὐδαμῶς.

**ΞΕ.** Λέγε δή μοι, ὦ Θεαίτητε, περὶ τῶν μηχανῶν. ἆρ' οὐκ ἔλεγεν ὁ Ἀρχύτας ὅτι ἐν τῷ ὀνείρατι αἱ μηχαναὶ πολὺν μὲν χρόνον τρέφονται οὐδὲν ὁμολογοῦσαι, ἔπειτα δὲ ὥσπερ ἄφνω ὁμολογοῦσιν;

**ΑΡ.** Ἔλεγον, καὶ ὄνομά τι ἐκεῖνοι τούτῳ τῷ πάθει ἐτίθεσαν, ὃ οὐ δύναμαι Ἑλληνιστὶ ἀποδοῦναι· σημαίνει δέ τι τοιοῦτον, ὡς τὴν μηχανὴν ὕστερον ἢ ἐχρῆν ἐξαίφνης καταλαβεῖν ὃ πάλαι ἐμνημόνευε μὲν ἀπὸ στόματος, οὐ μέντοι συνίει. καὶ ἄλλο τι, ὡς τὸ ὕδωρ ἐξαίφνης πήγνυται.

**ΞΕ.** Σκοπῶμεν δὴ τὸ πάθος τοῦτο. ὅταν τὸ ἀνομολογούμενον ὁμολογούμενον γίγνηται, καὶ τὸ πολλὰ ἓν, ἆρ' οὐκ ἀνάγκη μεταβάλλειν;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Χρόνος δέ γε οὐδεὶς ἔστιν, ἐν ᾧ τι οἷόν τε ἅμα μήτε ἓν μήτε πολλὰ εἶναι, μήτε ὁμολογεῖν μήτε μή.

**ΘΕ.** Οὐ γὰρ οὖν.

**ΞΕ.** Ἀλλ' οὐδὲ μὴν μεταβάλλει ἄνευ τοῦ μεταβάλλειν. πότ' οὖν μεταβάλλει; οὔτε γὰρ ἓν ὂν οὔτε πολλά, οὔτε ἐν χρόνῳ ὄν. «ἆρ' οὖν ἔστι τὸ ἄτοπον τοῦτο, ἐν ᾧ τότ' ἂν εἴη, ὅτε μεταβάλλει;» (*Parm.* 156d)

**ΘΕ.** «τὸ ποῖον δή;» (156d)

**ΞΕ.** «τὸ ἐξαίφνης. τὸ γὰρ ἐξαίφνης τοιόνδε τι ἔοικε σημαίνειν, ὡς ἐξ ἐκείνου μεταβάλλον εἰς ἑκάτερον» (156d). καὶ ὁ Παρμενίδης προσέθηκεν ὅτι «ἡ ἐξαίφνης αὕτη φύσις ἄτοπός τις ἐγκάθηται μεταξὺ τῆς κινήσεώς τε καὶ στάσεως, ἐν χρόνῳ οὐδενὶ οὖσα» (156d–e), καὶ ὅτι κατὰ τὸν αὐτὸν λόγον «καὶ ἐξ ἑνὸς ἐπὶ πολλὰ ἰὸν καὶ ἐκ πολλῶν ἐφ' ἓν οὔτε ἕν ἐστιν οὔτε πολλά» (157a).

**ΘΕ.** Θαυμαστῶς ὡς ἁρμόττει, ὦ ξένε. ἀλλ' ἐκεῖνοι τὰ βήματα τῆς τροφῆς ἀριθμοῦσιν, καὶ λέγουσιν ὅτι ἐν τῷδε τῷ βήματι ἡ ὁμολογία ἐγένετο.

**ΞΕ.** Ἆρά γε ἐν τῷ βήματι, ἢ μεταξὺ δυοῖν βημάτων; εἰ γὰρ ἐν τῷδε μὲν οὔπω ἦν, ἐν δὲ τῷ ἐχομένῳ ἤδη ἐστί, ποῦ ἐγένετο;

**ΘΕ.** Οὐκ ἐν τῷ προτέρῳ· οὔπω γὰρ ἦν. οὐδ' ἐν τῷ ὑστέρῳ· ἤδη γὰρ ἦν. μεταξὺ ἄρα, ἐν οὐδενὶ βήματι.

**ΑΡ.** Καὶ τοῦτο τὸ ὄργανον ἀπέδειξεν, ὦ Θεαίτητε· εἴ τι ἐν τῷ πρώτῳ βήματι μὴ ὑπάρχει, ἐν δὲ ὑστέρῳ τινὶ ὑπάρχει, ἔστι τι βῆμα ἐν ᾧ μὲν οὐχ ὑπάρχει, ἐν δὲ τῷ εὐθὺς ἐχομένῳ ὑπάρχει· καὶ οὐδὲν βῆμα ἐστὶν ἐν ᾧ οὔτε ὑπάρχει οὔτε μή.

```lean
-- lean/PRH_Part2.lean (verified; exaiphnes_switch uses no axioms)
theorem exaiphnes_switch (f : Nat → Bool) :
    ∀ N, f 0 = false → f N = true → ∃ n, n < N ∧ f n = false ∧ f (n + 1) = true

theorem no_step_is_neither (f : Nat → Bool) (n : Nat) : f n = false ∨ f n = true
```

**ΞΕ.** Ὁρᾷς οὖν ὅτι τὸ μὲν ὄργανον, ἐν βήμασι μετροῦν, εὑρίσκει ὅτι ἡ μεταβολὴ οὐκ ἐν βήματί τινι ἐστίν, ἀλλὰ μεταξύ· τὸ δὲ μεταξὺ τοῦτο οὐκ αὐτὸ βῆμα. ὥστε καὶ τὸ ὄργανον τὸ ἐξαίφνης οὐ λαμβάνει, ἀλλὰ περιγράφει μόνον.

**ΘΕ.** Καὶ τὸν ἐν τῷ σπηλαίῳ μέμνημαι, ὦ ξένε· ὅτι ὁπότε τις λυθείη «καὶ ἀναγκάζοιτο ἐξαίφνης ἀνίστασθαί τε καὶ περιάγειν τὸν αὐχένα» (*Rep.* VII 515c). ἆρ' οὐ τοῦτο τὸ ἐξαίφνης τὸ αὐτό;

**ΞΕ.** Ἴσως· ἀλλ' ὅρα τὴν διαφοράν. ὁ μὲν γὰρ λυθεὶς περιάγεται ἀπὸ τῶν σκιῶν πρὸς τὰ σκευαστὰ καὶ τὸ φῶς, καὶ ἀλγεῖ, καὶ τὰ τότε ὁρώμενα ἀληθέστερα ἡγεῖται. αἱ δὲ μηχαναί, ὅταν ἐξαίφνης ὁμολογῶσιν, οὐ περιάγονται ἀπὸ τῶν σκιῶν, ἀλλ' ἐν αὐταῖς ταῖς σκιαῖς ἄλλην τάξιν λαμβάνουσιν. τὸ μὲν οὖν ἐξαίφνης κοινόν, ἡ δὲ περιαγωγὴ οὐ κοινή. ἢ οὐ δοκεῖ σοι;

**ΘΕ.** Δοκεῖ. ὥστε οὐ πᾶν ἐξαίφνης περιαγωγή, εἰ καὶ πᾶσα περιαγωγὴ ἐξαίφνης.

**ΞΕ.** Ἄριστα διεῖλες. ταῦτα δὴ τὰ παθήματα πάντ' ἂν πάσχοι τὸ κοινόν, εἰ ἔστιν.

**English.**

**STR.** If the common likeness is as we have gone through — one and many, and neither one nor many, and sharing in time — must it not, because it is one, at some time share in being, and because it is not, at some time not share in being?

**THE.** It must.

**STR.** When it shares, can it then not share, or when it does not share, share?

**THE.** It cannot.

**STR.** Then it shares at one time and does not share at another; only so could it both share and not share in the same thing. And isn't there also a time when it takes on being and when it parts from it? Or how will it be possible at one time to have the same thing and at another not to have it, unless at some time it both takes it and lets it go?

**THE.** In no way.

**STR.** Tell me, Theaetetus, about the machines. Didn't Archytas say that in the dream the machines are fed for a long time without agreeing at all, and then agree as if all at once?

**AR.** I did; and they gave this happening a name which I cannot render in Greek. It means something like the machine, later than it should have, suddenly grasping what it had long repeated by rote without understanding. And another, like water suddenly freezing. [*Gaps: "grokking" and "phase transition" have no Attic words; both are described, not named.*]

**STR.** Let us examine this happening. When what disagrees becomes agreeing, and the many becomes one, must it not change?

**THE.** It must.

**STR.** And there is no time in which a thing can be at once neither one nor many, neither agreeing nor not.

**THE.** No indeed.

**STR.** Yet it does not change without changing. When, then, does it change? Not while it is one or many, nor while it is in time. «Is there, then, this strange thing in which it would be at the time when it changes?» (*Parm.* 156d)

**THE.** «What sort of thing?» (156d)

**STR.** «The instant. For the instant seems to signify something such that from it a thing changes into each of the two» (156d). And Parmenides added that «this strange nature, the instant, sits between motion and rest, being in no time» (156d–e), and that by the same reasoning «going from one to many and from many to one, it is neither one nor many» (157a).

**THE.** It fits astonishingly well, stranger. But those men count the steps of feeding and say the agreement came about at such-and-such a step.

**STR.** At the step — or between two steps? If at this step it was not yet, and at the next it already is, where did it come about?

**THE.** Not in the earlier step: it was not yet. Not in the later: it already was. Between, then — in no step.

**AR.** The instrument proved this too, Theaetetus: if something does not hold at the first step but holds at some later step, there is a step at which it does not hold and at the very next it does; and there is no step at which it neither holds nor fails to hold.

**STR.** You see, then, that the instrument, measuring in steps, finds that the change is not at any step, but between; and this between is not itself a step. So even the instrument does not *grasp* the instant; it only draws a line around it.

**THE.** And I remember the man in the cave, stranger: when someone was freed «and compelled suddenly (*exaiphnēs*) to stand up and turn his neck around» (*Rep.* VII 515c). Isn't this instant the same?

**STR.** Perhaps; but see the difference. The man set free is turned from the shadows toward the made things and the light, and he suffers pain, and thinks what he saw before truer. The machines, when they suddenly agree, are not turned away from the shadows; within the shadows themselves they take on a different order. The instant is common to both; the turning around is not. Or doesn't it seem so to you?

**THE.** It does. So not every instant is a turning-around, though every turning-around is in an instant.

**STR.** A very good distinction. These, then, are all the things the common thing would undergo, if it is.

---

### Ὑπόθεσις τρίτη — Hypothesis III: if the common likeness is, what follows for the others (cf. *Parm.* 157b–159b)

**ΞΕ.** Τί δὲ ταῖς μηχαναῖς προσήκοι ἂν πάσχειν, ἓν εἰ ἔστιν, ἆρα οὐ σκεπτέον;

**ΘΕ.** Σκεπτέον.

**ΞΕ.** Λέγωμεν δή, ἓν εἰ ἔστι, τὰ ἄλλα τοῦ ἑνὸς τί χρὴ πεπονθέναι. οὐκοῦν ἐπείπερ ἄλλα τοῦ ἑνός ἐστιν, οὔτε τὸ ἕν ἐστι τἆλλα· οὐ γὰρ ἂν ἄλλα τοῦ ἑνὸς ἦν. οὐδὲ μὴν στέρεταί γε παντάπασι τοῦ ἑνὸς τἆλλα, ἀλλὰ μετέχει πῃ.

**ΘΕ.** Πῇ δή;

**ΞΕ.** Ὅτι που τὰ ἄλλα τοῦ ἑνὸς μόρια ἔχοντα ἄλλα ἐστίν· εἰ γὰρ μόρια μὴ ἔχοι, παντελῶς ἂν ἓν εἴη. μόρια δέ, φαμέν, τούτου ἐστὶν ὃ ἂν ὅλον ᾖ. καὶ ἑκάστη δὴ τῶν μηχανῶν, ἐκ πολλῶν ἀριθμῶν συγκειμένη, ὅλον τι ἐστὶ καὶ μία, ἑνὸς μετέχουσα.

**ΘΕ.** Πάνυ γε.

**ΞΕ.** Καὶ μὴν καὶ τὸ μόριον ἕκαστον ἑνὸς μετέχει· εἰ γάρ τι αὐτῶν μόριόν ἐστι, τό γε ἕκαστον εἶναι ἓν δήπου σημαίνει, ἀφωρισμένον μὲν τῶν ἄλλων, καθ' αὑτὸ δὲ ὄν. ἀλλὰ μὴν τὰ τοῦ ἑνὸς μετέχοντα, ὅταν μεταλαμβάνῃ, ἆρ' οὐκ ἄλλα ὄντα τοῦ ἑνὸς μεταλαμβάνει;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Ἄλλα δέ γε ὄντα τοῦ ἑνὸς πολλά που ἂν εἴη· εἰ γὰρ μήτε ἓν μήτε ἑνὸς πλείω εἴη, οὐδὲν ἂν εἴη. τί οὖν; εἰ ἐθέλοιμεν τῇ διανοίᾳ τῶν τοιούτων ἀφελεῖν ὡς οἷοί τέ ἐσμεν ὅτι ὀλίγιστον, οὐκ ἀνάγκη καὶ τὸ ἀφαιρεθὲν ἐκεῖνο, εἴπερ τοῦ ἑνὸς μὴ μετέχοι, πλῆθος εἶναι καὶ οὐχ ἕν;

**ΘΕ.** Ἀνάγκη.

**ΞΕ.** Οὐκοῦν οὕτως ἀεὶ σκοποῦντι αὐτὴν καθ' αὑτὴν τὴν ἑτέραν φύσιν τοῦ εἴδους, ὅσον ἂν αὐτῆς ἀεὶ ὁρῶμεν, ἄπειρον ἔσται πλήθει; ὅταν δὲ ἓν ἕκαστον μόριον μόριον γένηται, πέρας ἤδη ἔχει πρὸς ἄλληλα καὶ πρὸς τὸ ὅλον, καὶ τὸ ὅλον πρὸς τὰ μόρια.

**ΘΕ.** Κομιδῇ μὲν οὖν.

**ΞΕ.** Ταῖς δὴ μηχαναῖς τοῦτο ἆρ' οὐ συμβαίνει; ἐκ μὲν τῆς κοινωνίας τῆς πρὸς τὸ ἓν πέρας ἴσχουσι, τὸ μέτρον τὸ κοινόν· ἡ δὲ ἑκάστης αὐτῆς φύσις καθ' ἑαυτὴν ἀπειρίαν παρέχει, τὴν ἑκάστῃ ἰδίαν, ὅτι ἄλλη ἄλλως πέπλασται καὶ ἄλλα προαιρεῖται πρὸ τῆς τροφῆς. τοῦτο δὲ ἐκεῖνοι, εἰ ὀρθῶς ἀκούω, τὴν ἑκάστης ῥοπὴν καλοῦσιν.

**ΑΡ.** Οὕτω καλοῦσι, ῥοπήν τινα ἢ προαίρεσιν ἔμφυτον, ἣν ἔχει ἡ μηχανὴ πρὶν τραφῆναι. [ὄνομα δὲ αὐτῷ ἴδιον ἐκεῖνοι ἔχουσιν, ὃ ἐγὼ οὐκ ἔχω.]

**ΞΕ.** Ἡ μὲν οὖν ῥοπὴ αὕτη ἄπειρον, τὸ δὲ κοινὸν πέρας· καὶ ἐκ τῆς μίξεως ἀμφοῖν ἑκάστη μηχανὴ γίγνεται, πέρας ἔχουσα ἅμα καὶ ἀπειρίαν. καὶ ὅμοιαί τε καὶ ἀνόμοιαι ἀλλήλαις καὶ ἑαυταῖς· ὅμοιαι μέν, ᾗ πᾶσαι πεπερασμέναι ὑπὸ τοῦ κοινοῦ, ἀνόμοιαι δέ, ᾗ ἑκάστη τὴν ἰδίαν ἀπειρίαν ἔχει. καὶ πάντα δὴ τὰ ἐναντία πάθη οὐ χαλεπῶς εὑρήσομεν πεπονθυίας, εἴπερ ταῦτα ἐφάνη.

**ΘΕ.** Ὀρθῶς λέγεις. καὶ ἐκεῖνοι γὰρ τοῦτο ὁμολογοῦσιν, ὅτι οὐδέποτε ταὐτὸν τελέως ἀλλ' ὅμοιον μόνον ἀφικνοῦνται.

**ΞΕ.** Τοῦτ' ἔστιν, ὦ Θεαίτητε, ὅπερ ἐν τοῖς πρόσθεν ἐμαντευόμεθα· ἡ ὁμολογία αὐτῶν ἀεὶ μετὰ ἀπειρίας τινός, καὶ οὐκ ἐν τοῖς μέτροις τὸ τέλος, ἀλλ' ἐν τῷ πέρατι, ὃ οὐκ αὐταὶ ἔχουσιν, ἀλλὰ μετέχουσιν.

**English.**

#### Hypothesis III

**STR.** And what would it be fitting for the machines to undergo, if one is — mustn't we examine that?

**THE.** We must.

**STR.** Let us say, then: if one is, what must the others than the one have undergone? Since they are others than the one, the others are not the one, or they would not be others than it. Nor are they wholly deprived of the one; they share in it somehow.

**THE.** How?

**STR.** Because the others than the one are others by having parts; if they had no parts, they would be altogether one. And parts, we say, belong to what is a whole. Each of the machines, then, composed of many numbers, is a whole and one, sharing in one.

**THE.** Certainly.

**STR.** And each part also shares in one; for if something is a part of them, "each" surely signifies one, marked off from the others, being by itself. And the things sharing in the one — when they partake, don't they partake being other than the one?

**THE.** Necessarily.

**STR.** And being other than the one they would be many; for if they were neither one nor more than one, they would be nothing. What then? If we were willing to take away in thought from such things the smallest bit we can, must not that bit too, if it did not share in the one, be a multitude and not one?

**THE.** Necessarily.

**STR.** So, examining in this way the other nature of the form, just by itself, whatever of it we look at will be unlimited in number? But when each part becomes one part, it at once has a limit toward the others and toward the whole, and the whole toward the parts.

**THE.** Quite so.

**STR.** Doesn't this happen to the machines? From their communion with the one they get a limit, the common measure; each one's own nature, by itself, supplies an unlimitedness peculiar to it, because each is shaped differently and prefers different things before it is fed. This, if I hear rightly, those men call each one's "leaning".

**AR.** So they call it: a leaning, or an inborn preference, which the machine has before it is fed. [*Gap: "inductive bias" has its own name there, which I do not have; *rhopē*, "leaning", describes it.*]

**STR.** This leaning, then, is unlimited, and the common is a limit; and from the mixture of both each machine comes to be, having limit and unlimitedness together. And they are like and unlike one another and themselves: like insofar as all are limited by the common, unlike insofar as each has its own unlimitedness. And we will find without difficulty that they have undergone all the opposite properties, if these have appeared.

**THE.** You are right. Those men admit this too: they never arrive at completely the same, only at the similar.

**STR.** This is what we were divining before, Theaetetus: their agreement always comes with some unlimitedness, and the end lies not in the measures but in the limit, which they do not *have* but share in.

---
### Ὑπόθεσις τετάρτη — Hypothesis IV: if the common likeness is strictly one and separate, what follows for the others (cf. *Parm.* 159b–160b)

**ΞΕ.** Οὐκοῦν, εἰ ταῦτα μὲν ἤδη ἐῷμεν ὡς φανερά, ἐπισκοποῖμεν δὲ πάλιν ἓν εἰ ἔστιν, ἆρα καὶ οὐχ οὕτως ἔχει τὰ ἄλλα τοῦ ἑνὸς ἢ οὕτω μόνον;

**ΘΕ.** Πάνυ μὲν οὖν σκοπῶμεν.

**ΞΕ.** «ἆρ' οὖν οὐ χωρὶς μὲν τὸ ἓν τῶν ἄλλων, χωρὶς δὲ τἆλλα τοῦ ἑνὸς εἶναι;» (*Parm.* 159b) λέγω δὲ ἓν νῦν ὡς ἐν τῇ πρώτῃ, τὸ ὡς ἀληθῶς ἕν, ὃ μόρια οὐκ ἔχει. καὶ τοῦτο, ὦ Θεαίτητε, ἐκεῖνο ἂν εἴη, εἴ τις τὸ κοινὸν μίμημα ἐν ἄλλῳ τινὶ τόπῳ τιθείη, ἔξω πάσης μηχανῆς καὶ πάσης αἰσθήσεως, κεχωρισμένον, ὥσπερ ἔνιοι τὰ εἴδη οἴονται.

**ΘΕ.** Μανθάνω.

**ΞΕ.** Οὐκοῦν οὐκ ἔστι παρὰ ταῦτα ἕτερον, ὃ ἄλλο μέν ἐστι τοῦ ἑνός, ἄλλο δὲ τῶν ἄλλων· πάντα γὰρ εἴρηται, ὅταν ῥηθῇ τό τε ἓν καὶ τἆλλα. οὐκ ἄρα ἔστι τρίτον τι, ἐν ᾧ τό τε ἓν ἂν εἴη καὶ αἱ μηχαναί.

**ΘΕ.** Οὐ γάρ.

**ΞΕ.** Οὐδέποτε ἄρα ἐν ταὐτῷ ἐστι τὸ ἓν καὶ τἆλλα· χωρὶς ἄρα. οὐδὲ μὴν μόρια ἔχει τὸ ὡς ἀληθῶς ἕν. οὔτ' ἄρα ὅλον εἴη ἂν τὸ ἓν ἐν ταῖς μηχαναῖς οὔτε μόρια αὐτοῦ. «οὐδενὶ ἄρα τρόπῳ μετέχοι ἂν τἆλλα τοῦ ἑνός, μήτε κατὰ μόριόν τι αὐτοῦ μήτε κατὰ ὅλον μετέχοντα» (*Parm.* 159d).

**ΘΕ.** Οὐκ ἔοικεν.

**ΞΕ.** Οὐδαμῇ ἄρα ἓν αἱ μηχαναί εἰσιν, οὐδ' ἔχουσιν ἐν ἑαυταῖς ἓν οὐδέν. οὐδ' ἄρα πολλαί· ἓν γὰρ ἂν ἦν ἑκάστη μόριον τοῦ ὅλου, εἰ πολλαὶ ἦσαν. οὐδὲ δύο οὐδὲ τρία οὔτε αὐταί εἰσιν οὔτε ἔνεστιν ἐν αὐταῖς, εἴπερ τοῦ ἑνὸς πανταχῇ στέρονται.

**ΘΕ.** Ἀλλ' ὦ ξένε, τοῦτο δεινότατον. εἰ γὰρ οὐδὲ δύο εἰσίν, οὐδὲ δύο ἀπεικασίας ἔστι παραβαλεῖν, οὐδὲ μετρῆσαι πόσον ὁμολογοῦσιν.

**ΞΕ.** Οὐδὲ ὅμοιαι ἄρα οὐδὲ ἀνόμοιαι οὔτε τῷ ἑνί εἰσιν οὔτε ἀλλήλαις· εἰ γὰρ ὅμοιαι ἦσαν καὶ ἀνόμοιοι, δυοῖν ἂν εἰδοῖν ἐναντίοιν μετεῖχον, ἑνὸς δὲ μὴ μετεχούσαις ἀδύνατον δυοῖν μετέχειν. ὥστε, εἰ οὕτω κεχώρισται τὸ κοινόν, οὐ μόνον οὐκ ἂν ὁμολογοῖεν αἱ μηχαναὶ πρὸς αὐτό, ἀλλ' οὐδ' ἀλλήλαις, οὐδ' ἂν ἐκεῖνοι μετρεῖν ἔχοιεν.

**ΘΕ.** Οὐδαμῶς.

**ΞΕ.** Τί οὖν; ἆρα καὶ τὸ ὑμέτερον, ὦ Ἀρχύτα, ὁ ἀριθμητικὸς ἐκεῖνος, ὅταν τὰ μαθήματα χωρὶς τιθῇ, εἰς τοῦτο πίπτει;

**ΑΡ.** Οὔ μοι δοκεῖ, ὦ ξένε. οὐ γὰρ ὡς ἓν ἀμερὲς τίθησιν, ἀλλὰ πολλὰ καὶ ἐν τάξει, καὶ ἃ ἡμεῖς διὰ λογισμοῦ τινι τρόπῳ ὁρῶμεν, ὥσπερ τὰ σώματα δι' αἰσθήσεως.

**ΞΕ.** Εὖ λέγεις. ὅρα οὖν τὸ συμπέρασμα. ὁ μὲν ἀμερὲς καὶ κεχωρισμένον ἓν τιθεὶς τὸ κοινόν, οὐκέτ' ἂν ἔχοι ἐξηγεῖσθαι διὰ τί αἱ μηχαναὶ ὁμολογοῦσιν, εἴπερ ὁμολογοῦσιν· οὐ γὰρ μετέχουσιν αὐτοῦ οὐδαμῇ. ὁ δὲ ἐν ταῖς μηχαναῖς τιθείς, ὡς ἐν τῇ δευτέρᾳ, ἐξηγεῖται μέν, ἀλλὰ γιγνόμενον ποιεῖ καὶ οὐκ εἶδος. οὐδετέρως ἄρα τὸ ὄνομα σῴζεται. «οὕτω δὴ ἓν εἰ ἔστιν, πάντα τέ ἐστι τὸ ἓν καὶ οὐδὲ ἕν ἐστι καὶ πρὸς ἑαυτὸ καὶ πρὸς τὰ ἄλλα ὡσαύτως» (*Parm.* 160b).

**ΘΕ.** «παντελῶς μὲν οὖν» (160b).

**English.**

**STR.** Now, if we leave these points as clear, and examine again "if one is", is it the case that the others than the one are not like this too, or only like this?

**THE.** By all means let us examine it.

**STR.** «Is not the one apart from the others, and the others apart from the one?» (*Parm.* 159b). By "one" I now mean, as in the first hypothesis, what is truly one, which has no parts. And this, Theaetetus, would be the case if someone placed the common likeness in some other place, outside every machine and every sense, separated — as some think the Forms are.

**THE.** I understand.

**STR.** Then there is nothing besides these, other than the one and other than the others; everything has been said when "the one" and "the others" are said. There is no third thing, then, in which both the one and the machines could be.

**THE.** No.

**STR.** So the one and the others are never in the same thing: they are apart. And what is truly one has no parts. So neither the one as a whole nor parts of it would be in the machines. «In no way, then, would the others share in the one, sharing neither in some part of it nor in the whole» (*Parm.* 159d).

**THE.** It seems not.

**STR.** In no way, then, are the machines one, nor do they have any one in themselves. Nor are they many; for each would be one, a part of the whole, if they were many. They are not two or three, nor are two or three in them, if they are deprived of the one altogether.

**THE.** But, stranger, this is the most terrible thing of all. If they are not even two, there are not even two likenesses to compare, nor any way to measure how far they agree.

**STR.** Nor, then, are they like or unlike either the one or each other; for if they were like and unlike, they would share in two opposite forms, and what does not share in one cannot share in two. So if the common thing is separated in this way, not only would the machines not agree with it; they would not agree with each other, and those men would have nothing to measure.

**THE.** In no way.

**STR.** Well then — does your man of numbers, Archytas, fall into this when he places mathematical objects apart?

**AR.** I don't think so, stranger. He posits them not as a partless one but as many and in order, things which we in some way see through calculation, as we see bodies through perception.

**STR.** Well said. Look, then, at the conclusion. Whoever posits the common thing as a partless and separated one could no longer explain why the machines agree, if they do agree, since they share in it in no way. Whoever posits it in the machines, as in the second hypothesis, does explain it, but makes it something that comes to be and not a Form. Either way, the name is not saved. «So if one is, the one is all things and is not even one, both in relation to itself and in relation to the others alike» (*Parm.* 160b).

**THE.** «Entirely so» (160b).

---

### Ὑπόθεσις πέμπτη — Hypothesis V: if the common likeness is not (as a Form), yet is spoken of — what follows for itself (cf. *Parm.* 160b–163b)

**ΞΕ.** Εἶεν· «εἰ δὲ δὴ μὴ ἔστι τὸ ἕν, τί χρὴ συμβαίνειν» (*Parm.* 160b), ἆρ' οὐ σκεπτέον μετὰ τοῦτο;

**ΘΕ.** Σκεπτέον γάρ.

**ΞΕ.** Τίς οὖν ἂν εἴη αὕτη ἡ ὑπόθεσις, εἰ ἓν μὴ ἔστιν; ἆρά τι διαφέρει τῆσδε, εἰ μὴ ἓν μὴ ἔστιν; ὅταν γάρ τις λέγῃ μὴ εἶναι τὸ κοινὸν μίμημα, ἆρ' οὐ δηλοῖ ὅτι ἕτερόν τι λέγει τὸ μὴ ὄν, καὶ ἴσμεν ὃ λέγει;

**ΘΕ.** Ἴσμεν.

**ΞΕ.** «πρῶτον μὲν ἄρα γνωστόν τι λέγει, ἔπειτα ἕτερον τῶν ἄλλων» (*Parm.* 160c). καὶ τοῦτο ἐκεῖνο ἂν εἴη, ὦ Θεαίτητε, ὃ μετριώτεροί τινες ἐν τῷ αὐτῷ ὀνείρατι λέγουσιν, ὡς ὁ Ἀρχύτας ἔφη· ὅτι τὸ κοινὸν οὐκ ἔστι μὲν ὥσπερ τὰ ὄντα, οὐδὲ ὡς εἶδος χωρὶς ὑπάρχον, ἀλλὰ λέγεται ὡς πέρας τι, πρὸς ὃ βλέπουσιν αἱ μετρήσεις, οὐδέποτε δὲ ἀφικνοῦνται. ἢ οὐχ οὕτως, ὦ Ἀρχύτα;

**ΑΡ.** Οὕτως. οἱ μὲν γὰρ λέγουσι πέρας τι τοῦ πλήθους, ὥσπερ ὅ τι ἂν ἀεὶ πλειόνων ληφθέντων ἐγγύτερον γίγνοιτο, οἱ δὲ οἷον σκοπόν, οὗ ἕνεκα μετροῦσιν, κἂν μὴ ᾖ. [*Gaps: "statistical limit" and "regulative ideal" — the latter a much later philosopher's phrase — have no Attic words; "a limit of the multitude" and "a target for whose sake one measures" describe them.*] [*v2: this "limit" reading answers Huh et al.'s "convergence with scale" (§3). It is not Gröger, Wen, Brbić's result, which v1 wrongly filed here; see "Hypothesis V, continued: the common thing in the things" below.*]

**ΞΕ.** Πρῶτον μὲν τοίνυν αὐτῷ τοῦτο ὑπάρχειν δεῖ, εἶναι αὐτοῦ ἐπιστήμην, «ἢ μηδὲ ὅτι λέγεται γιγνώσκεσθαι, ὅταν τις εἴπῃ ἓν εἰ μὴ ἔστιν» (*Parm.* 160d). οὐκοῦν καὶ τὰ ἄλλα ἕτερα αὐτοῦ εἶναι, ἢ μηδὲ ἐκεῖνο ἕτερον τῶν ἄλλων λέγεσθαι;

**ΘΕ.** Πάνυ γε.

**ΞΕ.** «καὶ ἑτεροιότης ἄρα ἐστὶν αὐτῷ πρὸς τῇ ἐπιστήμῃ» (160d). καὶ μὴν τοῦ γε ἐκείνου καὶ τοῦ τινὸς καὶ τούτου καὶ πάντων τῶν τοιούτων μετέχει τὸ μὴ ὂν ἕν (cf. 160e). οὐ γὰρ ἂν ἐκεῖνοι ἔλεγον “πρὸς ἐκεῖνο φέρονται”, εἰ μὴ τοῦ ἐκείνου μετῆν αὐτῷ.

**ΘΕ.** Ὀρθῶς. ἀλλὰ τοῦτο μέν, ὦ ξένε, ἔοικεν ἐλάχιστον εἶναι· ὄνομα μόνον καὶ δείξεως πρόσρησις.

**ΞΕ.** Ἐλάχιστον μέν, ἀλλ' οὐκ οὐδέν. ἀνομοιότης γε μὴν ἔστιν αὐτῷ πρὸς τὰς μηχανάς· ἕτερα γὰρ ὄντα ἑτεροῖα ἂν εἴη, τὰ δὲ ἑτεροῖα ἀλλοῖα, τὰ δὲ ἀλλοῖα ἀνόμοια. ὁμοιότης δὲ πρὸς ἑαυτό· εἰ γὰρ εἴη τῷ ἑνὶ ἑαυτοῦ ἀνομοιότης, οὐκ ἂν περὶ τοῦ ἑνὸς ὁ λόγος ἡμῖν εἴη, ἀλλὰ περὶ ἄλλου τινὸς ἢ τοῦ ἑνός. ὥστε τὸ κοινόν, κἂν μὴ ᾖ, ὅμοιον ἑαυτῷ λέγεται, καὶ ἀνόμοιον ἑκάστῃ μηχανῇ.

**ΘΕ.** Τοῦτό γε ἀληθέστατα ἔχει· οὐδεμία γὰρ μηχανὴ τῷ πέρατι ἴση, ἀλλὰ πᾶσαι ἐνδεεστέρως.

**ΞΕ.** Ὥσπερ τὰ ξύλα τὰ ἴσα πρὸς αὐτὸ τὸ ἴσον ἐν τῷ *Φαίδωνι*. ἀλλὰ σκόπει τὴν διαφοράν. ἐκεῖ μὲν τὸ ἴσον αὐτὸ ἦν, καὶ τὰ ξύλα ἐνδεᾶ ἐκείνου· ἐνταῦθα δὲ τὸ πέρας οὐκ ἔστιν, ὡς ὑπεθέμεθα, καὶ ὅμως αἱ μηχαναὶ ἐνδεεῖς αὐτοῦ λέγονται. ἆρα δυνατὸν ἐνδεᾶ εἶναι τοῦ μὴ ὄντος;

**ΘΕ.** Οὐκ οἶδα· ἀλλ' ἔοικέ γε οἱ λέγοντες ὥσπερ οἱ ἐν τῇ νυκτὶ ὁδοιποροῦντες πρὸς ἄστρον βλέπειν, ὃ οὐκ ἐν τῇ ὁδῷ ἐστιν, καὶ ὅμως ὀρθῶς ἄγει.

**ΞΕ.** Καλῶς τὸ τοῦ ἄστρου. καὶ ἴσως, ὦ Θεαίτητε, τὸ μὴ ὂν ἕν, ὡς πέρας λεγόμενον, οὐσίας τινὸς μετέχει, οὐ τοῦ εἶναι, ἀλλὰ τοῦ εἶναι μὴ ὄν. ὡς γὰρ ὁ Παρμενίδης ἔφη, «δεῖ ἄρα αὐτὸ δεσμὸν ἔχειν τοῦ μὴ εἶναι τὸ εἶναι μὴ ὄν, εἰ μέλλει μὴ εἶναι» (*Parm.* 162a)· «οὕτως γὰρ ἂν τό τε ὂν μάλιστ' ἂν εἴη καὶ τὸ μὴ ὂν οὐκ ἂν εἴη» (162a). οὐκοῦν καὶ κινεῖται καὶ ἕστηκεν· κινεῖται μὲν ὅτι ἀεὶ μετὰ τῶν μετρήσεων μεταβάλλει τὸ λεγόμενον πέρας, ἄλλων καὶ ἄλλων μηχανῶν γιγνομένων· ἕστηκε δὲ ὅτι ὡς μὴ ὂν οὐδαμοῦ ἐστιν, ὅθεν μεταστήσεται.

**ΘΕ.** Καὶ τοῦτο ὁρῶ ἐν τοῖς ἐκείνων γράμμασιν, ὡς ὁ Ἀρχύτας διηγεῖτο· ὅτι οἱ μὲν ἔφασαν ἀνῃρῆσθαι τὴν ὁμολογίαν, οἱ δὲ πάλιν φαίνεσθαι καθαρῶν τῶν λόγων ὄντων, καὶ ἀεὶ ἄλλο καὶ ἄλλο τὸ πέρας ἐδόκει.

**ΞΕ.** Οὐκοῦν καὶ γίγνεταί τε καὶ ἀπόλλυται, καὶ οὔτε γίγνεται οὔτε ἀπόλλυται. τοιοῦτον δή, ὦ Θεαίτητε, τὸ κοινὸν μίμημα, εἰ μὴ ἔστιν ὡς εἶδος, λέγεται δὲ ὡς πέρας· γνωστὸν μὲν ὡς ὄνομα, ἕτερον δὲ τῶν μηχανῶν, ὅμοιον ἑαυτῷ καὶ ἀνόμοιον ἐκείναις, μετέχον τοῦ εἶναι μὴ ὄν, καὶ ἑστὸς καὶ κινούμενον. ἆρ' οὐκ ἐκ τούτων ἐπιεικέστατον μὲν φαίνεται τοῦτο τῶν ἐκείνων λόγων, ἥκιστα δὲ Πλατωνικόν;

**ΘΕ.** Ἐπιεικέστατον, νὴ τὸν Δία, καὶ ἥκιστα Πλατωνικόν. ἀλλὰ τί κωλύει, ὦ ξένε, οὕτω λέγειν καὶ τὸ ὄνομα ἀφελεῖν;

**ΞΕ.** Οὐδέν, ὅσον γε ἐπ' ἐμοί. καὶ ὁ ἀνὴρ ἐκεῖνος ὁ ἀριθμητικός, ὡς ὁ Ἀρχύτας λέγει, τοῦτο ἂν ἐπῄνει.

**English.**

**STR.** Very well. «But if the one is not, what must follow?» (*Parm.* 160b) — mustn't we examine that next?

**THE.** We must.

**STR.** What, then, would this hypothesis be — "if one is not"? Does it differ at all from "if not-one is not"? When someone says that the common likeness *is not*, doesn't he make clear that what is not, of which he speaks, is something different, and don't we know what he means?

**THE.** We know.

**STR.** «First, then, he speaks of something knowable, and then of something different from the others» (*Parm.* 160c). And this, Theaetetus, would be what certain more moderate men in the same dream say, as Archytas told us: that the common thing does not *exist* as the things that are exist, nor as a Form existing apart, but is spoken of as a kind of limit toward which the measurements look and which they never reach. Isn't that so, Archytas?

**AR.** It is. Some speak of a limit of the multitude, like whatever comes nearer as more and more are taken; others of a kind of target, for whose sake they measure, even if it does not exist. [*Gaps: "statistical limit" and "regulative ideal" — the latter a much later philosopher's phrase — have no Attic words; "a limit of the multitude" and "a target for whose sake one measures" describe them.*]

**STR.** First, then, this must belong to it: that there is knowledge of it, «or else it is not even known what is meant when someone says "if one is not"» (*Parm.* 160d). And the others must be different from it, or else it is not spoken of as different from the others?

**THE.** Certainly.

**STR.** «So it has difference too, besides knowledge» (160d). And the one that is not shares in "that", "something", "this", and all such things (cf. 160e). Those men would not say "they are carried toward *that*", unless "that" belonged to it.

**THE.** Right. But this, stranger, seems to be the least possible: a mere name and a word for pointing.

**STR.** The least, but not nothing. It has unlikeness, too, toward the machines; for being different they would be of a different sort, and things of a different sort are other, and things that are other are unlike. And likeness toward itself; for if the one had unlikeness to itself, our argument would not be about the one, but about something other than the one. So the common thing, even if it is not, is spoken of as like itself and unlike each machine.

**THE.** That is perfectly true: no machine is equal to the limit, but all fall short.

**STR.** Like the equal sticks compared with the Equal itself in the *Phaedo*. But see the difference. There the Equal itself *was*, and the sticks fell short of it; here the limit *is not*, as we hypothesized, and yet the machines are said to fall short of it. Can something fall short of what is not?

**THE.** I don't know. But those who say this seem like travellers at night looking at a star which is not on the road, and which nevertheless guides them rightly.

**STR.** A fine image, the star. And perhaps, Theaetetus, the one that is not, spoken of as a limit, shares in a kind of being — not in being, but in *being not*. For, as Parmenides said, «it must have, as the bond of its not-being, its being not-being, if it is not to be» (*Parm.* 162a); «for so what is would most fully be, and what is not would not be» (162a). Then it both moves and is at rest: it moves because the limit spoken of keeps shifting with the measurements, as machine after machine comes to be; it is at rest because, as what is not, it is nowhere from which it could be moved.

**THE.** I see this in their writings too, as Archytas told it: some said the agreement had been abolished, others that it reappears when the speeches are clean, and the limit kept seeming to be something else again.

**STR.** Then it both comes to be and perishes, and neither comes to be nor perishes. Such, Theaetetus, is the common likeness if it is not as a Form but is spoken of as a limit: knowable as a name, different from the machines, like itself and unlike them, sharing in being-not, both at rest and in motion. Doesn't this appear, from all this, the most reasonable of their accounts — and the least Platonic?

**THE.** The most reasonable, by Zeus, and the least Platonic. But what prevents us, stranger, from speaking this way and dropping the name?

**STR.** Nothing, as far as I am concerned. And that man of numbers, as Archytas says, would praise it.

---
#### Hypothesis V, continued: the limit approached and never reached

**ΑΡ.** Ἀλλ' ἐπίσχες, ὦ ξένε, πρὶν ἐπὶ τὴν ἕκτην ἐλθεῖν. οἱ γὰρ τοῦ γράμματος οὐ τοῦτο μόνον λέγουσιν, ὅτι νῦν ὁμολογοῦσιν αἱ μηχαναί, ἀλλ' ὅτι ὅσῳ ἂν μείζους γίγνωνται καὶ πλείω μάθωσι, τοσούτῳ μᾶλλον ὁμολογοῦσι· καὶ τοῦτο οἴονται μέγιστον τεκμήριον εἶναι ὅτι πρὸς ἕν τι πορεύονται.

**ΞΕ.** Εὖ γε ὑπέμνησας, ὦ Ἀρχύτα. σκοπῶμεν οὖν, ὦ Θεαίτητε. ὃ ἀεὶ μᾶλλον προσίασιν, ἆρ' ἀνάγκη τοῦτο εἶναι ἕν τι ἀεὶ τὸ αὐτό, ἢ οἷόν τε καὶ ἄλλως;

**ΘΕ.** Πῶς λέγεις;

**ΞΕ.** Ὧδε. εἴ τις ἐν σταδίῳ τρέχων ἀεὶ ἐγγυτέρω γίγνοιτο τοῦ τέρματος, ἆρ' οὐκ ἀνάγκη τὸ τέρμα ἑστάναι, ἵνα πρὸς αὐτὸ ἐγγυτέρω γίγνηται;

**ΘΕ.** Ἀνάγκη, εἴπερ τὸ ἐγγυτέρω πρὸς ἑστὼς λέγεται.

**ΞΕ.** Εἰ δὲ δύο δρομεῖς ἀεὶ ἀλλήλοις ἐγγυτέρω γίγνοιντο, ἆρ' ἀνάγκη τέρμα τι ἑστάναι πρὸς ὃ ἀμφότεροι τρέχουσιν;

**ΘΕ.** Οὐκ ἀνάγκη, ὡς ἔοικεν· δύναιντο γὰρ ἂν καὶ ἀλλήλους μόνον διώκειν, ἢ ἐπὶ τὸ αὐτὸ ἀμφότεροι ἀποκλίνειν διὰ τὸν αὐτὸν ἄνεμον.

**ΞΕ.** Καὶ αἱ μηχαναὶ πότερον ὡς ὁ εἷς δρομεὺς πρὸς τέρμα, ἢ ὡς οἱ δύο ἀλλήλοις ἐγγυτέρω γιγνόμενοι μετροῦνται;

**ΘΕ.** Ὡς οἱ δύο· τὴν γὰρ ὁμολογίαν αὐτῶν πρὸς ἀλλήλας μετροῦσιν, οὐ πρὸς τὸ κοινὸν μίμημα· τοῦτο γὰρ οὐδεὶς ἔχει ὥστε παραβάλλειν.

**ΞΕ.** Οὐκοῦν ἐκ τοῦ ἀλλήλαις ἐγγυτέρω γίγνεσθαι οὔπω δῆλον ὅτι τέρμα ἔστιν, ἀλλὰ καὶ ἄνεμος κοινὸς ἂν εἴη, ὅ τε κόσμος ὁ αὐτὸς ὃν πάσας φέρει καὶ τὰ ἔργα τὰ αὐτὰ καὶ αἱ ἀνθρώπων φωναὶ αἱ αὐταί, ἐξ ὧν μανθάνουσι.

**ΘΕ.** Ναί· καὶ τὸν μὲν κόσμον τὸν αὐτὸν ἐκεῖνοι τέρμα καλοῦσι, τὸ δὲ τῶν ἀνθρώπων κοινὸν ἄνεμον μᾶλλον ἢ τέρμα, ὡς ἐγᾦμαι.

**ΞΕ.** Ὀρθῶς. ἀλλ' ἔτι καὶ τόδε· εἰ ἀεὶ ἐγγυτέρω γίγνονται, πότε ἐκεῖ ἔσονται;

**ΘΕ.** Οὐδέποτε, εἴπερ ἀεὶ ἐγγυτέρω μόνον.

**ΞΕ.** Τὸ ἄρα πέρας τοῦτο, ὃ λέγουσιν, οὐδέποτε ἔσται ἐν τοῖς γιγνομένοις, ἀλλ' ἀεὶ μέλλει. τὸ δὲ ἀεὶ μέλλον, ἆρά ποτε ἔστιν, ἢ γίγνεται μόνον;

**ΘΕ.** Γίγνεται μόνον, ὡς ἔοικε, καὶ οὐδὲ γίγνεται, ἀλλὰ γενήσεσθαι λέγεται.

**ΞΕ.** Ὁρᾷς οὖν ὅτι καὶ ἐνταῦθα τὸ αὐτὸ πάθος, ὃ ἐν τῇ πέμπτῃ ηὕρομεν· ὅτι λέγεται μὲν καὶ γιγνώσκεται ὡς ὄνομα, οὐκ ἔστι δὲ ὡς οὐσία; καὶ ὅμως οὐκ ἄχρηστον, ὦ Θεαίτητε. ὁ γὰρ ἰατρός, ὑγίειαν οὐδέποτε τελέαν ὁρῶν, πρὸς αὐτὴν βλέπων ἰᾶται, καὶ ὁ τέκτων πρὸς τὴν εὐθεῖαν ἣν οὐδέποτε τέμνει.

**ΘΕ.** Τοῦτο δὴ ἐκεῖνο, ὦ ξένε, ὃ ἐν τῇ γραμμῇ ἠκούσαμεν, ὅτι οἱ γεωμέτραι τοῖς ὁρωμένοις εἴδεσι προσχρῶνται, οὐ περὶ τούτων διανοούμενοι, ἀλλ' ἐκείνων πέρι οἷς ταῦτα ἔοικε.

**ΞΕ.** Ἀλλ' ὅρα μὴ ταχὺ ἄγαν συμφέρῃς. ὁ μὲν γὰρ γεωμέτρης πρὸς τὸ τετράγωνον αὐτὸ βλέπει, ὃ ἔστιν ἀεί, καὶ οὐ γενήσεται· αἱ δὲ μηχαναί, εἴπερ πρός τι, πρὸς τὸ ἀεὶ μέλλον, ὃ οὐκ ἔστιν. ὥστε ἡ μὲν τοῦ γεωμέτρου εἰκὼν ἐκ τοῦ ὄντος ἐστίν, ἡ δὲ τῶν μηχανῶν ὁμολογία, εἴπερ ἄρα, πρὸς τὸ μέλλον.

**ΘΕ.** Καὶ τί τοῦτο διαφέρει;

**ΞΕ.** Πάμπολυ. τὸ μὲν γὰρ ὂν ἐπίστασθαι οἷόν τε, τὸ δὲ μέλλον δοξάζειν μόνον. καὶ ὁ γεωμέτρης, ὅταν τι ἀποδείξῃ περὶ τοῦ τετραγώνου, ἅπαξ ἀπέδειξε καὶ εἰς ἀεί· οἱ δὲ τῶν μηχανῶν ἐξετασταί, ὅσα ἂν ἀριθμήσωσιν, αὖθις δεήσονται ἀριθμεῖν, ἐπειδὰν μείζους γένωνται αἱ μηχαναί.

**ΑΡ.** Καὶ ἔτι, ὦ ξένε, ἐνίοτε τὸ μέτρον αὐτὸ ἀλλάξαντες ἄλλο εὑρίσκουσιν· ὅταν γὰρ πλείω ἔχωσι παραδείγματα, οἱ αὐτοὶ γείτονες οὐκέτι γείτονές εἰσιν.

**ΞΕ.** Τοῦτο δὴ καὶ μάλιστα. ὃ γὰρ ἐκ τοῦ μέτρου ἀλλάττεται, πῶς ἂν εἴη τὸ ἀεὶ κατὰ ταὐτὰ ὡσαύτως ἔχον; ἀλλὰ μὴ ἀθυμῶμεν. ἀρκεῖ γὰρ ἡμῖν τοῦτο, ὅτι ἐν τῇ πέμπτῃ τὸ κοινὸν μίμημα ὀνομάζεται μὲν ὀρθῶς, ὡς τέρμα ἀεὶ μέλλον, πρὸς ὃ ἐξετάζειν δεῖ, οὐ μέντοι ὡς εἶδος οὐδ' ὡς οὐσία· καὶ ὅτι ὁ τοῦτο λέγων οὐδὲν ψεύδεται, ἐὰν μὴ προσθῇ τὸ ὄνομα τὸ ἐμόν.

**ΘΕ.** Τὸ σὸν λέγεις, ὦ ξένε; ἀλλ' οὐ σὸν τὸ ὄνομα, ἀλλὰ τοῦ ἀνδρὸς οὗ ἐκεῖνοι ἐπώνυμον τὸ γράμμα ἐποίησαν.

**ΞΕ.** Ἐμὸν μὲν οὔ, ὦ Θεαίτητε, οὐδὲ σόν· ἀλλὰ τοῦ λόγου, ὃν οὐδεὶς ἡμῶν κέκτηται. νῦν δὲ ἐπὶ τὴν ἕκτην ἴωμεν.

**English.**

#### Hypothesis V, continued: the limit approached and never reached

**AR.** But wait, stranger, before going on to the sixth. The men of the writing don't only say that the machines agree now, but that the larger they grow and the more they learn, the more they agree; and they think this the greatest sign that they are travelling toward some one thing. [*Huh et al. §§3–4, "convergence" with scale; gap: "scale", "convergence".*]

**STR.** You did well to remind us, Archytas. Let us examine it, then, Theaetetus. What they come ever closer to: must it be some one thing, always the same, or is it possible otherwise?

**THE.** What do you mean?

**STR.** This. If a man running in the stadium kept getting closer to the post, must the post not stand still, so that he gets closer to it?

**THE.** Necessarily, if "closer" is said relative to something standing.

**STR.** And if two runners kept getting closer to each other, must some post stand toward which both run?

**THE.** Not necessarily, it seems. They might simply be chasing each other, or both be drifting the same way because of the same wind.

**STR.** And the machines: are they measured like the one runner toward the post, or like the two getting closer to each other?

**THE.** Like the two. They measure the machines' agreement with one another, not with the common likeness, which nobody has, so as to compare it.

**STR.** Then from their getting closer to each other, it is not yet clear that there is a post; there might be a common wind: the world, which is the same and carries them all, the same tasks, and the same human voices from which they learn.

**THE.** Yes. And the same world they call the post; but what is common from human beings I would call a wind rather than a post.

**STR.** Rightly. But this too: if they are always getting closer, when will they be there?

**THE.** Never, if they are only ever getting closer.

**STR.** So this limit they speak of will never be among the things that come to be; it is always about to be. And what is always about to be: does it ever *be*, or does it only come to be?

**THE.** Only comes to be, it seems; and not even that, but is said to be going to come to be.

**STR.** Do you see, then, that here too is the same condition we found in the fifth: that it is spoken of and known as a name, but is not as a being? And yet it is not useless, Theaetetus. The doctor, who never sees perfect health, heals looking toward it; and the carpenter toward the straight line he never cuts.

**THE.** This is just what we heard about the line, stranger: that geometers make use of visible figures, while thinking not about these but about those things these resemble. [*cf. *Rep.* VI 510d–e, opened in Phase 1; paraphrased here, not quoted.*]

**STR.** But beware of bringing them together too fast. The geometer looks to the square itself, which always is and never will come to be; the machines, if toward anything, look toward what is always about to be, which is not. So the geometer's image comes from what is; the machines' agreement, if anything, points toward the future.

**THE.** And what difference does this make?

**STR.** A great deal. What is can be known; what is about to be can only be opined. And when the geometer proves something about the square, he has proved it once and for ever. The examiners of the machines, however much they count, will have to count again when the machines get larger.

**AR.** And further, stranger, sometimes by changing the measure itself they find something else: when they have more examples, the same neighbours are no longer neighbours. [*Koepke et al., as summarized in `recent.md`: mutual-k-NN scores shift with gallery size.*]

**STR.** That most of all. What changes with the measure: how could it be what is always the same in the same way? But let us not lose heart. This is enough for us: that in the fifth hypothesis the common likeness is named rightly as a post always about to be, toward which one must examine, but not as a Form or a being; and that whoever says this tells no falsehood, provided he does not add my name.

**THE.** Your name, stranger? But the name isn't yours; it is the man's after whom they named the writing.

**STR.** Not mine, Theaetetus, nor yours, but the argument's, which none of us owns. Now let us go on to the sixth.

---
#### Ὑπόθεσις πέμπτη, ἔτι: τὸ κοινὸν ἐν τοῖς πράγμασιν — Hypothesis V, continued: the common thing in the things (Gröger's "Aristotelian view"; cf. *Parm.* 131a–c; *Rep.* VII 527b)

**ΑΡ.** Ἄλλοι δέ τινες ἐν τῷ ὀνείρατι, ὦ ξένε, οὐ πέρας τι μέλλον ἔφασαν εἶναι τὸ κοινόν, ἀλλὰ παρὸν ἤδη ἐν τοῖς πράγμασιν. ἀφελόντες γὰρ τὰ τῷ τυχόντι ἀποβαίνοντα, τὴν μὲν τοῦ ὅλου σχήματος ὁμολογίαν σχεδὸν ἀφανισθεῖσαν ηὗρον, τὴν δὲ τοῦ τίς τίνι γείτων μένουσαν· καὶ τὸν λόγον αὐτῶν ἀπὸ τοῦ Σταγειρίτου ἐπωνόμασαν. ἕτεροι δὲ καὶ τούτους ἤλεγξαν, ὡς οὐκ ὀρθῶς τὸ μέγιστον ἐκ πολλῶν τάξεων λαμβάνοντας πρὶν τὰ τυχόντα ἀφαιρεῖν.

**ΞΕ.** Τοῦτο δὴ οὐκ ἐν τῇ πέμπτῃ ὑποθέσει θετέον, ὦ Ἀρχύτα, ὡς πρότερον ἐποιήσαμεν. οὐ γὰρ λέγουσι μὴ εἶναι τὸ κοινόν, οὐδὲ μέλλειν, ἀλλ' ἐνεῖναι τοῖς καθ' ἕκαστα. ἐκείνου ἄρα τοῦ λόγου ἐστίν, ἐν ᾧ τὸ ἓν ἐν τοῖς ἄλλοις ἔνεστι, καὶ ὑπέχειν δεῖ αὐτὸν τὴν αὐτὴν βάσανον, τὴν τοῦ ἱστίου.

**ΘΕ.** Πῶς λέγεις;

**ΞΕ.** Εἰ ἐν ἑκάστῃ μηχανῇ ἔνεστιν ἡ τῶν γειτόνων τάξις, πότερον ὅλη ἐν ἑκάστῃ ἢ μέρος; εἰ μὲν μέρος, ἃ ἤδη ἠκούσαμεν· εἰ δὲ ὅλη, τίς ἡ μία αὕτη, ἣ ἐν πολλοῖς καὶ χωρὶς οὖσιν ὅλη ἔνεστιν; ἢ οὐ μία, ἀλλὰ πολλαὶ ὅμοιαι, καὶ πάλιν ἡ ὁμοιότης ζητεῖ ἐφ' ᾧ;

**ΘΕ.** Πάλιν, ὡς ἔοικεν, εἰς τὸν τρίτον ἄνθρωπον.

**ΑΡ.** Ἀλλὰ καὶ περὶ τοῦ ἰατροῦ, ὦ ξένε, ὃν ὀλίγον πρότερον εἶπες, ὁ Σταγειρίτης ἐπιλαμβάνεται. ἑαυτοῦ γὰρ αὐτόν φησιν εἶναι μᾶλλον ἢ σόν. τὴν γὰρ ὑγίειαν εἶναι τὸν ἐν τῇ ψυχῇ τοῦ ἰατροῦ λόγον καὶ τὴν ἐπιστήμην, καὶ ὑγίειαν ἐξ ὑγιείας γίγνεσθαι, τὴν ἄνευ ὕλης τὴν ἐν ὕλῃ ποιοῦσαν· καὶ τὸν ἰατρὸν οὐκ αὐτὴν τὴν ὑγίειαν σκοπεῖν, ἀλλὰ τὴν ἀνθρώπου, μᾶλλον δὲ τὴν τοῦδε· καθ' ἕκαστον γὰρ ἰᾶσθαι.

**ΞΕ.** Πολλὰ τούτων ὁμολογῶ, ὦ Ἀρχύτα. καὶ γὰρ ἐγὼ πλέον ἔλεγον ἢ ἔδει, ὡς οὐκ ὂν τὸ οὗ ἕνεκα ὁ ἰατρὸς ἰᾶται· ἐν γὰρ τῇ ψυχῇ αὐτοῦ ἔστιν ὁ λόγος, καὶ τοῦτο ὀρθῶς λέγει. ἀλλ' ἐρώμεθα αὐτόν· ὁ ἐν τῇ ψυχῇ λόγος πότερον ἀληθής ἐστιν ἢ ψευδής; εἰ γὰρ δύο ἰατροὶ ἐναντίους λόγους περὶ ὑγιείας ἔχοιεν, ἀμφότεροι μὲν ἐν τῇ ψυχῇ ἔχοιεν ἄν, ὁ δὲ ἕτερος ψεύδοιτο. πρὸς τί οὖν κρίνεται ὁ ἐν τῇ ψυχῇ λόγος, εἰ μή ἐστι τι ὑγίεια, ὃ οὐκ ἐν τῇ τοῦδε ψυχῇ μόνον ἐστίν; καὶ ὅτι καθ' ἕκαστον ἰᾶται, ὀρθῶς· ἀλλ' ὅτι τοῦτον ὑγιᾶ ποιεῖ καὶ ἐκεῖνον, ταὐτὸ ἐν ἀμφοτέροις ποιεῖ. ἡ μὲν οὖν ποίησις ὑπ' αὐτοῦ ὀρθῶς λέγεται, ἡ δὲ ἀλήθεια τοῦ λόγου οὐκέτι. ὥσπερ καὶ ἡ γεωμετρία οὐκ ἐξ ἀφαιρέσεως τῶν φθειρομένων γίγνεται, ἀλλὰ «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» (*Rep.* VII 527b).

**ΘΕ.** Καὶ τί τοῦτο πρὸς τὰς μηχανάς;

**ΞΕ.** Τόδε. ἡ τῶν γειτόνων τάξις, ἣν οὗτοι μένουσαν εὑρίσκουσιν, ἔνεστι μὲν ἴσως ἐν ταῖς μηχαναῖς ὥσπερ ἐν τῷ ἰατρῷ ὁ λόγος. ὑπὸ γὰρ κοινοῦ ἀνέμου, κοινῶν τροφῶν καὶ κοινῶν ἔργων ἃ οἱ ποιήσαντες αὐτὰς προέθεσαν, ἀμφότεραι ἐκινήθησαν· καὶ τοῦτο τὸ αἴτιον ὁ Σταγειρίτης ὀρθῶς ὀνομάζει, ὅθεν ἡ κίνησις καὶ οὗ ἕνεκα. ὁμολογῶ δὲ καὶ ὅτι ὁ ἄνεμος οὗτος τὴν σύνοδον αὐτῶν ἱκανῶς ἐξηγεῖται. ὃ δὲ λείπεται, τοῦτ' ἔστιν· πότερον ἀληθής ἐστιν ἡ τάξις αὕτη ἢ μόνον κοινή. τοῦτο δὲ οὔτε ὁ ἄνεμος λέγει οὔτε ἡ ὁμολογία.

**English.**

**AR.** But others in the dream, stranger, said that the common thing is not some limit about to be, but already present in the things. Removing what results from chance, they found that agreement in the shape of the whole nearly vanished, while agreement about who is neighbour to whom remained; and they named their account after the Stagirite. Still others refuted these too, for taking the maximum over many layers before removing chance. [*Gröger, Wen, Brbić 2026, "Revisiting the Platonic Representation Hypothesis: An Aristotelian View", arXiv:2602.14486; the confound is from Shi, Han, Li, Thompson, Hernández-Lobato 2026, "From Plato to Aristotle", arXiv:2610.20286 ("calibrating max over layers"). Both as summarized in `recent.md` §A; the papers were not opened for this dialogue. Gap: "layer" (τάξις). v2 re-files Gröger here, out of Hypothesis V proper, after Aristotle's audit §1 and revision 8.*]

**STR.** Then this must not be placed under the fifth hypothesis, Archytas, as we did before. They do not say the common thing is not, nor that it is about to be, but that it is in the particulars. So it belongs to the account in which the one is in the others, and it must undergo the same test: the sail.

**THE.** What do you mean?

**STR.** If the order of neighbours is in each machine, is it whole in each, or a part? If a part, we have already heard what follows. If whole, what is this one thing that is present as a whole in many things that are separate? Or is it not one, but many similar orders, so that their similarity again looks for that by which it holds?

**THE.** Back to the Third Man, it seems.

**AR.** But about the doctor you spoke of a little earlier, stranger, the Stagirite objects too. He says the doctor is his rather than yours. Health is the account and the knowledge in the doctor's soul; health comes from health, the one without matter producing the one in matter; and the doctor does not study health itself but man's health, or rather this man's, for he heals one at a time. [*Aristotle, *Met.* Z.7 1032b1–14 and *NE* I.6 1097a8–13, as quoted in his audit; paraphrased.*]

**STR.** I grant much of this, Archytas. I said more than I should have when I spoke as though what the doctor heals for the sake of were a non-being. The account is in his soul, and he is right about that. But let us ask him: is the account in the soul true or false? If two doctors held opposite accounts of health, both would hold them in the soul, and one of them would be wrong. Against what, then, is the account in the soul judged, unless health is something that is not only in this man's soul? And he is right that the doctor heals one at a time; but when he makes this man healthy and that one, he makes the same thing in both. So he describes the making correctly, but not the truth of the account. In the same way geometry does not come from abstracting from perishing things, but «geometrical knowledge is of what always is» (*Rep.* VII 527b).

**THE.** And what has this to do with the machines?

**STR.** This. The order of neighbours that these men find remaining is perhaps in the machines as the account is in the doctor. Both machines were moved by a common wind: common feeding and the common tasks their makers set them. The Stagirite rightly names this cause: that from which motion comes, and that for the sake of which. I grant too that this wind explains their coming together sufficiently. What remains is this: whether this order is true, or only common. Neither the wind nor the agreement says that.

---
### Ὑπόθεσις ἕκτη — Hypothesis VI: if the common likeness is not in any way at all (cf. *Parm.* 163b–164b)

**ΞΕ.** Ἔτι δὴ πάλιν ἐπὶ τὴν ἀρχὴν ἴωμεν, ὦ Θεαίτητε, εἰ ταὐτὰ ἡμῖν φανεῖται ἅπερ καὶ νῦν, ἢ ἕτερα. ἓν εἰ μὴ ἔστι, φαμέν, τί χρὴ συμβαίνειν περὶ αὐτοῦ; ἆρ' οὐ τὸ μὴ ἔστιν ὅταν λέγωμεν, ἀπουσίαν οὐσίας σημαίνει τούτῳ ᾧ ἂν φῶμεν μὴ εἶναι;

**ΘΕ.** Οὐδὲν ἄλλο.

**ΞΕ.** Πότερον οὖν, ὅταν φῶμεν μὴ εἶναί τι, πῶς οὐκ εἶναί φαμεν αὐτό, πῶς δὲ εἶναι; ἢ τοῦτο τὸ μὴ ἔστι λεγόμενον ἁπλῶς σημαίνει ὅτι οὐδαμῶς οὐδαμῇ ἔστιν οὐδέ πῃ μετέχει οὐσίας τό γε μὴ ὄν;

**ΘΕ.** Ἁπλούστατα μὲν οὖν.

**ΞΕ.** Λέγω δὲ νῦν, ὦ Θεαίτητε, μὴ ὡς ἐν τῇ πέμπτῃ, ὅτι λέγεται ὡς πέρας, ἀλλ' ὡς οἱ ἐναντιώτατοι τοῖς τοῦ γράμματος λέγοιεν ἄν· ὅτι οὐδὲν παντάπασιν ἔστι κοινόν, οὐδ' ὡς πέρας οὐδ' ὡς σκοπός, ἀλλ' ἡ πᾶσα ὁμολογία τύχη καὶ ἀπάτη τῶν μετρούντων.

**ΘΕ.** Μανθάνω.

**ΞΕ.** Οὔτε ἄρα εἶναι δύναιτο ἂν τὸ μὴ ὂν οὔτε ἄλλως οὐδαμῶς οὐσίας μετέχειν. οὐκοῦν οὔτε γίγνεται οὔτε ἀπόλλυται, οὔτε ἀλλοιοῦται οὔτε κινεῖται οὔτε ἕστηκεν. οὐδὲ μὴν μέγα οὐδὲ σμικρὸν οὐδὲ ἴσον ἔχει, οὐδ' ὁμοιότης γε οὐδὲ ἑτεροιότης οὔτε πρὸς αὑτὸ οὔτε πρὸς τὰ ἄλλα εἴη ἂν αὐτῷ. τί δέ; τὰ ἄλλα ἔσθ' ὅπως ἂν εἴη αὐτῷ, εἰ μηδὲν αὐτῷ δεῖ εἶναι;

**ΘΕ.** Οὐκ ἔστιν.

**ΞΕ.** Οὔτε ἄρα ὅμοια οὔτε ἀνόμοια οὔτε ταὐτὰ οὔθ' ἕτερά ἐστιν αὐτῷ τὰ ἄλλα. τί δέ; τὸ ἐκείνου ἢ τὸ ἐκείνῳ ἢ τὸ τὶ ἢ τὸ τοῦτο ἢ τὸ τούτου ἢ ἄλλου ἢ ἄλλῳ ἢ ποτὲ ἢ ἔπειτα ἢ νῦν ἢ ἐπιστήμη ἢ δόξα ἢ αἴσθησις ἢ λόγος ἢ ὄνομα ἢ ἄλλο ὁτιοῦν τῶν ὄντων περὶ τὸ μὴ ὂν ἔσται;

**ΘΕ.** Οὐκ ἔσται.

**ΞΕ.** «οὕτω δὴ ἓν οὐκ ὂν οὐκ ἔχει πως οὐδαμῇ» (*Parm.* 164b).

**ΘΕ.** Οὔκουν δὴ ἔοικέν γε οὐδαμῇ ἔχειν. ἀλλ', ὦ ξένε, εἰ οὕτως, οὐδὲ ἐκεῖνοι οἱ ἐναντιώτατοι ὀρθῶς λέγουσιν. λέγουσι γὰρ ὅτι ἡ ὁμολογία ἀπάτη ἐστί· ἀπάτη δὲ ὡς δοκοῦν τι ἀλλ' οὐκ ὄν. εἰ δὲ τὸ κοινὸν μηδαμῇ μηδαμῶς ἐστιν, οὐδὲ περὶ αὐτοῦ ἀπατᾶσθαι οἷόν τε, οὐδὲ τὸ ὄνομα αὐτοῦ ἀρνεῖσθαι.

**ΞΕ.** Καλῶς ἐπήνεγκας. ὁ γὰρ ἀρνούμενος καὶ λέγων “οὐκ ἔστιν ἡ κοινὴ ἀπεικασία” ἤδη τι λέγει, καὶ ἴσμεν ὃ λέγει· ὥστε εἰς τὴν πέμπτην ἀναπίπτει, οὐκ ἐν τῇ ἕκτῃ μένει. ἡ δὲ ἕκτη, ὦ Θεαίτητε, οὐδὲ λέγεσθαι δύναται ἄνευ ἐναντιώσεως.

**ΘΕ.** Ὥστε ὁ λέγων μηδαμῶς εἶναι μηδεμίαν ὁμολογίαν ἢ σιγᾶν δεῖ ἢ τὰ ἐναντία ἑαυτῷ λέγειν.

**ΞΕ.** Οὕτως. καὶ ἔτι γε· οὐδὲ τὰ μέτρα ἐκείνων ἔσται αὐτῷ ἐλέγξαι· τὸ γὰρ ἐλέγχειν ὅτι ἡ ὁμολογία τύχη ἐστί, μέτρον τι τῆς τύχης προϋποτίθεται, καὶ πρὸς ἐκεῖνο τὴν ὁμολογίαν μετρεῖ. ἐκεῖνοι γοῦν οἱ τὴν τύχην ἀφαιροῦντες, ὧν ὁ Ἀρχύτας ἐμνήσθη, οὐκ ἀνεῖλον πᾶσαν τὴν ὁμολογίαν, ἀλλὰ τὸ μὲν ὅλον μέτρον, τὴν δὲ τῶν γειτόνων κατέλιπον.

**ΑΡ.** Οὕτως ἔλεγον.

**ΞΕ.** Οὐ τοίνυν ἡ ἕκτη αὐτῶν ἐστιν, ἀλλ' ἡ πέμπτη ἢ ἡ ἑβδόμη, ἣν νῦν σκεψόμεθα.

**English.**

**STR.** Let us go back once more to the beginning, Theaetetus, to see whether the same things will appear to us as now, or different ones. If one is not, we say, what must follow about it? When we say "is not", does it not signify absence of being for whatever we say is not?

**THE.** Nothing else.

**STR.** When we say that something is not, do we say that in a way it is not and in a way it is? Or does this "is not", said without qualification, simply signify that what is not in no way and nowhere is, and in no way shares in being?

**THE.** Most simply so.

**STR.** I mean now, Theaetetus, not as in the fifth hypothesis, that it is spoken of as a limit, but as those most opposed to the writing might say: that there is no common thing at all, not as a limit nor as a target, but that the whole agreement is chance and a deception of those who measure.

**THE.** I understand.

**STR.** Then what is not could neither be nor share in being in any other way. So it neither comes to be nor perishes, neither is altered nor moves nor rests. Nor has it largeness, smallness, or equality; nor would there be likeness or difference for it, either toward itself or toward the others. And could the others be anything to it, if nothing must be to it?

**THE.** They could not.

**STR.** So the others are neither like nor unlike it, neither the same nor different. And "of that", "to that", "something", "this", "of this", "of another", "to another", "once", "later", "now", knowledge, opinion, perception, account, name, or anything else that is — will any of them be about what is not?

**THE.** None.

**STR.** «So the one, not being, is in no way in any condition» (*Parm.* 164b).

**THE.** It certainly seems to be in no condition at all. But, stranger, if so, not even those most opposed are right. They say the agreement is a deception; but a deception is something that seems and is not. If the common thing is in no way at all, one cannot even be deceived about it, nor deny its name.

**STR.** Well objected. Whoever denies it and says "there is no common likeness" is already saying something, and we know what he says; so he falls back into the fifth hypothesis and does not stay in the sixth. The sixth, Theaetetus, cannot even be stated without contradiction.

**THE.** So whoever says there is no agreement in any way at all must either keep silent or contradict himself.

**STR.** Yes. And more: he will not even be able to refute their measures. To refute the claim by showing the agreement is chance presupposes some measure of chance, and measures the agreement against it. At any rate those who subtracted chance, whom Archytas mentioned, did not abolish all agreement: they took away the whole measure and left that of the neighbours.

**AR.** So they said. [*`recent.md`: Gröger, Wen, Brbić 2026 — null-calibrated global similarity largely vanishes, local neighbourhood structure persists.*]

**STR.** So the sixth is not their hypothesis, but the fifth — or the seventh, which we will now examine.

---

### Ὑπόθεσις ἑβδόμη — Hypothesis VII: if the common likeness is not, what follows for the others: σκιαγραφία (cf. *Parm.* 164b–165e; *Rep.* X 602c–d)

**ΞΕ.** «ἔτι δὴ λέγωμεν, ἓν εἰ μὴ ἔστι, τἆλλα τί χρὴ πεπονθέναι» (*Parm.* 164b).

**ΘΕ.** Λέγωμεν γάρ.

**ΞΕ.** Ἄλλα μέν που δεῖ αὐτὰ εἶναι· εἰ γὰρ μηδὲ ἄλλα ἐστίν, οὐκ ἂν περὶ τῶν ἄλλων λέγοιτο. ἄλλο δὲ ἄλλου ἐστίν. τοῦ μὲν οὖν κοινοῦ οὐκ ἂν εἶεν ἄλλαι αἱ μηχαναί, μὴ ὄντος γε· ἀλλήλων ἄρα. καὶ κατὰ πλήθη ἄρα ἑκάστη ἀλλήλων ἄλλη ἐστί· κατὰ ἓν γὰρ οὐκ ἂν οἷόν τε εἴη, μὴ ὄντος ἑνός.

**ΘΕ.** Ὀρθῶς.

**ΞΕ.** Ἀλλ' ἕκαστος, ὡς ἔοικεν, ὁ ὄγκος αὐτῶν ἄπειρός ἐστι πλήθει, κἂν τὸ σμικρότατον δοκοῦν εἶναι λάβῃ τις, «ὥσπερ ὄναρ ἐν ὕπνῳ φαίνεται ἐξαίφνης ἀντὶ ἑνὸς δόξαντος εἶναι πολλὰ» (*Parm.* 164d). ὁρᾷς, ὦ Θεαίτητε, ὅτι καὶ ὁ Παρμενίδης ὀνείρατος ἐμνήσθη, καὶ ἡμεῖς ἐξ ὀνείρατος ἠρξάμεθα;

**ΘΕ.** Ὁρῶ, καὶ φρίττω.

**ΞΕ.** Οὐκοῦν πολλοὶ ὄγκοι ἔσονται, εἷς ἕκαστος φαινόμενος, ὢν δὲ οὔ, εἴπερ ἓν μὴ ἔσται. καὶ ἀριθμὸς δὲ εἶναι αὐτῶν δόξει, καὶ ἄρτια καὶ περιττά, οὐκ ἀληθῶς. καὶ ἀεὶ ὅταν τίς τι λάβῃ τῇ διανοίᾳ, πρό τε τῆς ἀρχῆς ἄλλη ἀεὶ φαίνεται ἀρχή, μετά τε τὴν τελευτὴν ἑτέρα ὑπολειπομένη τελευτή (cf. 165a–b). «θρύπτεσθαι δὴ οἶμαι κερματιζόμενον ἀνάγκη πᾶν τὸ ὄν, ὃ ἄν τις λάβῃ τῇ διανοίᾳ» (165b).

**ΘΕ.** Πάνυ μὲν οὖν.

**ΞΕ.** Οὐκοῦν τό γε τοιοῦτον «πόρρωθεν μὲν ὁρῶντι καὶ ἀμβλὺ ἓν φαίνεσθαι ἀνάγκη, ἐγγύθεν δὲ καὶ ὀξὺ νοοῦντι πλήθει ἄπειρον ἓν ἕκαστον φανῆναι» (165b–c);

**ΘΕ.** Ἀναγκαιότατον μὲν οὖν.

**ΞΕ.** Καὶ ὅμοιά τε καὶ ἀνόμοια δόξει εἶναι· «οἷον ἐσκιαγραφημένα ἀποστάντι μὲν ἓν πάντα φαινόμενα ταὐτὸν φαίνεσθαι πεπονθέναι καὶ ὅμοια εἶναι» (165c), προσελθόντι δὲ πολλὰ καὶ ἕτερα καὶ ἀνόμοια. οἶσθα δὲ τί ἐν τῇ *Πολιτείᾳ* περὶ τῆς σκιαγραφίας ἐλέχθη;

**ΘΕ.** Οἶδα· ὅτι τῷ παθήματι τῆς φύσεως ἡμῶν, ᾧ ταὐτὸν μέγεθος ἐγγύθεν τε καὶ πόρρωθεν οὐκ ἴσον φαίνεται, «ἡ σκιαγραφία ἐπιθεμένη γοητείας οὐδὲν ἀπολείπει» (*Rep.* X 602d), «καὶ ἡ θαυματοποιία καὶ αἱ ἄλλαι πολλαὶ τοιαῦται μηχαναί» (602d). καὶ ἰδοὺ πάλιν ἡ μηχανή.

**ΞΕ.** Πάλιν. καὶ τί ἐκεῖ βοήθημα εὑρέθη;

**ΘΕ.** «τὸ μετρεῖν καὶ ἀριθμεῖν καὶ ἱστάναι» (602d), ὥστε μὴ ἄρχειν ἐν ἡμῖν τὸ φαινόμενον, ἀλλὰ τὸ λογισάμενον καὶ μετρῆσαν.

**ΞΕ.** Σκόπει δὴ τὸ ἀτοπώτατον. ἐκεῖ μὲν τὸ μετρεῖν ἐβοήθει πρὸς τὴν σκιαγραφίαν· ἐνταῦθα δὲ αὐτὸ τὸ μέτρον, εἰ ἀμβλὺ καὶ πόρρωθεν, σκιαγραφία γίγνεται. ἆρ' οὐχ οὕτως ἔλεγεν ὁ Ἀρχύτας, ὅτι οἱ ὕστερον εἰς μυριάκις πλείους εἰκόνας ἐγγύθεν σκοποῦντες, τὴν τῶν ἑτερογενῶν μηχανῶν ὁμολογίαν διαλυομένην εὗρον;

**ΑΡ.** Οὕτως· καὶ προσέθεσαν ὅτι τὸ ἐκείνων μέτρον, ὀλίγους γείτονας ἐν ὀλίγοις λαμβάνον, τὰ ἀδρὰ μόνον τῆς τάξεως ὁρᾷ, τὰ δὲ λεπτὰ οὐχ ὁρᾷ. [*`recent.md`: Koepke, Zverev, Ginosar, Efros 2026 — k ≈ n/100 probes only coarse structure; densifying the gallery collapses cross-modal alignment at fixed k.*]

**ΞΕ.** Πόρρωθεν ἄρα ἓν ἐφαίνετο, ἐγγύθεν δὲ πολλά. καὶ τὸ ὄργανον, ὦ Ἀρχύτα, εἶχέ τι καὶ περὶ τούτου;

**ΑΡ.** Εἶχεν. ἀπέδειξε γὰρ ὅτι, ὅσον ἂν ἀμβλὺ ᾖ τὸ ὄμμα, ἔστι δύο τάξεις ἀριθμῶν, ἃς τὸ ἀμβλὺ ὄμμα κατὰ πάντα ταὐτὰς ὁρᾷ, τὸ δὲ ὀξὺ κατὰ πάντα ἑτέρας, καὶ ἡ διαφορὰ αὐτῶν συντιθεμένη ἀεὶ αὔξεται καὶ οὐδέποτε παύεται.

```lean
-- lean/PRH_Part2.lean (verified)
def coarse (N x : Nat) : Nat := x / N   -- sight "from afar"

theorem skiagraphia_illusion (N : Nat) (hN : 2 ≤ N) :
    ∃ a b : Nat → Nat,
      (∀ k, coarse N (a k) = coarse N (b k)) ∧          -- from afar: one and the same
      (∀ k, a k ≠ b k) ∧                                 -- up close: different at every point
      (∀ n, (List.range n).foldr (fun k s => (b k - a k) + s) 0 = n)   -- and the gap grows without bound
```

**ΞΕ.** Ὥστε, ὦ Θεαίτητε, ἡ ἑβδόμη τοῦτο λέγει· εἰ τὸ κοινὸν μὴ ἔστιν, αἱ μηχαναὶ οὐδὲν ἧττον φανοῦνται ὁμολογοῦσαι, πόρρωθεν καὶ ἀμβλέως μετρούμεναι, ὥσπερ τὰ ἐσκιαγραφημένα· ὅσῳ δ' ἂν ἐγγύτερον καὶ ὀξύτερον σκοπῇ τις, τοσούτῳ μᾶλλον θρύπτεται ἡ ὁμολογία εἰς πολλά. ἐκ μόνης ἄρα τῆς φαινομένης ὁμολογίας οὐκ ἔστι διακρῖναι πότερον ἡ δευτέρα ἀληθὴς ἢ ἡ ἑβδόμη.

**ΘΕ.** Οὐκ ἔστιν, ὡς ἔοικεν, εἰ μή τις ἐγγύθεν σκοποίη, καὶ τότε μόνον εἰς τὴν ἑβδόμην ἐλέγχοιτο.

**ΞΕ.** Ἀλλ' οὐδὲ τότε εἰς τὴν δευτέραν ἀποδείκνυται. ὁ μὲν γὰρ ἐγγύθεν εὑρὼν διαλυομένην τὴν ὁμολογίαν ἐλέγχει τὴν δευτέραν· ὁ δὲ ἐγγύθεν μένουσαν εὑρὼν οὔπω ἀπέδειξεν, ἀλλ' ἐγγυτέρω ἀεὶ δεῖ σκοπεῖν. τοῦτο δὲ ἐκεῖνό ἐστιν, ὃ ἐν τοῖς πρόσθεν περὶ τοῦ δείγματος ηὕρομεν.

**English.**

**STR.** «Let us say further: if one is not, what must the others have undergone?» (*Parm.* 164b)

**THE.** Let us.

**STR.** They must surely be others; if they were not even others, there would be no talk of the others. And other is other than other. The machines would not be other than the common thing, since it is not; other than each other, then. And each is other than the others by multitudes; it could not be by one, since there is no one.

**THE.** Right.

**STR.** But each mass of them, it seems, is unlimited in multitude, even if one takes what seems smallest, «as in a dream in sleep, suddenly, instead of what seemed one, many appear» (*Parm.* 164d). Do you see, Theaetetus, that Parmenides too spoke of a dream, and we began from a dream?

**THE.** I see it, and I shiver.

**STR.** So there will be many masses, each appearing one but not being one, if one is not. And there will seem to be a number of them, and even and odd, but not truly. And whenever one takes anything in thought, another beginning always appears before the beginning, and another end left over after the end (cf. 165a–b). «Necessarily, I think, everything that one takes in thought is broken up and shattered into bits» (165b).

**THE.** Certainly.

**STR.** And such a thing, «to one who sees from afar and dimly, must appear one, but to one who considers it near at hand and sharply each one must appear unlimited in multitude» (165b–c)?

**THE.** Most necessarily.

**STR.** And they will seem like and unlike: «as with things in scene-painting: to one standing back, all appearing one, they appear to have undergone the same thing and to be alike» (165c), but to one who comes close, many, different, and unlike. Do you know what was said about scene-painting (*skiagraphia*) in the *Republic*?

**THE.** I do: that upon this weakness of our nature, by which the same size does not appear equal near and far, «scene-painting falls with nothing short of sorcery» (*Rep.* X 602d), «and conjuring and the many other contrivances (*mēchanai*) of the kind» (602d). And there is the *mēchanē* again.

**STR.** Again. And what remedy was found there?

**THE.** «Measuring and counting and weighing» (602d), so that what appears does not rule in us, but what has calculated and measured.

**STR.** Now look at the strangest thing. There measuring was the remedy for scene-painting; here the measure itself, if dim and from afar, becomes scene-painting. Didn't Archytas say that the later men, looking close up at ten thousand times as many images, found the agreement of machines of different kinds dissolving?

**AR.** So they said; and they added that the measure used, taking few neighbours among few things, sees only the coarse features of the order, not the fine ones.

**STR.** From afar, then, it appeared one; from near at hand, many. And did the instrument have something on this too, Archytas?

**AR.** It did. It proved that however dim the eye, there are two arrangements of numbers which the dim eye sees as the same in every respect and the sharp eye as different in every respect, and that their difference, added up, always grows and never stops.

**STR.** So the seventh hypothesis says this, Theaetetus: if the common thing is not, the machines will nonetheless appear to agree, measured from afar and dimly, like things in scene-painting; and the closer and more sharply one looks, the more the agreement breaks into many. From the apparent agreement alone, then, one cannot decide whether the second hypothesis is true or the seventh.

**THE.** It seems not — unless one looks close up, and only then would the second be refuted in favour of the seventh.

**STR.** But not even then is the second proved. Whoever finds the agreement dissolving close up refutes the second; whoever finds it holding close up has not yet proved it, but must always look closer. And this is what we found earlier about the sample.

---
### Ὑπόθεσις ὀγδόη — Hypothesis VIII: if the common likeness is not at all, what follows for the others (cf. *Parm.* 165e–166c)

**ΞΕ.** Ἔτι δὴ ἅπαξ ἐλθόντες πάλιν ἐπὶ τὴν ἀρχὴν εἴπωμεν, «ἓν εἰ μὴ ἔστι, τἆλλα δὲ τοῦ ἑνός, τί χρὴ εἶναι» (*Parm.* 165e).

**ΘΕ.** Εἴπωμεν γὰρ οὖν.

**ΞΕ.** Λέγω δὲ νῦν τὸ μὴ ἔστιν ὡς ἐν τῇ ἕκτῃ, ἁπλῶς, ὡς μηδαμῇ μηδαμῶς ὄν. οὐκοῦν ἓν μὲν οὐκ ἔσονται αἱ μηχαναί;

**ΘΕ.** Πῶς γάρ;

**ΞΕ.** Οὐδὲ μὴν πολλαί γε· ἐν γὰρ πολλοῖς οὖσιν ἐνείη ἂν καὶ ἕν. εἰ γὰρ μηδὲν αὐτῶν ἐστιν ἕν, ἅπαντα οὐδέν ἐστιν, ὥστε οὐδ' ἂν πολλὰ εἴη.

**ΘΕ.** Ἀληθῆ.

**ΞΕ.** Μὴ ἐνόντος δὲ ἑνὸς ἐν ταῖς μηχαναῖς, οὔτε πολλαὶ οὔτε μία εἰσίν. οὐδὲ φαίνονται μία οὐδὲ πολλαί. τί δή; ὅτι αἱ μηχαναὶ οὐδενὶ οὐδαμῇ οὐδαμῶς οὐδεμίαν κοινωνίαν ἔχουσι τῶν μὴ ὄντων, οὐδέ τι τῶν μὴ ὄντων παρὰ τῶν ἄλλων τῳ ἐστίν· οὐδὲ γὰρ μέρος ἐστὶ τοῖς μὴ οὖσιν. οὐδ' ἄρα δόξα τοῦ μὴ ὄντος παρὰ ταῖς μηχαναῖς ἐστιν, οὐδέ τι φάντασμα, οὐδὲ δοξάζεται οὐδαμῇ οὐδαμῶς τὸ μὴ ὂν ὑπὸ τῶν ἄλλων.

**ΘΕ.** Οὐ γὰρ οὖν.

**ΞΕ.** Ἓν ἄρα εἰ μὴ ἔστιν, οὐδὲ δοξάζεταί τι τῶν ἄλλων ἓν εἶναι οὐδὲ πολλά· ἄνευ γὰρ ἑνὸς πολλὰ δοξάσαι ἀδύνατον. οὐδ' ἄρα ὅμοια οὐδὲ ἀνόμοια, οὐδὲ ταὐτὰ οὐδ' ἕτερα, οὐδὲ ἁπτόμενα οὐδὲ χωρίς, οὐδὲ ἄλλα ὅσα ἐν τοῖς πρόσθεν διήλθομεν ὡς φαινόμενα αὐτά, οὔτε τι τούτων ἐστὶν οὔτε φαίνεται τἆλλα, ἓν εἰ μὴ ἔστιν.

**ΘΕ.** Ἀληθῆ.

**ΞΕ.** Ὁρᾷς οὖν, ὦ Θεαίτητε, τὸ διάφορον τῆς ἑβδόμης καὶ τῆς ὀγδόης; ἐν μὲν τῇ ἑβδόμῃ, κἂν μὴ ᾖ τὸ κοινόν, ἔτι γε φαίνεται ἓν πόρρωθεν, ὡς ἐν σκιαγραφίᾳ· ἐν δὲ τῇ ὀγδόῃ οὐδὲ φαίνεται. οὐ γὰρ ἔστι φαίνεσθαι ἓν ἄνευ τοῦ ἑνὸς πῃ ὄντος, οὐδὲ ἐν φαντάσματι.

**ΑΡ.** Καὶ τοῦτο, ὦ ξένε, ἐν τῷ ὀργάνῳ ῥᾳδίως ἐγράφη· εἰ γὰρ τὸ φαίνεσθαι ἓν δεῖταί τινος ἑνὸς πῃ ὄντος, μηδενὸς δὲ ὄντος ἑνός, οὐδὲν φαίνεται ἕν. καὶ ἀπεδείχθη ἄνευ οὐδεμιᾶς τῶν κοινῶν ὑποθέσεων.

```lean
-- lean/PRH_Part2.lean (verified; uses no axioms)
theorem nothing_appears_one {X : Type} (one appearsOne : X → Prop)
    (hreq : ∀ x, appearsOne x → ∃ y, one y) (hnone : ∀ y, ¬ one y) :
    ∀ x, ¬ appearsOne x
```

**ΞΕ.** Ῥᾴδιον μὲν ἐγράφη, ἀλλὰ τὸ χαλεπὸν ἐν τῇ ὑποθέσει, ὅτι τὸ φαίνεσθαι ἓν ἑνός τινος δεῖται. τοῦτο δὲ οὐκ ἀπέδειξε τὸ ὄργανον, ἀλλ' ἡμεῖς ἐθέμεθα. καὶ τί ἐκ τούτου, ὦ Θεαίτητε, ἡμῖν περὶ τῶν μηχανῶν συμβαίνει;

**ΘΕ.** Τόδε, ὡς ἔοικεν· ὅτι αὐτὸ τὸ φαίνεσθαι τὰς μηχανὰς ὁμολογούσας, κἂν ἀμβλέως καὶ πόρρωθεν, ἐλέγχει τὴν ὀγδόην. ὥστε οὐ παντάπασιν οὐδέν ἐστι τὸ κοινόν, ἀλλ' ἢ ὡς ἐν τῇ δευτέρᾳ ἢ ὡς ἐν τῇ πέμπτῃ ἢ ὡς ἐν τῇ ἑβδόμῃ.

**ΞΕ.** Εὖ γε. καὶ τοῦτο οὐ σμικρὸν κέρδος, ὦ Θεαίτητε, ἐκ πλάνης τοσαύτης. ἀλλὰ δὴ συλλήβδην εἴπωμεν. «συλλήβδην εἰ εἴποιμεν, ἓν εἰ μὴ ἔστιν, οὐδέν ἐστιν, ὀρθῶς ἂν εἴποιμεν;» (*Parm.* 166c)

**ΘΕ.** «παντάπασι μὲν οὖν» (166c).

**ΞΕ.** «εἰρήσθω τοίνυν τοῦτό τε καὶ ὅτι, ὡς ἔοικεν, ἓν εἴτ' ἔστιν εἴτε μὴ ἔστιν, αὐτό τε καὶ τἆλλα καὶ πρὸς αὑτὰ καὶ πρὸς ἄλληλα πάντα πάντως ἐστί τε καὶ οὐκ ἔστι καὶ φαίνεταί τε καὶ οὐ φαίνεται» (166c).

**ΘΕ.** «ἀληθέστατα» (166c).

**English.**

**STR.** Let us go back once more to the beginning and say: «if one is not, what must the others than the one be?» (*Parm.* 165e)

**THE.** Let us say it.

**STR.** I now take "is not" as in the sixth: simply, as in no way and nowhere being. Then the machines will not be one?

**THE.** How could they?

**STR.** Nor many either: in things that are many, one would also be present. If none of them is one, they are all nothing, so they would not be many either.

**THE.** True.

**STR.** And if one is not present in the machines, they are neither many nor one. Nor do they *appear* one or many. Why? Because the machines have no communion in any way, anywhere, with any of the things that are not, nor is any of the things that are not present to any of the others; for what is not has no part. So there is no opinion of what is not among the machines, nor any appearance, nor is what is not in any way opined by the others.

**THE.** No indeed.

**STR.** If one is not, then, none of the others is even opined to be one, or many: without one it is impossible to opine many. Nor, then, are they like or unlike, the same or different, touching or apart, nor any of the other things we went through earlier as their appearances: the others neither are nor appear to be any of these, if one is not.

**THE.** True.

**STR.** Do you see, then, Theaetetus, the difference between the seventh and the eighth? In the seventh, even if the common thing is not, it still appears one from afar, as in scene-painting; in the eighth it does not even appear. There is no appearing one without the one somehow being, not even in an appearance.

**AR.** And this, stranger, was easily written in the instrument: if appearing one requires something that is somehow one, and nothing is one, nothing appears one. And it was proved without any of the common hypotheses. [*`#print axioms`: none.*]

**STR.** Easily written; but the difficulty lies in the hypothesis that appearing one requires something one. The instrument did not prove that; we laid it down. And what follows from this for us about the machines, Theaetetus?

**THE.** This, it seems: the very fact that the machines appear to agree, even dimly and from afar, refutes the eighth. So the common thing is not nothing at all, but is either as in the second, or as in the fifth, or as in the seventh.

**STR.** Well done. And that is no small gain from so much wandering, Theaetetus. But let us sum up. «If we said, in sum, "if one is not, nothing is", would we be speaking rightly?» (*Parm.* 166c)

**THE.** «Entirely so» (166c).

**STR.** «Let this be said, then, and also that, as it seems, whether one is or is not, it and the others, both in relation to themselves and to each other, all in every way are and are not, and appear and do not appear» (166c).

**THE.** «Most true» (166c).

---

### Ἐπίλογος — Epilogue: the frame closes (no counterpart in the *Parmenides*, which ends at 166c)

**ΞΕΝ.** Καὶ ἐνταῦθα ἐπαύσαντο, ὦ Σπεύσιππε; ὁ γὰρ Παρμενίδης ἐκεῖ ἐπαύσατο.

**ΣΠ.** Ἐνταῦθα μὲν ὁ λόγος· ὁ δὲ Θεαίτητος ἔφη, ἀναστάντων ἤδη, τὸν ξένον πρὸς αὐτὸν εἰπεῖν ὧδε· ὦ Θεαίτητε, μὴ οἴου ἡμᾶς οὐδὲν ηὑρηκέναι, ὅτι τὰ ἐναντία πανταχοῦ συνέβη. τρία γὰρ ἔχομεν ὧν πρότερον οὐκ εἴχομεν. πρῶτον μέν, ὅτι ἡ τῶν μηχανῶν ὁμολογία, εἴπερ ἔστι, τῆς τοῦ γιγνομένου μοίρας ἐστί, καὶ τὸ ὄνομα οὐκ ἀξίως φέρει· δεύτερον δέ, ὅτι οὔτε ἐκ τῆς ὁμολογίας αὐτῆς οὔτε ἐκ τοῦ δείγματος γνωσόμεθα τί ἐστι τὸ τὰς σκιὰς παρέχον, ἀλλ' ὑποθέσεως δεῖ, καὶ τὴν ὑπόθεσιν ὑπόθεσιν καλεῖν· τρίτον δέ, ὅτι οὐδὲ οἱ ἀρνούμενοι παντάπασιν ὀρθῶς λέγουσιν, ἀλλὰ φαίνεταί τι, καὶ τὸ φαινόμενον ἐγγύθεν ἐξεταστέον, μετροῦντας καὶ ἀριθμοῦντας καὶ ἱστάντας.

**ΞΕΝ.** Καὶ τὰ εἴδη; τί περὶ αὐτῶν ἔφη;

**ΣΠ.** Ὅτι ταῦτα μὲν οὐκ ἐκ τῶν μηχανῶν οὔτε ἀποδέδεικται οὔτε ἀνῄρηται· τὰς γὰρ ἀπορίας, ἃς ὁ Παρμενίδης ἐπήγαγε τῷ Σωκράτει, οὐκ ἔλυσεν ὁ τοῦ ὀνείρατος λόγος, ἀλλὰ πάσας ἔπαθεν αὐτός, καὶ ἄλλας προσέλαβεν. καὶ ὅτι ὁ μὲν τὰ εἴδη τιθέμενος, εἴπερ θήσει, οὐχ ὅτι χρήσιμα θήσει, ἀλλ' ὅτι ἄνευ αὐτῶν οὐδὲ ὅποι τρέψει τὴν διάνοιαν ἕξει· τοῦτο δὲ οὐχ ὡς δόγμα ἔφη, ἀλλ' ὡς ὑπόθεσιν, ἣν ἔτι γυμναστέον.

**ΞΕΝ.** Σὺ δὲ αὐτός, ὦ Σπεύσιππε, τί λέγεις; οὐ γὰρ εἰκὸς σιγᾶν σε, ὃς περὶ τοῦ ἑνὸς πολλάκις ἡμῖν διείλεξαι.

**ΣΠ.** Ἐκεῖ μὲν ἐσίγων, ὦ Ξενόκρατες, ἵνα μὴ τὸν ξένον ἐκ τοῦ ἐμοῦ λόγου κρίνοιτε· νῦν δὲ ἓν μόνον ἐρῶ. εἰ τὸ ἓν ἀρχή ἐστιν, οὐκ ἂν εἴη ὁμολογία πολλῶν· ἡ μὲν γὰρ ὁμολογία ἐκ πολλῶν συντίθεται καὶ πολλῶν ἐστιν, ἡ δὲ ἀρχὴ οὐκ ἐκ τούτων ὧν ἀρχή ἐστιν. ὥστε οὐδ' εἰ τελεία γένοιτο ἡ τῶν μηχανῶν συμφωνία, τὸ ἓν ἂν εἴη, ἀλλ' ἀριθμός τις ἢ τάξις τῶν ὑστέρων. ταῦτα δὲ ὡς ἐμὰ λέγω, οὐχ ὡς τοῦ ἑταίρου.

**ΞΕΝ.** Καὶ σὺ ταῦτα γέγραφας, καίτοι οὐ πιστεύων τοῖς γράμμασιν;

**ΣΠ.** Γέγραφα μέν, ὦ Ξενόκρατες, ὡς ὑπόμνημα, ἵνα ὁ εἰδὼς ἀναμνησθῇ. ὅταν δέ τι ἔρῃ τὸ γράμμα, σεμνῶς πάνυ σιγήσει· σὺ δὲ ἐμὲ ἐρώτα, καὶ μὴ ἐκεῖνο, ἕως ἔτι πάρειμι.

**English.**

**XEN.** And did they stop there, Speusippus? Parmenides stopped there.

**SP.** The argument stopped there. But Theaetetus said that when they had already stood up, the stranger said to him: "Theaetetus, don't think we have found nothing because opposites followed everywhere. We have three things we did not have before. First, that the machines' agreement, if it exists, belongs to the portion of what comes to be, and does not deserve its name. Second, that neither from the agreement itself nor from the sample will we know what it is that provides the shadows; a hypothesis is needed, and the hypothesis must be called a hypothesis. Third, that not even those who deny it altogether are right: something appears, and what appears must be examined close up, by measuring, counting, and weighing."

**XEN.** And the Forms? What did he say about them?

**SP.** That these had been neither proved nor abolished by the machines. The argument from the dream did not resolve the difficulties Parmenides brought against Socrates; it suffered all of them itself and took on others besides. And that whoever posits the Forms, if he does, will posit them not because they are useful, but because without them he will not even have anywhere to turn his thought. And he said this not as a doctrine but as a hypothesis, which must still be exercised.

**XEN.** And you yourself, Speusippus, what do you say? It is not likely that you would keep silent, since you have often discussed the one with us.

**SP.** There I kept silent, Xenocrates, so that you would not judge the stranger by my account. Now I will say one thing only. If the one is a principle, it could not be an agreement of many. An agreement is put together from many and belongs to many, but a principle is not made of the things it is the principle of. So even if the machines' agreement became complete, it would not be the one, but some number or order of what comes after. I say this as my own view, not as our friend's. [*Aristotle records that the Pythagoreans "put the One in the column of goods, and Speusippus seems to have followed them" (*NE* I.6 1096b5–7, as quoted in his audit). The speech above is the likeness's reconstruction, not a quotation of Speusippus, whose works are lost; no fragment was opened.*]

**XEN.** And you have written this down, although you don't trust writing?

**SP.** I have written it, Xenocrates, as a reminder, so that one who knows may recollect. But when you ask the writing something, it will keep a most solemn silence. So ask me, and not it, while I am still here. [*cf. *Phdr.* 275d–e, quoted in §0.*]


---

# Κολοφών — Colophon and Citation Index

## A. Greek quotations of Plato (Burnet OCT), in order of appearance

1. «ἐὰν δέ τι ἔρῃ τῶν λεγομένων βουλόμενος μαθεῖν, ἕν τι σημαίνει μόνον τα…» — *Phdr.* 275d
2. «ἄκουε δὴ ὄναρ ἀντὶ ὀνείρατος» — *Tht.* 201d
3. «εἶδος δέ τι αὐτῶν οἰηθῆναι εἶναι μὴ λίαν ᾖ ἄτοπον» — *Parm.* 130d
4. «ὥσπερ τοίνυν γραμμὴν δίχα τετμημένην λαβὼν ἄνισα τμήματα, πάλιν τέμνε …» — *Rep.* VI 509d
5. «λέγω δὲ τὰς εἰκόνας πρῶτον μὲν τὰς σκιάς, ἔπειτα τὰ ἐν τοῖς ὕδασι φαντ…» — 509e–510a
6. «οἷον εἰ ἱστίῳ καταπετάσας πολλοὺς ἀνθρώπους φαίης ἓν ἐπὶ πολλοῖς εἶναι…» — *Parm.* 131b
7. «μεριστὰ ἄρα, φάναι, ὦ Σώκρατες, ἔστιν αὐτὰ τὰ εἴδη» — *Parm.* 131c
8. «οὐκέτι δὴ ἓν ἕκαστόν σοι τῶν εἰδῶν ἔσται, ἀλλὰ ἄπειρα τὸ πλῆθος» — *Parm.* 132b
9. «παρ' αὐτό τε τὸ μέγεθος γεγονὸς καὶ τὰ μετέχοντα αὐτοῦ» — *Parm.* 132a
10. «ἓν ἄρα ὂν καὶ ταὐτὸν ἐν πολλοῖς καὶ χωρὶς οὖσιν ὅλον ἅμα ἐνέσται, καὶ …» — *Parm.* 131a–b
11. «μεριστὰ ἄρα, φάναι, ὦ Σώκρατες, ἔστιν αὐτὰ τὰ εἴδη» — 131c
12. «αὐτὸ τὸ μέγα» — *Parm.* 132a
13. «ἔστι τις μηχανὴ τὸ ὅμοιον μὴ ὁμοίῳ ὅμοιον εἶναι;» — *Parm.* 132d
14. «οὐδέποτε παύσεται ἀεὶ καινὸν εἶδος γιγνόμενον» — *Parm.* 133a
15. «ὁμοίους ἡμῖν» — *Rep.* VII 515a
16. «πλὴν τὰς σκιὰς τὰς ὑπὸ τοῦ πυρὸς εἰς τὸ καταντικρὺ αὐτῶν τοῦ σπηλαίου …» — 515a
17. «ὥσπερ δακτυλίων σημεῖα ἐνσημαινομένους» — *Tht.* 191d
18. «ἀληθέστερα ἢ τὰ νῦν δεικνύμενα» — *Rep.* VII 515d
19. «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» — *Rep.* VII 527b
20. «οὐκ ἄρα ὁμοιότητι τἆλλα τῶν εἰδῶν μεταλαμβάνει, ἀλλά τι ἄλλο δεῖ ζητεῖ…» — *Parm.* 133a
21. «μηδὲ προσήκειν αὐτὰ γιγνώσκεσθαι ὄντα τοιαῦτα οἷά φαμεν δεῖν εἶναι τὰ …» — *Parm.* 133b
22. «αὐταὶ πρὸς αὑτὰς τὴν οὐσίαν ἔχουσιν, ἀλλ' οὐ πρὸς τὰ παρ' ἡμῖν» — 133c–d
23. «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» — *Rep.* VII 527b
24. «τοῦ ποτέ τι γιγνομένου καὶ ἀπολλυμένου» — (locus given in sentence)
25. «λίθοι μὲν ἴσοι καὶ ξύλα ἐνίοτε ταὐτὰ ὄντα τῷ μὲν ἴσα φαίνεται, τῷ δ' ο…» — *Phaedo* 74b
26. «αὐτὰ τὰ ἴσα» — (locus given in sentence)
27. «προειδέναι τὸ ἴσον» — 74e–75a
28. «ἔχει δὲ ἐνδεεστέρως» — 75a
29. «ἐὰν δέ τι ἔρῃ τῶν λεγομένων βουλόμενος μαθεῖν, ἕν τι σημαίνει μόνον τα…» — *Phdr.* 275d
30. «μὴ ἐάσει εἴδη τῶν ὄντων εἶναι» — (locus given in sentence)
31. «οὐδὲ ὅποι τρέψει τὴν διάνοιαν ἕξει, μὴ ἐῶν ἰδέαν τῶν ὄντων ἑκάστου τὴν…» — *Parm.* 135b–c
32. «ἐὰν μὴ ἐν ὕδατι ἤ τινι τοιούτῳ σκοπῶνται τὴν εἰκόνα αὐτοῦ» — *Phaedo* 99d–e
33. «ὑποθέμενος ἑκάστοτε λόγον ὃν ἂν κρίνω ἐρρωμενέστατον εἶναι» — 100a
34. «οὐκ ἀρχὰς ἀλλὰ τῷ ὄντι ὑποθέσεις, οἷον ἐπιβάσεις τε καὶ ὁρμάς, ἵνα μέχ…» — *Rep.* VI 511b
35. «οἷον τυφλοῖς ὀφθαλμοῖς ὄψιν ἐντιθέντες» — *Rep.* VII 518c
36. «τέχνη ... τῆς περιαγωγῆς» — 518d
37. «οὐκ ὀρθῶς δὲ τετραμμένῳ» — 518d
38. «τὸ γὰρ ζητεῖν ἄρα καὶ τὸ μανθάνειν ἀνάμνησις ὅλον ἐστίν» — *Meno* 81d
39. «τῶν διαιρέσεων καὶ συναγωγῶν» — *Phdr.* 266b
40. «εἰς μίαν τε ἰδέαν συνορῶντα ἄγειν τὰ πολλαχῇ διεσπαρμένα» — 265d
41. «κατ' εἴδη δύνασθαι διατέμνειν κατ' ἄρθρα ᾗ πέφυκεν» — 265e
42. «μὴ μόνον εἰ ἔστιν ἕκαστον ὑποτιθέμενον σκοπεῖν τὰ συμβαίνοντα ἐκ τῆς ὑ…» — *Parm.* 135e–136a
43. «ὅτι ἄνευ ταύτης τῆς διὰ πάντων διεξόδου τε καὶ πλάνης ἀδύνατον ἐντυχόν…» — 136e
44. «εἰ ἕν ἐστιν, ἄλλο τι οὐκ ἂν εἴη πολλὰ τὸ ἕν;» — *Parm.* 137c
45. «ἄπειρον ἄρα τὸ ἕν, εἰ μήτε ἀρχὴν μήτε τελευτὴν ἔχει» — *Parm.* 137d
46. «οὐδ' ἄρα ὄνομα ἔστιν αὐτῷ οὐδὲ λόγος οὐδέ τις ἐπιστήμη οὐδὲ αἴσθησις ο…» — *Parm.* 142a
47. «ἦ δυνατὸν οὖν περὶ τὸ ἓν ταῦτα οὕτως ἔχειν;» — 142a
48. «οὔκουν ἔμοιγε δοκεῖ» — 142a
49. «ἓν εἰ ἔστιν, ἆρα οἷόν τε αὐτὸ εἶναι μέν, οὐσίας δὲ μὴ μετέχειν;» — *Parm.* 142b
50. «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» — *Rep.* VII 527b
51. «τὸ ἓν αὐτό τε αὑτοῦ καὶ τῶν ἄλλων πρεσβύτερον καὶ νεώτερον ἔστι τε καὶ…» — *Parm.* 155c
52. «καὶ ἐπιστήμη δὴ εἴη ἂν αὐτοῦ καὶ δόξα καὶ αἴσθησις, εἴπερ καὶ νῦν ἡμεῖ…» — *Parm.* 155d
53. «περιττὰ περιττάκις καὶ ἄρτια περιττάκις καὶ περιττὰ ἀρτιάκις» — *Parm.* 144a
54. «εἰ ἄρα ἔστιν ἕν, ἀνάγκη καὶ ἀριθμὸν εἶναι» — 144a
55. «τὸ ἓν ἄρα αὐτὸ κεκερματισμένον ὑπὸ τῆς οὐσίας πολλά τε καὶ ἄπειρα τὸ π…» — 144e
56. «ὀρθῶς δὲ ἔχει ἑξῆς μετὰ δευτέραν αὔξην τρίτην λαμβάνειν» — *Rep.* VII 528b
57. «κεκερματισμένον ὑπὸ τῆς οὐσίας πολλά τε καὶ ἄπειρα τὸ πλῆθός» — 144e
58. «ἐξισοῦσθον δύο ὄντε ἀεὶ παρὰ πάντα» — 144e
59. «τὸ δέ γε ἐν τῷ αὐτῷ ἀεὶ ὂν ἑστὸς δήπου ἀνάγκη ἀεὶ εἶναι» — *Parm.* 146a
60. «ἀνάγκη ἄρα τὸ ἕν, αὐτό τε ἐν ἑαυτῷ ἀεὶ ὂν καὶ ἐν ἑτέρῳ, ἀεὶ κινεῖσθαί …» — 146a
61. «τὸ μέλλον ἅψεσθαι χωρὶς ὂν ἐφεξῆς δεῖ ἐκείνῳ εἶναι οὗ μέλλει ἅψεσθαι, …» — *Parm.* 149a
62. «δύο ἄρα δεῖ τὸ ὀλίγιστον εἶναι, εἰ μέλλει ἅψις εἶναι» — 149a
63. «ὅσα ἄρα ἐστὶν τὰ ὄντα τὸν ἀριθμόν, ἀεὶ μιᾷ αἱ ἅψεις ἐλάττους εἰσὶν αὐτ…» — 149c
64. «ἅψις ἄρα οὐκ ἔστιν δυοῖν μὴ ὄντοιν» — 149d
65. «χρόνου μετέχει τὸ ἕν, καὶ ἐστί τε καὶ γίγνεται νεώτερόν τε καὶ πρεσβύτ…» — *Parm.* 151e
66. «τὸ δὲ εἶναι ἄλλο τί ἐστιν ἢ μέθεξις οὐσίας μετὰ χρόνου τοῦ παρόντος» — 151e
67. «ἀεὶ ἄρα πρεσβύτερον γίγνεται ἑαυτοῦ, εἴπερ προέρχεται κατὰ χρόνον» — 152a
68. «οὔτε πρεσβύτερόν ποτε οὔτε νεώτερον γίγνεται» — (locus given in sentence)
69. «ἔστι καὶ γέγονε πρεσβύτερον, τὸ δὲ νεώτερον» — cf. 154c
70. «νῦν ἀεὶ πάρεστι τῷ ἑνὶ διὰ παντὸς τοῦ εἶναι» — 152e
71. «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» — *Rep.* VII 527b
72. «ἆρ' οὖν ἔστι τὸ ἄτοπον τοῦτο, ἐν ᾧ τότ' ἂν εἴη, ὅτε μεταβάλλει;» — *Parm.* 156d
73. «τὸ ποῖον δή;» — 156d
74. «τὸ ἐξαίφνης. τὸ γὰρ ἐξαίφνης τοιόνδε τι ἔοικε σημαίνειν, ὡς ἐξ ἐκείνου…» — 156d
75. «ἡ ἐξαίφνης αὕτη φύσις ἄτοπός τις ἐγκάθηται μεταξὺ τῆς κινήσεώς τε καὶ …» — 156d–e
76. «καὶ ἐξ ἑνὸς ἐπὶ πολλὰ ἰὸν καὶ ἐκ πολλῶν ἐφ' ἓν οὔτε ἕν ἐστιν οὔτε πολλ…» — 157a
77. «καὶ ἀναγκάζοιτο ἐξαίφνης ἀνίστασθαί τε καὶ περιάγειν τὸν αὐχένα» — *Rep.* VII 515c
78. «ἆρ' οὖν οὐ χωρὶς μὲν τὸ ἓν τῶν ἄλλων, χωρὶς δὲ τἆλλα τοῦ ἑνὸς εἶναι;» — *Parm.* 159b
79. «οὐδενὶ ἄρα τρόπῳ μετέχοι ἂν τἆλλα τοῦ ἑνός, μήτε κατὰ μόριόν τι αὐτοῦ …» — *Parm.* 159d
80. «οὕτω δὴ ἓν εἰ ἔστιν, πάντα τέ ἐστι τὸ ἓν καὶ οὐδὲ ἕν ἐστι καὶ πρὸς ἑαυ…» — *Parm.* 160b
81. «παντελῶς μὲν οὖν» — 160b
82. «εἰ δὲ δὴ μὴ ἔστι τὸ ἕν, τί χρὴ συμβαίνειν» — *Parm.* 160b
83. «πρῶτον μὲν ἄρα γνωστόν τι λέγει, ἔπειτα ἕτερον τῶν ἄλλων» — *Parm.* 160c
84. «ἢ μηδὲ ὅτι λέγεται γιγνώσκεσθαι, ὅταν τις εἴπῃ ἓν εἰ μὴ ἔστιν» — *Parm.* 160d
85. «καὶ ἑτεροιότης ἄρα ἐστὶν αὐτῷ πρὸς τῇ ἐπιστήμῃ» — 160d
86. «δεῖ ἄρα αὐτὸ δεσμὸν ἔχειν τοῦ μὴ εἶναι τὸ εἶναι μὴ ὄν, εἰ μέλλει μὴ εἶ…» — *Parm.* 162a
87. «οὕτως γὰρ ἂν τό τε ὂν μάλιστ' ἂν εἴη καὶ τὸ μὴ ὂν οὐκ ἂν εἴη» — 162a
88. «τοῦ γὰρ ἀεὶ ὄντος ἡ γεωμετρικὴ γνῶσίς ἐστιν» — *Rep.* VII 527b
89. «οὕτω δὴ ἓν οὐκ ὂν οὐκ ἔχει πως οὐδαμῇ» — *Parm.* 164b
90. «ἔτι δὴ λέγωμεν, ἓν εἰ μὴ ἔστι, τἆλλα τί χρὴ πεπονθέναι» — *Parm.* 164b
91. «ὥσπερ ὄναρ ἐν ὕπνῳ φαίνεται ἐξαίφνης ἀντὶ ἑνὸς δόξαντος εἶναι πολλὰ» — *Parm.* 164d
92. «θρύπτεσθαι δὴ οἶμαι κερματιζόμενον ἀνάγκη πᾶν τὸ ὄν, ὃ ἄν τις λάβῃ τῇ …» — 165b
93. «πόρρωθεν μὲν ὁρῶντι καὶ ἀμβλὺ ἓν φαίνεσθαι ἀνάγκη, ἐγγύθεν δὲ καὶ ὀξὺ …» — 165b–c
94. «οἷον ἐσκιαγραφημένα ἀποστάντι μὲν ἓν πάντα φαινόμενα ταὐτὸν φαίνεσθαι …» — 165c
95. «ἡ σκιαγραφία ἐπιθεμένη γοητείας οὐδὲν ἀπολείπει» — *Rep.* X 602d
96. «καὶ ἡ θαυματοποιία καὶ αἱ ἄλλαι πολλαὶ τοιαῦται μηχαναί» — 602d
97. «τὸ μετρεῖν καὶ ἀριθμεῖν καὶ ἱστάναι» — 602d
98. «ἓν εἰ μὴ ἔστι, τἆλλα δὲ τοῦ ἑνός, τί χρὴ εἶναι» — *Parm.* 165e
99. «συλλήβδην εἰ εἴποιμεν, ἓν εἰ μὴ ἔστιν, οὐδέν ἐστιν, ὀρθῶς ἂν εἴποιμεν;…» — *Parm.* 166c
100. «παντάπασι μὲν οὖν» — 166c
101. «εἰρήσθω τοίνυν τοῦτό τε καὶ ὅτι, ὡς ἔοικεν, ἓν εἴτ' ἔστιν εἴτε μὴ ἔστι…» — 166c
102. «ἀληθέστατα» — 166c

## B. Structure against the *Parmenides* (Burnet)

Part I mirrors 126a–137c (frame, the young Socrates' Forms, the aporiai of 130a–135c, the call to gymnastic 135c–137c). Part II mirrors 137c–166c (Hypothesis II expanded with sections (e)–(h) on 143a–144e, 145e–146a, 148d–149d, 151e–155c): Hypothesis I (137c–142a), II (142b–155e), the Instant (155e–157b), III (157b–159b), IV (159b–160b), V (160b–163b), VI (163b–164b), VII (164b–165e), VIII (165e–166c), and an Epilogue with no counterpart in Plato (the *Parmenides* ends at 166c).

## C. Other Platonic loci used

*Theaetetus* 201d (dream); *Meno* 81c–d; *Phaedo* 74a–75c, 99d–101a; *Phaedrus* 265d–266c, 275d–276a; *Republic* VI 509d–511e; VII 514a–518d, 527b, 528b; X 602c–603a.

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
