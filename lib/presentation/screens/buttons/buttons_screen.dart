import 'package:flutter/material.dart';

class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons Screen'),
        ),
      body: const _ButtonsView(),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: Wrap(
        spacing: 10,
        children: [
          ElevatedButton(
            onPressed: () {}, 
            child: const Text('Elevated')
            ),
            const ElevatedButton(
              onPressed: null, 
              child: Text('Elevated disable')),
            ElevatedButton.icon(
              onPressed: () {}, 
              icon: const Icon(Icons.access_alarms_rounded),
              label: const Text('Elevated icon')),
              FilledButton(onPressed: (){}, child: const Text('Filled')),
              FilledButton.icon(
                onPressed: (){}, 
                label: const Text('Filled icon'), 
                icon: const Icon(Icons.accessibility_new_rounded),),
                OutlinedButton(onPressed: (){}, child: Text('Outlined')),
                OutlinedButton.icon(
                  onPressed: (){}, 
                  label: const Text('Outlined icon'), 
                  icon: const Icon(Icons.account_tree_rounded),),
                TextButton(onPressed: (){}, child: const Text('Text')),
                TextButton.icon(onPressed: (){}, label: const Text('Text icon'), 
                icon: const Icon(Icons.account_balance_outlined),),

                IconButton(
                  onPressed: (){}, icon: Icon(Icons.app_registration_outlined)),
                IconButton(
                  onPressed: (){}, 
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll( colors.primary),
                    iconColor: const WidgetStatePropertyAll(Colors.black),
                  ),
                  icon: Icon(Icons.app_registration_outlined)),
            ],
      ),
    );
  }
}