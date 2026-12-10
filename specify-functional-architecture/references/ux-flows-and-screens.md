# Experiencia de usuario: recorrido, pantallas y prueba

Léelo **solo si la funcionalidad tiene interfaz** y **antes** de definir componentes. Si no hay UI (integración, job, API pura), sáltalo y dilo en una línea.

Objetivo: decidir qué ve y hace la persona antes de decidir cómo se construye. Proceso corto: una pasada, no un proyecto de diseño. Si algo ya está decidido en `DISCOVERY.md`, no lo repitas.

## 1. Recorrido del usuario (user journey)

Un camino de principio a fin, en una línea, con el momento de más presión marcado.

`Disparador ➔ paso ➔ paso ➔ ★ momento crítico ➔ resultado`

Para cada paso: qué quiere la persona, qué ve, qué hace, dónde puede dudar o equivocarse. Marca el **momento crítico**: donde la prisa, el error o el coste son mayores. Todo el diseño se optimiza para ese momento.

| Paso | Objetivo del usuario | Qué ve / hace | Riesgo de duda o error |
|---|---|---|---|

Máximo 1 recorrido principal y 1 o 2 secundarios. Incluye el camino de **vuelta tras un error** (¿cómo se recupera?).

## 2. Pantallas y jerarquía

Lista de pantallas o vistas, con **una sola acción principal** cada una. Si hay dos igual de importantes, es que son dos pantallas.

- Qué información va primero (lo que se mira de un vistazo) y qué queda a un clic.
- Qué se ve **siempre** y qué aparece bajo demanda.
- Condiciones reales de uso: tamaño de ventana, segundo monitor, móvil, luz, prisa, una mano libre.

| Pantalla | Acción principal | Información visible siempre | Bajo demanda |
|---|---|---|---|

## 2b. Marca y tono (`BRAND.md`)

Antes de los wireframes, fija cómo suena y cómo se ve el producto, para que pantallas, textos y código salgan coherentes y no con cara de plantilla por defecto. Copia `assets/BRAND.template.md` a la carpeta de la funcionalidad.

- **Antes de escribir `BRAND.md`, pregunta a la persona (obligatorio).** No rellenes el design system con tus preferencias. Haz las preguntas con opciones y una recomendación tuya en cada una, y espera sus respuestas. Mínimo:
  1. ¿Hay marca o design system ya (colores, tipografías, logo, librería de componentes)? Si sí, se importa y se cita.
  2. ¿Qué personalidad debe tener (sobria, cercana, técnica…) y qué referencias le gustan o le disgustan (apps o webs)?
  3. ¿Dónde y cómo se usa (tamaño de ventana, cerca de qué otras apps, de un vistazo o con calma)?
  4. ¿Modo claro, oscuro o ambos?
  5. ¿Color primario o paleta preferida, y colores que evitar?
  6. ¿Densidad (compacta o cómoda) y tipografía (del sistema o una elegida)?
  7. ¿Requisitos de accesibilidad (contraste, tamaño de texto, uso con teclado)?
  8. ¿Idioma y tratamiento en los textos?
  9. ¿Qué tan responsive debe ser (la ventana más pequeña y la más grande donde se usará)? Si la respuesta es "muy responsive", se aplica la sección 4b.
  10. ¿Detalles de interfaz que le importen (esquinas, barras de desplazamiento, animación, iconos)?
  11. ¿El producto será público o comercial? Si la referencia visual usa nombres, logotipos o marcas de terceros, di el riesgo y anota su decisión con fecha.
  Con las respuestas, escribe `BRAND.md` con valores exactos y marca como `[Propuesta]` lo que no respondió. Guarda sus respuestas en la cabecera de `BRAND.md`.
- **Si el cliente o la empresa ya tiene marca:** impórtala (colores, tipografías, tono) y cita la fuente; no la inventes.
- **Si no la tiene:** propón una mínima (`[Propuesta]`) y pide confirmación.
- Contenido: identidad y tono (idioma, tratamiento, cómo se redactan errores y estados vacíos, cómo habla la IA si hay chat), tokens visuales (colores con su uso, tipografías, espaciado, radios, contraste), dirección de interfaz y movimiento, y antipatrones.
- Una página. Que sea aplicable: valores exactos, no adjetivos.
- **Guía de estilo visual:** junto al prototipo, crea una página `prototype/style-guide.html` que muestre los valores de `BRAND.md` aplicados (colores con su contraste, tipografías, componentes con sus estados, marco, barras de desplazamiento). Se llama "guía de estilo" (style guide), no "vista previa". Markdown solo muestra el código; la persona aprueba lo que ve.
- **Versiones:** `BRAND.md` aprobado se versiona como la spec: antes de cambiarlo, copia a `archive/BRAND-AAAA-MM-DD.md`, y el vivo lleva fecha nueva y `Sustituye a:`.
- Los wireframes usan solo estructura; la marca se aplica en el prototipo. Los estados de error y vacío usan los textos de `BRAND.md`.

