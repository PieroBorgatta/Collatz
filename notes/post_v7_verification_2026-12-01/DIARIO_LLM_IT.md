# Diario LLM

## 2 dicembre 2026 — A1, riesecuzione dei controlli

Completata la tappa A1. I cinque comandi e le rispettive uscite sono in
`work/post_v7_verification_2026-12-01/rerun_A1.txt`. Tutti hanno restituito
codice 0. Il controllo delle matrici ha scritto il CSV rigenerato in un
nuovo file, `t10_critical_symbolic_edges_complete_A1.csv`, nella stessa
cartella del log. Il confronto con `cmp` ha confermato che i due CSV sono
identici byte per byte.

| Comando | Esito |
|---|---|
| `renewal_structure_check.py --T 12,14,16 --rule script75` | ρ riprodotto per tutti e tre i valori di (T), con conteggi terminali identici |
| `renewal_structure_check.py --T 16,18 --rule pure` | ρ ricalcolato pari a 0.030438 e 0.030742 |
| `renewal_series.py 400` | Serie troncata a (k = 394), valore 0.030795205 alla precisione stampata |
| `exact_phase_matrices.py --out …/t10_critical_symbolic_edges_complete_A1.csv` | `RESULT: PASS` |
| `lake env lean --threads=1 …/T10CriticalSymbolicComplete.lean` | Esito 0 in Lean 4.29.1 |

**Controllo finito eseguibile.** Per `script75`, i valori salvati e
ricalcolati coincidono alle sei cifre decimali stampate (0.029411,
0.030297, 0.030261). Un confronto supplementare chiamando la funzione
`run` per gli stessi tre casi ha dato scarti assoluti rispettivamente di
`1.32e-16`, `4.16e-17` e `3.47e-18`. Il controllo razionale conferma
la corrispondenza della matrice del bound `97/2000` con i dati archiviati
e ricostruisce 148 elementi nella matrice simbolica completa, di cui 100
presenti nel vecchio certificato.

**Lean verificato.** `T10CriticalSymbolicComplete.lean` certifica la
sub-stocasticità per righe e il bound `ρ ≤ 7/250` per la matrice finita
completa codificata nel file. Entrambe le dichiarazioni riportano soltanto
`propext`, `Classical.choice` e `Quot.sound`.

**Dimostrazione su carta.** Il Teorema 1 di `MARKOV_IT.md` resta da
sottoporre alla rilettura critica prevista in A2. Il prossimo passo è
verificare i sei passaggi e scrivere i controlli indipendenti in interi
esatti, nella prossima sessione. Per iniziare A2 basta proseguire con le
istruzioni attuali.

## 2 dicembre 2026 — A2, rilettura critica

Creati `REVIEW_MARKOV_IT.md` e `verification/check_markov_A2.py`.
Il comando `python3 -B notes/post_v7_verification_2026-12-01/verification/check_markov_A2.py`
ha dato `RESULT: PASS`. Il controllo finito ha ricostruito i cilindri
fino al tempo 10 e verificato l'aritmetica esatta del ritorno. La rilettura
su carta conferma il teorema per la regola pura e l'indipendenza rispetto
alle classi sorgente ammesse. La media del peso in bit usa tagli
diadici. L'affermazione di indipendenza dal parametro sorgente esatto
sarebbe falsa. Il controllo sulle classi e il prefisso contrattivo
di 103 giustificano il passaggio a tutti gli stati. Le congetture
pubblicate di v3 restano fuori dalla conclusione del teorema. Segue A3.

## 2 dicembre 2026 — A3, chiusura del capitolo spettrale

Creato `SPECTRAL_CLOSURE_EN.md` con le sette sezioni richieste. Ho
ricontrollato i numeri del replay A1 e riletto la riga `T=16, j=16`
del CSV di Fase 10 con `python3 -B` (uscita nel file
`work/post_v7_verification_2026-12-01/rerun_A3_sources.txt`). La
sezione presenta la dimostrazione su carta del rinnovo, il dominio
dei certificati finiti Lean e i due errata; non trasferisce il
risultato al puntuale o alle congetture pubblicate. Restano decisioni
editoriali la collocazione della sezione e del certificato. Segue B1.

## 2 dicembre 2026 — B1, somme di riga

