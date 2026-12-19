# Calculadora Flutter

Aplicación de calculadora desarrollada con **Dart** y **Flutter** como práctica
de la asignatura, con control de versiones en GitHub.

## Estado del proyecto

🚧 En desarrollo. Se va completando por fases, con los cambios registrados en
el historial de commits.

- [x] Proyecto base creado y configurado (compileSdk 36)
- [ ] Lógica de cálculo y tests
- [ ] Interfaz de la calculadora
- [ ] Diseño según el estado de la calculadora
- [ ] Capturas de pantalla y documentación final

## Operaciones previstas

- Suma (`+`)
- Resta (`−`)
- Multiplicación (`×`)
- División (`÷`), con control de la división entre cero
- Raíz cuadrada (`√`)
- Potencia (`^`)

## Entorno de desarrollo

| Herramienta | Versión |
|---|---|
| Flutter | 3.50.3 (canal stable) |
| Dart | 3.14.3 |
| Android SDK (`compileSdk` / `targetSdk`) | 36 |
| Sistema operativo | Ubuntu 26.04.1 LTS |
| IDE | Visual Studio Code |

Plataformas generadas: Android, Linux y web.
Probado hasta ahora en un móvil Android (Android 16, API 36).

## Requisitos

- [Flutter](https://docs.flutter.dev/get-started/install) instalado y
  configurado (comprueba con `flutter doctor -v`).
- Android SDK con la plataforma `android-36` instalada, si vas a ejecutar la
  app en Android.

## Cómo ejecutarlo

```bash
git clone git@github.com:mmaslin644/flutter_mi_calculadora.git
cd flutter_mi_calculadora
flutter pub get
flutter run
```

Si hay varios dispositivos conectados, elige uno con `flutter run -d <id>`
(la lista sale con `flutter devices`).

## Tests

```bash
flutter test
```

## Estructura del proyecto

```
lib/
├── main.dart          # Punto de entrada
├── models/            # Modelos de datos (operaciones)
├── services/          # Lógica de cálculo
├── screens/           # Pantallas
├── components/        # Componentes visuales reutilizables
└── theme/             # Estilos y temas
test/                  # Tests automáticos
```

## Autor

M.Mar ML — 2.º DAM