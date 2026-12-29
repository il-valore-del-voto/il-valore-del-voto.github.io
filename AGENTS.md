# Istruzioni per agenti

Sito-manifesto in Quarto su voti, incentivi e formazione all'università. Nasce a Psicologia, a Padova. È un **manifesto orientato e basato sulle prove**: prende posizione, ma ogni affermazione di fatto ha una fonte pubblica.

## Dove guardare

| Devo... | File |
|:--|:--|
| capire da dove viene un numero, o aggiornarlo | `FONTI.md` |
| cambiare un testo | `*.qmd` (temi), `approfondimenti/*.qmd` (dettagli) |
| cambiare un grafico | `data/*.csv`, poi `R/figure.R` |
| cambiare l'aspetto | `styles.scss` (la grafica da manifesto è nella seconda metà) |
| cambiare il grafico animato della home | `soffitto.html`; i dati (anche quelli delle scene di voti e padova) li scrive `R/figure.R` in `soffitto_dati.html` |
| cambiare la navbar animata o le scene in testata alle pagine | `scene.html` (stile in fondo a `styles.scss`); la scena si sceglie con `::: {.palco data-scena="nome"}` a inizio pagina, con dentro la didascalia |
| cambiare le nuvolette sulle fonti (al passaggio del mouse sui link) | `nuvole.html`: una riga per fonte, riconosciuta da un pezzo dell'indirizzo |
| cambiare le comparse allo scorrimento (*scroll reveal*) | `comparse.html`: quali elementi e con quale effetto; le animazioni `.entra-*` sono in `styles.scss`. Il testo corrente resta fermo |
| cambiare le anteprime social | `social.py`: un vortice di cartellini (il laureificio) con titolo e scritte diversi per pagina. Solo caratteri e colori del sito; niente cifre che invecchiano |
| cambiare l'icona del sito (favicon) | `assets/favicon.svg`; `assets/favicon-180.png` è la copia per iPhone e browser senza SVG, collegata da `icone.html` |
| cambiare menu, piè di pagina, titolo | `_quarto.yml` (`[testo]{.sotto}` è la riga piccola sotto ogni voce) |
| compilare, pubblicare | `README.md` |
| controllare link e figure | `python controlla.py` |

`docs/` è generata da `quarto render`: non modificarla a mano.

## Regole vincolanti

1. **Solo fonti pubbliche**, raggiungibili senza accesso. Le sole eccezioni, decise dai promotori, sono in `FONTI.md`: riportarle in modo generico e non aggiungerne altre senza chiedere. Questo repository è pubblico: niente dati o documenti riservati, mail, verbali interni, note di riunione, nemmeno nei commenti, nei commit o in questi file. Un'informazione interna può suggerire che cosa cercare, non che cosa scrivere.
2. **Nessuna persona.** Mai nomi di premiati, singoli docenti, titolari di cariche o Open Badge individuali, anche se pubblici. Gli autori di studi citati sì.
3. **Niente loghi** di Ateneo. Si parla a titolo personale.
4. **Copyright.** I dati altrui si citano e si ridisegnano. Non copiare figure né testi lunghi.
5. **Le fonti si citano intere.** Se dicono anche qualcosa contro la tesi del sito, si scrive.
6. **Una figura, uno studio.** Mai mettere nello stesso grafico, scena o confronto numeri di ricerche diverse, né convertire il risultato di uno studio per accostarlo a un altro. Più studi stanno insieme solo in una tabella, una riga ciascuno, con metodo e misura.
7. **La fonte sta accanto al numero.** Ogni cifra in `.numeri` e nei fatti della home ha sotto una riga `[...]{.fonte}` con il link. Stime, calcoli e ragionamenti nostri sono dichiarati nello stesso punto. Di uno studio si scrive ciò che dice lui: campione, luogo e misura compresi.
8. Non dichiarare più di quanto la fonte dimostri. Quello che non sappiamo va nel riquadro `.limiti`, breve e in fondo.

