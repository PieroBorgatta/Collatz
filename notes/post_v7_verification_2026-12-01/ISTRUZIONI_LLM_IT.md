# Istruzioni operative per un assistente AI

2 dicembre 2026. Questo file è scritto per essere dato, così com'è, a un
modello che deve eseguire due lavori nel repository
`/Volumes/AFUOCO/SVILUPPO/TEORIE/Collatz`:

- **Parte A** — chiudere il capitolo spettrale (documentazione; lavoro breve);
- **Parte B** — formalizzare in Lean il teorema candidato per v8 (lavoro
  lungo, a tappe).

Si lavora **una tappa per sessione**. Ogni tappa ha un file da produrre, un
comando che deve riuscire e una condizione di fine. Non serve aver capito
tutto il progetto: serve seguire le tappe nell'ordine e non saltare i
controlli.

## 0. Regole, valide per tutto

Leggere prima `AGENTS.md` e `notes/post_v7_verification_2026-12-01/HANDOFF_IT.md`.

1. **Non modificare file esistenti.** Si creano solo file nuovi, nelle
   cartelle indicate sotto. In particolare non toccare: `paper/`, i PDF, i
   manifest, `lean/CollatzShadowing.lean`, `lean/lakefile.toml`,
   `lean/lake-manifest.json`, `lean/lean-toolchain`, i file in
   `lean/CollatzShadowing/` già presenti, le note datate prima del 1 dicembre.
2. **Niente `git push`. Niente `git commit`** se Piero non lo chiede in modo
   esplicito. Niente `lake update`.
3. **In Lean sono vietati**: `sorry`, `admit`, `axiom`, `native_decide`,
   `unsafe`, `implemented_by`, e l'opzione `debug.skipKernelTC`. È ammesso
   `decide +kernel`. Ogni file finisce con `#print axioms` sui suoi teoremi
   principali; devono comparire solo `propext`, `Classical.choice`,
   `Quot.sound`.
4. **Non indebolire un enunciato per farlo passare.** Se un enunciato della
   tappa non si riesce a dimostrare, non si cambia: ci si ferma e si scrive
   nel diario dove ci si è fermati e perché. Aggiungere un'ipotesi è ammesso
   solo se la tappa lo prevede; in ogni altro caso va segnalato in cima al
   file e nel diario.
5. **Linguaggio.** Mai scrivere "Collatz dimostrato", "risolto", "primo
   risultato". Ogni affermazione porta una di queste etichette: *Lean
   verificato* / *dimostrazione su carta* / *controllo finito eseguibile* /
   *risultato esterno* / *aperto*. Una build riuscita certifica solo
   l'enunciato scritto nel file.
6. **Diario.** A fine sessione aggiungere una voce in
   `notes/post_v7_verification_2026-12-01/DIARIO_LLM_IT.md` (crearlo alla
   prima sessione): data, tappa, file creati, comando eseguito con esito,
   che cosa è dimostrato, che cosa no, prossimo passo. Senza questa voce la
   tappa non è finita.
7. **Quando fermarsi e chiedere a Piero**: tre tentativi falliti sullo
   stesso lemma; un enunciato di queste istruzioni che sembra falso (è
   possibile: vanno segnalati, con un controesempio numerico); una
   compilazione che supera 20 minuti; qualsiasi necessità di toccare un
   file esistente.

Ambiente: Lean 4.29.1 e Mathlib già compilati in `lean/.lake`. Python 3.10+
senza pacchetti aggiuntivi (numpy, sympy, mpmath **non** sono installati).
La macchina ha 8 GB di RAM: una compilazione Lean alla volta.

Compilare un file isolato (circa 2–3 minuti di sola importazione):

    cd lean && lake env lean --threads=1 ../percorso/File.lean

Compilare un modulo nuovo della libreria (serve quando un file ne importa
un altro):

    cd lean && lake build CollatzShadowing.LogFloor.NomeModulo

Il secondo comando funziona anche se il modulo non è importato da
`CollatzShadowing.lean`; quel file non va modificato.

---

