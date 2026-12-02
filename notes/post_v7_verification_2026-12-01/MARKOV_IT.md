# Lo studio "partizione di Markov" sull'operatore del nodo critico

1 dicembre 2026. Risposta alla domanda lasciata aperta da v3: il quoziente di
fase raffinato è un vero fattore della dinamica? E che cosa dà, se lo è?

## 0. In breve

1. Dipende da che cosa si intende per "fattore", e i due sensi vanno tenuti
   separati (dettagli al §4bis).
   - *Senso forte* (lo stato determina la transizione di ogni singola
     sorgente): **no**. La Fase 10 del progetto lo aveva già stabilito.
   - *Senso mediato* (il processo degli stati, pesato in densità naturale, è
     di Markov e le potenze della matrice danno le leggi a più ritorni):
     **sì**, e nel modo più semplice possibile. Dopo un ritorno al nodo
     critico lo stato di arrivo è **indipendente** dallo stato di partenza e
     segue la legge dei bit uniformi. La matrice `FULL` converge quindi a una
     matrice di **rango uno**. Questo la Fase 10 non l'aveva testato.
2. Il suo raggio spettrale ha una forma chiusa:

       ρ_∞ = Σ 3^(−k)   sulle parole di primo ritorno ascendente   = 0.0307952…

   L'enumerazione diretta su 1.048.576 sorgenti dà 0.0308. Il valore salvato
   dal progetto (0.030261 a `T = 16`) è riprodotto esattamente.
3. Questo numero è una **media in densità naturale**: il valore atteso di
   `n_0/n*` sui ritorni ascendenti. Le Congetture 9 e 10 di v3, lette in
   forma esatta, sono vere e sono un'identità di rinnovo.
4. Non ne segue nulla di puntuale, e nessun quoziente finito può dare di più:
   le catene infinite di ritorni ascendenti esistono in `Z_2` (sono i
   phantom). Le esclude solo l'integralità, cioè la strada che il progetto ha
   già formalizzato per le parole periodiche.

Devo quindi correggere ciò che avevo scritto proponendo questa strada: una
partizione di Markov non trasferisce il bound spettrale al puntuale. Lo studio
chiude il capitolo spettrale con un risultato esatto, non lo riapre.

## 1. L'oggetto, come è definito nel codice

