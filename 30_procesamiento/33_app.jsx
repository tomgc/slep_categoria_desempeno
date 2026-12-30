/* ============================================================================
 * 33_app.jsx — Fuente JSX del cuerpo de la aplicación React del motor.
 * ----------------------------------------------------------------------------
 *   Proyecto : slep_categoria_desempeno
 *   Propósito: fuente editable del motor. El cuerpo de la app vive transpilado
 *              a React.createElement dentro de 33_motor_template.html (el motor
 *              no depende de Babel ni de ninguna red en runtime, ver C3 / s21).
 *              Este archivo es la FUENTE DE VERDAD para editar la UI: se edita
 *              aquí en JSX y se retranspila al template.
 *   Insumos  : ninguno en build (se inyectan datos/inlines en 33_generar_html.R).
 *   Salida   : bloque <script> de la app dentro de 33_motor_template.html.
 *   Origen   : reconstruido (s23) desde el React.createElement del template via
 *              transformación inversa + verificación por AST (retranspila
 *              idéntico con runtime clásico). Ver andamio de reconstrucción.
 *
 *   CÓMO RETRANSPILAR AL TEMPLATE (runtime clásico, sin dependencias de red en
 *   el producto; Babel se usa solo como herramienta de build, fuera del motor):
 *
 *     npx babel 33_app.jsx --out-file app_transpilado.js \
 *       --presets '@babel/preset-react' \
 *       --config-file ./babel.config.json
 *
 *   con babel.config.json:
 *     { "presets": [["@babel/preset-react", { "runtime": "classic" }]] }
 *
 *   El runtime "classic" es obligatorio: emite React.createElement (no el
 *   _jsx del runtime automático, que requeriría un import/resolución de
 *   módulos ausente en el motor autocontenido). El output reemplaza el
 *   contenido del <script> de la app en 33_motor_template.html, entre el
 *   comentario "Aplicación React (...)" y el cierre </script>.
 *
 *   INVARIANTE: el motor publicado NO incluye Babel ni runtime de transpilación.
 *   La transpilación es un paso de build manual; el HTML final queda autocontenido.
 * ========================================================================== */

"use strict";

// ============================================================
// CatData — adaptador de datos de Categoría de Desempeño.
// Sin ponderación por matrícula, sin GSE: agregación = conteo de EE.
// ============================================================
const CatData = (function () {
  const M = DATA.meta;
  const YEARS = M.anios.slice().sort((a, b) => a - b);
  const ANIO_VIGENTE = M.anio_vigente; // vigente nacional
  // Cobertura parcial (D-S33-9): un año con datos solo para algunos SLEP. Ahí y
  // en sus establecimientos ese año es el vigente; en comunas, regiones, el país
  // y los demás SLEP manda el vigente nacional (ANIO_VIGENTE).
  const COBERTURA = (M.cobertura_parcial || []).map((c) => ({
    anio: c.anio,
    sleps: new Set((c.cod_slep || []).map(String)),
    nombres: (c.nombre_slep || []).slice(),
  }));
  const ANIOS_PARCIALES = new Set(COBERTURA.map((c) => c.anio));
  // Años con cobertura nacional completa: la serie común a todo territorio.
  const YEARS_BASE = YEARS.filter((y) => !ANIOS_PARCIALES.has(y));
  // Años con categoría en cada nivel, según el bloque territorial: la media
  // empieza en 2017, así que su trayectoria no muestra 2016 (pendiente #24).
  const ANIOS_NIVEL = (function () {
    const out = {};
    const T0 = DATA.territorial;
    for (let i = 0; i < T0.rows; i++) {
      if (!out[T0.nivel[i]]) out[T0.nivel[i]] = new Set();
      out[T0.nivel[i]].add(T0.anio[i]);
    }
    return out;
  })();
  // Anio vigente de matricula (tamano), separado del de categoria. La tarjeta
  // de tamano de la fila de EE usa este; la trayectoria/serie usan ANIO_VIGENTE.
  const ANIO_MAT_VIGENTE = M.anio_matricula_vigente || M.anio_vigente;
  const CATEGORIAS = M.categorias.slice(); // orden semántico Insuf -> Alto
  const CAT_COLORS = M.cat_colors;
  const CAT_LABELS = M.cat_labels;
  const NIVELES = M.niveles; // {basica, media}
  const MOTIVOS = M.motivos;
  const DEPE_LABELS = M.depe_labels || {};
  const ENSE2_LABELS = M.ense2_labels || {};
  const ENSE2_A_NIVEL = M.ense2_a_nivel || {};

  // ---- Catálogos territoriales ----
  const COMUNA_BY_COD = new Map(DATA.comunas.map((c) => [String(c.cod), c]));
  const REGIONES = (function () {
    const nomReg = {};
    DATA.regiones.forEach((r) => {
      nomReg[String(r.cod)] = r.nom;
    });
    const byReg = new Map();
    DATA.comunas.forEach((c) => {
      const k = String(c.cod_reg);
      if (!byReg.has(k))
        byReg.set(k, {
          cod: k,
          nom: nomReg[k] || c.nom_reg || "Región " + k,
          comunas: [],
        });
      byReg.get(k).comunas.push({
        cod: String(c.cod),
        nom: c.nom,
      });
    });
    return Array.from(byReg.values())
      .sort((a, b) => parseInt(a.cod) - parseInt(b.cod))
      .map((r) => ({
        ...r,
        comunas: r.comunas.sort((a, b) => a.nom.localeCompare(b.nom, "es")),
      }));
  })();
  const SLEPS = (function () {
    if (!DATA.sleps) return [];
    const by = new Map();
    DATA.sleps.forEach((r) => {
      const k = String(r.cod_slep);
      if (!by.has(k))
        by.set(k, {
          cod: k,
          nom: r.nombre_slep,
          anio_traspaso: r.anio_traspaso,
        });
    });
    return Array.from(by.values()).sort((a, b) => a.nom.localeCompare(b.nom, "es"));
  })();

  // RBD -> años parciales que lo cubren (por su SLEP declarado).
  const RBD_PARCIALES = new Map();
  (DATA.sleps || []).forEach((r) => {
    COBERTURA.forEach((c) => {
      if (!c.sleps.has(String(r.cod_slep))) return;
      const k = String(r.rbd);
      if (!RBD_PARCIALES.has(k)) RBD_PARCIALES.set(k, []);
      if (!RBD_PARCIALES.get(k).includes(c.anio)) RBD_PARCIALES.get(k).push(c.anio);
    });
  });

  // Años parciales que cubren por completo a una entidad: un SLEP declarado o
  // un establecimiento de uno. Comunas y regiones nunca (D-S33-9, opción A).
  function aniosParcialesDe(entity) {
    if (!entity) return [];
    if (entity.kind === "slep")
      return COBERTURA.filter((c) => c.sleps.has(String(entity.cod))).map((c) => c.anio);
    if (entity.kind === "establecimiento")
      return (RBD_PARCIALES.get(String(entity.cod)) || []).slice();
    return [];
  }
  // Años de la serie de una entidad en un nivel y su año vigente (el más
  // reciente). Sin nivel, todos los años de la entidad.
  function aniosDe(entity, nivel) {
    const delNivel = nivel ? ANIOS_NIVEL[nivel] : null;
    return YEARS_BASE.concat(aniosParcialesDe(entity))
      .filter((y) => !delNivel || delNivel.has(y))
      .sort((a, b) => a - b);
  }
  function anioVigenteDe(entity) {
    return Math.max(ANIO_VIGENTE, ...aniosParcialesDe(entity));
  }

  // ---- Índice territorial: (tipo|cod|nivel|anio) -> {categoria: {n_ee, pct}, total} ----
  const T = DATA.territorial;
  const TER_IX = new Map();
  for (let i = 0; i < T.rows; i++) {
    const k = T.tipo_entidad[i] + "|" + T.cod_entidad[i] + "|" + T.nivel[i] + "|" + T.anio[i];
    if (!TER_IX.has(k))
      TER_IX.set(k, {
        cats: {},
        total: 0,
      });
    const o = TER_IX.get(k);
    o.cats[T.categoria[i]] = {
      n_ee: T.n_ee[i],
      pct: T.pct[i],
    };
    o.total = T.n_categorizados[i]; // mismo denominador en todas las filas de la celda
  }

  // Distribución de un territorio en un nivel/año: 4 categorías + total.
  function getDistribucion(tipo, cod, nivel, anio) {
    const k = tipo + "|" + String(cod) + "|" + nivel + "|" + anio;
    const o = TER_IX.get(k);
    const out = {
      total: o ? o.total : 0,
      cats: {},
    };
    CATEGORIAS.forEach((c) => {
      const v =
        o && o.cats[c]
          ? o.cats[c]
          : {
              n_ee: 0,
              pct: 0,
            };
      out.cats[c] = v;
    });
    return out;
  }

  // ---- Índice sin_vigente: (tipo|cod|nivel|anio) -> {motivo: n_ee} ----
  const SV = DATA.sin_vigente;
  const SV_IX = new Map();
  for (let i = 0; i < SV.rows; i++) {
    const k = SV.tipo_entidad[i] + "|" + SV.cod_entidad[i] + "|" + SV.nivel[i] + "|" + SV.anio[i];
    if (!SV_IX.has(k)) SV_IX.set(k, {});
    SV_IX.get(k)[SV.motivo[i]] = SV.n_ee[i];
  }
  function getSinVigente(tipo, cod, nivel, anio) {
    const k = tipo + "|" + String(cod) + "|" + nivel + "|" + anio;
    return SV_IX.get(k) || {};
  }

  // ---- Índice por establecimiento: rbd|nivel -> [{anio, categoria}] (trayectoria) ----
  const R = DATA.rbd;
  const RBD_TRAJ = new Map(); // rbd|nivel -> Map(anio -> categoria)
  const RBD_MOTIVO = new Map(); // rbd|nivel -> Map(anio -> motivo) (solo s/i)
  const RBD_META = new Map(); // rbd -> {nom, cod_com, cod_reg, cod_depe2}
  const R_MOT = R.motivo || null; // presente solo si el generador exporta motivo
  // rbd|nivel|anio con «Medio-Bajo provisorio»: la etiqueta que la Agencia da a un
  // establecimiento nuevo en el nivel. No es un resultado, y alguno tuvo resultados antes. Cuenta como Medio-Bajo en toda distribución.
  const PROVISORIOS = new Set((R.provisorio || []).map((i) => R.rbd[i] + "|" + R.nivel[i] + "|" + R.anio[i]));
  // Nombre de la categoría de un año de la serie de un establecimiento.
  const nombreCategoria = (p) => (p.provisorio ? CAT_LABELS[p.categoria] + " provisorio" : CAT_LABELS[p.categoria]);
  for (let i = 0; i < R.rows; i++) {
    const rbd = R.rbd[i],
      niv = R.nivel[i];
    const k = rbd + "|" + niv;
    if (!RBD_TRAJ.has(k)) RBD_TRAJ.set(k, new Map());
    RBD_TRAJ.get(k).set(R.anio[i], R.categoria[i]);
    const mot = R_MOT ? R_MOT[i] : null;
    if (mot) {
      if (!RBD_MOTIVO.has(k)) RBD_MOTIVO.set(k, new Map());
      RBD_MOTIVO.get(k).set(R.anio[i], mot);
    }
    if (!RBD_META.has(rbd))
      RBD_META.set(rbd, {
        nom: R.nom_rbd[i],
        cod_com: String(R.cod_com_rbd[i]),
        cod_reg: String(R.cod_reg_rbd[i]),
        cod_depe2: String(R.cod_depe2[i]),
        nom_com: (COMUNA_BY_COD.get(String(R.cod_com_rbd[i])) || {}).nom || null,
      });
  }

  // ---- Índice de alertas (#20): rbd|nivel|anio -> fila calculada en R ----
  // La clasificación vive en 10_utils/10_alertas.R; el motor solo la muestra.
  // Solo trae años de corte desde anio_alertas_desde (los territorios con un
  // año vigente anterior muestran un aviso, sin alertas).
  const ANIO_ALERTAS_DESDE = M.anio_alertas_desde;
  const AL = DATA.alertas || { rows: 0 };
  const ALERTAS_IX = new Map();
  for (let i = 0; i < AL.rows; i++) {
    ALERTAS_IX.set(AL.rbd[i] + "|" + AL.nivel[i] + "|" + AL.anio[i], {
      alerta: AL.alerta[i],
      seg: AL.seg[i],
      tot: AL.tot[i],
      ev: AL.ev[i],
      interrupcion: AL.interrupcion[i],
      peldanos: AL.peldanos[i],
      prioridad: AL.prioridad[i],
      avance: AL.avance[i],
      subida: AL.subida[i],
    });
  }
  function getAlerta(rbd, nivel, anio) {
    return ALERTAS_IX.get(rbd + "|" + nivel + "|" + anio) || null;
  }

  // ---- Índice de matrícula: rbd -> anio -> {ense2: {cod->matricula}, total} ----
  // Grano cod_ense2 (tipo de enseñanza), distinto al de categoría (nivel).
  // ENSE2_A_NIVEL mapea los tipos con categoría (2->básica, 5/7->media); el
  // resto es matrícula de contexto. total_ee = tamaño completo del EE.
  const MAT = DATA.matricula || null;
  const MAT_IX = new Map(); // rbd -> Map(anio -> {porEnse2: Map(cod->mat), total})
  if (MAT) {
    for (let i = 0; i < MAT.rows; i++) {
      const rbd = MAT.rbd[i],
        anio = MAT.anio[i];
      if (!MAT_IX.has(rbd)) MAT_IX.set(rbd, new Map());
      const porAnio = MAT_IX.get(rbd);
      if (!porAnio.has(anio))
        porAnio.set(anio, {
          porEnse2: new Map(),
          total: MAT.matricula_total_ee[i],
        });
      porAnio.get(anio).porEnse2.set(MAT.cod_ense2[i], MAT.matricula[i]);
    }
  }

  // Matrícula de un nivel del motor (básica|media) para un rbd×año.
  // media = suma de cod_ense2 5 y 7; básica = cod_ense2 2. null si no hay dato.
  function matriculaNivel(rbd, nivel, anio) {
    const porAnio = MAT_IX.get(rbd);
    if (!porAnio) return null;
    const reg = porAnio.get(anio);
    if (!reg) return null;
    const e = reg.porEnse2;
    if (nivel === "basica") {
      return e.has("2") ? e.get("2") : null;
    }
    if (nivel === "media") {
      let s = null;
      if (e.has("5")) s = (s || 0) + e.get("5");
      if (e.has("7")) s = (s || 0) + e.get("7");
      return s;
    }
    return null;
  }

  // Matrícula total del EE (todos los tipos de enseñanza) en un año. null si no hay dato.
  function matriculaTotalEE(rbd, anio) {
    const porAnio = MAT_IX.get(rbd);
    if (!porAnio) return null;
    const reg = porAnio.get(anio);
    return reg ? reg.total : null;
  }

  // Desglose completo por tipo de enseñanza de un rbd×año, ordenado por cod_ense2.
  // Cada item: {cod_ense2, label, matricula, nivel} (nivel = básica|media|null).
  function matriculaDesglose(rbd, anio) {
    const porAnio = MAT_IX.get(rbd);
    if (!porAnio) return [];
    const reg = porAnio.get(anio);
    if (!reg) return [];
    const out = [];
    reg.porEnse2.forEach((mat, cod) => {
      out.push({
        cod_ense2: cod,
        label: ENSE2_LABELS[cod] || "Tipo " + cod,
        matricula: mat,
        nivel: ENSE2_A_NIVEL[cod] || null,
      });
    });
    return out.sort((a, b) => a.cod_ense2.localeCompare(b.cod_ense2));
  }

  // Serie de matrícula del nivel (básica|media) a lo largo de los años con
  // cobertura nacional, ascendente. Cada item: {anio, mat} (mat puede ser null si
  // el EE no tiene ese nivel ese año). Insumo para la evolución de tamaño.
  function matriculaSerieNivel(rbd, nivel) {
    return YEARS_BASE.map((y) => ({
      anio: y,
      mat: matriculaNivel(rbd, nivel, y),
    }));
  }

  // RBDs que pertenecen a un territorio (para listar EE de la grilla).
  function rbdsDeEntidad(entity) {
    const set = new Set();
    if (entity.kind === "establecimiento") {
      set.add(String(entity.cod));
    } else if (entity.kind === "region") {
      RBD_META.forEach((m, rbd) => {
        if (m.cod_reg === String(entity.cod)) set.add(rbd);
      });
    } else if (entity.kind === "comuna") {
      RBD_META.forEach((m, rbd) => {
        if (m.cod_com === String(entity.cod)) set.add(rbd);
      });
    } else if (entity.kind === "slep") {
      (entity.rbds || []).forEach((r) => set.add(String(r)));
    }
    return set;
  }

  // Catálogo de establecimientos para el buscador (los que tienen alguna medición).
  const ESTAB_CAT = (function () {
    const out = [];
    RBD_META.forEach((m, rbd) => {
      out.push({
        rbd,
        nom: m.nom || "RBD " + rbd,
        nom_com: m.nom_com,
        cod_depe2: m.cod_depe2,
      });
    });
    return out.sort((a, b) => a.nom.localeCompare(b.nom, "es"));
  })();

  // Lista de EE de una entidad en un nivel, con categoría vigente y trayectoria.
  // Solo EE que tienen alguna medición en ese nivel. Años y vigente son los de
  // la entidad consultada (D-S33-9).
  // ---- Comparación con la región y el país, por dependencia ----
  // nivel|anio|territorio -> Map(cod_depe2 -> [en Insuficiente, categorizados]).
  // El territorio es "pais" o el código de la región. Cuenta establecimientos.
  const REF_IX = new Map();
  for (let i = 0; i < R.rows; i++) {
    if (!CATEGORIAS.includes(R.categoria[i])) continue;
    ["pais", String(R.cod_reg_rbd[i])].forEach((t) => {
      const k = R.nivel[i] + "|" + R.anio[i] + "|" + t;
      if (!REF_IX.has(k)) REF_IX.set(k, new Map());
      const m = REF_IX.get(k);
      const d = String(R.cod_depe2[i]);
      if (!m.has(d)) m.set(d, [0, 0]);
      const c = m.get(d);
      c[1]++;
      if (R.categoria[i] === "INSUFICIENTE") c[0]++;
    });
  }
  // Suma de un territorio sin las dependencias que el lector quitó (fuera: Set).
  function getReferencia(territorio, nivel, anio, fuera) {
    const out = { insuf: 0, total: 0 };
    const m = REF_IX.get(nivel + "|" + anio + "|" + territorio);
    if (m)
      m.forEach((c, d) => {
        if (fuera && fuera.has(d)) return;
        out.insuf += c[0];
        out.total += c[1];
      });
    return out;
  }
  // Dependencias con algún establecimiento categorizado en el país, en esos niveles y año.
  function dependenciasDe(niveles, anio) {
    const set = new Set();
    niveles.forEach((n) => (REF_IX.get(n + "|" + anio + "|pais") || new Map()).forEach((c, d) => set.add(d)));
    return Object.keys(DEPE_LABELS).filter((d) => set.has(d));
  }
  // Región con que se compara una comuna o un SLEP; null si no tiene una sola.
  function regionDe(entity) {
    const reg = (com) => {
      const c = COMUNA_BY_COD.get(String(com));
      return c ? String(c.cod_reg) : null;
    };
    if (entity.kind === "comuna") return reg(entity.cod);
    if (entity.kind !== "slep") return null;
    const regs = new Set(
      (DATA.sleps || []).filter((x) => String(x.cod_slep) === String(entity.cod)).map((x) => reg(x.cod_com_rbd)),
    );
    return regs.size === 1 ? Array.from(regs)[0] : null;
  }

  function getEstablecimientos(entity, nivel) {
    const rbds = rbdsDeEntidad(entity);
    const anios = aniosDe(entity, nivel);
    const anioVig = anioVigenteDe(entity);
    const out = [];
    rbds.forEach((rbd) => {
      const traj = RBD_TRAJ.get(rbd + "|" + nivel);
      if (!traj) return; // este EE no rinde este nivel
      const mtraj = RBD_MOTIVO.get(rbd + "|" + nivel) || null;
      const m = RBD_META.get(rbd);
      const serie = anios.map((y) => ({
        anio: y,
        categoria: traj.has(y) ? traj.get(y) : null,
        motivo: mtraj && mtraj.has(y) ? mtraj.get(y) : null,
        provisorio: PROVISORIOS.has(rbd + "|" + nivel + "|" + y),
      }));
      const vigente = traj.has(anioVig) ? traj.get(anioVig) : null;
      out.push({
        rbd,
        nom: m.nom || "RBD " + rbd,
        nom_com: m.nom_com,
        cod_com: m.cod_com,
        cod_depe2: m.cod_depe2,
        vigente,
        provisorio: PROVISORIOS.has(rbd + "|" + nivel + "|" + anioVig),
        anio_vigente: anioVig,
        serie,
        nivel,
        mat_nivel_vig: matriculaNivel(rbd, nivel, ANIO_MAT_VIGENTE),
        mat_total_vig: matriculaTotalEE(rbd, ANIO_MAT_VIGENTE),
      });
    });
    return out.sort((a, b) => a.nom.localeCompare(b.nom, "es"));
  }

  // Distribución calculada desde una lista de EE ya filtrada (n_ee por categoría).
  // Útil para entidad = establecimiento y para reflejar filtros activos.
  function distribucionDesdeEE(listaEE) {
    const cats = {};
    CATEGORIAS.forEach((c) => {
      cats[c] = {
        n_ee: 0,
        pct: 0,
      };
    });
    let total = 0,
      matTotalNivel = 0;
    // matTotalNivel: matrícula del nivel mostrado sumada SOLO sobre los EE
    // categorizados (mismo universo que 'total'/pct de EE). Denominador para el
    // % de matrícula por categoría; coherente con el % de establecimientos.
    listaEE.forEach((ee) => {
      if (ee.vigente && cats[ee.vigente]) {
        cats[ee.vigente].n_ee += 1;
        total += 1;
        matTotalNivel += ee.mat_nivel_vig || 0;
      }
    });
    CATEGORIAS.forEach((c) => {
      cats[c].pct = total > 0 ? cats[c].n_ee / total : 0;
    });
    return {
      total,
      cats,
      matTotalNivel,
    };
  }
  return {
    YEARS,
    YEARS_BASE,
    ANIO_ALERTAS_DESDE,
    getAlerta,
    ANIO_VIGENTE,
    COBERTURA,
    aniosParcialesDe,
    aniosDe,
    anioVigenteDe,
    ANIO_MAT_VIGENTE,
    CATEGORIAS,
    CAT_COLORS,
    CAT_LABELS,
    NIVELES,
    MOTIVOS,
    DEPE_LABELS,
    ENSE2_LABELS,
    ENSE2_A_NIVEL,
    REGIONES,
    SLEPS,
    COMUNA_BY_COD,
    ESTAB_CAT,
    getDistribucion,
    getSinVigente,
    getEstablecimientos,
    getReferencia,
    nombreCategoria,
    dependenciasDe,
    regionDe,
    distribucionDesdeEE,
    matriculaNivel,
    matriculaTotalEE,
    matriculaDesglose,
    matriculaSerieNivel,
  };
})();