Creati `lean/CollatzShadowing/LogFloor/Rows.lean` e
`verification/check_rows_B1.py`. Il controllo preliminare con
`python3 -B` ha verificato le ricorrenze nei 3, 9, 27 e 81 residui
alle profondità richieste con frazioni esatte e `z=1/2`.
`lake build CollatzShadowing.LogFloor.Rows` è riuscito. **Lean verificato**
per periodicità, annullamento, ricorrenze, profondità uno e confronto
geometrico su `ℝ≥0∞`, con soli assiomi standard e senza nuove ipotesi.
Segue B2.

## 2 dicembre 2026 — B2, operatore inverso

Creato `lean/CollatzShadowing/LogFloor/Operator.lean`.
`lake build CollatzShadowing.LogFloor.Operator` è riuscito.
**Lean verificato** per monotonia, minorazione di `K` con uno o due
termini e identificazione dei genitori della mappa di Syracuse.
Il collegamento affine riprende il lemma dell'audit e usa
`CollatzShadowing.CollatzBridge`. Restano da costruire i testimoni
della catena e da sommarne i contributi. Segue B3.

## 2 dicembre 2026 — B3, ostruzione finita tra due palle

Creato `lean/CollatzShadowing/LogFloor/Necessity.lean`.
`python3 -B notes/post_v7_log_floor_v8_audit_2026-11-24/verification/check_log_floor_chains.py`
ha verificato 25.600 catene e 96.000 righe a due genitori.
`lake build CollatzShadowing.LogFloor.Necessity` è riuscito.
**Lean verificato** per l'ineguaglianza (9) in forma finita, la
costruzione del bersaglio e delle sorgenti e i limiti di altezza.
I due esponenti con le congruenze prescritte sono parametri espliciti,
come previsto da B3. Il passaggio alla stima asintotica reale resta
a B8. Segue B4.

## 2 dicembre 2026 — B4, massimo condizionale

Creati `lean/CollatzShadowing/LogFloor/RowMaximum.lean` e
`verification/check_row_prefix_B4.py`. Il controllo preliminare con
`python3 -B` è riuscito alle lunghezze 0–4. La build
`lake build CollatzShadowing.LogFloor.RowMaximum` è riuscita con
soli assiomi standard. **Lean verificato**, assumendo `Gap z`,
per il massimo in −1, la disuguaglianza (5) e la maggiorazione (6)
con somma finita. I lemmi sui prefissi verificano ammissibilità
comune e congruenza degli estremi. `Gap (103/200)` rimane un
controllo finito eseguibile; le due verifiche Python indipendenti
sono in `work/post_v7_verification_2026-12-01/rerun_B5.txt`.
Segue B5.

## 2 dicembre 2026 — integrazione di B3, esistenza degli esponenti

Creato `lean/CollatzShadowing/LogFloor/PortalExponents.lean`.
`lake build CollatzShadowing.LogFloor.PortalExponents` è riuscito.
**Lean verificato** per il sollevamento binomiale delle potenze di
due modulo potenze di tre e per l'esistenza di entrambi gli esponenti
di (9), con valori maggiori di uno. La disuguaglianza finita di B3
può quindi essere applicata alle due classi unità arbitrarie.

## 2 dicembre 2026 — B5, aritmetica del certificato

Creati `GapCertificate.lean`, `GapReflectedData.lean` e
`verification/gen_reflected_gap_B5.py`. I due controlli Python
`check_direct_tilt.py` e `check_log_floor_independent.py` hanno
terminato con uscita 0 e riprodotto il margine
`199386467541/200000000000` e i 19.683 rappresentanti iniziali.
Questi restano **controlli finiti eseguibili** per la formula (3)
completa. `lake build CollatzShadowing.LogFloor.GapCertificate`
è riuscito. **Lean verificato** per il confronto razionale (4),
le disuguaglianze intere sulle 81 righe riflesse e sul
rappresentante quattro, il confronto di altezza con il minimo
rappresentante e il lemma di trasferimento della ricorrenza da una
famiglia di maggioranti. Restano aperti la verifica Lean
dell'intera tabella iniziale e il collegamento di tutte le
disuguaglianze con l'operatore riflesso infinito.

## 2 dicembre 2026 — necessità asintotica nel caso limitato

Creato `lean/CollatzShadowing/LogFloor/LogNecessity.lean`.
`lake build CollatzShadowing.LogFloor.LogNecessity` è riuscito con
soli assiomi standard. **Lean verificato** per l'implicazione
dalla disuguaglianza superarmonica e dal limite superiore in una
seconda palla a `ψ(t) = O(1/t)`. Il passaggio usa la catena
finita, gli esponenti già verificati e la monotonia della funzione
sul dominio logaritmico. Questo enunciato non dipende da `Gap`.
La sufficienza e il criterio con decadimento sono tappe distinte.

