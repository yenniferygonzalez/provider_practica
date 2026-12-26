# Temas a estudiar (provider_practica)
Durante la primera semana hice una App Movil para practicar y comprender el tema de Provider. Es una app que sirve para llevar una lista de temas para estudiar en la que se pueden agregar, editar o eliminar los temas, también se pueden marcar como completados e irles sumando las veces que los repases. 

La hice con Flutter 3.41.9 (usando FVM) y el paquete `provider`.

## Semana 1

- **Día 1 (14 de diciembre):** practiqué como acomodar widgets con `Column`, `Row`, `Stack` y `ListView.builder`. Hice una pantalla de perfil y una lista de temas con datos estáticos fueron muy básicas, además de algunos widgets reutilizables como el fondo con degradado, tarjeta con efecto vidrio y una animación de entrada.
- **Día 2 (15 de diciembre):** usé `StatefulWidget` y `setState`para que la lista de temas ya permitiera agregar, marcar como completado, sumar repasos y eliminar deslizando, con opción de deshacer la eliminación.
- **Día 3 (16 de diciembre):** rehice la lista y el contador de repasos con Provider (`ChangeNotifier`, `notifyListeners` y `ChangeNotifierProvider`) aunque me atore un poco pude terminar. El perfil ahora muestra el progreso con el mismo estado que la lista.
- **Día 4 (17 de diciembre):** Estudié la diferencia entre `watch`, `read` y `select`, y apliqué `Consumer` y `Selector` ahora en la pantalla del perfil sale el progreso y los repasos.
- **Día 5 (18 de diciembre):** hice un formulario con validación para agregar temas. Lo que escribo se guarda en un Provider (`FormularioTemaProvider`) que comparten dos pantallas: el formulario y la confirmación.

## Por qué se usa Provider

Lo que entendí hasta ahora es que con `setState` los datos viven dentro de la pantalla que los usa. En el Día 2 la lista de temas estaba dentro de la pantalla de la lista y si salía de la pantalla y volvía a entrar, los temas que había agregado desaparecían y el perfil no podía saber cuántos temas estaban completados, porque ese dato estaba dentro de otra pantalla. Una opcion era pasar los datos y las funciones entre cada widget pero no era una buena practica para el mantenimiendo futuro de la app porque seguiria creciendo código.

Provider guarda los datos en un lugar aparte, fuera de las pantallas. En la app es la clase `TemasProvider`, que extiende `ChangeNotifier`. Cuando cambio algo como cuando marco un tema como completado, esa clase llama a `notifyListeners()`, es como avisar y que los widgets sepan de esos datos para que vuelvan a dibujarse. `ChangeNotifierProvider` es lo que pone esa clase arriba en la app para que cualquier pantalla pueda encontrarla.
Gracias a provider, la lista y el perfil usan los mismos datos: si marco un tema en la lista, el progreso del perfil cambia solo, y los temas ya no se pierden al cambiar de pantalla.

## Cuándo uso `watch`, `read` y `select`

- **`context.watch`:** Lo uso cuando lo que muestro en pantalla depende de los datos, porque el widget se vuelve a dibujar cada vez que algo cambia en el Provider. Va dentro de `build`. Por ejemplo, en la pantalla de confirmación del formulario, para mostrar lo que escribí.
- **`context.read`:** lo uso en los botones, por ejemplo al marcar un tema, sumar un repaso o eliminar. Solo hace la acción y no se tiene que reconstruir.
- **`context.select`:** sirve cuando un widget solo necesita un dato. Por ejemplo, el progreso del perfil solo depende de los temas completados y del total, así que no se redibuja cuando sumo un repaso.
- **`Consumer` y `Selector`:** Hacen casi lo mismo que `watch` y `select`, pero el redibujado queda limitado a lo que está dentro de su `builder`. En la app, la lista usa `Consumer` y la tarjeta de repasos totales del perfil usa `Selector`.

Lo entendí mejor gracias a que en la consola cada vez que un widget se reconstruye imprime un mensaje.

## Qué widget se reconstruye y por qué
- **Con `setState`:** Al marcar, agregar o eliminar un tema se redibuja toda la pantalla de la lista, porque ahí estaban los datos.
- **Con Provider:** al llamar a `notifyListeners()` se redibujan los widgets que están escuchando el Provider, como la lista y el progreso del perfil.
- **Con `select` y `Selector`:** si sumo un repaso, se redibujan la lista y los repasos totales, pero no el progreso. Si completo un tema, pasa al revés.
- **En el formulario:** el formulario usa `read` porque solo guarda lo que escribo, y la pantalla de confirmación usa `watch` porque tiene que mostrar lo guardado.

## Formulario con validación

- **Nombre del tema:** obligatorio, de 3 a 40 caracteres y no puede repetirse.
- **Detalle:** opcional, pero si se escribe debe tener al menos 5 caracteres.
Puse las reglas de validación dentro del Provider y no dentro de la pantalla, para que más adelante pueda hacerles pruebas unitarias.

## Estructura del proyecto

```
lib/
├── main.dart
├── models/
│   └── tema.dart
├── providers/
│   ├── temas_provider.dart
│   └── formulario_tema_provider.dart
├── screens/
│   ├── perfil_screen.dart
│   ├── lista_screen.dart
│   ├── formulario_tema_screen.dart
│   └── resumen_tema_screen.dart
├── theme/
│   └── app_tema.dart
├── utils/
│   └── registro_rebuilds.dart
└── widgets/
    ├── efectos.dart
    ├── encabezado_pantalla.dart
    └── tema_card.dart
```
## Dudas pendientes

- Todavía no tengo claro cuándo conviene poner un Provider más abajo en el árbol de widgets en lugar de arriba de toda la app, como lo hice yo.
- No estoy segura de cuándo vale la pena usar `select` en lugar de `watch` en una app pequeña como esta, donde casi no se nota la diferencia.

## Semana 2
- **Día 6:** consumí la API Open Trivia DB con http, separando servicio, repositorio y Provider, con estados de carga, éxito y error.
- **Día 7:** usé MultiProvider, agregué el cambio de color (rosa o azul) y con ChangeNotifierProxyProvider el Provider de sugeridos usa el de temas.
- **Día 8:** guardé los temas y el color con shared_preferences.
- **Día 9:** agregué dispose() para cerrar la conexión con la API.
- **Día 10:** hice dos pruebas unitarias y una de widget (`fvm flutter test`).

## Shared Preferences y Secure Storage
Shared Preferences guarda datos simples sin cifrar, como mis temas y el color. Secure Storage los guarda cifrados y se usa para datos sensibles, como tokens o contraseñas.

## Ubicación de los Providers
Están arriba en la app porque se comparten entre pantallas. Me falta revisar cuáles se pueden ubicar más abajo, como FormularioTemaProvider.