// ============================================================
// Utilidades de formato chileno
// ============================================================
function fmtPct1(v) {
  if (v == null) return "—";
  return (v * 100).toFixed(1).replace(".", ",") + "%";
}
function fmtInt(v) {
  if (v == null) return "—";
  return v.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
}
// Años como tramos: [2016, 2017, 2018, 2019, 2026] -> "2016–2019 y 2026".
function fmtRangoAnios(anios) {
  const tramos = [];
  anios
    .slice()
    .sort((a, b) => a - b)
    .forEach((y) => {
      const t = tramos[tramos.length - 1];
      if (t && y === t[1] + 1) t[1] = y;
      else tramos.push([y, y]);
    });
  const txt = tramos.map((t) => (t[0] === t[1] ? String(t[0]) : t[0] + "–" + t[1]));
  if (txt.length <= 1) return txt[0] || "";
  return txt.slice(0, -1).join(", ") + " y " + txt[txt.length - 1];
}
// Nombres de SLEP en prosa: "el SLEP A" o "los SLEP A y B".
function fmtSleps(nombres) {
  if (nombres.length === 1) return "el SLEP " + nombres[0];
  return "los SLEP " + nombres.slice(0, -1).join(", ") + " y " + nombres[nombres.length - 1];
}

// ============================================================
// Resumen de la vista por territorio. Mismo formato que resumenAlertas: párrafos como
// listas de tramos {t, m}; m marca un dato clave, con las palabras que le dan sentido y
// no solo la cifra. Las categorías con 0 establecimientos se omiten. La matrícula
// contrasta Medio o Alto con Insuficiente: Medio-Bajo no se nombra, así que los dos
// tramos no suman 100% de la matrícula del nivel. Función pura.
// filtrado: el lector quitó alguna comuna o dependencia; el primer párrafo lo dice.
// ============================================================
function resumenTerritorio({ entity, nivel, dist, porCat, filtrado }) {
  const nivelLbl = CatData.NIVELES[nivel] || nivel;
  const anioCat = CatData.anioVigenteDe(entity);
  // Fuera de la cobertura parcial, el año vigente no es el más reciente con alguna
  // clasificación, sino el último con categorización para todo el país.
  const colaAnio =
    CatData.COBERTURA.length > 0 && CatData.aniosParcialesDe(entity).length === 0
      ? ", el último disponible para todo el país."
      : ", el más reciente disponible.";
  const anioMat = CatData.ANIO_MAT_VIGENTE;
  const total = dist.total;
  const esEE = entity.kind === "establecimiento";
  const parrafos = [];
  let seg = [];
  const T = (t) => seg.push({ t: String(t), m: false });
  const M = (t) => seg.push({ t: String(t), m: true });
  const fin = () => {
    if (seg.length) parrafos.push(seg);
    seg = [];
  };
  const pct = (v) => fmtPct1(v).replace(",0%", "%");
  const cats = (l) => l.reduce((a, c) => a + (porCat[c] || []).reduce((x, e) => x + (e.mat_nivel_vig || 0), 0), 0);

  // 1. Quién, cuántos y cuándo.
  if (filtrado) T("Con los filtros elegidos, ");
  T(esEE ? (filtrado ? "el " : "El ") + "establecimiento " : entity.kind === "slep" ? (filtrado ? "el " : "El ") : filtrado ? "la " : "La ");
  M(({ slep: "SLEP ", comuna: "comuna de ", region: "región de " }[entity.kind] || "") + entity.nom);
  if (total === 0) {
    T(esEE ? " no tiene categoría en " + nivelLbl + " en el " : " no tiene establecimientos con " + nivelLbl + " categorizados en el ");
    M("año " + anioCat);
    T(".");
    fin();
    return parrafos;
  }
  T(" tiene ");
  if (esEE) T("categoría en " + nivelLbl);
  else {
    M(fmtInt(total) + pl(total, " establecimiento", " establecimientos"));
    T(" con " + nivelLbl + pl(total, " categorizado", " categorizados"));
  }
  T(" en el ");
  M("año " + anioCat);
  T(colaAnio);
  fin();

  // 2. Cómo se reparten. Se marca la categoría con más establecimientos e Insuficiente.
  const presentes = ["ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE"].filter((c) => dist.cats[c] && dist.cats[c].n_ee > 0);
  if (presentes.length === 1) {
    if (esEE && porCat[presentes[0]][0].provisorio) {
      M("Tiene " + CatData.nombreCategoria({ categoria: presentes[0], provisorio: true }));
      T(": la Agencia lo considera nuevo en ese nivel, y no es un resultado.");
    } else {
      M((total === 1 ? "Está" : "Todos están") + " en desempeño " + (CatData.CAT_LABELS[presentes[0]] || presentes[0]));
      T(".");
    }
  } else {
    const max = Math.max(...presentes.map((c) => dist.cats[c].n_ee));
    T("De ellos, ");
    presentes.forEach((c, k) => {
      if (k > 0) T(k === presentes.length - 1 ? " y " : ", ");
      const x = "un " + pct(dist.cats[c].pct) + " está en " + (CatData.CAT_LABELS[c] || c);
      if (dist.cats[c].n_ee === max || c === "INSUFICIENTE") M(x);
      else T(x);
    });
    T(".");
  }
  fin();

  // 3. Matrícula del nivel en los establecimientos categorizados.
  const matTotal = cats(["ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE"]);
  if (matTotal > 0 && esEE) {
    T("En " + anioMat + " ");
    M("tenía " + fmtInt(matTotal) + pl(matTotal, " estudiante", " estudiantes"));
    T(" en ese nivel.");
  } else if (matTotal > 0) {
    const alta = cats(["ALTO", "MEDIO"]);
    const insuf = cats(["INSUFICIENTE"]);
    const est = (n) => fmtInt(n) + pl(n, " estudiante asiste", " estudiantes asisten");
    if (alta > 0 || insuf > 0) {
      T("Según la matrícula de " + anioMat + ", ");
      if (alta > 0) {
        const cuales = ["MEDIO", "ALTO"].filter((c) => (porCat[c] || []).length > 0).map((c) => CatData.CAT_LABELS[c]);
        M(est(alta) + " a un establecimiento en " + cuales.join(" o "));
        T(" (" + pct(alta / matTotal) + " de la matrícula del nivel)");
      }
      if (insuf > 0) {
        if (alta > 0) T(" y ");
        M((alta > 0 ? fmtInt(insuf) + pl(insuf, " asiste a uno", " asisten a uno") : est(insuf) + " a un establecimiento") + " en Insuficiente");
        T(" (" + pct(insuf / matTotal) + (alta > 0 ? ")" : " de la matrícula del nivel)"));
      }
      T(".");
    }
  }
  fin();
  return parrafos;
}

// Panel con el resumen de un territorio: párrafos con los datos clave destacados.
function PanelResumen({ parrafos }) {
  return (
    <section className="alertas-resumen" aria-label="Resumen del territorio">
      {parrafos.map((par, i) => (
        <p key={i}>
          {par.map((x, k) =>
            x.m ? (
              <span key={k} className="alertas-marca">
                {x.t}
              </span>
            ) : (
              <React.Fragment key={k}>{x.t}</React.Fragment>
            ),
          )}
        </p>
      ))}
    </section>
  );
}

// ============================================================
// Header
// ============================================================
function Header() {
  return (
    <header className="app-header">
      <div className="app-header-inner">
        <div className="app-header-left">
          <div className="brand-eyebrow-row">
            <span className="brand-eyebrow">SLEP Costa Central</span>
            <span className="brand-divider">·</span>
            <span className="brand-eyebrow brand-eyebrow-muted">Motor de comparación</span>
          </div>
          <h1 className="app-title">
            Categoría de Desempeño
            <span className="app-title-sub"> — distribución de establecimientos</span>
          </h1>
          <p className="app-subtitle">
            {"Datos " +
              fmtRangoAnios(CatData.YEARS) +
              " · Sistema de Aseguramiento de la Calidad de la Educación"}
          </p>
          <p className="app-objective">
            Herramienta de análisis interno del SLEP Costa Central para visualizar cómo se
            distribuyen los establecimientos según su <strong>Categoría de Desempeño</strong> (Alto,
            Medio, Medio-Bajo, Insuficiente), comparando comunas, SLEPs, regiones o un
            establecimiento individual.
          </p>
          {/* sesión 35: enlace a la vista de trayectorias (paso 35, misma carpeta) */}
          <p className="app-enlace">
            <a href="trayectorias.html">Ver las trayectorias de los Servicios Locales</a>
          </p>
          {/* #15 (D-S33-9): aviso de cobertura parcial, uno por año parcial */}
          {CatData.COBERTURA.map((c) => (
            <p key={c.anio} className="app-aviso-cobertura" role="note">
              <strong>{"Cobertura parcial de " + c.anio + ":"}</strong>
              {" la Categoría de Desempeño " +
                c.anio +
                " está incorporada solo para " +
                fmtSleps(c.nombres) +
                " y sus establecimientos, donde es el año vigente. El resto del país, incluidas sus comunas y regiones, mantiene " +
                CatData.ANIO_VIGENTE +
                " como año vigente hasta que se incorpore la base nacional."}
            </p>
          ))}
        </div>
      </div>
    </header>
  );
}
function Segmented({ value, options, onChange }) {
  const opts = options.map((o) =>
    typeof o === "string"
      ? {
          value: o,
          label: o,
        }
      : o,
  );
  return (
    <div className="segmented" role="tablist">
      {opts.map((o) => (
        <button
          key={o.value}
          role="tab"
          aria-selected={value === o.value}
          className={"segmented-btn" + (value === o.value ? " is-active" : "")}
          onClick={() => onChange(o.value)}
        >
          {o.label}
        </button>
      ))}
    </div>
  );
}

// ============================================================
// Selector de entidad (modal: comuna / SLEP / región / establecimiento)
// ============================================================

// a1-F03: enfocables visibles de la caja del modal, en orden de documento y
// calculados en el momento (la lista cambia con la pestaña, la búsqueda y el tope).
function enfocablesModal(m) {
  return [...m.querySelectorAll("button, input, [tabindex]")].filter(
    (el) => !el.disabled && el.tabIndex >= 0 && el.getClientRects().length > 0,
  );
}

