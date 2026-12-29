"""Genera le anteprime social: il laureificio, una spirale di cartellini accanto al titolo, su fondo rosso pieno.
Uso, dalla radice del progetto: python social.py; quarto render. Servono Pillow e Chrome (o Edge)."""
import math, os, random, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from PIL import Image

# pagina: righe del titolo, scritte dei cartellini (riga piccola, riga grande). Niente cifre che possano invecchiare.
lode = [("Laurea magistrale", "110 e lode")]
pagine = {
    "index": (["Il valore", "del voto"], lode),
    "voti": (["Quanto vale", "la lode?"], lode + [("Esame", "30 e lode")]),
    "fondi": (["Che cosa", "finanzia", "lo Stato?"], [("Fondi", "+ crediti"), ("Fondi", "+ iscritti"), ("Fondi", "+ soddisfatti"), ("Competenze", "non rilevate")]),
    "opinioni": (["Chi valuta", "chi?"], [("Soddisfazione", "decisamente sì"), ("Soddisfazione", "più sì che no"), ("Voto", "30 e lode")]),
    "premi": (["Un premio", "a chi piace", "di più?"], [("Premio", "500 euro"), ("Attestato", "di merito"), ("Soddisfazione", "10")]),
    "appelli": (["Quanti", "appelli", "servono?"], [("Gennaio", "appello"), ("Febbraio", "appello"), ("Giugno", "appello"), ("Luglio", "appello"), ("Settembre", "appello"), ("Prossima volta", "riprovo")]),
    "padova": (["I voti a", "Psicologia", "a Padova"], [("Psicologia, Padova", "110 e lode"), ("Esame", "30 e lode"), ("Esame", "30")]),
    "spunti": (["Da dove", "si comincia?"], [("Quale", "comportamento?"), ("Con quali", "effetti?"), ("Con quali", "prove?"), ("E se non", "funziona?")]),
    "fuoricorso": (["Perché conta", "finire", "in tempo?"], [("Studente", "in corso"), ("Studente", "fuori corso"), ("Presto,", "laurearsi!")]),
    "obiezioni": (["Sì, ma…"], [("Obiezione", "sì, ma…"), ("Obiezione", "e allora?"), ("Obiezione", "non è vero"), ("Obiezione", "dipende")]),
    "percentili": (["In quanti", "hanno preso", "il mio voto?"], lode + [("Nello stesso corso", "e gli altri?")]),
    "ricerche": (["Che cosa", "dicono", "gli studi?"], [("Studio", "correlazione"), ("Studio", "esperimento"), ("Studio", "meta-analisi"), ("In aula", "biscotti")]),
    "dati": (["Come si", "rifanno", "i conti?"], [("Fonte", "AlmaLaurea"), ("Fonte", "ANVUR"), ("Fonte", "ministero"), ("Calcolo", "nostro")]),
}
colori = [("#fff", "#9b0014", "#6a615d")] * 6 + [("#2b2523", "#fff", "#d8cfca")]  # fondo, scritta, riga piccola
L, A, CX, CY = 1200, 630, 920, 315  # misure e centro del vortice

stile = """
@font-face { font-family: Archivo; src: url("FONT/archivo.woff2"); font-weight: 100 900; font-stretch: 62% 125%; }
@font-face { font-family: Source; src: url("FONT/source-sans-pro-semibold.woff"); font-weight: 600; }
body { margin: 0; width: 1200px; height: 630px; overflow: hidden; background: #9b0014; position: relative; }
.c { position: absolute; left: 0; top: 0; width: 270px; height: 128px; margin: -64px 0 0 -135px; box-sizing: border-box; padding: 15px 18px; }
.c small { display: block; font: 600 18px/1 Source; margin-bottom: 9px; }
.c b { display: block; font: 900 62px/1 Archivo; font-stretch: 66%; letter-spacing: -0.02em; white-space: nowrap; transform-origin: 0 0; }
.t { position: absolute; left: 60px; top: 50%; transform: translateY(-50%); color: #fff; }
.t i { display: block; font: 900 30px/1 Archivo; font-stretch: 70%; margin-bottom: 16px; }
.t b { display: block; font: 900 100px/0.87 Archivo; font-stretch: 68%; letter-spacing: -0.025em; white-space: nowrap; }
"""

