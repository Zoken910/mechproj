#!/usr/bin/env python3
"""Generador de Verilog (Paso 10): convierte el JSON de la UI en el top completo de la FPGA.

Uso (desde la carpeta del repo):
    python pipeline/generar_verilog.py ejemplos/velocidad.json -o build_top.v
    python pipeline/generar_verilog.py ejemplos/velocidad.json > build_top.v      (Linux / Pi)
En Windows usa -o: en Windows PowerShell ">" puede guardar el archivo en UTF-16 y iverilog/yosys
no lo leen. La huella (lo que debe dar el registro 0x1B con este diagrama cargado) sale en la consola.

Desde Python (build.py en la Pi, la UI):
    from generar_verilog import generar, huella
    verilog = generar(config)   # config = el JSON ya leido; ValueError con un mensaje claro si tiene un error
    huella(config)              # entero de 16 bits

Toma rtl/top_template.v y rtl/cadena_template.v, cambia la linea // {{BLOQUES}} de la cadena por los
bloques y cables del JSON y pega el modulo 'cadena' al final del top. Cada bloque verilog_usuario se
agrega al final como un modulo usr_<id>. Si el JSON tiene un error, sale con codigo 1 y un mensaje
para el usuario (la UI lo muestra): nunca escribe un Verilog roto.

Cambios respecto a la guia (10.3), por la reunion del 17.11 (docs/paso9.md):
  - control_pid en lugar de control_p (ya no hay dir_lazo). Parametro opcional y_min: 0, o 512 si el
    driver del motor no acepta voltajes negativos. Un JSON con control_p da un mensaje que lo explica.
  - filtro_media toma una muestra con 'muestra' (adc_nueva); sig_gen tiene forma de 3 bits (4 = ruido).
  - combinar usa los codigos del combinador del profe: 2 suma, 3 resta, 4 producto.
  - una salida sin usar vale 512 (0 V), no 0: con la etapa de +-5 V, 0 serian -5 V.
  - adc_in solo tiene los canales 0 y 1 desde el 22.12.2026 (ADC integrado: DIP 15 y DIP 16, 0 a 3.3 V).
  - mas revisiones: rangos de log2n y y_min, conexiones hacia una entrada que no existe o desde una
    salida, y el bloque del usuario con `default_nettype none (un cable mal escrito es un error).
Solo usa la biblioteca estandar: corre igual en Windows, Linux, la Pi y la CI de GitHub.
"""
import argparse
import hashlib
import json
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CERO = "10'd512"   # 512 = 0 V en la cadena (con la etapa de +-5 V, 10'd0 serian -5 V)

# Cada tipo de bloque: entradas obligatorias, entradas opcionales (si no se conectan valen 512 = 0 V)
# y la linea de Verilog que lo instancia. Todas las senales de la cadena son de 10 bits (512 = 0 V).
BIBLIOTECA = {
    "adc_in":          {"entradas": [], "plantilla": "assign {out} = adc_ch{canal};"},   # canal 0 o 1
    "spi_in":          {"entradas": [], "plantilla": "assign {out} = spi_ch{canal};"},   # canal 0..1
    "setpoint_reg":    {"entradas": [], "plantilla": "assign {out} = reg_setpoint;"},
    "generador":       {"entradas": [],
                        "plantilla": "sig_gen u_{id} (.clk(clk), .forma(gen_forma[2:0]), .inc(gen_freq), "
                                     ".amp(gen_amp[9:0]), .offset(gen_offset[9:0]), .y({out}));"},
    "filtro_media":    {"entradas": ["x"],
                        "plantilla": "filtro_media #(.LOG2N({log2n})) u_{id} (.clk(clk), .muestra(muestra), "
                                     ".x({x}), .y({out}));"},
    "combinar":        {"entradas": ["a", "b"],
                        "plantilla": "combinar #(.OP({op_num})) u_{id} (.clk(clk), .a({a}), .b({b}), .y({out}));"},
    "control_pid":     {"entradas": ["setpoint", "medida"],
                        "plantilla": "control_pid #(.Y_MIN({y_min})) u_{id} (.clk(clk), "
                                     ".enable(control[0] & control[1]), .muestra(muestra), .setpoint({setpoint}), "
                                     ".medida({medida}), .kp(kp), .ki(ki), .kd(kd), .y({out}));"},
    "verilog_usuario": {"entradas": [], "opcionales": ["a", "b"],
                        "plantilla": "usr_{id} u_{id} (.clk(clk), .a({a}), .b({b}), .p1(usr_p1), .p2(usr_p2), "
                                     ".y({out}));"},
    "dac_out":         {"entradas": ["x"], "plantilla": "assign dac{canal}_lazo = {x};"},   # canal 1 o 2
    "sigma_delta_out": {"entradas": ["x"], "plantilla": "assign dac{canal}_lazo = {x};"},   # canal 1 o 2
}
SALIDAS = ("dac_out", "sigma_delta_out")
OPS = {"suma": 2, "resta": 3, "producto": 4}   # codigos de combinar.v (los del combinador del profe)
UNICOS = {                                     # comparten registros: solo puede haber uno
    "generador":   "sus ajustes viven en los registros 0x06 a 0x09",
    "control_pid": "usa KP, KI y KD de los registros 0x05, 0x0C y 0x0D",
}
RENOMBRADOS = {"control_p": "control_pid"}     # tipos que cambiaron de nombre el 17.11