// Texto para buscar sin distinguir tildes, eñes ni mayúsculas: «basica» encuentra
// «Escuela Básica» y «vina», «Viña del Mar» (los nombres canónicos llevan tildes).
function paraBuscar(txt) {
  return String(txt || "")
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}
function EntityModal({
  onSelect,
  onCancel,
  multiple = false,
  yaElegidas = [],
  limite = 10,
  focoRespaldo = null,
}) {
  const [tab, setTab] = React.useState("comuna");
  const [q, setQ] = React.useState("");
  const [sel, setSel] = React.useState([]); // selección acumulada (solo modo múltiple)
  const ql = paraBuscar(q.trim());
  const claveDe = (it) => it.kind + "|" + it.cod;
  const yaSet = new Set(yaElegidas.map(claveDe));
  const selSet = new Set(sel.map(claveDe));
  const cupo = limite - yaElegidas.length; // cuántas más caben
  const restante = cupo - sel.length; // a1-F07: cuántas más se pueden marcar ahora
  const titulo = multiple ? "Agregar territorios" : "Seleccionar territorio";

  // a1-F03: el origen (el botón que abrió el modal) se lee en el primer render,
  // antes de que el autoFocus del buscador lo mueva.
  const modalRef = React.useRef(null);
  const [origen] = React.useState(() => document.activeElement);

  // a1-F03: Escape equivale a Cancelar (descarta la selección local, como el fondo).
  React.useEffect(() => {
    const h = (e) => {
      if (e.key === "Escape") onCancel();
    };
    window.addEventListener("keydown", h);
    return () => window.removeEventListener("keydown", h);
  }, [onCancel]);

  // a1-F03: Tab y Shift+Tab giran dentro del modal; si el foco quedó fuera, vuelve a él.
  React.useEffect(() => {
    const h = (e) => {
      if (e.key !== "Tab") return;
      const m = modalRef.current;
      if (!m) return;
      const f = enfocablesModal(m);
      if (!f.length) return;
      const i = f.indexOf(document.activeElement);
      if (i < 0) {
        e.preventDefault();
        (e.shiftKey ? f[f.length - 1] : f[0]).focus();
        return;
      }
      if (e.shiftKey && i === 0) {
        e.preventDefault();
        f[f.length - 1].focus();
      } else if (!e.shiftKey && i === f.length - 1) {
        e.preventDefault();
        f[0].focus();
      }
    };
    window.addEventListener("keydown", h);
    return () => window.removeEventListener("keydown", h);
  }, []);

  // a1-F03 / a1-F04: al cerrar, el foco vuelve al origen; si el origen ya no existe
  // o quedó deshabilitado (tope del comparador), va al respaldo que declara quien
  // abre el modal. Se descartan las repeticiones de Enter/Espacio sobre el destino
  // hasta soltar una tecla, para que la tecla que cerró no reabra el modal.
  React.useEffect(
    () => () => {
      const valido = (el) =>
        el && el !== document.body && document.contains(el) && !el.disabled && el.focus;
      let destino = origen;
      if (!valido(destino)) {
        destino = focoRespaldo ? focoRespaldo() : null;
        if (!valido(destino)) return;
      }
      destino.focus();
      const trago = (e) => {
        if (e.repeat && (e.key === "Enter" || e.key === " ") && e.target === destino) {
          e.preventDefault();
          e.stopPropagation();
        }
      };
      const fin = () => {
        window.removeEventListener("keydown", trago, true);
        window.removeEventListener("keyup", fin, true);
      };
      window.addEventListener("keydown", trago, true);
      window.addEventListener("keyup", fin, true);
    },
    [origen],
  );

  const toggleSel = (item) => {
    const k = claveDe(item);
    if (yaSet.has(k)) return; // ya está en la comparativa
    setSel((prev) => {
      if (prev.some((p) => claveDe(p) === k)) return prev.filter((p) => claveDe(p) !== k);
      if (prev.length >= cupo) return prev; // respeta el tope de 10
      return [...prev, item];
    });
  };
  let list = [];
  if (tab === "comuna") {
    list = DATA.comunas
      .filter((c) => !ql || paraBuscar(c.nom).includes(ql))
      .map((c) => ({
        kind: "comuna",
        cod: String(c.cod),
        nom: c.nom,
        sub: c.nom_reg,
      }));
  } else if (tab === "slep") {
    list = CatData.SLEPS.filter((s) => !ql || paraBuscar(s.nom).includes(ql)).map((s) => ({
      kind: "slep",
      cod: s.cod,
      nom: s.nom,
      rbds: DATA.sleps.filter((r) => String(r.cod_slep) === s.cod).map((r) => String(r.rbd)),
      sub: "Traspaso " + s.anio_traspaso,
    }));
  } else if (tab === "region") {
    list = CatData.REGIONES.filter((r) => !ql || paraBuscar(r.nom).includes(ql)).map((r) => ({
      kind: "region",
      cod: r.cod,
      nom: r.nom,
      sub: r.comunas.length + " comunas",
    }));
  } else {
    // establecimiento: requiere búsqueda (catálogo grande); limitar resultados.
    list = ql
      ? CatData.ESTAB_CAT.filter(
          (e) => paraBuscar(e.nom).includes(ql) || String(e.rbd).includes(ql),
        )
          .slice(0, 60)
          .map((e) => ({
            kind: "establecimiento",
            cod: e.rbd,
            nom: e.nom,
            sub: (e.nom_com || "") + " · RBD " + e.rbd,
          }))
      : [];
  }
  const tabs = [
    ["comuna", "Comuna"],
    ["slep", "SLEP"],
    ["region", "Región"],
    ["establecimiento", "Establecimiento"],
  ];
  return (
    <div className="modal-backdrop" onClick={onCancel}>
      <div
        className="modal"
        ref={modalRef}
        role="dialog"
        aria-modal="true"
        aria-label={titulo}
        onClick={(e) => e.stopPropagation()}
      >
        <div className="modal-header">
          <h2 className="modal-title">{titulo}</h2>
          {/* a1-F05: cierre en el encabezado con nombre accesible; equivale a Cancelar */}
          <button
            type="button"
            className="icon-btn"
            aria-label="Cerrar"
            title="Cerrar"
            onClick={onCancel}
          >
            ✕
          </button>
        </div>
        <div className="modal-tabs">
          {tabs.map(([k, lbl]) => (
            <button
              key={k}
              className={"modal-tab" + (tab === k ? " is-active" : "")}
              onClick={() => {
                setTab(k);
                setQ("");
              }}
            >
              {lbl}
            </button>
          ))}
        </div>
        <div className="modal-body">
          <input
            className="input-search"
            placeholder={tab === "establecimiento" ? "Buscar por nombre o RBD…" : "Buscar…"}
            value={q}
            onChange={(e) => setQ(e.target.value)}
            autoFocus={true}
            style={{
              width: "100%",
              padding: "8px 10px",
              marginBottom: 10,
              border: "1px solid var(--border-2)",
              borderRadius: "var(--radius-2)",
              fontFamily: "var(--font-body)",
              fontSize: "var(--fs-body)",
            }}
          />
          {multiple && (
            <div className="modal-hint-multi">
              {/* a1-F07: el aviso cuenta lo que resta, no el cupo inicial */}
              {cupo <= 0
                ? "Ya alcanzaste el máximo de " + limite + " territorios."
                : restante <= 0
                  ? "Llegaste al máximo de " + limite + " territorios. Desmarca uno para elegir otro."
                  : "Selecciona hasta " +
                    restante +
                    " " +
                    (restante === 1 ? "territorio más" : "territorios más") +
                    " · marcados: " +
                    sel.length}
            </div>
          )}
          <div
            className="comuna-checklist"
            style={{
              maxHeight: 320,
            }}
          >
            {list.length === 0 && (
              <div className="empty-state">
                {tab === "establecimiento" && !ql
                  ? "Escribe para buscar un establecimiento"
                  : "Sin resultados"}
              </div>
            )}
            {list.map((item) => {
              const k = claveDe(item);
              const yaEsta = yaSet.has(k);
              const marcado = selSet.has(k);
              const bloqueado = !multiple ? false : yaEsta || (!marcado && sel.length >= cupo);
              const activar = () => {
                if (!multiple) {
                  onSelect(item);
                  return;
                }
                if (bloqueado) return;
                toggleSel(item);
              };
              return (
                // a1-F02: filas operables con teclado (Tab; Enter o Espacio = clic)
                <div
                  key={k}
                  className={
                    "check-row" +
                    (multiple && marcado ? " is-checked" : "") +
                    (bloqueado ? " is-disabled" : "")
                  }
                  tabIndex={bloqueado ? -1 : 0}
                  role={multiple ? "checkbox" : "button"}
                  aria-checked={multiple ? marcado || yaEsta : undefined}
                  aria-disabled={bloqueado || undefined}
                  onClick={activar}
                  onKeyDown={(e) => {
                    if (e.key === "Enter" || e.key === " ") {
                      e.preventDefault();
                      activar();
                    }
                  }}
                >
                  {multiple && (
                    <span
                      className={"check-box" + (marcado ? " is-on" : "") + (yaEsta ? " is-ya" : "")}
                    >
                      {(marcado || yaEsta) && (
                        <svg
                          viewBox="0 0 16 16"
                          width="12"
                          height="12"
                          fill="none"
                          stroke="currentColor"
                          strokeWidth="2.5"
                          strokeLinecap="round"
                          strokeLinejoin="round"
                        >
                          <polyline points="3 8 7 12 13 4" />
                        </svg>
                      )}
                    </span>
                  )}
                  <span className="check-name">{item.nom}</span>
                  <span className="check-region">{yaEsta ? "ya agregado" : item.sub}</span>
                </div>
              );
            })}
          </div>
        </div>
        <div className="modal-footer">
          <button className="estab-popup-btn" onClick={onCancel}>
            Cancelar
          </button>
          {multiple && (
            <button
              className="estab-popup-btn is-primary"
              disabled={sel.length === 0}
              onClick={() => onSelect(sel)}
            >
              Agregar{sel.length > 0 ? " (" + sel.length + ")" : ""}
            </button>
          )}
        </div>
      </div>
    </div>
  );
}

// ============================================================
// Trayectoria (año arriba, marca de color abajo; antiguo -> reciente)
// ============================================================
// a14-B: segunda señal. La altura de la marca codifica la categoría, en el orden de
// CatData.CATEGORIAS (Insuficiente -> Alto); «sin categoría» usa la altura base.
const TRAJ_ALTURA_BASE = 7; // px: Insuficiente y «sin categoría»
const TRAJ_ALTURA_PASO = 6; // px entre categorías consecutivas
function alturaTrayectoria(categoria) {
  const i = CatData.CATEGORIAS.indexOf(categoria);
  return TRAJ_ALTURA_BASE + (i < 0 ? 0 : i) * TRAJ_ALTURA_PASO;
}
function Trayectoria({ serie, anioVigente, anios, nivel }) {
  // a4-O1: orden cronológico ascendente: el año más antiguo primero, el vigente al final.
  const ordenada = serie.slice().sort((a, b) => a.anio - b.anio);
  // Con `anios` (tabla de Avances y alertas), cada fila dibuja todos esos años en el
  // mismo orden y un año sin registro deja su hueco vacío: los años forman columnas.
  if (anios) {
    const porAnio = new Map(ordenada.map((p) => [p.anio, p]));
    return (
      <span className="traj">
        {anios.map((y) => {
          const p = porAnio.get(y);
          if (!p)
            return (
              <span key={y} className="traj-year is-vacio" aria-hidden="true">
                <span className="traj-year-lbl">{y}</span>
                <span className="traj-bar" />
              </span>
            );
          return <TrayectoriaAnio key={y} p={p} anioVigente={anioVigente} nivel={nivel} />;
        })}
      </span>
    );
  }
  return (
    <span className="traj">
      {ordenada.map((p) => (
        <TrayectoriaAnio key={p.anio} p={p} anioVigente={anioVigente} />
      ))}
    </span>
  );
}
// Con `nivel` (tabla de Avances y alertas), la marca es un botón con un recuadro
// emergente (cursor, toque o teclado) que da la categoría y su año.
function TrayectoriaAnio({ p, anioVigente, nivel }) {
  const esSi = p.categoria == null || p.categoria === "s/i";
  const color = esSi ? null : CatData.CAT_COLORS[p.categoria];
  const esVigente = p.anio === anioVigente;
  const nombre = esSi ? "Sin categoría" : CatData.nombreCategoria(p);
  const motivo = esSi && p.motivo ? CatData.MOTIVOS[p.motivo] || p.motivo : null;
  const nuevo = p.provisorio ? "etiqueta provisoria por ser nuevo en el nivel, no un resultado" : null;
  const marca = (
    <span className="traj-bar">
      <span
        className={"traj-mark" + (esSi ? " is-si" : "") + (esVigente ? " is-vigente" : "")}
        style={
          esSi
            ? { height: alturaTrayectoria(null) }
            : {
                background: color,
                height: alturaTrayectoria(p.categoria),
              }
        }
        title={nivel ? undefined : p.anio + ": " + nombre + (motivo ? " — " + motivo : "") + (nuevo ? ", " + nuevo : "") + (esVigente ? " (vigente)" : "")}
      />
    </span>
  );
  if (!nivel)
    return (
      <span className="traj-year">
        <span className={"traj-year-lbl" + (esVigente ? " is-vigente" : "")}>{p.anio}</span>
        {marca}
      </span>
    );
  const linea = "Categoría de Desempeño " + p.anio + " en " + CatData.NIVELES[nivel] + (esVigente ? ", el año vigente" : "") + ".";
  return (
    <button
      type="button"
      className="traj-year traj-boton"
      aria-label={p.anio + ": " + nombre + (motivo ? ", " + motivo.toLowerCase() : "") + (nuevo ? ", " + nuevo : "") + ". " + linea}
    >
      <span className={"traj-year-lbl" + (esVigente ? " is-vigente" : "")} aria-hidden="true">
        {p.anio}
      </span>
      {marca}
      <span className="alertas-tip" aria-hidden="true">
        <b>{nombre}</b>
        {motivo && <span>{"Motivo: " + motivo.toLowerCase() + "."}</span>}
        {nuevo && <span>{"Es la etiqueta provisoria de la Agencia para quien es nuevo en el nivel, no un resultado."}</span>}
        <span>{linea}</span>
      </span>
    </button>
  );
}

// ============================================================
// Fila de establecimiento (clickeable: despliega trayectoria en texto)
// ============================================================
// Item de un tipo de enseñanza en el desglose de la ficha. Si el tipo tiene
// desglose por grado (básica 2, media 5/7), muestra un control colapsable con
// el reparto por grado; colapsado por defecto. Si no hay grado, solo la cifra.
function EnseItem({ d }) {
  return (
    <li className={"ee-ense-item" + (d.nivel ? " has-cat" : "")}>
      <div className="ee-ense-head">
        <span className="ee-ense-label">{d.label + ":"}</span>
        <span className="ee-ense-mat">{fmtInt(d.matricula)}</span>
      </div>
    </li>
  );
}
function EeRow({ ee }) {
  const [open, setOpen] = React.useState(false);
  // a5: el detalle vertical va del vigente al más antiguo; la trayectoria horizontal (Trayectoria) sigue ascendente
  const serieDesc = ee.serie.slice().sort((a, b) => b.anio - a.anio);
  return (
    <li className="ee-row-li">
      <div
        className={"ee-row" + (open ? " is-open" : "")}
        role="button"
        tabIndex={0}
        aria-expanded={open}
        onClick={() => setOpen((o) => !o)}
        onKeyDown={(e) => {
          if (e.key === "Enter" || e.key === " ") {
            e.preventDefault();
            setOpen((o) => !o);
          }
        }}
      >
        <span className="ee-row-main">
          <span className="ee-row-name">{ee.nom}</span>
          {ee.provisorio && (
            <span className="ee-row-nuevo">
              {CatData.nombreCategoria({ categoria: ee.vigente, provisorio: true }) + ": la Agencia lo considera nuevo en " + CatData.NIVELES[ee.nivel]}
            </span>
          )}
          <span className="ee-row-meta">
            {ee.nom_com && <span>{ee.nom_com}</span>}
            {ee.nom_com && <span className="ee-row-sep">·</span>}
            <span>{CatData.DEPE_LABELS[ee.cod_depe2] || "Dependencia s/i"}</span>
            <span className="ee-row-sep">·</span>
            <span className="ee-row-rbd">RBD {ee.rbd}</span>
            {ee.mat_nivel_vig != null && (
              <React.Fragment>
                <span className="ee-row-sep">·</span>
                <span className="ee-row-matricula">
                  {"Matrícula " +
                    CatData.ANIO_MAT_VIGENTE +
                    ": " +
                    fmtInt(ee.mat_nivel_vig) +
                    " en " +
                    (CatData.NIVELES[ee.nivel] || ee.nivel)}
                  {ee.mat_total_vig != null &&
                    ee.mat_total_vig !== ee.mat_nivel_vig &&
                    " · " + fmtInt(ee.mat_total_vig) + " en total"}
                </span>
              </React.Fragment>
            )}
          </span>
        </span>
        <Trayectoria serie={ee.serie} anioVigente={ee.anio_vigente} />
      </div>
      {open && (
        <div className="ee-detail">
          <span className="ee-detail-title">Trayectoria y matrícula por año</span>
          <ul className="ee-detail-list">
            {serieDesc.map((p) => {
              const sinMedicion = p.categoria == null;
              const esSi = sinMedicion || p.categoria === "s/i";
              const color = esSi ? null : CatData.CAT_COLORS[p.categoria];
              const esVigente = p.anio === ee.anio_vigente;
              let txt;
              if (sinMedicion) txt = "Sin medición";
              else if (p.categoria === "s/i")
                txt =
                  "Sin categoría" +
                  (p.motivo ? " · " + (CatData.MOTIVOS[p.motivo] || p.motivo) : "");
              else txt = CatData.nombreCategoria(p);
              const matNivel = CatData.matriculaNivel(ee.rbd, ee.nivel, p.anio);
              const desglose = CatData.matriculaDesglose(ee.rbd, p.anio);
              const totalEE = CatData.matriculaTotalEE(ee.rbd, p.anio);
              return (
                <li
                  key={p.anio}
                  className={"ee-detail-row" + (esVigente ? " is-vigente" : "")}
                >
                  <div className="ee-detail-head">
                    <span className="ee-detail-year">
                      {p.anio}
                      {esVigente ? " (vigente)" : ""}
                    </span>
                    <span
                      className="ee-detail-mark"
                      style={
                        color
                          ? {
                              background: color,
                            }
                          : null
                      }
                      data-si={esSi ? "1" : null}
                    />
                    <span className="ee-detail-cat">{txt}</span>
                  </div>
                  {matNivel != null && (
                    <div className="ee-detail-matnivel">
                      {fmtInt(matNivel) +
                        (matNivel === 1 ? " matriculado en " : " matriculados en ") + // a1-F01
                        (CatData.NIVELES[ee.nivel] || ee.nivel)}
                    </div>
                  )}
                  {desglose.length > 0 && (
                    <React.Fragment>
                      <div className="ee-detail-ense-head">
                        <span className="ee-detail-ense-col-nivel">Nivel</span>
                        <span className="ee-detail-ense-col-mat">N° de estudiantes</span>
                      </div>
                      <ul className="ee-detail-ense-list">
                        {desglose.map((d) => (
                          <EnseItem key={d.cod_ense2} d={d} />
                        ))}
                      </ul>
                    </React.Fragment>
                  )}
                  {totalEE != null && (
                    <div className="ee-detail-ense-total">
                      <span className="ee-ense-label">Total establecimiento:</span>
                      <span className="ee-ense-mat">{fmtInt(totalEE)}</span>
                    </div>
                  )}
                </li>
              );
            })}
          </ul>
          {(() => {
            // Evolución de la matrícula del nivel mostrado a lo largo de los años
            // disponibles. Dato de tamaño, separado de la trayectoria de categoría.
            const serieMat = CatData.matriculaSerieNivel(ee.rbd, ee.nivel);
            const conDato = serieMat.filter((s) => s.mat != null);
            if (conDato.length < 2) return null; // sin evolución que mostrar
            const ini = conDato[0],
              fin = conDato[conDato.length - 1];
            const delta = fin.mat - ini.mat;
            const signo = delta > 0 ? "+" : "";
            const pctVar = ini.mat > 0 ? delta / ini.mat : null;
            const dirCls = delta > 0 ? " is-up" : delta < 0 ? " is-down" : "";
            return (
              <div className="ee-detail-evol">
                <span className="ee-detail-evol-title">
                  {"Evolución de la matrícula en " + (CatData.NIVELES[ee.nivel] || ee.nivel)}
                </span>
                <ul className="ee-evol-list">
                  {serieMat.map((s) => (
                    <li key={s.anio} className="ee-evol-item">
                      <span className="ee-evol-year">{s.anio}</span>
                      <span className="ee-evol-val">{s.mat != null ? fmtInt(s.mat) : "—"}</span>
                    </li>
                  ))}
                </ul>
                <div className={"ee-detail-evol-delta" + dirCls}>
                  {ini.anio +
                    "→" +
                    fin.anio +
                    ": " +
                    signo +
                    fmtInt(delta) +
                    (pctVar != null ? " (" + signo + fmtPct1(pctVar) + ")" : "")}
                </div>
              </div>
            );
          })()}
        </div>
      )}
    </li>
  );
}

