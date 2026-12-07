# Changelog

Los cambios siguientes se reconstruyen a partir del código y del historial de
Git del repositorio. La versión declarada es `0.1.0`; no hay etiquetas de versión
en el historial revisado. No se atribuyen estos cambios a una publicación ni se
inventan fechas de lanzamiento.

## Sin publicar

### Añadido

- Fachadas públicas por categoría: `config.dart`, `contracts.dart`,
  `exceptions.dart`, `extensions.dart`, `helpers.dart`, `services.dart`,
  `utils.dart` y `validation.dart`, reunidas por `msbx.dart`.
- Entrada independiente `widgets.dart` con `ContentDialog`, `PromptDialog`,
  `PromptDialogAction`, `PickerSheet`, `PickerSheetItem`, `FillScrollView`,
  `ModalToolbar`, `DragHandle`, `NavigationButton`, `AnimatedChild` y
  `MotionController`.
- Superficies `Surface.cupertino`, `Surface.acrylic` y `Surface.glass`, junto
  con sus clases concretas. Acrylic utiliza la textura de ruido incluida en
  `assets/images/noise.png`.
- Parámetro `rootNavigator` de `NavigationButton`, desactivado por defecto,
  para dirigir las acciones predefinidas al navegador raíz.
- Extensiones visuales `opacified`, `rotate`, `translate`, `scale` y
  `scaleAxes`, además de `flip`. Factores de ancho y alto en `centered` y
  `aligned`.

### Cambiado

- `responsive` requiere `fallback` y permite omitir cualquiera de los valores
  `sm`, `md`, `lg` y `xl`. Cuando falta el valor del tramo actual devuelve
  `fallback`, en lugar de heredar el valor de un tramo menor. Las llamadas
  antiguas deben incorporar el nuevo argumento requerido.
- `showModalSheet` usa una superficie Acrylic, un `DragHandle` personalizado
  cuando `draggable` está habilitado y presentación Material en todas las
  plataformas. Admite radio, padding, margen, restricciones y borde; su
  decoración utiliza `BoxDecoration`.
- Los constructores de varias implementaciones usan la sintaxis de declaración
  `new` del SDK actual.
- Requisitos del manifiesto: Dart `^3.14.0` y Flutter `>=3.50.1`.
- Dependencias de UI declaradas: `material_ui ^1.7.0`,
  `cupertino_ui ^1.1.3` y `lucide_flutter ^1.77.0`.
- Reglas de análisis y formato: preferencia por declaraciones de constructores
  sin repetir el tipo y conservación de comas finales existentes.

### Corregido

- `AnimatedChild.scale` permite actualizar `begin`, `end` y `curve` después
  de montarse sin lanzar `LateInitializationError`, conservando el progreso y
  el estado de reproducción. La curva interna se reutiliza y se libera al
  desmontar el widget.
- Añadidas pruebas de regresión de esos cambios, transferencia del controlador,
  conservación del estado detenido, duración de reproducción posterior y
  desconexión al desmontar.
- Corregido el Dartdoc de `NavigationButton`: utiliza `Navigator` y respeta
  `rootNavigator`, sin referencia inexistente a `routerProvider`. Aclarado que
  sus tooltips predeterminados están en inglés y se traducen con `tooltip`.
- Completado el Dartdoc de `AnimatedChild` y `MotionController`, incluidos
  reproducción automática, actualizaciones, duración y propiedad de recursos.

### Obsoleto

- Argumento `adaptive` de `showModalSheet`: se ignora y debe eliminarse de las
  llamadas. No selecciona presentación Cupertino.

### Eliminado

- `Env`, su export y la dependencia `flutter_dotenv`. MSBX ya no carga `.env`
  ni proporciona acceso a variables de entorno. `config.dart` expone únicamente
  `Breakpoints`.
- `ArgumentException` y sus guards `throwIfNull`, `throwIfEmpty` y
  `throwIfFalse`.
- `Debugger.ensure`; `Debugger` conserva logs, captura de trazas y medición
  mediante `time`.

### Documentación y permisos

- Regenerado el README en español con instalación, ejemplos de uso, imports
  actuales y límites relevantes para quien integra el paquete.
- Regenerado `AGENTS.md` como referencia técnica para integrar MSBX desde una
  aplicación y mantener el paquete: inventario público, firmas, semántica,
  dependencias, convenciones y pendientes observados.
- Corregidas en la documentación las referencias antiguas a `Env`,
  `ArgumentException`, `Debugger.ensure`, los SDK y el fallback de `responsive`.
- Aclarado que `msbx.dart` reúne ocho categorías y que los widgets requieren
  `package:msbx/widgets.dart`; no se han cambiado los exports.
- Sustituido el placeholder de `LICENSE` por condiciones propietarias de uso
  mediante autorización previa y escrita. Se prohíbe modificar el código
  original y se reserva la creación, modificación y distribución de forks a
  permisos específicos y expresos.

### Base del paquete

El historial también incorpora los contratos `Copyable`, `Disposable`,
`Initializable` y `Refreshable`; la jerarquía `AppException`; extensiones de
contexto, fecha, iterables, estado y widgets; helpers de layout, tema, navegación,
modales y snackbars; `AppService`; casting, timeouts y depuración; y `Validator`
con reglas comunes y por tipo.

Los demás problemas documentados en `AGENTS.md` siguen pendientes. La cobertura
funcional añadida se limita a los casos de `AnimatedChild` descritos arriba.
