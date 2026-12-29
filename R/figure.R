# Grafici del sito. Da lanciare dalla cartella principale: Rscript R/figure.R
# Tutti i dati sono pubblici; le fonti sono in approfondimenti/dati.qmd

library(ggplot2)
library(ragg)
systemfonts::register_font("SSP", plain = "R/fonts/source-sans-pro-regular.ttf", bold = "R/fonts/source-sans-pro-semibold.ttf")

rosso = "#9b0014"
blu = "#1f6fb2"
grigio = "#b9b2ae"
testo = "#2b2523"
testo2 = "#6a615d"

tema = theme_minimal(base_size = 14, base_family = "SSP") +
  theme(panel.grid.minor = element_blank(), panel.grid.major = element_line(colour = "#ece8e5", linewidth = 0.4),
        axis.title = element_text(colour = testo2, size = 12), axis.text = element_text(colour = testo, size = 12.5),
        legend.position = "top", legend.justification = "left", legend.title = element_blank(),
        legend.text = element_text(size = 13, colour = testo), legend.margin = margin(0, 0, 0, 0),
        plot.background = element_rect(fill = "white", colour = NA), plot.margin = margin(6, 14, 6, 4))

# due versioni: normale e per il telefono (_m), con eventuali ritocchi in "tel"
salva = function(nome, p, w, h, tel = NULL) {
  ggsave(paste0("figs/", nome, ".png"), p, device = agg_png, width = w, height = h, dpi = 220)
  ggsave(paste0("figs/", nome, "_m.png"), p + theme(legend.location = "plot") + tel, device = agg_png, width = 5.4, height = h, dpi = 220)
}
virgola = function(x, d = 1) formatC(x, format = "f", digits = d, decimal.mark = ",")

#### 110 e lode per gruppo disciplinare, Italia e Padova ####

df = read.csv("data/lode_gruppi_2025.csv")
df = df[!is.na(df$lode_padova), ]
df$gruppo[df$gruppo == "Ingegneria industriale e dell'informazione"] = "Ingegneria industriale e inform."
df$gruppo = factor(df$gruppo, levels = c("Tutti i gruppi", df$gruppo[-1][order(-df$lode_italia[-1])]))
df$gruppo = factor(df$gruppo, levels = rev(levels(df$gruppo)))
long = rbind(data.frame(gruppo = df$gruppo, dove = "Italia", lode = df$lode_italia),
             data.frame(gruppo = df$gruppo, dove = "Padova", lode = df$lode_padova))
grass = ifelse(levels(df$gruppo) %in% c("Tutti i gruppi", "Psicologico"), "bold", "plain")
p = ggplot(df, aes(y = gruppo)) +
  geom_segment(aes(x = lode_padova, xend = lode_italia, yend = gruppo), colour = "#d8d2ce", linewidth = 1.6) +
  geom_point(data = long, aes(x = lode, fill = dove), shape = 21, colour = "white", size = 4.6, stroke = 1) +
  scale_fill_manual(values = c(Italia = blu, Padova = rosso)) +
  scale_x_continuous(limits = c(0, 62), breaks = seq(0, 60, 20), labels = paste0(seq(0, 60, 20), "%"), expand = c(0, 0)) +
  labs(x = "Laureati con 110 e lode", y = NULL) + tema +
  theme(axis.text.y = element_text(face = grass), panel.grid.major.y = element_blank())
salva("lode_gruppi", p, 7, 5)

#### Distribuzione dei voti di laurea, nelle quattro fasce pubblicate da AlmaLaurea ####