CABECERA_USUARIO = """// Bloque Verilog escrito por el usuario en la UI (bloque '{id}')
// y es un wire: se asigna con assign (para logica con reloj: un reg propio y assign y = ese_reg;)
`default_nettype none
module usr_{id} (
    input  wire        clk,
    input  wire [9:0]  a,     // entrada a (512 = 0 V); vale 512 si no esta conectada
    input  wire [9:0]  b,     // entrada b
    input  wire [15:0] p1,    // registro 0x0A, se cambia en vivo desde la UI
    input  wire [15:0] p2,    // registro 0x0B
    output wire [9:0]  y      // salida (512 = 0 V)
);
"""
PIE_USUARIO = "\nendmodule\n`default_nettype wire\n"


def huella(config: dict) -> int:
    """Lo que debe devolver el registro 0x1B (BUILD_ID) despues de cargar este diagrama."""
    return int(hashlib.sha1(json.dumps(config, sort_keys=True).encode()).hexdigest()[:4], 16)


def _numero(valor, minimo, maximo, error):
    """Entero entre minimo y maximo (tambien acepta "3" escrito como texto); si no, ValueError(error)."""
    try:
        if isinstance(valor, bool):          # true/false no son numeros aqui
            raise ValueError
        n = int(valor)
        if isinstance(valor, float) and n != valor:
            raise ValueError
    except (TypeError, ValueError):
        raise ValueError(error) from None
    if not minimo <= n <= maximo:
        raise ValueError(error)
    return n


def _canal(b, minimo, maximo, nota=""):
    return _numero(b.get("canal"), minimo, maximo,
                   f"El bloque '{b['id']}' ({b['tipo']}) necesita un canal entre {minimo} y {maximo}{nota}")


def _modulo_usuario(id_, codigo):
    """Cabecera fija + el cuerpo que escribio el usuario + endmodule."""
    if not isinstance(codigo, str) or not codigo.strip():
        raise ValueError(f"El bloque '{id_}': falta el codigo (params.codigo)")
    sin_comentarios = re.sub(r"//[^\n]*|/\*.*?\*/", " ", codigo, flags=re.S)
    if re.search(r"\b(module|endmodule)\b", sin_comentarios):
        raise ValueError(f"El bloque '{id_}': escribe solo el cuerpo, sin module ni endmodule")
    if not re.search(r"\by\s*(\[[^\]]*\]\s*)?(<=|=(?!=))", sin_comentarios):
        raise ValueError(f"El bloque '{id_}': el codigo debe asignar la salida y (por ejemplo: assign y = a;)")
    return CABECERA_USUARIO.format(id=id_) + codigo.rstrip() + PIE_USUARIO


