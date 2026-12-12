"""
Recorre el flujo de ventas del legado en el navegador y deja documentos reales en la base.

Sirve para dos cosas:
  1. Construir los datos de ejemplo (db/comercial-andina.sql) a traves de la propia app,
     para que asientos, inventario y numeracion queden consistentes.
  2. Probar de punta a punta que el legado funciona: si FrontAccounting falla en un paso,
     el script se detiene con el texto de la pantalla.

Uso:
  pip install playwright && playwright install chromium   (o usa Chrome con --canal chrome)
  python herramientas/flujo_ventas.py --url http://localhost:8080 --clave <clave de admin>

Las capturas quedan en herramientas/salida/.
"""
import argparse
import re
import sys
from pathlib import Path

from playwright.sync_api import sync_playwright, Page

SALIDA = Path(__file__).parent / "salida"


class Legado:
    def __init__(self, page: Page, base: str):
        self.pg = page
        self.base = base.rstrip("/")
        self.paso = 0

    # ---------------------------------------------------------------- utilidades
    def esperar(self):
        self.pg.wait_for_load_state("networkidle")
        # FrontAccounting marca con un cursor de espera las llamadas AJAX en curso
        self.pg.wait_for_function("() => !document.body.classList.contains('waiting') && document.body.style.cursor !== 'wait'", timeout=15000)
        self.pg.wait_for_timeout(300)

    def ir(self, ruta: str):
        self.pg.goto(self.base + ruta)
        self.esperar()

    def captura(self, nombre: str):
        self.paso += 1
        SALIDA.mkdir(exist_ok=True)
        self.pg.screenshot(path=str(SALIDA / f"{self.paso:02d}-{nombre}.png"), full_page=True)

    def texto(self) -> str:
        return self.pg.inner_text("body")

    def verificar_sin_error(self, contexto: str):
        errores = self.pg.query_selector_all(".err_msg, .error-box, div.err_msg")
        msgs = [e.inner_text().strip() for e in errores if e.inner_text().strip()]
        if msgs:
            self.captura("error")
            sys.exit(f"[{contexto}] FrontAccounting reporto: {' | '.join(msgs)}")

    def elegir(self, nombre: str, *, etiqueta: str = None, valor: str = None):
        sel = f"select[name={nombre}]"
        if etiqueta is not None:
            self.pg.select_option(sel, label=etiqueta)
        else:
            self.pg.select_option(sel, value=valor)
        self.esperar()

    def escribir(self, nombre: str, valor: str):
        campo = self.pg.locator(f"[name={nombre}]").first
        campo.fill(valor)
        campo.press("Tab")
        self.esperar()

    def boton(self, nombre: str):
        self.pg.click(f"button[name={nombre}], input[type=submit][name={nombre}]")
        self.esperar()

    def numero_en_url(self, clave: str) -> int:
        m = re.search(clave + r"=(\d+)", self.pg.url)
        if not m:
            self.captura("sin-numero")
            sys.exit(f"No encontre {clave} en {self.pg.url}\n{self.texto()[:800]}")
        return int(m.group(1))

    # ---------------------------------------------------------------- sesion
    def entrar(self, usuario: str, clave: str):
        self.ir("/")
        self.pg.fill("input[name=user_name_entry_field]", usuario)
        self.pg.fill("input[name=password]", clave)
        self.pg.click("input[type=submit]")
        self.esperar()
        if "Salir" not in self.texto() and "Logout" not in self.texto():
            self.captura("login-fallido")
            sys.exit("No se pudo iniciar sesion")

    # ---------------------------------------------------------------- lineas
    def agregar_linea(self, codigo: str, cantidad, precio=None, descuento=None):
        self.elegir("stock_id", valor=codigo)
        self.escribir("qty", str(cantidad))
        if precio is not None:
            self.escribir("price", str(precio))
        if descuento is not None:
            self.escribir("Disc", str(descuento))
        self.boton("AddItem")
        self.verificar_sin_error(f"linea {codigo}")

    # ---------------------------------------------------------------- documentos
    def ajuste_inventario(self, fecha: str, lineas, memo: str):
        self.ir("/inventory/adjustments.php?NewAdjustment=1")
        self.escribir("AdjDate", fecha)
        for codigo, cantidad in lineas:
            self.elegir("stock_id", valor=codigo)
            self.escribir("qty", str(cantidad))
            self.boton("AddItem")
            self.verificar_sin_error(f"ajuste {codigo}")
        self.pg.fill("textarea[name=memo_]", memo)
        self.boton("Process")
        self.verificar_sin_error("ajuste")
        n = self.numero_en_url("AddedID")
        self.captura("ajuste-inventario")
        return n

    def _cabecera(self, cliente: str, fecha: str, lista: str = None):
        self.elegir("customer_id", etiqueta=cliente)
        if lista:
            self.elegir("sales_type", etiqueta=lista)
        self.escribir("OrderDate", fecha)

    def cotizacion(self, cliente, fecha, lineas, comentario="", lista=None):
        self.ir("/sales/sales_order_entry.php?NewQuotation=Yes")
        self._cabecera(cliente, fecha, lista)
        for l in lineas:
            self.agregar_linea(*l)
        if comentario:
            self.pg.fill("textarea[name=Comments]", comentario)
        self.boton("ProcessOrder")
        self.verificar_sin_error("cotizacion")
        n = self.numero_en_url("AddedQU")
        self.captura(f"cotizacion-{n}")
        return n

    def pedido_desde_cotizacion(self, cotizacion: int, fecha: str):
        self.ir(f"/sales/sales_order_entry.php?NewQuoteToSalesOrder={cotizacion}")
        self.escribir("OrderDate", fecha)
        self.boton("ProcessOrder")
        self.verificar_sin_error("pedido desde cotizacion")
        n = self.numero_en_url("AddedID")
        self.captura(f"pedido-{n}")
        return n

    def pedido(self, cliente, fecha, lineas, comentario="", lista=None):
        self.ir("/sales/sales_order_entry.php?NewOrder=Yes")
        self._cabecera(cliente, fecha, lista)
        for l in lineas:
            self.agregar_linea(*l)
        if comentario:
            self.pg.fill("textarea[name=Comments]", comentario)
        self.boton("ProcessOrder")
        self.verificar_sin_error("pedido")
        n = self.numero_en_url("AddedID")
        self.captura(f"pedido-{n}")
        return n

    def entrega(self, pedido: int, fecha: str, cantidades: dict = None):
        """cantidades: {codigo: cantidad a despachar}; si falta, despacha todo lo pendiente."""
        self.ir(f"/sales/customer_delivery.php?OrderNumber={pedido}")
        self.escribir("DispatchDate", fecha)
        if cantidades:
            filas = self.pg.query_selector_all("input[name^=Line]")
            for campo in filas:
                fila = campo.evaluate("e => e.closest('tr').innerText")
                for codigo, cant in cantidades.items():
                    if fila.startswith(codigo):
                        campo.fill(str(cant))
            self.boton("Update")
        self.boton("process_delivery")
        self.verificar_sin_error("entrega")
        n = self.numero_en_url("AddedID")
        self.captura(f"nota-entrega-{n}")
        return n

    def factura_desde_entrega(self, entrega: int, fecha: str):
        self.ir(f"/sales/customer_invoice.php?DeliveryNumber={entrega}")
        self.escribir("InvoiceDate", fecha)
        self.boton("process_invoice")
        self.verificar_sin_error("factura")
        n = self.numero_en_url("AddedID")
        self.captura(f"factura-{n}")
        return n

    def factura_directa(self, cliente, fecha, lineas, comentario="", lista=None):
        self.ir("/sales/sales_order_entry.php?NewInvoice=0")
        self._cabecera(cliente, fecha, lista)
        for l in lineas:
            self.agregar_linea(*l)
        if comentario:
            self.pg.fill("textarea[name=Comments]", comentario)
        self.boton("ProcessOrder")
        self.verificar_sin_error("factura directa")
        n = self.numero_en_url("AddedDI")
        self.captura(f"factura-directa-{n}")
        return n

    def cobro(self, cliente, fecha, monto, factura_ref=None):
        self.ir("/sales/customer_payments.php")
        self.elegir("customer_id", etiqueta=cliente)
        self.escribir("DateBanked", fecha)
        self.escribir("amount", str(monto))
        self.boton("AddPaymentItem")
        self.verificar_sin_error("cobro")
        n = self.numero_en_url("AddedID")
        self.captura(f"cobro-{n}")
        return n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--url", default="http://localhost:8080")
    ap.add_argument("--usuario", default="admin")
    ap.add_argument("--clave", required=True)
    ap.add_argument("--canal", default=None, help="chrome para usar Google Chrome instalado")
    ap.add_argument("--ver", action="store_true", help="abre el navegador visible")
    a = ap.parse_args()

    with sync_playwright() as p:
        nav = p.chromium.launch(channel=a.canal, headless=not a.ver)
        pg = nav.new_page(viewport={"width": 1366, "height": 900}, locale="es-EC")
        app = Legado(pg, a.url)
        app.entrar(a.usuario, a.clave)
        r = {}

        r["ajuste"] = app.ajuste_inventario("03/11/2026", [
            ("LAP-14", 20), ("MON-24", 30), ("IMP-LAS", 4), ("TEC-USB", 100), ("MOU-INAL", 100),
            ("TON-85A", 60), ("PAP-A4", 500), ("CAB-HDMI", 80), ("LIB-CONT", 40)],
            "Inventario inicial (datos ficticios)")

        # 1. Flujo completo: cotizacion -> pedido -> nota de entrega -> factura -> cobro (Mayorista)
        r["cot_tornillo"] = app.cotizacion("TORNILLO", "05/11/2026", [
            ("LAP-14", 2), ("MON-24", 2), ("CAB-HDMI", 4)], "Equipos para oficina de bodega")
        r["ped_tornillo"] = app.pedido_desde_cotizacion(r["cot_tornillo"], "09/11/2026")
        r["ne_tornillo"] = app.entrega(r["ped_tornillo"], "10/11/2026")
        r["fac_tornillo"] = app.factura_desde_entrega(r["ne_tornillo"], "10/11/2026")

        # 2. Pedido con entrega parcial y descuento comercial del cliente (Mayorista, 5 %)
        r["ped_andes"] = app.pedido("LOSANDES", "12/11/2026", [
            ("TON-85A", 20), ("PAP-A4", 100), ("TEC-USB", 15)], "Reposición mensual")
        r["ne_andes_1"] = app.entrega(r["ped_andes"], "13/11/2026", {"PAP-A4": 60, "TON-85A": 20, "TEC-USB": 15})
        r["fac_andes_1"] = app.factura_desde_entrega(r["ne_andes_1"], "13/11/2026")

        # 3. Factura directa de contado, persona natural, con un producto tarifa 0 %
        r["fac_naupari"] = app.factura_directa("NAUPARI", "18/11/2026", [
            ("LIB-CONT", 2), ("PAP-A4", 3), ("MOU-INAL", 1)])

        # 4. Cliente exento de IVA con servicio por horas
        r["fac_manos"] = app.factura_directa("MANOS", "20/11/2026", [
            ("MON-24", 1), ("SRV-INST", 2)], "Instalación en sede Cuenca")

        # 5. Documentos abiertos para practicar
        r["cot_perez"] = app.cotizacion("PEREZ", "25/11/2026", [
            ("LAP-14", 3), ("IMP-LAS", 1), ("TON-85A", 4)], "Válida 15 días")
        r["ped_mirador"] = app.pedido("MIRADOR", "27/11/2026", [
            ("MON-24", 4), ("CAB-HDMI", 4), ("SRV-INST", 3)], "Entregar antes de temporada")

        # 6. Cobro de la factura de El Tornillo Feliz
        r["cobro_tornillo"] = app.cobro("TORNILLO", "30/11/2026", 500)

        nav.close()

    for k, v in r.items():
        print(f"{k:16} {v}")


if __name__ == "__main__":
    main()