## 3. Wireframes de baja fidelidad

Solo estructura: dónde va cada cosa. Sin color, tipografías ni marca.

- Formato mínimo: bloques en texto/ASCII dentro de `SPEC.md`, o un HTML de una página. Es lo más rápido si el que especifica también programa.
- Un wireframe por pantalla de la lista anterior; el del momento crítico, el más cuidado.
- Cada wireframe muestra los **estados**: vacío, cargando, con datos, error, sin permiso.
- Anota en cada zona qué componente o dato la alimenta (esto conecta con `ARCHITECTURE.md`).

## 4. Prototipo clicable

Conecta los wireframes para poder recorrer el flujo como si fuera la app. Elige la vía más barata que valga:

| Vía | Cuándo |
|---|---|
| HTML estático con enlaces entre pantallas | Valor por defecto. Rápido, versionable, sin herramientas. |
| **Figma** (si hay conector disponible) | Si hay que enseñarlo a otras personas, o iterar el diseño visual. |
| Prototipo en la propia app con datos falsos | Si lo que se prueba es la velocidad o la interacción real. |

**Figma por MCP: se propone siempre, en cada proyecto, como pregunta explícita a la persona** (nunca se descarta en silencio, ni aunque no haya conexión). Flujo:

1. Antes de hacer los wireframes, pregunta: "¿Quieres hacer el prototipo en Figma o en HTML?", con una línea de pros y contras de cada uno.
2. Si dice que sí y el conector no está conectado (lo normal), pídele que lo autentique en ese momento. No sigas sin su respuesta.
3. Comprueba qué puede hacer de verdad (leer diseños, crear o modificar frames). Si solo lee, úsalo para leer un diseño existente y haz los wireframes en HTML. No inventes capacidades.
4. Pide permiso antes de crear o modificar archivos en su cuenta.
5. Si dice que no, anota en la spec la fecha y que se le propuso (por ejemplo: "Figma propuesto el AAAA-MM-DD; no se usa por decisión de X") y vuelve a preguntar en el siguiente proyecto.

## 4b. Del diseño al prototipo: fidelidad y responsive

Cuando la persona retoca el diseño (en Figma o a mano) y ese diseño pasa a ser el prototipo:

- **La fuente de verdad visual es su diseño, no tu captura.** Lee los valores exactos (colores, fuentes, tamaños, radios, posiciones) del propio archivo de Figma con una lectura (`use_figma`, solo lectura), no los estimes mirando una imagen. Guarda el enlace en `BRAND.md` y di que, si el archivo cambia, el archivo manda.
- **Verifica con números.** Al aplicarlo al HTML, mide en el navegador las posiciones y tamaños reales de los elementos clave y compáralos con los del diseño. "Se ve igual" no es una comprobación. Si hay una diferencia que no puedes explicar (por ejemplo, un píxel de borde en una captura), dilo en lugar de ocultarlo.
- **Responsive primero.** Para cada pieza decide si es **fluida** (ocupa el espacio libre) o **fija** (tamaño propio, pegada a un borde), y escríbelo en `BRAND.md`. Prueba al menos tres anchos: el mínimo real, uno intermedio y uno ancho, además del punto de corte donde el diseño cambia de fila. Nada se sale de la ventana en ninguno.
- **Un solo valor por medida compartida.** Si dos elementos deben medir lo mismo (por ejemplo, el brazo de un marco y el ancho del esquema), define una variable y úsala en ambos. La persona ajustará el valor y todo se mueve junto.
- **Tipografías que no son del sistema:** inclúyelas en el repositorio con su licencia (por ejemplo OFL), para que funcionen sin conexión. Comprueba la licencia antes.
- **Detalles de interfaz que la persona pidió** (barras de desplazamiento finas, esquinas, etc.) van a `BRAND.md` con su valor, a la guía de estilo y a la comprobación con el navegador. Las barras de desplazamiento tienen dos mecanismos distintos que no se pueden mezclar en Chrome (ver `build-implementation/references/ui-fidelity.md`).
- **Cada cambio de estilo aprobado se anota con fecha** (tabla "antes y ahora" y decisiones de la persona), y se archiva la versión anterior de `BRAND.md`.
- **Playwright y ficheros locales:** el navegador de Playwright no abre `file://`; sirve la carpeta por HTTP local, comprueba y para el servidor, y borra las capturas temporales al terminar.

## 5. Prueba de usabilidad

Se hacen dos cosas distintas, porque miden cosas distintas.

### 5a. Comprobaciones automáticas (Playwright)

