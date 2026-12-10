#!/usr/bin/env bash
# Batería completa: datos + Java + .NET (mismo script en local y en GitHub Actions).
# Uso: ./probar-todo.sh [datos-java]   (datos-java omite la parte .NET, para GitLab CI)
set -u
ROOT="$(cd "$(dirname "$0")" && pwd)"
MODE="${1:-full}"
fail=0
echo "== DATOS =="
python3 "$ROOT/herramientas/validar-datos.py" || fail=1
echo "== JAVA =="
mkdir -p "$ROOT/build-test/classes"
javac -encoding UTF-8 -d "$ROOT/build-test/classes" "$ROOT"/java/src/main/java/quintana/police/*.java || fail=1
if [ $fail -eq 0 ] && command -v mvn >/dev/null 2>&1; then
  (cd "$ROOT/java" && mvn -q package -DskipTests) || { echo "mvn package FALLO"; fail=1; }
fi
if [ $fail -eq 0 ]; then
  TMP="$(mktemp -d)"
  (cd "$TMP" && timeout 120 java -cp "$ROOT/build-test/classes" quintana.police.QuintanaPoliceSearch >salida.txt 2>&1)
  if [ -f "$TMP/contacto_policia_quintana_de_la_serena.json" ] && python3 -m json.tool "$TMP/contacto_policia_quintana_de_la_serena.json" >/dev/null; then
    echo "Java OK (JSON generado en $TMP)"
  else
    echo "Java FALLO: sin JSON válido. Salida:"; cat "$TMP/salida.txt" 2>/dev/null | head -20; fail=1
  fi
  rm -rf "$TMP"
fi
if [ "$MODE" != "datos-java" ]; then
  echo "== .NET =="
  dotnet build "$ROOT/dotnet/dotnet.csproj" -v q --nologo || fail=1
  if [ $fail -eq 0 ]; then
    TMP="$(mktemp -d)"
    (cd "$TMP" && timeout 180 dotnet "$ROOT/dotnet/bin/Debug/net10.0/dotnet.dll" >salida.txt 2>&1)
    if [ -f "$TMP/contacto_policia_quintana_de_la_serena.json" ] && python3 -m json.tool "$TMP/contacto_policia_quintana_de_la_serena.json" >/dev/null; then
      echo ".NET OK (JSON generado en $TMP)"
    else
      echo ".NET FALLO: sin JSON válido. Salida:"; cat "$TMP/salida.txt" 2>/dev/null | head -20; fail=1
    fi
    rm -rf "$TMP"
  fi
fi
rm -rf "$ROOT/build-test"
if [ $fail -eq 0 ]; then echo "✅ TODO FUNCIONA: datos, Java (modo $MODE)"; else echo "❌ HAY FALLOS en las pruebas"; fi
exit $fail
