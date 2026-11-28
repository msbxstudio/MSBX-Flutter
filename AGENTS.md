# Instrucciones para trabajar en MSBX

Estas instrucciones aplican a todo el repositorio. Recogen la organización y
las convenciones observadas para que el crecimiento sea consistente. Las
instrucciones explícitas del propietario para una tarea prevalecen sobre esta
guía; no interpretes una preferencia de la IA como una decisión del proyecto.

## Propósito y alcance

- MSBX es un paquete privado de utilidades Flutter, no una aplicación.
- Conserva `publish_to: none`. No publiques, cambies licencia o versiones,
  ni inventes autoría o URLs como parte de una tarea no relacionada.
- Trabaja sobre el problema pedido. Documentar no autoriza cambios de
  comportamiento, renombres públicos ni rediseños de arquitectura.
- Antes de editar, lee `README.md`, `pubspec.yaml`, `analysis_options.yaml`,
  `lib/msbx.dart` y los archivos cercanos al cambio. Comprueba el estado de Git
  y respeta cambios existentes del propietario.

## Organización obligatoria

| Ruta | Contenido |
| --- | --- |
| `lib/msbx.dart` | Fachada pública agregada que reexporta las ocho fachadas por categoría. |
| `lib/{config,contracts,exceptions,extensions,helpers,services,utils,validation}.dart` | Fachadas públicas por categoría; solo documentación y exports explícitos de su directorio en `src/`. |
| `lib/src/config/` | Configuración de entorno y constantes de layout. |
| `lib/src/contracts/` | Interfaces de capacidades reutilizables, sin implementación. |
| `lib/src/exceptions/` | `AppException` y excepciones concretas de aplicación. |
| `lib/src/extensions/` | Extensiones generales sobre tipos existentes. |
| `lib/src/helpers/` | Funciones Flutter de presentación, layout, tema y navegación. |
| `lib/src/services/` | Abstracciones de ciclo de vida de servicios. |
| `lib/src/utils/` | Funciones transversales de casting, depuración y asincronía. |
| `lib/src/validation/` | `Validator`, `ValidationRule` y reglas de validación por tipo. |
| `test/` | Pruebas del comportamiento público con sufijo `_test.dart`. |

- Usa el directorio existente correspondiente. No crees `core/`, `common/`,
  `shared/`, `domain/`, `data/`, `presentation/`, carpetas por feature ni capas
  de repositorios/use cases para reorganizar el paquete sin una solicitud
  que lo justifique.
- Cada archivo contiene un concepto principal o funciones relacionadas.
  No unifiques todo en una biblioteca gigante ni crees un archivo por función
  por preferencia personal.
- Los archivos usan `snake_case` sin sufijos que repitan la categoría:
  `contracts/copyable.dart`, no `copyable_contract.dart`; `services/app.dart`,
  no `app_service.dart`.
- Conserva nombres compuestos significativos como `request_timeout.dart`,
  `duplicate_entry.dart` y `build_context.dart`.
- Las extensiones de validación viven en `validation/`, no en `extensions/`.
  Sizing y responsive comparten `helpers/layout.dart`; el tema vive en
  `helpers/theme.dart`. Los umbrales están en `config/breakpoints.dart`.

## API pública e imports

- Las entradas públicas son `package:msbx/msbx.dart` y las ocho fachadas por
  categoría: `config.dart`, `contracts.dart`, `exceptions.dart`, `extensions.dart`,
  `helpers.dart`, `services.dart`, `utils.dart` y `validation.dart`.
  Consumidores y pruebas de API usan esas entradas, no `package:msbx/src/...`.
- Dentro de `lib`, usa imports relativos directos entre implementaciones:
  `import 'validator.dart';`, `import '../config/breakpoints.dart';`.
- Nunca importes `msbx.dart` ni una fachada agregada desde `lib/src/`.
  Evita ciclos y dependencias sobre categorías que no se usan.
