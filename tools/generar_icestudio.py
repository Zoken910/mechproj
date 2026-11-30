#!/usr/bin/env python3
"""Paso 11.1: arma el diagrama de Icestudio a partir del Verilog del repo (el .v manda).

    python tools/generar_icestudio.py                       # escribe icestudio/bloques/*.ice y sistema.ice
    python tools/generar_icestudio.py --verilog salida.v    # ademas el Verilog del diagrama, para revisarlo

Que escribe:
  icestudio/bloques/<modulo>.ice  un bloque por cada modulo que usa el top, con el codigo de
                                  rtl/blocks/<modulo>.v y una constante por parametro
  icestudio/sistema.ice           el sistema, conectado igual que rtl/top_template.v con la cadena de
                                  ejemplos/velocidad.json (la demo del PID). Los assign del top son
                                  bloques de codigo chicos ("salidas", "trama SPI", ...)
Detalles:
  - Icestudio escribe el mismo la cabecera de cada bloque de codigo (input/output sin 'reg'): por eso
    cada salida 'reg' del .v queda adentro como <nombre>_q + assign. Los submodulos (el codigo del
    profe y el sigma-delta) van al final del bloque que los usa.
  - Si el .ice ya existe, se conservan las posiciones y tamanos de lo que moviste en Icestudio.
  - Si cambias un bloque de rtl/blocks/, vuelve a correr esto. Si cambias como se conecta el top
    (rtl/top_template.v), cambia tambien la funcion sistema() de abajo.
  - tools/correr_pruebas.py --sintesis sintetiza el Verilog del diagrama ("sintesis icestudio"): tiene
    que dar lo mismo que "sintesis velocidad.json"; si no, el dibujo no es el circuito de verdad.
  - La placa del proyecto de Icestudio es la Alhambra II porque la CMOD A7 no esta en Icestudio. Es el
    dibujo para el profe: la FPGA se sigue compilando con build.sh o hacer_bit.py.
Solo usa la biblioteca estandar.
"""
import argparse
import hashlib
import json
import re
import sys
import uuid
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
BLOQUES = RAIZ / "rtl" / "blocks"
DESTINO = RAIZ / "icestudio"
NS = uuid.UUID("5d0c8f4e-1b7a-4e5b-9c3d-7a2f1e6b8c90")     # ids fijos: el mismo .ice si nada cambio
PLACA = "alhambra-ii"
AUTOR = "Mechproj"
# los modulos que usa el top (un bloque cada uno) y los submodulos que van dentro de su bloque
MODULOS = ["uart_rx", "uart_tx", "uart_parser", "registros", "adc_ad7606", "dac_pmodda2", "sigma_delta",
           "spi_stream", "filtro_media", "control_pid", "sig_gen", "combinar"]
SUBMODULOS = {"sigma_delta": ["v_fpga_fpt2p16_2o_sdm"], "combinar": ["signalcombiner"],
              "sig_gen": ["signalgenerator", "urandgenerator"]}
AJUSTES = {"version": 1,
           "tools": {"verify": {"override": False, "relaxRealToInt": False, "relaxIoPrimitives": False,
                                "allowLogicLoops": False, "verilatorFlags": ""},
                     "build": {"override": False, "yosysFlags": "", "nextpnrFlags": ""},
                     "upload": {"override": False}}}


def uid(*partes):
    return str(uuid.uuid5(NS, "/".join(partes)))


# ------------------------------------------------------------------ leer los .v

def sin_comentarios(texto):
    """El mismo texto con los comentarios cambiados por espacios (las posiciones no cambian)."""
    salida, i, n = list(texto), 0, len(texto)
    while i < n:
        if texto.startswith("//", i):
            j = texto.find("\n", i)
            j = n if j < 0 else j
        elif texto.startswith("/*", i):
            j = texto.find("*/", i + 2)
            j = n if j < 0 else j + 2
        else:
            i += 1
            continue
        for k in range(i, j):
            if salida[k] != "\n":
                salida[k] = " "
        i = j
    return "".join(salida)


def cierre(texto, i):
    """texto[i] es '(': devuelve donde se cierra."""
    nivel = 0
    for j in range(i, len(texto)):
        nivel += {"(": 1, ")": -1}.get(texto[j], 0)
        if nivel == 0:
            return j
    raise SystemExit("ERROR: parentesis sin cerrar en una cabecera")


def partir(lista):
    """Separa por las comas que no estan dentro de (), [] o {}."""
    partes, nivel, actual = [], 0, ""
    for c in lista:
        nivel += {"(": 1, "[": 1, "{": 1, ")": -1, "]": -1, "}": -1}.get(c, 0)
        if c == "," and nivel == 0:
            partes.append(actual)
            actual = ""
        else:
            actual += c
    return [p.strip() for p in partes + [actual] if p.strip()]


