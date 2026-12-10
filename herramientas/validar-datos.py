#!/usr/bin/env python3
# Valida los JSON semilla de Policía Local de Quintana de la Serena (sin datos inventados).
import json, pathlib, re, sys
ROOT=pathlib.Path(__file__).resolve().parent.parent
SLUG="quintana_de_la_serena"
EXPECTED_PHONE="924777322"
EXPECTED_EMAIL=""
EXPECTED_ADDR_TOKEN="Plaza de España"
EXPECTED_DOMAIN="quintanadelaserena.org"
FAKE=["Juan Perez","Juan Pérez","Maria Garcia","María García","924050010","924 05 00 10","600123456","600 123 456","pollocal@","112@español.es"]
def digits(p):
    d=re.sub(r"\D","",p or "")
    return d[2:] if len(d)==11 and d.startswith("34") else d
def load(p):
    txt=p.read_text(encoding="utf-8")
    for f in FAKE:
        assert f not in txt, f"dato inventado {f!r} en {p}"
    return json.loads(txt)
a=load(ROOT/"java"/f"contacto_policia_{SLUG}.json")
b=load(ROOT/"dotnet"/f"contacto_policia_{SLUG}.json")
assert a==b, "los JSON de java/ y dotnet/ difieren"
for k in ("source","address","phone","email","schedule","references"):
    assert k in a, f"falta la clave {k}"
assert a["source"].startswith("https://") and EXPECTED_DOMAIN in a["source"], "fuente no oficial"
assert digits(a["phone"])==EXPECTED_PHONE, f"teléfono inesperado: {a['phone']} != {EXPECTED_PHONE}"
assert a["email"]==EXPECTED_EMAIL, "email inesperado"
if EXPECTED_ADDR_TOKEN:
    assert EXPECTED_ADDR_TOKEN in a["address"], "dirección sin el token esperado"
assert a["references"]==[], "sin personas con nombre verificadas: references debe ser []"
print(f"DATOS VÁLIDOS ✅ (Policía Local)")