def cartellini(nome, scritte):
    caso = random.Random(nome); fuori = []
    # tre bracci di spirale: i cartellini seguono la curva e crescono verso l'esterno, ma nessuno è capovolto
    for braccio in range(3):
        r, a = 62.0, braccio * math.pi * 2 / 3
        while r < 700:
            k = r / 500
            x, y = CX + r * math.cos(a), CY + r * math.sin(a)
            if x - 150 * k > 610 and x < L + 150 * k and -150 * k < y < A + 150 * k:  # a sinistra resta libero il titolo
                f, testo, sopra = caso.choice(colori); piccola, grande = caso.choice(scritte)
                giro = (math.degrees(a) + 101 + 90) % 180 - 90
                fuori.append((r, f'<div class="c" style="background:{f};color:{testo};transform:translate({x:.0f}px,{y:.0f}px) rotate({giro:.1f}deg) scale({k:.3f})"><small style="color:{sopra}">{piccola}</small><b>{grande}</b></div>'))
            a += 0.6; r *= math.exp(0.2 * 0.6)
    return "".join(x for _, x in sorted(fuori, key=lambda x: x[0]))

def pagina_html(nome):
    titolo, scritte = pagine[nome]
    corpo = 140 if len(titolo) == 2 else 170 if len(titolo) == 1 else 112
    marchio = "" if nome == "index" else "<i>Il valore del voto</i>"
    return f"""<!DOCTYPE html><meta charset="utf-8"><style>{stile.replace("FONT", Path("assets/fonts").resolve().as_uri())}</style>
{cartellini(nome, scritte)}
<div class="t">{marchio}{"".join(f'<b style="font-size:{corpo}px">{x}</b>' for x in titolo)}</div>
<script>document.fonts.ready.then(function () {{ // scritte lunghe: si stringono fino a stare nel cartellino
  document.querySelectorAll(".c b").forEach(function (b) {{ var r = document.createRange(); r.selectNodeContents(b); b.style.fontSize = Math.min(76, 62 * 234 / misura(b)) + "px"; }});
  var t = document.querySelector(".t"), m = Math.max.apply(null, [].map.call(t.querySelectorAll("b"), misura));
  if (m > 540) t.querySelectorAll("b").forEach(function (b) {{ b.style.fontSize = parseFloat(b.style.fontSize) * 540 / m + "px"; }});
}});
function misura(b) {{ var s = document.createElement("span"); s.textContent = b.textContent; b.textContent = ""; b.appendChild(s); return s.offsetWidth; }}
</script>"""

def browser():
    for p in ("chrome", "google-chrome", "chromium", "msedge"):
        if shutil.which(p): return shutil.which(p)
    for base in (os.environ.get("ProgramFiles", ""), os.environ.get("ProgramFiles(x86)", "")):
        for p in ("Google/Chrome/Application/chrome.exe", "Microsoft/Edge/Application/msedge.exe"):
            if (Path(base) / p).exists(): return str(Path(base) / p)
    sys.exit("Serve Chrome o Edge")

def foto(nome):
    f, png = tmp / f"{nome}.html", tmp / f"{nome}.png"
    f.write_text(pagina_html(nome), encoding="utf8")
    subprocess.run([chrome, "--headless=new", f"--user-data-dir={tmp / ('profilo_' + nome)}", "--allow-file-access-from-files", "--hide-scrollbars", "--window-size=1200,800",
                    "--force-device-scale-factor=2", "--virtual-time-budget=3000", f"--screenshot={png}", f.as_uri()], check=True, capture_output=True, timeout=60)
    im = Image.open(png).convert("RGB").crop((0, 0, 2 * L, 2 * A)).resize((L, A), Image.Resampling.LANCZOS)
    im.save(Path("assets/social") / f"{nome}.jpg", quality=80, subsampling=0, optimize=True, progressive=True)  # sotto i 300 KB, per WhatsApp

chrome = browser()
with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as t:
    tmp = Path(t)
    with ThreadPoolExecutor(4) as pool: list(pool.map(foto, sys.argv[1:] or pagine))
print("Anteprime fatte")