def numero(expr, valores):
    return int(eval(expr, {"__builtins__": {}}, dict(valores)))      # 12, 1200, 16*PALABRAS-1, ...


def leer_modulo(nombre):
    """Parametros, puertos y cuerpo de rtl/blocks/<nombre>.v."""
    texto = (BLOQUES / f"{nombre}.v").read_text(encoding="utf-8").replace("\r\n", "\n")
    limpio = sin_comentarios(texto)
    m = re.search(r"\bmodule\s+(\w+)\s*", limpio)
    if not m or m.group(1) != nombre:
        raise SystemExit(f"ERROR: rtl/blocks/{nombre}.v no define el modulo {nombre}")
    i, params, valores = m.end(), [], {}
    if limpio[i] == "#":
        a = limpio.index("(", i)
        b = cierre(limpio, a)
        for p in partir(limpio[a + 1:b]):
            pm = re.fullmatch(r"(?:parameter\s+)?(\w+)\s*=\s*(.+)", p, re.S)
            params.append((pm.group(1), " ".join(pm.group(2).split())))
            valores[pm.group(1)] = numero(params[-1][1], valores)
        i = b + 1
    a = limpio.index("(", i)
    b = cierre(limpio, a)
    puertos, direc, es_reg, signo, rango = [], None, False, False, None
    for p in partir(limpio[a + 1:b]):
        pm = re.fullmatch(r"(?:(input|output|inout)\s+)?(?:(wire|reg)\s+)?(signed\s+)?(?:\[([^\]]+)\]\s*)?"
                          r"(\w+)\s*(?:=\s*(.+))?", p, re.S)
        if pm is None:
            raise SystemExit(f"ERROR: no entiendo el puerto '{p}' de {nombre}.v")
        if pm.group(1):                       # declaracion nueva (si no, sigue la anterior: kp, ki, kd)
            direc, es_reg, signo, rango = pm.group(1), pm.group(2) == "reg", bool(pm.group(3)), pm.group(4)
        if signo or direc == "inout":
            raise SystemExit(f"ERROR: {nombre}.{pm.group(5)}: un bloque de Icestudio no tiene puertos signed ni inout")
        ancho = 1
        if rango:
            hi, lo = (numero(x, valores) for x in rango.split(":"))
            ancho = hi - lo + 1
        puertos.append({"dir": direc, "reg": es_reg, "rango": rango, "ancho": ancho, "nombre": pm.group(5),
                        "inicial": " ".join(pm.group(6).split()) if pm.group(6) else None})
    cuerpo = texto[limpio.index(";", b) + 1:limpio.rindex("endmodule")]
    comentario = [l[2:].strip() for l in texto[:m.start()].splitlines() if l.startswith("//")]
    return {"nombre": nombre, "params": params, "puertos": puertos, "cuerpo": cuerpo,
            "descripcion": comentario[0] if comentario else nombre}


def codigo_icestudio(mod):
    """El cuerpo del .v como lo quiere un bloque de codigo de Icestudio (Icestudio pone la cabecera)."""
    nom = mod["nombre"]
    lineas = [f"// Copia de rtl/blocks/{nom}.v: el .v manda (si cambia, correr tools/generar_icestudio.py)"]
    cuerpo = mod["cuerpo"]
    for p in mod["puertos"]:
        if p["dir"] == "output" and p["reg"]:            # Icestudio declara las salidas como wire
            if re.search(rf"\b{p['nombre']}_q\b", mod["cuerpo"]):
                raise SystemExit(f"ERROR: {nom}.v ya usa el nombre {p['nombre']}_q")
            rango = f"[{p['rango']}] " if p["rango"] else ""
            inicial = f" = {p['inicial']}" if p["inicial"] else ""
            lineas += [f"reg {rango}{p['nombre']}_q{inicial};", f"assign {p['nombre']} = {p['nombre']}_q;"]
            cuerpo = re.sub(rf"(?<![.\w]){p['nombre']}\b", p["nombre"] + "_q", cuerpo)
    codigo = "\n".join(lineas) + "\n" + cuerpo.strip("\n")
    subs = SUBMODULOS.get(nom, [])
    if subs:
        codigo += "\nendmodule   // cierra este bloque; los submodulos que usa van despues\n"
        for k, s in enumerate(subs):
            t = (BLOQUES / f"{s}.v").read_text(encoding="utf-8").replace("\r\n", "\n").strip()
            if k == len(subs) - 1:                          # el ultimo endmodule lo pone Icestudio
                t = t[:t.rindex("endmodule")].rstrip()
            codigo += f"\n// ---- submodulo: rtl/blocks/{s}.v ----\n{t}\n"
    return codigo.rstrip()


# ------------------------------------------------------------------ piezas de un .ice

def pines(ancho):
    return [{"index": str(i), "name": "NULL", "value": "NULL"} for i in range(ancho - 1, -1, -1)]


