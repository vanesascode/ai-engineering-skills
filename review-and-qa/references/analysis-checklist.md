# Lista de análisis

Léela al analizar el cambio y su impacto. Vale para cualquier lenguaje o framework.

## Pilares

### 1. Alcance local y sintaxis
- **Contexto cercano:** revisa las líneas anteriores y posteriores al cambio en el mismo fichero.
- **Coherencia con el proyecto:** comprueba que el cambio sigue los patrones ya establecidos en el código.
  - Excepción: si el patrón existente es defectuoso, señala el riesgo y propón una alternativa mejor.

### 2. Mapa de dependencias y referencias
- **Quién llama:** busca dónde se invocan las funciones, clases o componentes modificados.
- **Efectos aguas abajo:** verifica que el cambio no rompe contratos ni dependencias existentes.

### 3. Integridad entre ficheros
- **Ficheros acoplados:** revisa los que van de la mano para evitar efectos laterales: definición y uso, tipos o esquemas y quien los consume, rutas y manejadores, configuración, migraciones de datos, pruebas y documentación.
- **Integración:** comprueba que el flujo de datos y el registro de dependencias siguen siendo coherentes (por ejemplo, que algo nuevo esté registrado donde el proyecto lo exige).

### 4. Contra lo que el proyecto tiene escrito
Solo si existen estos documentos; si no, omite el pilar y dilo en "No revisado".
- **Criterios de aceptación y reglas de la spec:** ¿el cambio cumple lo que se pidió y no añade alcance que nadie pidió?
- **Arquitectura y ADR:** ¿respeta los límites entre componentes, el dueño de cada dato y las decisiones registradas?
- **Constitución y guía raíz:** ¿rompe alguna regla que no se negocia (privacidad, coste, secretos, qué no debe hacer el sistema)?
- **Controles de calidad:** ¿el cambio debilita o apaga un linter, una prueba o un chequeo para que pase? Eso es un hallazgo.

## Comprobaciones extra (anexo)

Además de lo que encuentres en el código, comprueba:

- **Olores de código:** métodos largos, clases grandes, **código duplicado** (revísalo a fondo y recomienda refactorizar).
- **Buenas prácticas:** nombres del dominio, responsabilidad única, SOLID.
- **Seguridad:** entradas sin validar, inyección, XSS, secretos o datos sensibles en código, logs o mensajes de error, permisos que solo se comprueban en el cliente.
- **Rendimiento:** algoritmos ineficientes, trabajo repetido sin necesidad, consultas en bucle y **condiciones de carrera** al acceder a datos (revisa todas las posibilidades).
- **Fallos y casos límite:** qué pasa con vacío, nulo, límites, errores externos y reintentos.

Recuerda: cada una de estas comprobaciones solo es reportable si el diff la introduce o la empeora.
