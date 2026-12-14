# Estructura del código y capas

Léelo antes de escribir o modificar código.

## Seguir el patrón existente

- Busca la implementación **más parecida ya existente** (otro módulo, otro endpoint, otro componente) y copia su estructura: carpetas, nombres, DTOs, tests.
- Seguir el patrón del repo gana a tu preferencia personal. Si crees que el patrón es malo, dilo en el informe; no lo cambies en silencio.

## Funciones y nombres

- Funciones pequeñas con una responsabilidad; si necesitas "y" para describirla, divídela.
- Nombres del **lenguaje del dominio** (el glosario de Discover): un concepto, un nombre, igual en código, base de datos y UI.
- No abstraigas antes de la tercera repetición: tres líneas parecidas valen más que una abstracción prematura.
- Sin efectos secundarios ocultos: una función no modifica estado global ni lanza acciones en segundo plano (enviar un correo, escribir un registro, llamar a un servicio) sin que su nombre y su contrato lo digan. Lo que cambia algo se nota en cómo se llama.
- Tipado estricto; evita `any` salvo donde el repo ya lo haga por una razón clara.
- Sin código muerto ni funciones "por si acaso".
- Lo más corto y simple que cumpla el criterio. Sin comprobaciones defensivas sobre lo que ya está validado en el borde, sin `try/catch` que solo esconden el fallo, sin parámetros opcionales ni configuración que nadie usa. Cuanto más código, más difícil encontrar el problema.

## Capas

- Lógica de negocio separada de controladores HTTP, acceso a datos y UI.
- El controlador valida la entrada y delega; la regla vive en el servicio o caso de uso.
- Las reglas de negocio no se duplican entre front y back: el back decide, el front refleja.
- **La lógica no se acopla al diseño.** No importa CSS ni nombra colores, tokens o clases, y no depende de medidas que solo existen por cómo se ve (por ejemplo `offsetTop`, que cambia si cambia el CSS): el diseño es una capa que se puede sustituir sin tocar la lógica. Los componentes reciben datos ya calculados y los pintan. Si un detalle estético obligaría a acoplarse, se sacrifica el detalle.
- **Las pruebas tampoco se acoplan al diseño.** Seleccionan por rol, atributos semánticos (`aria-*`) o `data-testid`, nunca por clases CSS ni por la etiqueta que el diseño haya elegido, y ninguna comprueba colores, tamaños ni lee hojas de estilo. Si un cambio de diseño rompe una prueba, la prueba estaba mal puesta. Lo que el `CLAUDE.md` del repo diga sobre esto manda.
- Un proxy no contiene lógica; si hace falta lógica, va a donde corresponde.
- Antes de crear una pieza nueva, comprueba si ya existe un servicio o helper con esa responsabilidad.

## Cambios pequeños

- Un cambio, un propósito. Si ves algo que arreglar fuera del alcance, anótalo en el informe en vez de mezclarlo.
- No renombres ni muevas archivos "de paso".
