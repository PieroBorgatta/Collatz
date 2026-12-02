# Input esterni: che cosa regge su che cosa

1 dicembre 2026. Sintesi dell'inventario completo in
`EXTERNAL_INPUTS_FULL_EN.md` (50 input distinti, etichettati E1–E50, con
citazioni, percorsi e ricevute). Qui ci sono solo le conclusioni operative.

## 1. La risposta breve

- **Pubblicato (v1–v7, congelato).** Una sola catena logica dipende da un
  input non referato e non verificato in locale: v7 §4, l'input di densità
  logaritmica (E1), che poggia sul floor atomico uniforme (E2). La dipendenza
  è dichiarata nel testo. Tutti gli altri riferimenti a rStation in v7 sono
  attribuzioni o confini di letteratura: nessun teorema di v7 ne ha bisogno.
- **Note post-v7 (17–30 novembre, non pubblicate).** Poggiano su una decina
  di radici analitiche esterne, quasi tutte "lette sul testo primario" e non
  verificate.

## 2. Le radici, in ordine di quanto lavoro locale vi poggia

| Radice | Enunciato in breve | Fonte | Stato locale |
|---|---|---|---|
| A1 | floor atomico uniforme: `μ_n(r) ≥ c·3^{-n}` per ogni unità | El Jaouhari, Zenodo 23377671, Teor. A (da Tao, Prop. 1.14) | **replay Lean locale completo** (323/323 moduli, audit di sei root, 2 dicembre) |
| A2 | densità logaritmica inferiore dei bacini (E1) | Weaver, Paper 12 §2, da A1 | implicazione ridimostrata su carta (17 nov) e ricontrollata oggi |
| A3 | `π_a(x) ≥ c·x/a` con `c` assoluta | Wren, Paper 10 v3, Teor. 1; condizionale a (J) | solo lettura. La fonte stessa dice che nessuno l'ha verificata in Lean |
| A4 | mixing congiunto: (J); Paper 48 Teor. 6 e Lemma 7; Paper 37 Teor. 9 | Weaver, Wren | solo lettura |
| A5 | instradamento modulare lineare uniforme nella radice | Weaver–Wren, Paper 48 v2, Teor. 8 | solo lettura |
| A6 | sincronizzazione: Leen (assorbimento di coppie); Said Duran, Cor. C | Zenodo | Leen: ridimostrato su carta con costante esplicita; Said Duran: lettura statica |
| A7 | traccia canonica armonica e sue densità | Valbuena, Teor. 8, 14, 16 | solo lettura |
| A8 | leggi di passaggio e leggi limite | Leen (tre preprint), Shaik | solo lettura |
| A9 | atomi uniformi di primo approdo | Weaver, Paper 12, Teor. 14 | solo lettura |
| A10 | parole assorbenti lineari | Weaver, Paper 81, Teor. 1 | solo lettura; singole istanze rieseguite |
| A11 | densità positiva dei predecessori, per bersaglio | Mazur (ProofAtlas), Lean | **replay Lean locale completo** (399 moduli, settembre) |

Già interiorizzati dal progetto, con evidenza: A1 (replay del 2 dicembre); A11 e la forma di ordine 6
del mixing di Tao; l'implicazione A1 ⇒ A2; il packing di Valbuena (E15); i
bound reciproci (Lean proprio); il certificato Mahler–Weaver (E25); la parola
di Mahler (E26); le righe di Krasikov–Lagarias (E31); l'assorbimento di
coppie di Leen (E12); il filtro a semi finiti da Tao Prop. 1.11 (E5).

## 3. Che cosa ho potuto fare oggi e che cosa no

Fatto (dettagli in `VERIFICHE_IT.md`):

- E1: implicazione ricontrollata a mano e con un controllo esatto eseguibile;
- E25: induzione ricontrollata a mano; numeri riprodotti con codice
  indipendente; i quattro script del progetto rieseguiti;
- E26: certificato rieseguito;
- E2: replay Lean completato (323 moduli) e audit degli assiomi passato.

Non fatto, e perché: A3–A10 sono teoremi analitici interi di altri autori
(mixing di Fourier gerarchico, leggi limite, costruzioni di blocchi
selezionati). Ridimostrarli da capo equivale a rifare quegli articoli. Una
verifica seria richiede, per ciascuno, o un artefatto Lean da riprodurre o
una lettura riga per riga dedicata. Non li ho dichiarati verificati.

