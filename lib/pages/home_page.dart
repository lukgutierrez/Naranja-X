import 'package:flutter/material.dart';
import 'package:naranja_x/pages/comprobante.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _alias = TextEditingController();
  final TextEditingController _cbu = TextEditingController();
  final TextEditingController _beneficiario = TextEditingController();
  final TextEditingController _cuit = TextEditingController();
  final TextEditingController _banco = TextEditingController();
  final TextEditingController _dinero = TextEditingController();
  final TextEditingController _referencia = TextEditingController();
  final TextEditingController _saldocuenta = TextEditingController();

  String selectedLogo = "assets/1.png";

  List<String> items = [
    "Varios",
    "Factura",
    "Cuota",
    "Alquiler",
    "Haberes",
    "Seguro",
  ];

  String? selectedItem = "Varios";

  @override
  void dispose() {
    _alias.dispose();
    _cbu.dispose();
    _beneficiario.dispose();
    _cuit.dispose();
    _banco.dispose();
    _dinero.dispose();
    _referencia.dispose();
    _saldocuenta.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Transferencia a otros"),
        backgroundColor: Color(0xFF003156),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            buildField("ALIAS DESTINO", TextInputType.text, _alias),
            buildField("CBU/CVU DESTINO", TextInputType.number, _cbu),
            buildField(
              "NOMBRE BENEFICIARIO",
              TextInputType.text,
              _beneficiario,
            ),
            buildField("CUIT/CUIL/CDI", TextInputType.number, _cuit),
            buildField("BANCO", TextInputType.text, _banco),

            SizedBox(height: 10),
            Text("Seleccionar banco"),

            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedLogo = "assets/1.png";
                      _banco.text = "Naranja X";
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedLogo == "assets/1.png"
                            ? Colors.blue
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset("assets/1.png", width: 50),
                  ),
                ),

                SizedBox(width: 10),

                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedLogo = "assets/2.png";
                      _banco.text = "Otro Banco";
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedLogo == "assets/2.png"
                            ? Colors.blue
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset("assets/2.png", width: 50),
                  ),
                ),
              ],
            ),

            Text("Concepto"),
            DropdownButton(
              isExpanded: true,
              value: selectedItem,
              items: items
                  .map(
                    (item) => DropdownMenuItem(value: item, child: Text(item)),
                  )
                  .toList(),
              onChanged: (item) => setState(() => selectedItem = item),
            ),

            TextField(
              controller: _referencia,
              decoration: InputDecoration(hintText: "Referencia (Opcional)"),
            ),

            buildField("IMPORTE", TextInputType.number, _dinero),
            buildField("SALDO CUENTA", TextInputType.number, _saldocuenta),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Comprobante(
                      cbu: _cbu.text,
                      dinero: _dinero.text,
                      selectedItem: selectedItem ?? "",
                      referencia: _referencia.text,
                      alias: _alias.text,
                      beneficiario: _beneficiario.text,
                      cuit: _cuit.text,
                      banco: _banco.text,
                      saldo: _saldocuenta.text,
                      logoDestino: selectedLogo,
                    ),
                  ),
                );
              },
              child: Text("Continuar"),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildField(
  String label,
  TextInputType type,
  TextEditingController controller,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label),
      TextField(controller: controller, keyboardType: type),
      SizedBox(height: 10),
    ],
  );
}