def dato_entrada(nombre, ancho):
    d = {"name": nombre}
    if ancho > 1:
        d["range"] = f"[{ancho - 1}:0]"
    d.update({"pins": pines(ancho), "virtual": True, "clock": False, "isParametric": False})
    return d


def dato_salida(nombre, ancho):
    d = {"name": nombre}
    if ancho > 1:
        d["range"] = f"[{ancho - 1}:0]"
    d.update({"pins": pines(ancho), "virtual": True})
    return d


def puerto_codigo(nombre, ancho):
    return {"name": nombre, **({"range": f"[{ancho - 1}:0]", "size": ancho} if ancho > 1 else {})}


def cable(origen, puerto_o, destino, puerto_d, ancho=1):
    c = {"source": {"block": origen, "port": puerto_o}, "target": {"block": destino, "port": puerto_d}}
    if ancho > 1:
        c["size"] = ancho
    return c


def bloque_ice(mod):
    """Un bloque de Icestudio: entradas a la izquierda, el codigo al medio, salidas a la derecha y una
    constante por parametro (con el valor de la cabecera del .v)."""
    nom = mod["nombre"]
    ent = [p for p in mod["puertos"] if p["dir"] == "input"]
    sal = [p for p in mod["puertos"] if p["dir"] == "output"]
    codigo_id = uid(nom, "codigo")
    blocks, wires = [], []
    for k, p in enumerate(ent):
        bid = uid(nom, "in", p["nombre"])
        blocks.append({"id": bid, "type": "basic.input", "data": dato_entrada(p["nombre"], p["ancho"]),
                       "position": {"x": 0, "y": 64 * k}})
        wires.append(cable(bid, "out", codigo_id, p["nombre"], p["ancho"]))
    for k, p in enumerate(sal):
        bid = uid(nom, "out", p["nombre"])
        blocks.append({"id": bid, "type": "basic.output", "data": dato_salida(p["nombre"], p["ancho"]),
                       "position": {"x": 1088, "y": 64 * k}})
        wires.append(cable(codigo_id, p["nombre"], bid, "in", p["ancho"]))
    for k, (pn, pv) in enumerate(mod["params"]):
        bid = uid(nom, "param", pn)
        blocks.append({"id": bid, "type": "basic.constant", "data": {"name": pn, "value": pv, "local": False},
                       "position": {"x": 296 + 160 * k, "y": -168}})
        wires.append({"source": {"block": bid, "port": "constant-out"}, "target": {"block": codigo_id, "port": pn}})
    blocks.append({"id": codigo_id, "type": "basic.code",
                   "data": {"ports": {"in": [puerto_codigo(p["nombre"], p["ancho"]) for p in ent],
                                      "out": [puerto_codigo(p["nombre"], p["ancho"]) for p in sal]},
                            "params": [{"name": pn} for pn, _ in mod["params"]],
                            "code": codigo_icestudio(mod)},
                   "position": {"x": 256, "y": 0},
                   "size": {"width": 736, "height": max(64 * max(len(ent), len(sal)), 448)}})
    return {"version": "1.2",
            "package": {"name": nom, "version": "1.0", "description": mod["descripcion"], "author": AUTOR,
                        "image": ""},
            "design": {"board": PLACA, "graph": {"blocks": blocks, "wires": wires}},
            "dependencies": {}, "settings": AJUSTES}


def como_dependencia(proyecto):
    """Un bloque usado dentro de otro proyecto (asi lo guarda Icestudio): la clave es un sha1."""
    dep = {"package": proyecto["package"], "design": {"graph": proyecto["design"]["graph"]}}
    texto = (json.dumps(dep["package"], separators=(",", ":"), ensure_ascii=False) +
             json.dumps(dep["design"], separators=(",", ":"), ensure_ascii=False))
    return hashlib.sha1(texto.encode("utf-8")).hexdigest(), dep


def conservar_posiciones(proyecto, archivo):
    """Si el .ice ya existe, deja los bloques donde los pusiste en Icestudio (los ids no cambian)."""
    try:
        viejo = json.loads(archivo.read_text(encoding="utf-8"))["design"]["graph"]
    except (OSError, ValueError, KeyError):
        return proyecto
    antes = {b["id"]: b for b in viejo.get("blocks", [])}
    for b in proyecto["design"]["graph"]["blocks"]:
        for k in ("position", "size"):
            if k in antes.get(b["id"], {}) and k in b:
                b[k] = antes[b["id"]][k]
    puntas = lambda w: (w["source"]["block"], w["source"]["port"], w["target"]["block"], w["target"]["port"])
    vertices = {puntas(w): w["vertices"] for w in viejo.get("wires", []) if w.get("vertices")}
    for w in proyecto["design"]["graph"]["wires"]:
        if puntas(w) in vertices:
            w["vertices"] = vertices[puntas(w)]
    return proyecto


# ------------------------------------------------------------------ el sistema

