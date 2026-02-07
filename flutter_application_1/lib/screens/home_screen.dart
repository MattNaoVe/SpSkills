import 'package:flutter/material.dart';
import 'resultado.dart';


class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialAtual();
}

class _TelaInicialAtual extends State<TelaInicial> {
  final TextEditingController _planetaController = TextEditingController();

  double _valorSlider = 1;
  bool light0 = true;
  bool light1 = true;
  Function()? apertar;

  double calculoCombustivel(){
    double resultado = _valorSlider * 0.5;

    if(light0) {
      resultado += 200;
    }

    return resultado;
  }



  @override
  Widget build(BuildContext context){

    if (_valorSlider.round() % 2 == 0) {
    apertar = () {
    };
  } else {
    apertar = null;
  }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Combustivel Intergalatico')
    
    ),

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            SizedBox(
              width: 250,
              child: TextField(
                controller: _planetaController,
                obscureText: false,
                decoration: InputDecoration(border: OutlineInputBorder(),
                  labelText: 'Planeta de destino',
                  hintText: 'Ex. Júpiter',
                )
              )
            ),
            SizedBox(height: 50),
            SizedBox(width: 550,
            child: Slider(
              
              value: _valorSlider,
              min: 1,
              max: 1000,
              onChanged: (value){
                setState(() {
                  _valorSlider = value;

                });
              }
            ),
            ),
            Text('${_valorSlider.round()} Anos-Luz'),

            SizedBox(height: 25),
            Text('Usar Propulsão Extra?'),
            Switch(value: light0,
            onChanged: (bool value){
              setState(() {
                light0 = value;
              });
              }
            ),
            SizedBox(height:20),
           ElevatedButton(
            onPressed: (_valorSlider.round() % 2 == 0)
         ?   () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ResultadoScreen(
                planeta: _planetaController.text,
                combustivel: calculoCombustivel(),
                ),
              ),
            );
            setState(() { 
            
            _planetaController.text = '';
            _valorSlider = 1;
            light0 = true;
              
            });
          }
            : null,
            child: const Text('Calcular'),
            )
          ],
        ),
      ),
    );
  }
}