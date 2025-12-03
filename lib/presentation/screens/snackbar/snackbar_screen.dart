import 'package:flutter/material.dart';

class SnackbarsScreen extends StatelessWidget {
  const SnackbarsScreen({super.key});

  void showCustomSnackbar (BuildContext context){
    ScaffoldMessenger.of(context).clearSnackBars();
    final snackbar = SnackBar(
      content: const Text('Hola UPJR'),
      action: SnackBarAction(label: 'ok!', onPressed: (){}),
      duration: Duration(seconds: 2),
      );

    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }
  
  void openDialog (BuildContext context){
    showDialog(
      context: context,
      barrierDismissible: false, 
      builder: (context) => AlertDialog(
        title: const Text('¿Estas seguro?'),
        content: const Text('Este es el contenido del Dialog...'),
        actions: [
          TextButton(onPressed: Navigator.of(context).pop, child: const Text('Cancelar')),
          FilledButton(onPressed: Navigator.of(context).pop, child: const Text('Aceptar'))
        ],
      ),
      
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Snackbar y diálogos'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: (){
                showAboutDialog(context: context, children: [
                    const Text('Este diálogo muestra las licencias utilizadas')
                  ]
                  );
              }, 
              child: const Text('Licencias usadas')),
              const SizedBox(
                height: 20,
                ),
              FilledButton.tonal(
              onPressed: () => openDialog(context), 
              child: const Text('Mostrar Diálogos'))
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.remove_red_eye_outlined),
        label: const Text('Mostrar Snackbar'),
          onPressed:() =>showCustomSnackbar(context), 
        ));
  }
}
