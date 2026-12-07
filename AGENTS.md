# Guía técnica de MSBX para agentes

Esta guía describe el paquete tal como está implementado y las convenciones
para mantenerlo. Sirve también como referencia al trabajar en una aplicación
que depende de MSBX. Las instrucciones explícitas del propietario prevalecen
sobre esta guía. Verifica las firmas de la versión instalada antes de usar una
API; no deduzcas funcionalidad a partir del nombre de una clase o de comentarios
que puedan haber quedado desactualizados.

## Alcance, permisos y flujo de trabajo

- MSBX es un paquete privado Flutter, versión declarada `0.1.0`, con
  `publish_to: none`. No contiene una aplicación ejecutable ni un `main`.
- Lee [LICENSE](LICENSE). El uso exige autorización previa y por escrito.
  En una aplicación consumidora, integrar MSBX no autoriza modificar su copia,
  parchear la caché de Pub, redistribuir el paquete ni crear un fork. Crear un
  fork y modificarlo requiere los permisos específicos descritos en la licencia.
  El mantenimiento encargado por el titular se rige por sus instrucciones.
- Antes de editar el paquete, lee `README.md`, `pubspec.yaml`,
  `analysis_options.yaml`, `lib/msbx.dart` y los archivos relacionados. Comprueba
  `git status --short` y respeta cambios existentes del propietario.
- Trabaja sobre el problema solicitado. Documentar no autoriza correcciones de
  comportamiento, renombres de API ni rediseños de arquitectura.
- No publiques, cambies versión o licencia ni inventes autoría, contactos,
  fechas de publicación o URLs como efecto secundario de otra tarea.
- Código, identificadores, comentarios y Dartdoc permanecen en inglés. README,
  esta guía y el changelog se mantienen en español.

## Entorno y dependencias

El manifiesto requiere Dart `^3.14.0` y Flutter `>=3.50.1`. El código utiliza
sintaxis moderna como `const new(...)` y `new lazy(...)` en declaraciones de
constructores. No la reescribas para acomodar un SDK antiguo; usa uno compatible.
Las llamadas a esos constructores conservan formas como `PromptDialog(...)`,
`PromptDialog.adaptive(...)` y `super.lazy(...)`.

| Dependencia | Uso real |
| --- | --- |
| `flutter` del SDK | Framework, widgets y `foundation.dart`. |
| `material_ui ^1.7.0` | Tipos, temas y componentes Material de la capa visual. |
| `cupertino_ui ^1.1.3` | Presentación Cupertino y APIs usadas por archivos visuales. |
| `lucide_flutter ^1.77.0` | Iconos predefinidos de `NavigationButton`. |
| `flutter_test` del SDK | Infraestructura de tests; hay pruebas de widgets para `AnimatedChild` y un test de plantilla vacío. |
| `flutter_lints ^6.0.0` | Reglas base de análisis. |

- No hay `flutter_dotenv`, carga de `.env`, assets de configuración ni `Env`.
- No hay cliente HTTP, base de datos, almacenamiento, autenticación, gestor de
  estado, localizador de servicios, contenedor de DI, router de aplicación,
  repositorios ni casos de uso. `AppService` es una base de ciclo de vida.
- MSBX no reexporta dependencias completas. La app declara las dependencias que
  importa directamente. No mezcles los tipos Material/Cupertino de estas
  bibliotecas con los del SDK suponiendo que son intercambiables.
- `uses-material-design: false` no incluye la fuente Material Icons. La app
  debe proporcionarla si utiliza APIs que la necesitan, como el cierre del
  snackbar. Los iconos de `NavigationButton` proceden de Lucide.
- `assets/images/noise.png` es una textura PNG de 256 × 256 declarada en el
  manifiesto. Acrylic la carga mediante `AssetImage(..., package: 'msbx')`;
  la app no necesita volver a declararla como asset propio.
