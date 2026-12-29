# Estructura actual — slep_categoria_desempeno

- **Raiz:** `slep_categoria_desempeno`
- **Fecha:** 2026-12-29 16:11:55
- **Totales:** 61 carpetas, 322 archivos
- **Nota:** todos los datos son publicos (Agencia de Calidad) y se versionan en el repo.

## Arbol

```
slep_categoria_desempeno/
├── .github/
│   └── workflows/
│       └── validacion_seguridad.yml  (2.61K)
├── 10_utils/
│   ├── 10_alertas.R  (9.83K)
│   ├── 10_categoria.R  (4.61K)
│   ├── 10_configuracion.R  (2.72K)
│   ├── 10_locale.R  (11.5K)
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
│   ├── 20261210_portal_cd_2026_slep_region_valparaiso.tsv  (62.3K)
│   ├── 20261218_portal_cd_2026_resto_region_valparaiso.tsv  (125K)
│   ├── cdb_2016.xlsx  (398K)
│   ├── cdb_2017.xlsx  (344K)
│   ├── cdb_2018.xlsx  (390K)
│   ├── cdb_2019.xlsx  (376K)
│   ├── cdb_2026.xlsx  (7.31K)
│   ├── cdm_2017.xlsx  (132K)
│   ├── cdm_2018.xlsx  (155K)
│   ├── cdm_2019.xlsx  (151K)
│   ├── cdm_2026.xlsx  (5.54K)
│   ├── matricula_rbd_ense.parquet  (767K)
│   └── matricula_rbd_grado.parquet  (1.47M)
├── 30_procesamiento/
│   ├── .gitkeep  (0)
│   ├── 30_construir_auxiliares.R  (18.1K)
│   ├── 31_leer_normalizar.R  (19.2K)
│   ├── 32_agregar_territorial.R  (17.4K)
│   ├── 33_app.jsx  (124K)
│   ├── 33_generar_html.R  (25.2K)
│   ├── 33_motor_template.html  (166K)
│   ├── 34_exportar_contrato_categoria.R  (4.67K)
│   ├── 35_generar_trayectorias.R  (7.86K)
│   └── 35_trayectorias_template.html  (23K)
├── 40_salidas/
│   ├── intermedios/
│   │   ├── .gitkeep  (0)
│   │   ├── categoria_rbd.parquet  (365K)
│   │   ├── categoria_sin_vigente.parquet  (14.1K)
│   │   ├── categoria_territorial.parquet  (41.6K)
│   │   ├── comunas_chile.parquet  (7.3K)
│   │   ├── establecimientos_chile.parquet  (264K)
│   │   └── sleps_chile.parquet  (76.8K)
│   ├── motor_categoria.html  (1.89M)
│   └── trayectorias.html  (37.4K)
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
│   │   │   ├── 20260618_decision_plan_c3_eliminar_babel.md  (8.5K)
│   │   │   ├── 20260619_decision_portabilidad_cross_os.md  (3.6K)
│   │   │   ├── 20260619_reconstruccion_app_jsx.md  (2.07K)
│   │   │   ├── 20260925_decision_contraste_texto_categorias.md  (4.07K)
│   │   │   ├── 20260925_decision_paleta_categorias_v2.md  (5.78K)
│   │   │   ├── 20260926_decision_segunda_senal_trayectoria.md  (2.66K)
│   │   │   ├── 20261210_decision_alertas_motor.md  (3.89K)
│   │   │   ├── 20261210_decision_nombres_canonicos.md  (2.98K)
│   │   │   ├── 20261210_decision_vigencia_por_territorio.md  (2.34K)
│   │   │   ├── 20261211_decision_pulido_motor.md  (3.36K)
│   │   │   ├── 20261211_decision_trayectorias.md  (3.77K)
│   │   │   ├── 20261216_decision_slep_traspaso_2027.md  (4.38K)
│   │   │   ├── 20261217_decision_avances_y_alertas.md  (5.43K)
│   │   │   ├── 20261217_decision_etiquetas_categoria.md  (3.62K)
│   │   │   ├── 20261218_decision_ajustes_avances_y_alertas.md  (4.45K)
│   │   │   └── 20261218_decision_cobertura_2026_region_valparaiso.md  (3.14K)
│   │   ├── 50_datos_versionados_autorizados.md  (6.3K)
│   │   ├── 50_excepciones_estructura.md  (1.08K)
│   │   ├── 50_locale_utf8.md  (6.03K)
│   │   ├── 50_ordenacion_repositorio.md  (2.3K)
│   │   ├── 50_resena_slep_categoria_desempeno.md  (8.14K)
│   │   ├── backlog_acumulativo.md  (103K)
│   │   ├── contrato_categoria_desempeno_v1.md  (2.85K)
│   │   ├── ESTADO.md  (1.02K)
│   │   ├── gobernanza_datos.md  (6.01K)
│   │   ├── POLITICA_PROYECTO.md  (75.4K)
│   │   └── SETTINGS_Y_PROMPTS_OPERACIONALES.md  (145K)
│   ├── andamios/
│   │   ├── logs/
│   │   │   └── cierres_log.md  (32.9K)
│   │   ├── .gitkeep  (0)
│   │   ├── 20260925_auditoria_contraste_motor.md  (12.1K)
│   │   ├── 20260925_cabeceras_variante.png  (234K)
│   │   ├── 20260925_errores_asistente_sesion31.md  (5.2K)
│   │   ├── 20260925_errores_asistente_sesion32.md  (10.5K)
│   │   ├── 20260925_plan_alineamiento_motores.md  (33.6K)
│   │   ├── 20261209_errores_asistente_sesion33.md  (11K)
│   │   ├── 20261209_pendientes_sesion33.md  (5.28K)
│   │   ├── 20261210_errores_asistente_sesion34.md  (4.37K)
│   │   ├── 20261210_pendientes_sesion34.md  (6.42K)
│   │   ├── 20261211_errores_asistente_sesion35.md  (1.86K)
│   │   ├── 20261216_errores_asistente_sesion36.md  (15K)
│   │   ├── 20261217_iniciativa_alineamiento_y_datos_canonicos.md  (4.04K)
│   │   ├── 20261217_linea_editorial_alertas.md  (4.51K)
│   │   ├── 20261218_diseno_avances_y_alertas.md  (9.67K)
│   │   ├── compass_artifact_wf-8008ae65-97ae-47c5-9444-499602db7290_text_markdown.md  (21.4K)
│   │   └── paquete_cierre_v36.md  (54.5K)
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
│   │   │   └── 20261218_cobertura_2026_region_valparaiso/
│   │   │       ├── anexos/
│   │   │       │   ├── 50_0_alcance.txt  (488)
│   │   │       │   ├── 50_0_entorno_esperado.txt  (94)
│   │   │       │   └── 50_r_inventario.txt  (2.17K)
│   │   │       ├── 50_encargo.md  (163K)
│   │   │       ├── 50_evaluacion.md  (5.44K)
│   │   │       └── 50_log.md  (69K)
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
│   │   └── 50_indice_encargos.md  (7.76K)
│   ├── estructura/
│   │   ├── 20261211_104355_estructura.md  (16.1K)
│   │   ├── 20261211_104355_estructura.txt  (16.2K)
│   │   ├── 20261214_084227_estructura.md  (17.8K)
│   │   ├── 20261214_084227_estructura.txt  (17.9K)
│   │   ├── estructura_actual.md  (17.8K)
│   │   └── estructura_actual.txt  (17.9K)
│   ├── presentaciones/
│   │   └── 50_presentacion_categoria_desempeno_2026_region_valparaiso.html  (275K)
│   ├── suite/
│   │   ├── arquitectura_general_slep_categoria_desempeno_standalone.html  (440K)
│   │   ├── arquitectura_slep_categoria_desempeno_standalone.html  (442K)
│   │   ├── documentacion_general_slep_categoria_desempeno_standalone.html  (433K)
│   │   ├── documentacion_proyecto_slep_categoria_desempeno_standalone.html  (437K)
│   │   ├── documentar.R  (44.1K)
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
│       │   └── traspaso_cierre_v34.md  (26.6K)
│       └── traspaso_cierre_v35.md  (23.9K)
├── docs/
│   ├── index.html  (1.89M)
│   └── trayectorias.html  (37.4K)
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
│   │   └── auditoria_cifras.md  (2.25K)
│   ├── .gitkeep  (0)
│   ├── auditar_cifras.R  (9.81K)
│   ├── auditar_cifras_helpers.R  (13.7K)
│   ├── spot_check_publicado.R  (9.85K)
│   ├── test_alertas.R  (9.37K)
│   ├── test_auditoria_f3.R  (4.97K)
│   ├── test_categoria.R  (5.25K)
│   ├── test_cobertura_vacia.R  (5.18K)
│   └── test_trayectorias.R  (8.72K)
├── .gitattributes  (1.88K)
├── .gitignore  (3.98K)
├── .renvignore  (24)
├── .Renviron.example  (1.92K)
├── .Rprofile  (26)
├── 00_escanear_proyecto.R  (9.03K)
├── 00_run_all.R  (7.81K)
├── CLAUDE.md  (18.8K)
├── LICENSE  (1.75K)
├── README.md  (7.88K)
├── renv.lock  (85K)
└── slep_categoria_desempeno.Rproj  (220)
```

## Conteo por extension

| Extension | Archivos |
|---|---|
| md | 193 |
| txt | 43 |
| r | 24 |
| xlsx | 14 |
| html | 11 |
| (sin extension) | 10 |
| parquet | 8 |
| js | 4 |
| pdf | 4 |
| tsv | 2 |
| css | 1 |
| csv | 1 |
| doc | 1 |
| example | 1 |
| jsx | 1 |
| lock | 1 |
| png | 1 |
| rproj | 1 |
| yml | 1 |