def generar(config: dict) -> str:
    """Devuelve el Verilog completo: top_template.v + modulo cadena + bloques del usuario.
    Si el JSON tiene un error: ValueError con un mensaje para el usuario."""
    if not isinstance(config, dict) or not isinstance(config.get("bloques"), list):
        raise ValueError("El JSON debe tener una lista 'bloques'")
    conexiones = config.get("conexiones", [])
    if not isinstance(conexiones, list):
        raise ValueError("'conexiones' debe ser una lista")
    bloques = config["bloques"]

    # 1. bloques: id valido y unico, tipo conocido
    por_id = {}
    for b in bloques:
        if not isinstance(b, dict):
            raise ValueError("Cada bloque debe ser un objeto con 'id' y 'tipo'")
        id_, tipo = b.get("id"), b.get("tipo")
        if not isinstance(id_, str) or not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", id_):
            raise ValueError(f"El id {id_!r} solo puede tener letras, numeros y _ (y empezar con letra)")
        if id_ in por_id:
            raise ValueError(f"Hay dos bloques con el mismo id: '{id_}'")
        if tipo in RENOMBRADOS:
            raise ValueError(f"El bloque '{id_}': el tipo {tipo} ya no existe, ahora es "
                             f"{RENOMBRADOS[tipo]} (mismas entradas)")
        if tipo not in BIBLIOTECA:
            raise ValueError(f"El bloque '{id_}': tipo de bloque desconocido: {tipo}")
        if not isinstance(b.get("params", {}), dict):
            raise ValueError(f"El bloque '{id_}': 'params' debe ser un objeto")
        por_id[id_] = b
    tipos = [b["tipo"] for b in bloques]
    for tipo, motivo in UNICOS.items():
        if tipos.count(tipo) > 1:
            raise ValueError(f"Solo puede haber un {tipo}: {motivo}")

    # 2. canales: salidas 1 o 2 sin repetir, adc_in 0..1 (el XADC de la CMOD), spi_in 0..1
    canal = {}      # id -> canal
    salidas = {}    # 1 o 2 -> id del bloque que la usa
    for b in bloques:
        if b["tipo"] in SALIDAS:
            c = _canal(b, 1, 2)
            if c in salidas:
                raise ValueError(f"La salida {c} se usa dos veces ('{salidas[c]}' y '{b['id']}')")
            salidas[c] = b["id"]
        elif b["tipo"] == "adc_in":
            c = _canal(b, 0, 1, " (el ADC integrado solo tiene dos entradas: 0 = DIP 15, 1 = DIP 16)")
        elif b["tipo"] == "spi_in":
            c = _canal(b, 0, 1)
        else:
            continue
        canal[b["id"]] = c
    if not salidas:
        raise ValueError("Se necesita al menos una salida (dac_out o sigma_delta_out)")

    # 3. conexiones: "de" = bloque que da la senal; "a" = bloque.entrada (o solo el bloque si tiene una entrada)
    origen = {}     # (bloque, entrada) -> cable s_<id> que llega
    for c in conexiones:
        if not isinstance(c, dict):
            raise ValueError("Cada conexion debe ser un objeto con 'de' y 'a'")
        de, a = c.get("de"), str(c.get("a", ""))
        if not isinstance(de, str) or de not in por_id:
            raise ValueError(f"Conexion desde un bloque que no existe: {de}")
        if por_id[de]["tipo"] in SALIDAS:
            raise ValueError(f"Conexion desde '{de}': es una salida ({por_id[de]['tipo']}), no da ninguna senal")
        destino, _, puerto = a.partition(".")
        if destino not in por_id:
            raise ValueError(f"Conexion hacia un bloque que no existe: {destino}")
        info = BIBLIOTECA[por_id[destino]["tipo"]]
        entradas = info["entradas"] + info.get("opcionales", [])
        if not entradas:
            raise ValueError(f"Conexion hacia '{destino}': un {por_id[destino]['tipo']} no tiene entradas")
        if not puerto:
            if len(entradas) > 1:
                raise ValueError(f"Conexion hacia '{destino}': falta decir a que entrada va "
                                 f"({' o '.join(destino + '.' + p for p in entradas)})")
            puerto = entradas[0]
        if puerto not in entradas:
            raise ValueError(f"Conexion hacia '{a}': '{destino}' solo tiene las entradas {', '.join(entradas)}")
        if (destino, puerto) in origen:
            raise ValueError(f"La entrada '{destino}.{puerto}' tiene dos cables")
        origen[(destino, puerto)] = f"s_{de}"

    # 4. una linea de Verilog por bloque
    lineas = [f"wire [9:0] s_{b['id']};" for b in bloques if b["tipo"] not in SALIDAS]
    modulos_usuario = []
    for b in bloques:
        id_, tipo, params = b["id"], b["tipo"], b.get("params", {})
        info = BIBLIOTECA[tipo]
        valores = {"id": id_, "out": f"s_{id_}", "canal": canal.get(id_)}
        for p in info["entradas"]:
            if (id_, p) not in origen:
                raise ValueError(f"La entrada '{p}' del bloque '{id_}' no esta conectada")
            valores[p] = origen[(id_, p)]
        for p in info.get("opcionales", []):
            valores[p] = origen.get((id_, p), CERO)
        if tipo == "filtro_media":
            valores["log2n"] = _numero(params.get("log2n", 3), 1, 6,
                                       f"El bloque '{id_}': log2n debe ser un numero entre 1 y 6")
        elif tipo == "control_pid":
            valores["y_min"] = _numero(params.get("y_min", 0), 0, 1023,
                                       f"El bloque '{id_}': y_min debe ser un numero entre 0 y 1023 "
                                       "(0, o 512 si el driver no acepta voltajes negativos)")
        elif tipo == "combinar":
            op = params.get("op", "suma")
            if not isinstance(op, str) or op not in OPS:
                raise ValueError(f"El bloque '{id_}': op debe ser suma, resta o producto")
            valores["op_num"] = OPS[op]
        elif tipo == "verilog_usuario":
            modulos_usuario.append(_modulo_usuario(id_, params.get("codigo", "")))
        lineas.append(info["plantilla"].format(**valores))

    for c in (1, 2):
        if c not in salidas:
            lineas.append(f"assign dac{c}_lazo = {CERO};   // salida {c} sin usar: 512 = 0 V")
    sd = [canal[b["id"]] for b in bloques if b["tipo"] == "sigma_delta_out"]
    lineas.append(f"assign sd_sel = 2'b{int(2 in sd)}{int(1 in sd)};   // 1 = esa salida va por sigma-delta")
    lineas.append(f"assign build_id = 16'h{huella(config):04x};   // la UI lo compara leyendo el registro 0x1B")

    # 5. llenar el hueco de la cadena y pegarla (y los bloques del usuario) al final del top
    molde = (RAIZ / "rtl" / "cadena_template.v").read_text(encoding="utf-8")
    hueco = re.compile(r"^[ \t]*// \{\{BLOQUES\}\}[ \t]*$", re.M)   # la linea que solo tiene el marcador
    if len(hueco.findall(molde)) != 1:
        raise ValueError("rtl/cadena_template.v debe tener una sola linea // {{BLOQUES}}")
    cadena = hueco.sub(lambda m: "    " + "\n    ".join(lineas), molde)
    top = (RAIZ / "rtl" / "top_template.v").read_text(encoding="utf-8")
    return "\n".join([top.rstrip() + "\n", cadena.rstrip() + "\n", *modulos_usuario])


def main(argv=None):
    ap = argparse.ArgumentParser(description="Genera el top de Verilog a partir del JSON de la UI.")
    ap.add_argument("json", help="JSON de la UI (por ejemplo ejemplos/velocidad.json)")
    ap.add_argument("-o", "--salida", help="archivo de salida (si no se da, se imprime en pantalla)")
    args = ap.parse_args(argv)
    try:
        config = json.loads(Path(args.json).read_text(encoding="utf-8-sig"))
        verilog = generar(config)
        if args.salida:
            destino = Path(args.salida)
            destino.parent.mkdir(parents=True, exist_ok=True)
            destino.write_text(verilog, encoding="utf-8")
        else:
            sys.stdout.buffer.write(verilog.encode("utf-8"))
            sys.stdout.flush()
    except json.JSONDecodeError as e:
        print(f"ERROR: el JSON no es valido: {e}", file=sys.stderr)
        return 1
    except FileNotFoundError as e:
        print(f"ERROR: no encuentro el archivo {e.filename}", file=sys.stderr)
        return 1
    except (ValueError, OSError) as e:
        print(f"ERROR: {e}", file=sys.stderr)
        return 1
    print(f"huella (registro 0x1B): 0x{huella(config):04x}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