## 2 dicembre 2026 — B6, coda a bersaglio fissato

Creato `lean/CollatzShadowing/LogFloor/Tail.lean`.
`lake build CollatzShadowing.LogFloor.Tail` è riuscito con soli
assiomi standard. **Lean verificato** per l'espansione esatta
dell'iterata di `K` e per `K^k 1(y) ≤ (6k+2)y+1` per bersagli
dispari e primi a tre. Per i totali inferiori a `7k` il conteggio
usa l'iniettività delle parole verso le sorgenti positive e la
disuguaglianza fisica `3^k x ≤ 2^d y`, che dà già `6ky`.
Per i totali maggiori si usa la serie geometrica inclinata.
Segue B7.

## 2 dicembre 2026 — B7a–c, identità e stime lungo cammini

Creato `lean/CollatzShadowing/LogFloor/Green.lean`.
`lake build CollatzShadowing.LogFloor.Green` è riuscito.
**Lean verificato** per l'identità di primo passo della somma di
Green, la disuguaglianza superarmonica, la crescita logaritmica lungo
il cammino e la formula (8). Sono verificati anche le costanti reali
del tilt, le due somme geometriche della coda e il limite uniforme
della massa dei ritorni da una sorgente fissata lungo cammini affini.
Il passaggio dalle stime lungo cammini alla maggiorazione globale
della somma di Green è un'ulteriore verifica.

## 2 dicembre 2026 — integrazione della necessità con decadimento

`lake build CollatzShadowing.LogFloor.LogNecessity` ha verificato
anche il caso `ψ(t) = o(1/t)` quando il peso tende a zero sulla
palla bersaglio. Le due implicazioni condividono il controllo
discreto e il passaggio da `A+n·ln 3` ai tagli reali. **Lean
verificato** con soli assiomi standard, senza assumere `Gap`.

`lake build CollatzShadowing.LogFloor.GreenBounds` è riuscito.
**Lean verificato** per i maggioranti scalari iniziale, intermedio e
finale alla potenza critica, e per i maggioranti iniziale e
intermedio nell'intervallo di potenze del §3. La loro applicazione
alla somma di Green richiede la compilazione dei relativi moduli.

## 2 dicembre 2026 — B7, passaggio dai cammini alle somme di riga

`lake build CollatzShadowing.LogFloor.GreenPaths` è riuscito.
**Lean verificato** per la ricostruzione delle tracce in avanti dai
cammini inversi, lo sviluppo della massa a profondità fissata e
il passaggio dalla formula (8) alla stima di ogni termine della
serie di Green. Quest'ultima stima assume `Gap (103/200)` per
applicare la maggiorazione uniforme `5/3` delle somme di riga.

## 2 dicembre 2026 — B7d, maggiorazione uniforme 307

`lake build CollatzShadowing.LogFloor.CriticalBound` riuscito.
**Lean verificato** per `critical_green_lt_307`: per ogni bersaglio
dispari e primo con 3 la somma di Green del pavimento critico è
strettamente inferiore a 307, assumendo `Gap (103/200)`. Sono
verificate anche la stima reale per ogni profondità e la coda
geometrica per ogni ingresso dominato da 1. I tre enunciati usano
solo gli assiomi standard.

## 2 dicembre 2026 — B7e, intervallo di potenze

`lake build CollatzShadowing.LogFloor.GreenPower` riuscito.
**Lean verificato** per `power_green_bound`: nell'intervallo
`1 ≤ σ ≤ 17/16`, la somma di Green è maggiorata da
`C (1 + ln(y+1))^(1−σ)`, con `C` dipendente solo da `σ`.
L'enunciato assume `Gap (103/200)` e la verifica degli assiomi
ha riportato solo quelli standard.

## 2 dicembre 2026 — B5, griglia intera iniziale

Creato `verification/gen_grid_gap_B5.py`. Il generatore ha
ricontrollato la disuguaglianza a interi della ricorrenza su
88.572 residui cumulati nelle dieci profondità, senza violazioni.
La rigenerazione a profondità 10 ha prodotto un file identico
byte per byte al precedente. Questo è un **controllo finito
eseguibile** per la ricorrenza della griglia. Il collegamento
della griglia e del potenziale al certificato Lean è ancora aperto.

## 2 dicembre 2026 — sufficienza per il peso limitato

`lake build CollatzShadowing.LogFloor.BoundedSufficiency` riuscito.
**Lean verificato** per `critical_log_floor_bounded_sufficient`:
una funzione non negativa e non crescente di ordine `O(1/t)` è
dominata da un peso positivo, finito, limitato e superarmonico
su tutto il grafo degli interi unità dispari. Si assume
`Gap (103/200)`. La verifica usa solo gli assiomi standard.

