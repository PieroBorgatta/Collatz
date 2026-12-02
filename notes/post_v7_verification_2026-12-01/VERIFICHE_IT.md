# Verifiche indipendenti del 1 dicembre 2026

Questa nota registra che cosa è stato ricontrollato in questa sessione, con
quale metodo e con quale livello di evidenza. Non introduce risultati nuovi:
serve a sapere quali anelli della catena reggono a un secondo controllo fatto
con codice e ragionamento diversi da quelli che li hanno prodotti.

Livelli usati: **[L]** dichiarazione Lean verificata; **[C]** dimostrazione su
carta ricontrollata a mano; **[E]** controllo finito esatto eseguibile;
**[N]** esperimento numerico in virgola mobile; **[X]** risultato esterno non
verificato qui.

## 1. La premessa esterna di v7 (Definizione 4.1)

v7, Sezione 4, assume per ogni unità non periodica `v`

    liminf (2/log X) · Σ_{u ≤ X, u dispari, u raggiunge v} 1/u  ≥  α/(4v).

La catena che la sostiene ha due anelli.

**Anello A — l'implicazione** (Weaver, rStation Paper 12 v1, §2): se
`Pr(Y_n = v mod 3^n) ≥ α/3^n` per ogni `n ≥ 1`, allora vale la disuguaglianza
sopra. Il progetto l'aveva già ridimostrata su carta il 17 novembre
(`../post_v7_research_2026-11-17/agents/C_ATOM_TO_LOG_DENSITY_EN.md`).
L'ho ricontrollata riga per riga e la confermo **[C]**:

- ogni parola `a` di lunghezza `n` con `Y_n(a) ≡ v (mod 3^n)` ricostruisce
  esattamente un antenato intero positivo dispari `u`, con
  `3^n u = 2^A v − C_w`, `C_w ≥ 0`; quindi `1/u ≥ 3^n 2^{−A}/v` e `u ≤ 2^A v`;
- gli antenati sopra `X` hanno `A > log2(X/v)`; con `E[(4/3)^a] = 2` la loro
  massa è al più `2^n (X/v)^{−β}`, `β = log2(4/3)`;
- il contributo sotto `X` alla profondità `n` è almeno
  `α/v − (6^n/v)(X/v)^{−β}`;
- per `v` non periodica le profondità danno insiemi disgiunti; sommando fino a
  `K = ⌊log X / 8⌋` l'errore tende a zero perché `log 6 / 8 < β`, e resta
  `(2/log X)·K·α/v → α/(4v)`.

Il fattore 4 di v7 viene dalla scelta `K = ⌊log X/8⌋`. Serve il floor solo
lungo il punto intero `v`, a tutte le profondità.

Controllo eseguibile **[E]**: `verification/check_inverse_words_exact.py`.
Su 102.564 parole (profondità 1–4, esponenti ≤ 6, 66 bersagli) l'antenato
intero esiste se e solo se vale la congruenza modulare; ogni antenato è
positivo, dispari, ripercorre in avanti la parola rovesciata, soddisfa
l'identità affine e le due disuguaglianze; parole distinte danno sorgenti
distinte. Lo script verifica anche le due costanti del passo di coda.

**Anello B — l'ipotesi** (floor atomico uniforme; El Jaouhari, Zenodo
23377671, Teorema A, con artefatto Lean): **[L]** dal 2 dicembre — replay
locale completo, 323 moduli su 323, e audit dei sei root con soli assiomi
standard. Limiti in §4.

Conseguenza pratica: nella v7 pubblicata nulla è sbagliato — la premessa è
dichiarata come input esterno — e il suo stato reale è ora "implicazione
verificata su carta due volte; ipotesi con dimostrazione Lean esterna
riprodotta per intero in locale". Resta un risultato di altri, non referato:
il replay dice che il checker accetta la dimostrazione, non sostituisce una
revisione umana dell'enunciato.

## 2. Il meccanismo importato dai commenti rStation (candidato v8)

Il teorema candidato per v8
(`../post_v7_log_floor_v8_audit_2026-11-24/PROOF_EN.md`) usa nella Sezione 1
il meccanismo di Mahler e Weaver (commenti al Post 16 di rStation): le somme
di riga `R_{k,z}(y)` hanno massimo unico nella classe `−1` e restano sotto
`5/3`.

Ricontrollo a mano dell'induzione **[C]** — confermata:

- identità (1) e (2): staccando l'esponente 1 si ha
  `R_k(y) = z·R_k(2y) + 1_{y≡2} R_{k−1}(I_1(y))`, perché `I_e(2y) = I_{e+1}(y)`;
  in classe due `R_k(y) = R_{k−1}(I_1(y)) + z² R_k(4y)`;
- `I_1(−1) = −1`, quindi `M_k = M_{k−1} + z² R_k(−4)`, `M_1 = 1/(1−z²)`;
- caso `s = ν_3(y+1) = 1`: `I_1(y)` è di tipo uno o zero, quindi
  `R_k(y) ≤ (z+z²)·M_k^*`, strettamente sotto il massimo;
- caso `2 ≤ s < k`: `4y ≡ −4 (mod 3^s)`, stessi prefissi ammissibili di
  lunghezza `s−1` con estremi uguali modulo 3; il massimo a profondità minore
  dà `z² R_k(4y) ≤ ε_s M_k`; il termine `I_1(y)` ha `s−1` cifre e obbedisce
  alla (5) a profondità `k−1`;
- le righe di tipo uno sono `z` volte una riga di tipo due; resta solo `−1`;
- dalla (4) segue `sup M_k < (2+z)/(1+z) = 1 + 1/(1+z) < 5/3` per `z > 1/2`.

L'induzione non usa il massimo corrente nella propria dimostrazione: il caso
`s = 1` usa `M_k^*` come incognita, i casi `s ≥ 2` solo profondità minori.

Ricontrollo della catena di necessità (Sezione 4) **[C]** — confermata:
`y_0 = I_e(y^{(n)}) ≡ −1 (mod 3^{R−1})`, `y_{i+1}+1 = (2/3)(y_i+1)`,
`z_i = I_f(y_i) ≡ b (mod 3^k)` con `f` dispari; da `Kh ≤ (3/2)h` segue
`h(y_i) ≥ h(y_{i+1}) + 2^{1−f} h(z_i)` e quindi la (9).

Non ho ricontrollato riga per riga la Sezione 3 (convergenza della somma di
Green e costante 307): resta **[C]** del progetto, non mia.

Replay numerico indipendente **[N]**: `verification/tilted_rows.cpp`, scritto
dalla sola definizione.

| z | massimo in −1 per k ≤ 13 | `M_13` | `Σ_{j=2..10} R_j(−4)` | margine (4) |
|---|---|---:|---:|---:|
| 103/200 | sì, unico | 1.526388 | 0.611739 < 153/250 | 0.996932 < 1 |
| 1/2 | sì, unico | 1.461642 | 0.505694 | 0.958500 < 1 |

Il margine a `z = 103/200` coincide con il razionale certificato
`199386467541/200000000000`. Nota: la somma 0.611739 sta appena sotto la
soglia 0.612 usata nella dimostrazione; il margine è reale ma stretto, ed è
giusto che sia coperto da aritmetica esatta e non da virgola mobile.

Script del progetto rieseguiti oggi, tutti con esito positivo **[E]**:
`check_critical_log_floor.py`, `check_direct_tilt.py`,
`check_log_floor_independent.py`, `check_log_floor_chains.py`,
`scripts/check_v7_paper_certificates.py`.

## 3. La legge di Syracuse esatta fino a profondità 17

`verification/syracuse_atoms.cpp` **[N]**, con controllo razionale esatto
fino a profondità 5 in `check_inverse_words_exact.py` **[E]**
(minimo `2/7` a profondità 2, `1598/9709` a profondità 3).

| n | min di `3^n P_n` sulle unità | rapporto col precedente |
|---:|---:|---:|
| 10 | 0.060876 | 0.913 |
| 11 | 0.054456 | 0.895 |
| 12 | 0.052915 | 0.972 |
| 13 | 0.050100 | 0.947 |
| 14 | 0.046917 | 0.936 |
| 15 | 0.044113 | 0.940 |
| 16 | 0.042929 | 0.973 |
| 17 | 0.041750 | 0.973 |

Lettura. Il minimo è decrescente, come afferma il Teorema A esterno, e la
discesa rallenta: è il comportamento atteso se il limite `ℓ` è positivo, e
dà la maggiorazione numerica `ℓ ≤ 0.0418`. Non è una dimostrazione che
`ℓ > 0`. Il punto di minimo non è annidato: salta fra rami diversi a
profondità 4, 9, 11, 13, 14, 16, 17, quindi non c'è un singolo punto 3-adico
candidato. Il massimo è in `−1` a ogni profondità, con
`3^n P_n(−1)·(2/3)^n → 1.4621`.