- `analysis_options.yaml` incluye `flutter_lints`, ignora
  `unnecessary_import` y `use_build_context_synchronously`, conserva las comas
  finales y activa `unnecessary_type_name_in_constructor`. No amplíes las
  supresiones globales para facilitar cambios ni interpretes esas dos
  supresiones como garantía de que cualquier import o uso de contexto es seguro.

## Entradas públicas e integración

| Import `package:msbx/…` | API expuesta |
| --- | --- |
| `msbx.dart` | Reexporta las ocho categorías siguientes, de `config` a `validation`. |
| `config.dart` | Solo `Breakpoints`. |
| `contracts.dart` | `Copyable`, `Disposable`, `Initializable`, `Refreshable`. |
| `exceptions.dart` | `AppException` y las diez excepciones concretas de la tabla posterior. |
| `extensions.dart` | `BuildContextExtensions`, `DateTimeExtensions`, `IterableExtensions`, `StateExtensions`, `WidgetExtensions`. |
| `helpers.dart` | Layout, selección por tema, páginas, modales y snackbars. |
| `services.dart` | `AppService<T extends Object>`. |
| `utils.dart` | `cast`, `tryCast`, `withTimeout`, `Debugger`. |
| `validation.dart` | `ValidationRule`, `Validator`, `CommonRules`, `BoolRules`, `ListRules`, `NumRules`, `StringRules`. |
| `widgets.dart` | Los widgets, modelos y controlador de animación del inventario posterior. **No es reexportado por `msbx.dart`.** |