## 2 dicembre 2026 — B5, trasferimento dal maggiorante di riga a Gap

`lake build CollatzShadowing.LogFloor.GapTransfer` riuscito.
**Lean verificato** per `critical_gap_of_head_and_tail`:
il limite iniziale `153/250` e la coda
`(1/40)(19/20)^j` sulla riga in `−4` implicano il
certificato richiesto. Gli assiomi riportati sono quelli standard.
Il lemma assume espressamente le due disuguaglianze di ingresso.

## 2 dicembre 2026 — B7f, caso con decadimento

`lake build CollatzShadowing.LogFloor.GreenDecay` riuscito.
**Lean verificato** per la stima dei contributi di una sorgente
dispari e di un insieme finito di sorgenti, per la linearità
positiva della somma di Green e per
`critical_log_floor_littleO_sufficient`. Un ingresso di ordine
`o(1/t)` produce un peso positivo, finito e superarmonico
che domina il pavimento e tende a zero lungo i bersagli unità.
La sufficienza assume `Gap (103/200)`. Gli assiomi riportati
sono quelli standard. Tutte le sottotappe B7a–f sono verificate.

## 2 dicembre 2026 — B8, assemblaggio condizionale

Creato `lean/CollatzShadowing/LogFloor/Main.lean`.
`lake build CollatzShadowing.LogFloor.Main` riuscito. **Lean
verificato** per `critical_log_floor_iff_of_gap` e
`critical_log_floor_decay_iff_of_gap` su due palle ternarie
unità arbitrarie. Il primo criterio è `O(1/t)` per un peso
limitato, il secondo è `o(1/t)` per un peso che tende a zero.
Entrambe le equivalenze sono **condizionali al certificato
numerico** `Gap (103/200)`. È anche verificata l'equazione
esatta del peso di Green con la stima superiore per ogni
`1 ≤ σ ≤ 17/16`. Gli assiomi riportati sono quelli standard.

## 2 dicembre 2026 — B5, ricorrenza riflessa e riduzione a (3)

`lake build CollatzShadowing.LogFloor.ReflectedRows` e
`lake build CollatzShadowing.LogFloor.GapTransfer` riusciti.
**Lean verificato** per la ricorrenza riflessa a tutte le
profondità positive, la stabilità del dominio, la coda
geometrica e `critical_gap_of_reflected`. Il lemma finale
deduce `Gap (103/200)` dalle quattro disuguaglianze (3) per
un potenziale dato. La verifica del potenziale specifico è
separata. Le dichiarazioni usano solo gli assiomi standard.

## 2 dicembre 2026 — B5, trasferimento della griglia e prova a blocchi

`lake env lean --threads=1 …/GridTransfer_draft.lean` e la
prova pilota `GridBlockPilot.lean` sono riuscite.
**Lean verificato** per la maggiorazione delle somme di riga
da una griglia di interi che soddisfa la ricorrenza, per la
riduzione dell'inizializzazione ai 19.683 minimi rappresentanti
e per le disuguaglianze finite della griglia fino alla profondità 5.
La prova pilota riporta il solo assioma `propext`.

Il controllo unico `GridBlockDepth10.lean` è stato interrotto
dopo otto minuti (codice 124). Le due implementazioni Python
restano verificate con aritmetica esatta. La compilazione a
blocchi e l'identificazione della griglia con il potenziale
sono lavori distinti.

## 2 dicembre 2026 — B5, seconda rappresentazione della griglia

`lake build CollatzShadowing.LogFloor.GridTransfer` riuscito
con soli assiomi standard. L'esperimento `GridPackedDepth8.lean`
con celle compattate si è fermato al limite di tre minuti
(codice 124). Le implementazioni e i log dei due tentativi
restano in `work/post_v7_verification_2026-12-01/`. Il
controllo completo della griglia nel kernel rimane **aperto**.

## 2 dicembre 2026 — B5, potenziale e stato finale

`lake build CollatzShadowing.LogFloor.GapPotential` riuscito.
**Lean verificato** per i limiti e la positività dei coefficienti,
la monotonia del potenziale in ciascuna classe modulo 81 e il
passaggio dalla disuguaglianza intera alla quarta alla
maggiorazione nel potenziale. Le dichiarazioni usano solo gli
assiomi standard.

