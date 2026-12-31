# =============================================================================
# test_resumenes.R - Los resumenes del motor y el filtro por dependencia
# -----------------------------------------------------------------------------
# Abre docs/index.html en un navegador sin ventana y contrasta lo que la pagina
# escribe con un conteo hecho en R desde los parquet (pendiente #28, sesion 37):
#   1. Referencia: establecimientos en Insuficiente y categorizados de cada
#      region y del pais, con todas las combinaciones de dependencias.
#   2. «Avances y alertas»: la cifra principal y la comparacion con la region y
#      el pais, en basica, en media y en «Todos», con siete combinaciones. R
#      escribe el texto completo por su cuenta y tiene que salir igual.
#   3. «Por territorio»: los tres parrafos del resumen, tambien completos.
#   4. Escritura: los textos generados no traen huecos y cumplen las reglas del
#      equipo; los textos fijos de las tres vistas y las notas no traen las
#      expresiones vetadas, un porcentaje con espacio, un punto medio ni una raya
#      larga, tampoco en los titulos emergentes; se leen con el selector de
#      territorios abierto, tres territorios en la comparacion y una tarjeta
#      desplegada.
#   5. La pagina en uso: el filtro parte con todas, un clic quita, la ultima no
#      se apaga y «Incluir todas» vuelve al inicio; en una comuna la lista
#      tambien se filtra; y «Por territorio» avisa cuando hay un filtro.
#   6. «Medio-Bajo provisorio»: la pagina marca los mismos establecimientos y
#      anios que el parquet, lo escribe en la tarjeta y no lo compara como una
#      evaluacion anterior.
#   7. Las tarjetas, la tabla y el CSV de «Avances y alertas», en Costa Central y
#      en la Region Metropolitana, que tiene todos los tipos: la cifra y el texto
#      de cada tarjeta, y la prioridad, el tipo, el detalle y el orden de cada
#      fila. Tambien los umbrales que dice la nota metodologica.
#   8. Las franjas en peldanios (#42), en las mismas dos tablas y en las tarjetas
#      de la Region de Valparaiso: cada anio llena un solo peldanio, el de su
#      categoria en el parquet y con su color; el anio vigente es el mas ancho,
#      (44 y 34 pixeles), y lleva su categoria escrita bajo su franja; un anio sin
#      categoria no llena ninguno; y caben enteras en una tarjeta angosta. La
#      leyenda va de Alto a Insuficiente, a la izquierda de la descarga, y el
#      estado, la leyenda y la descarga comparten linea de texto. Los colores llegan a 3:1 como marca y las cabeceras a
#      4,5:1 con texto blanco; trayectorias.html usa los mismos cuatro.
# Insumos : docs/index.html, 40_salidas/intermedios/ y 20_insumos/.
# Salidas : ninguna (la copia de la pagina y el perfil van al temporal de R).
# Uso     : Rscript --no-init-file tests/test_resumenes.R [<html>]
#           (desde la raiz; codigo 0 y "=== RESUMENES OK" si pasa; codigo 3 si
#           no hay un navegador que responda: no es un defecto del motor). Con
#           <html>, revisa ese archivo en vez de docs/index.html (calibracion).
#           La variable NAVEGADOR_PRUEBA fija el ejecutable, si hace falta.
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_resumenes")

# --- Navegador ---------------------------------------------------------------
buscar_navegadores <- function() {
  raices <- Sys.getenv(c("ProgramFiles", "ProgramFiles(x86)", "LOCALAPPDATA"))
  raices <- raices[nzchar(raices)]
  windows <- c(
    file.path(raices, "Google", "Chrome", "Application", "chrome.exe"),
    file.path(raices, "Microsoft", "Edge", "Application", "msedge.exe")
  )
  mac <- character()
  if (Sys.info()[["sysname"]] == "Darwin") {
    for (app in c("Google Chrome", "Microsoft Edge")) {
      p <- system2("mdfind", shQuote(sprintf("kMDItemFSName == '%s.app'", app)), stdout = TRUE)
      mac <- c(mac, file.path(p, "Contents", "MacOS", app))
    }
  }
  otros <- Sys.which(c("google-chrome", "chromium", "chromium-browser", "microsoft-edge"))
  todos <- c(Sys.getenv("NAVEGADOR_PRUEBA"), windows, mac, unname(otros))
  unique(todos[nzchar(todos) & file.exists(todos)])
}

