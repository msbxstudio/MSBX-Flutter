# MSBX

Paquete privado de utilidades compartidas para aplicaciones Flutter. Reúne
configuración, contratos, excepciones, extensiones, helpers de interfaz,
ciclo de vida de servicios y validación de datos.

La versión declarada es `0.1.0` y `publish_to: none` deshabilita la publicación
en pub.dev. Es un **paquete**, sin aplicación ejecutable, gestor de estado
global ni implementación de servicios de negocio.

## Instalación

Se requiere Dart `^3.13.4` y un SDK de Flutter compatible. El manifiesto declara
Flutter `>=1.17.0`, pero ese límite no representa un mínimo comprobado: el código
y las dependencias usan APIs recientes. No implica soporte efectivo para 1.17.

Para consumirlo desde un repositorio vecino:

```yaml
dependencies:
  flutter:
    sdk: flutter
  msbx:
    path: ../MSBX
```

Ejecuta `flutter pub get` en la aplicación consumidora. Importa toda la API:

```dart
import 'package:msbx/msbx.dart';
```

También puedes importar solo las categorías que necesites:

```dart
import 'package:msbx/contracts.dart';
import 'package:msbx/validation.dart';
```

No importes `package:msbx/src/...` desde otro paquete: son rutas internas.
Las dependencias de ejecución son `flutter`, `material_ui`, `cupertino_ui` y
`flutter_dotenv`. Los helpers de presentación usan los tipos y temas de
`material_ui` y `cupertino_ui`; MSBX no reexporta esas bibliotecas. Si una
aplicación las importa directamente, debe declararlas en su propio manifiesto.
No mezcles sus tipos Material/Cupertino con los del SDK suponiendo equivalencia.

MSBX tiene `uses-material-design: false`. Para componentes que requieren
Material Icons, como el cierre de `showSnackbar`, configura la fuente en la
aplicación consumidora; normalmente con `uses-material-design: true`.

## Estructura y arquitectura

La organización es por responsabilidad técnica. Es adecuada para un paquete
pequeño de utilidades transversales: cada archivo contiene un concepto o un
grupo relacionado. Las fachadas por categoría exponen archivos de `src/`
mediante exports explícitos y `lib/msbx.dart` reúne todas las fachadas.
No hay capas de dominio, datos y presentación de una aplicación.

```text
lib/
  msbx.dart                  # Entrada pública agregada
  config.dart                # Configuración y breakpoints
  contracts.dart             # Contratos
  exceptions.dart            # Excepciones
  extensions.dart            # Extensiones generales
  helpers.dart               # Helpers de presentación
  services.dart              # Ciclo de vida de servicios
  utils.dart                 # Utilidades
  validation.dart            # Motor y reglas de validación
  src/
    config/                  # Entorno y umbrales de layout
    contracts/               # Interfaces reutilizables
    exceptions/              # Jerarquía de errores de aplicación
    extensions/              # Extensiones sobre tipos existentes
    helpers/                 # Funciones de presentación y navegación
    services/                # Ciclo de vida de servicios
    utils/                   # Casting, depuración y asincronía
    validation/              # Motor de validación y reglas por tipo
test/
  msbx_test.dart             # Test de plantilla sin comprobaciones funcionales
```

| Directorio | API y responsabilidad |
| --- | --- |
| `config` | `Env` accede a configuración; `Breakpoints` define anchos de 600, 1024 y 1440 píxeles lógicos. |
| `contracts` | `Copyable<T>`, `Disposable`, `Initializable` y `Refreshable` expresan capacidades sin implementación. |
| `exceptions` | `AppException` define `message` y `code`; las excepciones concretas clasifican fallos. |
| `extensions` | `BuildContextExtensions`, `DateTimeExtensions`, `IterableExtensions`, `StateExtensions` y `WidgetExtensions`. |
| `helpers` | `scaledSize`, `responsive`, `themed`, `pageOf`, modales y snackbars. |
| `services` | `AppService<T>` controla creación, inicialización, acceso protegido y liberación. |
| `utils` | `cast`, `tryCast`, `withTimeout` y `Debugger`. |
| `validation` | `ValidationRule<T>`, `Validator<T>` y extensiones `CommonRules`, `BoolRules`, `ListRules`, `NumRules` y `StringRules`. |