**Aperto in Lean.** Per chiudere B5 occorre completare la
verifica della griglia fino a profondità 10, applicare le
stime iniziali alla tabella effettiva e ricavare le due
stime dell'operatore riflesso dalle tabelle e dalla coda degli
esponenti. Le tabelle complete sono state verificate da due
replay esatti indipendenti. B8 resta condizionale al certificato
numerico. Nessuna decisione editoriale è necessaria per
proseguire la verifica matematica.

## 2 dicembre 2026 — ripresa di B5, ricerca binaria nella griglia

Creato il generatore `verification/gen_tree_grid_B5.py`. Le
prove pilota con ricerca binaria, anche con sedici celle per
foglia, hanno verificato nel kernel 512 disuguaglianze alla
profondità 8. In ciascun caso il solo assioma riportato è
`propext`. Il tentativo con tutto l'albero non compattato è
stato interrotto per l'elevata pressione sulla memoria. La
verifica della variante compattata e il collegamento al
potenziale proseguono come prove distinte.

## 2 dicembre 2026 — B5, griglia sparsa completa e coda del potenziale

La griglia sparsa conserva 29.524 valori cumulati di classe 2.
Il valore di classe 0 è zero e quello di classe 1 usa la
moltiplicazione per il tilt e l'arrotondamento verso l'alto.
Il controllo Python della griglia espansa passa su 88.572
residui e 19.683 rappresentanti. Il limite razionale della
somma iniziale è `24469568829/40000000000`, con margine
`10431171/40000000000` rispetto a `153/250`.

**Lean verificato.** `lake env lean --threads=1
CollatzShadowing/LogFloor/CriticalTreeGridData.lean` ha
verificato tutti i blocchi della griglia fino a profondità 10,
la somma iniziale e le 19.683 disuguaglianze alla quarta.
Il solo assioma delle dichiarazioni aritmetiche è `propext`.
`lake build CollatzShadowing.LogFloor.SparseGrid` e
`lake build CollatzShadowing.LogFloor.ReflectedTailBound`
sono riusciti. Il primo trasferisce la ricorrenza della classe 2
a tutte le classi. Il secondo verifica la coda geometrica
dell'operatore a partire dall'esponente 81.

## 2 dicembre 2026 — B5, trasferimento delle due stime iniziali

`CriticalGridInitialization.lean` è stato verificato con
`lake env lean --threads=1`. I teoremi
`critical_initial_envelope` e `critical_head_mass` provano
rispettivamente `R₁₀(−n) ≤ V(n)` sul dominio riflesso e
`∑_{j=2}^{10} Rⱼ(−4) < 153/250`. Anche
`lake build CollatzShadowing.LogFloor.ReflectedRepresentatives`
è riuscito. Il modulo normalizza il termine per il potenziale
del bersaglio, trasferisce la stima ai minimi rappresentanti
modulo 243 e separa la testa finita dalla coda già verificata.
Tutti questi teoremi usano solo assiomi standard.

## 2 dicembre 2026 — B5, trasferimento delle 81 righe riflesse

`lake build CollatzShadowing.LogFloor.ReflectedFinite` è riuscito.
**Lean verificato** per la traduzione delle disuguaglianze alla
quarta nei termini normalizzati, la somma con denominatore comune,
la contrazione `T(V)(n) ≤ (19/20)·V(n)` su tutto il dominio
riflesso e il limite stretto `T(V)(4) < 1/40`. Le 81 righe e il
dato in 4 sono ricontrollati nel kernel con `decide +kernel`.
Le dichiarazioni riportano solo gli assiomi standard.

## 2 dicembre 2026 — B5 chiusa e criteri logaritmici certificati

`lake env lean --threads=1
CollatzShadowing/LogFloor/CertifiedGap.lean` è riuscito.
**Lean verificato** per `critical_gap : Gap (103/200)` e
per i due criteri con il certificato dimostrato,
`critical_log_floor_iff` e `critical_log_floor_decay_iff`.
La prova assembla le quattro stime di (3) con il confronto
razionale (4). I tre enunciati usano `propext`,
`Classical.choice` e `Quot.sound`. I teoremi condizionali
precedenti restano disponibili come versioni parametrizzate.

Verifica finale riprodotta con
`lake build CollatzShadowing.LogFloor.CertifiedGap` (esito
positivo, 3370 job). La build ha ricompilato i dati sparsi,
il trasferimento iniziale e il modulo conclusivo. Il
generatore con `--depth 10 --pack 16 --sparse --split 512`
ha riprodotto il sorgente della griglia byte per byte.
Lavoro concluso in locale.
