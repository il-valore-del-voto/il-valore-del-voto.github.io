# Il valore del voto

Sito-manifesto su voti, incentivi e formazione all'università. Nasce a Psicologia, a Padova. Usa solo fonti pubbliche.

- **Compilare:** `quarto render` (risultato in `docs/`). Anteprima: `quarto preview`.
- **Rifare i grafici:** `Rscript R/figure.R` dalla cartella principale (servono `ggplot2`, `ragg`, `systemfonts`). Legge `data/`, scrive in `figs/`.
- **Rifare le anteprime social** con `python social.py` (servono Pillow e Chrome o Edge), poi `quarto render`. Per rifarne solo alcune: `python social.py index voti`. Ogni pagina indica la copertina e il testo alternativo in `image` e `image-alt`. Se cambia il dominio, aggiornare `site-url` in `_quarto.yml` e gli indirizzi in `icone.html`.
- **Pubblicare con GitHub Pages:** Settings > Pages > Deploy from a branch > `main`, cartella `/docs`.
- **Controllare:** `python controlla.py` (link, figure, ancore).

Pagine principali nella cartella radice, approfondimenti in `approfondimenti/`. Da dove viene ogni numero e come si aggiorna: `FONTI.md`. Regole per chi modifica il sito, persone o agenti: `AGENTS.md`.

Font: Source Sans Pro (licenza OFL, in `assets/fonts/LICENSE`) e Archivo (licenza OFL, in `assets/fonts/LICENSE-Archivo.txt`).