// ============================================================
// Columna de categoría
// ============================================================
// a3-P11: fondo de cada cabecera de columna, un tono oscuro propio de su categoría,
// con texto blanco en las cuatro (decisiones/20260925_decision_paleta_categorias_v2.md).
// Las marcas, la leyenda, los puntos del comparador y el mapa de calor siguen leyendo
// CatData.CAT_COLORS.
const CAT_CABECERA_FONDO = {
  INSUFICIENTE: "var(--cat-insuf-cab)",
  "MEDIO-BAJO": "var(--cat-mbajo-cab)",
  MEDIO: "var(--cat-medio-cab)",
  ALTO: "var(--cat-alto-cab)",
};
function CatColumn({ categoria, stat, establecimientos, matTotal }) {
  const label = CatData.CAT_LABELS[categoria];
  // pct autoritativo desde el territorial (n_ee/n_categorizados ya calculado en R).
  const pct = stat.pct != null ? stat.pct : stat.total > 0 ? stat.n_ee / stat.total : 0;
  // Matrícula del nivel mostrado, sumada sobre los EE de esta categoría. Dato de
  // contexto aditivo; NO interviene en el pct (que es conteo de EE). mat_nivel_vig
  // puede ser null (EE sin ese nivel ese año) -> cuenta 0.
  const matNivel = establecimientos.reduce((s, ee) => s + (ee.mat_nivel_vig || 0), 0);
  // % de matrícula: fracción de estudiantes del nivel del territorio (solo EE
  // categorizados, mismo universo que el % de establecimientos) que asiste a EE
  // de esta categoría. No pondera la categoría; es lectura paralela al % de EE.
  const matPct = matTotal > 0 ? matNivel / matTotal : null;
  return (
    <div className="cat-col">
      <div
        className="cat-col-head"
        style={{
          background: CAT_CABECERA_FONDO[categoria],
        }}
      >
        <span className="cat-col-title">{label}</span>
        <span className="cat-col-stat">
          <strong>{fmtInt(stat.n_ee)}</strong>{" "}
          {stat.n_ee === 1 ? "establecimiento" : "establecimientos"}
          {pct != null && " (" + fmtPct1(pct) + " del total del nivel para el territorio)"}
        </span>
        <span className="cat-col-mat">
          {/* a1-F01: plural concordante */}
          <strong>{fmtInt(matNivel)}</strong> {matNivel === 1 ? "estudiante" : "estudiantes"}
          {matPct != null && " (" + fmtPct1(matPct) + " del total del nivel para el territorio)"}
        </span>
      </div>
      <div className="cat-col-bar">
        <div
          className="cat-col-bar-fill"
          style={{
            width: (pct * 100).toFixed(1) + "%",
          }}
        />
      </div>
      {establecimientos.length === 0 ? (
        <div className="cat-col-empty">Sin establecimientos en esta categoría</div>
      ) : (
        <ul className="cat-col-list">
          {establecimientos.map((ee) => (
            <EeRow key={ee.rbd} ee={ee} />
          ))}
        </ul>
      )}
    </div>
  );
}

// ============================================================
// Sección sin categoría vigente
// ============================================================
function SinVigente({ sv, listaEE, listaSinMedicion, anio }) {
  const motivos = Object.keys(sv);
  const total = motivos.reduce((a, m) => a + sv[m], 0);
  const lista = listaEE || [];
  const listaSM = listaSinMedicion || [];
  if (motivos.length === 0 && lista.length === 0 && listaSM.length === 0) return null;
  return (
    <div className="sin-vigente">
      <h3 className="sin-vigente-title">Sin categoría vigente</h3>
      <p className="sin-vigente-sub">
        {/* a1-F01: plural concordante */}
        {fmtInt(total)} {total === 1 ? "establecimiento" : "establecimientos"} sin categoría en{" "}
        {anio} (conteo oficial).{" "}
        {total === 1 ? "No entra" : "No entran"} en la distribución de las cuatro categorías.
      </p>
      {motivos.length > 0 && (
        <div className="sin-vigente-motivos">
          {motivos.map((m) => (
            <div key={m} className="sin-vigente-motivo">
              <span className="sin-vigente-n">{fmtInt(sv[m])}</span>
              <span className="sin-vigente-lbl">{CatData.MOTIVOS[m] || m}</span>
            </div>
          ))}
        </div>
      )}
      {lista.length > 0 && (
        <div className="sin-vigente-lista">
          <span className="sin-vigente-lista-head">
            Establecimientos identificados ({fmtInt(lista.length)}) · click para ver su trayectoria
          </span>
          <ul className="cat-col-list sin-vigente-ul">
            {lista.map((ee) => (
              <EeRow key={ee.rbd} ee={ee} />
            ))}
          </ul>
        </div>
      )}
      {listaSM.length > 0 && (
        <div className="sin-vigente-lista">
          <span className="sin-vigente-lista-head">
            Sin categoría de desempeño en {anio} ({fmtInt(listaSM.length)}) · click
            para ver su trayectoria
          </span>
          <ul className="cat-col-list sin-vigente-ul">
            {listaSM.map((ee) => (
              <EeRow key={ee.rbd} ee={ee} />
            ))}
          </ul>
        </div>
      )}
    </div>
  );
}

// ============================================================
// Filtro de chips multi-select (comuna, dependencia); todas activas por defecto.
// ============================================================
// minimo: si es 1, la última opción encendida no se puede apagar. accion: botón al final.
function ChipFilter({ titulo, items, activas, onToggle, minimo = 0, accion = null }) {
  if (items.length <= 1) return null; // sin filtro si hay un solo valor
  return (
    <div className="chip-filter" role="group" aria-label={titulo.replace(/:$/, "")}>
      <span className="chip-filter-title">{titulo}</span>
      <div className="chip-filter-chips">
        {items.map((it) => {
          const on = activas.has(it.cod);
          return (
            <button
              key={it.cod}
              className={"filter-chip" + (on ? " is-on" : "")}
              aria-pressed={on}
              disabled={on && activas.size <= minimo}
              onClick={() => onToggle(it.cod)}
            >
              {it.nom}
            </button>
          );
        })}
        {accion}
      </div>
    </div>
  );
}

// ============================================================
// Hoja comparativa: comparación entre territorios (segunda hoja)
// ============================================================

// Filtro de dependencia para la comparativa: ofrece el universo de
// dependencias del catálogo (no las presentes en una entidad puntual,
// porque el conjunto de entidades es heterogéneo). "Todas" = sin filtro.
function CmpDepFilter({ depActiva, onChange }) {
  const items = Object.entries(CatData.DEPE_LABELS)
    .map(([cod, nom]) => ({
      cod,
      nom,
    }))
    .sort((a, b) => a.cod.localeCompare(b.cod));
  return (
    <div className="chip-filter">
      <span className="chip-filter-title">Dependencia</span>
      <div className="chip-filter-chips">
        <button
          className={"filter-chip" + (depActiva === null ? " is-on" : "")}
          onClick={() => onChange(null)}
        >
          Todas
        </button>
        {items.map((it) => (
          <button
            key={it.cod}
            className={"filter-chip" + (depActiva === it.cod ? " is-on" : "")}
            onClick={() => onChange(it.cod)}
          >
            {it.nom}
          </button>
        ))}
      </div>
    </div>
  );
}

// Distribución n/% por categoría + sin-vigente, desde los EE de una
// entidad en un nivel, aplicando el filtro de dependencia global.
// Cuenta EE (sin ponderación, sin GSE); el % es n_categoria / n_categorizados.
function distEntidadComparativa(entity, nivel, depActiva) {
  const todos = CatData.getEstablecimientos(entity, nivel);
  const ee =
    depActiva === null ? todos : todos.filter((e) => String(e.cod_depe2) === String(depActiva));
  const cats = {};
  CatData.CATEGORIAS.forEach((c) => {
    cats[c] = {
      n_ee: 0,
      pct: 0,
      mat: 0,
    };
  });
  let categorizados = 0,
    sinVigente = 0,
    matTotalNivel = 0;
  // mat: suma de la matrícula del nivel mostrado (no el total del EE) sobre los
  // EE de cada categoría. Dato de contexto aditivo; NO altera el pct, que sigue
  // siendo conteo de establecimientos. mat_nivel_vig puede ser null (EE sin ese
  // nivel ese año) -> cuenta 0. matTotalNivel: mismo dato sobre TODOS los EE
  // categorizados (denominador del % de matrícula; mismo universo que el % de EE).
  ee.forEach((e) => {
    if (e.vigente && cats[e.vigente]) {
      cats[e.vigente].n_ee += 1;
      cats[e.vigente].mat += e.mat_nivel_vig || 0;
      matTotalNivel += e.mat_nivel_vig || 0;
      categorizados += 1;
    } else {
      sinVigente += 1;
    }
  });
  CatData.CATEGORIAS.forEach((c) => {
    cats[c].pct = categorizados > 0 ? cats[c].n_ee / categorizados : 0;
  });
  return {
    cats,
    total: categorizados,
    sinVigente,
    matTotalNivel,
    anio: CatData.anioVigenteDe(entity), // año vigente de la entidad (D-S33-9)
  };
}
function ComparativaSheet({ nivel, depActiva, onDepChange }) {
  const [entidades, setEntidades] = React.useState([]); // máx 4
  const [picker, setPicker] = React.useState(false);
  const LIMITE = 10;
  const addEntity = (itemOrList) => {
    const nuevos = Array.isArray(itemOrList) ? itemOrList : [itemOrList];
    setEntidades((prev) => {
      const clave = (e) => e.kind + "|" + e.cod;
      const vistos = new Set(prev.map(clave));
      const acc = [...prev];
      for (const it of nuevos) {
        const k = clave(it);
        if (vistos.has(k)) continue; // sin duplicados
        if (acc.length >= LIMITE) break; // respeta el tope de 10
        acc.push(it);
        vistos.add(k);
      }
      return acc;
    });
    setPicker(false);
  };
  // a1-F04: al quitar un chip, el foco pasa a la ✕ del chip que ocupa su lugar
  // (o a "+ Agregar" si era el último), en vez de caer en BODY.
  const focoTrasQuitar = React.useRef(null);
  const removeEntity = (item) => {
    const clave = (e) => e.kind + "|" + e.cod;
    focoTrasQuitar.current = entidades.findIndex((e) => clave(e) === clave(item));
    setEntidades((prev) => prev.filter((e) => clave(e) !== clave(item)));
  };
  React.useEffect(() => {
    const i = focoTrasQuitar.current;
    if (i === null) return;
    focoTrasQuitar.current = null;
    const xs = document.querySelectorAll(".cmp-chip-x");
    const destino = xs[i] || document.querySelector(".cmp-add-btn");
    if (destino) destino.focus();
  }, [entidades]);
  const KIND_LBL = {
    comuna: "Comuna",
    slep: "SLEP",
    region: "Región",
    establecimiento: "Estab.",
  };

  // Distribución por columna (memoizada por entidades, nivel y filtro).
  const cols = React.useMemo(
    () =>
      entidades.map((e) => ({
        entity: e,
        dist: distEntidadComparativa(e, nivel, depActiva),
      })),
    [entidades, nivel, depActiva],
  );

  // % máximo por categoría (para destacar la columna líder en cada fila).
  const maxPctPorCat = {};
  CatData.CATEGORIAS.forEach((c) => {
    maxPctPorCat[c] = Math.max(0, ...cols.map((col) => col.dist.cats[c].pct));
  });

  // Resalte cruzado: índice de fila y columna bajo el cursor.
  const [hl, setHl] = React.useState({
    fila: null,
    col: null,
  });
  const limpiarHl = () =>
    setHl({
      fila: null,
      col: null,
    });

  // Mapa de calor por fila: cada categoría usa SU color; la intensidad del
  // fondo es proporcional al % dentro de la fila, normalizada al máximo de
  // esa fila. La intensidad expresa concentración de la categoría en el
  // territorio (no gravedad: en Alto, más intenso = más establecimientos Alto).
  const hexToRgba = (hex, alfa) => {
    const h = String(hex).replace("#", "");
    const r = parseInt(h.length === 3 ? h[0] + h[0] : h.slice(0, 2), 16);
    const g = parseInt(h.length === 3 ? h[1] + h[1] : h.slice(2, 4), 16);
    const b = parseInt(h.length === 3 ? h[2] + h[2] : h.slice(4, 6), 16);
    return "rgba(" + r + ", " + g + ", " + b + ", " + alfa.toFixed(3) + ")";
  };
  const fondoHeat = (categoria, pct) => {
    if (pct <= 0) return "transparent";
    const t = Math.min(1, pct / Math.max(0.0001, maxPctPorCat[categoria]));
    const alfa = 0.1 + t * 0.55; // de tenue a intenso
    return hexToRgba(CatData.CAT_COLORS[categoria], alfa);
  };
  const clsCol = (ci) => (hl.col === ci ? " is-hl-col" : "");
  const clsCelda = (fi, ci) =>
    hl.col === ci && hl.fila === fi ? " is-hl-cross" : hl.col === ci ? " is-hl-col" : "";
  return (
    <div className="cmp-sheet">
      <div className="cmp-picker">
        {/* a1-F04: rótulo enfocable por programa (no es parada de Tab): respaldo del foco */}
        <span className="cmp-picker-label" tabIndex={-1}>
          Territorios a comparar
        </span>
        {entidades.map((e) => (
          <span key={e.kind + e.cod} className="cmp-chip">
            <span className="cmp-chip-kind">{KIND_LBL[e.kind] || e.kind}</span>
            {e.nom}
            <button className="cmp-chip-x" title="Quitar" onClick={() => removeEntity(e)}>
              ×
            </button>
          </span>
        ))}
        <button
          className="cmp-add-btn"
          disabled={entidades.length >= LIMITE}
          onClick={() => setPicker(true)}
        >
          + Agregar
        </button>
        {entidades.length > 0 && (
          <button
            className="cmp-clear-btn"
            onClick={() => {
              // a6-C6: tras Limpiar, el foco pasa a "+ Agregar"
              focoTrasQuitar.current = entidades.length;
              setEntidades([]);
            }}
          >
            Limpiar
          </button>
        )}
        <span className="cmp-hint">
          {entidades.length >= LIMITE
            ? "Máximo " + LIMITE + " territorios (favorece la comparabilidad)"
            : "Hasta " + LIMITE + " · mezcla comuna, SLEP y región"}
        </span>
      </div>
      <CmpDepFilter depActiva={depActiva} onChange={onDepChange} />
      {entidades.length === 0 ? (
        <div className="cmp-empty">
          Agrega al menos dos territorios para comparar su distribución de establecimientos por
          categoría de desempeño.
        </div>
      ) : (
        <div className="cmp-table-wrap">
          <table className="cmp-table" onMouseLeave={limpiarHl}>
            <thead>
              <tr>
                <th className="cmp-corner">Categoría de desempeño</th>
                {cols.map((col, ci) => (
                  <th
                    key={col.entity.kind + col.entity.cod}
                    className={clsCol(ci)}
                    onMouseEnter={() =>
                      setHl((h) => ({
                        ...h,
                        col: ci,
                      }))
                    }
                  >
                    {col.entity.nom}
                    <span className="cmp-th-kind">
                      {(KIND_LBL[col.entity.kind] || col.entity.kind) + " · " + col.dist.anio}
                    </span>
                  </th>
                ))}
              </tr>
            </thead>
            <tbody>
              {CatData.CATEGORIAS.map((c, fi) => (
                <tr key={c} className={hl.fila === fi ? "is-hl-row" : ""}>
                  <td className="cmp-cat-cell">
                    {CatData.CAT_LABELS[c]}
                    <span
                      className="cmp-cat-dot"
                      style={{
                        background: CatData.CAT_COLORS[c],
                      }}
                    />
                  </td>
                  {cols.map((col, ci) => {
                    const v = col.dist.cats[c];
                    const esMax = col.dist.total > 0 && v.pct === maxPctPorCat[c] && v.pct > 0;
                    return (
                      <td
                        key={col.entity.kind + col.entity.cod}
                        className={
                          "cmp-cell cmp-cell-heat" + (esMax ? " is-max" : "") + clsCelda(fi, ci)
                        }
                        style={{
                          background: fondoHeat(c, v.pct),
                        }}
                        title={
                          fmtInt(v.mat) +
                          " estudiantes en " +
                          fmtInt(v.n_ee) +
                          (v.n_ee === 1 ? " establecimiento" : " establecimientos") +
                          " · " +
                          fmtPct1(
                            col.dist.matTotalNivel > 0 ? v.mat / col.dist.matTotalNivel : null,
                          ) +
                          " de la matrícula de " +
                          CatData.NIVELES[nivel]
                        }
                        onMouseEnter={() =>
                          setHl({
                            fila: fi,
                            col: ci,
                          })
                        }
                      >
                        <span className="cmp-cell-pct">{fmtPct1(v.pct)}</span>
                        <span className="cmp-cell-n">· {fmtInt(v.n_ee)} EE</span>
                      </td>
                    );
                  })}
                </tr>
              ))}
              <tr className="cmp-row-total">
                <td className="cmp-cat-cell">Total categorizados</td>
                {cols.map((col, ci) => (
                  <td
                    key={col.entity.kind + col.entity.cod}
                    className={clsCol(ci)}
                    onMouseEnter={() =>
                      setHl((h) => ({
                        ...h,
                        col: ci,
                      }))
                    }
                  >
                    <span className="cmp-cell-n">{fmtInt(col.dist.total)}</span>
                  </td>
                ))}
              </tr>
              <tr className="cmp-row-sv">
                <td
                  className="cmp-cat-cell"
                  style={{
                    fontStyle: "italic",
                  }}
                >
                  {/* a2-T2.2 (F09-B): esta fila suma s/i y sin medición; su rótulo lo dice
                      (la caja de la vista por territorio sigue siendo el conteo oficial). */}
                  Sin categoría en el año vigente (incluye sin medición)
                </td>
                {cols.map((col, ci) => (
                  <td
                    key={col.entity.kind + col.entity.cod}
                    className={clsCol(ci)}
                    onMouseEnter={() =>
                      setHl((h) => ({
                        ...h,
                        col: ci,
                      }))
                    }
                  >
                    <span
                      className="cmp-cell-n"
                      style={{
                        fontWeight: "var(--fw-regular)",
                        marginLeft: 0,
                        color: "var(--fg-2)",
                      }}
                    >
                      {fmtInt(col.dist.sinVigente)}
                    </span>
                  </td>
                ))}
              </tr>
            </tbody>
          </table>
        </div>
      )}
      {picker && (
        <EntityModal
          multiple={true}
          yaElegidas={entidades}
          limite={LIMITE}
          onSelect={addEntity}
          onCancel={() => setPicker(false)}
          focoRespaldo={() => document.querySelector(".cmp-picker-label")}
        />
      )}
    </div>
  );
}