## Pubblico e tono

- Colleghi di Psicologia di Padova prima di tutto, poi colleghi di ogni disciplina e studenti in tutta Italia. Le sigle (OPIS, FFO, ANVUR) si spiegano la prima volta in ogni pagina tematica.
- Italiano parlato bene: frasi di lunghezza varia, qualche domanda, un po' di ironia, prima persona plurale.
- È un movimento culturale, per ora non una piattaforma di richieste. Sulle critiche si può essere netti, sulle soluzioni no: spunti, domande, "si potrebbe", mai "chiediamo che" o "va sospeso".
- **Verso l'Università di Padova e le sue scelte il tono è garbato**: si riconosce l'intenzione, si mostra il paradosso, si dice che cosa si potrebbe migliorare. Ironia sì, giudizi sferzanti no ("mondo alla rovescia", "domanda sbagliata"). Parlano i dati.
- Il 110 e lode riguarda le **magistrali**: scriverlo sempre. Come numero principale usare la media stimata 2021-2025 (circa 48% a Psicologia a Padova, 44% in Italia), con il rimando a `padova.qmd#stima`. Se si cita un anno solo, dire quale. Eccezione decisa dai promotori: la home si apre sul dato pubblicato per tutte le magistrali italiane nel 2025 (40,7%).
- **Ogni pagina si legge da sola**, anche arrivando da un link: mai "da noi", "il nostro Ateneo", "i nostri corsi" nei titoli, nel menu o senza dire chi. Scrivere "a Psicologia a Padova", "l'Università di Padova", "in Italia". I titoli dicono di che cosa si parla.
- Le scene dichiarano nella didascalia se mostrano dati, simulazioni o un nostro ragionamento, e non si aprono sul valore più estremo.
- Evitare gli stilemi da AI: massime simmetriche ("X conta. Y no."), terne, "non è X, è Y", elenchi con ogni voce in grassetto, chiuse a effetto ripetute.
- **Mai autocitazioni**: niente virgolettati, rimandi o link a testi dei promotori. Si possono però riusare i contenuti, riscritti nel testo del sito, dai materiali già pubblici del progetto: il [post del blog](https://enricotoffalini.github.io/blog/posts/soddisfazione-studenti/) e le [slide](https://enricotoffalini.github.io/slides/Soddisfazione-e-Grade-Inflation.pdf).

## Struttura di una pagina tematica

`.palco` (scena interattiva in testata) → `.tesi` (una frase o una domanda) → `.numeri` (tre numeri grandi) → testo con un grafico o un'infografica → `.limiti` → `.qui` (Psicologia a Padova) → `.avanti`.

Altri blocchi: `.quadro` (tabella sì/no colorata, con `[testo]{.si}` e `[testo]{.no}`), `.impila` (tabella che sul telefono diventa un elenco), `.coppia` (due colonne), `.punto` e `.giro` (home).

Titoli e numeri grandi in Archivo stretto, testo in Source Sans Pro. `.piena` porta una sezione a tutta larghezza (solo nella home); `.buio` e `.studenti` ne danno il fondo. Le animazioni si spengono con `prefers-reduced-motion`.

Colori: rosso `#9b0014` per Padova o l'elemento principale, blu `#1f6fb2` per l'Italia o il confronto. Ogni grafico PNG ha una versione `_m` per il telefono, creata da `salva()` e scelta da `telefono.html`.

## Dopo ogni modifica

1. Se cambia un numero, aggiornarlo **ovunque** (`grep` in tutti i `.qmd`, anche nei `fig-alt`), poi in `FONTI.md` e, se serve, in `approfondimenti/dati.qmd`.
2. `Rscript R/figure.R` se sono cambiati i dati, poi `quarto render`.
3. `python controlla.py`, e uno sguardo alle pagine su schermo largo e su telefono.