# df ha una colonna "riga" (fattore) e le quattro quote; con "livello" fa un pannello per livello
fasce = c("110 e lode" = "lode", "da 105 a 110" = "da105a110", "da 100 a 104" = "da100a104", "meno di 100" = "meno100")
colori = c("110 e lode" = rosso, "da 105 a 110" = "#d0717c", "da 100 a 104" = "#ecc9cd", "meno di 100" = grigio)
barre_fasce = function(df, minimo = 8) { # sotto il minimo la cifra non entra nella barra
  long = do.call(rbind, lapply(names(fasce), function(f) data.frame(riga = df$riga, livello = if (is.null(df$livello)) "" else df$livello, fascia = f, perc = df[[fasce[f]]])))
  long$fascia = factor(long$fascia, levels = rev(names(fasce)))
  long$lab = ifelse(long$perc >= minimo, virgola(long$perc), "")
  p = ggplot(long, aes(perc, riga, fill = fascia)) + geom_col(width = 0.7, colour = "white", linewidth = 0.4) +
    geom_text(aes(label = lab, colour = fascia == "110 e lode"), position = position_stack(vjust = 0.5), size = 4.2, family = "SSP", fontface = "bold", show.legend = FALSE) +
    scale_fill_manual(values = colori, breaks = names(fasce)) + scale_colour_manual(values = c("FALSE" = testo, "TRUE" = "white")) +
    scale_x_continuous(breaks = seq(0, 100, 50), labels = paste0(seq(0, 100, 50), "%"), expand = c(0, 0)) +
    coord_cartesian(clip = "off") + labs(x = "Laureati, per voto di laurea", y = NULL) + tema +
    theme(panel.grid.major = element_blank(), strip.text = element_text(face = "bold", hjust = 0, size = 14, colour = testo),
          legend.location = "plot", legend.key.size = unit(0.9, "lines"), plot.margin = margin(6, 22, 6, 4))
  if (!is.null(df$livello)) p = p + facet_wrap(~livello, ncol = 1)
  p
}
due_righe = guides(fill = guide_legend(nrow = 2, byrow = TRUE)) # legenda sul telefono

df = read.csv("data/lode_livelli_2025.csv")
df$livello = factor(df$livello, levels = c("Triennali", "Magistrali"))
df$riga = factor(df$chi, levels = rev(unique(df$chi)))
salva("lode_livelli", barre_fasce(df), 7, 4.8, tel = due_righe)

it = df[df$chi == "Tutti i corsi, Italia", ]
it$riga = factor(it$livello, levels = c("Magistrali", "Triennali")); it$livello = NULL
salva("voti_fasce", barre_fasce(it), 7, 2.3, tel = due_righe)

# corsi magistrali di Psicologia a Padova, con la media di Psicologia in Italia come riferimento
k = read.csv("data/lode_psicologia_padova_2025.csv")
k = k[order(k$lode), ]
k$riga = paste0(sapply(k$corso, function(x) paste(strwrap(x, 36), collapse = "\n")), " (", k$n, ")")
rif = df[df$livello == "Magistrali" & df$chi == "Psicologia, Italia", ]; rif$riga = "Psicologia, tutta Italia"
k = rbind(rif[, c("riga", fasce)], k[, c("riga", fasce)])
k$riga = factor(k$riga, levels = k$riga)
grass = ifelse(levels(k$riga) == "Psicologia, tutta Italia", "bold", "plain")
salva("lode_psicologia_padova", barre_fasce(k, 10) + theme(axis.text.y = element_text(face = grass)), 7, 6.4)
ggsave("figs/lode_psicologia_padova_m.png", barre_fasce(k, 14) + theme(axis.text.y = element_text(face = grass)) + due_righe, device = agg_png, width = 5.4, height = 6.4, dpi = 220) # meno cifre sul telefono

#### Serie storiche del voto medio ####

df = read.csv("data/voto_italia_serie.csv")
eti = df[df$anno %in% c(2015, 2022, 2025), ]
eti$v = c(-1.2, -1.2, 2.1)
p = ggplot(df, aes(anno, voto)) + geom_line(colour = blu, linewidth = 1.1) +
  geom_point(data = eti, shape = 21, fill = blu, colour = "white", size = 4, stroke = 1) +
  geom_text(data = eti, aes(label = virgola(voto), vjust = v), size = 4.6, family = "SSP", colour = testo) +
  scale_x_continuous(breaks = seq(2015, 2025, 2)) + scale_y_continuous(limits = c(101, 105), breaks = 101:105) +
  labs(x = "Anno di laurea", y = "Voto medio di laurea") + tema
salva("voto_italia", p, 7, 3.4)

df = read.csv("data/voto_psicologia_padova_serie.csv")
eti = df[df$anno %in% c(2005, 2014, 2022, 2025), ]
eti$v = c(-1.2, 2.1, -1.2, 2.1)
p = ggplot(df, aes(anno, voto)) + geom_line(colour = rosso, linewidth = 1.1) +
  geom_point(data = eti, shape = 21, fill = rosso, colour = "white", size = 4, stroke = 1) +
  geom_text(data = eti, aes(label = virgola(voto), vjust = v), size = 4.6, family = "SSP", colour = testo) +
  scale_x_continuous(breaks = seq(2005, 2025, 4)) + scale_y_continuous(limits = c(105, 112), breaks = seq(105, 111, 2)) +
  labs(x = "Anno di laurea", y = "Voto medio di laurea") + tema