Da `paper/collatz_spectral_reduction_v3.tex` (§ "The critical transfer
operator") e `scripts/spectral_program/75_critical_symbolic_operator.py`:

- nodo critico `(k, ciclo, b) = (12, 2, 1)`; parola phantom
  `w = (1,1,2,1,1,1)`, `L = 6` passi dispari, `A = 7` dimezzamenti;
- un *hit* è un intero `n = 103 + 256·t`, cioè `n ≡ 103 (mod 2^(A+1))`;
- stato: `σ(t,h) = (ν_2(t) limitato a V, odd(t) mod 4, h mod 4)`;
- da ogni sorgente si segue l'orbita di Syracuse finché scende sotto `n_0`
  (terminale, nessun arco) oppure torna al nodo in `n* = 103 + 256·t*`
  (arco verso `σ(t*, h+1)` con peso `2^(−δ)`,
  `δ = bitlen(t*) − bitlen(t)`);
- le righe sono normalizzate per numero di sorgenti; `t` percorre
  `0 … 2^T − 1`.

Due osservazioni preliminari.

**Il contatore `h` non fa nulla.** Ogni arco manda `h` in `h+1` e i pesi non
dipendono da `h`: la matrice è quattro copie cicliche della stessa matrice
sugli stati `(ν_2, odd)`. Gli autovalori sono quelli della matrice ridotta
moltiplicati per radici quarte dell'unità, il raggio spettrale è lo stesso.

**Un hit è una proprietà della parola di esponenti.** Per il teorema dei
cilindri esatti (v6; Lean `syracuseWordMatches_iff_exactResidue`), `n ≡ 103
(mod 256)` equivale a "i primi sei esponenti di `n` sono `w`". Tornare al nodo
significa che la parola `w` ricompare nella successione degli esponenti.

Nel seguito chiamo **regola pura** quella in cui il ritorno è il primo hit
successivo che avviene prima della discesa sotto `n_0`. La regola dello script
75 aggiunge il tracciamento del "miglior phantom ombreggiato"; la differenza è
discussa nel §4.

## 2. Il teorema

Per una sorgente `n_0 = 103 + 256·t` siano `n_j = S^j(n_0)`, `e_j` gli
esponenti, `E_j = e_1 + … + e_j`.

**Definizione.** Una *parola di primo ritorno ascendente* con tempo di ritorno
`k ≥ 1` è una parola di esponenti positivi `e = (e_1, …, e_{k+L})` tale che

- comincia con `w` e finisce con `w`;
- `w` non compare a nessuno scorrimento `1, …, k−1`;
- `2^(E_j) < 3^j` per ogni `1 ≤ j ≤ k`.

Scrivo `E(e) = E_{k+L}` e `𝒲` per l'insieme di queste parole. Per `F`
definita sulle sorgenti, `⟨F⟩_T = 2^(−T) Σ_{t<2^T} F(t)`.

**Teorema 1 (struttura di rinnovo, regola pura).**

(a) Per ogni `e ∈ 𝒲`, le sorgenti che seguono `e` sono esattamente una classe
`t ≡ t_e (mod 2^(E(e)−A))`, e su di essa il parametro di ritorno è

    t* = t*_e + 3^k · u,     u = (t − t_e) / 2^(E(e)−A) = 0, 1, 2, …

(b) Esistono i limiti

    lim_T ⟨1_ritorno⟩_T          = Σ_{e∈𝒲} 2^(−(E(e)−A))  =: p,
    lim_T ⟨2^(−δ) 1_ritorno⟩_T   = Σ_{e∈𝒲} 3^(−k(e))      =: ρ_∞.

(c) Sia `C = {t ≡ c (mod 2^s)}` una classe di sorgenti tale che ogni parola
di `𝒲` compatibile con `C` abbia `E(e) − A ≥ s`. Allora per ogni `j` e ogni
`d`, con `G = 1` oppure `G = 2^(−δ)`,

    lim_T ⟨1_C · 1_ritorno · 1[t* ≡ d mod 2^j] · G⟩_T
        = 2^(−j) · lim_T ⟨1_C · 1_ritorno · G⟩_T.

(d) Per questo nodo l'ipotesi di (c) vale per tutte le classi dello stato
raffinato `{t ≡ 2^v·o (mod 2^(v+2))}`, `o ∈ {1,3}`, con `v < 60`. Quindi,
a meno di sorgenti di densità `2^(−60)`,

    FULL_∞(σ, σ') = a(σ) · π(σ'),      π(v, o) = 2^(−v−2),

e il suo unico autovalore non nullo è `Σ_σ π(σ) a(σ) = ρ_∞`.

*Dimostrazione.*

(a) I primi `k+L` esponenti di `n_0` sono `e` se e solo se `n_0` sta in una
precisa classe dispari modulo `2^(E+1)` (cilindri esatti). Poiché `e` comincia
con `w`, la classe è contenuta negli hit: `t ≡ t_e (mod 2^(E−A))`. Su di essa
`n_j = (3^j n_0 + C_j)/2^(E_j)` con `C_j > 0`, quindi `n_j > n_0` per
`j ≤ k`; nessun `n_j` con `0 < j < k` è un hit, perché lì `w` non compare;
`n_k` è un hit. Dunque la traccia ritorna al passo `k`. Sostituendo
`n_0 = 103 + 256(t_e + 2^(E−A) u)` in `n_k = (3^k n_0 + C_k)/2^(E−A)` il
termine in `u` è `3^k · 256 · u`, da cui la formula per `t*`.

Viceversa una sorgente che ritorna al passo `k` ha una parola che soddisfa le
prime due condizioni e `n_j ≥ n_0` per `j ≤ k`. Se per qualche `j ≤ k` fosse
`2^(E_j) > 3^j`, da `(2^(E_j) − 3^j) n_0 ≤ C_j` e `2^(E_j) − 3^j ≥ 1`
seguirebbe `n_0 ≤ C_j`. Lungo un'orbita che resta sopra `n_0 ≥ j` si ha
`2^(E_i) ≤ 2·3^i` per `i < j` (vedi Lemma 2), quindi
`C_j = Σ_{i≤j} 3^(j−i) 2^(E_{i−1}) ≤ 2j·3^(j−1)`: la sorgente deve restare
sopra il proprio valore per almeno `log_3 n_0 − log_3(2j)` passi. Fra i
`t < 2^T` quelli con `t ≥ 2^(T/2)` dovrebbero sopravvivere almeno `T/4`
passi, e per il Lemma 2 con `J = ⌊T/4⌋` sono `o(2^T)`. Le sorgenti
eccezionali hanno dunque densità zero.

(b) Fissata `e`, con `β = E − A` e `λ = 3^k/2^β`, si ha `t* = λ t + c`.
Nel blocco diadico `2^i ≤ t < 2^(i+1)` i membri della classe sono
equispaziati, e posto `x = t/2^i ∈ [1,2)` vale `δ → ⌊log_2(λx)⌋`. Scrivendo
`λ = 2^g μ` con `1 ≤ μ < 2`,

    ∫_1^2 2^(−⌊log_2(λx)⌋) dx = 2^(−g) [ (2/μ − 1) + (2 − 2/μ)/2 ] = 1/λ.

Quindi la media di `2^(−δ)` sulla classe tende a `2^(−β)/λ = 3^(−k)`: il peso
intero `2^(−δ)` è, in media sui blocchi diadici, esattamente il rapporto
`t/t*`. Per la somma su tutte le parole: quelle con `k ≤ J` sono in numero
finito e ciascuna converge; il resto è maggiorato dalla frazione di sorgenti
con tempo di ritorno `> J`, che restano sopra `n_0` per `J` passi e quindi,
per il Lemma 2, sono al più una frazione `C θ^J + o(1)` per `T → ∞`.

(c) Se `β ≥ s`, la classe di `e` è contenuta in `C` o disgiunta da `C`. Nel
primo caso la condizione `t* ≡ d (mod 2^j)` equivale a `u ≡ u_d (mod 2^j)`,
perché `3^k` è invertibile modulo `2^j`: una sottoprogressione di densità
`2^(−β−j)`, su cui il calcolo di (b) dà `2^(−β−j)/λ`. Si somma come in (b).

(d) Se una parola di ritorno ha `E − A ≤ v+1`, è determinata dai bit che
tutte le sorgenti della classe `(v,o)` hanno in comune con l'intero
`103 + 256·2^v·o`. Basta quindi controllare, per ogni `(v,o)`, se l'orbita di
quel singolo intero ha un primo ritorno ascendente entro `A+v+1` bit di
esponente. Per `v < 60` non succede mai (controllo finito, §3). La forma
`a ⊗ π` segue da (c) con `j = v'+2`; per una matrice `a π^T` l'autovalore non
nullo è `π·a`, e `Σ_σ π(σ)a(σ) = lim ⟨2^(−δ) 1_ritorno⟩ = ρ_∞`. ∎

**Lemma 2 (coda di sopravvivenza).** Siano `γ = log_2 3` e
`θ = √3/(2√2 − 1) = 0.9473…`. Esiste `C` tale che, per ogni `J ≥ L` e ogni
`T`, il numero di `t < 2^T` la cui orbita soddisfa `n_j ≥ n_0` per ogni
`j ≤ J` è al più `C·θ^J·2^T + 2^(γJ) + J`.

*Dimostrazione.* Le sorgenti con `n_0 < J` sono meno di `J`. Per le altre,
da `n_{i+1} = (3/2^(e_{i+1})) n_i (1 + 1/(3n_i))` e `n_i ≥ n_0 ≥ J` segue
`n_j = (3^j/2^(E_j)) n_0 P_j` con `1 ≤ P_j ≤ e^(1/3) < 2`; quindi
`n_j ≥ n_0` impone `2^(E_j) ≤ 2·3^j`, e in particolare `E_J ≤ γJ + 1`. Ogni
parola di esponenti con questa proprietà è realizzata dai `t` di una sola
classe modulo `2^(E_J − A)` (cilindri esatti), cioè da al più
`2^(T−(E_J−A)) + 1` valori `t < 2^T`. Le parole sono al più `2^(γJ)`, e
questo dà il secondo addendo. Per il primo, `Σ 2^(−(E_J−A))` sulle parole
ammesse è la probabilità che `J − L` variabili indipendenti con
`Pr(e = j) = 2^(−j)` abbiano somma `≤ γJ + 1 − A`. Poiché
`E[2^(−s e)] = 1/(2^(1+s) − 1)`, la disuguaglianza di Chernoff con `s = 1/2`
dà una maggiorazione `C·(3^(1/2)/(2^(3/2) − 1))^J = C·θ^J`. ∎

La costante `θ` è il noto decadimento esponenziale della coda dei tempi di
arresto (Terras, Lagarias), qui riottenuto in due righe. Nella dimostrazione
del Teorema 1 serve con `J` fissato e `T → ∞` (il termine `2^(γJ)` è allora
trascurabile) e con `J = ⌊T/4⌋` (dove `2^(γJ) ≤ 2^(0.4T)`).

## 3. Verifica numerica

Script: `verification/renewal_structure_check.py` (enumerazione diretta,
aritmetica intera, nessuna dipendenza) e `verification/renewal_series.py`
(la serie del Teorema 1(b) per programmazione dinamica).

**La serie.**

    ρ_∞ = Σ 3^(−k)        = 0.030795205
    p   = Σ 2^(−(E−A))    = 0.104903753

Primi termini: `k = 4` dà `3^(−4)` (una parola: il ritorno per
sovrapposizione), `k = 5` dà `3^(−5)`, `k = 6` dà `3^(−6)`. Coda oltre
`k = 394` sotto `10^(−16)`.

**L'enumerazione, regola pura.**

| T | sorgenti | frazione di ritorni | ρ (iterazione) | ritorno pesato medio | `s_2/s_1` | VT dalla legge uniforme |
|---:|---:|---:|---:|---:|---:|---:|
| 16 | 65.536 | 0.103851 | 0.030438 | 0.030613 | 0.0181 | 0.0056 |
| 18 | 262.144 | 0.104889 | 0.030742 | 0.030703 | 0.0103 | 0.0033 |
| 20 | 1.048.576 | 0.104938 | 0.030805 | 0.030825 | 0.0056 | 0.0017 |

`s_2/s_1` è il rapporto fra i primi due valori singolari della matrice
congiunta: si dimezza a ogni quadruplicazione del campione, come deve fare il
puro rumore attorno a una matrice di rango uno. La distanza in variazione
totale fra la legge di arrivo e `π(v,o) = 2^(−v−2)` fa lo stesso. La media di
`t/t*` (0.030824 a `T = 20`) coincide con quella di `2^(−δ)` (0.030825), come
prevede la (b).

**L'enumerazione, regola dello script 75.**

| T | ρ salvato dal progetto | ρ ricalcolato | terminali salvati | terminali ricalcolati |
|---:|---:|---:|---:|---:|
| 10 | 0.027030 | 0.027030 | 925 | 925 |
| 12 | 0.029411 | 0.029411 | 3.682 | 3.682 |
| 14 | 0.030297 | 0.030297 | 14.691 | 14.691 |
| 16 | 0.030261 | 0.030261 | 58.730 | 58.730 |
| 18 | — | 0.030605 | — | — |
| 20 | — | 0.030676 | — | — |

A `T = 20`: `s_2/s_1 = 0.0055`; previsione di rango uno `Σ π a = 0.030674`
contro `ρ = 0.030676`.

**Classi risonanti.** Nessuna per `v < 60`.

**Stato di partenza e stato di arrivo.** A `T = 16` le tre sorgenti più
frequenti hanno leggi di arrivo che distano dalla legge complessiva 0.006,
0.013 e 0.016, sotto la scala del rumore campionario (0.027–0.031). Il peso di
riga invece dipende molto dallo stato: `a(2,3) = 0.209`, `a(0,1) = 0.028`,
`a(1,1) = 0.0076`. È ciò che ci si aspetta: i bit bassi di `t` decidono i
primi esponenti dopo il periodo phantom, quindi quanto sale l'orbita; non
decidono dove atterra.

## 4. Che cosa spiega dei risultati di v3

- **`ρ ≈ 0.03` stabile in `T`.** È la convergenza di una media campionaria al
  valore `0.0307952…`.
- **Perché serviva l'autovettore di Perron di `FULL` e non quello di
  `CORE`.** Per `a π^T` l'autovettore destro è `a`, e con esso il rapporto di
  Collatz–Wielandt vale `ρ_∞` in ogni stato: il bound è stretto.
  `CORE` è un sottoinsieme di archi scelto per frequenza e non ha questa
  struttura.
- **`CORE + TAIL` e la stabilità in `j`.** I sollevamenti `t + j·2^T` sono
  altri campioni della stessa classe: la "firma" cambia perché il ritorno
  dipende da bit di `t` oltre `T`, non perché lo stato sia insufficiente.
- **Lo script 76** misura che la firma di transizione non è determinata da
  `t mod 2^T` (stabilità 70–74% a `T = 6, 8, 10`, senza miglioramento). Non è
  un ostacolo: è la stessa dipendenza dai bit alti, che il rinnovo rende
  innocua.
- **Il modulo 4 del contatore** non ha effetto matematico.
- **La differenza fra le due regole.** I ritorni sono gli stessi in numero
  (110.035 a `T = 20` con entrambe). Quando un hit ombreggia due periodi, lo
  script 75 lo registra un periodo più tardi, con `n*` più grande e peso più
  piccolo: da qui `0.0307` contro `0.0308` e la piccola distorsione della
  legge di arrivo (VT ≈ 0.006 che non scende).
- **Il certificato Lean** `ρ ≤ 97/2000 = 0.0485` per la matrice `T10J32` è
  coerente con `0.0308`.

Le Congetture 9 e 10 di v3 ("bound uniforme in `T`", "chiusura delle firme in
`j`") riguardano le maggiorazioni di Collatz–Wielandt su matrici campionate.
Nella forma esatta — il limite di `ρ(FULL_T)` esiste ed è minore di 1 — sono
il Teorema 1.

## 4bis. Rapporto con la Fase 10 del progetto

Aggiunta del 2 dicembre, dopo la rilettura della Fase 10 (citazioni
ricontrollate sui file).

**Due sensi di "fattore".** In senso forte la risposta era già negativa:
`notes/phase10_gate10B_provisional_decision.md`, righe 553–565, misura un
errore di collasso medio di circa 0.05 (p95 ≈ 0.28), più grande della massa
media di riga (≈ 0.03), e conclude che `PhaseState` è "an averaged finite
quotient, not an exact projection of the source-cell kernel";
`phase10_gate10B_conditional_closure.md`, righe 259–262, esclude che sia
"a sourcewise sufficient statistic". Il Teorema 1 non contraddice nulla di
questo: riguarda il senso mediato, che quelle note lasciavano aperto
("does not kill the conditional-expectation interpretation").

**Il progetto aveva già il dato.** `phase10_master_report.md`, righe
1124–1130 (script 103): la frazione pesata di ritorni che cade in un insieme
di stati è la stessa partendo da dentro o da fuori l'insieme, e coincide con
la massa di Haar dell'insieme:

| insieme | massa | da fuori | da dentro |
|---|---:|---:|---:|
| `v2=2, odd=3` | 0.0625 | 0.0632 | 0.0627 |
| `odd=3, v2∈{0,2}` | 0.3125 | 0.3090 | 0.3069 |
| `odd=3 o v2=2` | 0.5625 | 0.5599 | 0.5588 |

Era stato letto come accoppiamento forte fra le due parti. È l'indipendenza
del Teorema 1(b): l'arrivo non ricorda la partenza.

**`bound(T,j)` sta sempre fra `ρ` e `2ρ`.** Con `v` autovettore di Perron di
`FULL = CORE + TAIL` vale `CORE v + TAIL v = ρ v` a termini non negativi,
quindi ciascuno dei due massimi di Collatz–Wielandt è al più `ρ` e la loro
somma sta in `[ρ, 2ρ]`. Nei dati (`collatz_84_weighted_perturbation_bound.csv`,
`T = 16, j = 16`): coda 0.030676 = `ρ(FULL)` a tutte le cifre, core 0.020879,
bound 0.051554. Il bound di v3 non poteva quindi né scendere sotto `ρ` né
avvicinarsi a 1: la sua stabilità non porta informazione oltre `ρ` stesso.

**Limite di precisione.** Un intero `t < N` ha `log_2 N` bit e ogni ritorno
ne consuma. Le frequenze a più ritorni sugli interi seguono le potenze della
matrice solo finché i bit consumati restano sotto `log_2 N`; oltre, il
teorema in densità non dice nulla sull'intero singolo. È la forma
quantitativa del punto 4 del §0.

**Due annotazioni per un'eventuale errata** (verificate sui file; v3 e i
file generati sono congelati, quindi da segnalare e non da correggere):

- `lean/CollatzShadowing/Generated/T10CriticalSymbolic.lean` è generato da
  `collatz_75_critical_symbolic_edges.csv`, che lo script 75 scrive con i
  soli 100 archi più frequenti (riga 282); la matrice a `T = 10` ha 148
  elementi non nulli. Quel file Lean riguarda una matrice troncata.
  **Risolto il 2 dicembre** con un certificato sulla matrice completa: vedi
  sotto, "Verifica dei due certificati Lean".
- Tabella di v3 (righe 952–960): la colonna "core action" per `T ≥ 12` non
  somma al "bound". A `T = 16, j = 16` è stampato 0.0169, che è `ρ(CORE)`;
  il valore coerente con il bound 0.0516 è 0.0209.

**Verifica dei due certificati Lean (2 dicembre).** I file generati di v3
riguardano due matrici diverse, da non confondere.

- *Matrice `T = 10, j = 32`* (576 elementi), quella del bound
  `ρ ≤ 97/2000`. **Non è troncata.** Ricostruita da zero con razionali
  esatti e replay indipendente, coincide elemento per elemento con
  `scripts/phantom_taxonomy/high_bit_tail_edges_T10_j32.csv`; nel CSV
  `core + tail = full` esattamente; i letterali razionali di `Core` (104) e
  `Tail` (576) nel file Lean coincidono con il CSV. Il certificato
  `97/2000` è quindi su una matrice completa e corretta. Raggio numerico
  0.030849.
- *Matrice `T = 10`* (`T10CriticalSymbolic.lean`). Il file esistente
  contiene 100 dei 148 elementi (uguali al CSV salvato, che è una
  sottomatrice esatta di quella completa) e dimostra solo che le righe
  sommano al più a 1. I 48 elementi mancanti pesano 67/256 su un totale di
  1.7866; il raggio passa da 0.025962 (troncata) a 0.027030 (completa).
  Nessun enunciato di v3 diventa falso: una sottomatrice di una matrice
  sub-stocastica lo è ancora. Ma il file non certificava la matrice che il
  testo descrive.
- *Nuovo certificato sulla matrice completa*:
  `verification/lean/T10CriticalSymbolicComplete.lean`, generato da
  `verification/gen_t10_complete_lean.py`. Compilato con il toolchain del
  progetto (Lean 4.29.1) contro `CollatzShadowing.Bound`, uscita 0, soli
  assiomi standard. Dimostra: (i) sub-stocasticità per righe della matrice
  completa; (ii) un certificato di Collatz–Wielandt; (iii)
  `spectralRadius ≤ 7/250 = 0.028`, contro il valore numerico 0.027030. È
  più di quanto il file originale dimostrasse (che non dava un bound sul
  raggio). I numeratori del file Lean, riletti, coincidono con il replay
  esatto. Il generatore originale del progetto non regge la matrice
  completa (esaurisce gli heartbeat); il nuovo sposta l'aritmetica sui
  naturali e la chiude con `decide +kernel`.
- Il file sta nella cartella della sessione e **non** è stato aggiunto alla
  libreria `lean/CollatzShadowing/`, che è coperta dai manifest di v6 e v7.
  Spostarlo lì è una decisione da prendere con v8.

Limite, come sempre: è un enunciato su una matrice campionata finita
(`t < 2^10`). Non dice nulla su altri `T` né sulle orbite.

Non eseguito: un test di Chapman–Kolmogorov sugli interi (leggi a due
ritorni contro `p²` e `ρ²`, stratificate per bit consumati rispetto a `T`).

## 5. Che cosa significa, e che cosa no

Per una matrice di rango uno `M = a π^T` si ha `π^T M^m 1 = (π·a)^m`. Quindi:

- la densità naturale delle sorgenti con almeno `m` ritorni ascendenti è
  `p^m`, `p = 0.1049…`;
- la media di `n_0/n` all'`m`-esimo ritorno è `ρ_∞^m`.

Sono enunciati sulla densità naturale, dello stesso tipo del teorema di Terras
sul tempo di arresto finito per quasi ogni intero. Un'orbita divergente che
passasse infinite volte per il nodo sarebbe un singolo `t`: ha densità zero ed
è compatibile con tutto quanto sopra.

**Perché nessun quoziente finito può fare di meglio.** Ogni parola infinita di
esponenti positivi è realizzata da un unico intero 2-adico dispari (v6). La
parola periodica `(1,1,2,1)^∞` è una concatenazione di ritorni ascendenti
(quelli con `k = 4`): il suo punto 2-adico è il phantom
`q = C/(2^5 − 3^4)`, razionale negativo, e ritorna al cilindro degli hit a
ogni periodo, per sempre. Le catene infinite di ritorni ascendenti dunque
esistono in `Z_2`. Qualunque argomento che usi solo la struttura dei cilindri
— identica per `Z_2` e per gli interi positivi a ogni precisione finita — non
può escluderle. Le esclude l'integralità: è il contenuto di
`no_infinite_period_congruence_expansive` per le parole periodiche, ed è il
problema aperto per quelle aperiodiche. È lo stesso confine tracciato da v4
(non trasporto) e da v6 (teorema di codifica); questo studio ci arriva da un
terzo lato.

## 6. Dove gli operatori esatti rendono

Dal lato inverso. La legge di Syracuse `P_n` su `Z/3^n` è governata da un
operatore di trasferimento esatto,

    P_n(x) = Σ_{j: 2^j x ≡ 1 (3)} 2^(−j) P_{n−1}((2^j x − 1)/3),

e i teoremi su di esso si traducono in conteggi di predecessori: il massimo
in `−1` e il bound `5/3` (Mahler–Weaver, ridimostrato in locale), il floor
atomico (El Jaouhari, replay Lean locale completo dal 2 dicembre), la densità positiva dei predecessori
(Mazur). Il candidato v8 del progetto — il criterio logaritmico critico per i
pesi inversi — sta su questo lato, ed è lì che lo strumento "operatore
positivo più certificato finito" produce enunciati con contenuto.

Dati della sessione su questo lato: legge esatta fino a profondità 17
(`VERIFICHE_IT.md`, §3).

## 7. E Rauzy

Avevo nominato i frattali di Rauzy come strumento per costruire partizioni di
Markov. Per onestà: quella macchina serve per sistemi sostitutivi di tipo
Pisot. Qui non serve, perché la dinamica 2-adica in avanti è già un sistema di
Bernoulli con la partizione più semplice possibile, ed è proprio questo che
rende esatto il Teorema 1.

L'idea affine che ha senso per Collatz è un'altra: le parole *bilanciate*
(Sturmiane, di Christoffel) sulla pendenza critica `log_2 3`. Riguarda i
cicli: fra le parole con dato numero di passi dispari e pari, quelle
bilanciate massimizzano il minimo del ciclo, e da lì vengono le limitazioni
classiche sulla lunghezza dei cicli tramite le frazioni continue di `log_2 3`
(cito a memoria Halbeisen–Hungerbühler 1997 e Simons–de Weger 2005: da
controllare sulle fonti prima di usarle in un testo). È letteratura referata,
e oggi non ho aggiunto nulla su quel fronte.

## 8. Che cosa resta utilizzabile

1. **La forma chiusa.** `ρ_∞ = Σ_{e∈𝒲} 3^(−k(e))` sostituisce le matrici
   campionate con una serie calcolabile a precisione arbitraria. Vale per
   qualunque nodo: basta cambiare la parola `w`.
2. **Una nota breve per v8**, se si vuole chiudere formalmente il capitolo
   spettrale: le Congetture 9–10 di v3 sono, in forma esatta, un'identità di
   rinnovo; il loro contenuto è una media in densità.
3. **Una formalizzazione possibile.** La parte (a) del Teorema 1 è aritmetica
   pura sopra `ExactCylinders.lean`: stessa parola di esponenti su
   `n` e `n + 2^(E+1)·u`, e punto d'arrivo spostato di `2·3^k·u`. È un
   enunciato piccolo e dimostrabile, non un passo verso Collatz.

Livello di evidenza di questa nota: Teorema 1 e Lemma 2 sono dimostrazioni su
carta di questa sessione, non riviste da altri; i numeri del §3 sono controlli
finiti eseguibili (l'enumerazione è esatta, la serie usa virgola mobile con
coda stimata).
