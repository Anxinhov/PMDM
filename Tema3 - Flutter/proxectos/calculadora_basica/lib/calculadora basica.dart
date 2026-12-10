import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(title: "Calculadora Basica",home: PantallaPrincipal(),debugShowCheckedModeBanner: false,));
}
class PantallaPrincipal extends StatefulWidget {
  final List<dynamic> numeros = [];
  final List<dynamic> operaciones = [];
  PantallaPrincipal({super.key,});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  String texto = "0";
  void onClickNumero(){
    setState(() {
      if(widget.numeros.isEmpty){
      texto="0";
    }else if(widget.numeros.length == 1){
      texto="${widget.numeros[0]}";
    }else{
      texto="$texto${widget.numeros[widget.numeros.length-1]}";
    }
    });
  }
  void onClickOperacion(){
    setState(() {
      texto="$texto${widget.operaciones[widget.operaciones.length-1]}";
    });
  }
  void onClickIgual(String texto){
    setState(() {
      List numeros= texto.split("+");
      String textonumeros=numeros.join();
      numeros= textonumeros.split("-");
      textonumeros= numeros.join();
      numeros= textonumeros.split("X");
      textonumeros= numeros.join();
      numeros= textonumeros.split("÷");
      print(numeros);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body:SingleChildScrollView(child:Column(children: [
      Container(color: Colors.black,width: 2000, height: 200,child: Text(texto,textAlign: TextAlign.end, style: TextStyle(color: Colors.white,fontSize: 150),),),
      SizedBox(height: 50,),
      Row(children: [
        Expanded(child: BotonNumero(numero: 7,numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonNumero(numero: 8, numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonNumero(numero: 9, numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonOperacion(operacion: "x", operaciones: widget.operaciones,accion: onClickOperacion,))
      ],),
      SizedBox(height: 25,),
      Row(children: [
        Expanded(child: BotonNumero(numero: 4,numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonNumero(numero: 5, numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonNumero(numero: 6, numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonOperacion(operacion: "÷", operaciones: widget.operaciones,accion: onClickOperacion,))
      ],),
      SizedBox(height: 25,),
      Row(children: [
        Expanded(child: BotonNumero(numero: 1,numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonNumero(numero: 2, numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonNumero(numero: 3, numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonOperacion(operacion: "+", operaciones: widget.operaciones,accion: onClickOperacion,))
      ],),
      SizedBox(height: 25,),
      Row(children: [
        Expanded(child: BotonResultado(resultado: "C",numeros: widget.numeros,operaciones: widget.operaciones,accionC: onClickNumero,accionIgual: onClickIgual,texto: texto,)),
        SizedBox(width: 25,),
        Expanded(child: BotonNumero(numero: 0, numeros: widget.numeros,accion: onClickNumero,)),
        SizedBox(width: 25,),
        Expanded(child: BotonResultado(resultado: "=",numeros: widget.numeros,operaciones: widget.operaciones,accionC: onClickNumero,accionIgual: onClickIgual,texto: texto,)),
        SizedBox(width: 25,),
        Expanded(child: BotonOperacion(operacion: "-", operaciones: widget.operaciones,accion: onClickOperacion,))
      ],)
    ],),));
  }
}

class BotonNumero extends StatefulWidget {
  final int numero;
  final List<dynamic> numeros;
  final void Function() accion;
  const BotonNumero({super.key, required this.numero, required this.numeros, required this.accion});

  @override
  State<BotonNumero> createState() => _BotonNumeroState();
}

class _BotonNumeroState extends State<BotonNumero> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () {
      widget.numeros.add(widget.numero);
      print(widget.numeros);
      widget.accion();
    },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
      child: Text("${widget.numero}",style: TextStyle(color: Colors.white, fontSize: 100),)
      );
  }
}

class BotonOperacion extends StatefulWidget {
  final String operacion;
  final List<dynamic> operaciones;
  final void Function() accion;
  const BotonOperacion({super.key, required this.operacion, required this.operaciones,required this.accion});

  @override
  State<BotonOperacion> createState() => _BotonOperacionState();
}

class _BotonOperacionState extends State<BotonOperacion> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () {
      widget.operaciones.add(widget.operacion);
      print(widget.operaciones);
      widget.accion();
    },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
      child: Text(widget.operacion,style: TextStyle(color: Colors.white, fontSize: 100),)
      );
  }
}

class BotonResultado extends StatefulWidget {
  final String resultado;
  final List<dynamic> numeros;
  final List<dynamic> operaciones;
  final void Function() accionC;
  final void Function(String) accionIgual;
  final String texto;
  const BotonResultado({super.key,required this.resultado,required this.numeros,required this.operaciones,required this.accionC,required this.accionIgual,required this.texto});

  @override
  State<BotonResultado> createState() => _BotonResultadoState();
}

class _BotonResultadoState extends State<BotonResultado> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () {
      if(widget.resultado == "C"){
      setState(() {
        widget.numeros.clear();
        widget.operaciones.clear();
        widget.accionC();
      });
      }else{
        widget.accionIgual(widget.texto);
      }
    },
      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
      child: Text(widget.resultado,style: TextStyle(color: Colors.white, fontSize: 100),)
      );
  }
}