class Diagrama:
    """El grafo de sistema.ice. Guarda los puertos de cada bloque y revisa cada cable al ponerlo."""

    def __init__(self):
        self.blocks, self.wires, self.deps = [], [], {}
        self.puertos, self.nombres, self.llega = {}, {}, {}

    def _poner(self, bid, nombre, bloque, puertos):
        self.blocks.append(bloque)
        self.nombres[bid], self.puertos[bid] = nombre, puertos
        return bid

    def entrada(self, nombre, ancho, x, y):
        bid = uid("sistema", "entrada", nombre)
        return self._poner(bid, nombre, {"id": bid, "type": "basic.input", "data": dato_entrada(nombre, ancho),
                                         "position": {"x": x, "y": y}}, {"out": ("out", ancho, "sale")})

    def salida(self, nombre, ancho, x, y):
        bid = uid("sistema", "salida", nombre)
        return self._poner(bid, nombre, {"id": bid, "type": "basic.output", "data": dato_salida(nombre, ancho),
                                         "position": {"x": x, "y": y}}, {"in": ("in", ancho, "entra")})

    def bloque(self, proyecto, mod, instancia, x, y):
        clave, dep = como_dependencia(proyecto)
        self.deps[clave] = dep
        bid = uid("sistema", "bloque", instancia)
        ent = [p for p in mod["puertos"] if p["dir"] == "input"]
        sal = [p for p in mod["puertos"] if p["dir"] == "output"]
        puertos = {p["nombre"]: (uid(mod["nombre"], "in", p["nombre"]), p["ancho"], "entra") for p in ent}
        puertos.update({p["nombre"]: (uid(mod["nombre"], "out", p["nombre"]), p["ancho"], "sale") for p in sal})
        return self._poner(bid, instancia, {"id": bid, "type": clave, "position": {"x": x, "y": y},
                                            "size": {"width": 192, "height": 32 * max(len(ent), len(sal)) + 32}},
                           puertos)

    def codigo(self, nombre, entradas, salidas, codigo, x, y, ancho_px, alto_px):
        bid = uid("sistema", "codigo", nombre)
        datos = {"ports": {"in": [puerto_codigo(n, a) for n, a in entradas],
                           "out": [puerto_codigo(n, a) for n, a in salidas]}, "params": [], "code": codigo}
        puertos = {n: (n, a, "entra") for n, a in entradas}
        puertos.update({n: (n, a, "sale") for n, a in salidas})
        return self._poner(bid, nombre, {"id": bid, "type": "basic.code", "data": datos, "position": {"x": x, "y": y},
                                         "size": {"width": ancho_px, "height": alto_px}}, puertos)

    def nota(self, clave, texto, x, y, ancho_px, alto_px):
        self.blocks.append({"id": uid("sistema", "nota", clave), "type": "basic.info",
                            "data": {"info": texto, "readonly": True},
                            "position": {"x": x, "y": y}, "size": {"width": ancho_px, "height": alto_px}})

    def cable(self, a, pa, b, pb):
        donde = f"{self.nombres[a]}.{pa} -> {self.nombres[b]}.{pb}"
        if pa not in self.puertos[a] or pb not in self.puertos[b]:
            raise SystemExit(f"ERROR en sistema(): puerto que no existe en {donde}")
        sa, sb = self.puertos[a][pa], self.puertos[b][pb]
        if sa[2] != "sale" or sb[2] != "entra":
            raise SystemExit(f"ERROR en sistema(): {donde} no va de una salida a una entrada")
        if sa[1] != sb[1]:
            raise SystemExit(f"ERROR en sistema(): {donde} une {sa[1]} bits con {sb[1]} bits")
        if (b, pb) in self.llega:
            raise SystemExit(f"ERROR en sistema(): la entrada {self.nombres[b]}.{pb} tiene dos cables")
        self.llega[(b, pb)] = a
        self.wires.append(cable(a, sa[0], b, sb[0], sa[1]))

    def proyecto(self, nombre, descripcion):
        faltan = [f"{self.nombres[b]}.{p}" for b, ps in self.puertos.items()
                  for p, (_, _, lado) in ps.items() if lado == "entra" and (b, p) not in self.llega]
        if faltan:
            raise SystemExit(f"ERROR en sistema(): entradas sin conectar: {', '.join(faltan)}")
        return {"version": "1.2",
                "package": {"name": nombre, "version": "1.0", "description": descripcion, "author": AUTOR,
                            "image": ""},
                "design": {"board": PLACA, "graph": {"blocks": self.blocks, "wires": self.wires}},
                "dependencies": self.deps, "settings": AJUSTES}