- Imports de SDK o terceros usan `dart:` y `package:`. No cruces el límite
  de `lib` con imports relativos desde `test` u otros directorios.
- Al añadir una API para consumidores, añade su export explícito a la fachada
  de su categoría. `msbx.dart` la expone transitivamente: no dupliques allí los
  exports de `src/`. Conserva nombres y rutas públicas, parámetros, genéricos,
  nullability y códigos de error existentes.
- Mantén las fachadas en la raíz de `lib` y las implementaciones en `src/`.
  Cada fachada expone su categoría, sin reexportar otras para resolver imports
  del consumidor. Por ejemplo, `validation.dart` reúne motor y reglas;
  las extensiones de validación no se reexportan desde `extensions.dart`.
- Mantén `msbx.dart` compatible como agregador de todas las categorías. No
  crees fachadas por archivo o por subgrupos sin una necesidad solicitada.
- No reexportes dependencias enteras ni expongas detalles privados por
  comodidad. No sustituyas bibliotecas independientes por `part`/`part of`.

## Dependencias y dirección del código

- Mantén sin dependencias de UI los módulos que hoy no dependen de Flutter:
  contratos, excepciones, validación, fechas, casting, timeouts y breakpoints.
- `AppService` y `Debugger` usan `flutter/foundation.dart`; `Env` utiliza
  `flutter_dotenv`. No introduzcas `BuildContext` ni widgets en sus contratos
  o en el motor de validación.
- Los helpers y extensiones visuales usan `package:material_ui/material_ui.dart`
  y, donde corresponde, `package:cupertino_ui/cupertino_ui.dart`. No sustituyas
  esos imports masivamente por `flutter/material.dart` o `flutter/cupertino.dart`,
  ni mezcles tipos suponiendo equivalencia. Respeta el patrón del archivo.
- Reutiliza dependencias y abstracciones actuales. No añadas gestores de estado,
  localizadores de servicios, inyección de dependencias, generadores, frameworks
  de routing o dependencias nuevas sin necesidad para la tarea.
- No migres restricciones de SDK, lints, paquetes de UI o configuración como
  efecto secundario de otro cambio.

## Patrones que se deben conservar

### Contratos y servicios

- Los contratos son `abstract interface class`. Respeta `FutureOr<void>` para
  `Initializable.initialize` y `Disposable.dispose`, y `Future<void>` para
  `Refreshable.refresh`. No fuerces asincronía donde hoy es opcional.
- `Copyable<T extends Object>` expresa una capacidad; implementaciones pueden
  añadir parámetros opcionales propios a `copyWith`.
- `AppService<T extends Object>` encapsula su instancia, admite eager y lazy
  y expone `service` solo como getter protegido después de inicializar.
- Extiende el ciclo de vida con `onInitialize` y `onDispose`. No sobrescribas
  `initialize` o `dispose`, marcados `@nonVirtual`.
- Conserva inicialización compartida entre llamadas concurrentes, disposición
  idempotente, espera de inicialización al disponer, limpieza tras fallos y
  prohibición de reinicializar tras disposición.
- El constructor eager no inicializa automáticamente. `AppService` no implementa
  nominalmente los contratos; no añadas esa relación como refactor incidental.

### Excepciones y validación

- Las excepciones extienden `AppException`, tienen `code` estable y mensaje
  diagnóstico. No uses el mensaje como código ni introduzcas UI/localización
  en la jerarquía de errores.
- Conserva clases concretas `final` y constructores `const` cuando corresponda.
  El código usa `const new(...)`, sintaxis admitida por su SDK: no la sustituyas
  solo porque un SDK antiguo no la reconoce.
- Conserva `UnimplementException` salvo tarea explícita de cambio de API.
  `UnknownException` tiene mensaje posicional requerido y nullable y código opcional.