Para usar helpers y widgets juntos:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:msbx/helpers.dart';
import 'package:msbx/widgets.dart';
```

- Consumidores y tests públicos importan estas entradas, nunca
  `package:msbx/src/...` ni rutas relativas que atraviesen el límite de `lib`.
- `Env`, `ArgumentException`, sus guards y `Debugger.ensure` fueron eliminados.
  No los propongas en ejemplos nuevos. `UnknownException` requiere un mensaje
  posicional nullable, por ejemplo `UnknownException(null)`.
- Usar una fachada más pequeña limita los símbolos en ámbito; no elimina
  dependencias del manifiesto ni garantiza soporte de una plataforma.
- No cambies el agregador para incluir widgets como corrección incidental.
  El mapa anterior describe los exports actuales, incluso si algún Dartdoc
  afirma que `msbx.dart` expone toda la API.

## Organización e imports internos

| Ruta | Responsabilidad |
| --- | --- |
| `lib/msbx.dart` | Agregador de las ocho fachadas originales. |
| `lib/{config,contracts,exceptions,extensions,helpers,services,utils,validation,widgets}.dart` | Nueve fachadas por categoría, con exports explícitos. |
| `lib/src/config/` | Umbrales de layout. |
| `lib/src/contracts/` | Interfaces de capacidades sin implementación. |
| `lib/src/exceptions/` | Jerarquía `AppException`. |
| `lib/src/extensions/` | Extensiones generales sobre tipos existentes. |
| `lib/src/helpers/` | Funciones de layout, tema, navegación y feedback. |
| `lib/src/services/` | Ciclo de vida de servicios. |
| `lib/src/utils/` | Casting, depuración y asincronía. |
| `lib/src/validation/` | Motor y reglas de validación, incluidas sus extensiones. |
| `lib/src/widgets/` | Widgets reutilizables y sus modelos/controladores asociados. |
| `assets/images/` | Textura de ruido utilizada por Acrylic. |
| `test/` | Tests con sufijo `_test.dart`. |

- Mantén la organización por responsabilidad. No crees `core/`, `common/`,
  `shared/`, `domain/`, `data/`, `presentation/` ni carpetas por feature para
  reorganizar el paquete sin una solicitud que lo justifique.
- Cada archivo contiene un concepto principal o funciones relacionadas. Usa
  `snake_case`, sin repetir la categoría: `contracts/copyable.dart`,
  `services/app.dart`; conserva compuestos como `request_timeout.dart`,
  `duplicate_entry.dart` y `build_context.dart`.
- Layout y responsive viven en `helpers/layout.dart`, tema en
  `helpers/theme.dart`, umbrales en `config/breakpoints.dart` y reglas de
  validación en `validation/`, no en `extensions/`.
- Dentro de `lib/src`, usa imports relativos directos entre implementaciones:
  `import 'validator.dart';`, `import '../config/breakpoints.dart';`.
  SDK y terceros usan `dart:` y `package:`.
- No añadas imports de `msbx.dart` ni de fachadas desde implementaciones. Existe
  una excepción actual en `helpers/modal.dart`, que importa
  `package:msbx/widgets.dart` para `Surface` y `DragHandle`; no la reproduzcas
  ni la refactorices fuera de alcance.
- Al añadir una API autorizada, expórtala explícitamente desde su categoría.
  Cada fachada expone solo su categoría. No dupliques exports de `src/` en el
  agregador ni añadas fachadas por archivo o `part`/`part of`.
- Mantén sin UI contratos, excepciones, validación, fechas, casting, timeouts y
  breakpoints. `AppService` y `Debugger` usan `flutter/foundation.dart`.
  El paquete completo sigue requiriendo Flutter.
- Reutiliza dependencias y abstracciones existentes. No cambies SDK, lints,
  bibliotecas de UI ni añadas frameworks como efecto secundario de otra tarea.

## Contratos y ciclo de vida

Los cuatro contratos son `abstract interface class`:

| Contrato | Firmas |
| --- | --- |
| `Copyable<T extends Object>` | `T copyWith()`; una implementación puede añadir parámetros opcionales propios. |
| `Initializable` | `bool get isInitialized`; `FutureOr<void> initialize()`. |
| `Disposable` | `bool get isDisposed`; `FutureOr<void> dispose()`. |
| `Refreshable` | `Future<void> refresh()`. |

`AppService<T extends Object>` es abstracta y no declara nominalmente
`implements Initializable` ni `implements Disposable`.

- `AppService.eager(T instance)` guarda una instancia existente, pero no la
  inicializa automáticamente.
- `AppService.lazy(FutureOr<T> Function() factory)` difiere su creación hasta
  `initialize()`; el factory puede ser síncrono o asíncrono.
- `Future<void> initialize()` y `Future<void> dispose()` son `@nonVirtual`.
  No los sobrescribas. Extiende `onInitialize(T)` y `onDispose(T)`, ambos
  protegidos y con retorno `FutureOr<void>`.
- El getter protegido `T get service` lanza `StateError` antes de inicializar
  o después de disponer. Expón operaciones de dominio desde la subclase;
  no conviertas la instancia encapsulada en un campo público.
- Llamadas concurrentes a `initialize` comparten una operación. Después de
  inicializar, otra llamada completa sin repetir el hook.
- Un fallo de creación o inicialización dispone permanentemente el servicio.
  Si existe una instancia, intenta liberarla. Un error de limpieza en ese
  camino no sustituye al error original de inicialización.
- `dispose` marca el servicio como dispuesto inmediatamente, espera la
  inicialización pendiente y comparte la operación entre llamadas. Limpia la
  referencia antes de ejecutar `onDispose`; sus errores se propagan y otra
  llamada no reintenta el hook.
- `isInitialized` solo es verdadero si se inicializó y no está dispuesto.
  `isDisposed` es irreversible: reinicializar devuelve un futuro con
  `StateError`. Para otro ciclo de vida crea otro servicio.

## Validación

```dart
typedef ValidationRule<T> = String? Function(T? value);
```

`Validator<T>` es `final`, tiene constructor implícito sin argumentos y una
lista interna mutable. `addRule(ValidationRule<T>)` devuelve la misma instancia.
`String? validate(T? value)` evalúa en orden y devuelve el primer mensaje cuyo
`trim()` no esté vacío, conservando el mensaje original sin recortarlo. Ignora
`null`, strings vacíos y mensajes de solo espacios; propaga errores de las
reglas. Sin reglas acepta cualquier valor, incluido `null`.

| Extensión | Reglas y tratamiento de ausencia/límites |
| --- | --- |
| `CommonRules<T>` | `required([message])` rechaza `null`, strings vacíos o de solo espacios, iterables vacíos y mapas vacíos. `false` y `0` son valores presentes. |
| `BoolRules` sobre `Validator<bool>` | `mustBeTrue([message])` y `mustBeFalse([message])`; ambas rechazan `null`. |
| `ListRules<T>` sobre `Validator<List<T>>` | `minLength(min, [message])`, `maxLength(max, [message])`, `lengthEquals(length, [message])`; aceptan `null`, con límites mínimo/máximo inclusivos. |
| `NumRules` sobre `Validator<num>` | `nonNegative`, `greaterThan`, `greaterOrEqual`, `lessThan`, `lessOrEqual`, `between`, `maxDecimals`, `integerOnly`; todas aceptan `null`. `greaterThan` y `lessThan` son estrictas; `between(min, max)` incluye ambos límites. |
| `StringRules` sobre `Validator<String>` | `minLength`, `maxLength`, `email`, `matches`, `shouldContain`, `shouldNotContain`. Longitud y contenido aceptan `null`; `email` y `matches` lo rechazan. |

- Los mensajes son argumentos posicionales opcionales, no un parámetro nombrado
  `message`. En reglas parametrizadas se pasan después de los límites/patrones.
- `matches(String Function() otherValueGetter, [String message])` consulta el
  callback cada vez que valida; compara igualdad exacta.
- `shouldContain` y `shouldNotContain` reciben un `Pattern`. Un string usa
  coincidencia sensible a mayúsculas; con `RegExp` se respetan sus opciones.
- La longitud de strings cuenta unidades UTF-16, sin recortar espacios.
  `email` rechaza ausencia y comprueba un formato simplificado sin normalizar.
  `maxDecimals` cuenta caracteres tras el punto en `toString()`.
- No asumas validación de parámetros de configuración, normalización,
  acumulación de errores, asincronía o validación completa de datos externos.
- Encadena reglas sobre una instancia creada fuera de reconstrucciones repetidas
  y usa `.validate` como callback de formulario cuando coincidan los tipos.
  Añade `.required()` explícitamente donde los valores ausentes sean inválidos.
- Conserva mensajes predeterminados en inglés y permite personalizarlos.
  Nuevas reglas son extensiones tipadas en `validation/`; documenta `null`,
  valores vacíos y límites, sin imponer obligatoriedad accidentalmente.

## Excepciones

`AppException` es abstracta, implementa `Exception`, tiene campos finales
`String message` y `String code`, constructor const y `toString() => message`.
No convierte automáticamente errores de terceros ni los muestra en UI.

| Clase concreta final | Constructor y código por defecto |
| --- | --- |
| `AuthException` | Mensaje posicional opcional nullable; `auth_exception`. |
| `DuplicateEntryException` | Mensaje posicional requerido; `duplicate_entry_exception`. |
| `LaunchException` | Mensaje posicional opcional nullable; `launch_exception`. |
| `NetworkException` | Mensaje posicional opcional nullable; `network_exception`. |
| `NotFoundException` | Mensaje posicional requerido; `not_found_exception`. |
| `RequestTimeoutException` | Mensaje posicional opcional nullable; `request_timeout_exception`. |
| `ServerException` | Mensaje posicional opcional nullable; `server_exception`. |
| `UnimplementException` | Mensaje posicional opcional nullable; `unimplemented_exception`. |
| `UnknownException` | Mensaje posicional requerido nullable; código nombrado opcional nullable, `unknown_exception`. |
| `ValidationException` | Mensaje posicional requerido; `validation_exception`. |

Conserva nombres, constructores const, códigos y nullability. El nombre existente
es `UnimplementException`. Los mensajes son diagnósticos; la app decide su
presentación y localización, sin acoplarla a esta jerarquía.

## Layout, tema y extensiones

`Breakpoints.small = 600.0`, `medium = 1024.0`, `large = 1440.0`, en píxeles
lógicos; son constantes estáticas, sin configuración por instancia.

```dart
final value = responsive<double>(context, fallback: 16, sm: 12, lg: 24);
```

`responsive<T>` requiere `fallback`; `sm`, `md`, `lg` y `xl` son opcionales.
Usa el ancho de `MediaQuery`, con tramos `<600`, `[600,1024)`, `[1024,1440)`
y `>=1440`. Devuelve el valor del tramo o `fallback`, sin buscar otro tramo.
En el ejemplo, un ancho de 1500 devuelve 16, aunque exista `lg: 24`.
No sustituyas el ancho de pantalla por restricciones del padre silenciosamente.

`scaledSize(context, scale: 0.35)` multiplica el lado más corto de `MediaQuery`
por la escala. `themed<T>(context, light: ..., dark: ...)` usa el brillo del tema
`material_ui` y exige ambos valores.

| Extensión | Miembros y requisitos |
| --- | --- |
| `BuildContextExtensions` | `theme`, `media`, `view`, `messenger`, delegados a `Theme.of`, `MediaQuery.of`, `View.of`, `ScaffoldMessenger.of`. Conservan requisitos de ancestros. |
| `DateTimeExtensions` | `isToday` compara campos con la fecha local actual, sin convertir UTC; `date` construye medianoche local; `time` construye una fecha local del 1 de enero del año 0, conservando microsegundos. Ninguno de los dos últimos conserva `isUtc`. |
| `IterableExtensions<T extends Widget>` | `divide`, `around`, `addToStart`, `addToEnd` devuelven nuevas listas. `around` añade dos elementos incluso a una lista vacía. Véase el fallo de `divide` más abajo. |
| `StateExtensions` | `safeSetState(VoidCallback)` solo ejecuta el callback si está montado; el callback debe ser síncrono. No cancela tareas asíncronas. |
| `WidgetExtensions` | `dismissKeyboard`, `expand`, `sized`, `constrained`, `centered`, `padded`, `aligned`, `opacified`, `rotate`, `translate`, `scale`, `scaleAxes`, `flip`. |

`expand([flex = 1])` crea `Expanded` y requiere colocación válida bajo `Flex`.
`centered` y `aligned` admiten factores de ancho/alto. `opacified` no bloquea
punteros; sus valores deben estar entre 0 y 1. Las transformaciones no cambian
el espacio reservado por el layout; `rotate` recibe radianes y las
transformaciones admiten control de hit testing. Conserva helpers como funciones
y extensiones, sin convertirlos en servicios o singletons.

## Navegación, modales y snackbars

| Helper | Contrato y comportamiento |
| --- | --- |
| `pageOf<T>(Widget child, {bool transition = true})` | Devuelve `CupertinoPage` en iOS y `MaterialPage` en otras plataformas nativas. Con `transition: false` devuelve una página privada con ambas duraciones a cero y evita consultar la plataforma. |
| `showModalDialog<T>` | Requiere `builder`; `dismissible = true`, `adaptive = true`. Cupertino en iOS si es adaptativo, Material en otro caso; usa navegador raíz y devuelve `Future<T?>`. |
| `showModalSheet<T>` | Requiere `WidgetBuilder`; admite `borderRadius`, `padding`, `margin`, `constraints`, `border`, `dismissible = true`, `draggable = true`. Siempre Material con navegador raíz, scroll controlado, fondo y barrera transparentes, superficie Acrylic y radio superior predeterminado de 24. Devuelve `Future<T?>`. |
| `showModalPage<T>` | Requiere `builder`; `draggable = true`, `adaptive = true`. Retira primero el snackbar actual. En iOS adaptativo usa hoja Cupertino con navegación anidada; en Material usa navegador raíz y altura del 93 % de pantalla. Devuelve `Future<T?>`. |
| `showSnackbar` | Mensaje posicional; `behavior = SnackBarBehavior.fixed`, `loading = false`, `closable = true`, `duration = 4` en segundos. Oculta el anterior antes de mostrar el nuevo. |
| `hideSnackbar` / `removeSnackbar` | Ocultan con animación o retiran inmediatamente el snackbar actual. |

- `showModalSheet.adaptive` está obsoleto y se ignora; omítelo. `draggable`
  controla `enableDrag` y la presencia del `DragHandle`; `dismissible` controla
  el toque exterior. La hoja no consulta `Platform`, pero requiere las APIs,
  tema y ancestros Material correspondientes.
- En `showModalPage`, `draggable` controla el arrastre Cupertino, pero en
  Material se pasa a `isDismissible`, no a `enableDrag`. No prometas que
  desactivarlo elimina todos los gestos de arrastre en Material.
- Los snackbars y `showModalPage` requieren `ScaffoldMessenger` de `material_ui`.
  Todos los modales requieren navegación y configuración visual apropiadas.
- `showModalDialog` y `showModalPage` evalúan `Platform.isIOS` antes de
  `adaptive`; ponerlo a `false` no evita esa consulta ni resuelve web.

## Widgets, modelos y controlador

Todos se importan desde `package:msbx/widgets.dart`.

| API | Uso y semántica |
| --- | --- |
| `ContentDialog` / `.adaptive` | `builder` requerido; `alignment` y `elevation` solo afectan a Material. El constructor normal elige Material y el adaptativo Cupertino en iOS. |
| `PromptDialog<T>` / `.adaptive` | `title`, `message` opcionales; `actions` vacía por defecto. Sus acciones cierran el navegador raíz con su valor. Cupertino en iOS adaptativo; Material en otro caso. |
| `PromptDialogAction<T>` | Modelo const con `value`, `label` requeridos; `isDefault = false`, `isDestructive = false`. El widget aplica énfasis y color según esos flags. |
| `PickerSheet<T>` / `.adaptive` | `onChanged`, `items` requeridos, `looping = false`. Usa el primer `isSelected` o índice 0. Cupertino adaptativo en iOS y radios en otro caso; no abre ni cierra una ruta por sí solo. |
| `PickerSheetItem<T>` | Modelo const con `value`, `label` requeridos e `isSelected = false`. |
| `FillScrollView` | `child` requerido; `primary` nullable, `reverse = false`, `padding = EdgeInsets.zero`, `direction = Axis.vertical`. Usa `CustomScrollView`, física siempre desplazable y `SliverFillRemaining(hasScrollBody: false)`; necesita restricciones válidas para el viewport. |
| `ModalToolbar` | `title`, `leading`, `trailing`, `padding` opcionales; `height = 48`, `spacing = 12`. Implementa `PreferredSizeWidget`, pero no impone por sí misma esa altura. |
| `DragHandle` | Indicador visual, sin gestos. `width = 48`, `height = 4`, margen vertical de 12 por defecto y color del tema con alpha 0.6. |
| `NavigationButton<T extends Object>` | Constructor normal requiere `onPressed` nullable y `child`; sin callback queda deshabilitado. `.back` y `.close` usan `Navigator.pop<T>(result)`; `rootNavigator = false` selecciona el navegador cercano. |
| `AnimatedChild.scale` | `child` requerido; `begin = 1`, `end = 0.7`, `curve = Curves.easeInOut`, `duration = 2 s`, `controller` opcional. Comienza a repetir en ambos sentidos automáticamente, incluso con controlador externo. |
| `MotionController` | `ChangeNotifier` que se conecta a un `AnimatedChild`; `isAttached`, `isAnimating`, `forward`, `reverse`, `repeat(reverse: true)`, `stop`, `reset`. Sin conexión, los comandos no actúan. |

- `PickerSheet.items` debe ser no vacía. La rama de radios accede directamente
  al primer valor; no hay validación defensiva. `onChanged` informa cambios,
  no garantiza notificación inicial. `looping` solo afecta a Cupertino.
- `NavigationButton` admite `result`, `tooltip`, `style`, `rootNavigator`.
  En la variante custom, `result` y `rootNavigator` no ejecutan acciones;
  todo depende del callback. Los tooltips por defecto son strings literales
  `'Back'` y `'Close'`, no traducciones automáticas. Para localizarlos pasa
  `tooltip`. No hay `routerProvider` ni dependencia de un router externo.
- En `PromptDialog`, usa el contexto de la ruta y considera que los botones
  apuntan al navegador raíz. No anides su cierre bajo otro navegador esperando
  que cambie ese destino automáticamente.
- Un `MotionController` debe asociarse a un solo widget; existe una assertion
  de conexión única. Quien crea el controlador externo debe disponerlo.
  `AnimatedChild` libera su propio `CurvedAnimation` y `AnimationController` al
  desmontarse. Los listeners del controlador externo notifican conexiones y
  desconexiones, no cada cambio de reproducción o frame.
- Actualizar `AnimatedChild.begin`, `end` o `curve` conserva la posición del
  controlador y si está reproduciendo o detenido; la escala se recalcula con
  los nuevos parámetros y puede cambiar de inmediato. No se reinicia el ciclo.
  La curva interna se crea una sola vez y se actualiza sin acumular listeners.
- Cambiar `duration` configura los siguientes comandos de reproducción. Una
  repetición ya activa conserva su período hasta llamar otra vez a
  `MotionController.repeat`; cambiar el controlador externo tampoco reinicia
  la animación.

### Superficies

`Surface` es abstracta y expone factories const y subclases finales:

| Factory / clase | Valores predeterminados |
| --- | --- |
| `Surface.cupertino` / `CupertinoSurface` | `blurSigma = 24`, `saturation = 1.8`, alpha de tint por defecto 0.40, brillo y gradiente según tema. |
| `Surface.acrylic` / `AcrylicSurface` | `blurSigma = 30`, `saturation = 1.4`, alpha 0.50, `noiseOpacity = 0.015`. |
| `Surface.glass` / `GlassSurface` | `blurSigma = 12`, `saturation = 1.2`, alpha 0.12 y gradiente según tema. |

Todas requieren `child` y admiten `tint`; si se proporciona se usa directamente.
Aplican filtros al fondo mediante `BackdropFilter`, decoración y `ClipRect`,
no un efecto nativo del sistema operativo. `blurSigma` y `saturation` tienen
assertions de no negatividad; `noiseOpacity` debe estar entre 0 y 1, y cero
omite la textura. Para esquinas redondeadas usa recorte externo: `Surface`
solo recorta un rectángulo. Evalúa el coste del desenfoque en la app consumidora.

## Utilidades

- `cast<T>(dynamic)` usa `as T` y puede lanzar un error de tipo.
  `tryCast<T>(dynamic)` usa `is T` y devuelve `null` si no coincide.
- `withTimeout<T>(Future<T>, {Duration timeout = const Duration(seconds: 10)})`
  delega en `Future.timeout`. No cancela el trabajo original ni traduce
  `TimeoutException` a `RequestTimeoutException`.
- `Debugger` tiene métodos estáticos `log`, `warning`, `error`, `exception`,
  `value`, `json`, `trace` y `time`. Los logs solo se emiten en debug; `json`
  intenta serializar y usa la representación de string si falla.
- `Debugger.time<T>(String label, FutureOr<T> Function() action)` ejecuta y mide
  en todos los modos, conserva retorno síncrono/asíncrono y propaga errores.
  No elimines la ejecución de `action` en release.

## Pendientes observados: no convertirlos en patrones

Esta lista procede de la revisión del código. No implica que se hayan corregido
los problemas ni sustituye pruebas de regresión.

1. **Web:** `helpers/modal.dart`, `helpers/navigation.dart`, `ContentDialog`,
   `PromptDialog` y `PickerSheet` usan `dart:io` y `Platform.isIOS`. En los
   diálogos y picker se consulta la plataforma incluso con el constructor normal
   o adaptación desactivada, por el orden de los operandos. `pageOf` evita la
   consulta solo con `transition: false`. No anuncies soporte web integral ni
   una matriz de plataformas validada.
2. **`divide` con filtro:** elimina siempre el último elemento generado. Si el
   filtro rechaza el último índice, desaparece el último widget original en
   lugar de un separador. Sin filtro conserva los widgets originales.
3. **Recursos de `PickerSheet`:** la rama Cupertino crea un
   `FixedExtentScrollController` dentro de `build` y no gestiona explícitamente
   su disposición. Revisar su propiedad y ciclo de vida antes de ampliar esa API.
4. **Validación limitada:** email con segmento final del dominio de 2 a 4
   caracteres; longitud UTF-16; decimales según texto, sin normalizar notación
   científica ni punto flotante. Las comparaciones numéricas no validan de forma
   general finitud, `NaN` o la coherencia de los límites recibidos.
5. **Dartdoc desactualizado:** `config.dart` aún menciona `Env`;
   la descripción privada de
   `PromptDialog._buildAction` invierte los tipos de botones respecto al código.
   No reproduzcas esas afirmaciones. Algunos miembros de widgets recientes
   todavía carecen de documentación completa.
6. **Cobertura:** `test/animated_child_test.dart` comprueba cambios de escala y
   curva durante reproducción, conservación del estado detenido, transferencia
   de controlador, nueva duración en reproducción posterior y desconexión al
   desmontar. `test/msbx_test.dart` sigue siendo una plantilla sin assertions.
   Estas pruebas no cubren el resto del paquete ni verifican múltiples
   plataformas.

Corrige estos puntos cuando la tarea lo abarque, con pruebas públicas
proporcionales y documentación del efecto. No los perpetúes como requisitos ni
rediseñes el paquete como parte de una corrección puntual.

## Estilo y verificación al mantener MSBX

- Conserva modificadores, genéricos, nullability, nombres, parámetros y códigos
  públicos salvo cambio autorizado. No conviertas `Validator` en inmutable,
  asíncrono o acumulador de errores como refactor incidental.
- Usa `///` para nuevas APIs públicas: clases, interfaces, extensiones,
  typedefs, constructores, métodos, getters y funciones. Un override evidente
  puede heredar documentación; documenta cambios semánticos.
