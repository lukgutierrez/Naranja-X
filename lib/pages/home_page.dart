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
        title: Text(
          "NARANJA X",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        backgroundColor: Color.fromARGB(255, 232, 84, 16),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            buildField("MONTO A PAGAR", TextInputType.number, _dinero),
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
                      selectedLogo = "assets/5.png";
                      _banco.text = "Naranja X";
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedLogo == "assets/5.png"
                            ? Colors.blue
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset("assets/5.png", width: 50),
                  ),
                ),

                SizedBox(width: 10),
                ///////////////////////////////////ICONS BANKS/////////////////////////////////////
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

                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedLogo = "assets/4.png";
                      _banco.text = "Otro Banco";
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedLogo == "assets/4.png"
                            ? Colors.blue
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset("assets/4.png", width: 50),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedLogo = "assets/6.png";
                      _banco.text = "Otro Banco";
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedLogo == "assets/6.png"
                            ? Colors.blue
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset("assets/6.png", width: 50),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedLogo = "assets/7.png";
                      _banco.text = "Otro Banco";
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedLogo == "assets/7.png"
                            ? Colors.blue
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset("assets/7.png", width: 50),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFF6A00), // 🟠 naranja
                foregroundColor: Colors.white, // ⚪ texto blanco
                minimumSize: Size(double.infinity, 50), // ancho completo
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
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
              child: Text("TRANSFERIR"),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.verified, size: 30, color: Colors.grey),
                SizedBox(width: 5),
                Text(
                  "App creada por @LUKGTZ (Luciano Gutierrez)",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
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