Los archivos usan `snake_case` sin repetir la categoría en el nombre:
`contracts/copyable.dart`, `services/app.dart`, `helpers/layout.dart`.
Conservan nombres compuestos con significado, como `request_timeout.dart`,
`duplicate_entry.dart` y `build_context.dart`. Los tests usan `_test.dart`.

Las reglas de validación permanecen junto a `Validator`, aunque sean
extensiones. Sizing y responsive comparten `helpers/layout.dart`; la selección
por tema está en `helpers/theme.dart`.

Las dependencias internas son directas y relativas: reglas → `validator.dart`,
excepciones concretas → `app.dart`, layout → `config/breakpoints.dart`,
modales → `snackbar.dart`. La implementación no importa la fachada pública.

Contratos, excepciones, validación, fechas, casting, timeouts y breakpoints no
dependen de Flutter en su implementación. `AppService` y `Debugger` usan
`flutter/foundation.dart`; `Env` añade `flutter_dotenv`. Las extensiones de UI
y los helpers dependen de las bibliotecas visuales. Esta separación no
convierte al paquete completo en una dependencia para Dart sin Flutter.

## Imports públicos

Puedes usar `msbx.dart` para toda la API o elegir entradas por categoría.
Ambas formas exponen las mismas declaraciones; no crean copias de los tipos.
Dart permite una biblioteca principal y otras entradas públicas en la raíz de `lib`
([organización oficial de paquetes](https://dart.dev/tools/pub/create-packages)).

| Import | Contenido |
| --- | --- |
| `package:msbx/msbx.dart` | Toda la API pública. |
| `package:msbx/config.dart` | `Env` y `Breakpoints`. |
| `package:msbx/contracts.dart` | `Copyable`, `Disposable`, `Initializable` y `Refreshable`. |
| `package:msbx/exceptions.dart` | `AppException` y todas las excepciones concretas. |
| `package:msbx/extensions.dart` | Extensiones generales sobre contexto, fechas, iterables de widgets, estado y widgets. |
| `package:msbx/helpers.dart` | Layout, tema, navegación, modales y snackbars. |
| `package:msbx/services.dart` | `AppService`. |
| `package:msbx/utils.dart` | Casting, `Debugger` y `withTimeout`. |
| `package:msbx/validation.dart` | `Validator`, `ValidationRule` y todas las reglas. |

Ventajas: dependencias más explícitas en cada archivo consumidor, menos
símbolos y extensiones en su ámbito y acceso independiente de las rutas
internas. Coste: mantener y verificar más superficies públicas. Cada fachada
expone un conjunto coherente; la de validación incluye motor y reglas.

Cada fachada reexporta únicamente los archivos de su categoría en `src/`.
`msbx.dart` reexporta esas ocho fachadas, evitando inventarios duplicados.
Los imports internos siguen apuntando directamente a las implementaciones;
no dependen de las fachadas públicas.

El motivo principal es claridad, no una reducción garantizada del binario.
Flutter elimina código Dart no utilizado mediante tree shaking en
compilaciones optimizadas
([documentación de tamaño de aplicaciones](https://docs.flutter.dev/tools/devtools/app-size)).
Una fachada tampoco elimina dependencias del manifiesto ni garantiza soporte
web: eso depende de las bibliotecas que alcance.

## Uso

### Validación

```dart
import 'package:msbx/msbx.dart';

void main() {
  final email = Validator<String>()
      .required('El correo es obligatorio.')
      .email('El formato del correo no es válido.');
  final quantity = Validator<num>()
      .required('La cantidad es obligatoria.')
      .integerOnly()
      .between(1, 100);

  print(email.validate('')); // El correo es obligatorio.
  print(quantity.validate(10)); // null: válido.
}
```

`validate` puede usarse como callback `validator` de un campo de formulario
del tipo correspondiente. Las reglas se agregan a la misma instancia y se
evalúan en orden; devuelve el primer mensaje no vacío. Los mensajes vacíos o
de solo espacios se ignoran; los demás se devuelven sin recortar. Las
excepciones de una regla se propagan.

| Grupo | Reglas |
| --- | --- |
| Comunes | `required` rechaza `null`, strings vacíos o de solo espacios, e iterables/mapas vacíos. |
| Booleanos | `mustBeTrue`, `mustBeFalse`; ambas rechazan `null`. |
| Listas | `minLength`, `maxLength`, `lengthEquals`; aceptan `null`. |
| Números | `nonNegative`, `greaterThan`, `greaterOrEqual`, `lessThan`, `lessOrEqual`, `between` inclusivo, `maxDecimals`, `integerOnly`; aceptan `null`. |
| Strings | `minLength`, `maxLength`, `email`, `matches`, `shouldContain`, `shouldNotContain`. |

En strings, longitud y contenido aceptan `null`; `email` lo rechaza, y `matches`
lo compara con el string devuelto por su callback en cada validación. Combina
`required` con reglas que permitan valores ausentes. Los mensajes por defecto
están en inglés y pueden personalizarse por regla.

### Servicios

```dart
import 'package:flutter/foundation.dart';
import 'package:msbx/msbx.dart';

class CounterService extends AppService<ValueNotifier<int>> {
  CounterService() : super.lazy(() => ValueNotifier<int>(0));

  int get value => service.value;

  void increment() => service.value++;

  @override
  void onDispose(ValueNotifier<int> instance) => instance.dispose();
}

Future<void> main() async {
  final counter = CounterService();
  await counter.initialize();
  counter.increment();
  print(counter.value); // 1
  await counter.dispose();
}
```

`AppService.eager` recibe una instancia; `AppService.lazy` ejecuta su factory
durante `initialize`. En ambos casos hay que esperar la inicialización antes
de usar el getter protegido `service`. `onInitialize` y `onDispose` admiten
trabajo síncrono o asíncrono.

Las llamadas concurrentes a `initialize` comparten una operación. Un fallo
provoca limpieza y disposición permanente, preservando el error original.
`dispose` marca el servicio como dispuesto, espera la inicialización pendiente
y libera la instancia una vez. Sus errores de limpieza se propagan; otra
llamada no reintenta el hook. No se puede reinicializar un servicio dispuesto.
`AppService` no declara `implements Initializable` ni `implements Disposable`;
no hay que asumir esa relación nominal.

### Layout y widgets

En un archivo que importa `material_ui` y MSBX:

```dart
Widget buildContent(BuildContext context) {
  final spacing = responsive<double>(context, sm: 12, md: 16, lg: 24, xl: 32);
  final color = themed(context, light: Colors.black, dark: Colors.white);

  return Text('MSBX', style: TextStyle(color: color))
      .padded(EdgeInsets.all(spacing))
      .centered();
}
```

`responsive` usa ancho de `MediaQuery`, no restricciones del padre:
`sm` para menos de 600, `md` desde 600, `lg` desde 1024 y `xl` desde 1440.
Los valores omitidos heredan el definido más cercano hacia abajo. `scaledSize`
multiplica el lado más corto por una escala, `0.35` por defecto; `themed`
selecciona según el brillo del tema de `material_ui`.

`WidgetExtensions` ofrece `dismissKeyboard`, `expand`, `sized`, `centered`,
`padded`, `aligned` y `constrained`. Los wrappers conservan los requisitos
normales de Flutter; `expand` necesita un ancestro `Flex`.
`BuildContextExtensions` ofrece `theme`, `media`, `view` y `messenger`.
`safeSetState` ejecuta su callback síncrono solo mientras el estado está montado.

`IterableExtensions<T extends Widget>` construye nuevas listas con `divide`,
`around`, `addToStart` y `addToEnd`. `around` agrega el widget dos veces a una
lista vacía. Consulta la limitación de `divide` más abajo.

### Entorno

```dart
import 'package:flutter/widgets.dart';
import 'package:msbx/msbx.dart';

final class AppEnv extends Env {
  String get apiUrl => get('API_URL', defaultValue: 'http://localhost:8080');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Env.ensureInitialized(fileName: '.env');
  final env = AppEnv();
  print(env.apiUrl);
  // Iniciar aquí la aplicación consumidora.
}
```

Declara el archivo en los assets de la **aplicación consumidora**:

```yaml
flutter:
  assets:
    - .env
```

En plataformas nativas y en web debug/profile, `Env` usa `flutter_dotenv`.
En web release, `ensureInitialized` omite la carga y `get` intenta leer
configuración de compilación. Esa ruta tiene una limitación pendiente: no
debe darse por funcional sin corregirla y comprobarla en release. El fallback
personalizado solo se aplica a claves ausentes en `.env`, no a valores vacíos.
Los `.env` incluidos como assets no son almacenamiento de secretos.

### Excepciones, fechas y utilidades

`AppException` implementa `Exception`, tiene `message` y `code`, y su `toString`
devuelve el mensaje. Los mensajes son diagnósticos; la presentación decide qué
mostrar al usuario.

| Excepción | Código por defecto |
| --- | --- |
| `ArgumentException` | `argument_exception` |
| `AuthException` | `auth_exception` |
| `DuplicateEntryException` | `duplicate_entry_exception` |
| `LaunchException` | `launch_exception` |
| `NetworkException` | `network_exception` |
| `NotFoundException` | `not_found_exception` |
| `RequestTimeoutException` | `request_timeout_exception` |
| `ServerException` | `server_exception` |
| `UnimplementException` | `unimplemented_exception` |
| `UnknownException` | `unknown_exception`, personalizable |
| `ValidationException` | `validation_exception` |

`ArgumentException` añade guards `throwIfNull`, `throwIfEmpty` y `throwIfFalse`.
`throwIfEmpty` no recorta espacios. `UnknownException` requiere un argumento
posicional nullable: `UnknownException(null)` usa el mensaje por defecto.
El nombre público existente es `UnimplementException`.

`DateTimeExtensions.isToday` compara campos con la fecha local actual, sin
convertir UTC. `date` construye medianoche local con los campos originales;
`time` construye una fecha local del 1 de enero del año 0 con la hora original,
incluidos microsegundos. Ninguno de esos dos getters conserva `isUtc`.

`cast<T>` hace un cast que puede lanzar un error; `tryCast<T>` devuelve `null`
si el tipo no coincide. `withTimeout` limita la espera a diez segundos por
defecto y lanza `TimeoutException`; no cancela la operación original ni la
convierte en `RequestTimeoutException`.

`Debugger` ofrece `log`, `warning`, `error`, `exception`, `value`, `json`,
`trace`, `ensure` y `time`. Los logs solo se emiten en debug; `ensure` depende
de las aserciones. `time` ejecuta y mide la acción en todos los modos, conserva
su resultado síncrono/asíncrono y propaga sus errores.

### Navegación, modales y snackbars

`pageOf<T>` crea páginas Cupertino en iOS y Material en las demás plataformas
nativas; `transition: false` elimina transiciones. `showModalDialog` y
`showModalPage` adaptan la presentación a iOS cuando `adaptive` está habilitado.
Los tres helpers de modales devuelven el resultado del cierre.

`showModalSheet` usa `showModalBottomSheet` de Material en todas las plataformas,
incluido iOS, sin consultar la plataforma. Su parámetro `adaptive` está obsoleto,
se ignora y debe omitirse en las llamadas. `draggable` controla el arrastre para
cerrar y la barra personalizada; `dismissible` controla el cierre al tocar fuera.

Los modales usan el navegador raíz. La página Cupertino habilita navegación
anidada; la Material ocupa el 93 % de la altura de pantalla. `showModalPage`
elimina primero el snackbar actual, por lo que necesita un `ScaffoldMessenger`
antes de abrirse. Su parámetro `draggable` controla el arrastre en Cupertino
y `isDismissible` en Material; no configura `enableDrag` en la rama Material.

`showSnackbar` oculta el snackbar activo y muestra otro con indicador de carga
y cierre opcionales, durante cuatro segundos por defecto. `hideSnackbar`
oculta con animación y `removeSnackbar` retira inmediatamente. Las tres
funciones requieren un `ScaffoldMessenger` de `material_ui` en el contexto.

## Evaluación y pendientes

La base es apropiada para su tamaño: responsabilidades reconocibles, API
centralizada, contratos pequeños, validación extensible y ciclo de vida
encapsulado. Antes de añadir capas, conviene reforzar cobertura y corregir
estos límites concretos:

1. **Configuración web release:** `Env.get` usa `String.fromEnvironment(key)`
   sin `const` y con clave en tiempo de ejecución. Dart solo garantiza ese
   constructor en invocaciones constantes
   ([referencia oficial](https://api.dart.dev/dart-core/String/String.fromEnvironment.html)).
   Además, esa rama no pasa `defaultValue`; su fallback es `''`.
2. **Helpers web:** `showModalDialog`, `showModalPage` y `pageOf` con
   transiciones consultan `Platform.isIOS` de `dart:io`, incompatible con
   ejecución en web. En esos dos helpers de modales, `adaptive: false` no evita
   la consulta porque se evalúa primero. `showModalSheet` no hace esa consulta.
   Esto no implica que todas las utilidades fallen en web, pero tampoco
   permite anunciar soporte web integral.
3. **Separadores filtrados:** `divide` elimina siempre el último elemento
   generado. Si `filterFn` devuelve `false` para el último índice, se elimina
   el último widget original. Sin filtro, el comportamiento es el esperado.
4. **Validación limitada:** `email` restringe el segmento final del dominio
   a entre dos y cuatro caracteres; la longitud de strings cuenta unidades
   UTF-16; `maxDecimals` cuenta caracteres después del punto en `toString()`,
   sin normalizar notación científica ni representación de punto flotante.
   No equivalen a validadores universales.
5. **Cobertura:** `test/msbx_test.dart` es un test vacío, sin assertions ni uso
   de MSBX. Que pase no comprueba el paquete. Priorizar pruebas de concurrencia
   y fallos de `AppService`, reglas de validación, límites responsive y
   regresiones de los problemas anteriores.
6. **Metadatos:** falta determinar y comprobar el mínimo efectivo de Flutter.
   `LICENSE` sigue siendo un placeholder y `homepage` está vacío. La licencia
   requiere una decisión del propietario; no se presume ninguna.

Son pendientes observados, no patrones que deban replicarse. Las fachadas
por categoría conservan las firmas y el comportamiento de las implementaciones;
no corrigen estas limitaciones.

## Desarrollo

Lee `AGENTS.md` antes de ampliar el paquete. Mantén comentarios y
Dartdoc en inglés, siguiendo el código existente, y actualiza ejemplos y
exports cuando cambie la API.

```sh
flutter pub get
dart format --output=none --set-exit-if-changed lib test
flutter analyze --no-pub
flutter test --no-pub
dart doc --output /tmp/msbx-api
```

El análisis incluye `flutter_lints`. Cada API se documenta junto a su
declaración con `///`; este README explica cómo combinarlas. El changelog
registra cambios sin atribuir publicaciones o fechas no confirmadas.
