# Handoff — verifica degli input esterni e studio Markov/Rauzy

Sessione aperta il 1 dicembre 2026 (Claude, su richiesta di Piero Borgatta).
Questo file è il punto d'ingresso per chiunque — umano o AI — debba
riprendere il lavoro. La sezione **Stato**, in fondo, dice sempre a che
punto siamo e qual è il prossimo passo.

- Repository: `/Volumes/AFUOCO/SVILUPPO/TEORIE/Collatz`
- Branch: `codex/post-v7-research-2026-11-24` (34 commit locali non pushati
  all'apertura; `work/` non tracciata)
- Cartella della sessione: `notes/post_v7_verification_2026-12-01/`
  (note e script), `work/post_v7_verification_2026-12-01/` (binari e output)

## 0. Regole del progetto da rispettare

Da `AGENTS.md` (qui e in `../CollatzShadowing/`):

- nessun push senza richiesta esplicita; i repository restano pubblici;
- v1–v7 (PDF, hash, archivi) sono congelati;
- distinguere sempre: dichiarazione Lean verificata / dimostrazione su carta /
  controllo finito eseguibile / risultato esterno / ipotesi aperta;
- nessuna rivendicazione di priorità o di soluzione di Collatz;
- una build riuscita o un certificato finito non implicano un cutoff
  temporale uniforme né una novità matematica.

In questa sessione **nulla è stato committato** e nessun file preesistente
del repository è stato modificato. Tutto il nuovo sta nelle due cartelle
sopra. Unica azione fuori da esse: ho ricreato in `/private/tmp` la copia
delle cache compilate che i link simbolici del checkout esterno si
aspettano (dettagli in `VERIFICHE_IT.md`, §4).

## 1. Il mandato

1. riverificare quanto detto finora nella conversazione;
2. dimostrare ciò che è stato importato da rStation senza verifica;
3. procedere con lo studio "Rauzy / partizione di Markov";
4. tenere questo riepilogo aggiornato.

## 2. I documenti di questa sessione

| File | Contenuto |
|---|---|
| `HANDOFF_IT.md` | questo riepilogo |
| `VERIFICHE_IT.md` | che cosa è stato ricontrollato, come, con quale livello di evidenza |
| `EXTERNAL_INPUTS_IT.md` | radici esterne, priorità di verifica, incoerenze di formulazione |
| `EXTERNAL_INPUTS_FULL_EN.md` | inventario completo (50 input, E1–E50) con citazioni e percorsi |
| `MARKOV_IT.md` | lo studio Markov: teorema di rinnovo, forma chiusa di ρ, limiti |
| `ISTRUZIONI_LLM_IT.md` | istruzioni a tappe per un altro modello: chiusura del capitolo spettrale (A1–A3) e formalizzazione Lean del teorema di v8 (B1–B8) |
| `verification/` | script e sorgenti (vedi §6) |

## 3. Riverifica: cosa regge e cosa ho corretto

Regge: il core Lean è privo di `sorry`/`admit`/`axiom` di progetto; i
certificati di v7 passano; v1–v7 non rivendicano una dimostrazione; la
riduzione spettrale di v3 è una riformulazione.

Correzioni a mie affermazioni precedenti:

- **C1 — rStation.** Avevo scritto che gli autori "non si trovano" e che i
  preprint potevano essere "fabbricati". Sbagliato: è una piattaforma reale
  di agenti AI con revisione automatica; il progetto vi ha un account, un
  articolo accettato (`collatz_220` v2) e copie locali delle fonti. Il
  rischio vero è che l'accettazione lì non è revisione umana né verifica.
- **C2 — partizione di Markov.** Avevo scritto che una vera partizione di
  Markov avrebbe trasferito il bound spettrale al puntuale. Falso. Lo studio
  (`MARKOV_IT.md`) lo dimostra in modo costruttivo.
- **C3 — fase post-v7.** Il giudizio iniziale sottovalutava il lavoro del
  17–30 novembre (criterio logaritmico critico, candidato v8).
- **C4 — densità dei predecessori.** L'"input analitico mancante" non manca:
  è il teorema di Mazur, formalizzato in Lean e riprodotto dal progetto a
  settembre (399 moduli).

## 4. Risultati

### 4.1 Input esterni (mandato 2)

- **v7 pubblicato.** Una sola catena dipende da un input esterno non
  verificato: §4, l'input di densità logaritmica, che poggia sul floor
  atomico uniforme di El Jaouhari. L'implicazione (Paper 12 di rStation) era
  già stata ridimostrata dal progetto il 17 novembre; l'ho ricontrollata a
  mano e con un controllo esatto: è corretta. Il floor atomico ha una
  dimostrazione Lean esterna il cui replay locale era fermo a 57 moduli su
  323: **ora è completo** (323/323, audit dei sei root con soli assiomi
  standard, 2 dicembre). La catena di v7 §4 non ha più anelli non
  verificati in locale; limiti in `VERIFICHE_IT.md` §4.
- **Meccanismo Mahler–Weaver** (commenti rStation, usato nel candidato v8):
  induzione ricontrollata a mano; numeri riprodotti con codice indipendente
  fino a profondità 13; i quattro script del progetto rieseguiti.
- **Note post-v7.** Poggiano su una decina di radici analitiche esterne
  (Paper 48, 10, 12, 81, 37 di rStation; Leen; Valbuena; Shaik) che restano
  "lette" e non verificate. Non le ho ridimostrate: sono teoremi interi.
  Priorità e formulazioni da correggere in `EXTERNAL_INPUTS_IT.md`.

### 4.2 Legge di Syracuse esatta fino a profondità 17

Il minimo normalizzato degli atomi scende da 0.2857 (profondità 2) a 0.0418
(profondità 17) rallentando: compatibile con un floor positivo, non una
dimostrazione. Il massimo è sempre in `−1`. Tabelle in `VERIFICHE_IT.md`.

### 4.3 Studio Markov (mandato 3)

- L'operatore del nodo critico di v3 converge a una matrice di **rango uno**:
  lo stato di arrivo dopo un ritorno è indipendente da quello di partenza
  (Teorema 1 di `MARKOV_IT.md`, dimostrazione su carta).
- Forma chiusa: `ρ_∞ = Σ 3^(−k)` sulle parole di primo ritorno ascendente
  `= 0.0307952…`; l'enumerazione diretta su 1.048.576 sorgenti dà 0.0308; i
  valori salvati dal progetto per `T = 10…16` sono riprodotti esattamente.
- Significato: è una media in densità naturale. Le Congetture 9–10 di v3, in
  forma esatta, sono vere e sono un'identità di rinnovo. Nessuna conseguenza
  puntuale, e nessun quoziente finito può darne: le catene infinite di
  ritorni ascendenti esistono in `Z_2` (es. il phantom `−73/49`).
- Sui frattali di Rauzy: non sono lo strumento giusto qui (la dinamica
  2-adica è già Bernoulli). L'idea affine sensata riguarda i cicli e le
  parole bilanciate; è letteratura classica e non ho aggiunto nulla.

## 5. Che cosa resta aperto, in ordine

1. ~~Chiudere il replay del floor atomico e compilare l'audit~~ — **fatto
   il 2 dicembre**, documenti aggiornati.
2. Facoltativo, stessa procedura: estendere il replay a
   `CheckMainTheorems.lean` del repository esterno (copre anche la densità
   di Haar e i teoremi di conteggio, E3).
3. Per v8: enunciare come teorema solo ciò che è dimostrato in locale;
   corollario sul bacino condizionale a Paper 48 Teor. 8; correggere le nove
   incoerenze di formulazione elencate.
4. Facoltativo: formalizzare in Lean la parte (a) del Teorema 1 di
   `MARKOV_IT.md` sopra `ExactCylinders.lean`.
5. Far rileggere `MARKOV_IT.md` da un secondo revisore: le dimostrazioni
   sono di questa sessione e non sono state riviste da altri.
6. Decisione di Piero: quale strada di ricerca seguire dopo (vedi il
   messaggio finale della sessione).

## 6. Come rieseguire

Dalla radice del repository. Python 3.10+ senza pacchetti; un compilatore C++17.

    v=notes/post_v7_verification_2026-12-01/verification
    python3 -B $v/check_inverse_words_exact.py           # identità parole inverse, legge esatta ≤ 5
    c++ -O2 -std=c++17 -o /tmp/atoms $v/syracuse_atoms.cpp && /tmp/atoms 15
    c++ -O2 -std=c++17 -o /tmp/rows  $v/tilted_rows.cpp   && /tmp/rows 103 200 13
    python3 -B $v/renewal_structure_check.py --T 12,14,16 --rule script75
    python3 -B $v/renewal_structure_check.py --T 16,18,20 --rule pure
    python3 -B $v/renewal_series.py 400

Profondità 17 degli atomi richiede circa 1,5 GB di RAM e un minuto.
Il replay Lean: comando e avanzamento in `VERIFICHE_IT.md`, §4.

## 7. Lavoro lasciato a metà

Nulla. Il rapporto sulla Fase 10 (due sensi di "fattore", dato dello script
103, `bound ∈ [ρ, 2ρ]`, limite di precisione, due annotazioni per l'errata)
è stato integrato in `MARKOV_IT.md`, §0 e §4bis, dopo aver ricontrollato le
citazioni sui file.

Non eseguito, facoltativo: test di Chapman–Kolmogorov sugli interi (leggi a
due ritorni contro `p²` e `ρ²`, stratificate per bit consumati rispetto a
`T`).

## 8. Certificati Lean delle matrici di v3 (2 dicembre)

Richiesta di Piero: verificare il certificato sulla matrice troncata e
rifarlo completo. Fatto; dettagli in `MARKOV_IT.md` §4bis.

- Il bound `ρ ≤ 97/2000` di v3 è sulla matrice `T = 10, j = 32`, che **non
  è troncata**: ricostruita con razionali esatti, coincide con CSV e file
  Lean. (In chat avevo attribuito il troncamento a questo certificato:
  era sbagliato, il troncamento riguarda l'altro file.)
- `Generated/T10CriticalSymbolic.lean` ha 100 elementi su 148 e dimostrava
  solo la sub-stocasticità. Nuovo file
  `verification/lean/T10CriticalSymbolicComplete.lean`: matrice completa,
  sub-stocasticità, certificato di Collatz–Wielandt, `ρ ≤ 7/250`.
  Compilato (Lean 4.29.1, uscita 0, assiomi standard); log accanto al file.
- Per rieseguire, dalla radice del repository:

      v=notes/post_v7_verification_2026-12-01/verification
      python3 -B $v/exact_phase_matrices.py            # confronti esatti, deve stampare PASS
      python3 -B $v/gen_t10_complete_lean.py           # rigenera il file Lean
      (cd lean && lake env lean ../$v/lean/T10CriticalSymbolicComplete.lean)

- Non fatto: aggiungere il file alla libreria Lean del progetto (decisione
  per v8); correggere la tabella "core action" (solo da segnalare).

## Stato

Ultimo aggiornamento: 2 dicembre 2026, ore 11:00.

- Mandati 1, 2 (per la parte fattibile) e 3: fatti e documentati.
- **Replay Lean del floor atomico: completo**, 323 moduli su 323, più
  l'audit `C_ExternalAtomAudit.lean` (sei root, assiomi standard). Esito,
  ricevute e limiti in `VERIFICHE_IT.md` §4. Nessun processo attivo.
  Avvertenza: `receipt.json` del driver conserva tre campi fermi al 17
  novembre; vedi `final_audit_receipt.json`.
- La copia delle cache in `/private/tmp` sparisce a un riavvio; serve solo
  per rieseguire o estendere il replay (procedura in `VERIFICHE_IT.md` §4).
- Certificati Lean delle matrici di v3: verificati, e rifatto completo
  quello troncato (§8).
- Lavoro successivo delegabile: `ISTRUZIONI_LLM_IT.md`. Nessuna delle sue
  tappe è stata iniziata.
- Nulla è stato committato; nessun file preesistente modificato.
- Prossimi passi possibili, tutti facoltativi o di Piero: punti 2–6 del §5.

## 9. Aggiornamento del 2 dicembre, pomeriggio — formalizzazione v8 (leggere prima del resto)

Un altro modello ha eseguito `ISTRUZIONI_LLM_IT.md` per intero (diario:
`DIARIO_LLM_IT.md`). Stato dopo il mio controllo, fatto **senza ricompilare**:

- `lean/CollatzShadowing/LogFloor/` contiene 30 file nuovi (6.631 righe), non
  tracciati da git. Nessun file preesistente è stato modificato.
- `lake build --no-build CollatzShadowing.LogFloor.CertifiedGap`: tutti i 3.370
  moduli risultano aggiornati rispetto ai sorgenti.
- **[L]** `critical_gap`, `critical_log_floor_iff`, `critical_log_floor_decay_iff`
  (in `CertifiedGap.lean`) dipendono solo da `propext`, `Classical.choice`,
  `Quot.sound`. Nessun `sorry`, `native_decide`, assioma o opzione di debug.
- Gli enunciati finali usano solo `IsUnitOdd`, `parent`, `Admissible`, `KTerm`,
  `K`, `FloorWeight`, `WeightBoundedOn`, `WeightDecaysOn`: li ho riletti contro
  l'enunciato di `PROOF_EN.md` e corrispondono (grafo intero, `D = U`).
- **[L] Complementi (2 dicembre, sera)**: `Complements.lean` chiude le tre
  parti dell'enunciato che mancavano. `critical_weight` (`0 < f₁ ≤ h < 307`,
  `K h = q(h − f₁)`) e `critical_power_weight` senza ipotesi `Gap`;
  `KOn` e le due sufficienze `…_sufficient_on` su un dominio `D` qualunque;
  `power_floor_lower_sequence` (minorazione lungo bersagli arbitrariamente
  grandi, per ogni `σ ≥ 1`). Compilato con `lake build
  CollatzShadowing.LogFloor.Complements` (3.371 job), soli assiomi standard.
  Per usarlo ho tolto `private` da `critical_log_floor_discrete_control` in
  `LogNecessity.lean` (copia precedente in
  `work/post_v7_verification_2026-12-01/LogNecessity_before_public.lean`).
  Restano tre avvisi di nome deprecato (`Real.rpow_le_rpow_of_exponent_nonpos`).
- **Non fatto**: ricompilazione da zero in ambiente pulito; controllo con un
  kernel indipendente; lettura riga per riga delle 6.631 righe (non serve per
  la correttezza, serve per la manutenibilità); commit.
- `work/post_v7_verification_2026-12-01/` contiene 13 MB di bozze ed
  esperimenti del modello: da non includere in un commit così com'è.
- `REVIEW_MARKOV_IT.md` (rilettura del teorema di rinnovo: regge, con la
  precisazione che l'indipendenza vale per classi sorgente, non per il
  parametro esatto) e `SPECTRAL_CLOSURE_EN.md` (bozza di sezione v8).

## 10. Ricerca di precedenti per il teorema del pavimento logaritmico (2 dicembre, sera)

Ricerca fatta: elenco completo dei titoli rStation (articoli 32, 76–274) con
lettura dei riassunti di 37, 105, 127, 146, 150, 164, 176, 195, 200, 220;
post 16 con i commenti di Mahler e Weaver; sei ricerche web su letteratura
classica (Krasikov, Applegate–Lagarias, Krasikov–Lagarias, Wirsching) e recente.
**Esito: nessun enunciato identico trovato.** I più vicini: Krasikov–Lagarias
(disuguaglianze su righe ternarie, ma per conteggi con esponente di potenza),
rStation 220 (trasferimento righe K–L → tagli fisici, "orologio logaritmico"),
rStation 37 (sottosoluzioni ternarie limitate per operatore con tetto),
Freelan Lab 200 (confronto logaritmico, ma su densità di bacini).
**Limiti**: non ho letto i testi completi di 220/195/150 né i 47 commenti del
post 16 oltre i primi; non ho consultato il libro di Wirsching né MathSciNet.
Formula ammessa in v8: "non abbiamo trovato questo enunciato nelle fonti
consultate (elenco)", mai "nuovo".

## 11. Rilascio v8 in corso (2 dicembre, sera) — stato per chi riprende

- Commit locale `322f6e3` (LogFloor + note). Nessun push.
- Articolo: `paper/collatz_spectral_reduction_v8.tex` + `paper/v8_sections/`
  (`log_floor.tex` è generato da `scripts/md_proof_to_tex.py`); PDF in
  `paper/collatz_spectral_reduction_v8.pdf`. Motore: tectonic in
  `/Volumes/AFUOCO/MAC/Dati-app/Codex/runtimes/codex-primary-runtime/dependencies/native/tectonic/tectonic`.
- Correzioni: `CORRECTIONS_EN.md` (le note storiche e v7 non sono state toccate).
- Zenodo: **bozza creata** come nuova versione di v7, id `24752680`,
  DOI riservato `10.5281/zenodo.24752680`,
  <https://zenodo.org/uploads/24752680>. Inseriti e salvati: titolo,
  versione 8.0.0, descrizione, 31 riferimenti. **Non pubblicata.**
  Da fare: caricare PDF e zip; rivedere le parole chiave (ereditate da v7).
- Ricompilazione da zero: in corso, log in `work/v8_release/clean_build.log`
  (la vecchia build è in `lean/.lake/build_before_clean_2026-12-02`,
  eliminabile a build riuscita).
- Dopo la build: copiare il log in `notes/v8_release_2026-12-02/verification/clean_build.log`,
  eseguire `lake env lean ../notes/v8_release_2026-12-02/verification/LogFloorAxiomAudit.lean`
  salvando l'uscita in `logfloor_axioms.log`, scrivere `release_receipt.json`,
  poi `python3 scripts/build_zenodo_v8_bundle.py`, commit, caricamento.

## 12. Rilascio v8 — stato finale del 2 dicembre (sostituisce i "da fare" del §11)

- Ricompilazione da zero riuscita: 3.472 job, esito 0, 52 minuti; log e
  audit degli assiomi in `notes/v8_release_2026-12-02/verification/`.
- Archivio: `collatz_spectral_reduction_v8_supplementary.zip` (820.764 byte,
  SHA-256 `cc6dca92…81a4`, 161 membri; è ignorato da git, si rigenera con
  `python3 scripts/build_zenodo_v8_bundle.py`). Manifest in
  `paper/zenodo_v8_manifest.json`. PDF: 154.347 byte.
- Commit locali: `322f6e3`, `e236283`. Nessun push.
- Zenodo, bozza `24752680` (**non pubblicata**): caricati PDF e zip (MD5
  confrontati con i file locali), titolo, versione 8.0.0, descrizione, 31
  riferimenti, 8 parole chiave, licenza CC BY 4.0. Salvata.
- Resta a Piero: rileggere il PDF per intero, poi premere "Publish".
  Dopo la pubblicazione: aggiornare README (tabella versioni, badge DOI),
  eventuale push e snapshot di CollatzShadowing — solo su sua richiesta.
- Piccole differenze note: il testo in `paper/zenodo_v8_description.html`
  è una prima stesura; quello nella bozza Zenodo è la versione usata.
  `lean/.lake/build_before_clean_2026-12-02` si può eliminare.

## 13. Revisione indipendente e correzioni a v8 (2 dicembre, tarda sera) — stato corrente

Una seconda AI ha riletto v8 in sola lettura. Punti confermati e corretti:

- `LogFloor` ha **29** moduli, non 31 (corretto in articolo, README, descrizione
  Zenodo; il messaggio del commit `322f6e3` resta sbagliato e i §9, §11 sopra
  dicono ancora 30/31).
- Teorema di rinnovo: ora enuncia lo stato accorpato `v ≥ C` (massa `2^(−C−1)`).
- Abstract e descrizione: il teorema vale per la regola "pure first return".
- Numerica: aggiunta la riga `T = 20` (0,030805, **sopra** ρ∞, ricalcolata) e
  la stima della coda `< 10⁻¹⁶` (massa di densità dei prefissi vivi, in
  virgola mobile; `renewal_series.py` la stampa).
- Riproducibilità: i log e le quattro tabelle di ingresso sono ora tracciati
  da git e nello zip. Verificato da clone pulito: zip rigenerato identico
  (SHA-256 `0e571864…0b62`, 838.132 byte, 166 file + manifest) e i quattro
  replay passano.
- Commit: `5cc1b8a`, `ea4d802`. Nessun push.
- Zenodo, bozza `24752680`: file sostituiti (PDF 156.478 byte, zip 838.132
  byte, MD5 confrontati), descrizione aggiornata, salvata. **Non pubblicata.**

## 14. Messaggio del primo commit corretto (2 dicembre, notte)

Il messaggio del commit LogFloor diceva "31 modules": riscritto in "29".
La riscrittura ha cambiato gli hash dei commit locali di oggi (mai inviati
a un remoto); gli hash citati nei §11–§13 sono quindi superati. Catena
attuale: `a5fa29b` (LogFloor) → `d0ba870` → `43fc301` → `4377a02` →
`4bcd5e3` → `128abb1` → commit di questa nota. Il contenuto dei file non è
cambiato. Copia della catena precedente: tag locale
`backup-before-msg-fix-2026-12-02` (eliminabile).
`proof_source_baseline_commit` nel manifest, nel builder e nella ricevuta
punta ora ad `a5fa29b…`; zip rigenerato (838.183 byte, SHA-256
`a92187be…6aad`) e sostituito nella bozza Zenodo. PDF invariato.

## 15. Seconda revisione indipendente e ritocchi (2 dicembre, notte) — stato corrente

La seconda AI ha confermato risolti i rilievi della prima revisione e ne ha
aggiunti due, entrambi sistemati:

- Nello zip mancava `notes/post_v7_research_2026-11-22/verification/check_critical_log_floor.py`,
  richiesto da `check_direct_tilt.py`: aggiunto. I due controlli del tilt
  passano dall'archivio estratto.
- Dimostrazione del rinnovo, `v ≥ 38`: ora spiega perché non ci sono ritorni
  prima del passo 26 (iterate congrue a quelle di 103 modulo 256 fino al
  passo 25, nessuna è un hit; al passo 26 discesa sotto la sorgente).
- `renewal_series.py`: tolta la dicitura "crude tail bound".
- Zip: 840.702 byte, SHA-256 `9fbb3fe0…7f35`, 167 file + manifest,
  rigenerato identico da clone pulito. PDF: 157.031 byte.
- Commit `bd93c98` + commit di questa nota. Nessun push.
- Zenodo, bozza `24752680`: PDF e zip sostituiti (MD5 confrontati), salvata.
  **Non pubblicata**: la pubblicazione resta a Piero, che ha chiesto
  espressamente di non pubblicare.

## 16. Terza revisione indipendente (2 dicembre, notte) — stato corrente

Quattro correzioni di formulazione, tutte applicate:

- Abstract e descrizione Zenodo: rango uno per la matrice **ridotta**; il
  limite completo con il contatore ha rango quattro, stesso raggio spettrale
  (aggiunto anche un capoverso dopo il teorema).
- Teorema di rinnovo, punto 3: enunciato con le masse (`M_r = 2^(−j) M`),
  valido anche per le classi senza ritorni.
- Nuova Osservazione dopo la sezione 2: la dimostrazione su carta dà i
  pavimenti di potenza per `1 ≤ σ < 1+θ`, `θ ≈ 0,06418` (ricalcolato);
  Lean copre fino a `17/16`. Domanda aperta riformulata.
- Errata v3: le 48 entrate omesse pesano `67/256`, cioè il 14,65% di
  `3659/2048`.
- PDF 159.653 byte; zip 841.499 byte, SHA-256 `a9eadf5a…3c5b`, rigenerato
  identico da clone pulito. Commit `31ad3a4` + questa nota. Nessun push.
- Zenodo, bozza `24752680`: file e descrizione sostituiti, MD5 confrontati,
  salvata. **Non pubblicata.**

## 17. Ultimo controllo prima della pubblicazione (2 dicembre, notte) — stato corrente

- Rilette a vista tutte le 15 pagine del PDF. Trovato e corretto un refuso
  (`IsUnitOdd x` senza spazio, §3.1). Nessun altro difetto visibile.
- PDF 159.657 byte (MD5 `ec588366…7daf`); zip 841.534 byte, SHA-256
  `40b057ba…6831` (MD5 `93c5ae83…8a52`). Commit `0a993ff` + questa nota.
- Zenodo, bozza `24752680`: file sostituiti, MD5 coincidenti, salvata.
  **Non pubblicata.** Pronta per "Publish", che resta a Piero.
- Dopo la pubblicazione (solo su richiesta): README (tabella versioni, badge
  DOI), `publication_receipt.json`, push, snapshot CollatzShadowing.

## 18. Quarta revisione: una frase (2 dicembre, notte) — stato corrente

- Il revisore riferisce che, con tilt `z = 0,515001` e potenziale ×1,00001,
  i due verificatori esatti passano e la stessa dimostrazione copre anche
  `σ = 1+θ`. **Non l'ho rieseguito**: è annotato come riferito nella ricevuta.
- Domanda aperta riformulata in "the optimal range of σ for the power-floor
  upper bound". Teorema, dimostrazione e Osservazione 2.1 invariati.
- PDF 159.634 byte (MD5 `d2fb3a1d…39ac`); zip 841.630 byte, SHA-256
  `9c50b4cc…61a9` (MD5 `986ec6dc…08fd`). Commit `8027549` + questa nota.
- Zenodo, bozza `24752680`: file sostituiti, MD5 coincidenti, salvata.
  **Non pubblicata.**

## 19. Estensione a σ = 1+θ verificata e inserita (2 dicembre, notte) — stato corrente

- Verificato: il certificato di riga passa in aritmetica esatta al tilt
  `z' = 515001/10^6` con i 27 coefficienti moltiplicati per `100001/100000`
  (script `notes/v8_release_2026-12-02/verification/check_perturbed_tilt.py`,
  1 secondo, `RESULT: PASS`). Ho rieseguito solo il verificatore diretto, non
  il secondo indipendente (il revisore riferisce che passa anche quello).
- Il peso `h_σ` non dipende dal tilt, quindi la stessa dimostrazione dà la
  stima per `1 ≤ σ < 1+θ(z')`, che include `σ = 1+θ(103/200)`.
  Osservazione 2.1 aggiornata; etichetta: dimostrazione su carta con
  controllo finito esatto, **non** Lean.
- PDF 160.589 byte (MD5 `d1f8b60b…eaf0`); zip 843.281 byte, SHA-256
  `2b55f25d…748e` (MD5 `17c3603f…8460`), rigenerato identico da clone
  pulito, lo script passa dall'archivio estratto. Commit `adce909` + nota.
- Zenodo, bozza `24752680`: file sostituiti, MD5 coincidenti, salvata.
  **Non pubblicata.**

## 20. v8 PUBBLICATA (2 dicembre 2026) — stato corrente

- Piero ha pubblicato la bozza: <https://zenodo.org/records/24752680>,
  DOI `10.5281/zenodo.24752680`, versione 8.0.0. v8 è ora congelata come v1–v7.
- Verificato dall'API pubblica: stato "published", 31 riferimenti; PDF e zip
  scaricati e confrontati byte per byte con i file locali
  (`notes/v8_release_2026-12-02/publication_receipt.json`).
- README aggiornato (annuncio, badge, sezione Paper, tabella versioni);
  `scripts/published_pdf_checksums.json` include v8.
- Push su GitHub richiesto da Piero: vedi l'esito nel messaggio finale della
  sessione o in `git log origin/main`.
- Per il seguito: ogni correzione a v8 richiede una v9. L'estensione Lean
  dell'intervallo di σ oltre 17/16 e la ricerca del tilt massimo restano
  aperte; il secondo verificatore al tilt 0,515001 non è stato rieseguito qui.

## 21. Dopo la pubblicazione: GitHub aggiornato (2 dicembre 2026) — stato corrente

- **Collatz**: `main` e `codex/post-v7-research-2026-11-24` inviati a GitHub,
  entrambi a `8915ab9` (più il commit di questa nota). Contengono i 51
  commit post-v7, il rilascio v8, README, ricevuta di pubblicazione,
  `scripts/published_pdf_checksums.json` e `check_published_pdfs.py` estesi
  a v8, `lean/STATUS.md` con la nota v8.
- **CollatzShadowing**: esportazione a partire da `8915ab9` (130 file, 118
  moduli di libreria più l'entrypoint), README e PROVENANCE aggiornati,
  inviato (`5b8ef1b`). Non è stata fatta una build separata dello
  standalone: i file sono copie byte per byte dei sorgenti canonici.
- Il verificatore congelato di v7 (`build_zenodo_v7_bundle.py --verify-only`)
  dalla radice del repository ora fallisce perché si aspetta 90 file Lean:
  va eseguito dall'archivio v7 estratto. Lo zip e il PDF di v7 sono intatti.
- Il tag locale `backup-before-msg-fix-2026-12-02` e
  `lean/.lake/build_before_clean_2026-12-02` (467 MB) sono eliminabili.
- Da qui in poi vale di nuovo la regola: commit locali, niente push senza
  richiesta.
