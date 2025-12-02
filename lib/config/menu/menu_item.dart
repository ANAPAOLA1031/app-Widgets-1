import 'package:flutter/material.dart';
class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  MenuItem({
    required this.title,
     required this.subTitle,
      required this.link,
      required this.icon});
      final appMenuItems =
       <MenuItem> [
        MenuItem(title: 'Botones', subTitle: 'Varios botones en flutter', link: '/buttoms',
         icon: Icons.smart_button_outlined),
         MenuItem(title: 'Tarjetas', subTitle: 'Un contenedor estilizado', 
         link: '/cards', icon: Icons.credit_card),

          MenuItem(title: 'PogressIndicatiors', subTitle: 'Generales y controlados', 
         link: '/progress', icon: Icons.refresh_rounded),

         MenuItem(title: 'Animated', subTitle: 'Animacion', 
         link: '/animated', icon: Icons.credit_card),

         MenuItem(title: 'Infinite scroll', subTitle: 'Infinite', 
         link: '/infinite_scroll', icon: Icons.credit_card),

         MenuItem(title: 'Snackbar y dialogos', subTitle: 'Indicadores en pantalla', 
         link: '/snackbar', icon: Icons.info_outline_rounded),
         
         MenuItem(title: 'Infinite scroll', subTitle: 'Infinite', 
         link: '/infinite_scroll', icon: Icons.credit_card),

          MenuItem(title: 'App tutorial', subTitle: 'Infinite', 
         link: '/app_tutorial', icon: Icons.credit_card),

         
          MenuItem(title: 'Ui controls', subTitle: 'Infinite', 
         link: '/ui_controls', icon: Icons.credit_card),

      ];
}