Ho provato a cercare una dimostrazione elementare per A5 nella forma debole
che serve davvero alla nota sul bacino: *da ogni radice unità `x`, per ogni
`k` e ogni classe unità `a mod 3^k`, esiste una parola inversa legale di
valutazione totale `≤ C(k+1)` la cui sorgente sta in quella classe*. Il
conteggio la permette (servono `2^{Ck} ≥ 3^k` parole) e un passo solo copre
ogni classe, ma al costo di un esponente fino a `2·3^k`. Con esponenti
limitati il problema diventa un ricoprimento: nella coordinata
`s = log_4(3z+1)` i fratelli `z, 4z+1, 16z+5, …` sono traslazioni di interi
consecutivi, e ogni passo perde una cifra 3-adica; il controllo su una cifra
finale richiede precisione crescente sui passi precedenti. Non ho trovato una
struttura triangolare che chiuda l'argomento senza equidistribuzione. Resta
un input esterno.

## 4. Priorità di verifica che propongo

1. **A1 (fatto il 2 dicembre).** Era l'unica radice che tocca il
   pubblicato; sostiene anche la serie sulle tracce del 22–24 novembre. Ora
   è "verificato qui" nel senso del §6, con i limiti scritti in
   `VERIFICHE_IT.md` §4. Passo facoltativo: estenderlo a `CheckMainTheorems.lean`
   dello stesso repository copre anche E3 (densità di Haar, soglia di
   integrabilità) e i teoremi di conteggio.
2. **A5 e A4 (Paper 48).** Servono al corollario sul bacino candidato per
   v8. Finché non sono verificati, v8 dovrebbe enunciare come teorema solo il
   criterio sul grafo completo (dimostrato in locale) e dare l'estensione al
   bacino come corollario condizionale, con l'ipotesi scritta per esteso.
3. **A3 (Paper 10).** Usato per dire che l'allocazione protetta di v7 è già
   esclusa. Da trattare come condizionale a (J).
4. **A7–A10.** Sostengono note di ricerca, non testi in uscita. Verificarli
   solo se uno di quei risultati entra in un manoscritto.

## 5. Incoerenze di formulazione da correggere prima di v8

Non sono errori matematici: sono punti in cui lo stesso risultato è chiamato
"input esterno" in un file e "disponibile", "dimostrato" o "risolto in
letteratura" in un altro. Per un progetto il cui valore è la distinzione dei
livelli di evidenza, contano.

1. Paper 48 Teor. 8 e Paper 81: "is available", "already solved in the
   literature" (v7, `lean/STATUS.md`) contro "external analytic input" (note
   del 24 novembre). v7 è congelato; in v8 usare la seconda formulazione.
2. Decadimento degli antenati / non atomicità: "already available" (v7,
   STATUS) contro "remain external analytic claims" (nota del 17 novembre).
3. Floor atomico enunciato senza condizionale in quattro note del 24
   novembre ("the uniform atom theorem gives α_*>0", "El Jaouhari
   establishes…"). Il replay è ora chiuso: in v8 si può scrivere "teorema
   esterno con dimostrazione Lean riprodotta in locale", citando la
   ricevuta. Non "dimostrato dal progetto".
4. Il bound di Wren: "external" in una nota, "already proved" in un'altra e
   nell'articolo rStation 220 v2. La fonte è condizionale a (J).
5. L'artefatto di Mazur è stato riprodotto per intero a settembre, ma le
   note di novembre lo descrivono come non compilato e non rimandano a quel
   replay. È l'incoerenza opposta: qui il progetto si sottovaluta.
6. "Unconditionally" in `post_v7_research_2026-11-24_r4/README_EN.md`
   significa "senza assumere un'orbita illimitata", ma la dimostrazione
   importa Paper 12 e Paper 37. Serve un'altra parola.
7. Risultati interiorizzati ancora etichettati come esterni (assorbimento di
   Leen, packing di Valbuena).
8. Versioni delle fonti che cambiano fra un file e l'altro (Paper 9 v1/v2,
   Paper 200 v1/v2, Shaik, Leen "Brownian motion").
9. L'indice `C_sources.json` non ha voci per cinque paper rStation citati
   in v7 (10, 81, 21, 9, 152).

## 6. Una regola pratica per le prossime note

Tre etichette, sempre le stesse, accanto a ogni risultato esterno usato come
premessa:

- **verificato qui** — ridimostrato su carta con controllo, oppure artefatto
  Lean riprodotto per intero, con la ricevuta;
- **letto** — enunciato e schema di dimostrazione controllati sul testo, nulla
  di più;
- **citato** — solo attribuzione, nessun teorema locale ne dipende.

Un teorema locale eredita l'etichetta più debole fra le sue premesse.
