# MSBX

Utilidades compartidas para aplicaciones Flutter: validación de formularios,
layouts adaptables, diálogos, superficies translúcidas, navegación y ciclo de
vida de servicios.

MSBX permite reutilizar estas piezas sin imponer una arquitectura de aplicación
ni un gestor de estado. Es un paquete privado y su uso requiere autorización
previa y por escrito del titular de los derechos. Consulta [LICENSE](LICENSE).

## Qué incluye

| Necesidad | Herramientas |
| --- | --- |
| Validar datos y formularios | `Validator<T>` con reglas para strings, números, listas y booleanos, y mensajes personalizables. |
| Adaptar una interfaz | `responsive`, `scaledSize`, `themed` y extensiones de widgets. |
| Mostrar mensajes y pedir decisiones | Snackbars, modales, `ContentDialog`, `PromptDialog` y `PickerSheet`. |
| Construir superficies y contenido | `Surface.cupertino`, `Surface.acrylic`, `Surface.glass`, `DragHandle`, `ModalToolbar` y `FillScrollView`. |
| Navegar y animar | `pageOf`, `NavigationButton`, `AnimatedChild.scale` y `MotionController`. |
| Gestionar recursos | `AppService<T>` para inicializar y liberar instancias existentes o creadas bajo demanda. |
| Compartir contratos y errores | Interfaces de copia, inicialización, disposición y actualización; excepciones con códigos estables. |
| Resolver tareas pequeñas | Casting, timeouts, logs de depuración y extensiones de fechas. |

No incluye cliente HTTP, persistencia, autenticación, carga de archivos `.env`,
inyección de dependencias ni servicios de negocio. Las excepciones de red o
autenticación clasifican errores; no realizan esas operaciones.

## Instalación

Requisitos declarados en el paquete:

- Dart `>=3.14.0 <4.0.0`.
- Flutter `>=3.50.1`.

Después de obtener permiso y acceso al código, añade la ruta local del paquete
al `pubspec.yaml` de tu aplicación:

```yaml
dependencies:
  flutter:
    sdk: flutter
  msbx:
    path: ../MSBX
```

Ajusta la ruta a tu proyecto y ejecuta:

```sh
flutter pub get
```

No se distribuye mediante pub.dev: mantiene `publish_to: none`.

## Imports

El import principal reúne configuración, contratos, excepciones, extensiones,
helpers, servicios, utilidades y validación. Los widgets tienen su propia entrada
y requieren un import adicional:

```dart
import 'package:msbx/msbx.dart';
import 'package:msbx/widgets.dart';
```

También puedes importar solo lo que uses:

```dart
import 'package:msbx/helpers.dart';
import 'package:msbx/validation.dart';
```

Las nueve entradas por categoría son `config.dart`, `contracts.dart`,
`exceptions.dart`, `extensions.dart`, `helpers.dart`, `services.dart`,
`utils.dart`, `validation.dart` y `widgets.dart`. Evita los imports de `src/`:
son detalles internos.

Los componentes visuales usan `material_ui` y, cuando corresponde,
`cupertino_ui`; MSBX no reexporta esas bibliotecas. Declara en tu aplicación
las dependencias que importes directamente. Los ejemplos visuales siguientes
usan `package:material_ui/material_ui.dart`.

## Validar un formulario

```dart
import 'package:material_ui/material_ui.dart';
import 'package:msbx/validation.dart';

final emailValidator = Validator<String>()
    .required('Escribe tu correo.')
    .email('Revisa el formato del correo.');

Widget emailField() {
  return TextFormField(
    decoration: const InputDecoration(labelText: 'Correo'),
    validator: emailValidator.validate,
  );
}
```

Las reglas se ejecutan en el orden en que se añaden. `validate` devuelve el
primer mensaje de error o `null` si el valor es válido. Los mensajes por defecto
están en inglés; puedes proporcionar los tuyos en cada regla.

```dart
final quantityValidator = Validator<num>()
    .required('Indica una cantidad.')
    .integerOnly('Usa un número entero.')
    .between(1, 100, 'La cantidad debe estar entre 1 y 100.');

final error = quantityValidator.validate(10); // null
```

Las reglas numéricas y de listas aceptan `null`: añade `required` si el dato es
obligatorio. En strings, las reglas de longitud y contenido también aceptan
`null`, mientras que `email` y `matches` lo rechazan. Un validador conserva las
reglas añadidas; evita agregar las mismas reglas en cada reconstrucción de UI.

## Adaptar el layout

```dart
import 'package:material_ui/material_ui.dart';
import 'package:msbx/extensions.dart';
import 'package:msbx/helpers.dart';

Widget greeting(BuildContext context) {
  final spacing = responsive<double>(
    context,
    fallback: 16,
    sm: 12,
    lg: 24,
    xl: 32,
  );
  final color = themed(context, light: Colors.black, dark: Colors.white);

  return Text('Hola', style: TextStyle(color: color))
      .padded(EdgeInsets.all(spacing))
      .centered();
}
```

`responsive` elige según el ancho de pantalla: `sm` por debajo de 600, `md`
desde 600, `lg` desde 1024 y `xl` desde 1440 píxeles lógicos. Si falta el valor
del tramo actual, devuelve `fallback`. En el ejemplo, `md` devuelve 16.