def sistema(bloques, mods, huella):
    """rtl/top_template.v dibujado: mismos bloques y conexiones, con la cadena de ejemplos/velocidad.json."""
    d = Diagrama()
    c = d.cable

    def b(modulo, instancia, x, y):
        return d.bloque(bloques[modulo], mods[modulo], instancia, x, y)

    d.nota("titulo", "## Sistema RPi + FPGA (CMOD A7)\n\n"
           "Conectado igual que **rtl/top_template.v**, con la cadena de **ejemplos/velocidad.json** "
           f"(huella 0x{huella:04x}). Lo genera `python tools/generar_icestudio.py`: si cambia un bloque, "
           "manda el .v de rtl/blocks/.\n\n"
           "Las entradas y salidas son virtuales (los pines de verdad estan en rtl/cmod_a7.xdc). La placa "
           "de Icestudio es la Alhambra II porque la CMOD A7 no esta en Icestudio: la FPGA se compila con "
           "build.sh o hacer_bit.py.", 0, -384, 1152, 256)
    d.nota("cadena", "### Cadena (la arma la UI)\n\nAqui la de ejemplos/velocidad.json: canal 0 del ADC -> "
           "filtro_media -> control_pid -> salida 1; el filtro sale tambien por la salida 2 (osciloscopio). "
           "Los bloques de codigo chicos son los assign de top_template.v.", 1408, 416, 1216, 192)
    # pines de la CMOD
    clk = d.entrada("clk", 1, 0, 0)
    rx_pin = d.entrada("uart_rx_pin", 1, 0, 192)
    douta, doutb, busy = (d.entrada(n, 1, 0, y) for n, y in (("adc_douta", 704), ("adc_doutb", 768),
                                                               ("adc_busy", 832)))
    sck, cs_n, mosi = (d.entrada(n, 1, 0, y) for n, y in (("pi_sck", 1472), ("pi_cs_n", 1536), ("pi_mosi", 1600)))
    tx_pin = d.salida("uart_tx_pin", 1, 832, 448)
    adc_pin = {p: d.salida("adc_" + p, 1, 608, y) for p, y in (("convst", 672), ("reset", 736), ("cs_n", 800),
                                                                ("sclk", 864))}
    dac_pin = {p: d.salida("dac_" + p, 1, 3904, y) for p, y in (("sync_n", 448), ("sclk", 512), ("dina", 576),
                                                                 ("dinb", 640))}
    sd_pin = [d.salida("sd_out0", 1, 3904, 736), d.salida("sd_out1", 1, 3904, 864)]
    miso_pin = d.salida("pi_miso", 1, 3904, 1248)
    led_pin = [d.salida("led0", 1, 1920, 0), d.salida("led1", 1, 1920, 64)]
    # los bloques de rtl/blocks/
    rx = b("uart_rx", "u_rx", 256, 160)
    adc = b("adc_ad7606", "u_adc", 256, 640)
    parser = b("uart_parser", "u_parser", 576, 96)
    tx = b("uart_tx", "u_tx", 576, 416)
    reg = b("registros", "u_registros", 1024, 64)
    filt = b("filtro_media", "u_filt", 2112, 704)
    pid = b("control_pid", "u_ctrl", 2432, 512)
    dac = b("dac_pmodda2", "u_dac", 3520, 448)
    sd = [b("sigma_delta", "u_sd1", 3520, 704), b("sigma_delta", "u_sd2", 3520, 832)]
    spi = b("spi_stream", "u_spi", 3520, 1216)
    # los assign de top_template.v y lo fijo de la cadena, como bloques de codigo
    leds = d.codigo("LEDs", [("control", 16)], [("led0", 1), ("led1", 1)],
                    "// LEDs de la placa (top_template.v)\n"
                    "assign led0 = control[0];   // salidas encendidas\n"
                    "assign led1 = control[1];   // lazo cerrado", 1408, 0, 448, 128)
    ent = d.codigo("entradas de la cadena", [("adc", 128), ("setpoint", 16), ("control", 16)],
                   [("adc_ch0", 10), ("reg_setpoint", 10), ("enable", 1)],
                   "// lo que la cadena toma del top (el modulo cadena de top_template.v)\n"
                   "assign adc_ch0      = adc[15:6] ^ 10'h200;      // canal 0: 16 bits con signo -> 10 bits, 512 = 0 V\n"
                   "assign reg_setpoint = setpoint[9:0];            // registro 0x04 (slider de la UI)\n"
                   "assign enable       = control[0] & control[1];  // PID activo: salidas on y lazo cerrado",
                   1408, 640, 640, 160)
    resto = d.codigo("resto de la cadena", [], [("sd_sel", 2), ("build_id", 16)],
                     "// lo demas que da la cadena generada desde ejemplos/velocidad.json\n"
                     "assign sd_sel   = 2'b00;      // las dos salidas por el PmodDA2 (1 = por sigma-delta)\n"
                     f"assign build_id = 16'h{huella:04x};   // huella del diagrama (registro 0x1B)",
                     1408, 896, 640, 128)
    sal = d.codigo("salidas", [("control", 16), ("dac1_lazo", 10), ("dac2_lazo", 10), ("dac1_manual", 16),
                               ("dac2_manual", 16), ("sd_sel", 2)],
                   [("dac1_final", 12), ("dac2_final", 12), ("valor_a", 12), ("valor_b", 12), ("sd_x1", 12),
                    ("sd_x2", 12)],
                   "// salidas (top_template.v): apagadas (CONTROL bit 0 = 0), lazo cerrado (bit 1 = 1) o manual\n"
                   "assign dac1_final = !control[0] ? 12'd0 : (control[1] ? {dac1_lazo, 2'b00} : dac1_manual[11:0]);\n"
                   "assign dac2_final = !control[0] ? 12'd0 : (control[1] ? {dac2_lazo, 2'b00} : dac2_manual[11:0]);\n"
                   "// cada salida va por el PmodDA2 o por sigma-delta, nunca por los dos\n"
                   "assign valor_a = sd_sel[0] ? 12'd0 : dac1_final;\n"
                   "assign valor_b = sd_sel[1] ? 12'd0 : dac2_final;\n"
                   "assign sd_x1   = sd_sel[0] ? dac1_final : 12'd0;\n"
                   "assign sd_x2   = sd_sel[1] ? dac2_final : 12'd0;", 2752, 512, 704, 256)
    cont = d.codigo("contador", [("clk", 1), ("adc_nueva", 1)], [("contador", 16)],
                    "// contador de muestras del ADC: la palabra 1 de la trama SPI\n"
                    "reg [15:0] contador_q = 0;\n"
                    "always @(posedge clk)\n"
                    "  if (adc_nueva) contador_q <= contador_q + 1;\n"
                    "assign contador = contador_q;", 256, 1056, 512, 160)
    trama = d.codigo("trama SPI", [("dac2_final", 12), ("dac1_final", 12), ("adc", 128), ("contador", 16)],
                     [("datos", 192)],
                     "// lo que lee la Pi por SPI: 12 palabras, la 0 primero (A5A5, contador, ADC 0..7, DAC1, DAC2)\n"
                     "assign datos = {4'd0, dac2_final, 4'd0, dac1_final, adc, contador, 16'hA5A5};",
                     2752, 1216, 704, 160)
    # cables, en el mismo orden que top_template.v
    for blk in (rx, tx, parser, reg, adc, filt, pid, dac, *sd, spi, cont):
        c(clk, "out", blk, "clk")
    c(rx_pin, "out", rx, "rx")                            # UART -> uart parser -> registros
    c(rx, "data", parser, "rx_data")
    c(rx, "valid", parser, "rx_valid")
    c(parser, "tx_data", tx, "data")
    c(parser, "tx_start", tx, "start")
    c(tx, "busy", parser, "tx_busy")
    c(tx, "tx", tx_pin, "in")
    for p in ("escribir", "dir", "dato_w"):
        c(parser, p, reg, p)
    c(reg, "dato_r", parser, "dato_r")
    c(douta, "out", adc, "douta")                         # ADC
    c(doutb, "out", adc, "doutb")
    c(busy, "out", adc, "busy")
    for p, pin in adc_pin.items():
        c(adc, p, pin, "in")
    for blk in (reg, ent, trama):
        c(adc, "valores", blk, "adc")
    c(adc, "nueva", filt, "muestra")
    c(adc, "nueva", pid, "muestra")
    c(adc, "nueva", cont, "adc_nueva")
    for blk in (ent, sal, leds):                          # registros -> cadena y salidas
        c(reg, "control", blk, "control")
    c(reg, "setpoint", ent, "setpoint")
    for p in ("kp", "ki", "kd"):
        c(reg, p, pid, p)
    c(reg, "dac1_manual", sal, "dac1_manual")
    c(reg, "dac2_manual", sal, "dac2_manual")
    c(ent, "adc_ch0", filt, "x")                          # cadena
    c(ent, "reg_setpoint", pid, "setpoint")
    c(ent, "enable", pid, "enable")
    c(filt, "y", pid, "medida")
    c(pid, "y", sal, "dac1_lazo")
    c(filt, "y", sal, "dac2_lazo")
    c(resto, "sd_sel", sal, "sd_sel")
    c(resto, "sd_sel", reg, "salidas_sd")
    c(resto, "build_id", reg, "build_id")
    c(sal, "dac1_final", reg, "dac1_actual")              # salidas, DAC y sigma-delta
    c(sal, "dac2_final", reg, "dac2_actual")
    c(sal, "valor_a", dac, "valor_a")
    c(sal, "valor_b", dac, "valor_b")
    for p, pin in dac_pin.items():
        c(dac, p, pin, "in")
    c(sal, "sd_x1", sd[0], "x")
    c(sal, "sd_x2", sd[1], "x")
    c(sd[0], "salida", sd_pin[0], "in")
    c(sd[1], "salida", sd_pin[1], "in")
    c(sal, "dac1_final", trama, "dac1_final")             # SPI con la Pi
    c(sal, "dac2_final", trama, "dac2_final")
    c(cont, "contador", trama, "contador")
    c(trama, "datos", spi, "datos")
    c(sck, "out", spi, "sck")
    c(cs_n, "out", spi, "cs_n")
    c(mosi, "out", spi, "mosi")
    c(spi, "miso", miso_pin, "in")
    c(spi, "rx0", reg, "spi_in0")
    c(spi, "rx1", reg, "spi_in1")
    c(leds, "led0", led_pin[0], "in")
    c(leds, "led1", led_pin[1], "in")
    return d.proyecto("sistema", "Sistema RPi + FPGA: rtl/top_template.v con la cadena de ejemplos/velocidad.json")


