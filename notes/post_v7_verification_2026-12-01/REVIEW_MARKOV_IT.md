# Rilettura del teorema di rinnovo

2 dicembre 2026. Si usa la regola pura e si distingue la media pesata
sui tagli diadici dalla densità naturale degli eventi di ritorno.

1. **Regge — Lean verificato (teorema generale dei cilindri) e controllo
   finito eseguibile (il residuo).** Le sei transizioni a partire da 103
   portano a 593 con esponenti `1,1,2,1,1,1`. Il totale è 7. Il teorema
   dei cilindri esatti fornisce un'unica classe modulo `2^(7+1)`.
2. **Regge — dimostrazione su carta.** Sia `β = E(e)-A`. L'ultimo
   blocco è `w`, quindi `β = E_k`, anche quando i due blocchi si
   sovrappongono. Si sceglie `0 ≤ t_e < 2^β`. Tutti e soli i
   parametri non negativi del cilindro sono `t_e + 2^β u` con
   `u ≥ 0`. L'identità affine della mappa al tempo `k` dà una
   variazione di `3^k · 256 u` nell'intero di arrivo.
3. **Regge nel senso di (c) — dimostrazione su carta.** Su un cilindro,
   ciascun residuo di arrivo modulo `2^j` seleziona un solo residuo
   di `umod 2^j`, perché `3^k` è dispari. Si può condizionare su
   una classe sorgente contenente l'intero cilindro e sulla regola
   di primo ritorno. L'indipendenza dal parametro sorgente esatto
   sarebbe falsa: nel cilindro di tempo 4, con `t_e=12`,
   `t*=31+81u`, parità di arrivo e parità di `u` si determinano.
   Nel caso pesato una sottoprogressione ha lo stesso integrale per
   ottava, con la densità divisa per `2^j`.
4. **Regge — dimostrazione su carta con controllo finito eseguibile.**
   Applicando (c) a ogni stato di partenza e arrivo si ottiene
   `a ⊗ π`. La classe `(v,o)` ha massa `2^(−v−2)`. La nota
   controllava solo `v<60`. Lo script controlla direttamente le
   76 classi con `v<38`. Per `v≥38`, tutte le sorgenti condividono
   il prefisso di 103 di lunghezza 26, totale 42, perché sono
   congrue modulo `2^43`. Il prefisso è contrattivo
   (`2^42>3^26`), quindi nessuna parola ascendente può arrivare
   al passo 26 o oltre. Prima del passo 26 i totali sono al più 38.
   L'identità affine rende dunque ogni arrivo congruo all'arrivo
   di 103 modulo 256, e nessuno di questi è un hit. Con questo
   argomento la formula per gli stati non lascia una coda non
   verificata.
5. **Regge per il limite di (b) — dimostrazione su carta.** Per
   `λ=3^k/2^β=2^g μ`, l'integrale del peso su un'ottava è
   `2^(−g)((2/μ−1)+(2−2/μ)/2)=1/λ`. La densità del cilindro è
   `2^(−β)`, quindi il suo contributo è `3^(−k)`. Per uno
   scarto dal test di pendenza nei primi `J` passi basta considerare
   `n_0≥J`: al primo scarto il termine additivo è al più
   `2J·3^(J−1)`. Per `n_0` maggiore lo scarto è impossibile
   prima di `J`. I ritorni successivi hanno peso al più uno e la
   loro frazione è controllata dal Lemma 2. Si passa al limite per
   `T→∞` a `J` fisso e poi `J→∞`. La media del rapporto fisico
   `n_0/n*` ha lo stesso limite anche su tagli interi arbitrari:
   converge al costante `1/λ` su ogni cilindro. Il peso di
   lunghezza in bit ha invece, già in un singolo cilindro, due
   valori diversi entro l'ottava, e il calcolo della nota usa un
   taglio su un'ottava intera.
6. **Regge — dimostrazione su carta.** Il prefisso di lunghezza `J`
   di un sopravvissuto con `n_0≥J` soddisfa `E_J≤γJ+1`
   per il prodotto `P_J≤exp(1/3)<2`. Fissato `w`, il numero
   di code a somma al più `⌊γJ+1⌋−A` è al più
   `2^(⌊γJ+1⌋−A)≤3^J` (composizioni positive). La somma delle
   densità è una probabilità per `J−L` geometriche. Per
   `s=1/2` il momento è `1/(2√2−1)` e Chernoff dà il
   fattore `θ^J`, con `θ=√3/(2√2−1)<1`. Gli addendi
   `3^J` e `J` coprono gli arrotondamenti delle progressioni
   e le sorgenti piccole.

**Controllo finito eseguibile.** `python3 -B
notes/post_v7_verification_2026-12-01/verification/check_markov_A2.py`.
Enumera le parole fino al tempo 10, ricostruisce i cilindri da zero e
verifica con interi e frazioni il parametro di arrivo, la legge dei
bit bassi e l'integrale per cilindro. La somma parziale esatta è
`1388/59049`.

**Portata per v3.** Il risultato limite riguarda la regola pura e i
tagli diadici. Le Congetture 9–10 nella formulazione pubblicata,
rispettivamente uniformità su `(T,j)` e stabilizzazione delle firme
in `j`, restano aperte qui. L'identità di rinnovo riguarda la loro
versione limite mediata.
