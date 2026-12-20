

//Colores de la calculadora
import 'package:material_ui/material_ui.dart'; 
class AppColors{
  const AppColors._();

  static const ultramarineBlue = Color(0xFF120A8F);//Color del fondo de la 
                                                  //calculadora:scalfold
  static const cobalt = Color(0xFF0047AB); // display y teclas de números
  static const cerulean = Color(0xFF007BA7); // teclas de operaciones
  static const warmOrange = Color(0xFFFF9F43); // símbolos y tecla igual
  static const white = Color(0xFFFFFFFF); // dígitos
  static const black = Color(0xFF000000); // capa de abajo en reposo

// Brillo de la capa de abajo al pulsar
  static const warmWhite = Color(0xFFFFF8E7); // centro del brillo
  static const cream = Color(0xFFFFF1D0); // zona intermedia
  static const softGold = Color(0xFFFFE3A3); // borde del brillo
  static const glow = Color(0x99FFE9B0); // halo exterior

}
//Tema de la calculadora:define el color de fondo y el color de la barra superior
class AppTheme {
  const AppTheme._();

  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.ultramarineBlue,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.ultramarineBlue,
          foregroundColor: AppColors.white,
        ),
      );

}