salva("voto_psicologia_padova", p, 7, 3.4)

#### 110 e lode anno per anno: stima dal voto medio, Psicologia a Padova e Italia ####

# AlmaLaurea pubblica la quota di lodi solo per il 2025. Quanto cambia la quota per ogni punto di voto medio
# si ricava dal confronto tra atenei nel 2025; si parte poi dal valore osservato e si torna indietro con i voti medi.
stima = function(atenei, serie, lode25, voto25) {
  a = atenei[!is.na(atenei$lode) & atenei$n >= 40 & atenei$voto >= 103, ]
  m = lm(lode ~ voto, data = a, weights = n)
  scarto = sqrt(weighted.mean(resid(m)^2, a$n)) # scarto tipico tra atenei con la stessa media
  s = serie[serie$anno >= 2012, c("anno", "n", "voto")]
  s$voto[s$anno == 2025] = voto25
  s$lode = lode25 + coef(m)["voto"] * (s$voto - voto25)
  oss = s$anno == 2025
  s$min = s$lode - ifelse(oss, 0, scarto)
  s$max = s$lode + ifelse(oss, 0, scarto)
  s$tipo = ifelse(oss, "osservato", "stima")
  s[, c("voto", "lode", "min", "max")] = round(s[, c("voto", "lode", "min", "max")], 1)
  cat("Pendenza", round(coef(m)["voto"], 2), "scarto", round(scarto, 1), "atenei", nrow(a), "\n")
  s
}
media5 = function(s) { u = s[s$anno >= 2021, ]; weighted.mean(u$lode, u$n) } # laureati 2021-2025

da = read.csv("data/lode_psicologia_atenei_2025.csv")
pd = stima(da, read.csv("data/voto_psicologia_padova_serie.csv"), da$lode[da$ateneo == "Padova"], da$voto[da$ateneo == "Padova"])
write.csv(pd, "data/lode_psicologia_padova_stima.csv", row.names = FALSE, quote = FALSE)

# Italia: nel 2025 entrano due atenei telematici, tolti per poter confrontare gli anni
at = read.csv("data/lode_atenei_2025.csv")
at = at[!grepl("telematica", at$ateneo) & !is.na(at$lode), ]
si = read.csv("data/voto_magistrali_italia_serie.csv")
si$n[si$anno == 2025] = sum(at$n)
it = stima(at, si, weighted.mean(at$lode, at$n), weighted.mean(at$voto, at$n))
write.csv(it, "data/lode_italia_stima.csv", row.names = FALSE, quote = FALSE)
cat("Media 2021-2025: Psicologia Padova", round(media5(pd), 1), "Italia", round(media5(it), 1), "\n")

# gli stessi numeri per il grafico interattivo della home (soffitto.html)
# il 2025 è il dato pubblicato da AlmaLaurea: per l'Italia comprende i due atenei telematici, tolti invece dalla serie e dalla media
pubblicato = read.csv("data/lode_gruppi_2025.csv"); pubblicato = pubblicato$lode_italia[pubblicato$gruppo == "Tutti i gruppi"]
js = function(s, u) paste0("{anni:[", paste(s$anno, collapse = ","), "],lode:[", paste(ifelse(s$anno == 2025, u, s$lode), collapse = ","), "],media:", round(media5(s), 1), "}")
cat("<!-- generato da R/figure.R, non modificare -->\n<script>var serieLode = {padova:", js(pd, pd$lode[pd$anno == 2025]), ",italia:", js(it, pubblicato), "};</script>\n", sep = "", file = "soffitto_dati.html")

# 110 e lode per area (Padova) e per corso (Psicologia, Padova), per le scene di voti.qmd e padova.qmd (scene.html)
g = read.csv("data/lode_gruppi_2025.csv"); g = g[!is.na(g$lode_padova) & g$gruppo != "Tutti i gruppi", ]; g = g[order(g$lode_padova), ]
brevi = c("Agrario-forestale e veterinario" = "Agraria e veterinaria", "Architettura e ingegneria civile" = "Architettura e ing. civile", "Economico" = "Economia", "Educazione e formazione" = "Educazione",
          "Informatica e tecnologie ICT" = "Informatica", "Ingegneria industriale e dell'informazione" = "Ingegneria industriale", "Letterario-umanistico" = "Lettere", "Linguistico" = "Lingue",
          "Medico-sanitario e farmaceutico" = "Medico-sanitaria", "Politico-sociale e comunicazione" = "Politico-sociale", "Psicologico" = "Psicologia", "Scientifico" = "Scienze")
