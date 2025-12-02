import 'package:flutter/material.dart';
class SnackbarScreen extends StatelessWidget {
  const SnackbarScreen({super.key});

  void showCustomSnackbar (BuildContext context){
    ScaffoldMessenger.of(context).clearSnackBars();
    const snackbar = SnackBar(content: Text('Hola UPJR'));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Snackbar y dialogos'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [FilledButton.tonal(onPressed: (){
            showAboutDialog(context: context,
            children: [
              const Text('Este dialogo muestra las licencias utilizadas')
            ]);
          }, child: const Text('Mostrar dialogos'))],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(icon: const Icon(Icons.remove_red_eye_outlined),
      label: const Text('Mostrar snackbar'),
      onPressed: () => showCustomSnackbar(context),),
    );
  }
}