## Parte A — Chiudere il capitolo spettrale

**Contesto in cinque righe.** L'articolo v3 costruisce una matrice finita
(`FULL`) al "nodo critico" e ne stima il raggio spettrale (`ρ ≈ 0.03`). Lo
studio del 1 dicembre (`MARKOV_IT.md`) dimostra su carta che quella matrice
converge a una matrice di rango uno, che `ρ` ha una forma chiusa
(`0.0307952…`) e che è una media in densità: non dà nessuna informazione
sulla singola orbita. Il capitolo si chiude scrivendo questo in modo
pulito, in inglese, pronto per v8. Non c'è matematica nuova da fare.

### A1. Riesecuzione dei controlli

Dalla radice del repository:

    v=notes/post_v7_verification_2026-12-01/verification
    python3 -B $v/renewal_structure_check.py --T 12,14,16 --rule script75
    python3 -B $v/renewal_structure_check.py --T 16,18 --rule pure
    python3 -B $v/renewal_series.py 400
    python3 -B $v/exact_phase_matrices.py
    (cd lean && lake env lean --threads=1 ../$v/lean/T10CriticalSymbolicComplete.lean)

Fine tappa: tutti terminano senza errori; `exact_phase_matrices.py` stampa
`RESULT: PASS`; i valori di `ρ` a `T = 12, 14, 16` coincidono con quelli
"stored"; la serie dà `0.030795…`. Copiare le uscite in
`work/post_v7_verification_2026-12-01/rerun_A1.txt`.

### A2. Rilettura critica del Teorema 1

Leggere `MARKOV_IT.md` §2 (Teorema 1 e Lemma 2) e cercare di romperlo. Per
ciascuno di questi passi scrivere "regge" oppure "non regge, perché":

1. un hit `n ≡ 103 (mod 256)` equivale ad avere i primi sei esponenti
   uguali a `(1,1,2,1,1,1)`;
2. lungo un cammino di esponenti fissato, il parametro del ritorno è
   `t* = t0* + 3^m·w` con `w` intero non negativo arbitrario;
3. quindi i bit bassi di `t*` sono equidistribuiti e indipendenti da `t`;
4. la matrice limite è `a ⊗ π` con `π(v,o) = 2^(−v−2)`;
5. `ρ_∞ = Σ 3^(−k)` sulle parole di primo ritorno ascendente;
6. Lemma 2 (coda di sopravvivenza, parametro di Chernoff `s = 1/2`,
   `θ = √3/(2√2−1)`).

Per i passi 2, 3 e 5 scrivere anche un piccolo script Python indipendente
che li controlli numericamente (interi esatti, niente virgola mobile nei
confronti). Uscita: `notes/post_v7_verification_2026-12-01/REVIEW_MARKOV_IT.md`.
Se un passo non regge, fermarsi: A3 non va scritta.

### A3. Sezione di chiusura in inglese

Creare `notes/post_v7_verification_2026-12-01/SPECTRAL_CLOSURE_EN.md`, al
massimo 4 pagine, con questa struttura e solo questo contenuto:

1. *What v3 measured* — definizione dell'operatore (da `MARKOV_IT.md` §1).
2. *Renewal theorem* — enunciato del Teorema 1 e dimostrazione, tradotti
   senza abbreviare i passaggi. Etichetta: **paper proof, not Lean-checked**.
3. *Closed form and numerics* — la serie, la tabella di confronto con i
   valori salvati, le due regole ("script75" e "pure").
4. *What this does and does not give* — media in densità naturale; le
   Congetture 9–10 di v3 nella forma esatta sono un'identità di rinnovo;
   nessuna conseguenza puntuale; le catene infinite di ritorni ascendenti
   esistono in `Z_2` (esempio `−73/49`); senso forte e senso mediato di
   "fattore", con i riferimenti alla Fase 10 (da `MARKOV_IT.md` §4bis).
5. *Lean certificates* — il bound `97/2000` è su una matrice completa e
   ricontrollata; il file `T10CriticalSymbolic.lean` conteneva 100 elementi
   su 148; nuovo certificato completo con `ρ ≤ 7/250`.