k = read.csv("data/lode_psicologia_padova_2025.csv"); k = k[order(k$lode), ]
k = rbind(data.frame(corso = "Tutte le magistrali di Psicologia", da[da$ateneo == "Padova", c("n", "lode")]), k[, c("corso", "n", "lode")]) # il totale sta per primo: la scena si apre lì
cat("<script>var lodeGruppi = [", paste0("{nome:\"", brevi[g$gruppo], "\",lode:", g$lode_padova, ",italia:", g$lode_italia, "}", collapse = ","), "], lodeCorsi = [",
    paste0("{nome:\"", k$corso, "\",lode:", k$lode, ",n:", k$n, "}", collapse = ","), "];</script>\n", sep = "", file = "soffitto_dati.html", append = TRUE)

pd$dove = "Psicologia, Padova"; it$dove = "Tutte le magistrali, Italia"
df = rbind(pd, it)
st = df[df$tipo == "stima", ]
col = c("Psicologia, Padova" = rosso, "Tutte le magistrali, Italia" = blu)
eti = pd[pd$anno %in% c(2014, 2022, 2025), ]
eti$lab = ifelse(eti$tipo == "stima", paste0("circa ", round(eti$lode), "%"), paste0(virgola(eti$lode), "%"))
eti$y = ifelse(eti$anno == 2014, eti$min - 3, ifelse(eti$anno == 2022, eti$max + 3, eti$lode - 4.5))
p = ggplot(df, aes(anno, lode, colour = dove)) +
  geom_ribbon(data = st, aes(ymin = min, ymax = max, fill = dove), colour = NA, alpha = 0.13, show.legend = FALSE) +
  geom_line(linewidth = 1, linetype = "42", show.legend = FALSE) +
  geom_point(data = st, shape = 21, fill = "white", size = 3.4, stroke = 1.1, show.legend = FALSE) +
  geom_point(data = df[df$tipo == "osservato", ], size = 4) +
  geom_text(data = eti, aes(y = y, label = lab), size = 4.8, family = "SSP", fontface = "bold", show.legend = FALSE) +
  scale_colour_manual(values = col, aesthetics = c("colour", "fill")) +
  scale_x_continuous(breaks = seq(2013, 2025, 3), limits = c(2011.8, 2025.7)) +
  scale_y_continuous(limits = c(0, 65), breaks = seq(0, 60, 20), labels = paste0(seq(0, 60, 20), "%"), expand = c(0, 0)) +
  labs(x = "Anno di laurea", y = "Laureati con 110 e lode") + tema
salva("lode_psicologia_padova_stima", p, 7, 4.4)

#### Distribuzione dei voti d'esame a Psicologia ####

df = read.csv("data/ects_psicologia_padova_2526.csv")
long = rbind(data.frame(voto = df$voto, corso = "Triennali (L-24)", n = df$triennale_L24),
             data.frame(voto = df$voto, corso = "Magistrali (LM-51)", n = df$magistrale_LM51))
long$perc = 100 * long$n / ave(long$n, long$corso, FUN = sum)
long$voto = factor(long$voto, levels = c(18:30, "30L"))
long$corso = factor(long$corso, levels = c("Triennali (L-24)", "Magistrali (LM-51)"))
long$alto = long$voto %in% c(27:30, "30L")
p = ggplot(long, aes(voto, perc, fill = alto)) + geom_col(width = 0.78, show.legend = FALSE) + facet_wrap(~corso, ncol = 1) +
  scale_fill_manual(values = c("FALSE" = grigio, "TRUE" = rosso)) +
  scale_y_continuous(breaks = c(0, 10, 20), labels = c("0%", "10%", "20%"), limits = c(0, 21), expand = c(0, 0)) +
  labs(x = "Voto d'esame", y = "Esami superati") + tema +
  theme(panel.grid.major.x = element_blank(), strip.text = element_text(face = "bold", hjust = 0, size = 14, colour = testo))
salva("voti_esami_psicologia", p, 7, 5)

#### Bologna, da sei a tre appelli ####