# --- Sonda que corre dentro de la pagina -------------------------------------
SONDA <- r"---(
<script>
(async () => {
  const espera = (ms) => new Promise((r) => setTimeout(r, ms));
  const salir = (o) => {
    const t = JSON.stringify(o).replace(/[^\x20-\x7e]/g, (c) => "\\u" + c.charCodeAt(0).toString(16).padStart(4, "0"));
    document.documentElement.innerHTML = "<head></head><body><pre id='sonda'></pre></body>";
    document.getElementById("sonda").textContent = "SONDA>" + t + "<SONDA";
  };
  try {
    for (let i = 0; i < 400 && !document.querySelector(".controls-bar"); i++) await espera(50);
    if (typeof CatData === "undefined" || !CatData.getReferencia || typeof resumenTerritorio === "undefined")
      return salir({ error: "la pagina no trae la comparacion por dependencia" });
    if (typeof CategoriasLeyenda === "undefined") return salir({ error: "la pagina no trae las franjas en peldanios" });
    const anio = CatData.ANIO_VIGENTE;
    const niveles = ["basica", "media"];
    const deps = ["1", "2", "3", "4", "5"];
    const texto = (l) => l.map((q) => q.map((z) => z.t).join(""));

    const ref = [];
    ["pais"].concat(DATA.regiones.map((r) => String(r.cod))).forEach((t) => niveles.forEach((n) => {
      for (let b = 0; b < 31; b++) {
        const f = new Set(deps.filter((d, i) => b & (1 << i)));
        const c = CatData.getReferencia(t, n, anio, f);
        ref.push([t, n, b, c.insuf, c.total]);
      }
    }));

    const ents = [];
    CatData.SLEPS.forEach((s) => ents.push({ kind: "slep", cod: String(s.cod), nom: s.nom,
      rbds: DATA.sleps.filter((r) => String(r.cod_slep) === String(s.cod)).map((r) => String(r.rbd)) }));
    DATA.comunas.forEach((c) => ents.push({ kind: "comuna", cod: String(c.cod), nom: c.nom }));
    DATA.regiones.forEach((c) => ents.push({ kind: "region", cod: String(c.cod), nom: c.nom }));
    const comb = [[], ["3"], ["2"], ["2", "3"], ["1", "5"], ["2", "3", "4"], ["1", "2", "3", "5"]];
    const comp = [], terr = [], otros = [];
    for (const e of ents) {
      const todo = {};
      niveles.forEach((n) => (todo[n] = CatData.getEstablecimientos(e, n)));
      comb.forEach((c, k) => {
        const f = new Set(c);
        const pn = {};
        niveles.forEach((n) => (pn[n] = e.kind === "slep" ? todo[n] : todo[n].filter((x) => !f.has(String(x.cod_depe2)))));
        [["basica"], ["media"], niveles].forEach((ns) => {
          const t = texto(resumenAlertas({ entity: e, niveles: ns, porNivel: pn, anio, filas: [], fuera: f }));
          const i = t.findIndex((x) => x.startsWith("En Educación "));
          comp.push([e.kind, e.cod, ns.length === 2 ? "todos" : ns[0], k, t[0], i < 0 ? "" : t[i]]);
          t.forEach((x, j) => { if (j !== i && j !== 0) otros.push(x); });
        });
      });
      niveles.forEach((n) => {
        const d = CatData.distribucionDesdeEE(todo[n]);
        const pc = {};
        CatData.CATEGORIAS.forEach((q) => (pc[q] = todo[n].filter((x) => x.vigente === q)));
        const t = texto(resumenTerritorio({ entity: e, nivel: n, dist: d, porCat: pc, filtrado: false }));
        terr.push([e.kind, e.cod, n, e.nom].concat([0, 1, 2].map((i) => t[i] || "")));
        texto(resumenTerritorio({ entity: e, nivel: n, dist: d, porCat: pc, filtrado: true })).forEach((x) => otros.push(x));
      });
    }

    // Provisorios: los que marca la pagina, y quienes no se pueden comparar con 2019.
    const prov = [], previa = [];
    niveles.forEach((n) => {
      const vistos = new Set();
      ents.filter((e) => e.kind === "comuna").forEach((e) => CatData.getEstablecimientos(e, n).forEach((x) => {
        if (vistos.has(x.rbd)) return;
        vistos.add(x.rbd);
        x.serie.forEach((s) => { if (s.provisorio) prov.push([x.rbd, n, s.anio, s.anio === x.anio_vigente && x.provisorio ? 1 : 0]); });
      }));
      ents.filter((e) => e.kind === "region").forEach((e) => {
        const pn = { [n]: CatData.getEstablecimientos(e, n) };
        const t = texto(resumenAlertas({ entity: e, niveles: [n], porNivel: pn, anio, filas: [], fuera: new Set() }));
        previa.push([e.cod, n, t.find((x) => x.startsWith("De los que en ")) || ""]);
      });
    });

    // Las franjas de cada establecimiento tal como se ven: por anio, los peldanios llenos.
    const VACIO = "rgb(241, 235, 220)";
    const fondo = (x) => getComputedStyle(x).backgroundColor;
    const franjas = (filas, clave) => filas.map((f) => {
      const t = f.querySelector(".traj");
      return clave(f).concat([
        Array.from(t.querySelectorAll(".traj-year:not(.is-vacio)")).map((y) => {
          const b = y.querySelector(".traj-bar");
          const p = Array.from(b.children);
          const llenos = p.map((x, i) => [i + 1, fondo(x)]).filter((x) => x[1] !== VACIO);
          return [y.querySelector(".traj-year-lbl").textContent, b.classList.contains("is-si") ? "si" : String(p.length),
            llenos.map((x) => x[0]).join("+"), llenos.map((x) => x[1]).join("+"), Math.round(b.getBoundingClientRect().width),
            y.getAttribute("aria-label") || b.getAttribute("aria-label")].join("|");
        }).join(";"),
        (t.querySelector(".traj-cat") || {}).textContent || "", mal(t)]);
    });
    // Lo que se ve, y no lo que dice el codigo: la posicion y el tamanio de cada pieza.
    const caja = (x) => x.getBoundingClientRect();
    const crece = (v) => v.every((x, i) => i === 0 || x > v[i - 1]);
    const parejo = (v) => Math.max(...v) - Math.min(...v) < 0.6;
    const mal = (t) => {
      const an = Array.from(t.querySelectorAll(".traj-year:not(.is-vacio)"));
      const cat = t.querySelector(".traj-cat");
      const vig = an.filter((y) => y.classList.contains("is-vigente"));
      if (!crece(an.map((y) => caja(y).left))) return "los anios no van de izquierda a derecha";
      if (!parejo(an.map((y) => caja(y.querySelector(".traj-bar")).height))) return "las franjas no tienen el mismo alto";
      if (!an.every((y) => { const p = Array.from(y.querySelectorAll(".traj-paso")).map(caja);
        return p.length === 0 || (crece(p.map((x) => x.top)) && parejo(p.map((x) => x.height)) && p[0].height > 4); })) return "los peldanios no van de arriba abajo con el mismo alto";
      if (cat && !(caja(cat).height > 8 && caja(cat).top > caja(vig[0]).bottom - 1 && getComputedStyle(cat).visibility === "visible")) return "no se ve la categoria vigente bajo su franja";
      const marco = t.closest("td") || t.closest(".ee-row");
      const fin = caja(an[an.length - 1]).right;
      if (fin > caja(marco).right - 8) return "la ultima franja se sale de su columna";
      if (cat) {
        const texto = document.createRange();
        texto.selectNodeContents(cat);
        const x = texto.getBoundingClientRect();
        if (an.length > 2 && Math.abs(x.right - fin) > 1) return "la categoria vigente no queda alineada con su franja";
      }
      if (!an.every((y) => (Number(getComputedStyle(y.querySelector(".traj-year-lbl")).fontWeight) >= 700) === y.classList.contains("is-vigente"))) return "la negrita no marca el anio vigente";
      return "";
    };
    const leyenda = (raiz) => Array.from(document.querySelectorAll(raiz + " .cat-leyenda-item")).map((x) =>
      [x.textContent, fondo(x.querySelector(".cat-leyenda-sw")), caja(x).left]);
    // La linea de texto de un elemento: la primera, si ocupa mas de una.
    const linea = (x) => {
      const m = document.createElement("span");
      m.style.cssText = "display:inline-block;width:0;height:0";
      x.insertBefore(m, x.lastChild);
      const y = m.getBoundingClientRect().bottom;
      m.remove();
      return y;
    };
    const ui = {};
    const boton = (t) => Array.from(document.querySelectorAll("button")).find((b) => b.textContent.trim() === t);
    const chips = () => Array.from(document.querySelectorAll(".alertas-filtro .filter-chip"));
    const estado = () => (document.querySelector(".alertas-filtro-estado") || {}).textContent || "";
    const panel = () => (document.querySelector(".alertas-resumen") || {}).textContent || "";
    boton("Avances y alertas").click(); await espera(300);
    ui.chips = chips().map((b) => b.textContent.trim());
    ui.inicio = chips().filter((b) => b.getAttribute("aria-pressed") === "true").length;
    ui.estado0 = estado();
    ui.filas0 = document.querySelectorAll(".alertas-lista tbody tr").length;
    const lista = async () => {
      for (let i = 0; i < 60; i++) {
        const mas = document.querySelector(".alertas-mas button");
        if (!mas) break;
        mas.click(); await espera(50);
      }
      let hoja = null;
      // Se lee el CSV sin descargarlo: el enlace no se abre, y nada queda en Descargas.
      const crear = URL.createObjectURL;
      const abrir = HTMLAnchorElement.prototype.click;
      URL.createObjectURL = (b) => { hoja = b; return crear.call(URL, b); };
      HTMLAnchorElement.prototype.click = () => {};
      boton("Descargar lista (CSV)").click();
      HTMLAnchorElement.prototype.click = abrir;
      URL.createObjectURL = crear;
      const q = (x, s) => x.querySelector(s).textContent;
      const barra = [".alertas-estado", ".alertas-acciones .cat-leyenda-item", ".alertas-acciones > button:last-child"]
        .map((x) => document.querySelector(x));
      return {
        franjas: franjas(Array.from(document.querySelectorAll(".alertas-lista tbody tr")),
          (f) => [q(f, "th .alertas-sub").replace("RBD ", ""), f.children[2].textContent]),
        leyenda: leyenda(".alertas-acciones"),
        lineas: barra.map(linea),
        izquierda: barra.map((x) => x.getBoundingClientRect().left),
        tarjetas: Array.from(document.querySelectorAll(".alertas-card")).map((c) =>
          [q(c, ".alertas-card-n"), q(c, ".alertas-card-tit"), q(c, ".alertas-card-desc")]),
        tabla: Array.from(document.querySelectorAll(".alertas-lista tbody tr")).map((f) => {
          const c = Array.from(f.children).map((x) => x.textContent);
          return [q(f, "th .alertas-sub").replace("RBD ", ""), c[2], q(f, ".alertas-tag"), q(f, "td .alertas-nom"),
            q(f, "td .alertas-sub"), c[c.length - 2], c[c.length - 1]];
        }),
        csv: (await hoja.text()).split("\r\n"),
      };
    };
    ui.listas = [await lista()];
    chips().find((b) => b.textContent.trim() === "Particular Pagado").click(); await espera(200);
    ui.estado1 = estado();
    ui.panel1 = panel();
    ui.filas1 = document.querySelectorAll(".alertas-lista tbody tr").length;
    for (let i = 0; i < 6; i++) {
      const b = chips().find((x) => x.getAttribute("aria-pressed") === "true" && !x.disabled);
      if (!b) break;
      b.click(); await espera(100);
    }
    ui.final = chips().filter((b) => b.getAttribute("aria-pressed") === "true").length;
    ui.bloqueadas = chips().filter((b) => b.disabled).length;
    boton("Incluir todas").click(); await espera(200);
    ui.vuelta = chips().filter((b) => b.getAttribute("aria-pressed") === "true").length;
    ui.estado2 = estado();

    // Los textos fijos de las tres vistas, con las notas metodologicas abiertas.
    const fijos = [];
    const leer = () => {
      const c = document.getElementById("root").cloneNode(true);
      c.querySelectorAll("p, li, h1, h2, h3, h4, td, th, button, summary, span, div").forEach((x) => {
        if (x.tagName === "DIV" && x.children.length > 0) return;
        const t = x.textContent.trim();
        if (t) fijos.push(t);
      });
      c.querySelectorAll("[title], [aria-label]").forEach((x) => ["title", "aria-label"].forEach((a) => {
        const t = (x.getAttribute(a) || "").trim();
        if (t) fijos.push(t);
      }));
    };
    document.querySelector(".notes-toggle").click(); await espera(200);
    leer();

    // Una comuna: el filtro cambia tambien la lista.
    const elegirComuna = async (nom) => {
      document.querySelector(".entity-select-btn").click(); await espera(200);
      const ops = Array.from(document.querySelectorAll(".modal *")).filter((x) => x.children.length === 0 && x.textContent.trim() === nom);
      ops[0].click(); await espera(300);
    };
    const rbds = async () => {
      for (let i = 0; i < 60; i++) {
        const mas = Array.from(document.querySelectorAll(".alertas-mas button"))[0];
        if (!mas) break;
        mas.click(); await espera(50);
      }
      return Array.from(document.querySelectorAll(".alertas-lista tbody th .alertas-sub")).map((x) => x.textContent.replace("RBD ", ""));
    };
    await elegirComuna("Viña del Mar");
    ui.comuna = (document.querySelector(".entity-select-nom") || {}).textContent;
    ui.com0 = await rbds();
    chips().find((b) => b.textContent.trim() === "Particular Pagado").click(); await espera(300);
    ui.com1 = await rbds();
    ui.com_estado = estado();
    ui.com_p1 = (document.querySelector(".alertas-resumen p") || {}).textContent || "";
    boton("Comparar territorios").click(); await espera(300);
    leer();
    const agregar = async (pestana, cuantos) => {
      boton("+ Agregar").click(); await espera(300);
      boton(pestana).click(); await espera(200);
      const ops = Array.from(document.querySelectorAll(".comuna-checklist > *")).slice(0, cuantos);
      for (const o of ops) { o.click(); await espera(50); }
      leer();
      document.querySelector(".modal-footer .is-primary").click(); await espera(400);
    };
    await agregar("Comuna", 2);
    await agregar("Región", 1);
    ui.columnas = document.querySelectorAll(".cmp-th-kind").length;
    ui.puntos = Array.from(document.querySelectorAll(".cmp-cat-cell")).filter((x) => x.querySelector(".cmp-cat-dot"))
      .map((x) => [x.textContent, fondo(x.querySelector(".cmp-cat-dot"))]);
    ui.calor = Array.from(document.querySelectorAll(".cmp-cell-heat")).map((x) => [fondo(x), getComputedStyle(x.querySelector(".cmp-cell-n")).color]);
    leer();
    boton("Por territorio").click(); await espera(300);
    document.querySelector(".ee-row").click(); await espera(200);
    ui.detalle = document.querySelectorAll(".ee-detail-list li").length;
    ui.cuadros = Array.from(document.querySelectorAll(".ee-detail-row")).filter((x) => !x.querySelector(".ee-detail-mark").dataset.si)
      .map((x) => [x.querySelector(".ee-detail-cat").textContent, fondo(x.querySelector(".ee-detail-mark"))]);
    leer();
    ui.terr0 = panel();
    const ch = Array.from(document.querySelectorAll(".chip-filter .filter-chip"));
    ch[0].click(); await espera(300);
    ui.terr1 = panel();
    // Todas las tarjetas de una region, en media: la marca escrita.
    document.querySelector(".entity-select-btn").click(); await espera(200);
    Array.from(document.querySelectorAll(".modal button")).find((b) => b.textContent.trim() === "Región").click(); await espera(200);
    Array.from(document.querySelectorAll(".modal *")).filter((x) => x.children.length === 0 && x.textContent.trim() === "Valparaíso")[0].click(); await espera(400);
    // Con las cuatro columnas en una pantalla mediana, las franjas caben en la tarjeta.
    const grilla = document.querySelector(".cat-grid");
    grilla.style.width = "880px"; await espera(200);
    ui.cortadas = Array.from(document.querySelectorAll(".cat-grid .ee-row")).filter((x) =>
      x.querySelector(".traj-anios").lastElementChild.getBoundingClientRect().right > x.getBoundingClientRect().right - 12).length;
    grilla.style.width = "";
    boton("Media").click(); await espera(400);
    ui.region = (document.querySelector(".entity-select-nom") || {}).textContent;
    ui.marcas = Array.from(document.querySelectorAll(".ee-row-li")).filter((x) => x.querySelector(".ee-row-nuevo"))
      .map((x) => [x.querySelector(".ee-row-rbd").textContent.replace("RBD ", ""), x.querySelector(".ee-row-nuevo").textContent]);
    ui.franjas = franjas(Array.from(document.querySelectorAll(".ee-row-li")),
      (x) => [x.querySelector(".ee-row-rbd").textContent.replace("RBD ", ""), "Media"]);
    ui.leyenda = leyenda(".traj-legend");
    ui.titulo = [".traj-legend-head", ".traj-legend .cat-leyenda-item"].map((x) => document.querySelector(x)).map((x) => [linea(x), caja(x).left]);
    ui.cabeceras = Array.from(document.querySelectorAll(".cat-col-head")).map((x) => [x.querySelector(".cat-col-title").textContent, fondo(x)]);
    boton("Avances y alertas").click(); await espera(300);
    document.querySelector(".entity-select-btn").click(); await espera(200);
    Array.from(document.querySelectorAll(".modal button")).find((b) => b.textContent.trim() === "Región").click(); await espera(200);
    const metro = DATA.regiones.find((r) => String(r.cod) === "13").nom;
    Array.from(document.querySelectorAll(".modal *")).filter((x) => x.children.length === 0 && x.textContent.trim() === metro)[0].click(); await espera(400);
    boton("Incluir todas") && boton("Incluir todas").click(); await espera(300);
    ui.listas.push(await lista());
    salir({ anio, ref, comp, terr, otros: Array.from(new Set(otros)), fijos: Array.from(new Set(fijos)), prov, previa, ui });
  } catch (x) { salir({ error: String(x && x.message ? x.message : x) }); }
})();
</script>
)---"

