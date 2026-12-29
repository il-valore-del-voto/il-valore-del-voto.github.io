# Registro delle fonti

Per ogni dato: dove si usa, da dove viene, come si aggiorna. Ultima verifica generale: 28 dicembre 2026.

## Dati che si aggiornano ogni anno

| Dato | Pagine | Fonte | Quando e come |
|:--|:--|:--|:--|
| 110 e lode, voti medi, laureati in corso (Italia, Padova, singole magistrali) | home, voti, padova, percentili, fuoricorso, fondi | [AlmaLaurea, Profilo dei laureati](https://www2.almalaurea.it/cgi-php/universita/statistiche/tendine.php?config=profilo) | Giugno. Livello "laurea magistrale biennale". Aggiornare i CSV `lode_*` (`lode_livelli_2025.csv` ha anche le triennali, `corstipo=L&livello=1`) e `voto_psicologia_*` |
| 110 e lode in magistrale, Psicologia a Padova e Italia, 2012-2024, e media 2021-2025: circa 48% e 44% (**stima nostra**) | home, voti, padova, dati, obiezioni | [AlmaLaurea, magistrali di Psicologia per ateneo](https://www2.almalaurea.it/cgi-php/universita/statistiche/visualizza.php?anno=2025&corstipo=LS&ateneo=tutti&facolta=tutti&gruppo=6&livello=2&area4=tutti&pa=tutti&classe=tutti&postcorso=tutti&isstella=0&presiui=tutti&disaggregazione=ateneo&LANG=it&CONFIG=profilo) (`lode_psicologia_atenei_2025.csv`) e `voto_psicologia_padova_serie.csv` | Giugno. Per l'Italia: `lode_atenei_2025.csv` e `voto_magistrali_italia_serie.csv`. La calcola `R/figure.R`, che scrive i due `*_stima.csv` e `soffitto_dati.html` (grafico della home): non modificarli a mano. I pittogrammi dei "Sei fatti" sono SVG dentro `index.qmd`. Aggiornare l'anno osservato nello script, i numeri in `dati.qmd#stima` e il 41,3% nel primo fatto della home |
| 110 e lode in tutte le magistrali italiane nel 2025: 40,7%, **dato pubblicato** (42,8% senza i due atenei telematici, calcolo nostro) | home (apertura e primo fatto), voti, padova | `lode_gruppi_2025.csv`, riga "Tutti i gruppi" | Giugno. Cambiare anche i numeri scritti in `index.qmd` |
| Distribuzione dei voti di laurea in quattro fasce | home (primo fatto e pittogramma: 41, 30, 14, 15 su cento), voti, padova | AlmaLaurea, Profilo dei laureati, riga "Voto di laurea (%)"; `lode_livelli_2025.csv`, `lode_psicologia_padova_2025.csv` | Giugno. Fasce più fini non sono pubblicate. Il pittogramma è SVG dentro `index.qmd` |
| Voto medio in Italia, punti tra media esami e laurea | voti | AlmaLaurea, Rapporto sui percorsi di laurea, fig. 9.1 e tav. 9.1 | Giugno. `voto_italia_serie.csv` |
| Voti d'esame a Psicologia | padova | [Tabelle ECTS Unipd](https://www.unipd.it/tabella-ects-conversione-voti) | Autunno. `ects_psicologia_padova_2526.csv` |
| Quota del fondo ordinario per costo standard (38%) | home, fondi, fuoricorso | Decreto annuale sui criteri FFO, [mur.gov.it](https://www.mur.gov.it/) | Estate |
| Indicatori ministeriali, quota premiale (60% ricerca, 20% reclutamento, 20% indicatori) | fondi (anche nella scena), fuoricorso | DM 773/2024 (triennio 2024-2026): art. 6 e tabella 6 per la quota premiale, dove gli indicatori sono fissi (a e b di ogni obiettivo); art. 5 per i programmi di ateneo, dove si scelgono. La soddisfazione (C, a) viene dal questionario AlmaLaurea ai laureandi, **non dalle OPIS**: definizione nella relazione 2024 dell'Università di Genova, voce C_a | Alla nuova programmazione triennale |
| TECO obbligatorio per tutti i corsi, in arrivo | fondi (anche nella scena), spunti, home ("per ora") | DM 773/2024, art. 8 comma 4; programma ANVUR 2026-2028 | Ogni anno accademico: verificare quali corsi sono partiti e se i risultati entrano nei criteri del fondo ordinario. Se succede, rivedere lo "0 indicatori" |
| Premio ai ricercatori | home, premi | [Pagina Unipd](https://www.unipd.it/premialita-rtd-didattica), verbale del Senato 5/11/2024 | I numeri sono solo del 2023/24. Spesa: il decreto dà 500 euro lordo percipiente e 671,55 lordo ente a premio. In graduatoria ci sono anche associati e ordinari: il verbale del Senato la descrive "di tutte le attività didattiche del docente" per corso di studio, e la nota metodologica allegata (non online) riguarda "ogni docente". Perché i premiati siano il 15% (107 su 704) non lo dice nessun atto: le ipotesi in pagina sono nostre. Se esce un atto pubblico sul 2024/25, linkarlo e togliere l'eccezione da `dati.qmd` |
| Metodo della classifica Censis | fondi, fuoricorso | Nota metodologica, [censis.it](https://www.censis.it/) | Luglio |
| Tasse per i fuori corso a Padova | fuoricorso | Bando contribuzione ed esoneri | Luglio |
| Obiettivi di ateneo, controllo periodico dei corsi | fuoricorso, premi, padova | [Pianificazione strategica Unipd](https://www.unipd.it/documenti-programmazione-strategici) (Piano strategico, Politiche per la programmazione didattica) | Dicembre. Le soglie del controllo erano attese nel 2026: verificare |
| Opinioni degli studenti pubbliche, corsi con valutazioni sotto il 6 | padova, premi | [opinionistudenti.didattica.unipd.it](https://opinionistudenti.didattica.unipd.it/it/public/opinione), relazione annuale CPQD | Autunno |
| Raccomandazioni UE | fondi, appelli, obiezioni | Country Report Italy, [op.europa.eu](https://op.europa.eu/) | Giugno |

Tutti i link diretti sono in `approfondimenti/dati.qmd` e nelle pagine.

## Dati stabili

| Dato | Pagine | Fonte |
|:--|:--|:--|
| Da sei a tre appelli, Bologna | home, appelli | [Bratti, Granato e Havari 2026](https://doi.org/10.1016/j.euroecorev.2025.105222), CC BY; `bologna_appelli.csv`. Tutto verificato sull'articolo pubblicato: altri cambiamenti della riforma e corsi accorpati (sez. 2.2, 3 e 7.1.4, appendice A9), media degli esami (tab. 8: +0,68 su 24,17), famiglie svantaggiate e lavoro (sez. 7.2.1 e 8). Attenzione: la versione preliminare (IZA DP 17400) dice che le prove intermedie sono diventate obbligatorie con il taglio degli appelli, l'articolo pubblicato che erano solo incoraggiate e già dall'anno prima. Vale l'articolo |
| Gradimento e apprendimento | home, opinioni, ricerche | Gilbert 2025 (ρ = −0,18 e 0,35), Boring 2016 (0,04), Uttl 2017 (0,12 e −0,06, letti in [Uttl 2019](https://doi.org/10.7717/peerj.7225) e Stroebe 2020), Braga 2014, Carrell e West 2010; `opinioni_apprendimento.csv`. Il grafico usa solo Gilbert |
| Biscotti | opinioni, ricerche | Hessler 2018, tre giudizi (d = 0,68, 0,66 e 0,51); `soddisfazione_biscotti.csv`. Mai confrontarli con correlazioni di altri studi convertite in d |
| Un terzo delle differenze dallo stile di risposta | opinioni, premi, ricerche | [Bertoni, Rettore e Rocco 2024](https://doi.org/10.1016/j.labeco.2024.102567). Gli autori sono di Padova, ma l'articolo parla solo di "un grande ateneo italiano": non scrivere che i dati sono di Padova |
| Inadeguatezza della sola domanda complessiva | home, premi | ANVUR, proposta di linee guida 2019, p. 6 |
| Opinioni non adatte a valutare i singoli | opinioni, premi | ANVUR, linee guida Nuclei 2026, p. 13 |
| Voti e finanziamento agli atenei | fondi | [Bagues, Sylos Labini e Zinovyeva 2008](https://doi.org/10.1093/cesifo/ifn011) |
| Competenze degli adulti | fondi | OCSE, scheda Italia 2024 (punteggi, scala 0-500); OCSE, Insights and Interpretations 2024 (livelli di 50 punti) |

Le altre ricerche, con metodo e limiti, sono in `approfondimenti/ricerche.qmd`.

## Trappole già incontrate

- **AlmaLaurea.** Nelle medie il 110 e lode vale 113. La quota di 110 e lode è disponibile solo per l'ultimo anno; le serie storiche si ottengono con `anno=tutti` e contengono solo il voto medio. Dopo molte richieste automatiche il sito blocca (403): consultarlo dal browser, poche pagine alla volta. Dal 2025 sono compresi due atenei telematici.
- **"Secondo livello"** prima del 2012 circa comprende lauree precedenti alla riforma: non usarlo per serie lunghe.
- **ECTS Unipd.** Le tabelle sono per classe di laurea: tutti i corsi L-24 hanno la stessa riga. Non si ricavano i voti di un corso o di un insegnamento.
- **"In corso" ha due definizioni.** Il fondo statale conta anche il primo anno fuori corso; ANVUR (iC02, iC22) e Censis no.
- **unipd.it** sposta spesso i file: i vecchi indirizzi `/sites/unipd.it/files/` e `/node/` non funzionano più, cercare in `wwwassets.unipd.it`.
- **EUR-Lex** e alcuni editori rispondono 202, 403 o 503 ai controlli automatici: aprirli nel browser prima di dichiararli rotti.

## Affermazioni senza una fonte pubblica

Le prime due sono dichiarate ai lettori in `approfondimenti/dati.qmd#eccezioni`.

- "Più della metà" di 110 e lode tra chi ha iniziato una magistrale di Psicologia a Padova nel 2018-2020 (padova), e "poco più di un terzo" per il 2014-2016: dati interni. Restare sul generico, **mai percentuali precise**, e scrivere sempre "in magistrale". Non contraddice il 41,3% di AlmaLaurea, che riguarda i laureati del 2025.
- Conferma del premio per il 2024/25 (home, premi): decreto rettorale n. 2959 del 2026, non trovato in rete. Si cita, ma non si carica e non se ne riportano le cifre. Una pagina pubblica di dipartimento conferma gli attestati 2024/25, ma elenca i nomi: non linkarla.
- "Chi dirige la Scuola deve chiedere i voti agli uffici" (home, padova): viene dall'esperienza dei promotori. Quello che si può verificare è che i voti per insegnamento non sono pubblicati.
- "Quattro modi per ottenere lo stesso numero" (fuoricorso) e la tabella "massimizzare" (premi): ragionamenti nostri.

## Che cosa cerchiamo ancora

Numero di appelli per insegnamento, ateneo per ateneo. Quota di 110 e lode per anno e per corso. Una valutazione degli effetti del premio. Uno studio su come gli indicatori pesano nelle commissioni didattiche.
