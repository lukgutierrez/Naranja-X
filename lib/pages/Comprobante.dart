import 'package:flutter/material.dart';

class Comprobante extends StatefulWidget {
  final String cbu;
  final String dinero;
  final String selectedItem;
  final String referencia;
  final String alias;
  final String beneficiario;
  final String cuit;
  final String banco;
  final String saldo;
  final String logoDestino;

  const Comprobante({
    super.key,
    required this.cbu,
    required this.dinero,
    required this.selectedItem,
    required this.referencia,
    required this.alias,
    required this.beneficiario,
    required this.cuit,
    required this.banco,
    required this.saldo,
    required this.logoDestino,
  });

  @override
  State<Comprobante> createState() => _ComprobanteState();
}

class _ComprobanteState extends State<Comprobante> {
  late String fecha;

  @override
  void initState() {
    super.initState();
    fecha = getFechaActual(); // se guarda una sola vez
  }

  String getFechaActual() {
    final now = DateTime.now();

    return "${now.day}/${_mes(now.month)}/${now.year} - ${now.hour}:${now.minute.toString().padLeft(2, '0')} h";
  }

  String _mes(int mes) {
    const meses = [
      "",
      "ENE",
      "FEB",
      "MAR",
      "ABR",
      "MAY",
      "JUN",
      "JUL",
      "AGO",
      "SEP",
      "OCT",
      "NOV",
      "DIC",
    ];
    return meses[mes];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xF8FFFFFF),
      appBar: AppBar(
        actions: [
          Icon(Icons.share, color: Colors.deepPurple),
          SizedBox(width: 16),
        ],
        backgroundColor: Colors.white,
        title: Text(
          "Comprobante",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.deepPurple),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Image.asset("assets/3.png", height: 120, fit: BoxFit.contain),
            ],
          ),

          Text(
            "Comprobante de transferencia",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 20),

          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Enviaste",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 5),
                RichText(
                  text: TextSpan(
                    style: TextStyle(color: Colors.black),
                    children: [
                      TextSpan(text: "\$ ", style: TextStyle(fontSize: 20)),
                      TextSpan(
                        text: widget.dinero, // 👈 solo el número
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      WidgetSpan(
                        child: Transform.translate(
                          offset: Offset(2, -10),
                          child: Text(
                            "00", // 👈 SIEMPRE FIJO
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  getFechaActual(),
                  style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w500, fontSize: 12),
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          _accountCard(
            "Cuenta origen",
            "Luciano Agustin Gutierrez",
            "Naranja X",
            "4530000800016266337830",
            "20-42789843-3",
            false,
          ),

          SizedBox(height: 16),

          _accountCard(
            "Cuenta destino",
            widget.beneficiario,
            widget.banco,
            widget.cbu,
            widget.cuit,
            true,
          ),

          SizedBox(height: 16),

          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Información de la operación",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 5),
                Text(
                  "Código de transacción",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "fb81fe19-41cd-48e3-acb5-faf712a8640d",
                  style: TextStyle(color: Colors.black, fontSize: 15),
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          /// TEXTO LEGAL
          Text(
            "Naranja Digital Compañía Financiera S.A.U es una entidad financiera autorizada por el Banco Central de la República Argentina. Los fondos en las cuentas están garantizados conforme las normas aplicables. Términos y condiciones en Naranja X.",
            style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: child,
    );
  }

  Widget _accountCard(
    String titulo,
    String nombre,
    String banco,
    String cbu,
    String cuil,
    bool isDestino,
  ) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 10),

          Row(
            children: [
              isDestino
                  ? Image.asset(widget.logoDestino, width: 50)
                  : Image.asset("assets/2.png", width: 50),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nombre),
                  Text(banco, style: TextStyle(color: Colors.grey)),
                ],
              ),
            ],
          ),

          SizedBox(height: 10),

          Text(
            "CBU",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
          ),
          Text(cbu),

          SizedBox(height: 5),

          Text(
            "CUIL",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
          ),
          Text(cuil),
        ],
      ),
    );
  }
}
