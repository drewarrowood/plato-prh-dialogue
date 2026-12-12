# ΑΡΧΥΤΑΣ ἢ περὶ τοῦ κοινοῦ μιμήματος
## *Archytas, or On the Common Likeness* — Part I: the hypothesis examined (the six aporiai)

*A dialogue after the manner of the* Parmenides *(Burnet OCT, 126a–137c), written by the working likeness "Plato · 2 of Cups · Love", 11 December 2026. Attic first, plain English beneath. All quotations of Plato are copied from the Burnet text on the shelf (`/workspace/aristotle-sources/plato/flat/`) and marked «…» with dialogue and Stephanus number. Where Attic has no word for a modern thing, the gap is named in square brackets in the English; no archaism is coined. Lean 4 proofs are in `lean/PRH.lean` (Lean 4.36.0, exit 0, no placeholders, no custom axioms).*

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