# ------------------------------------------------------------------ revisar y exportar

def revisar(proyecto):
    """Cada cable va a un bloque y un puerto que existen, con el mismo ancho en las dos puntas, y cada
    entrada tiene un solo cable (en el proyecto y en cada bloque que usa)."""
    deps = proyecto.get("dependencies", {})
    for g in [proyecto["design"]["graph"], *(dep["design"]["graph"] for dep in deps.values())]:
        _revisar_grafo(g, deps)


def _revisar_grafo(g, deps):
    bloques = {b["id"]: b for b in g["blocks"]}

    def puertos(b, lado):
        t = b["type"]
        if t == "basic.input":
            return {"out": len(b["data"]["pins"])} if lado == "sale" else {}
        if t == "basic.output":
            return {"in": len(b["data"]["pins"])} if lado == "entra" else {}
        if t == "basic.constant":
            return {"constant-out": 0} if lado == "sale" else {}
        if t == "basic.code":
            r = {p["name"]: p.get("size", 1) for p in b["data"]["ports"]["out" if lado == "sale" else "in"]}
            return {**r, **({p["name"]: 0 for p in b["data"]["params"]} if lado == "entra" else {})}
        if t in deps:
            inner = deps[t]["design"]["graph"]["blocks"]
            tipo = "basic.output" if lado == "sale" else "basic.input"
            r = {x["id"]: len(x["data"]["pins"]) for x in inner if x["type"] == tipo}
            if lado == "entra":
                r.update({x["id"]: 0 for x in inner if x["type"] == "basic.constant" and not x["data"]["local"]})
            return r
        raise SystemExit(f"ERROR interno: tipo de bloque desconocido {t}")

    vistos = set()
    for w in g["wires"]:
        o, d = w["source"], w["target"]
        if o["block"] not in bloques or d["block"] not in bloques:
            raise SystemExit(f"ERROR interno: cable hacia un bloque que no existe: {w}")
        po, pd = puertos(bloques[o["block"]], "sale"), puertos(bloques[d["block"]], "entra")
        if o["port"] not in po or d["port"] not in pd or po[o["port"]] != pd[d["port"]] \
                or w.get("size", 1) != max(po[o["port"]], 1) or (d["block"], d["port"]) in vistos:
            raise SystemExit(f"ERROR interno: cable mal armado: {w}")
        vistos.add((d["block"], d["port"]))