Osservazione elementare **[C]**: iterando la ricorrenza `d` volte,

    m_{a+b} ≥ ½ · m_{a+1} · m_b        (m_n = minimo normalizzato),

perché la massa delle parole di lunghezza `a` con estremo unità è almeno
`f_{a+1}/2`. Dai dati a profondità 17 segue, senza alcuna ipotesi,
`m_n ≥ c·0.785^n`: un floor esponenziale incondizionato, molto più debole del
floor uniforme, dello stesso tipo delle righe di Krasikov–Lagarias già usate
nel progetto. Lo annoto solo per fissare che cosa i calcoli finiti da soli
possono dare.

## 4. Replay Lean del teorema esterno del floor atomico

Stato all'apertura: 57 moduli su 323 compilati il 17 novembre, poi fermato
per limiti di tempo (`INCOMPLETE_RESOURCE_LIMITED`).

Oggi:

- ricreata in `/private/tmp/collatz-post-v7-atoms-20261117T142009Z-compiled-cache`
  la copia delle otto cache compilate, dai backup `lean.C_external_original_20261117`;
  conteggi di file e byte identici (2.699.663.566 byte in totale, come nella
  ricevuta del 17 novembre);
- copiata la ricevuta del 17 novembre in
  `verification/atom_closure_build/` per non alterare l'evidenza storica;
- rilanciato il driver originale con `--resume`: il prefisso di 57 moduli è
  stato validato per hash e la compilazione è ripartita dal modulo 58.

Comando (dalla radice del repository):

    caffeinate -i python3 notes/post_v7_research_2026-11-17/verification/C_build_external_atom_closure.py \
      work/post_v7_research_2026-11-17/C_external_atoms \
      notes/post_v7_verification_2026-12-01/verification/atom_closure_build \
      --resume --total-seconds 28800 --module-seconds 1800

Avanzamento: `work/post_v7_verification_2026-12-01/atom_closure_resume.log`.

### Esito (2 dicembre 2026, 01:59)

- **323 moduli su 323 compilati con codice di uscita 0**, in tre segmenti
  (17 novembre: 1–57; 1 dicembre: 58–101; 1–2 dicembre: 102–323). A ogni
  ripresa il driver ha rivalidato per hash sorgenti e `.olean` del prefisso
  già accettato. Tempo di compilazione sommato: 23.765 s (circa 6 h 36 min).
  Nessun modulo fallito o andato in timeout; nessun tentativo ripetuto.
- **Audit finale** `C_ExternalAtomAudit.lean` (sha256 `192f750c…`) compilato
  nel checkout fissato (commit `17e43a3`, albero pulito): uscita 0, 84 s.
  I sei root — `main_theorem_A`, `atom_floor`, `positive_syracuse_cylinder`,
  `paper_thm_construction`, `paper_thm_mixing`, `syracuseLaw_eq_syracPMF` —
  sono teoremi e dipendono solo da `propext`, `Classical.choice`,
  `Quot.sound`. L'enunciato esplicito controllato è

      ∃ c > 0, ∀ n ≥ 1, ∀ r unità di ZMod (3^n),  c / 3^n ≤ syracuseLaw n r.

  Log: `verification/atom_closure_build/C_ExternalAtomAudit.final.log`.
- Ricevute: `verification/atom_closure_build/receipt.json` (del driver) e
  `final_audit_receipt.json` (aggiunta a mano). **Attenzione:** nel
  `receipt.json` il driver lascia tre campi fermi al 17 novembre
  (`status: INCOMPLETE_RESOURCE_LIMITED`, `accepted_successful_module_count:
  57`, `target_roots_checked: false`). Fanno fede `complete: true`, la lista
  dei 323 moduli e la ricevuta aggiuntiva.

### Limiti, da non perdere

- Mathlib e le altre dipendenze **non sono state ricompilate**: sono le
  cache `.olean` precompilate del 17 novembre.
- Nessun controllo con kernel indipendente (`lean4checker` o simili).
- È l'accettazione del checker fissato (Lean 4.30.0-rc2), non una revisione
  umana. Che `syracuseLaw` del repository esterno sia la stessa legge usata
  in v7 è stato letto sulle definizioni (e il root
  `syracuseLaw_eq_syracPMF` la lega alla definizione di Tao), non
  verificato da una dichiarazione Lean del progetto.
- Non esteso a `CheckMainTheorems.lean` (densità di Haar, conteggi: E3).
