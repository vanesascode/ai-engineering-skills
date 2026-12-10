# Estados, permisos, trazabilidad, patrones y decisiones

Léelo al definir ciclos de vida, quién puede hacer qué y cómo se registran las decisiones.

## Estados y reglas

- Una máquina de estados por entidad con ciclo de vida: estados, transiciones permitidas, quién las dispara y qué efectos secundarios tienen.
- Qué datos aceptados **no se pueden sobrescribir**: se versionan o se reabren (requote), no se editan.

| Desde | Hacia | Quién lo dispara | Condición | Efecto secundario |
|---|---|---|---|---|

## Permisos

- Una matriz rol por acción, con **una sola fuente en el backend**. El front solo refleja (oculta botones), no protege.
- Distingue permiso de lectura, escritura y borrado cuando la entidad lo requiera.

| Rol | Ver | Crear | Editar | Borrar | Acciones especiales |
|---|---|---|---|---|---|

## Trazabilidad y auditoría

- Qué cambios se registran, con quién, cuándo y valor anterior y nuevo.
- Qué se puede reconstruir después ("¿quién cambió este precio y cuándo?").
- Qué datos personales o sensibles no deben aparecer en logs.
- **Instrumentación de la métrica principal:** qué eventos (con marca de tiempo) hacen falta para medir la métrica del brief sin medir a mano. Sin ellos, la puerta 2 no se puede decidir.

## Intervención humana y fallos

- Dónde hay aprobación humana, qué ocurre si nadie responde y cómo se recupera un fallo parcial.
- Si el sistema incluye agentes de IA: sus herramientas, permisos, límites y qué nunca hacen solos. Parte del modo de operación, los límites no negociables y el kill-switch de `PILOT-BRIEF.md` sección 4: define cómo se aplican, quién puede activar el freno y qué se registra cuando salta.
- Cauce de feedback rápido del brief: dónde se anota un fallo en el momento.

## Requisitos no funcionales

Solo los que condicionan el diseño: seguridad, idiomas, volumen esperado, disponibilidad y observabilidad (qué se registra para diagnosticar). Añade el **techo de coste** y el coste unitario objetivo del brief, y cómo se vigila. No una lista genérica.

## Patrones de arquitectura

- Clean Architecture o DDD **solo si** la complejidad del dominio lo justifica. Un CRUD simple no los necesita, salvo que ya sean el patrón del repo.
- Prioridad: **patrón existente del repo** > patrón "mejor" que lo contradiga.
- Si propones un patrón nuevo, justifica el coste de convivir con el anterior.
- **Sección 8 de `ARCHITECTURE.md` (obligatoria; se decide antes de definir los componentes):** tabla de patrones y tabla SOLID de la plantilla. Explica cada patrón en términos sencillos y di dónde se aplica. Nombra un patrón solo si el sistema lo cumple de verdad; si se parece pero no es exacto (por ejemplo un gateway sobre ficheros en lugar de tablas), dilo. Incluye los patrones que descartas y por qué. En SOLID, rellena siempre "dónde se queda corto".
- **Estilo de despliegue:** si el sistema es un solo programa con módulos, llámalo monolito modular y define sus módulos, sus interfaces públicas y que la tabla de propiedad del dato es la regla de dependencia. Propón una comprobación automática o admite que será solo por revisión.
- **Quién hace cada paso:** cada paso de cada flujo lo ejecuta un componente con nombre. Si un componente acumula varias responsabilidades (por ejemplo orquestar, filtrar, llamar y verificar), sepáralo (principio S) antes de dar la arquitectura por buena.

## Criterios de aceptación

Cada comportamiento clave se escribe como verificable:

> Dado una cotización aceptada, cuando se reenvía el mismo evento, entonces no se crea una segunda orden.

`build-implementation` los convierte en pruebas.

## ADR (registro de decisiones)

Una por decisión no obvia: contexto, opciones consideradas, decisión, consecuencias y qué haría reabrirla. Incluye las decisiones que Discover o el brief delegan aquí; si una tiene coste (modelo, proveedor), la ADR compara el coste unitario con el techo del brief. Usa `assets/ADR.template.md`.
