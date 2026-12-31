# Estructura actual — slep_categoria_desempeno

- **Raiz:** `slep_categoria_desempeno`
- **Fecha:** 2026-12-31 09:43:49
- **Totales:** 75 carpetas, 443 archivos
- **Nota:** todos los datos son publicos (Agencia de Calidad) y se versionan en el repo.

## Arbol

```
slep_categoria_desempeno/
├── .github/
│   └── workflows/
│       └── validacion_seguridad.yml  (2.61K)
├── 10_utils/
│   ├── 10_alertas.R  (11.4K)
│   ├── 10_categoria.R  (5.24K)
│   ├── 10_configuracion.R  (2.59K)
│   ├── 10_locale.R  (11.5K)
│   ├── 10_nombres_canonico.R  (14.8K)
│   ├── 10_reglas_nombres.yml  (20.7K)
│   ├── 10_utils.R  (1.8K)
│   ├── 10_validar_portabilidad.R  (16.4K)
│   ├── d3.min.js  (273K)
│   ├── pako.min.js  (45.8K)
│   ├── react-dom.production.min.js  (129K)
│   └── react.production.min.js  (10.5K)
├── 20_insumos/
│   ├── auxiliares/
│   │   ├── .gitkeep  (0)
│   │   ├── 20261126_directorio_slep_total_comuna.xlsx  (60.4K)
│   │   ├── 20261229_postergaciones_traspaso_slep.csv  (2.69K)
│   │   ├── 31_depurar_directorio_oficial.R  (4.19K)
│   │   ├── caracterizacion_establecimientos.xlsx  (16.5K)
│   │   ├── condiciones_uso_bd.doc  (738K)
│   │   ├── diccionario_territorios.xlsx  (16.8K)
│   │   ├── directorio_oficial_ee_publico.csv  (3.42M)
│   │   ├── glosas_directorio_oficial_ee.pdf  (457K)
│   │   ├── rex_1440.pdf  (995K)
│   │   ├── rex_1459.pdf  (3.16M)
│   │   └── rex_589.pdf  (2.68M)
│   ├── 20261210_dep_cd_basica_2019_2026.xlsx  (13.9K)
│   ├── 20261210_dep_cd_media_2019_2026.xlsx  (13.9K)
│   ├── cdb_2016.xlsx  (398K)
│   ├── cdb_2017.xlsx  (344K)
│   ├── cdb_2018.xlsx  (390K)
│   ├── cdb_2019.xlsx  (376K)
│   ├── cdb_2026.xlsx  (306K)
│   ├── cdm_2017.xlsx  (132K)
│   ├── cdm_2018.xlsx  (155K)
│   ├── cdm_2019.xlsx  (151K)
│   ├── cdm_2026.xlsx  (134K)
│   ├── matricula_rbd_ense.parquet  (767K)
│   └── matricula_rbd_grado.parquet  (1.47M)
├── 30_procesamiento/
│   ├── .gitkeep  (0)
│   ├── 30_construir_auxiliares.R  (23.4K)
│   ├── 31_leer_normalizar.R  (19.4K)
│   ├── 32_agregar_territorial.R  (17.4K)
│   ├── 33_app.jsx  (134K)
│   ├── 33_generar_html.R  (25.4K)
│   ├── 33_motor_template.html  (178K)
│   ├── 34_exportar_contrato_categoria.R  (5.14K)
│   ├── 35_generar_trayectorias.R  (7.92K)
│   └── 35_trayectorias_template.html  (23.1K)
├── 40_salidas/
│   ├── intermedios/
│   │   ├── .gitkeep  (0)
│   │   ├── categoria_rbd.parquet  (412K)
│   │   ├── categoria_sin_vigente.parquet  (15.1K)
│   │   ├── categoria_territorial.parquet  (49K)
│   │   ├── comunas_chile.parquet  (7.3K)
│   │   ├── establecimientos_chile.parquet  (260K)
│   │   └── sleps_chile.parquet  (74.2K)
│   ├── categoria_rbd_contrato.parquet  (158K)
│   ├── motor_categoria.html  (1.97M)
│   └── trayectorias.html  (39.1K)
├── 50_documentacion/
│   ├── activa/
│   │   ├── decisiones/
│   │   │   ├── 20260611_decision_nombres_establecimientos.md  (2K)
│   │   │   ├── 20260611_decision_sin_gse.md  (2.25K)
│   │   │   ├── 20260612_auditoria_migracion_github.md  (5.84K)
│   │   │   ├── 20260612_decision_cobertura_temporal.md  (2.17K)
│   │   │   ├── 20260612_decision_licencia.md  (1.89K)
│   │   │   ├── 20260612_decision_modelo_pages.md  (1.76K)
│   │   │   ├── 20260612_decision_paleta_categorias.md  (2.04K)
│   │   │   ├── 20260612_decision_visibilidad_repo.md  (1.97K)
│   │   │   ├── 20260613_decision_cobertura_matricula_2025.md  (3.7K)
│   │   │   ├── 20260613_decision_granularidad_matricula.md  (14.9K)
│   │   │   ├── 20260613_decision_procedencia_insumo_matricula.md  (4.94K)
│   │   │   ├── 20260618_decision_plan_c3_eliminar_babel.md  (8.56K)
│   │   │   ├── 20260619_decision_portabilidad_cross_os.md  (3.6K)
│   │   │   ├── 20260619_reconstruccion_app_jsx.md  (2.07K)
│   │   │   ├── 20260925_decision_contraste_texto_categorias.md  (4.07K)
│   │   │   ├── 20260925_decision_paleta_categorias_v2.md  (5.89K)
│   │   │   ├── 20260926_decision_segunda_senal_trayectoria.md  (2.71K)
│   │   │   ├── 20261210_decision_alertas_motor.md  (4.13K)
│   │   │   ├── 20261210_decision_nombres_canonicos.md  (3.11K)
│   │   │   ├── 20261210_decision_vigencia_por_territorio.md  (2.44K)
│   │   │   ├── 20261211_decision_pulido_motor.md  (3.36K)
│   │   │   ├── 20261211_decision_trayectorias.md  (3.78K)
│   │   │   ├── 20261216_decision_slep_traspaso_2027.md  (4.63K)
│   │   │   ├── 20261217_decision_avances_y_alertas.md  (5.87K)
│   │   │   ├── 20261217_decision_etiquetas_categoria.md  (3.76K)
│   │   │   ├── 20261218_decision_ajustes_avances_y_alertas.md  (4.54K)
│   │   │   ├── 20261218_decision_cobertura_2026_region_valparaiso.md  (3.2K)
│   │   │   ├── 20261229_decision_base_nacional_2026.md  (4.47K)
│   │   │   ├── 20261229_decision_postergaciones_traspaso.md  (6.11K)
│   │   │   ├── 20261230_decision_anio_en_curso_2027.md  (2.29K)
│   │   │   ├── 20261230_decision_comparacion_todas_dependencias.md  (4.05K)
│   │   │   ├── 20261230_decision_criterios_avances_y_alertas.md  (5.75K)
│   │   │   ├── 20261230_decision_franjas_en_peldanos.md  (4.2K)
│   │   │   ├── 20261230_decision_medio_bajo_provisorio.md  (2.81K)
│   │   │   ├── 20261230_decision_nombres_establecimientos.md  (2.52K)
│   │   │   ├── 20261230_decision_resumenes_y_presentacion.md  (1.76K)
│   │   │   ├── 20261230_decision_separadores_y_palabras_completas.md  (1.79K)
│   │   │   └── 20261230_decision_sin_referencias_a_herramientas.md  (1.32K)
│   │   ├── 50_contrato_categoria_desempeno_v2.md  (4.31K)
│   │   ├── 50_corpus_evidencia_categoria_desempeno.md  (23.4K)
│   │   ├── 50_datos_versionados_autorizados.md  (6.59K)
│   │   ├── 50_excepciones_estructura.md  (1.07K)
│   │   ├── 50_locale_utf8.md  (6.03K)
│   │   ├── 50_metodologia_categoria_desempeno.md  (29.2K)
│   │   ├── 50_ordenacion_repositorio.md  (2.3K)
│   │   ├── 50_resena_slep_categoria_desempeno.md  (8.14K)
│   │   ├── backlog_acumulativo.md  (109K)
│   │   ├── ESTADO.md  (1.14K)
│   │   ├── gobernanza_datos.md  (6.34K)
│   │   ├── POLITICA_PROYECTO.md  (77.7K)
│   │   └── SETTINGS_Y_PROMPTS_OPERACIONALES.md  (159K)
│   ├── andamios/
│   │   ├── logs/
│   │   │   └── cierres_log.md  (39.9K)
│   │   ├── .gitkeep  (0)
│   │   ├── 20260701_investigacion_previa_categoria.md  (21.4K)
│   │   ├── 20260925_auditoria_contraste_motor.md  (12.1K)
│   │   ├── 20260925_cabeceras_variante.png  (234K)
│   │   ├── 20260925_errores_asistente_sesion31.md  (5.2K)
│   │   ├── 20260925_errores_asistente_sesion32.md  (10.5K)
│   │   ├── 20260925_plan_alineamiento_motores.md  (33.6K)
│   │   ├── 20261209_errores_asistente_sesion33.md  (11.1K)
│   │   ├── 20261209_pendientes_sesion33.md  (5.28K)
│   │   ├── 20261210_errores_asistente_sesion34.md  (4.37K)
│   │   ├── 20261210_pendientes_sesion34.md  (6.42K)
│   │   ├── 20261211_errores_asistente_sesion35.md  (1.86K)
│   │   ├── 20261216_errores_asistente_sesion36.md  (15K)
│   │   ├── 20261217_iniciativa_alineamiento_y_datos_canonicos.md  (4.03K)
│   │   ├── 20261217_linea_editorial_alertas.md  (4.7K)
│   │   ├── 20261218_diseno_avances_y_alertas.md  (10.7K)
│   │   ├── 20261229_errores_asistente_sesion37.md  (18.3K)
│   │   ├── 20261229_pendientes_sesion37.md  (28K)
│   │   ├── 20261230_coordinacion_productos_simce.md  (2.51K)
│   │   ├── 20261230_franjas_avances_y_alertas.png  (290K)
│   │   ├── 20261230_franjas_comparar_territorios.png  (280K)
│   │   ├── 20261230_franjas_en_peldanos.png  (363K)
│   │   ├── 20261230_franjas_por_territorio.png  (378K)
│   │   ├── 20261230_franjas_trayectorias.png  (307K)
│   │   ├── 20261230_maqueta_filtro_dependencias.png  (362K)
│   │   ├── 20261230_maqueta_referencia_regional.png  (333K)
│   │   ├── 20261230_maqueta_separadores.png  (255K)
│   │   ├── 20261230_opciones_trayectoria.png  (445K)
│   │   ├── 20261231_arreglo_safari_franjas.patch  (4.71K)
│   │   └── paquete_cierre_v37.md  (58.8K)
│   ├── decisiones/
│   │   └── 50_equivalencia_firma.txt  (22.4K)
│   ├── encargos/
│   │   ├── 202612/
│   │   │   ├── 20261209_ordenacion_repositorio/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (1.03K)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (132)
│   │   │   │   │   ├── 50_censo_final.md  (2.27K)
│   │   │   │   │   ├── 50_censo_inicial.md  (2.15K)
│   │   │   │   │   ├── 50_r_inventario.txt  (1.63K)
│   │   │   │   │   └── 50_versionado_inicial.txt  (2)
│   │   │   │   ├── 50_encargo.md  (128K)
│   │   │   │   ├── 50_evaluacion.md  (2.66K)
│   │   │   │   └── 50_log.md  (57K)
│   │   │   ├── 20261210_alertas_motor/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (339)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (132)
│   │   │   │   │   └── 50_r_inventario.txt  (1.58K)
│   │   │   │   ├── 50_encargo.md  (179K)
│   │   │   │   ├── 50_evaluacion.md  (3K)
│   │   │   │   └── 50_log.md  (50.5K)
│   │   │   ├── 20261210_categoria_2026_costa_central/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (580)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (132)
│   │   │   │   │   └── 50_r_inventario.txt  (2.01K)
│   │   │   │   ├── 50_encargo.md  (191K)
│   │   │   │   ├── 50_evaluacion.md  (2.85K)
│   │   │   │   └── 50_log.md  (57K)
│   │   │   ├── 20261210_nombres_canonicos/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (270)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (132)
│   │   │   │   │   └── 50_r_inventario.txt  (1.85K)
│   │   │   │   ├── 50_encargo.md  (133K)
│   │   │   │   ├── 50_evaluacion.md  (2.78K)
│   │   │   │   └── 50_log.md  (50.7K)
│   │   │   ├── 20261211_pulido_motor/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (416)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │   │   │   └── 50_r_inventario.txt  (2.42K)
│   │   │   │   ├── 50_encargo.md  (157K)
│   │   │   │   ├── 50_evaluacion.md  (3.46K)
│   │   │   │   └── 50_log.md  (50.9K)
│   │   │   ├── 20261211_trayectorias/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (384)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │   │   │   └── 50_r_inventario.txt  (2.1K)
│   │   │   │   ├── 50_encargo.md  (182K)
│   │   │   │   ├── 50_evaluacion.md  (3.96K)
│   │   │   │   └── 50_log.md  (54.7K)
│   │   │   ├── 20261216_slep_dc1_cartera/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (226)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │   │   │   └── 50_r_inventario.txt  (2.62K)
│   │   │   │   ├── 50_encargo.md  (145K)
│   │   │   │   ├── 50_evaluacion.md  (3.26K)
│   │   │   │   └── 50_log.md  (58.7K)
│   │   │   ├── 20261216_slep_traspaso_2027/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (226)
│   │   │   │   │   └── 50_0_entorno_esperado.txt  (94)
│   │   │   │   ├── 50_encargo.md  (138K)
│   │   │   │   ├── 50_evaluacion.md  (2.97K)
│   │   │   │   └── 50_log.md  (25.9K)
│   │   │   ├── 20261216_slep_traspaso_2027_bis/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (226)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │   │   │   └── 50_r_inventario.txt  (2.03K)
│   │   │   │   ├── 50_encargo.md  (139K)
│   │   │   │   ├── 50_evaluacion.md  (3.05K)
│   │   │   │   └── 50_log.md  (58.5K)
│   │   │   ├── 20261217_avances_y_alertas/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (338)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │   │   │   └── 50_r_inventario.txt  (2.09K)
│   │   │   │   ├── 50_encargo.md  (265K)
│   │   │   │   ├── 50_evaluacion.md  (6.31K)
│   │   │   │   └── 50_log.md  (76.4K)
│   │   │   ├── 20261217_etiquetas_categoria/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (318)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │   │   │   └── 50_r_inventario.txt  (2.85K)
│   │   │   │   ├── 50_encargo.md  (158K)
│   │   │   │   ├── 50_evaluacion.md  (3.82K)
│   │   │   │   └── 50_log.md  (60.7K)
│   │   │   ├── 20261218_ajustes_avances_y_alertas/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (258)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │   │   │   └── 50_r_inventario.txt  (1.86K)
│   │   │   │   ├── 50_encargo.md  (227K)
│   │   │   │   ├── 50_evaluacion.md  (5.38K)
│   │   │   │   └── 50_log.md  (64.5K)
│   │   │   ├── 20261218_cobertura_2026_region_valparaiso/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_alcance.txt  (488)
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │   │   │   └── 50_r_inventario.txt  (2.17K)
│   │   │   │   ├── 50_encargo.md  (163K)
│   │   │   │   ├── 50_evaluacion.md  (5.44K)
│   │   │   │   └── 50_log.md  (69K)
│   │   │   ├── 20261229_base_nacional_y_postergaciones/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (279)
│   │   │   │   │   ├── 50_codigo.patch  (92.8K)
│   │   │   │   │   ├── 50_correr.sh  (1.38K)
│   │   │   │   │   ├── 50_documentos.patch  (84.4K)
│   │   │   │   │   ├── 50_md5_codigo.txt  (2.42K)
│   │   │   │   │   ├── 50_md5_documentos.txt  (1005)
│   │   │   │   │   ├── 50_pruebas.txt  (1.07K)
│   │   │   │   │   └── 50_verificar_publicado.R  (6.45K)
│   │   │   │   ├── 50_encargo.md  (18.7K)
│   │   │   │   ├── 50_evaluacion.md  (4.33K)
│   │   │   │   └── 50_log.md  (23.7K)
│   │   │   ├── 20261230_comparacion_y_resumenes/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (279)
│   │   │   │   │   ├── 50_codigo.patch  (152K)
│   │   │   │   │   ├── 50_correr.sh  (1.59K)
│   │   │   │   │   ├── 50_md5_codigo.txt  (600)
│   │   │   │   │   ├── 50_md5_documentos.txt  (877)
│   │   │   │   │   ├── 50_pruebas.txt  (1.21K)
│   │   │   │   │   ├── 50_recuento_fase_r.R  (1.9K)
│   │   │   │   │   └── 50_verificar_datos.R  (1.53K)
│   │   │   │   ├── 50_encargo.md  (15.6K)
│   │   │   │   ├── 50_evaluacion.md  (2.04K)
│   │   │   │   └── 50_log.md  (23.4K)
│   │   │   ├── 20261230_criterios_y_nombres/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (279)
│   │   │   │   │   ├── 50_codigo.patch  (109K)
│   │   │   │   │   ├── 50_correr.sh  (1.73K)
│   │   │   │   │   ├── 50_md5_codigo.txt  (1.06K)
│   │   │   │   │   ├── 50_md5_documentos.txt  (840)
│   │   │   │   │   ├── 50_pruebas.txt  (1.6K)
│   │   │   │   │   └── 50_verificar_datos.R  (3.38K)
│   │   │   │   ├── 50_encargo.md  (15.6K)
│   │   │   │   ├── 50_evaluacion.md  (2.18K)
│   │   │   │   └── 50_log.md  (19.2K)
│   │   │   ├── 20261230_franjas_en_peldanos/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (279)
│   │   │   │   │   ├── 50_auditoria_propia.R  (3.56K)
│   │   │   │   │   ├── 50_codigo.patch  (74.3K)
│   │   │   │   │   ├── 50_correr.sh  (2.24K)
│   │   │   │   │   ├── 50_md5_codigo.txt  (534)
│   │   │   │   │   ├── 50_md5_documentos.txt  (1.41K)
│   │   │   │   │   ├── 50_pruebas.txt  (1.62K)
│   │   │   │   │   └── 50_verificar_datos.R  (1.88K)
│   │   │   │   ├── 50_encargo.md  (14.6K)
│   │   │   │   ├── 50_evaluacion.md  (2.26K)
│   │   │   │   └── 50_log.md  (22.4K)
│   │   │   ├── 20261230_medio_bajo_provisorio/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (279)
│   │   │   │   │   ├── 50_codigo.patch  (80.2K)
│   │   │   │   │   ├── 50_correr.sh  (1.72K)
│   │   │   │   │   ├── 50_md5_codigo.txt  (893)
│   │   │   │   │   ├── 50_md5_documentos.txt  (868)
│   │   │   │   │   ├── 50_pruebas.txt  (1.4K)
│   │   │   │   │   └── 50_verificar_datos.R  (2.19K)
│   │   │   │   ├── 50_encargo.md  (14.2K)
│   │   │   │   ├── 50_evaluacion.md  (1.49K)
│   │   │   │   └── 50_log.md  (19.9K)
│   │   │   ├── 20261230_nunca_supero_medio_bajo/
│   │   │   │   ├── anexos/
│   │   │   │   │   ├── 50_0_entorno_esperado.txt  (279)
│   │   │   │   │   ├── 50_auditoria_propia.R  (3.61K)
│   │   │   │   │   ├── 50_codigo.patch  (26.7K)
│   │   │   │   │   ├── 50_correr.sh  (1.73K)
│   │   │   │   │   ├── 50_md5_codigo.txt  (432)
│   │   │   │   │   ├── 50_md5_documentos.txt  (210)
│   │   │   │   │   ├── 50_medir_001.txt  (1.51K)
│   │   │   │   │   ├── 50_pruebas.txt  (1.6K)
│   │   │   │   │   └── 50_verificar_datos.R  (2.82K)
│   │   │   │   ├── 50_encargo.md  (13.8K)
│   │   │   │   ├── 50_evaluacion.md  (1.41K)
│   │   │   │   └── 50_log.md  (18.8K)
│   │   │   └── 20261230_separadores/
│   │   │       ├── anexos/
│   │   │       │   ├── 50_0_entorno_esperado.txt  (279)
│   │   │       │   ├── 50_auditoria_propia.R  (1.83K)
│   │   │       │   ├── 50_codigo.patch  (30.5K)
│   │   │       │   ├── 50_correr.sh  (1.73K)
│   │   │       │   ├── 50_md5_codigo.txt  (193)
│   │   │       │   ├── 50_md5_documentos.txt  (524)
│   │   │       │   ├── 50_pruebas.txt  (1.6K)
│   │   │       │   └── 50_verificar_datos.R  (1.32K)
│   │   │       ├── 50_encargo.md  (13.4K)
│   │   │       ├── 50_evaluacion.md  (1.65K)
│   │   │       └── 50_log.md  (19.4K)
│   │   ├── historico/
│   │   │   ├── 202607/
│   │   │   │   ├── activa/
│   │   │   │   │   └── encargos/
│   │   │   │   │       ├── encargo_auditoria_pii_v1.md  (3.38K)
│   │   │   │   │       └── encargo_saneamiento_pii_fase2_v1_retry.md  (8.21K)
│   │   │   │   └── andamios/
│   │   │   │       └── logs/
│   │   │   │           └── 20260701_saneamiento_pii_directorio_log.md  (4.39K)
│   │   │   ├── 202609/
│   │   │   │   ├── activa/
│   │   │   │   │   └── encargos/
│   │   │   │   │       ├── encargo_claude_code_categoria_alineamiento_motores_a1.md  (21.2K)
│   │   │   │   │       ├── encargo_claude_code_categoria_alineamiento_motores_a2.md  (25.3K)
│   │   │   │   │       ├── encargo_claude_code_categoria_ancho_y_despliegue_a7.md  (16.1K)
│   │   │   │   │       ├── encargo_claude_code_categoria_autorizacion_datos_y_pr_a11b.md  (30.4K)
│   │   │   │   │       ├── encargo_claude_code_categoria_comentarios_huerfanos_a12.md  (18.5K)
│   │   │   │   │       ├── encargo_claude_code_categoria_contraste_a3.md  (28.4K)
│   │   │   │   │       ├── encargo_claude_code_categoria_css_muerto_a10.md  (15.6K)
│   │   │   │   │       ├── encargo_claude_code_categoria_defectos_narrativa_ui_a6.md  (18.6K)
│   │   │   │   │       ├── encargo_claude_code_categoria_detalle_y_despliegue_a5.md  (12.4K)
│   │   │   │   │       ├── encargo_claude_code_categoria_guarda_locale_a13.md  (16.1K)
│   │   │   │   │       ├── encargo_claude_code_categoria_orden_trayectoria_a4.md  (12.3K)
│   │   │   │   │       ├── encargo_claude_code_categoria_ordenacion_repositorio_a11.md  (29.4K)
│   │   │   │   │       ├── encargo_claude_code_categoria_pestanas_modal_a8.md  (11.1K)
│   │   │   │   │       ├── encargo_claude_code_categoria_segunda_senal_a14.md  (16K)
│   │   │   │   │       └── encargo_claude_code_categoria_suite_documentacion_a9.md  (15K)
│   │   │   │   └── andamios/
│   │   │   │       └── logs/
│   │   │   │           ├── 20260925_alineamiento_motores_a1_log.md  (27K)
│   │   │   │           ├── 20260925_alineamiento_motores_a2_log.md  (40.9K)
│   │   │   │           ├── 20260925_ancho_y_despliegue_a7_log.md  (35.7K)
│   │   │   │           ├── 20260925_contraste_a3_log.md  (31.2K)
│   │   │   │           ├── 20260925_css_muerto_a10_log.md  (25.8K)
│   │   │   │           ├── 20260925_defectos_narrativa_ui_a6_log.md  (43.9K)
│   │   │   │           ├── 20260925_detalle_y_despliegue_a5_log.md  (13.7K)
│   │   │   │           ├── 20260925_orden_trayectoria_a4_log.md  (14.5K)
│   │   │   │           ├── 20260925_ordenacion_repositorio_a11_log.md  (37.3K)
│   │   │   │           ├── 20260925_pestanas_modal_a8_log.md  (24.2K)
│   │   │   │           ├── 20260925_suite_documentacion_a9_log.md  (28.6K)
│   │   │   │           ├── 20260926_autorizacion_datos_y_pr_a11b_log.md  (44.7K)
│   │   │   │           ├── 20260926_comentarios_huerfanos_css_a12_log.md  (31K)
│   │   │   │           ├── 20260926_guarda_locale_a13_log.md  (34.9K)
│   │   │   │           └── 20260926_segunda_senal_a14_log.md  (33.4K)
│   │   │   └── 50_migracion_rutas.md  (7.36K)
│   │   └── 50_indice_encargos.md  (10.9K)
│   ├── estructura/
│   │   ├── 20261214_084227_estructura.md  (17.8K)
│   │   ├── 20261214_084227_estructura.txt  (17.9K)
│   │   ├── 20261229_161155_estructura.md  (22.8K)
│   │   ├── 20261229_161155_estructura.txt  (22.9K)
│   │   ├── estructura_actual.md  (22.8K)
│   │   └── estructura_actual.txt  (22.9K)
│   ├── presentaciones/
│   │   └── 50_presentacion_categoria_desempeno_2026_region_valparaiso.html  (275K)
│   ├── suite/
│   │   ├── arquitectura_general_slep_categoria_desempeno_standalone.html  (440K)
│   │   ├── arquitectura_slep_categoria_desempeno_standalone.html  (442K)
│   │   ├── documentacion_general_slep_categoria_desempeno_standalone.html  (433K)
│   │   ├── documentacion_proyecto_slep_categoria_desempeno_standalone.html  (441K)
│   │   ├── documentar.R  (48.2K)
│   │   └── suite_estilos.css  (21.7K)
│   └── traspasos/
│       ├── archivo/
│       │   ├── traspaso_cierre_v01.md  (17.6K)
│       │   ├── traspaso_cierre_v02.md  (18.3K)
│       │   ├── traspaso_cierre_v03.md  (25.1K)
│       │   ├── traspaso_cierre_v04.md  (25.1K)
│       │   ├── traspaso_cierre_v05.md  (28.6K)
│       │   ├── traspaso_cierre_v06.md  (24.2K)
│       │   ├── traspaso_cierre_v07.md  (25.4K)
│       │   ├── traspaso_cierre_v08.md  (29K)
│       │   ├── traspaso_cierre_v09.md  (36.2K)
│       │   ├── traspaso_cierre_v10.md  (27.9K)
│       │   ├── traspaso_cierre_v11.md  (16.9K)
│       │   ├── traspaso_cierre_v12.md  (22.7K)
│       │   ├── traspaso_cierre_v13.md  (23.5K)
│       │   ├── traspaso_cierre_v14.md  (22.4K)
│       │   ├── traspaso_cierre_v15.md  (23.3K)
│       │   ├── traspaso_cierre_v16.md  (28.5K)
│       │   ├── traspaso_cierre_v17.md  (24.7K)
│       │   ├── traspaso_cierre_v18.md  (29.2K)
│       │   ├── traspaso_cierre_v19.md  (28.3K)
│       │   ├── traspaso_cierre_v20.md  (20.9K)
│       │   ├── traspaso_cierre_v21.md  (24.4K)
│       │   ├── traspaso_cierre_v22.md  (21.9K)
│       │   ├── traspaso_cierre_v23.md  (16.8K)
│       │   ├── traspaso_cierre_v24.md  (17.2K)
│       │   ├── traspaso_cierre_v25.md  (14.3K)
│       │   ├── traspaso_cierre_v26.md  (18.1K)
│       │   ├── traspaso_cierre_v27.md  (12.2K)
│       │   ├── traspaso_cierre_v28.md  (10.4K)
│       │   ├── traspaso_cierre_v29.md  (16.4K)
│       │   ├── traspaso_cierre_v30.md  (25.7K)
│       │   ├── traspaso_cierre_v31.md  (27.4K)
│       │   ├── traspaso_cierre_v32.md  (34.2K)
│       │   ├── traspaso_cierre_v33.md  (29.4K)
│       │   ├── traspaso_cierre_v34.md  (26.6K)
│       │   └── traspaso_cierre_v35.md  (23.9K)
│       └── traspaso_cierre_v36.md  (47.9K)
├── docs/
│   ├── index.html  (1.97M)
│   └── trayectorias.html  (39.1K)
├── tests/
│   ├── reportes/
│   │   ├── 20261210_110336_auditoria_cifras.md  (2.25K)
│   │   ├── 20261210_110632_auditoria_cifras.md  (2.25K)
│   │   ├── 20261210_123401_auditoria_cifras.md  (2.25K)
│   │   ├── 20261210_123643_auditoria_cifras.md  (2.25K)
│   │   ├── 20261211_084505_auditoria_cifras.md  (2.25K)
│   │   ├── 20261211_084812_auditoria_cifras.md  (2.25K)
│   │   ├── 20261211_115410_auditoria_cifras.md  (2.25K)
│   │   ├── 20261211_115740_auditoria_cifras.md  (2.25K)
│   │   ├── 20261211_161621_auditoria_cifras.md  (2.25K)
│   │   ├── 20261211_161957_auditoria_cifras.md  (2.25K)
│   │   ├── 20261216_112417_auditoria_cifras.md  (2.25K)
│   │   ├── 20261216_112742_auditoria_cifras.md  (2.25K)
│   │   ├── 20261216_153003_auditoria_cifras.md  (2.25K)
│   │   ├── 20261216_153352_auditoria_cifras.md  (2.25K)
│   │   ├── 20261217_101757_auditoria_cifras.md  (2.25K)
│   │   ├── 20261217_102135_auditoria_cifras.md  (2.25K)
│   │   ├── 20261218_093040_auditoria_cifras.md  (2.25K)
│   │   ├── 20261218_093541_auditoria_cifras.md  (2.25K)
│   │   ├── 20261218_111919_auditoria_cifras.md  (2.25K)
│   │   ├── 20261218_112419_auditoria_cifras.md  (2.25K)
│   │   ├── 20261218_152507_auditoria_cifras.md  (2.25K)
│   │   ├── 20261218_152910_auditoria_cifras.md  (2.25K)
│   │   ├── 20261229_171549_auditoria_cifras.md  (2.25K)
│   │   ├── 20261229_171745_auditoria_cifras.md  (2.25K)
│   │   ├── 20261230_090919_auditoria_cifras.md  (2.25K)
│   │   ├── 20261230_094736_auditoria_cifras.md  (2.25K)
│   │   ├── 20261230_122515_auditoria_cifras.md  (2.25K)
│   │   ├── 20261230_134936_auditoria_cifras.md  (2.25K)
│   │   ├── 20261230_150258_auditoria_cifras.md  (2.25K)
│   │   ├── 20261230_154908_auditoria_cifras.md  (2.25K)
│   │   ├── 20261230_161618_auditoria_cifras.md  (2.25K)
│   │   ├── 20261231_084032_auditoria_cifras.md  (2.25K)
│   │   ├── 20261231_092625_auditoria_cifras.md  (2.25K)
│   │   └── auditoria_cifras.md  (2.25K)
│   ├── .gitkeep  (0)
│   ├── auditar_cifras.R  (9.81K)
│   ├── auditar_cifras_helpers.R  (13.7K)
│   ├── spot_check_publicado.R  (11.6K)
│   ├── test_alertas.R  (13.8K)
│   ├── test_auditoria_f3.R  (5.37K)
│   ├── test_base_nacional_2026.R  (5.24K)
│   ├── test_categoria.R  (6.14K)
│   ├── test_cobertura_parcial.R  (6K)
│   ├── test_nombres.R  (5.95K)
│   ├── test_postergaciones.R  (8.96K)
│   ├── test_provisorios.R  (5.91K)
│   ├── test_resumenes.R  (51.9K)
│   └── test_trayectorias.R  (8.72K)
├── .gitattributes  (1.88K)
├── .gitignore  (4.25K)
├── .renvignore  (24)
├── .Renviron.example  (1.92K)
├── .Rprofile  (26)
├── 00_escanear_proyecto.R  (9.03K)
├── 00_run_all.R  (7.83K)
├── CLAUDE.md  (19.1K)
├── LICENSE  (1.75K)
├── README.md  (10.6K)
├── renv.lock  (86K)
└── slep_categoria_desempeno.Rproj  (220)
```

## Conteo por extension

| Extension | Archivos |
|---|---|
| md | 242 |
| txt | 72 |
| r | 41 |
| xlsx | 14 |
| html | 11 |
| (sin extension) | 10 |
| png | 10 |
| parquet | 9 |
| patch | 9 |
| sh | 7 |
| js | 4 |
| pdf | 4 |
| csv | 2 |
| yml | 2 |
| css | 1 |
| doc | 1 |
| example | 1 |
| jsx | 1 |
| lock | 1 |
| rproj | 1 |