def _rango(ancho):
    return f"[{ancho - 1}:0] " if ancho > 1 else ""


def _modulo_codigo(nombre, b):
    d = b["data"]
    ps = [f"    input  wire {_rango(p.get('size', 1))}{p['name']}" for p in d["ports"]["in"]]
    ps += [f"    output wire {_rango(p.get('size', 1))}{p['name']}" for p in d["ports"]["out"]]
    params = ", ".join(f"parameter {p['name']} = 0" for p in d["params"])
    return (f"module {nombre}" + (f" #({params})" if params else "") + " (\n" + ",\n".join(ps) + "\n);\n"
            + d["code"] + "\nendmodule\n")


def _modulo_grafo(nombre, g, deps, nombres):
    bloques = {b["id"]: b for b in g["blocks"]}
    corto = {bid: f"b{k}" for k, bid in enumerate(bloques)}
    ios = [b for b in g["blocks"] if b["type"] in ("basic.input", "basic.output")]
    cab = [f"    {'input ' if b['type'] == 'basic.input' else 'output'} wire {_rango(len(b['data']['pins']))}"
           f"{b['data']['name']}" for b in ios]
    params = [f"parameter {b['data']['name']} = {b['data']['value']}" for b in g["blocks"]
              if b["type"] == "basic.constant" and not b["data"]["local"]]

    def nombre_puerto(b, puerto):
        if b["type"] in deps:
            return next(x["data"]["name"] for x in deps[b["type"]]["design"]["graph"]["blocks"] if x["id"] == puerto)
        return puerto

    hacia, redes = {}, {}
    for w in g["wires"]:
        o, d = w["source"], w["target"]
        bo = bloques[o["block"]]
        if bo["type"] in ("basic.input", "basic.constant"):
            n = bo["data"]["name"]
        else:
            n = f"w_{corto[o['block']]}_{nombre_puerto(bo, o['port'])}"
            redes[(o["block"], o["port"])] = (n, w.get("size", 1))
        hacia[(d["block"], d["port"])] = n
    texto = [f"module {nombre}" + (f" #({', '.join(params)})" if params else "") + " (\n" + ",\n".join(cab) + "\n);"]
    texto += [f"    wire {_rango(a)}{n};" for n, a in redes.values()]
    otros = []
    for bid, b in bloques.items():
        t = b["type"]
        if t == "basic.output":
            texto.append(f"    assign {b['data']['name']} = {hacia[(bid, 'in')]};")
        elif t == "basic.code":
            mod = f"{nombre}_{corto[bid]}"
            otros.append(_modulo_codigo(mod, b))
            ps = [f".{p['name']}({hacia[(bid, p['name'])]})" for p in b["data"]["params"] if (bid, p["name"]) in hacia]
            con = [f".{p['name']}({hacia[(bid, p['name'])]})" for p in b["data"]["ports"]["in"]]
            con += [f".{p['name']}({redes[(bid, p['name'])][0]})" for p in b["data"]["ports"]["out"]
                    if (bid, p["name"]) in redes]
            texto.append(f"    {mod} " + (f"#({', '.join(ps)}) " if ps else "") + f"u_{corto[bid]} ({', '.join(con)});")
        elif t in deps:
            inner = deps[t]["design"]["graph"]["blocks"]
            con = [f".{x['data']['name']}({hacia[(bid, x['id'])]})" for x in inner if x["type"] == "basic.input"]
            con += [f".{x['data']['name']}({redes[(bid, x['id'])][0]})" for x in inner
                    if x["type"] == "basic.output" and (bid, x["id"]) in redes]
            ps = [f".{x['data']['name']}({hacia[(bid, x['id'])]})" for x in inner
                  if x["type"] == "basic.constant" and (bid, x["id"]) in hacia]
            texto.append(f"    {nombres[t]} " + (f"#({', '.join(ps)}) " if ps else "") + f"u_{corto[bid]} ({', '.join(con)});")
    return "\n".join(otros + texto + ["endmodule\n"])