// ============================================================
// Avances y alertas (#20, sesión 34; avances, prioridades y «Todos», sesión 36)
// ============================================================
// Las reglas de cada alerta, su prioridad y cada avance están en
// 10_utils/10_alertas.R; el motor solo los muestra. Las tarjetas filtran la
// tabla; un segundo clic, o «Quitar filtro», vuelve a mostrar todas. En «Todos»
// cada fila es un establecimiento en un nivel; el total de Insuficiente cuenta
// establecimientos distintos y siempre va con su desglose por nivel (decisión
// del titular del 2026-12-17, que acota el invariante de básica y media).
const NIVEL_CORTO = { basica: "Básica", media: "Media" };
const ALERTA_TIPOS = {
  seguidas: { etiqueta: "Insuficiente sostenido", orden: 1 },
  sin_categoria: { etiqueta: "Sin categoría tras Insuficiente sostenido", orden: 2 },
  recaida: { etiqueta: "Recaída en Insuficiente", orden: 3 },
  primer_descenso: { etiqueta: "Primer descenso a Insuficiente", orden: 4 },
  descenso_sostenido: { etiqueta: "Descenso sostenido", orden: 5 },
  sin_superar_medio_bajo: { etiqueta: "Nunca ha superado Medio-Bajo", orden: 6 },
};
const AVANCE_TIPOS = {
  salio_insuficiente: { etiqueta: "Salió de Insuficiente", plural: "Salieron de Insuficiente", orden: 1 },
  mejor_categoria: { etiqueta: "Alcanzó su mejor categoría", plural: "Alcanzaron su mejor categoría", orden: 2 },
  ascenso_sostenido: { etiqueta: "Ascenso sostenido", plural: "Ascensos sostenidos", orden: 3 },
  alto_sostenido: { etiqueta: "Alto sostenido", plural: "Altos sostenidos", orden: 4 },
};
const PRIORIDADES = {
  critica: { etiqueta: "Crítica", titulo: "Prioridad crítica", orden: 1 },
  alta: { etiqueta: "Alta", titulo: "Prioridad alta", orden: 2 },
  seguimiento: { etiqueta: "Seguimiento", titulo: "Seguimiento", orden: 3 },
};
function tarjetasAvance(anio) {
  return [
    {
      id: "salio_insuficiente",
      desc: "Insuficiente en la evaluación anterior y una categoría superior en " + anio,
      ok: (f) => f.al.avance === "salio_insuficiente",
    },
    {
      id: "mejor_categoria",
      desc: "En " + anio + ", una categoría más alta que en todas sus evaluaciones anteriores, si tiene 3 o más",
      ok: (f) => f.al.avance === "mejor_categoria",
    },
    {
      id: "ascenso_sostenido",
      desc: "Dos subidas seguidas, o una de dos peldaños, hasta " + anio,
      ok: (f) => f.al.avance === "ascenso_sostenido",
    },
    {
      id: "alto_sostenido",
      desc: "Alto en " + anio + " y en la evaluación anterior",
      ok: (f) => f.al.avance === "alto_sostenido",
    },
  ];
}
function tarjetasAlerta(anio) {
  return [
    {
      id: "critica",
      desc: "Insuficiente en " + anio + ", o sin categoría después de 4 o más evaluaciones seguidas en Insuficiente",
      ok: (f) => f.al.prioridad === "critica",
      grave: true,
    },
    {
      id: "alta",
      desc: "Sin categoría en " + anio + " después de 2 o 3 evaluaciones seguidas en Insuficiente",
      ok: (f) => f.al.prioridad === "alta",
    },
    {
      id: "seguimiento",
      desc: "Descenso sostenido sin llegar a Insuficiente, o sigue en Medio-Bajo sin haberlo superado nunca, si tiene 3 o más evaluaciones anteriores",
      ok: (f) => f.al.prioridad === "seguimiento",
    },
  ];
}
const PELDANOS_TXT = { 1: "un peldaño", 2: "dos peldaños", 3: "tres peldaños" };
function alertaDetalle(al, anio) {
  const inter = al.interrupcion ? " con interrupción" : "";
  if (al.alerta === "seguidas")
    return al.seg + " evaluaciones seguidas" + inter + (al.seg >= 4 ? ", máxima gravedad" : "");
  if (al.alerta === "sin_categoria")
    return al.seg + " evaluaciones seguidas en Insuficiente" + inter + ", sin categoría en " + anio;
  if (al.alerta === "recaida")
    return al.peldanos >= 2 ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio : "vuelve a Insuficiente";
  if (al.alerta === "primer_descenso")
    return al.peldanos == null
      ? "Insuficiente en su primera evaluación"
      : "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio;
  if (al.alerta === "descenso_sostenido")
    return al.peldanos >= 2
      ? "baja " + PELDANOS_TXT[al.peldanos] + " en " + anio
      : "segunda baja seguida en " + anio;
  if (al.alerta === "sin_superar_medio_bajo")
    return (al.tot > 0 ? "Medio-Bajo o Insuficiente en sus " : "Medio-Bajo en sus ") + al.ev + " evaluaciones";
  return "";
}
function avanceDetalle(al, vigente, anio) {
  if (al.avance === "salio_insuficiente")
    return "sube a " + (CatData.CAT_LABELS[vigente] || vigente) + " en " + anio;
  if (al.avance === "mejor_categoria")
    return "sube a " + (CatData.CAT_LABELS[vigente] || vigente) + ", la más alta de sus " + al.ev + " evaluaciones";
  if (al.avance === "ascenso_sostenido")
    return al.subida >= 2 ? "sube " + PELDANOS_TXT[al.subida] + " en " + anio : "segunda subida seguida en " + anio;
  if (al.avance === "alto_sostenido") return "Alto en " + anio + " y en la evaluación anterior";
  return "";
}
// Una fila: etiqueta del tipo, detalle, prioridad y orden de la tabla.
function filaAvanceAlerta(f, anio) {
  if (f.al.avance) {
    const t = AVANCE_TIPOS[f.al.avance];
    return {
      prio: "Avance",
      prioClase: "is-avance",
      tipo: t.etiqueta,
      detalle: avanceDetalle(f.al, f.ee.vigente, anio),
      orden: [0, t.orden, 0],
    };
  }
  const p = PRIORIDADES[f.al.prioridad];
  return {
    prio: p.etiqueta,
    prioClase: "is-" + f.al.prioridad,
    tipo: ALERTA_TIPOS[f.al.alerta].etiqueta,
    detalle: alertaDetalle(f.al, anio),
    orden: [1, p.orden, ALERTA_TIPOS[f.al.alerta].orden],
  };
}
const pl = (n, uno, varios) => (n === 1 ? uno : varios);
function listaY(partes) {
  if (partes.length <= 1) return partes;
  const out = [];
  partes.forEach((p, i) => {
    if (i > 0) out.push(i === partes.length - 1 ? " y " : ", ");
    out.push(p);
  });
  return out;
}
// CSV de la tabla (todas las filas del filtro, no solo las visibles): separador
// punto y coma y BOM, para que Excel en español lo abra con tildes.
function descargarCsv(filas, anio, nomTerr) {
  const cab = [
    "rbd", "establecimiento", "comuna", "nivel", "prioridad", "avance_o_alerta", "detalle",
    "seguidas_en_insuficiente", "total_en_insuficiente", "evaluaciones", "trayectoria",
  ];
  const q = (v) => {
    const s = v == null ? "" : String(v);
    return /[";\n]/.test(s) ? '"' + s.replace(/"/g, '""') + '"' : s;
  };
  const lineas = filas.map((f) => {
    const tr = f.ee.serie
      .slice()
      .sort((a, b) => a.anio - b.anio)
      .map((p) => p.anio + ": " + (CatData.CATEGORIAS.includes(p.categoria) ? CatData.nombreCategoria(p) : "sin categoría"))
      .join(" | ");
    return [
      f.ee.rbd, f.ee.nom, f.ee.nom_com || "", CatData.NIVELES[f.nivel], f.vis.prio, f.vis.tipo, f.vis.detalle,
      f.al.seg, f.al.tot, f.al.ev, tr,
    ].map(q).join(";");
  });
  const texto = "\uFEFF" + [cab.join(";")].concat(lineas).join("\r\n");
  const slug = nomTerr
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "_")
    .replace(/^_|_$/g, "");
  const url = URL.createObjectURL(new Blob([texto], { type: "text/csv;charset=utf-8" }));
  const a = document.createElement("a");
  a.href = url;
  a.download = "avances_y_alertas_" + slug + "_" + anio + ".csv";
  document.body.appendChild(a);
  a.click();
  document.body.removeChild(a);
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}
// Dependencias en una frase: «particulares subvencionados y pagados».
const DEPE_FRASE = {
  1: "municipales",
  2: "particulares subvencionados",
  3: "particulares pagados",
  4: "de administración delegada",
  5: "de Servicios Locales",
};
function frasePorDependencia(cods) {
  const l = [];
  cods.forEach((c) => l.push(c === "3" && l[l.length - 1] === DEPE_FRASE[2] ? "pagados" : DEPE_FRASE[c]));
  return listaY(l).join("");
}
// Resumen de la pestaña Avances y alertas: párrafos breves, de una idea cada uno, en
// lenguaje completo para quien solo ve esta pantalla. Se adaptan a las cifras (0, 1 y
// más de 1) y al tipo de territorio. Cada párrafo es una lista de tramos {t, m}; m marca
// un dato clave (una o dos marcas por párrafo). Función pura: la prueba la recorre con
// todos los territorios y niveles.
function resumenAlertas({ entity, niveles, porNivel, anio, filas, fuera = new Set() }) {
  const F = fmtInt;
  const INS = "INSUFICIENTE";
  const esCat = (c) => CatData.CATEGORIAS.includes(c);
  const parrafos = [];
  let seg = [];
  const T = (t) => seg.push({ t: t, m: false });
  const M = (t) => seg.push({ t: String(t), m: true });
  const fin = () => {
    if (seg.length) parrafos.push(seg);
    seg = [];
  };
  const est = (n) => F(n) + pl(n, " establecimiento", " establecimientos");
  const distintos = (listas) => {
    const m = new Map();
    listas.forEach((l) => l.forEach((ee) => m.set(ee.rbd, ee)));
    return Array.from(m.values());
  };
  const minus = (s) => s.charAt(0).toLowerCase() + s.slice(1);
  const motivoDe = (ee) => {
    const p = ee.serie.find((x) => x.anio === anio);
    return p && p.motivo ? minus(CatData.MOTIVOS[p.motivo] || p.motivo) : null;
  };
  const CRIT = " (la más baja de las cuatro categorías de desempeño)";
  const nConAvance = new Set(filas.filter((f) => !!f.al.avance).map((f) => f.ee.rbd)).size;
  const nConAlerta = new Set(filas.filter((f) => !!f.al.alerta).map((f) => f.ee.rbd)).size;

  if (entity.kind === "establecimiento") {
    const partes = niveles
      .filter((n) => porNivel[n].length > 0)
      .map((n) => {
        const ee = porNivel[n][0];
        const nv = CatData.NIVELES[n];
        if (ee.provisorio) return "tiene " + CatData.nombreCategoria({ categoria: ee.vigente, provisorio: true }) + " en " + nv + " (la Agencia lo considera nuevo en ese nivel; no es un resultado)";
        if (esCat(ee.vigente)) return "está en " + CatData.CAT_LABELS[ee.vigente] + " en " + nv;
        const mot = ee.vigente === "s/i" ? motivoDe(ee) : null;
        return "no tiene categoría en " + nv + (mot ? " (" + mot + ")" : "");
      });
    if (partes.length === 0) T("En " + anio + ", este establecimiento no tiene Categoría de Desempeño.");
    else {
      T("En " + anio + ", este establecimiento ");
      listaY(partes).forEach((p, i) => (i === 0 ? M(p) : T(p)));
      T(".");
    }
    fin();
    const conAv = filas.filter((f) => !!f.al.avance).map((f) => CatData.NIVELES[f.nivel]);
    const conAl = filas.filter((f) => !!f.al.alerta).map((f) => CatData.NIVELES[f.nivel]);
    if (conAv.length === 0 && conAl.length === 0) T("No tiene un avance ni una alerta.");
    else {
      const p = [];
      if (conAv.length > 0) p.push("un avance en " + listaY(conAv).join(""));
      if (conAl.length > 0) p.push("una alerta en " + listaY(conAl).join(""));
      T("Tiene ");
      M(listaY(p).join(""));
      T("; el detalle está en la tabla.");
    }
    fin();
    return parrafos;
  }

  // 1. Cifra principal con su denominador y su desglose por nivel.
  const insufPorNivel = {};
  const catPorNivel = {};
  niveles.forEach((n) => {
    catPorNivel[n] = porNivel[n].filter((ee) => esCat(ee.vigente));
    insufPorNivel[n] = catPorNivel[n].filter((ee) => ee.vigente === INS);
  });
  const insuf = distintos(niveles.map((n) => insufPorNivel[n]));
  const nInsuf = insuf.length;
  const nCat = distintos(niveles.map((n) => catPorNivel[n])).length;
  const donde = niveles.length === 1 ? " de " + CatData.NIVELES[niveles[0]] : "";
  // Dependencias que el lector quitó. En un SLEP cambian solo la referencia; en una comuna
  // o una región, también las cifras propias, y cada frase con una cifra propia lo dice.
  const quitadas = CatData.dependenciasDe(niveles, anio).filter((d) => fuera.has(d));
  const sinContar = quitadas.length > 0 ? "sin contar los " + frasePorDependencia(quitadas) + ", " : "";
  const sinPropio = entity.kind === "slep" ? "" : sinContar;
  T("En " + anio + ", " + sinPropio);
  if (nCat === 0) T("ningún establecimiento" + donde + " tiene Categoría de Desempeño.");
  else if (nCat === 1) {
    M("el único establecimiento categorizado" + donde + (nInsuf === 1 ? " está" : " no está") + " en Insuficiente");
    T(CRIT + ".");
  } else if (nInsuf === 0) {
    M("ninguno de los " + F(nCat) + " establecimientos categorizados" + donde + " está en Insuficiente");
    T(CRIT + ".");
  } else {
    M((nInsuf === nCat ? "los " + F(nCat) + " establecimientos categorizados" : F(nInsuf) + " de los " + F(nCat) + " establecimientos categorizados") +
      donde + pl(nInsuf, " está", " están") + " en Insuficiente");
    T(CRIT);
    if (niveles.length === 2) {
      const nb = insufPorNivel.basica.length;
      const nm = insufPorNivel.media.length;
      const dos = insufPorNivel.basica.filter((ee) => insufPorNivel.media.some((x) => x.rbd === ee.rbd)).length;
      if (nb > 0 && nm > 0)
        T(": " + F(nb) + " en Educación Básica y " + F(nm) + " en Educación Media" +
          (dos > 0 ? "; " + F(dos) + pl(dos, " está en los dos niveles", " están en los dos niveles") : ""));
      else T(pl(nInsuf, ", en ", ", todos en ") + CatData.NIVELES[nb > 0 ? "basica" : "media"]);
    }
    T(".");
  }
  fin();

  // 2. Comparación con la región y el país. Por defecto, con todos los establecimientos;
  // «fuera» son las dependencias que el lector quitó. Con menos de 10 categorizados el
  // territorio va en conteo y no en porcentaje.
  const quien = { slep: "este Servicio Local", comuna: "esta comuna", region: "esta región" }[entity.kind];
  if (quien) {
    const region = CatData.regionDe(entity);
    let hayPct = false; // la frase anterior dio un porcentaje propio: la siguiente puede ser breve
    const pct = (i, n) => fmtPct1(i / n).replace(",0%", "%");
    niveles.forEach((n) => {
      const nc = catPorNivel[n].length;
      const ni = insufPorNivel[n].length;
      if (nc === 0) return;
      if (seg.length > 0) T(" ");
      let propio = "ningún establecimiento categorizado de " + quien + " está en Insuficiente";
      if (ni > 0 && nc < 10)
        propio = ni === nc && nc === 1
          ? "el único establecimiento categorizado de " + quien + " está en Insuficiente"
          : F(ni) + " de los " + F(nc) + " establecimientos categorizados de " + quien + pl(ni, " está", " están") + " en Insuficiente";
      else if (ni > 0)
        propio = hayPct
          ? null
          : "el " + pct(ni, nc) + " de los establecimientos categorizados de " + quien + " está en Insuficiente";
      const coma = sinPropio || propio !== null ? ", " : " ";
      T("En " + CatData.NIVELES[n] + coma + sinPropio + (propio === null ? "es el " + pct(ni, nc) : propio));
      hayPct = ni > 0 && nc >= 10;
      const refs = [];
      if (region) refs.push(["en la región", CatData.getReferencia(region, n, anio, fuera)]);
      refs.push(["en el país", CatData.getReferencia("pais", n, anio, fuera)]);
      const con = refs.filter((x) => x[1].total > 0);
      if (con.length > 0) {
        T("; " + (sinPropio ? "" : sinContar));
        M(con.map(([donde, c], i) =>
          c.insuf === 0
            ? donde + " no hay ninguno"
            : donde + (i > 0 && con[i - 1][1].insuf > 0 ? ", el " : " es el ") + pct(c.insuf, c.total),
        ).join(" y "));
      }
      T(".");
    });
    fin();
  }

  // 3. Cambio frente a la evaluación anterior de cada nivel (filas establecimiento y nivel).
  const cambios = [];
  const sinPrevia = new Map();
  niveles.forEach((n) => {
    const previos = CatData.aniosDe(entity, n).filter((y) => y < anio);
    if (previos.length === 0) return;
    const prev = previos[previos.length - 1];
    const c = { nivel: n, prev: prev, antes: 0, siguen: 0, subieron: 0, prov: 0, sinCat: 0, sinFila: 0, entraron: 0 };
    porNivel[n].forEach((ee) => {
      const p = ee.serie.find((s) => s.anio === prev);
      const antes = p && !p.provisorio ? p.categoria : null; // provisorio: sin un resultado que comparar
      const ahora = ee.vigente;
      if (antes === INS) {
        c.antes++;
        if (ahora === INS) c.siguen++;
        else if (ee.provisorio) c.prov++;
        else if (esCat(ahora)) c.subieron++;
        else if (ahora === "s/i") c.sinCat++;
        else c.sinFila++;
      } else if (ahora === INS) {
        if (esCat(antes)) c.entraron++;
        else sinPrevia.set(ee.rbd, prev);
      }
    });
    cambios.push(c);
  });
  if (nCat > 0) {
    const con = cambios.filter((c) => c.antes > 0 || c.entraron > 0);
    const maxSig = Math.max(0, ...con.map((c) => c.siguen));
    const maxEnt = Math.max(0, ...con.map((c) => c.entraron));
    let marcas = 0;
    const marca = (x, ok) => {
      if (ok && marcas < 2) {
        marcas++;
        M(x);
      } else T(x);
    };
    con.forEach((c, i) => {
      if (i > 0) T(" ");
      const nv = niveles.length === 2 || con.length > 1 ? "En " + CatData.NIVELES[c.nivel] + ", " : "";
      if (c.antes === 0) {
        T(nv + (nv ? "ningún establecimiento" : "Ningún establecimiento") + " estaba en Insuficiente en " + c.prev + "; en " + anio + ", ");
        marca(est(c.entraron) + pl(c.entraron, " sí lo está", " sí lo están"), c.entraron === maxEnt && maxEnt > 1);
        T(".");
        return;
      }
      T(nv + est(c.antes) + pl(c.antes, " estaba", " estaban") + " en Insuficiente en " + c.prev + "; en " + anio + ", ");
      const p = [];
      const uno = c.antes === 1;
      if (c.siguen > 0)
        p.push([uno ? "sigue en esa categoría" : c.siguen === c.antes ? "los " + F(c.antes) + " siguen en esa categoría" : F(c.siguen) + pl(c.siguen, " sigue", " siguen") + " en esa categoría", c.siguen === maxSig && maxSig > 1]);
      if (c.subieron > 0)
        p.push([uno ? "subió a una categoría superior" : c.subieron === c.antes ? "los " + F(c.antes) + " subieron a una categoría superior" : F(c.subieron) + pl(c.subieron, " subió", " subieron") + " a una categoría superior", false]);
      if (c.prov > 0)
        p.push([uno ? "tiene Medio-Bajo provisorio" : F(c.prov) + pl(c.prov, " tiene", " tienen") + " Medio-Bajo provisorio", false]);
      if (c.sinCat > 0)
        p.push([uno ? "no tiene categoría" : F(c.sinCat) + pl(c.sinCat, " no tiene", " no tienen") + " categoría", false]);
      if (c.sinFila > 0)
        p.push([uno ? "ya no tiene registro" : F(c.sinFila) + pl(c.sinFila, " ya no tiene", " ya no tienen") + " registro", false]);
      p.forEach(([x, ok], k) => {
        if (k > 0) T(k === p.length - 1 ? " y " : ", ");
        marca(x, ok);
      });
      if (c.entraron > 0) {
        T(", pero ");
        marca(
          (c.entraron === 1 ? "otro establecimiento" : est(c.entraron)) +
            pl(c.entraron, " que no lo estaba ahora sí lo está", " que no lo estaban ahora sí lo están"),
          c.entraron === maxEnt && maxEnt > 1,
        );
      }
      T(".");
    });
    if (con.length > 0) {
      const prevs = Array.from(new Set(con.map((c) => c.prev)));
      T(" En cada categorización se evalúa a estudiantes distintos" +
        (prevs.length === 1 && anio - prevs[0] > 1 ? ", y entre " + prevs[0] + " y " + anio + " no hubo categorización." : "."));
    }
    fin();
  }

  // 4. Casos sin comparación posible: hoy en Insuficiente, sin categoría en la evaluación anterior.
  if (sinPrevia.size > 0) {
    const n = sinPrevia.size;
    const prevs = Array.from(new Set(sinPrevia.values()));
    T("De los que en " + anio + " están en Insuficiente, ");
    M(est(n) + pl(n, " no tenía", " no tenían") + " un resultado en la evaluación anterior");
    T(" (" + listaY(prevs.map(String)).join("") + "), así que no se puede saber si " + pl(n, "cambió.", "cambiaron."));
    fin();
  }

  // 5. Dónde están (si el territorio tiene más de una comuna) y quiénes quedan fuera del cálculo.
  if (nInsuf > 0 && entity.kind !== "comuna") {
    const porCom = new Map();
    insuf.forEach((ee) => {
      const c = ee.nom_com || "una comuna sin nombre";
      porCom.set(c, (porCom.get(c) || 0) + 1);
    });
    const coms = Array.from(porCom.entries()).sort((x, y) => y[1] - x[1] || x[0].localeCompare(y[0], "es"));
    if (coms.length === 1) {
      if (nInsuf === 1) {
        M("Ese establecimiento está en " + coms[0][0]);
        T(".");
      } else {
        M("Los " + F(nInsuf) + " están en " + coms[0][0]);
        T(".");
      }
    } else {
      const MAX = 5;
      const vis = coms.slice(0, MAX);
      const resto = coms.slice(MAX);
      const nResto = resto.reduce((s, c) => s + c[1], 0);
      T("De esos " + F(nInsuf) + ", ");
      vis.forEach(([c, n], i) => {
        if (i > 0) T(i === vis.length - 1 && resto.length === 0 ? " y " : ", ");
        if (i === 0) M(F(n) + pl(n, " está", " están") + " en " + c);
        else T(F(n) + " en " + c);
      });
      if (resto.length > 0) T(" y " + F(nResto) + " en " + pl(resto.length, "otra comuna", "otras " + F(resto.length) + " comunas"));
      T(".");
    }
  }
  const conCat = new Set(distintos(niveles.map((n) => catPorNivel[n])).map((ee) => ee.rbd));
  const sinCat = distintos(niveles.map((n) => porNivel[n].filter((ee) => ee.vigente === "s/i"))).filter((ee) => !conCat.has(ee.rbd));
  if (sinCat.length > 0) {
    const mot = new Set();
    niveles.forEach((n) =>
      porNivel[n].forEach((ee) => {
        if (ee.vigente !== "s/i" || conCat.has(ee.rbd)) return;
        const m = motivoDe(ee);
        if (m) mot.add(m);
      }),
    );
    const mots = Array.from(mot).sort();
    T(seg.length ? " Además, " : "Además, ");
    M(est(sinCat.length) + pl(sinCat.length, " no tiene", " no tienen") + " categoría en " + anio + (niveles.length === 2 ? " en ningún nivel" : ""));
    T((mots.length > 0 ? " (por " + mots.join(" o por ") + ")" : "") +
      pl(sinCat.length, " y queda fuera del total.", " y quedan fuera del total."));
  }
  fin();

  // 6. Avances y alertas, con la invitación a filtrar.
  if (nConAvance === 0 && nConAlerta === 0) T("Ningún establecimiento tiene un avance ni una alerta.");
  else {
    if (nConAvance === 0) T("Ningún establecimiento tiene un avance y ");
    else {
      M(F(nConAvance) + pl(nConAvance, " establecimiento tiene un avance", " establecimientos tienen un avance"));
      T(" y ");
    }
    if (nConAlerta === 0) T("ninguno tiene una alerta");
    else {
      M(F(nConAlerta) + pl(nConAlerta, " tiene una alerta", " tienen una alerta"));
    }
    T(". Elige una tarjeta para filtrar la tabla.");
  }
  fin();
  return parrafos;
}
// Filas visibles por tramo de la tabla: una región o el país pueden sumar
// cientos (pendiente #24, decisión del titular de la sesión 35).
const ALERTAS_PASO = 50;
// Leyenda de la columna Trayectoria de la tabla de Avances y alertas.
function AlertasLeyenda() {
  return (
    <div className="alertas-leyenda">
      <span className="alertas-leyenda-tit">Trayectoria</span>
      <div className="alertas-leyenda-items">
        {CatData.CATEGORIAS.map((c) => (
          <span key={c} className="alertas-leyenda-item">
            <span className="traj-legend-sw" style={{ background: CatData.CAT_COLORS[c], height: alturaTrayectoria(c) }} />
            {CatData.CAT_LABELS[c]}
          </span>
        ))}
        <span className="alertas-leyenda-item">
          <span className="traj-legend-sw is-si" style={{ height: alturaTrayectoria(null) }} />
          Sin categoría
        </span>
      </div>
      <span className="alertas-leyenda-nota">
        {"En negrita, el año vigente. Elige una marca para ver su detalle."}
      </span>
    </div>
  );
}
function AlertasSheet({ entity, nivel, porNivel: porNivelTodo, anio, onVerEstablecimiento }) {
  const [filtro, setFiltro] = React.useState(null);
  // Dependencias que el lector quitó. Parte vacío: se compara con todos (decisión del
  // titular, 2026-12-30). En un SLEP solo cambia la comparación; en una comuna o una
  // región también la lista y las cifras propias, para comparar lo mismo con lo mismo.
  const [depesFuera, setDepesFuera] = React.useState(new Set());
  React.useEffect(() => {
    setDepesFuera(new Set());
  }, [entity]);
  const [visibles, setVisibles] = React.useState(ALERTAS_PASO);
  React.useEffect(() => {
    setFiltro(null);
  }, [entity, nivel]);
  React.useEffect(() => {
    setVisibles(ALERTAS_PASO);
  }, [entity, nivel, filtro, depesFuera]);
  // Bloque fijo al hacer scroll (estado, descarga, leyenda y encabezados de la tabla):
  // va bajo la barra de controles, con las alturas medidas y no fijas.
  const raizRef = React.useRef(null);
  const fijoRef = React.useRef(null);
  React.useLayoutEffect(() => {
    const raiz = raizRef.current;
    if (!raiz) return undefined;
    const barra = document.querySelector(".controls-bar");
    const medir = () => {
      const top = barra ? barra.getBoundingClientRect().height : 0;
      const h = fijoRef.current ? fijoRef.current.getBoundingClientRect().height : 0;
      raiz.style.setProperty("--alertas-top", top + "px");
      raiz.style.setProperty("--alertas-fijo-h", h + "px");
    };
    medir();
    const ro = typeof ResizeObserver !== "undefined" ? new ResizeObserver(medir) : null;
    if (ro) {
      if (barra) ro.observe(barra);
      if (fijoRef.current) ro.observe(fijoRef.current);
    }
    window.addEventListener("resize", medir);
    return () => {
      if (ro) ro.disconnect();
      window.removeEventListener("resize", medir);
    };
  });
  const nomTerr = (entity.kind === "slep" ? "SLEP " : "") + entity.nom;
  const titulo = "Avances y alertas en " + nomTerr;
  const sujeto = entity.kind === "establecimiento" ? "este establecimiento" : "este territorio";
  const desde = CatData.ANIO_ALERTAS_DESDE;
  if (desde == null || anio < desde) {
    const parciales = CatData.COBERTURA.filter((c) => c.anio >= (desde || 0));
    return (
      <div className="alertas">
        <h2 className="terr-narrativa-name">{titulo}</h2>
        <p className="alertas-aviso" role="note">
          {"Los avances y las alertas se calculan sobre la Categoría de Desempeño " +
            desde +
            ". En " +
            sujeto +
            " el año vigente es " +
            anio +
            ", así que todavía no hay avances ni alertas." +
            (parciales.length > 0
              ? " Por ahora la categoría " +
                desde +
                " está incorporada solo para " +
                fmtSleps(parciales[0].nombres) +
                " y sus establecimientos."
              : "") +
            " Los avances y las alertas de " +
            sujeto +
            " aparecerán cuando se incorpore su base."}
        </p>
      </div>
    );
  }
  const niveles = nivel === "todos" ? ["basica", "media"] : [nivel];
  const conFiltro = entity.kind !== "establecimiento";
  const filtraLista = conFiltro && entity.kind !== "slep" && depesFuera.size > 0;
  const porNivel = {};
  Object.keys(porNivelTodo).forEach((n) => {
    porNivel[n] = filtraLista ? porNivelTodo[n].filter((ee) => !depesFuera.has(String(ee.cod_depe2))) : porNivelTodo[n];
  });
  const depes = conFiltro ? CatData.dependenciasDe(niveles, anio) : [];
  const depesQuitadas = depes.filter((d) => depesFuera.has(d));
  const alternarDepe = (cod) =>
    setDepesFuera((prev) => {
      const next = new Set(prev);
      if (next.has(cod)) next.delete(cod);
      else next.add(cod);
      return next;
    });
  const queCompara =
    (entity.kind === "slep" ? "La comparación" : "La lista y la comparación") +
    (CatData.regionDe(entity) ? " con la región y el país " : " con el país ");
  const estadoDepes =
    queCompara +
    (depesQuitadas.length > 0
      ? (entity.kind === "slep" ? "deja" : "dejan") + " fuera los establecimientos " + frasePorDependencia(depesQuitadas) + "."
      : (entity.kind === "slep" ? "incluye" : "incluyen") + " todos los establecimientos.") +
    (entity.kind === "slep" && depesQuitadas.length > 0 ? " Los del Servicio Local siempre se muestran en la lista." : "");
  // Filas: un establecimiento en un nivel, con su avance o su alerta.
  const filas0 = [];
  niveles.forEach((niv) => {
    porNivel[niv].forEach((ee) => {
      const al = CatData.getAlerta(ee.rbd, niv, anio);
      if (al && (al.alerta || al.avance)) filas0.push({ ee, al, nivel: niv });
    });
  });
  filas0.forEach((f) => {
    f.vis = filaAvanceAlerta(f, anio);
  });
  filas0.sort(
    (a, b) =>
      a.vis.orden[0] - b.vis.orden[0] ||
      a.vis.orden[1] - b.vis.orden[1] ||
      a.vis.orden[2] - b.vis.orden[2] ||
      b.al.seg - a.al.seg ||
      b.al.tot - a.al.tot ||
      a.ee.nom.localeCompare(b.ee.nom, "es") ||
      a.nivel.localeCompare(b.nivel),
  );

  const nivelTxt = niveles.length === 1 ? " en " + CatData.NIVELES[niveles[0]] : "";
  const resumen = resumenAlertas({ entity, niveles, porNivel, anio, filas: filas0, fuera: depesFuera });
  const tAv = tarjetasAvance(anio);
  const tAl = tarjetasAlerta(anio);
  const activo = tAv.concat(tAl).find((x) => x.id === filtro) || null;
  const filas = activo ? filas0.filter(activo.ok) : filas0;
  const filasVis = filas.slice(0, visibles);
  const quedan = filas.length - filasVis.length;
  const nEE = (l) => new Set(l.map((f) => f.ee.rbd)).size;
  const unidad = (l) =>
    nEE(l) === l.length
      ? pl(l.length, "establecimiento", "establecimientos")
      : pl(l.length, "fila", "filas") + " (" + fmtInt(nEE(l)) + pl(nEE(l), " establecimiento)", " establecimientos)");
  const tarjeta = (x, esAvance) => {
    const n = filas0.filter(x.ok).length;
    const on = x.id === filtro;
    const tit = esAvance ? pl(n, AVANCE_TIPOS[x.id].etiqueta, AVANCE_TIPOS[x.id].plural) : PRIORIDADES[x.id].titulo;
    return (
      <button
        key={x.id}
        className={"alertas-card" + (esAvance ? " is-avance" : "") + (x.grave ? " is-grave" : "") + (on ? " is-active" : "")}
        aria-pressed={on}
        onClick={() => setFiltro(on ? null : x.id)}
      >
        <span className="alertas-card-n">{fmtInt(n)}</span>
        <span className="alertas-card-tit">{tit}</span>
        <span className="alertas-card-desc">{x.desc}</span>
      </button>
    );
  };
  const rango = niveles.length === 1 ? " " + fmtRangoAnios(CatData.aniosDe(entity, niveles[0])) : "";
  // Años de la columna Trayectoria: los de todas las filas de la pestaña (sin el filtro
  // de las tarjetas), para que cada año ocupe la misma columna en todas las filas.
  const aniosTabla = [...new Set(filas0.flatMap((f) => f.ee.serie.map((p) => p.anio)))].sort((a, b) => a - b);
  return (
    <div className="alertas" ref={raizRef}>
      <div className="alertas-intro">
      <div className="alertas-cabecera">
        <h2 className="terr-narrativa-name">{titulo}</h2>
        <p className="alertas-apoyo">
          {"Esta lista sirve para orientar el apoyo y reconocer lo que mejoró. La categoría es un punto de partida para la comunidad, no por sí sola una sanción."}
        </p>
      </div>
      {conFiltro && (
        <div className="alertas-filtro">
          <ChipFilter
            titulo="Filtra por dependencia:"
            items={depes.map((d) => ({ cod: d, nom: CatData.DEPE_LABELS[d] }))}
            activas={new Set(depes.filter((d) => !depesFuera.has(d)))}
            onToggle={alternarDepe}
            minimo={1}
            accion={
              depesQuitadas.length > 0 ? (
                <button className="cmp-clear-btn" onClick={() => setDepesFuera(new Set())}>
                  Incluir todas
                </button>
              ) : null
            }
          />
          <p className="alertas-filtro-estado" role="status">
            {estadoDepes}
          </p>
        </div>
      )}
      <PanelResumen parrafos={resumen} />
      </div>
      <div className="alertas-grupo">
        <h3 className="alertas-grupo-tit is-avance">Avances</h3>
        <div className="alertas-cards is-cuatro" role="group" aria-label="Filtrar la tabla por avance">
          {tAv.map((x) => tarjeta(x, true))}
        </div>
        <p className="alertas-cautela">
          {"Un avance que se apoya en una sola evaluación puede ser una variación puntual: conviene confirmarlo en la próxima categorización."}
        </p>
      </div>
      <div className="alertas-grupo">
        <h3 className="alertas-grupo-tit">Alertas</h3>
        <div className="alertas-cards" role="group" aria-label="Filtrar la tabla por alerta">
          {tAl.map((x) => tarjeta(x, false))}
        </div>
        <p className="alertas-cautela">
          {"Una baja que se apoya en una sola evaluación también puede ser una variación puntual: la prioridad indica dónde mirar primero."}
        </p>
      </div>
      <section className="alertas-lista" aria-label="Lista de establecimientos">
      <div className="alertas-fijo" ref={fijoRef}>
      <div className="alertas-barra">
        <div className="alertas-lista-cab">
        <h3 className="alertas-grupo-tit">Establecimientos</h3>
        <span className="alertas-estado" role="status">
          {filas0.length === 0
            ? ""
            : quedan > 0 || activo
              ? "Mostrando " + fmtInt(filasVis.length) + " de " + fmtInt(filas.length) + " " + unidad(filas) +
                (activo ? " de esta tarjeta" : " con avance o alerta, avances primero")
              : filas0.length === 1
                ? "Mostrando el único establecimiento con avance o alerta"
                : "Mostrando " +
                  (nEE(filas0) === filas0.length ? "los " : "las ") +
                  fmtInt(filas0.length) +
                  " " +
                  unidad(filas0) +
                  " con avance o alerta, avances primero"}
        </span>
        </div>
        <div className="alertas-acciones">
          {activo && (
            <button className="cmp-clear-btn" onClick={() => setFiltro(null)}>
              Quitar filtro
            </button>
          )}
          {filas.length > 0 && (
            <button className="cmp-clear-btn" onClick={() => descargarCsv(filas, anio, nomTerr)}>
              Descargar lista (CSV)
            </button>
          )}
        </div>
      </div>
      {filas.length > 0 && <AlertasLeyenda />}
      </div>
      {filas.length === 0 ? (
        <p className="alertas-vacia">
          {entity.kind === "establecimiento"
            ? "Este establecimiento no tiene " + (activo ? "esta tarjeta" : "un avance ni una alerta en " + anio) + nivelTxt + "."
            : activo
              ? "Ningún establecimiento de este territorio" + nivelTxt + " está en esta tarjeta."
              : "Ningún establecimiento de este territorio" + nivelTxt + " tiene un avance o una alerta en " + anio + "."}
        </p>
      ) : (
        <div className="alertas-tabla-wrap">
          <table className="alertas-tabla">
            <caption className="alertas-sr">
              {"Establecimientos con avance o alerta en " + nomTerr + (nivelTxt || ", todos los niveles") + ", año vigente " + anio}
            </caption>
            <thead>
              <tr>
                <th scope="col" rowSpan={2} className="is-ee">Establecimiento</th>
                <th scope="col" rowSpan={2} className="is-com">Comuna</th>
                <th scope="col" rowSpan={2} className="is-niv">Nivel</th>
                <th scope="col" rowSpan={2} className="is-prio">Prioridad</th>
                <th scope="col" rowSpan={2} className="is-tipo">Avance o alerta</th>
                <th scope="col" rowSpan={2} className="is-traj">{"Trayectoria" + rango}</th>
                <th scope="colgroup" colSpan={2} className="is-grupo is-num">
                  Evaluaciones en Insuficiente
                </th>
              </tr>
              <tr>
                <th scope="col" className="is-num">Seguidas</th>
                <th scope="col" className="is-num">Total</th>
              </tr>
            </thead>
            <tbody>
              {filasVis.map((f) => (
                <tr key={f.ee.rbd + "|" + f.nivel}>
                  <th scope="row" className="is-ee">
                    {onVerEstablecimiento ? (
                      <button className="alertas-nom alertas-enlace" onClick={() => onVerEstablecimiento(f.ee, f.nivel)}>
                        {f.ee.nom}
                      </button>
                    ) : (
                      <span className="alertas-nom">{f.ee.nom}</span>
                    )}
                    <span className="alertas-sub">{"RBD " + f.ee.rbd}</span>
                  </th>
                  <td className="is-com">{f.ee.nom_com || "—"}</td>
                  <td className="is-niv">{NIVEL_CORTO[f.nivel]}</td>
                  <td className="is-prio">
                    <span className={"alertas-tag " + f.vis.prioClase}>{f.vis.prio}</span>
                  </td>
                  <td className="is-tipo">
                    <span className="alertas-nom">{f.vis.tipo}</span>
                    <span className="alertas-sub">{f.vis.detalle}</span>
                  </td>
                  <td className="is-traj">
                    <Trayectoria serie={f.ee.serie} anioVigente={f.ee.anio_vigente} anios={aniosTabla} nivel={f.nivel} />
                  </td>
                  <td className="is-num">{f.al.seg}</td>
                  <td className="is-num">{f.al.tot}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
      {quedan > 0 && (
        <div className="alertas-mas">
          <button className="cmp-clear-btn" onClick={() => setVisibles(visibles + ALERTAS_PASO)}>
            {"Mostrar " + fmtInt(Math.min(ALERTAS_PASO, quedan)) + " más"}
          </button>
        </div>
      )}
      </section>
      <details className="alertas-uso">
        <summary>
          <span className="alertas-uso-cab">
            <span className="alertas-uso-tit">Cómo usar esta lista</span>
            <span className="alertas-uso-res">
              {"Cuatro pasos para pasar de la lista a una decisión y cautelas para leer la Categoría de Desempeño."}
            </span>
          </span>
          <span className="alertas-uso-mas">
            {"Ver más "}
            <span className="chev" aria-hidden="true">
              ▾
            </span>
          </span>
        </summary>
        <div className="alertas-uso-cuerpo">
        <p>
          {"Sigue los cuatro pasos del Modelo de uso de datos para el mejoramiento escolar de la Agencia de Calidad de la Educación (2021):"}
        </p>
        <ol>
          <li>
            {"Definir el problema: elegir un establecimiento o un grupo de la lista y formular la pregunta del equipo, por ejemplo, qué explica una racha en Insuficiente."}
          </li>
          <li>
            {"Seleccionar datos válidos y relevantes: sumar los resultados Simce por Estándares de Aprendizaje, los Indicadores de Desarrollo Personal y Social (IDPS), la asistencia y el informe de la visita de la Agencia."}
          </li>
          <li>{"Analizar e interpretar las causas en equipo, junto con el establecimiento."}</li>
          <li>
            {"Decidir y planificar acciones con seguimiento. La lista es un insumo del diagnóstico del Plan de Mejoramiento Educativo (PME) y de la planificación del Servicio, no un veredicto."}
          </li>
        </ol>
        <p>
          {"Cautelas de lectura: la categoría ya considera el contexto de los estudiantes, así que no es un ranking ni se vuelve a comparar por grupo socioeconómico. La ley prevé medidas especiales para los establecimientos que se mantienen varios años en Insuficiente (Ley 20.529, artículos 28 a 31). Para esas medidas la cuenta parte de nuevo en 2026 (Resolución Exenta 2089 de la Agencia de Calidad de la Educación, de diciembre de 2026). El historial anterior se sigue usando para priorizar el apoyo, y por eso aquí 2019 y " +
            anio +
            " se cuentan seguidas, aunque entre ellas no hubo categorización."}
        </p>
        </div>
      </details>
      <div className="alertas-notas">
        <p>
          {"RBD: rol base de datos, el código con que el Ministerio de Educación identifica a cada establecimiento. Trayectoria: la altura y el color de cada marca indican la categoría de ese año; al elegirla se ve su detalle. Un hueco vacío es un año sin registro del establecimiento."}
        </p>
        <p>
          {"Seguidas: evaluaciones consecutivas en Insuficiente que terminan en la última evaluación con categoría (" +
            anio +
            ", salvo en la alerta «sin categoría tras Insuficiente sostenido»). Un año sin categoría dentro de la racha (por baja matrícula, por falta de información, sin registro o con «Medio-Bajo provisorio») la marca «con interrupción» y conserva su gravedad. Total: evaluaciones en Insuficiente de la serie. Entre 2020 y 2025 no hubo categorización, así que 2019 y " +
            anio +
            " son evaluaciones seguidas."}
        </p>
        <p>
          {"Evaluación anterior: la última categoría antes de " +
            anio +
            "; los años sin categoría o con «Medio-Bajo provisorio» se saltan. En «Todos», básica y media se suman solo en conteos de establecimientos; los porcentajes de la comparación con la región y el país van por separado para cada nivel. Cada fila de la tabla es un establecimiento en un nivel (así cuentan también las tarjetas y el cambio), y el total en Insuficiente cuenta establecimientos distintos y va siempre con su desglose por nivel."}
        </p>
      </div>
    </div>
  );
}

// ============================================================
// Notas metodológicas (panel colapsable al pie)
// ============================================================
function NotasMetodologicas() {
  const [abierto, setAbierto] = React.useState(false);
  // Texto de la vigencia por territorio (D-S33-9) y de la cobertura parcial.
  const parciales = CatData.COBERTURA;
  const textoVigencia =
    parciales.length === 0
      ? String(CatData.ANIO_VIGENTE)
      : parciales.map((c) => c.anio + " en " + fmtSleps(c.nombres) + " y sus establecimientos").join("; ") +
        "; " +
        CatData.ANIO_VIGENTE +
        " en el resto del país";
  return (
    <footer className="app-footer">
      <button
        className={"notes-toggle" + (abierto ? " is-open" : "")}
        onClick={() => setAbierto((v) => !v)}
        aria-expanded={abierto}
      >
        <svg
          className="icon"
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          strokeWidth="2"
          strokeLinecap="round"
          strokeLinejoin="round"
        >
          <circle cx="12" cy="12" r="10" />
          <line x1="12" y1="16" x2="12" y2="12" />
          <line x1="12" y1="8" x2="12.01" y2="8" />
        </svg>
        Notas metodológicas
        <span className="chev">
          <svg
            className="icon"
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            strokeWidth="2"
            strokeLinecap="round"
            strokeLinejoin="round"
          >
            <polyline points="6 9 12 15 18 9" />
          </svg>
        </span>
      </button>
      {abierto && (
        <div className="notes-body">
          <div className="notes-grid">
            <div className="note">
              <h4>Categoría de Desempeño</h4>
              <p>
                La Categoría de Desempeño es un{" "}
                <b>componente del Sistema de Aseguramiento de la Calidad de la Educación</b> de
                nuestro país, que clasifica a cada establecimiento educacional integrando sus
                resultados de aprendizaje (Simce y otros indicadores){" "}
                <b>junto con el contexto socioeconómico de sus estudiantes</b>. A diferencia del
                Simce por estudiante, es una <b>etiqueta por establecimiento</b>, no un puntaje
                individual, y por eso no se segmenta por GSE. La distribución se calcula sobre los
                establecimientos efectivamente categorizados; los sin categoría vigente se reportan
                aparte.
              </p>
              <p>
                Comprende cuatro categorías, de menor a mayor desempeño, definidas siempre respecto
                de <b>lo esperado para el contexto social</b> de los estudiantes del
                establecimiento:
              </p>
              <p>
                <b>Insuficiente:</b> resultados <b>muy por debajo</b> de lo esperado.
              </p>
              <p>
                <b>Medio-Bajo:</b> resultados <b>por debajo</b> de lo esperado.
              </p>
              <p>
                <b>Medio:</b> resultados <b>similares</b> a lo esperado.
              </p>
              <p>
                <b>Alto:</b> resultados que <b>sobresalen</b> respecto de lo esperado.
              </p>
              <p>
                La clasificación combina varios indicadores: <b>67%</b> proviene de los Estándares
                de Aprendizaje (la distribución de estudiantes en niveles Adecuado, Elemental e
                Insuficiente del Simce) y el <b>33%</b> restante se reparte entre puntaje Simce, su
                tendencia y los Indicadores de Desarrollo Personal y Social. El índice se ajusta
                luego por el contexto de los estudiantes y se calcula{" "}
                <b>por separado para básica y media</b>.
              </p>
            </div>
            <div className="note">
              <h4>Servicios Locales de Educación Pública (SLEP)</h4>
              <p>
                Los SLEP son los organismos públicos que, en el marco de la Ley 21.040 (Sistema de
                Educación Pública), asumen progresivamente la administración de los establecimientos
                que antes dependían de los municipios. Cada SLEP recibe sus establecimientos en un{" "}
                <b>año de traspaso</b> específico. Las comunas que postergaron su traspaso siguen
                siendo municipales y no se cuentan en ningún SLEP.
              </p>
              <p>
                En esta herramienta, los establecimientos se agrupan según su dependencia{" "}
                <b>actual</b>. Un SLEP agrupa a sus establecimientos en toda la serie histórica,
                incluidos los años anteriores a su traspaso, cuando la gestión era municipal. Por lo
                tanto,{" "}
                <b>
                  las cifras previas al año de traspaso no son atribuibles a la gestión del SLEP
                </b>
                , sino a la administración municipal de ese periodo.
              </p>
            </div>
            <div className="note">
              <h4>Conteo de establecimientos, sin ponderación</h4>
              <p>
                La distribución de un territorio (comuna, SLEP, región o nivel nacional) es el{" "}
                <b>conteo de establecimientos educacionales</b> en cada categoría, con su porcentaje
                sobre el total categorizado del territorio.
              </p>
              <p>
                A diferencia del Simce por estudiante,{" "}
                <b>no se promedia ni se pondera por matrícula</b>: cada establecimiento aporta una
                unidad a su categoría, independientemente de su tamaño. El porcentaje de una
                categoría es su número de establecimientos dividido por el total de establecimientos
                categorizados del territorio.
              </p>
              <p>
                Es una <b>elección deliberada</b> de esta herramienta: la pregunta que responde es
                cómo se distribuyen los <i>establecimientos</i> de un territorio entre categorías,
                no cuántos estudiantes hay en cada una. Una agregación ponderada por matrícula
                respondería una pregunta distinta y daría otra lectura.
              </p>
            </div>
            <div className="note">
              <h4>Sin segmentación por GSE</h4>
              <p>
                Esta herramienta <b>no segmenta por grupo socioeconómico (GSE)</b>. La Categoría de
                Desempeño ya considera el contexto de los estudiantes en su propia construcción, de
                modo que segmentar por GSE repetiría ese ajuste. El ajuste es parcial: reduce la
                diferencia entre contextos, no la elimina.
              </p>
            </div>
            <div className="note">
              <h4>Categoría vigente</h4>
              <p>
                La categoría que se muestra para cada establecimiento es la del
                <b> año vigente del territorio consultado</b> ({textoVigencia}). La trayectoria
                histórica a la derecha de cada fila muestra la categoría año a año.
              </p>
              <p>
                Los establecimientos <b>sin categoría en el año vigente</b> (por ejemplo, los que no
                rindieron las evaluaciones requeridas ese año) se reportan aparte y{" "}
                <b>no entran en el denominador</b> de la distribución. Por eso cada territorio
                informa, junto a su total categorizado, el número de establecimientos sin categoría
                vigente.
              </p>
            </div>
            <div className="note">
              <h4>Medio-Bajo provisorio</h4>
              <p>
                La ley considera <b>Medio-Bajo provisorio</b> a un establecimiento nuevo mientras no
                tenga las mediciones necesarias. La Agencia usa la misma etiqueta para uno que ya
                existía y abrió hace poco educación básica o media. No es un resultado de desempeño. Se cuenta dentro de
                Medio-Bajo y la herramienta lo señala en cada establecimiento. Los avances y las alertas no usan esa etiqueta como evaluación.
              </p>
            </div>
            <div className="note">
              <h4>Avances y alertas</h4>
              <p>
                La pestaña <b>Avances y alertas</b> muestra primero a los establecimientos que
                mejoraron y luego a los que necesitan más atención, según su trayectoria. Los{" "}
                <b>avances</b> son cuatro: salió de Insuficiente; alcanzó su mejor categoría (más
                alta que en todas sus evaluaciones anteriores, si tiene 3 o más); ascenso sostenido
                (dos subidas seguidas, o una de dos peldaños); y Alto sostenido (Alto en el año
                vigente y en la evaluación anterior). Si cumple más de uno, se muestra el primero en
                ese orden.
              </p>
              <p>
                Las <b>alertas</b> se agrupan por prioridad. <b>Crítica:</b> todo establecimiento en
                Insuficiente en el año vigente, o sin categoría después de 4 o más evaluaciones
                seguidas en Insuficiente. <b>Alta:</b> sin categoría después de 2 o 3 seguidas.{" "}
                <b>Seguimiento:</b> descenso sostenido sin llegar a Insuficiente (dos bajas seguidas,
                o una de dos peldaños), o nunca ha superado Medio-Bajo (está en Medio-Bajo en el año
                vigente y en la evaluación anterior, y en ninguna de sus evaluaciones estuvo en Medio
                o en Alto, si tiene 3 o más anteriores). Esta última se incluye porque, en 2026,
                quienes venían de Medio-Bajo sin haberlo superado antes pasaron a Insuficiente con más
                frecuencia que quienes sí lo habían superado. Cada establecimiento tiene a lo más un
                avance o una alerta por nivel.
              </p>
              <p>
                Las evaluaciones se cuentan sobre la serie del establecimiento. Como entre 2020 y
                2025 no hubo categorización, <b>2019 y 2026 son evaluaciones seguidas</b>. Un año sin
                categoría dentro de una racha de Insuficiente no la corta: la marca{" "}
                <b>con interrupción</b> y conserva su gravedad. Las alertas se calculan desde la
                Categoría de Desempeño {CatData.ANIO_ALERTAS_DESDE}.
              </p>
              <p>
                El resumen compara el porcentaje de establecimientos en Insuficiente con el de la
                región y el del país. La metodología de la Agencia es la misma para todas las
                dependencias, así que la comparación parte con <b>todos los establecimientos</b>; el
                filtro por dependencia permite quitar las que elijas, y el texto dice cuáles faltan.
                En una comuna o una región, el filtro cambia también la lista. Con menos de 10
                establecimientos categorizados, el territorio va en número y no en porcentaje.
              </p>
              <p>
                La opción <b>Todos</b> del nivel existe solo en esta pestaña. Suma básica y media
                solo en conteos de establecimientos, nunca en una distribución, un porcentaje ni la
                matrícula; la comparación con la región y el país va por separado para cada nivel. Su
                total en Insuficiente cuenta establecimientos distintos y va siempre con su desglose por
                nivel.
              </p>
            </div>
            <div className="note">
              <h4>Cobertura temporal</h4>
              <p>
                La serie cubre <b>{fmtRangoAnios(CatData.YEARS)}</b>. La Categoría de Desempeño en
                enseñanza básica está disponible desde 2016 y en enseñanza media desde 2017. La
                enseñanza básica y la media <b>nunca se combinan</b> en una distribución ni en un
                porcentaje: el selector de nivel gobierna toda la vista. La excepción son los
                conteos de establecimientos de la opción «Todos» de Avances y alertas; su total en
                Insuficiente va siempre con su desglose por nivel.
              </p>
              {parciales.map((c) => (
                <p key={c.anio}>
                  El año <b>{c.anio}</b> tiene <b>cobertura parcial</b>: en esta versión incluye
                  solo {fmtSleps(c.nombres)}, con la categoría recopilada desde la ficha de cada
                  establecimiento en el portal de la Agencia. El resto del país se incorporará
                  cuando se disponga de la base nacional.
                </p>
              ))}
              <p>
                El <b>Simce 2019</b> se aplicó sin condiciones óptimas (estallido social) y se
                mantuvo la última categoría sin consecuencias. En <b>2020</b> se repitió la
                categoría de 2019 (misma base de cálculo) y <b>entre 2021 y 2025 no hubo una
                nueva categorización</b>; el <b>Simce 2022</b>, aunque se aplicó, no se usó para
                ordenar. La <b>Categoría de Desempeño 2026</b> se calculó con resultados hasta
                2025. En básica usa solo el Simce de 4° básico; las categorizaciones anteriores
                sumaban otros grados. Por eso, entre 2019 y 2026 cambian los estudiantes evaluados y
                también los grados.
              </p>
            </div>
          </div>
          <div className="notes-sources">
            {"Fuente: Agencia de Calidad de la Educación, Categoría de Desempeño por establecimiento (enseñanza básica y media), " +
              fmtRangoAnios(CatData.YEARS_BASE) +
              ", bases públicas" +
              parciales
                .map((c) => "; " + c.anio + ", ficha de cada establecimiento en el portal de la Agencia, recopilada para " + fmtSleps(c.nombres))
                .join("") +
              ". Información pública disponible en el portal de la Agencia."}
          </div>
        </div>
      )}
    </footer>
  );
}

// ============================================================
// App
// ============================================================
function App() {
  // Etiquetas cortas en el selector (sesión 36): la franja de controles cabe en
  // una línea; el nombre completo del nivel sigue en los textos.
  const nivelOpts = Object.keys(CatData.NIVELES).map((k) => ({
    value: k,
    label: NIVEL_CORTO[k] || CatData.NIVELES[k],
  }));
  const nivelOptsAlertas = [{ value: "todos", label: "Todos" }].concat(nivelOpts);
  const [entity, setEntity] = React.useState(() => {
    // Semilla: SLEP Costa Central si existe; si no, el primer SLEP.
    const cc = CatData.SLEPS.find((s) => s.nom === "Costa Central") || CatData.SLEPS[0];
    return {
      kind: "slep",
      cod: cc.cod,
      nom: cc.nom,
      rbds: DATA.sleps.filter((r) => String(r.cod_slep) === cc.cod).map((r) => String(r.rbd)),
    };
  });
  const [nivel, setNivel] = React.useState("basica");
  const [modal, setModal] = React.useState(false);
  const [comunasOff, setComunasOff] = React.useState(() => new Set());
  const [depesOff, setDepesOff] = React.useState(() => new Set());
  const [hoja, setHoja] = React.useState("territorio"); // territorio | comparar | alertas
  const [nivelAl, setNivelAl] = React.useState("todos"); // nivel propio de Avances y alertas
  const [cmpDep, setCmpDep] = React.useState(null); // null = todas las dependencias

  const anioVig = CatData.anioVigenteDe(entity); // año vigente de la entidad (D-S33-9)
  const sv = CatData.getSinVigente(entity.kind, entity.cod, nivel, anioVig);
  const establecimientos = CatData.getEstablecimientos(entity, nivel);

  // Comunas presentes en la entidad (para el filtro).
  const comunasEntidad = React.useMemo(() => {
    const map = new Map();
    establecimientos.forEach((ee) => {
      if (ee.cod_com && !map.has(ee.cod_com)) map.set(ee.cod_com, ee.nom_com || ee.cod_com);
    });
    return Array.from(map.entries())
      .map(([cod, nom]) => ({
        cod,
        nom,
      }))
      .sort((a, b) => a.nom.localeCompare(b.nom, "es"));
  }, [establecimientos]);

  // Dependencias presentes en la entidad (para el filtro).
  const depesEntidad = React.useMemo(() => {
    const set = new Set();
    establecimientos.forEach((ee) => {
      if (ee.cod_depe2) set.add(ee.cod_depe2);
    });
    return Array.from(set)
      .map((cod) => ({
        cod,
        nom: CatData.DEPE_LABELS[cod] || "Dependencia " + cod,
      }))
      .sort((a, b) => a.cod.localeCompare(b.cod));
  }, [establecimientos]);

  // Al cambiar de entidad o nivel, resetear ambos filtros (todo activo).
  React.useEffect(() => {
    setComunasOff(new Set());
    setDepesOff(new Set());
  }, [entity, nivel]);
  const comActivas = new Set(comunasEntidad.map((c) => c.cod).filter((c) => !comunasOff.has(c)));
  const depActivas = new Set(depesEntidad.map((d) => d.cod).filter((d) => !depesOff.has(d)));
  const eeVisibles = establecimientos.filter(
    (ee) =>
      (!ee.cod_com || comActivas.has(ee.cod_com)) &&
      (!ee.cod_depe2 || depActivas.has(ee.cod_depe2)),
  );

  // Distribución del header desde los EE visibles (refleja filtros).
  const dist = CatData.distribucionDesdeEE(eeVisibles);

  // Agrupar EE visibles por categoría vigente.
  const porCat = {};
  CatData.CATEGORIAS.forEach((c) => {
    porCat[c] = [];
  });
  eeVisibles.forEach((ee) => {
    if (ee.vigente && porCat[ee.vigente]) porCat[ee.vigente].push(ee);
  });

  // EE evaluados pero sin categoría en el año vigente (s/i), respetando filtros.
  // Población coherente con el conteo del parquet.
  const sinVigenteEE = eeVisibles.filter((ee) => ee.vigente === "s/i");

  // EE sin medición en el año vigente (vigente null: no tienen fila de ese año
  // en su trayectoria). Bucket distinto de "s/i"; no entra en el conteo del parquet
  // ni en la distribución de las cuatro categorías. Solo navegación.
  const sinMedicionEE = eeVisibles.filter((ee) => ee.vigente === null);
  const toggle = (setter) => (cod) =>
    setter((prev) => {
      const next = new Set(prev);
      if (next.has(cod)) next.delete(cod);
      else next.add(cod);
      return next;
    });
  return (
    <div className="app is-comfy">
      <Header />
      <section className="controls-bar">
        <div className="control-group">
          <span className="control-label">Vista</span>
          <Segmented
            value={hoja}
            options={[
              {
                value: "territorio",
                label: "Por territorio",
              },
              {
                value: "comparar",
                label: "Comparar territorios",
              },
              {
                value: "alertas",
                label: "Avances y alertas",
              },
            ]}
            onChange={setHoja}
          />
        </div>
        {hoja !== "comparar" && (
          <div className="control-group">
            <span className="control-label">Territorio</span>
            {/* a7-C5: nombre en su propio span (se corta con puntos suspensivos); el completo va en title */}
            <button className="entity-select-btn" title={entity.nom} onClick={() => setModal(true)}>
              <span className="entity-select-nom">{entity.nom}</span> ▾
            </button>
          </div>
        )}
        <div className="control-group">
          <span className="control-label">Nivel</span>
          {hoja === "alertas" ? (
            <Segmented value={nivelAl} options={nivelOptsAlertas} onChange={setNivelAl} />
          ) : (
            <Segmented value={nivel} options={nivelOpts} onChange={setNivel} />
          )}
        </div>
      </section>
      {hoja === "alertas" ? (
        <main className="app-main">
          <AlertasSheet
            entity={entity}
            nivel={nivelAl}
            porNivel={{
              basica: CatData.getEstablecimientos(entity, "basica"),
              media: CatData.getEstablecimientos(entity, "media"),
            }}
            anio={anioVig}
            onVerEstablecimiento={(ee, niv) => {
              setEntity({ kind: "establecimiento", cod: ee.rbd, nom: ee.nom });
              setNivel(niv);
              setHoja("territorio");
              window.scrollTo(0, 0);
            }}
          />
        </main>
      ) : hoja === "territorio" ? (
        <main className="app-main">
          <div className="terr-narrativa">
            <h2 className="terr-narrativa-name">{entity.nom}</h2>
            <PanelResumen
              parrafos={resumenTerritorio({
                entity,
                nivel,
                dist,
                porCat,
                filtrado: comActivas.size < comunasEntidad.length || depActivas.size < depesEntidad.length,
              })}
            />
          </div>
          <ChipFilter
            titulo="Filtra por comuna:"
            items={comunasEntidad}
            activas={comActivas}
            onToggle={toggle(setComunasOff)}
          />
          <ChipFilter
            titulo="Filtra por dependencia:"
            items={depesEntidad}
            activas={depActivas}
            onToggle={toggle(setDepesOff)}
          />
          <div className="traj-legend">
            <span className="traj-legend-head">
              {"Trayectoria " + fmtRangoAnios(CatData.aniosDe(entity, nivel))}
            </span>
            <div className="traj-legend-items">
              {CatData.CATEGORIAS.map((c) => (
                <span key={c} className="traj-legend-item">
                  <span className="traj-bar">
                    <span
                      className="traj-legend-sw"
                      style={{
                        background: CatData.CAT_COLORS[c],
                        height: alturaTrayectoria(c),
                      }}
                    />
                  </span>
                  {CatData.CAT_LABELS[c]}
                </span>
              ))}
              <span className="traj-legend-item">
                <span className="traj-bar">
                  <span className="traj-legend-sw is-si" style={{ height: alturaTrayectoria(null) }} />
                </span>
                Sin categoría
              </span>
            </div>
          </div>
          <div className="cat-grid">
            {CatData.CATEGORIAS.map((c) => (
              <CatColumn
                key={c}
                categoria={c}
                stat={dist.cats[c]}
                establecimientos={porCat[c]}
                matTotal={dist.matTotalNivel}
              />
            ))}
          </div>
          <SinVigente
            sv={sv}
            listaEE={sinVigenteEE}
            listaSinMedicion={sinMedicionEE}
            anio={anioVig}
          />
        </main>
      ) : (
        <main className="app-main">
          <div className="terr-summary">
            <span className="terr-summary-name">Comparación entre territorios</span>
            <span className="terr-summary-meta">
              Distribución de establecimientos por categoría · conteo de EE ·{" "}
              {CatData.NIVELES[nivel]} · año vigente de cada territorio (bajo su nombre)
            </span>
          </div>
          <ComparativaSheet nivel={nivel} depActiva={cmpDep} onDepChange={setCmpDep} />
        </main>
      )}
      <NotasMetodologicas />
      {modal && (
        <EntityModal
          onSelect={(item) => {
            setEntity(item);
            setModal(false);
          }}
          onCancel={() => setModal(false)}
        />
      )}
    </div>
  );
}
const root = ReactDOM.createRoot(document.getElementById("root"));
root.render(<App />);
