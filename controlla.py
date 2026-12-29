# Controlla il sito compilato: link interni, figure, ancore, link esterni. Uso: python controlla.py
import glob, os, re, sys, urllib.parse, urllib.request, urllib.error
from concurrent.futures import ThreadPoolExecutor

sys.stdout.reconfigure(encoding="utf8")
pagine = glob.glob("docs/*.html") + glob.glob("docs/approfondimenti/*.html")
testo = {os.path.normpath(p): open(p, encoding="utf8").read() for p in pagine}
esterni = {}
rotti = []

for p, x in testo.items():
    for h in re.findall(r'<(?:a|img)\b[^>]*?(?:href|src)="([^"]+)"', x):
        h = h.replace("&amp;", "&")
        if h.startswith("http"):
            esterni.setdefault(h, set()).add(os.path.basename(p))
        elif not h.startswith(("javascript", "mailto", "data:")):
            f, _, ancora = h.partition("#")
            t = os.path.normpath(os.path.join(os.path.dirname(p), urllib.parse.unquote(f))) if f else p
            if not os.path.exists(t): rotti.append((p, h))
            elif ancora and t in testo and f'id="{ancora}"' not in testo[t]: rotti.append((p, h))
    for s in re.findall(r'src="([^"]*figs/[^"]+)\.png"', x):
        m = os.path.join(os.path.dirname(p), s + "_m.png")
        if not os.path.exists(m): rotti.append((p, "manca la versione per telefono: " + s))

print("Pagine:", len(pagine), "| link interni o figure con problemi:", len(rotti))
for r in rotti: print("  ", *r)

def prova(u):
    req = urllib.request.Request(u, headers={"User-Agent": "Mozilla/5.0", "Range": "bytes=0-2000"})
    try: return urllib.request.urlopen(req, timeout=25).status, u
    except urllib.error.HTTPError as e: return e.code, u
    except Exception as e: return type(e).__name__, u

print("Link esterni:", len(esterni))
with ThreadPoolExecutor(8) as pool: esiti = list(pool.map(prova, esterni))
for codice, u in sorted(esiti, key=str):
    if codice not in (200, 206): print("  da aprire a mano" if codice in (202, 403, 429, 503) else "  ROTTO?", codice, u, sorted(esterni[u]))