- `Validator<T>` tiene una lista mutable de `ValidationRule<T>`, encadena sobre
  la misma instancia y devuelve el primer mensaje no vacío en orden. No lo
  conviertas en inmutable, asíncrono o acumulador de errores sin solicitud.
- Agrega reglas como extensiones tipadas en `validation/`. Documenta aceptación
  de `null`, strings vacíos y límites inclusivos/exclusivos. No impongas
  `required` implícitamente a reglas que admiten valores ausentes.
- Los mensajes por defecto permanecen en inglés, con personalización mediante
  los parámetros del patrón existente.

### Presentación y utilidades

- Conserva helpers como funciones superiores y extensiones; no los conviertas
  en servicios o singletons.
- `responsive` usa ancho de `MediaQuery`, umbrales de `Breakpoints` y fallback
  hacia el tamaño menor definido. No cambies a restricciones del padre ni
  modifiques umbrales silenciosamente.
- Conserva selección Cupertino en iOS y Material en otras plataformas nativas,
  con los parámetros de adaptación existentes.
- `Debugger` restringe logs a debug; `ensure` sigue aserciones y `time` ejecuta
  la acción en todos los modos. No elimines la acción en release.
- `withTimeout` no cancela operaciones ni traduce excepciones automáticamente.

## Documentación y estilo

- Código, identificadores, comentarios y Dartdoc siguen en inglés. El README
  y esta guía están en español. No traduzcas APIs ni reformatees archivos ajenos.
- Usa `///` en declaraciones públicas nuevas: clases, contratos, extensiones,
  typedefs, constructores, métodos, getters y funciones. Un override evidente
  puede heredar documentación; documenta cambios de semántica.
- Describe comportamiento real: mutabilidad, valores por defecto, errores,
  efectos asíncronos, ancestros de UI y límites de plataforma.
- No presentes una intención como implementación. Enlaza símbolos en ámbito
  con Dartdoc; usa backticks para otros, sin añadir imports de ejecución solo
  para resolver referencias documentales.
- Conserva modificadores de clase, genéricos y anotaciones existentes.
  Usa `dart format` y respeta `flutter_lints`; no silencies reglas globalmente
  para facilitar una implementación.
- Actualiza README y changelog al cambiar el uso público. No inventes
  publicaciones ni fechas de release. No elijas una licencia para rellenar
  `LICENSE` sin decisión del propietario.

## Problemas conocidos: no convertirlos en reglas

El README detalla limitaciones de `Env.get` en web release, uso de `dart:io`
en modales/transiciones, eliminación del último widget en `divide` con ciertos
filtros, validación simplificada de email/decimales, mínimo Flutter no verificado
y test vacío. Son pendientes, no comportamientos deseados para copiar a nuevas
APIs. Corrígelos cuando la tarea lo abarque, documenta el efecto y añade pruebas
de regresión proporcionales. No rediseñes el paquete como parte de esas correcciones.

## Verificación y entrega

Desde la raíz, con dependencias resueltas:

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze --no-pub
flutter test --no-pub
```

- Ejecuta `flutter pub get` si faltan dependencias o cambia el manifiesto.
- Para cambios de Dartdoc, genera documentación con
  `dart doc --output /tmp/msbx-api` y revisa avisos pertinentes. No incluyas
  documentación generada en Git.
- Cambios de comportamiento requieren pruebas de contratos públicos y errores
  relevantes. En concurrencia/ciclo de vida no basta el caso exitoso. No añadas
  tests vacíos o que repitan la implementación; cambios puramente documentales
  no requieren tests artificiales.
- El test de plantilla actual pasa sin verificar funcionalidad. No lo presentes
  como cobertura real ni como validación multiplataforma.
- No edites manualmente `.metadata`, `.dart_tool/`, `build/`, cachés o artefactos
  generados ni los agregues a Git. Respeta exclusiones actuales.
- Entrega un resumen del cambio, comprobaciones y límites pendientes. Si no
  puedes ejecutar una comprobación, dilo con precisión.