- Describe defaults, mutabilidad, errores, asincronía, ancestros y plataformas.
  Enlaza símbolos en ámbito con Dartdoc y usa backticks para los demás; no
  añadas imports de ejecución solo para resolver enlaces documentales.
- Actualiza README y changelog al cambiar el uso público. No inventes versiones
  publicadas, fechas de release, autoría ni licencias de recursos de terceros.
- No edites manualmente `.metadata`, `.dart_tool/`, `build/`, cachés ni archivos
  generados, ni los agregues a Git. Respeta las exclusiones existentes, incluido
  `pubspec.lock`.

Desde la raíz, con dependencias resueltas:

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze --no-pub
flutter test --no-pub
```

Ejecuta `flutter pub get` si faltan dependencias o cambió el manifiesto. Para
cambios de Dartdoc, genera la referencia temporal y revisa los avisos pertinentes:

```sh
dart doc --output /tmp/msbx-api
```

No agregues la documentación generada al repositorio. Cambios de comportamiento
requieren tests de contratos públicos, límites y errores; para ciclo de vida
incluye concurrencia, fallos y disposición durante inicialización, además del
caso exitoso. No añadas tests vacíos ni pruebas artificiales para cambios solo
documentales. En una aplicación consumidora, ejecuta también sus propias
comprobaciones de integración y plataforma.

La entrega debe resumir cambios, verificaciones ejecutadas y límites pendientes.
Si una comprobación falla o no puede ejecutarse, indica exactamente cuál y por
qué; nunca presentes el test de plantilla como cobertura funcional.