Para lo mecánico y medible. Se escriben una vez y se reutilizan como pruebas de aceptación en `build-implementation`.

- Tiempo desde la acción hasta el resultado visible (ej. clic en el esquema ➔ sección en pantalla, en ms).
- Número de clics o pulsaciones para llegar a lo importante.
- Comportamiento en el tamaño de ventana real (capturas, nada cortado ni solapado).
- Uso solo con teclado, y foco visible.
- Estados de vacío, carga y error se muestran.

Playwright **no** mide si la persona encuentra algo rápido ni si duda. Eso no se automatiza.

### 5b. Prueba con una persona

Una tarea real sobre el prototipo; se observa sin ayudar.

1. **Tarea** en una frase, sin pistas sobre la interfaz ("encuentra la respuesta a X", no "usa el buscador").
2. **Criterio de éxito medible**, ligado a las métricas de `DISCOVERY.md` (ej. tiempo ≤ 1 s, 0 errores, sin ayuda).
3. **Quién:** 3 a 5 personas si hay varias. Si solo hay un usuario, esa persona, con **varias tareas distintas** y cronometradas.
4. **Condiciones reales:** el mismo tamaño de ventana y contexto de uso (ej. al lado de una videollamada).
5. **Qué se anota:** dónde duda, qué clic no esperaba, qué dice en voz alta, cuánto tarda. Un cronómetro dentro del prototipo (desde que aparece la tarea hasta que se alcanza el objetivo) evita medir a mano.
6. **Qué se cambia:** primero lo que impide la tarea; lo cosmético, después. Repite con el cambio.

**Sesgo a evitar cuando la persona usuaria es también quien diseñó o escribió el contenido:** ya sabe dónde está todo. Las tareas no pueden ser las que ha ensayado. Genera tareas nuevas a partir del contenido real (ej. preguntas probables sacadas de la oferta) o pide a otra persona que las plantee sin orden previo.

Resultado: una tabla corta, pegada en `SPEC.md`.

| Tarea | Criterio | Resultado | Problema observado | Cambio |
|---|---|---|---|---|

Los criterios que pasan de esta prueba se copian a los **criterios de aceptación** de la spec: así se convierten luego en pruebas.

## 6. Inventario de elementos de interfaz (traspaso a la arquitectura)

Al cerrar el diseño, lista lo que **se repite** entre wireframes. Es un inventario de diseño, no un plan de código.

| Elemento | Dónde aparece | Estados | Qué dato muestra o acción dispara |
|---|---|---|---|
| <ej. ítem del esquema> | <pantallas> | <normal, activo, vacío, error> | <dato o acción> |

Reglas:
- Un elemento por patrón visual que se repite o que tiene estados propios.
- Sin nombres de clases, librerías ni estructura de carpetas: eso lo decide la skill principal.
- Usa los nombres del glosario de Discover.

**Traspaso:** el paso "Componentes y límites" de `SKILL.md` convierte este inventario en componentes de frontend dentro de `ARCHITECTURE.md`, respetando los patrones del repo y el dueño único de cada dato. Esta reference no define esa estructura.

## Comprobaciones rápidas de calidad

- **Jerarquía:** ¿se entiende en 3 segundos qué es lo principal?
- **Consistencia:** mismas palabras que el glosario de Discover, mismos patrones en todas las pantallas.
- **Estados:** vacío, cargando, error y éxito tienen diseño, no se dejan al azar.
- **Accesibilidad básica:** contraste suficiente, tamaño de texto legible, uso con teclado, no depender solo del color.
- **Carga cognitiva:** pocas opciones a la vez; lo raro, escondido.
- **Recuperación:** deshacer o salir de un error sin perder trabajo.

## Errores comunes

- Diseñar el aspecto antes del flujo.
- Dejar la marca y el tono sin escribir: cada pantalla acaba con su propio estilo y sus propios textos de error.
- Escribir un `BRAND.md` de adjetivos ("moderno, limpio") sin valores exactos.
- Probar solo el camino feliz.
- Preguntar "¿te gusta?" en lugar de dar una tarea y mirar.
- Wireframes sin estados de error o vacío.
- Perfeccionar el prototipo y no probar.
- Presentar como hecho en Figma lo que solo se ha pensado en el chat.
- Copiar un diseño a ojo desde una captura en vez de leer sus valores, o dar "se ve igual" como verificación.
- Un diseño que solo se ve bien a un ancho: sin probar el mínimo, uno intermedio y uno ancho.
- Dos medidas que deben ser iguales escritas a mano en dos sitios.
- Dar por probada la usabilidad con solo pruebas automáticas, o probar con las tareas que la persona ya ensayó.
- Convertir el inventario de elementos en un plan de código dentro de la reference.
