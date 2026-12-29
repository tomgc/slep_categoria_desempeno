#!/bin/bash
# Uso, desde la raiz del repositorio: bash 50_correr.sh pipeline|pruebas <carpeta de salidas>
# Corre el pipeline completo o las nueve pruebas, guarda cada salida en la
# carpeta y muestra solo el resultado. Codigo 0 si todo paso.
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
[ "$modo" = "pruebas" ] || { echo "modo desconocido"; exit 2; }
n=0; mal=0; : > "$dest/pruebas_detalle.txt"
for p in auditar_cifras spot_check_publicado test_alertas test_trayectorias test_base_nacional_2026 test_postergaciones test_categoria test_auditoria_f3 test_cobertura_parcial; do
  n=$((n + 1))
  Rscript --no-init-file "tests/$p.R" > "$dest/$p.txt" 2>&1; rc=$?
  linea=$(grep -aE '^=== .*(OK|VERDE)' "$dest/$p.txt" | tail -1)
  if [ $rc -ne 0 ] || [ -z "$linea" ]; then mal=$((mal + 1)); linea="FALLA (codigo $rc)"; fi
  printf '%s | %s\n' "$p" "$linea" >> "$dest/pruebas_detalle.txt"
  [ "${linea#FALLA}" = "$linea" ] || echo "$p: $linea"
done
echo "pruebas $n | fallan $mal"
[ "$mal" -eq 0 ]
