# Pruebas y validación

Léelo antes de dar una tarea por terminada.

## Qué probar

- Las **reglas críticas y los casos límite** de la spec, no solo el camino feliz: duplicados, reintentos, estados no permitidos, permisos denegados, datos incompletos.
- Un criterio de aceptación de la spec equivale a una prueba. Los criterios salen de `SPEC.md` y `ARCHITECTURE.md`; en un cambio sobre algo que ya existe, de la parte **nueva o modificada** de la spec (el delta), más las reglas que no cambian.
- Las pruebas automáticas existentes son la red que protege lo que ya funcionaba: te dejan avanzar rápido sin romperlo. Se llaman **pruebas de regresión automáticas** (*automated regression tests*): comprueban que lo nuevo no rompe lo que ya funcionaba.

## Pruebas existentes: un rojo es una señal, no un error

**No modifiques pruebas existentes para que la suite pase.** Déjalas intactas, implementa y ejecuta la suite completa. Si una prueba antigua se pone roja, **no significa que la prueba esté mal: significa que una regla de negocio ha cambiado**. Para y haz esto:

1. Dile a la persona qué pruebas antiguas fallan y qué comportamiento cambió.
2. Pregúntale si el cambio es **intencionado**.
3. Si es un efecto accidental, arregla el código.
4. Si es un cambio de negocio consciente, y **solo entonces con su confirmación expresa**, actualiza esas pruebas antiguas, añade las nuevas y vuelve a dejar toda la suite en verde. Anota en el informe cuáles cambiaste y por qué.

Así nunca se cambia por accidente una regla del núcleo.
- Cada funcionalidad nueva incluye pruebas de entradas inválidas, timeouts y límites, no solo del camino feliz.
- Sigue el estilo de pruebas del repo: abre el `*.spec.ts` más cercano y copia su forma (si el `CLAUDE.md` del repo fija una estructura obligatoria para las pruebas, esa manda).

## Cómo ejecutarlo

- Prueba **cada paso pequeño** nada más escribirlo (orientativamente unas 100 líneas, algo más o menos según el paso), antes de añadir el siguiente. Si algo falla, el fallo está en lo último que escribiste.
- Ejecuta primero el subconjunto relevante (el dominio o el archivo tocado) y después lint y build.
- Un cambio visual se comprueba además en la aplicación en marcha.
- Si no puedes ejecutar algo (falta base de datos, Kafka, credenciales), dilo: no lo des por probado.

## Validar contra la spec

1. Recorre los criterios de aceptación uno por uno: ¿cumple? ¿hay prueba?
2. Revisa el diff completo: ¿solo toca lo necesario?
3. Busca efectos colaterales: otros llamadores de lo que cambiaste, mocks que ya no encajan, firmas modificadas.
4. Si el código contradecía la documentación, actualiza la documentación o señálalo.

## Si algo falla

- **No saltes ni debilites el check que falla.** Ver `references/quality-gates.md`.

- Informa con la salida real del error. No lo ocultes ni lo marques como resuelto sin comprobarlo.
- Un fallo ajeno a tu cambio (ya presente antes) se señala por separado; no se arregla en silencio dentro de esta tarea.