`scaledSize` calcula una proporción del lado más corto de la pantalla;
`themed` permite elegir un valor según el tema claro u oscuro.

## Pedir confirmación

```dart
import 'package:material_ui/material_ui.dart';
import 'package:msbx/helpers.dart';
import 'package:msbx/widgets.dart';

Future<bool> confirmDeletion(BuildContext context) async {
  final confirmed = await showModalDialog<bool>(
    context,
    builder: (_) => const PromptDialog<bool>.adaptive(
      title: 'Eliminar elemento',
      message: '¿Quieres continuar?',
      actions: [
        PromptDialogAction(value: false, label: 'Cancelar'),
        PromptDialogAction(
          value: true,
          label: 'Eliminar',
          isDestructive: true,
        ),
      ],
    ),
  );

  return confirmed == true;
}
```

Este ejemplo es para plataformas nativas. El diálogo se adapta a iOS y devuelve
el valor de la acción elegida, o `null` si se cierra sin elegir una.

Para contenido propio puedes usar `ContentDialog`; para opciones, `PickerSheet`;
y para una hoja inferior, `showModalSheet`. Esta última siempre usa presentación
Material, también en iOS. Su argumento obsoleto `adaptive` no tiene efecto.

## Navegar y animar contenido

`NavigationButton.back` y `NavigationButton.close` cierran la ruta del navegador
más cercano y pueden devolver un `result`. Usa `rootNavigator: true` para cerrar
una ruta del navegador raíz, como los diálogos de los helpers. Los tooltips por
defecto son `Back` y `Close`; pasa `tooltip` para traducirlos.

`AnimatedChild.scale` anima el tamaño visual de un widget sin cambiar el espacio
que ocupa en el layout:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:msbx/widgets.dart';

Widget processingLabel() {
  return const AnimatedChild.scale(
    begin: 1,
    end: 0.9,
    duration: Duration(milliseconds: 800),
    child: Text('Procesando...'),
  );
}
```

La animación comienza automáticamente y se repite en ambos sentidos. Puedes
cambiar `begin`, `end` y `curve` al reconstruir el widget: conserva el progreso
de reproducción. Un `MotionController` opcional permite detenerla, reiniciarla
o controlar su dirección; quien lo crea debe liberarlo después de desmontar el
widget.

## Inicializar y liberar un servicio

```dart
import 'package:flutter/foundation.dart';
import 'package:msbx/services.dart';

class CounterService extends AppService<ValueNotifier<int>> {
  new() : super.lazy(() => ValueNotifier<int>(0));

  int get value => service.value;

  void increment() => service.value++;

  @override
  void onDispose(ValueNotifier<int> instance) => instance.dispose();
}

Future<int> useCounter() async {
  final counter = CounterService();
  try {
    await counter.initialize();
    counter.increment();
    return counter.value; // 1
  } finally {
    await counter.dispose();
  }
}
```

`AppService.lazy` crea la instancia al inicializar; `AppService.eager` recibe una
instancia existente. Ambos requieren esperar `initialize` antes de usarla.
Extiende el comportamiento mediante `onInitialize` y `onDispose`.

Las llamadas concurrentes comparten la inicialización y la disposición. Si la
inicialización falla, se intenta liberar la instancia y el servicio queda
dispuesto. Un servicio dispuesto no se puede reutilizar: crea otro.

## Antes de integrarlo

- **Plataformas:** los diálogos, `PickerSheet`, `showModalDialog`,
  `showModalPage` y `pageOf` con transiciones consultan `dart:io`. No los uses
  en web sin resolver esa dependencia; desactivar la adaptación no evita la
  consulta en los diálogos y el picker. No hay verificación multiplataforma.
- **Contexto de UI:** necesitas los ancestros habituales de tema, navegación y
  layout. Los snackbars y `showModalPage` requieren un `ScaffoldMessenger` de
  `material_ui`. Para el botón de cierre del snackbar, la aplicación debe
  incluir Material Icons, normalmente con `uses-material-design: true`.
- **Validación:** el email usa una expresión simplificada que limita el último
  segmento del dominio a entre dos y cuatro caracteres. La longitud de strings
  cuenta unidades UTF-16 y la precisión decimal usa `toString()`.
- **Pendientes:** `divide` puede eliminar el último widget al usar un filtro.
  Hay pruebas de regresión de `AnimatedChild`, pero la cobertura del paquete
  sigue siendo limitada; el test de plantilla permanece vacío.

Los contratos exactos, el inventario de APIs y los detalles de estos pendientes
están en [AGENTS.md](AGENTS.md). El historial de cambios está en
[CHANGELOG.md](CHANGELOG.md).

## Permisos

MSBX tiene una licencia propietaria. Necesitas autorización previa y por escrito
para usarlo. El permiso de uso no permite modificar el código fuente, distribuir
el paquete ni crear un fork por sí solo. Un fork requiere autorización específica;
solo podrá modificarse o distribuirse si esa autorización lo permite expresamente.

Consulta las condiciones completas en [LICENSE](LICENSE). Los ejemplos de este
README no conceden permisos adicionales.
