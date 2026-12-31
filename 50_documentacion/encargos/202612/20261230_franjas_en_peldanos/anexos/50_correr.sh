#!/bin/bash
# Uso, desde la raiz del repositorio: bash 50_correr.sh pipeline|pruebas|plantado <carpeta de salidas>
# Corre el pipeline completo o las doce pruebas (a la vez), guarda cada salida en la
# carpeta y muestra solo el resultado. Codigo 0 si nada fallo. test_resumenes
# termina en 3 si no hay un navegador que responda: se cuenta aparte. El modo
# plantado da vuelta la leyenda en una copia de la pagina: la prueba tiene que fallar.
modo="$1"; dest="$2"
[ -d "$dest" ] || { echo "falta la carpeta de salidas"; exit 2; }
if [ "$modo" = "pipeline" ]; then
  printf '%s\n' 'source("00_run_all.R")' 'run_all()' > "$dest/pipeline.R"
  Rscript --no-init-file "$dest/pipeline.R" > "$dest/pipeline.txt" 2>&1; rc=$?
  grep -aoE 'Ejecutados: .*' "$dest/pipeline.txt" | tail -1
  grep -aoE 'SLEP [0-9]+ \(filas [0-9]+\), referente [0-9]+ filas' "$dest/pipeline.txt" | tail -1
  echo "codigo $rc"
  exit $rc
fi
if [ "$modo" = "plantado" ]; then
  sed 's/const PELDANOS = CatData.CATEGORIAS.slice().reverse();/const PELDANOS = CatData.CATEGORIAS.slice();/' docs/index.html > "$dest/plantado.html"
  Rscript --no-init-file tests/test_resumenes.R "$dest/plantado.html" > "$dest/plantado.txt" 2>&1; rc=$?
  echo "codigo $rc | nombra la leyenda $(grep -ac 'Leyenda: no va de Alto a Insuficiente' "$dest/plantado.txt")"
  exit 0
fi
[ "$modo" = "pruebas" ] || { echo "modo desconocido"; exit 2; }
PRUEBAS="auditar_cifras spot_check_publicado test_alertas test_trayectorias test_base_nacional_2026 test_postergaciones test_categoria test_auditoria_f3 test_cobertura_parcial test_resumenes test_provisorios test_nombres"
for p in $PRUEBAS; do
  ( Rscript --no-init-file "tests/$p.R" > "$dest/$p.txt" 2>&1; echo $? > "$dest/$p.rc" ) &
done
wait
n=0; mal=0; sin=0; : > "$dest/pruebas_detalle.txt"
for p in $PRUEBAS; do
  n=$((n + 1)); rc=$(cat "$dest/$p.rc")
  linea=$(grep -aE '^=== .*(OK|VERDE)' "$dest/$p.txt" | tail -1)
  if [ "$p" = "test_resumenes" ] && [ "$rc" -eq 3 ]; then sin=1; linea="SIN NAVEGADOR"
  elif [ "$rc" -ne 0 ] || [ -z "$linea" ]; then mal=$((mal + 1)); linea="FALLA (codigo $rc)"; fi
  printf '%s | %s\n' "$p" "$linea" >> "$dest/pruebas_detalle.txt"
  case "$linea" in FALLA*|SIN*) echo "$p: $linea";; esac
done
echo "pruebas $n | fallan $mal | sin navegador $sin"
[ "$mal" -eq 0 ]