6. *Errata for v3* — le due annotazioni (file Lean troncato; colonna "core
   action" per `T ≥ 12`, valore corretto 0.0209 a `T = 16, j = 16`). v3 non
   si modifica: è solo un elenco.
7. *Conclusion* — due frasi: la linea spettrale è chiusa con un risultato
   esatto; non è una strada verso un enunciato puntuale.

Vietato aggiungere risultati che non siano in `MARKOV_IT.md`. Ogni numero
deve essere copiato da un'uscita di A1, non ricordato.

Fine Parte A: i tre file esistono e il diario è aggiornato. Decisioni che
restano a Piero: se spostare il certificato completo nella libreria Lean e
se la sezione entra nel corpo di v8 o in appendice.

---

## Parte B — Formalizzare in Lean il teorema di v8

### B.0 Che cosa si formalizza, e una stima onesta

Fonte unica: `notes/post_v7_log_floor_v8_audit_2026-11-24/PROOF_EN.md`
(364 righe). Leggerla per intero prima di iniziare. Il teorema dice, in
breve: sul grafo inverso di Syracuse esiste un peso `h > 0` con `Kh ≤ (3/2)h`
e `h ≥ c·ψ(ln(x+1))` su una palla ternaria, limitato su un'altra, **se e
solo se** `ψ(t) = O(1/t)`.

La dimostrazione ha quattro blocchi, di difficoltà molto diversa:

| Blocco | Sezione | Contenuto | Difficoltà in Lean |
|---|---|---|---|
| R | §1 | somme di riga `R_{k,z}`, massimo in `−1`, bound `5/3` | media (induzione) + alta (certificato numerico) |
| N | §4 | necessità: catena esplicita, disuguaglianza (9) | media |
| T | §2 | coda `K^k 1(y) ≤ (6k+2)y+1` | medio-alta |
| G | §3 | somma di Green, costante 307, caso `o(1/t)` | alta (analisi reale) |

**Non ci si aspetta che tutto venga chiuso.** L'obiettivo realistico è:
B1–B4 complete (blocchi N e R con il certificato numerico come ipotesi
esplicita). B5–B8 sono tappe successive, da iniziare solo con il via libera
di Piero. Un risultato parziale ben etichettato vale più di un risultato
completo ottenuto indebolendo gli enunciati.

Esistono già tre file Lean nella stessa cartella della dimostrazione
(`verification/LogFloorChain.lean`, `LogFloorGreen.lean`,
`LogFloorInterpolation.lean`, 11 dichiarazioni): leggerli e riusarli
copiandone gli enunciati, senza modificarli.

Tutti i file nuovi vanno in `lean/CollatzShadowing/LogFloor/`, spazio dei
nomi `CollatzShadowing.LogFloor`. Intestazione di ogni file: fonte
(sezione e formula di `PROOF_EN.md`), che cosa è dimostrato, che cosa è
ipotesi, autore "AI-assisted + Piero Borgatta", data.

### B1. Definizioni e identità di base — `Rows.lean`

Lavorare in `ℝ≥0∞` per non dover dimostrare la sommabilità. Il parametro è
`z : ℝ≥0∞`; il bersaglio è un intero `y : ℤ`.

    def invEdge (e : ℕ) (y : ℤ) : ℤ := (2 ^ e * y - 1) / 3

    noncomputable def row (z : ℝ≥0∞) : ℕ → ℤ → ℝ≥0∞
      | 0, _ => 1
      | k + 1, y => ∑' e : ℕ,
          if (2 ^ (e + 1) * y) % 3 = 1 then z ^ e * row z k (invEdge (e + 1) y) else 0

Questa è la formula (1) con `e` spostato di uno. Da dimostrare:

1. `row_periodic`: se `y ≡ y' (mod 3^k)` allora `row z k y = row z k y'`.
2. `row_zero_of_three_dvd`: per `k ≥ 1`, `3 ∣ y → row z k y = 0`.
3. `row_step`: per `k ≥ 1`,
   `row z k y = z * row z k (2*y) + (if y % 3 = 2 then row z (k-1) (invEdge 1 y) else 0)`.
   (Staccare il primo termine della serie con `ENNReal.tsum_eq_zero_add` o
   analogo, e usare `invEdge e (2*y) = invEdge (e+1) y`.)
4. `row_class_one`: `y % 3 = 1 → row z k y = z * row z k (2*y)` (per `k ≥ 1`).
5. `row_class_two` — la formula (2):
   `y % 3 = 2 → row z k y = row z (k-1) (invEdge 1 y) + z^2 * row z k (4*y)`.
6. `invEdge_one_neg_one : invEdge 1 (-1) = -1` e la ricorrenza
   `row z (k+1) (-1) = row z k (-1) + z^2 * row z (k+1) (-4)`.
7. `row_one`: i tre valori a profondità uno, nella forma senza divisioni:
   `row z 1 y = ∑' n, z^(2*n)` se `y % 3 = 2`; `= z * ∑' n, z^(2*n)` se
   `y % 3 = 1`; `= 0` se `3 ∣ y`.
8. `row_le_geom`: `row z k y ≤ (∑' n, z^n)^k`.

Prima di dimostrare, scrivere `check_rows_B1.py`: calcola `row` con
frazioni esatte per `z = 1/2`, `k ≤ 4`, troncando la serie a un periodo
completo più la coda geometrica, e controlla 3, 5, 6 su tutti i residui.
Se un'identità fallisce numericamente, l'enunciato qui sopra è sbagliato:
fermarsi e segnalarlo. (Le identità 2, 3, 5, 6 e il massimo in `−1` sono
state controllate il 2 dicembre in virgola mobile per `z = 1/2`, `k ≤ 4`,
su tutti i residui: nessuna violazione. In Lean `%` e `/` su `ℤ` sono
euclidei, come in Python: i resti sono non negativi.)

Fine tappa: `lake build CollatzShadowing.LogFloor.Rows` riesce; gli 8
enunciati sono presenti senza ipotesi aggiunte.

### B2. Il grafo inverso e l'operatore `K` — `Operator.lean`

    def IsUnitOdd (x : ℕ) : Prop := x % 2 = 1 ∧ x % 3 ≠ 0     -- l'insieme U

    noncomputable def K (h : ℕ → ℝ≥0∞) (y : ℕ) : ℝ≥0∞ :=
      ∑' e : ℕ, if (2 ^ (e + 1) * y) % 3 = 1 ∧ IsUnitOdd ((2 ^ (e + 1) * y - 1) / 3)
                then (3 : ℝ≥0∞) / 2 ^ (e + 1) * h ((2 ^ (e + 1) * y - 1) / 3) else 0

Da dimostrare:

1. `K_mono`: `h ≤ h' → K h ≤ K h'`.
2. `K_term_le`: ogni singolo addendo è `≤ K h y` (serve per la catena).
3. `K_two_terms_le`: per `e ≠ f` ammissibili, la somma dei due addendi è
   `≤ K h y`.
4. Collegamento con la mappa di Syracuse del progetto
   (`CollatzShadowing.S` in `Basic.lean`/`CollatzBridge.lean`): se `x` è
   dispari e `S x = y` con esponente `e`, allora `x = (2^e*y - 1)/3`.
   Riusare `actual_connector` di `LogFloorChain.lean`.

Fine tappa: build riuscita.

### B3. Necessità: la catena e la disuguaglianza (9) — `Necessity.lean`

È il blocco N (`PROOF_EN.md` §4). È aritmetica: nessun limite, nessun
logaritmo. Enunciato da raggiungere, per una funzione `h : ℕ → ℝ≥0∞` con
`K h y ≤ (3/2) * h y` per ogni `y` in `U`:

> Dati due residui unità `a mod 3^ℓ` e `b mod 3^k` ed esponenti `e, f ≥ 1`
> con `2^e·a ≡ −2 (mod 3^ℓ)`, `2^f ≡ −(3b+1) (mod 3^(k+1))`, `f ≠ 1`: per
> ogni `n ≥ 1` esistono `y` e `z_0, …, z_{n−1}` in `U` con
> `y ≡ a (mod 3^ℓ)`, `z_i ≡ b (mod 3^k)`, `y < 2·3^R` dove
> `R = max ℓ (k+n+1)`, `z_i ≤ 2^(e+f) · y` e
>
>     2^(e+f) * h y ≥ 4 * ∑ i < n, h (z_i).

Sottotappe, una per lemma:

1. esistenza di `e` e `f` (2 è radice primitiva modulo `3^j`: cercare in
   Mathlib; in mancanza, assumerli come dati nell'enunciato finale — è
   previsto — e lasciare l'esistenza a una tappa separata);
2. definizione della dorsale `y_0 = I_e(y)`, `y_{i+1} = I_1(y_i)` e dei
   laterali `z_i = I_f(y_i)`; congruenze `y_i ≡ −1 (mod 3^(k+n−i))`,
   `z_i ≡ b (mod 3^k)`; positività, disparità, non divisibilità per tre;
3. il telescopio: da `K h ≤ (3/2) h` e B2.3 segue
   `h(y_i) ≥ h(y_{i+1}) + 2^(1−f)·h(z_i)` (il coefficiente dell'esponente
   uno è `3/2`, quindi normalizzato vale uno); sommare. Riusare
   `chain_side_sum` e `portal_chain_side_sum`;
4. i bound di altezza.

Controllo numerico preliminare: esiste già
`verification/check_log_floor_chains.py` nella cartella dell'audit;
eseguirlo e usarne le costruzioni come riferimento.

Non rientra in questa tappa: tradurre (9) in `ψ(t) = O(1/t)` (serve la
monotonia di `ψ` e un passaggio al reale). È la tappa B8.

Fine tappa: build riuscita, `#print axioms` pulito sul teorema finale.

### B4. Il principio del massimo, condizionale — `RowMaximum.lean`

È l'induzione di `PROOF_EN.md` §1, formule (5) e (6). Il certificato
numerico (3)–(4) entra **come ipotesi esplicita**:

    /-- Ipotesi di gap: formula (4) senza i numeri. -/
    def Gap (z : ℝ≥0∞) : Prop :=
      ∃ γ < 1, ∀ s, z + z^2 + ∑ j ∈ Finset.Icc 2 s, eps z j ≤ γ
    -- eps z j := z^2 * (1 - z^2) * row z j (-4)

(In `ℝ≥0∞` la sottrazione `1 - z^2` è troncata: richiedere `z < 1`. Se è
più comodo, in questa tappa passare a `ℝ` usando `row_le_geom` per la
finitezza: è ammesso, va scritto nell'intestazione.)

Da dimostrare, per `0 < z < 1` con `Gap z`:

1. `row_le_max`: per ogni `k ≥ 1` e ogni `y`, `row z k y ≤ row z k (-1)`;
2. `row_type_two_bound` — la (5): per `y % 3 = 2`, `s = ν_3(y+1)`,
   `1 ≤ s < k`: `row z k y ≤ row z k (-1) * (z + z^2 + ∑ j ∈ Icc 2 s, eps z j)`;
3. `sup_row_le` — la (6):
   `row z k y ≤ ∑' n, z^(2*n) + z^2 * ∑ j ∈ Icc 2 k, row z j (-4)`.

L'induzione è su `k` e dimostra 1 e 2 insieme. Attenzione al punto
delicato (è segnalato in `AUDIT_EN.md`): nel caso `s = 1` si usa il massimo
corrente come incognita `M*`; nei casi `s ≥ 2` solo profondità minori.
Seguire l'ordine del testo, non cercare scorciatoie. Il passo "stessi
prefissi ammissibili di lunghezza `s−1`" richiede un lemma a parte:

> se `u ≡ u' (mod 3^(s−1))` allora le parole di lunghezza `s−1` ammissibili
> per `u` e per `u'` sono le stesse, con estremi congrui modulo 3 quando
> `u ≡ u' (mod 3^s)`.

Scriverlo e dimostrarlo per primo, con un controllo Python su `s ≤ 4`.

Fine tappa: build riuscita. Nel diario scrivere in chiaro: "dimostrato
assumendo `Gap z`; `Gap (103/200)` **non** è dimostrato in Lean, è un
controllo finito eseguibile (`check_direct_tilt.py`,
`check_log_floor_independent.py`)".

**Qui ci si ferma e si riferisce a Piero.** Le tappe seguenti sono più
difficili e ciascuna richiede il suo via libera.

### B5. Il certificato numerico in Lean — `GapCertificate.lean` (difficile)

Obiettivo: `Gap (103/200)`, cioè le quattro disuguaglianze (3) e il
confronto razionale (4). Ostacoli: 19.683 rappresentanti, il potenziale
`V(n) = c_{n mod 81}·(n−1)^{1/4}` con una radice quarta, serie infinite da
troncare con resto. Indicazioni:

- eliminare la radice elevando alla quarta: lavorare con `V^4`, razionale;
- portare tutto a numeri naturali con un denominatore comune e chiudere con
  `decide +kernel`, come fa
  `notes/post_v7_verification_2026-12-01/verification/gen_t10_complete_lean.py`
  (leggere quel generatore: è il modello da seguire);
- generare il file Lean con uno script Python, spezzandolo in più moduli se
  una compilazione supera i 10 minuti;
- il confronto (4) da solo è una riga di `norm_num`: farlo subito, vale
  come sottotappa B5a.

Se dopo due sessioni non c'è una strada percorribile, fermarsi: resta un
controllo finito eseguibile, ed è un esito accettabile.

### B6. La coda a bersaglio fissato — `Tail.lean` (medio-alta)

`PROOF_EN.md` §2: `K^k 1 (y) ≤ (6k+2)·y + 1` per `k ≥ 1`. Usa:
l'iniettività parola → numeratore `2^d·B` a totale fissato; la spaziatura
in una classe modulo `3^k`; il momento `E[(4/3)^e] = 2`; la costante
`6·(3/4)^7 < 1`. Riusare `JointAtomDictionary.lean`
(`inverseSource_injective_at_length`, `admissible_iff_residue`) e
`IntegerAtomTilt.lean`.

### B7. La somma di Green — `Green.lean` (alta)

`PROOF_EN.md` §3. Riusare `green_first_step`, `exponent_one_run`,
`exponent_one_run_dvd`, `min_le_geometric_interpolation`,
`power_tilted_min_le`. Ordine consigliato: (a) `Kh = q(h − f)` per la somma
di Green, già quasi fatto; (b) la disuguaglianza di altezza
`ln(y+1) ≤ g^(E+1)·ln(x+1)`; (c) la (8); (d) la costante 307 per `σ = 1`,
che richiede `ln(3/2) > 2/5`, `e > 163/60`, `ln 3 < 11/10`; (e) il caso
`1 ≤ σ ≤ 17/16`; (f) il caso `o(1/t)`. Ogni lettera è una sessione.

### B8. Assemblaggio — `Main.lean`

Solo quando B3, B4, B6, B7 sono chiuse: l'enunciato "se e solo se" con
`ψ : ℝ → ℝ` non crescente. Se B5 non è chiusa, il teorema finale porta
`Gap (103/200)` come ipotesi e va chiamato "condizionale al certificato
numerico" ovunque.

---

## Come riferire a Piero

A fine di ogni sessione, tre righe, in italiano semplice:

1. che cosa è stato dimostrato oggi (con il nome del file e l'etichetta);
2. che cosa resta ipotesi o non fatto;
3. qual è il prossimo passo e se serve una sua decisione.

Non scrivere mai che "il teorema di v8 è formalizzato" finché una qualsiasi
delle tappe B3–B8 è aperta o porta un'ipotesi. La formula corretta è, per
esempio: "formalizzati in Lean la necessità (B3) e il principio del massimo
condizionale (B4); il certificato numerico, la coda e la somma di Green
restano dimostrazioni su carta".