df = read.csv("data/bologna_appelli.csv")
df$esito = factor(df$esito, levels = rev(df$esito))
df$lab = paste0(ifelse(df$relativo > 0, "+", "\u2212"), abs(df$relativo), "%")
p = ggplot(df, aes(relativo, esito)) + geom_col(fill = rosso, width = 0.55) + geom_vline(xintercept = 0, colour = testo2, linewidth = 0.5) +
  geom_text(aes(label = lab, hjust = ifelse(relativo > 0, -0.2, 1.2)), size = 4.8, family = "SSP", colour = testo) +
  scale_x_continuous(limits = c(-44, 44), breaks = seq(-40, 40, 20), labels = c("\u221240%", "\u221220%", "0", "+20%", "+40%")) +
  labs(x = "Variazione stimata rispetto al livello di partenza", y = NULL) + tema + theme(panel.grid.major.y = element_blank())
salva("bologna_appelli", p, 7, 3.6, tel = list(labs(x = "Variazione stimata"), scale_x_continuous(limits = c(-52, 56), breaks = c(-40, 0, 40), labels = c("\u221240%", "0", "+40%"))))

#### Opinioni degli studenti, voti ed esame esterno: solo Gilbert e Gilbert 2025 (una figura, uno studio) ####

df = read.csv("data/opinioni_apprendimento.csv")
df = df[df$studio == "Gilbert e Gilbert 2025", ]
df$riga = factor(c("Con il voto\ndato nel corso", "Con l'esame\nnazionale esterno"), levels = c("Con l'esame\nnazionale esterno", "Con il voto\ndato nel corso"))
df$lab = ifelse(df$valore > 0, paste0("+", virgola(df$valore, 2)), sub("-", "\u2212", virgola(df$valore, 2)))
p = ggplot(df, aes(valore, riga, fill = tipo)) + geom_col(width = 0.6, show.legend = FALSE) + geom_vline(xintercept = 0, colour = testo2, linewidth = 0.5) +
  geom_text(aes(label = lab, hjust = ifelse(valore > 0, -0.2, 1.2)), size = 5.4, family = "SSP", fontface = "bold", colour = testo) +
  scale_fill_manual(values = c("Voto assegnato nel corso" = grigio, "Apprendimento misurato da altri" = rosso)) +
  scale_x_continuous(limits = c(-0.5, 0.5), breaks = seq(-0.4, 0.4, 0.2), labels = c("\u22120,4", "\u22120,2", "0", "0,2", "0,4")) +
  labs(x = "Correlazione con il gradimento del corso", y = NULL) + tema + theme(panel.grid.major.y = element_blank(), axis.text.y = element_text(size = 14))
salva("opinioni_apprendimento", p, 7, 2.6)

#### Biscotti: solo Hessler e colleghi 2018 ####

df = read.csv("data/soddisfazione_biscotti.csv")
df$giudizio = factor(df$giudizio, levels = rev(df$giudizio))
p = ggplot(df, aes(d, giudizio)) + geom_col(width = 0.6, fill = rosso) +
  geom_text(aes(label = paste0("+", virgola(d, 2))), hjust = -0.2, size = 5.4, family = "SSP", fontface = "bold", colour = testo) +
  scale_x_continuous(limits = c(0, 0.82), expand = c(0, 0)) + labs(x = NULL, y = NULL) + tema +
  theme(panel.grid.major = element_blank(), axis.text.x = element_blank(), axis.text.y = element_text(size = 15))
salva("biscotti", p, 7, 2.3, scale_x_continuous(limits = c(0, 1), expand = c(0, 0)))

#### Cento laureati: 41 (home), 16 e 60 (percentili) ####

x = rep(0:19, 5) * 20 + 10
y = rep(0:4, each = 20) * 20 + 10
cento = data.frame(x, y)
cento = cento[order(cento$x, cento$y), ]
for (n in c(41, 16, 60)) {
  col = c(rep(rosso, n), rep("#ddd6d1", 100 - n))
  svg = paste0('<circle cx="', cento$x, '" cy="', cento$y, '" r="7.6" fill="', col, '"/>', collapse = "")
  cat('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 100" role="img" aria-label="Cento cerchi, ', n, ' dei quali rossi">', svg, "</svg>\n", sep = "", file = ifelse(n == 41, "figs/cento.svg", paste0("figs/cento_", n, ".svg")))
}