consultar_pagina <- function(ruta_html, navegadores) {
  html <- readChar(ruta_html, file.size(ruta_html), useBytes = TRUE)
  Encoding(html) <- "UTF-8"
  corte <- regexpr("</body>", html, fixed = TRUE)
  if (corte < 0) stop("El HTML no cierra su cuerpo.", call. = FALSE)
  pagina <- tempfile("resumenes_", fileext = ".html")
  con <- file(pagina, "wb")
  writeBin(charToRaw(enc2utf8(paste0(substr(html, 1, corte - 1), SONDA, substr(html, corte, nchar(html))))), con)
  close(con)
  url <- paste0("file://", if (.Platform$OS.type == "windows") "/", normalizePath(pagina, winslash = "/"))
  ultimo <- NULL
  for (nav in navegadores) {
    perfil <- tempfile("perfil_")
    dir.create(perfil)
    salida <- tempfile("salida_", fileext = ".txt")
    args <- c("--headless=new", "--disable-gpu", "--no-first-run", "--no-default-browser-check",
              "--disable-extensions", "--disable-sync", "--window-size=1440,1000", "--run-all-compositor-stages-before-draw",
              if (.Platform$OS.type != "windows" && Sys.info()[["user"]] == "root") "--no-sandbox",
              shQuote(paste0("--user-data-dir=", perfil)),
              "--virtual-time-budget=120000", "--dump-dom", shQuote(url))
    suppressWarnings(system2(nav, args, stdout = salida, stderr = FALSE, timeout = 180))
    dom <- if (file.exists(salida)) paste(readLines(salida, warn = FALSE, encoding = "UTF-8"), collapse = "") else ""
    m <- regmatches(dom, regexpr("SONDA(>|&gt;).*(<|&lt;)SONDA", dom))
    if (length(m) == 1) {
      t <- sub("(<|&lt;)SONDA$", "", sub("^SONDA(>|&gt;)", "", m))
      t <- gsub("&lt;", "<", gsub("&gt;", ">", gsub("&nbsp;", "\\u00a0", t, fixed = TRUE), fixed = TRUE), fixed = TRUE)
      r <- jsonlite::fromJSON(gsub("&amp;", "&", t, fixed = TRUE), simplifyVector = FALSE)
      if (is.null(r$error)) return(r)
      ultimo <- r
    }
  }
  ultimo
}

