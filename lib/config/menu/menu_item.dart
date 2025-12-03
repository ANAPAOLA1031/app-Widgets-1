import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  MenuItem(
     {required this.title, 
     required this.subTitle, 
     required this.link, 
     required this.icon});
}

final appMenuItems = <MenuItem> [
  MenuItem(
      title: 'Botones', 
      subTitle: 'Varios botones en Flutter', 
      link: '/buttons', 
      icon: Icons.smart_button_outlined),  
    MenuItem(
      title: 'Tarjetas', 
      subTitle: 'Un contenedor estilizado', 
      link: '/cards', 
      icon: Icons.credit_card),
      MenuItem(
      title: 'Animated container', 
      subTitle: 'Widget animated', 
      link: '/animated', 
      icon: Icons.check_box_outline_blank_outlined),  
    MenuItem(
      title: 'Tutorials', 
      subTitle: 'Tutoriales ejemplos', 
      link: '/tutorials', 
      icon: Icons.person_pin_circle),
      MenuItem(
      title: 'Infinite Scroll', 
      subTitle: 'Listas infinitas', 
      link: '/infinite', 
      icon: Icons.list_alt_outlined),  
    MenuItem(
      title: 'Progress Indicators', 
      subTitle: 'Generales y controlados', 
      link: '/progress', 
      icon: Icons.refresh),
      MenuItem(
      title: 'Snackbars y diálogos', 
      subTitle: 'Indicadores en pantalla', 
      link: '/snackbars', 
      icon: Icons.satellite_alt_rounded),  
    MenuItem(
      title: 'Ui Controls', 
      subTitle: 'Ui contrls ejemplos', 
      link: '/ui_controls', 
      icon: Icons.approval_rounded)  
  ];