def a_verilog(proyecto):
    """El Verilog del diagrama, armado como lo hace Icestudio (un modulo por bloque de codigo y por
    bloque usado). Sirve para comprobar con yosys que sistema.ice es el mismo circuito que el top."""
    deps = proyecto["dependencies"]
    nombres = {clave: "ice_" + dep["package"]["name"] for clave, dep in deps.items()}
    partes = ["// Verilog de icestudio/sistema.ice (tools/generar_icestudio.py --verilog). Top: ice_sistema\n"]
    partes += [_modulo_grafo(nombres[k], dep["design"]["graph"], deps, nombres) for k, dep in deps.items()]
    partes.append(_modulo_grafo("ice_sistema", proyecto["design"]["graph"], deps, nombres))
    return "\n".join(partes)


def construir():
    """Arma en memoria los bloques y el sistema: ({modulo: proyecto}, proyecto del sistema)."""
    mods = {n: leer_modulo(n) for n in MODULOS}
    bloques = {n: conservar_posiciones(bloque_ice(mods[n]), DESTINO / "bloques" / f"{n}.ice") for n in MODULOS}
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(RAIZ / "pipeline"))
    from generar_verilog import huella
    h = huella(json.loads((RAIZ / "ejemplos" / "velocidad.json").read_text(encoding="utf-8-sig")))
    sis = conservar_posiciones(sistema(bloques, mods, h), DESTINO / "sistema.ice")
    for p in [*bloques.values(), sis]:
        revisar(p)
    return bloques, sis


def _escribir(archivo, proyecto):
    archivo.parent.mkdir(parents=True, exist_ok=True)
    archivo.write_text(json.dumps(proyecto, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def main():
    ap = argparse.ArgumentParser(description="Genera el diagrama de Icestudio (Paso 11.1) desde rtl/blocks/.")
    ap.add_argument("--verilog", help="escribe tambien el Verilog del diagrama en este archivo, para revisarlo")
    args = ap.parse_args()
    bloques, sis = construir()
    for n, p in bloques.items():
        _escribir(DESTINO / "bloques" / f"{n}.ice", p)
    _escribir(DESTINO / "sistema.ice", sis)
    g = sis["design"]["graph"]
    print(f"icestudio/bloques/: {len(bloques)} bloques ({', '.join(bloques)})")
    print(f"icestudio/sistema.ice: {len(g['blocks'])} bloques y {len(g['wires'])} cables")
    if args.verilog:
        Path(args.verilog).parent.mkdir(parents=True, exist_ok=True)
        Path(args.verilog).write_text(a_verilog(sis), encoding="utf-8")
        print(f"Verilog del diagrama: {args.verilog} (top: ice_sistema)")


if __name__ == "__main__":
    main()