tabla <- function(filas, nombres) {
  d <- lapply(seq_along(nombres), \(j) vapply(filas, \(f) as.character(f[[j]]), ""))
  stats::setNames(as.data.frame(d, stringsAsFactors = FALSE), nombres)
}

local({
  arg <- commandArgs(TRUE)
  ruta_html <- if (length(arg) >= 1) arg[1] else here::here("docs", "index.html")
  navegadores <- buscar_navegadores()
  p <- if (length(navegadores) > 0) consultar_pagina(ruta_html, navegadores)
  if (is.null(p)) {
    aviso <- "=== RESUMENES SIN NAVEGADOR: ninguno respondio; no se reviso nada ==="
    if (interactive()) stop(aviso, call. = FALSE)
    cat(aviso, "\n", sep = "")
    quit(status = 3)
  }
  if (!is.null(p$error)) stop("La pagina fallo: ", p$error, call. = FALSE)
  falla <- function(...) stop(sprintf(...), call. = FALSE)

  # --- Conteo propio, desde los parquet ---------------------------------------
  inter <- here::here("40_salidas", "intermedios")
  cat_todo <- arrow::read_parquet(file.path(inter, "categoria_rbd.parquet"))
  anio <- max(cat_todo$anio)
  if (anio != p$anio) falla("Anio vigente: la pagina dice %s y el parquet %s.", p$anio, anio)
  d <- cat_todo[cat_todo$anio == anio & cat_todo$categoria != "s/i", ]
  d$insuf <- d$categoria == "INSUFICIENTE"
  d$depe <- as.character(d$cod_depe2)
  slep <- arrow::read_parquet(file.path(inter, "sleps_chile.parquet"))
  mat <- arrow::read_parquet(here::here("20_insumos", "matricula_rbd_ense.parquet"))
  mat <- mat[mat$anio == max(mat$anio), ]
  ense <- as.integer(mat$cod_ense2)
  mat$nivel <- ifelse(ense == 2L, "basica", ifelse(ense %in% c(5L, 7L), "media", NA))
  mat <- mat[!is.na(mat$nivel), ]
  suma_mat <- tapply(mat$matricula, paste(mat$rbd, mat$nivel), sum)
  d$mat <- unname(suma_mat[paste(d$rbd, d$nivel)])
  d$mat[is.na(d$mat)] <- 0

  region_de <- unique(cat_todo[, c("cod_com_rbd", "cod_reg_rbd")])
  region_de <- stats::setNames(as.character(region_de$cod_reg_rbd), as.character(region_de$cod_com_rbd))
  propios <- function(tipo, cod) switch(
    tipo,
    slep = d$rbd %in% slep$rbd[as.character(slep$cod_slep) == cod],
    comuna = as.character(d$cod_com_rbd) == cod,
    region = as.character(d$cod_reg_rbd) == cod
  )
  region_ref <- function(tipo, cod) {
    if (tipo == "region") return(NA_character_)
    r <- if (tipo == "comuna") region_de[cod] else
      unique(region_de[as.character(slep$cod_com_rbd[as.character(slep$cod_slep) == cod])])
    if (length(r) == 1) unname(r) else NA_character_
  }
  # Un decimal, como lo escribe la pagina: sin «,0» y con el empate exacto hacia arriba.
  pct <- function(i, n) {
    v <- i / n * 100
    t <- if ((v * 10) %% 1 == 0.5) (floor(v * 10) + 1) / 10 else v
    sub(",0$", "", sub(".", ",", sprintf("%.1f", t), fixed = TRUE)) |> paste0("%")
  }
  y_lista <- function(x) if (length(x) < 2) x else paste(paste(x[-length(x)], collapse = ", "), x[length(x)], sep = " y ")
  igual <- function(donde, publicado, esperado) {
    if (!identical(enc2utf8(publicado), enc2utf8(esperado))) {
      falla("%s: el texto no es el esperado.\n  pagina: %s\n  R:      %s", donde, publicado, esperado)
    }
  }
  miles <- function(n) format(n, big.mark = ".", decimal.mark = ",", scientific = FALSE, trim = TRUE)

  # --- 1. Referencia: todas las combinaciones de dependencias -----------------
  ref <- tabla(p$ref, c("terr", "nivel", "bits", "insuf", "total"))
  DEPES <- as.character(1:5)
  for (i in seq_len(nrow(ref))) {
    fuera <- DEPES[bitwAnd(as.integer(ref$bits[i]), 2L^(0:4)) > 0]
    s <- d$nivel == ref$nivel[i] & !d$depe %in% fuera &
      (ref$terr[i] == "pais" | as.character(d$cod_reg_rbd) == ref$terr[i])
    if (sum(s & d$insuf) != as.integer(ref$insuf[i]) || sum(s) != as.integer(ref$total[i])) {
      falla("Referencia %s, %s, sin %s: la pagina cuenta %s de %s y el parquet %d de %d.",
            ref$terr[i], ref$nivel[i], paste(fuera, collapse = "+"), ref$insuf[i], ref$total[i],
            sum(s & d$insuf), sum(s))
    }
  }

  # --- 2. «Avances y alertas»: cifra principal y comparacion ------------------
  NIVEL <- c(basica = "Educaci\u{00F3}n B\u{00E1}sica", media = "Educaci\u{00F3}n Media")
  COMB <- list(character(), "3", "2", c("2", "3"), c("1", "5"), c("2", "3", "4"), c("1", "2", "3", "5"))
  NOMBRE <- c("1" = "municipales", "2" = "particulares subvencionados", "3" = "particulares pagados",
              "4" = "de administraci\u{00F3}n delegada", "5" = "de Servicios Locales")
  frase <- function(cods) {
    f <- unname(NOMBRE[cods])
    if (all(c("2", "3") %in% cods)) f[cods == "3"] <- "pagados"
    y_lista(f)
  }
  QUIEN <- c(slep = "este Servicio Local", comuna = "esta comuna", region = "esta regi\u{00F3}n")
  parrafo_1 <- function(tipo, niveles, d_yo, sin) {
    una <- function(x) length(unique(x$rbd))
    nc <- una(d_yo); ni <- una(d_yo[d_yo$insuf, ])
    de <- if (length(niveles) == 1) paste0(" de ", NIVEL[[niveles]]) else ""
    crit <- " (la m\u{00E1}s baja de las cuatro categor\u{00ED}as de desempe\u{00F1}o)"
    ini <- paste0("En ", anio, ", ", if (tipo != "slep") sin)
    if (nc == 0) return(paste0(ini, "ning\u{00FA}n establecimiento", de, " tiene Categor\u{00ED}a de Desempe\u{00F1}o."))
    if (nc == 1) return(paste0(ini, "el \u{00FA}nico establecimiento categorizado", de, if (ni == 1) " est\u{00E1}" else " no est\u{00E1}",
                               " en Insuficiente", crit, "."))
    if (ni == 0) return(paste0(ini, "ninguno de los ", miles(nc), " establecimientos categorizados", de, " est\u{00E1} en Insuficiente", crit, "."))
    cola <- ""
    if (length(niveles) == 2) {
      b <- d_yo$rbd[d_yo$insuf & d_yo$nivel == "basica"]; m <- d_yo$rbd[d_yo$insuf & d_yo$nivel == "media"]
      dos <- length(intersect(b, m))
      cola <- if (length(b) > 0 && length(m) > 0) {
        paste0(": ", miles(length(b)), " en ", NIVEL[["basica"]], " y ", miles(length(m)), " en ", NIVEL[["media"]],
               if (dos > 0) paste0("; ", miles(dos), if (dos == 1) " est\u{00E1}" else " est\u{00E1}n", " en los dos niveles"))
      } else paste0(if (ni == 1) ", en " else ", todos en ", NIVEL[[if (length(b) > 0) "basica" else "media"]])
    }
    paste0(ini, if (ni == nc) "los " else paste0(miles(ni), " de los "), miles(nc), " establecimientos categorizados", de,
           if (ni == 1) " est\u{00E1}" else " est\u{00E1}n", " en Insuficiente", crit, cola, ".")
  }
  parrafo_2 <- function(tipo, niveles, d_yo, sin, fuera, r) {
    frases <- character(); breve <- FALSE
    for (n in niveles) {
      yo <- d_yo[d_yo$nivel == n, ]; nc <- nrow(yo); ni <- sum(yo$insuf)
      if (nc == 0) next
      q <- QUIEN[[tipo]]
      propio <- if (ni == 0) paste("ning\u{00FA}n establecimiento categorizado de", q, "est\u{00E1} en Insuficiente")
        else if (nc == 1) paste("el \u{00FA}nico establecimiento categorizado de", q, "est\u{00E1} en Insuficiente")
        else if (nc < 10) sprintf("%d de los %d establecimientos categorizados de %s %s en Insuficiente", ni, nc, q,
                                  if (ni == 1) "est\u{00E1}" else "est\u{00E1}n")
        else if (breve) paste("es el", pct(ni, nc))
        else sprintf("el %s de los establecimientos categorizados de %s est\u{00E1} en Insuficiente", pct(ni, nc), q)
      con_pct <- ni > 0 && nc >= 10
      mio <- if (tipo == "slep") "" else sin
      coma <- if (nzchar(mio) || !(con_pct && breve)) ", " else " "
      queda <- d[d$nivel == n & !d$depe %in% fuera, ]
      refs <- list("en la regi\u{00F3}n" = if (!is.na(r)) queda[as.character(queda$cod_reg_rbd) == r, ], "en el pa\u{00ED}s" = queda)
      refs <- Filter(\(x) !is.null(x) && nrow(x) > 0, refs)
      partes <- character(); antes <- FALSE
      for (k in names(refs)) {
        i <- sum(refs[[k]]$insuf)
        partes <- c(partes, if (i == 0) paste(k, "no hay ninguno") else paste0(k, if (antes) ", el " else " es el ", pct(i, nrow(refs[[k]]))))
        antes <- i > 0
      }
      frases <- c(frases, paste0("En ", NIVEL[[n]], coma, mio, propio,
                                 if (length(partes) > 0) paste0("; ", if (tipo == "slep") sin, paste(partes, collapse = " y ")), "."))
      breve <- con_pct
    }
    paste(frases, collapse = " ")
  }
  comp <- tabla(p$comp, c("tipo", "cod", "nivel", "comb", "p1", "p2"))
  duenos <- unique(comp[, c("tipo", "cod")])
  for (j in seq_len(nrow(duenos))) {
    tipo <- duenos$tipo[j]; cod <- duenos$cod[j]
    todo <- d[propios(tipo, cod), ]
    r <- region_ref(tipo, cod)
    for (i in which(comp$tipo == tipo & comp$cod == cod)) {
      x <- comp[i, ]
      fuera <- COMB[[as.integer(x$comb) + 1L]]
      niveles <- if (x$nivel == "todos") c("basica", "media") else x$nivel
      quitadas <- fuera[fuera %in% d$depe[d$nivel %in% niveles]]
      sin <- if (length(quitadas) > 0) paste0("sin contar los ", frase(quitadas), ", ") else ""
      yo <- todo[todo$nivel %in% niveles, ]
      if (tipo != "slep") yo <- yo[!yo$depe %in% fuera, ]
      donde <- sprintf("Avances y alertas, %s %s, %s, sin (%s)", tipo, cod, x$nivel, paste(fuera, collapse = ", "))
      igual(donde, x$p1, parrafo_1(tipo, niveles, yo, sin))
      igual(donde, x$p2, parrafo_2(tipo, niveles, yo, sin, fuera, r))
    }
  }

  # --- 3. Resumen de «Por territorio» -----------------------------------------
  ETIQ <- c(ALTO = "Alto", MEDIO = "Medio", "MEDIO-BAJO" = "Medio-Bajo", INSUFICIENTE = "Insuficiente")
  terr <- tabla(p$terr, c("tipo", "cod", "nivel", "nom", "p1", "p2", "p3"))
  for (i in seq_len(nrow(terr))) {
    x <- terr[i, ]
    yo <- d[d$nivel == x$nivel & propios(x$tipo, x$cod), ]
    nt <- nrow(yo); nv <- NIVEL[[x$nivel]]
    donde <- sprintf("Por territorio, %s %s, %s", x$tipo, x$cod, x$nivel)
    sujeto <- paste0(c(slep = "El SLEP ", comuna = "La comuna de ", region = "La regi\u{00F3}n de ")[[x$tipo]], x$nom)
    if (nt == 0) {
      igual(donde, x$p1, paste0(sujeto, " no tiene establecimientos con ", nv, " categorizados en el a\u{00F1}o ", anio, "."))
      igual(donde, paste0(x$p2, x$p3), "")
      next
    }
    s1 <- if (nt == 1) "" else "s"
    igual(donde, x$p1, paste0(sujeto, " tiene ", miles(nt), " establecimiento", s1, " con ", nv, " categorizado", s1,
                              " en el a\u{00F1}o ", anio, ", el m\u{00E1}s reciente disponible."))
    n <- vapply(names(ETIQ), \(q) sum(yo$categoria == q), 0L); n <- n[n > 0]
    igual(donde, x$p2, if (length(n) == 1) {
      paste0(if (nt == 1) "Est\u{00E1}" else "Todos est\u{00E1}n", " en desempe\u{00F1}o ", ETIQ[[names(n)]], ".")
    } else {
      paste0("De ellos, ", y_lista(sprintf("un %s est\u{00E1} en %s", vapply(n, pct, "", n = nt), ETIQ[names(n)])), ".")
    })
    m_alta <- sum(yo$mat[yo$categoria %in% c("ALTO", "MEDIO")]); m_ins <- sum(yo$mat[yo$insuf]); m_tot <- sum(yo$mat)
    asiste <- function(m) if (m == 1) " asiste" else " asisten"
    est <- function(m) paste0(miles(m), if (m == 1) " estudiante" else " estudiantes", asiste(m), " a un establecimiento en ")
    alta <- if (m_alta > 0) paste0(est(m_alta), paste(c("Medio", "Alto")[c("MEDIO", "ALTO") %in% names(n)], collapse = " o "),
                                   " (", pct(m_alta, m_tot), " de la matr\u{00ED}cula del nivel)")
    ins <- if (m_ins > 0) if (m_alta > 0) paste0(miles(m_ins), asiste(m_ins), " a uno en Insuficiente (", pct(m_ins, m_tot), ")")
      else paste0(est(m_ins), "Insuficiente (", pct(m_ins, m_tot), " de la matr\u{00ED}cula del nivel)")
    partes <- c(alta, ins)
    igual(donde, x$p3, if (length(partes) == 0) "" else
      paste0("Seg\u{00FA}n la matr\u{00ED}cula de ", max(mat$anio), ", ", paste(partes, collapse = " y "), "."))
  }

  # --- 4. Escritura -----------------------------------------------------------
  textos <- unique(c(comp$p1, comp$p2, terr$p1, terr$p2, terr$p3, unlist(p$otros), p$ui$estado0, p$ui$estado1))
  textos <- textos[nzchar(textos)]
  fijos <- unlist(p$fijos)
  VETADO <- c(`porcentaje con espacio` = "[0-9] %", `punto medio` = "\u{00B7}", raya = "\u{2014}",
              `expresion vetada` = "peor situaci|malos resultados|elimina el contexto")
  MALO <- c(VETADO, hueco = "undefined|NaN|null|\\[object|\\(\\)", puntuacion = "  | [,.;]|[,;]\\.|,,|\\.\\.",
            ranking = "ranking",
            mayusculas = "(?<![A-Z\u{00C0}-\u{00DC}])(?!SLEP)[A-Z\u{00C0}-\u{00DC}]{4,}")
  revisar <- function(textos, reglas, que) for (m in names(reglas)) {
    mal <- grep(reglas[[m]], textos, value = TRUE, perl = TRUE)
    if (length(mal) > 0) falla("Escritura, %s (%s) en %d; el primero: %s", que, m, length(mal), substr(mal[1], 1, 300))
  }
  revisar(textos, MALO, "textos generados")
  revisar(fijos, VETADO, "textos fijos")

  # --- 5. La pagina en uso ----------------------------------------------------
  u <- p$ui
  pagados <- unique(as.character(cat_todo$rbd[cat_todo$cod_depe2 == 3]))
  com0 <- unlist(u$com0); com1 <- unlist(u$com1)
  chequeos <- c(
    "son cinco dependencias" = length(u$chips) == 5L,
    "parte con todas" = u$inicio == 5L && grepl("incluye todos los establecimientos", u$estado0, fixed = TRUE),
    "un clic quita, y el estado lo dice" = grepl("deja fuera los establecimientos particulares pagados", u$estado1, fixed = TRUE),
    "el resumen tambien lo dice" = grepl("sin contar los particulares pagados", u$panel1, fixed = TRUE),
    "en un SLEP la lista no cambia" = u$filas0 > 0 && u$filas0 == u$filas1,
    "la ultima no se apaga" = u$final == 1L && u$bloqueadas == 1L,
    "Incluir todas vuelve al inicio" = u$vuelta == 5L && identical(u$estado0, u$estado2),
    "la comuna elegida es la que se ve" = u$comuna == "Vi\u{00F1}a del Mar" && any(com0 %in% pagados),
    "en una comuna el filtro cambia la lista" = length(com1) > 0 && setequal(com1, setdiff(com0, pagados)),
    "en una comuna lo dicen el estado y la cifra principal" =
      grepl("La lista y la comparaci\u{00F3}n", u$com_estado, fixed = TRUE) &&
      grepl(paste0("En ", anio, ", sin contar los particulares pagados, "), u$com_p1, fixed = TRUE),
    "se leyeron la comparacion con tres territorios y una tarjeta abierta" = u$columnas == 3L && u$detalle > 0,
    "Por territorio avisa que hay un filtro" =
      startsWith(u$terr0, "La comuna de") && startsWith(u$terr1, "Con los filtros elegidos, la comuna de")
  )
  # --- 6. «Medio-Bajo provisorio» ---------------------------------------------
  con_comuna <- as.character(cat_todo$cod_com_rbd) %in% terr$cod[terr$tipo == "comuna"]
  esperado <- cat_todo[cat_todo$provisorio & con_comuna, ]
  prov <- tabla(p$prov, c("rbd", "nivel", "anio", "vigente"))
  if (nrow(prov) == 0 || !setequal(paste(prov$rbd, prov$nivel, prov$anio), paste(esperado$rbd, esperado$nivel, esperado$anio)) ||
      sum(prov$vigente == "1") != sum(esperado$anio == anio)) {
    falla("Provisorios: la pagina marca %d y el parquet %d.", nrow(prov), nrow(esperado))
  }
  antes <- max(cat_todo$anio[cat_todo$anio < anio])
  con_antes <- cat_todo[cat_todo$anio == antes & cat_todo$categoria != "s/i" & !cat_todo$provisorio, ]
  previa <- tabla(p$previa, c("cod", "nivel", "texto"))
  for (i in seq_len(nrow(previa))) {
    x <- previa[i, ]
    yo <- d[d$insuf & d$nivel == x$nivel & as.character(d$cod_reg_rbd) == x$cod, ]
    k <- sum(!paste(yo$rbd, yo$nivel) %in% paste(con_antes$rbd, con_antes$nivel))
    igual(sprintf("Sin evaluacion anterior, region %s, %s", x$cod, x$nivel), x$texto, if (k == 0) "" else
      sprintf("De los que en %d est\u{00E1}n en Insuficiente, %s %s un resultado en la evaluaci\u{00F3}n anterior (%d), as\u{00ED} que no se puede saber si %s",
              anio, paste0(miles(k), if (k == 1) " establecimiento" else " establecimientos"),
              if (k == 1) "no ten\u{00ED}a" else "no ten\u{00ED}an", antes, if (k == 1) "cambi\u{00F3}." else "cambiaron."))
  }
  en_region <- esperado$rbd[esperado$anio == anio & esperado$nivel == "media" & as.character(esperado$cod_reg_rbd) == "5"]
  marcas <- tabla(u$marcas, c("rbd", "texto"))
  if (u$region != "Valpara\u{00ED}so" || length(en_region) == 0 || !setequal(marcas$rbd, en_region) ||
      !all(marcas$texto == "Medio-Bajo provisorio: la Agencia lo considera nuevo en Educaci\u{00F3}n Media")) {
    falla("Provisorios: las tarjetas de la region marcan %d y se esperaban %d.", nrow(marcas), length(en_region))
  }

  # --- 7. Tarjetas, tabla y CSV -----------------------------------------------
  source(here::here("10_utils", "10_configuracion.R"), local = TRUE)
  source(here::here("10_utils", "10_alertas.R"), local = TRUE)
  al_todo <- alertas_de_cortes(cat_todo, slep)
  al_todo <- al_todo[!is.na(al_todo$alerta) | !is.na(al_todo$avance), ]
  vigente <- cat_todo[cat_todo$anio == anio, ]
  al_todo$cat <- ETIQ[vigente$categoria[match(paste(al_todo$rbd, al_todo$nivel), paste(vigente$rbd, vigente$nivel))]]
  TIPOS <- list(  # clave: singular, plural y texto de la tarjeta
    salio_insuficiente = c("Sali\u{00F3} de Insuficiente", "Salieron de Insuficiente",
                           "Insuficiente en la evaluaci\u{00F3}n anterior y una categor\u{00ED}a superior en %d"),
    mejor_categoria = c("Alcanz\u{00F3} su mejor categor\u{00ED}a", "Alcanzaron su mejor categor\u{00ED}a",
                        "En %d, una categor\u{00ED}a m\u{00E1}s alta que en todas sus evaluaciones anteriores, si tiene 3 o m\u{00E1}s"),
    ascenso_sostenido = c("Ascenso sostenido", "Ascensos sostenidos", "Dos subidas seguidas, o una de dos pelda\u{00F1}os, hasta %d"),
    alto_sostenido = c("Alto sostenido", "Altos sostenidos", "Alto en %d y en la evaluaci\u{00F3}n anterior"),
    critica = c("Prioridad cr\u{00ED}tica", "Prioridad cr\u{00ED}tica",
                "Insuficiente en %d, o sin categor\u{00ED}a despu\u{00E9}s de 4 o m\u{00E1}s evaluaciones seguidas en Insuficiente"),
    alta = c("Prioridad alta", "Prioridad alta", "Sin categor\u{00ED}a en %d despu\u{00E9}s de 2 o 3 evaluaciones seguidas en Insuficiente"),
    seguimiento = c("Seguimiento", "Seguimiento", paste("Descenso sostenido sin llegar a Insuficiente, o sigue en Medio-Bajo sin haberlo superado nunca,",
                                                        "si tiene 3 o m\u{00E1}s evaluaciones anteriores"))
  )
  ALERTA <- c(seguidas = "Insuficiente sostenido", sin_categoria = "Sin categor\u{00ED}a tras Insuficiente sostenido",
              recaida = "Reca\u{00ED}da en Insuficiente", primer_descenso = "Primer descenso a Insuficiente",
              descenso_sostenido = "Descenso sostenido", sin_superar_medio_bajo = "Nunca ha superado Medio-Bajo")
  PRIO <- c(critica = "Cr\u{00ED}tica", alta = "Alta", seguimiento = "Seguimiento")
  PELD <- c("un pelda\u{00F1}o", "dos pelda\u{00F1}os", "tres pelda\u{00F1}os")
  detalle <- function(z) {
    inter <- if (z$interrupcion) " con interrupci\u{00F3}n" else ""
    baja <- function() sprintf("baja %s en %d", PELD[z$peldanos], anio)
    if (is.na(z$alerta)) switch(z$avance,
      salio_insuficiente = sprintf("sube a %s en %d", z$cat, anio),
      mejor_categoria = sprintf("sube a %s, la m\u{00E1}s alta de sus %d evaluaciones", z$cat, z$ev),
      ascenso_sostenido = if (z$subida >= 2) sprintf("sube %s en %d", PELD[z$subida], anio) else sprintf("segunda subida seguida en %d", anio),
      alto_sostenido = sprintf("Alto en %d y en la evaluaci\u{00F3}n anterior", anio)
    ) else switch(z$alerta,
      seguidas = paste0(z$seg, " evaluaciones seguidas", inter, if (z$seg >= 4) ", m\u{00E1}xima gravedad"),
      sin_categoria = sprintf("%d evaluaciones seguidas en Insuficiente%s, sin categor\u{00ED}a en %d", z$seg, inter, anio),
      recaida = if (z$peldanos >= 2) baja() else "vuelve a Insuficiente",
      primer_descenso = if (is.na(z$peldanos)) "Insuficiente en su primera evaluaci\u{00F3}n" else baja(),
      descenso_sostenido = if (z$peldanos >= 2) baja() else sprintf("segunda baja seguida en %d", anio),
      sin_superar_medio_bajo = sprintf("%s en sus %d evaluaciones", if (z$tot > 0) "Medio-Bajo o Insuficiente" else "Medio-Bajo", z$ev)
    )
  }
  LISTAS <- list("Costa Central" = slep$rbd[slep$nombre_slep == "Costa Central"],
                 "Region Metropolitana" = vigente$rbd[as.character(vigente$cod_reg_rbd) == "13"])
  filas_vistas <- 0L
  for (l in seq_along(LISTAS)) {
    donde <- names(LISTAS)[l]
    al <- al_todo[al_todo$rbd %in% as.character(LISTAS[[l]]), ]
    tarjetas <- tabla(u$listas[[l]]$tarjetas, c("n", "titulo", "texto"))
    if (nrow(tarjetas) != length(TIPOS)) falla("%s: hay %d tarjetas y se esperaban %d.", donde, nrow(tarjetas), length(TIPOS))
    for (i in seq_along(TIPOS)) {
      n <- sum(al$avance %in% names(TIPOS)[i] | al$prioridad %in% names(TIPOS)[i])
      t <- TIPOS[[i]]
      igual(paste("Tarjeta,", donde), paste(tarjetas$n[i], tarjetas$titulo[i], tarjetas$texto[i], sep = " / "),
            paste(miles(n), if (n == 1) t[1] else t[2], gsub("%d", anio, t[3], fixed = TRUE), sep = " / "))
    }
    ui_l <- tabla(u$listas[[l]]$tabla, c("rbd", "nivel", "prioridad", "tipo", "detalle", "seg", "tot"))
    al$niv <- c(basica = "B\u{00E1}sica", media = "Media")[al$nivel]
    al$tipo <- ifelse(is.na(al$alerta), vapply(TIPOS, `[`, "", 1)[al$avance], ALERTA[al$alerta])
    al$prio <- ifelse(is.na(al$alerta), "Avance", PRIO[al$prioridad])
    al$det <- vapply(seq_len(nrow(al)), \(i) detalle(al[i, ]), "")
    debe <- paste(al$rbd, al$niv, al$prio, al$tipo, al$det, al$seg, al$tot, sep = " / ")
    tiene <- do.call(paste, c(ui_l, sep = " / "))
    raras <- c(setdiff(tiene, debe), setdiff(debe, tiene))
    if (length(debe) != length(tiene) || length(raras) > 0) falla("Tabla de %s: %d filas no calzan; la primera: %s.", donde, length(raras), raras[1])
    # El orden: avances y despues alertas por prioridad; dentro, tipo, seguidas y total.
    z <- al[match(tiene, debe), ]
    clave <- cbind(match(z$prio, c("Avance", PRIO)), ifelse(is.na(z$alerta), match(z$avance, names(TIPOS)), match(z$alerta, names(ALERTA))),
                   -z$seg, -z$tot)
    if (is.unsorted(do.call(order, as.data.frame(clave)))) falla("Tabla de %s: las filas no siguen el orden de prioridad.", donde)
    # El CSV trae las mismas filas, en el mismo orden.
    hoja <- strsplit(sub("^\u{FEFF}", "", unlist(u$listas[[l]]$csv)), ";", fixed = TRUE)
    CAB <- c("rbd", "establecimiento", "comuna", "nivel", "prioridad", "avance_o_alerta", "detalle",
             "seguidas_en_insuficiente", "total_en_insuficiente", "evaluaciones", "trayectoria")
    niv_csv <- unname(NIVEL[z$nivel])
    csv <- vapply(hoja[-1], \(f) paste(f[c(1, 4:10)], collapse = " / "), "")
    if (!identical(hoja[[1]], CAB) || !identical(csv, paste(z$rbd, niv_csv, z$prio, z$tipo, z$det, z$seg, z$tot, z$ev, sep = " / "))) {
      falla("CSV de %s: no trae las mismas filas que la tabla.", donde)
    }
    filas_vistas <- filas_vistas + nrow(al)
  }
  if (!setequal(unique(al$alerta[!is.na(al$alerta)]), names(ALERTA)) || !any(al$interrupcion)) {
    falla("La Region Metropolitana ya no tiene todos los tipos de alerta: elige otra region para la prueba.")
  }
  nota <- gsub("\\s+", " ", paste(fijos, collapse = " "))
  for (x in c("Cr\u{00ED}tica: todo establecimiento en Insuficiente en el a\u{00F1}o vigente, o sin categor\u{00ED}a despu\u{00E9}s de 4 o m\u{00E1}s evaluaciones seguidas en Insuficiente.",
              "quienes ven\u{00ED}an de Medio-Bajo sin haberlo superado antes pasaron a Insuficiente con m\u{00E1}s frecuencia que quienes s\u{00ED} lo hab\u{00ED}an superado",
              "Alta: sin categor\u{00ED}a despu\u{00E9}s de 2 o 3 seguidas.",
              paste("o nunca ha superado Medio-Bajo (est\u{00E1} en Medio-Bajo en el a\u{00F1}o vigente y en la evaluaci\u{00F3}n anterior, y en ninguna",
                    "de sus evaluaciones estuvo en Medio o en Alto, si tiene 3 o m\u{00E1}s anteriores)"),
              "alcanz\u{00F3} su mejor categor\u{00ED}a (m\u{00E1}s alta que en todas sus evaluaciones anteriores, si tiene 3 o m\u{00E1}s)")) {
    if (!grepl(x, nota, fixed = TRUE)) falla("La nota metodologica no dice: %s", x)
  }

  # --- 8. Las franjas en peldanios --------------------------------------------
  ORDEN <- c("ALTO", "MEDIO", "MEDIO-BAJO", "INSUFICIENTE")
  ley <- tabla(u$leyenda, c("nombre", "color", "x"))
  for (l in c(list(ley), lapply(u$listas, \(x) tabla(x$leyenda, c("nombre", "color", "x"))))) {
    l <- l[order(as.numeric(l$x)), ]
    if (!identical(l$nombre, c(unname(ETIQ[ORDEN]), "Sin categor\u{00ED}a")) || !identical(l$color, ley$color)) {
      falla("Leyenda: no va de Alto a Insuficiente con los mismos colores (%s).", paste(l$nombre, collapse = ", "))
    }
  }
  canales <- function(x) as.numeric(regmatches(x, gregexpr("[0-9]+", x))[[1]])[1:3]
  luz <- function(x) {
    v <- canales(x) / 255
    sum(c(0.2126, 0.7152, 0.0722) * ifelse(v <= 0.03928, v / 12.92, ((v + 0.055) / 1.055)^2.4))
  }
  con_blanco <- function(x) 1.05 / (luz(x) + 0.05)
  marcas_c <- vapply(ley$color[1:4], con_blanco, 0)
  cab <- tabla(u$cabeceras, c("nombre", "color"))
  if (length(unique(ley$color[1:4])) != 4 || any(marcas_c < 3)) falla("Leyenda: un color no llega a 3:1 sobre blanco (minimo %.2f).", min(marcas_c))
  if (nrow(cab) != 4 || any(vapply(cab$color, con_blanco, 0) < 4.5)) falla("Cabeceras: el texto blanco no llega a 4,5:1.")
  cercano <- vapply(cab$color, \(x) ley$nombre[which.min(vapply(ley$color[1:4], \(z) sum((canales(x) - canales(z))^2), 0))], "")
  if (!identical(unname(cercano), cab$nombre)) falla("Cabeceras: una lleva el color de otra categoria (%s).", paste(cercano, collapse = ", "))
  for (x in list(u$puntos, u$cuadros)) {
    x <- tabla(x, c("nombre", "color"))
    if (nrow(x) == 0 || !identical(x$color, ley$color[match(sub(" provisorio", "", x$nombre), ley$nombre)])) {
      falla("Un cuadro de color no es el de su categoria (%s).", paste(x$nombre, collapse = ", "))
    }
  }
  # El mapa de calor: el numero, que es el texto mas claro, se lee sobre cada celda.
  calor <- vapply(u$calor, \(x) {
    v <- as.numeric(regmatches(x[[1]], gregexpr("[0-9.]+", x[[1]]))[[1]])
    alfa <- if (length(v) == 4) v[4] else 1
    mezcla <- sprintf("%d %d %d", round(255 + alfa * (v[1] - 255)), round(255 + alfa * (v[2] - 255)), round(255 + alfa * (v[3] - 255)))
    (luz(mezcla) + 0.05) / (luz(x[[2]]) + 0.05)
  }, 0)
  if (length(calor) == 0 || min(calor) < 4.5) falla("Mapa de calor: un texto queda en %.2f:1 sobre su celda.", min(calor))
  cabe <- tabla(u$titulo, c("linea", "x"))
  if (abs(diff(as.numeric(cabe$linea))) > 0.5 || is.unsorted(as.numeric(cabe$x), strictly = TRUE)) {
    falla("Por territorio: la leyenda no va a la derecha del titulo y en su misma linea.")
  }
  if (length(arg) == 0) {
    tray <- paste(readLines(here::here("docs", "trayectorias.html"), warn = FALSE, encoding = "UTF-8"), collapse = "\n")
    hexa <- vapply(ley$color[1:4], \(x) sprintf("#%02X%02X%02X", canales(x)[1], canales(x)[2], canales(x)[3]), "")
    for (i in 1:4) if (!grepl(paste0(c("--alto:", "--med:", "--mb:", "--ins:")[i], hexa[i], ";"), tray, fixed = TRUE)) {
      falla("trayectorias.html no usa el mismo color para %s.", ley$nombre[i])
    }
  }
  for (l in u$listas) {
    y <- unlist(l$lineas); x <- unlist(l$izquierda)
    if (diff(range(y)) > 0.5) falla("El estado, la leyenda y la descarga no comparten linea (%.1f px de diferencia).", diff(range(y)))
    if (is.unsorted(x, strictly = TRUE)) falla("La leyenda no va entre el estado y la descarga.")
  }
  if (u$cortadas > 0) falla("Franjas: %d tarjetas las cortan en una pantalla mediana.", u$cortadas)
  serie_de <- split(cat_todo[, c("anio", "categoria", "provisorio")], paste(cat_todo$rbd, c(basica = "B\u{00E1}sica", media = "Media")[cat_todo$nivel]))
  franja_vista <- 0L
  for (g in list(u$listas[[1]]$franjas, u$listas[[2]]$franjas, u$franjas)) {
    fr <- tabla(g, c("rbd", "nivel", "anios", "vigente", "mal"))
    if (nrow(fr) == 0) falla("Franjas: no hay establecimientos que revisar.")
    for (i in seq_len(nrow(fr))) {
      quien <- paste(fr$rbd[i], fr$nivel[i])
      e <- serie_de[[quien]]
      if (nzchar(fr$mal[i])) falla("Franjas de %s: %s.", quien, fr$mal[i])
      v <- do.call(rbind, strsplit(strsplit(fr$anios[i], ";", fixed = TRUE)[[1]], "|", fixed = TRUE))
      if (!all(e$anio %in% v[, 1])) falla("Franjas de %s: falta un anio (%s).", quien, fr$anios[i])
      # Un anio que la pagina muestra y el parquet no trae es un anio sin medicion: sin categoria.
      e <- e[match(v[, 1], e$anio), ]
      e$anio <- as.integer(v[, 1])
      if (is.unsorted(e$anio, strictly = TRUE)) falla("Franjas de %s: los anios no van en orden.", quien)
      n <- match(e$categoria, ORDEN)
      debe <- cbind(as.character(e$anio), ifelse(is.na(n), "si", "4"), ifelse(is.na(n), "", n), ifelse(is.na(n), "", ley$color[n]))
      if (!identical(unname(v[, 1:4, drop = FALSE]), unname(debe))) {
        falla("Franjas de %s: la pagina muestra %s.", quien, fr$anios[i])
      }
      dice <- paste0(e$anio, ": ", ifelse(is.na(n), "Sin categor\u{00ED}a", ETIQ[e$categoria]))
      if (!all(startsWith(v[, 6], dice) & grepl("^( provisorio)?([.,]| \\(|$)", substring(v[, 6], nchar(dice) + 1)))) {
        falla("Franjas de %s: el nombre de un anio no dice su categoria (%s).", quien, paste(v[, 6], collapse = " / "))
      }
      ancho <- as.numeric(v[, 5]); es <- e$anio == anio
      if (!identical(ancho, ifelse(es, 44, 34))) {
        falla("Franjas de %s: los anchos son %s.", quien, paste(ancho, collapse = ", "))
      }
      igual(paste("Categoria vigente de", quien), fr$vigente[i],
            if (!any(es)) "" else if (is.na(n[es])) "Sin categor\u{00ED}a" else paste0(ETIQ[[e$categoria[es]]], if (isTRUE(e$provisorio[es])) " provisorio"))
      franja_vista <- franja_vista + nrow(e)
    }
  }

  if (!all(chequeos)) falla("Filtro: falla «%s».", names(chequeos)[!chequeos][1])

  cat(sprintf("=== RESUMENES OK: %d referencias, %d comparaciones, %d resumenes por territorio y %d textos; %d comprobaciones de uso; %d provisorios marcados; %d filas de avances y alertas; %d franjas ===\n",
              nrow(ref), nrow(comp), nrow(terr), length(textos) + length(fijos), length(chequeos), nrow(prov), filas_vistas, franja_vista))
})
