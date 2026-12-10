# ARCHITECTURE: <nombre del sistema o funcionalidad>

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Estado: <borrador | aprobado>

> Instrucciones: sustituye cada <...>. Borra estas notas al terminar. Etiqueta el origen: [Verificado] (visto en código), [Doc] (documentación sin comprobar) o [Propuesta].

## 1. Contexto

<qué sistema es, quién lo usa y con qué sistemas externos se relaciona>

## 2. Diagrama de componentes

```
<diagrama con flechas rotuladas: protocolo y sentido>
```

## 3. Componentes

| Componente | Responsabilidad (una frase) | Lo que NO hace | Origen |
|---|---|---|---|
| <nombre> | <qué hace> | <límite> | [Verificado] / [Doc] |

## 4. Propiedad del dato

| Entidad | Dueño único | Dónde se guarda | Quién la lee | Quién la escribe |
|---|---|---|---|---|
| <entidad> | <componente> | <BBDD o servicio> | <componentes> | <componentes> |

Datos derivados (no se guardan): <lista>

## 5. Contratos

### <origen> -> <destino>

```
Protocolo:         <HTTP | Kafka | ...>
Endpoint/topic:    <ruta o nombre>
Autenticación:     <API key | firma HMAC | JWT>
Idempotencia:      <mecanismo>
Reintentos:        <número, espera, condiciones>
Timeout:           <valor>
Si no hay config:  <comportamiento>
Ejemplo petición:  <JSON>
Ejemplo respuesta: <JSON>
Errores:           <códigos y significado>
Origen:            [Verificado] | [Doc]
```

## 6. Permisos, límites y trazabilidad

Fuente única de permisos: <dónde vive>
Auditoría: <qué se registra, con quién y cuándo>
Límites no negociables y kill-switch (del `PILOT-BRIEF.md` §4): <cómo se aplican y cómo se activa el freno>
Métrica principal: <qué eventos se registran para medirla>
Techo de coste (del brief §5): <cómo se vigila y qué ocurre al alcanzarlo>

## 7. Stack y entorno

Si el repo ya fija el stack, escribe `[Heredado del repo]` en cada fila y no lo discutas. Si es un proyecto nuevo o el repo no lo fija, propón cada elección (`[Propuesta]`) y comprueba que respeta los límites de Discover y del brief (coste, privacidad, quién lo mantiene). Una ADR por elección no obvia, con los criterios y el análisis de mercado de `references/stack-selection.md`.

| Aspecto | Elección | Por qué | Origen |
|---|---|---|---|
| Versiones de lo elegido | <cada lenguaje, framework, librería o modelo con su versión estable actual, fecha y fuente de la comprobación> | Se comprueba en la fuente oficial, no de memoria; las APIs y modelos de IA cambian rápido | [Verificado] / [Propuesta] |
| Lenguaje y framework (front / back) | <ej.: TypeScript + React; Python + FastAPI> | <motivo> | [Heredado del repo] / [Propuesta] |
| Almacenamiento | <BBDD, ficheros> | <motivo> | |
| Despliegue y entorno | <local, VPS, nube; cómo se publica> | <motivo, coste> | |
| Secretos y configuración | <dónde viven las claves> | <motivo> | |
| Calidad: linter y formato | <herramienta y reglas> | <motivo> | |
| Calidad: pruebas | <herramienta; unitarias, integración, Playwright> | <motivo> | |
| Integración continua | <qué corre en cada cambio; o "ninguna" con motivo> | <motivo> | |
| Observabilidad | <registros, errores, coste de IA> | <motivo> | |

## 8. Patrones y principios

Primero, el patrón del repo: <patrón existente que se sigue; si se propone otro, justificar el coste de convivir con el anterior>. Después, qué patrones usa el sistema y por qué, en lenguaje llano (la persona que aprueba puede no ser de arquitectura). Todo `[Propuesta]` salvo que lo fije el repo. Esta sección se decide **antes** de listar los componentes (sección 3): el estilo y los patrones determinan los módulos y los límites. Di también qué patrones **no** se usan y por qué (por ejemplo DDD, Clean Architecture, microservicios, CQRS) si la complejidad no los justifica.

Qué patrones usa el sistema y por qué, en lenguaje llano (la persona que aprueba puede no ser de arquitectura). Todo `[Propuesta]` salvo que lo fije el repo. Di también qué patrones **no** se usan y por qué (por ejemplo DDD, Clean Architecture, microservicios, CQRS) si la complejidad no los justifica.

| Patrón | ¿Lo usamos? | Dónde y por qué en términos sencillos |
|---|---|---|
| **Estilo de despliegue** (monolito, monolito modular, servicios) | <sí / no> | <qué se despliega como una pieza; si es monolito modular: lista de módulos, interfaz pública de cada uno y la regla "un módulo no lee los datos de otro", que es la tabla de propiedad del dato (sección 4); cómo se comprueba mecánicamente, o "solo por revisión"> |
| **Capas (N-Tier)** | <sí / no> | <capas lógicas y qué piezas físicas hay de verdad> |
| **Transaction Script / modelo de dominio** | <cuál> | <un procedimiento por acción, o objetos con reglas; por qué basta> |
| **Acceso a datos** (gateway sobre tabla o fichero, repositorio, ORM) | <cuál> | <quién es el único que sabe cómo se guarda cada dato> |
| **Gateway a sistemas externos** | <sí / no> | <qué componente es la única puerta a cada integración> |
| **Registro de solo añadir / event sourcing** | <cuál o ninguno> | <para qué: auditoría, métrica> |
| **Control de concurrencia** (bloqueo optimista, etc.) | <cuál o ninguno> | <qué conflicto evita> |

### Principios SOLID

| Principio | Cómo lo seguimos | Dónde se queda corto |
|---|---|---|
| **S: una sola responsabilidad** | <componentes y su frase de responsabilidad; separaciones hechas por este principio> | <honesto: qué sigue mezclado> |
| **O: abierto a ampliar, cerrado a cambiar** | <qué se amplía por configuración o extensión> | |
| **L: sustitución** | <qué interfaz admite una versión falsa o alternativa> | |
| **I: interfaces pequeñas** | <qué componente recibe solo lo que necesita> | |
| **D: depender de abstracciones** | <qué depende de interfaces y no de SDK o rutas> | |

Regla: cada celda de "Dónde se queda corto" se rellena con algo concreto o con "—"; no se afirma que se cumple un principio sin decir cómo.

## 9. Decisiones

| ADR | Decisión | Estado |
|---|---|---|
| <enlace a ADR> | <resumen> | <vigente | sustituida> |

## 10. Pendientes y discrepancias detectadas

| Tema | Detalle | Responsable |
|---|---|---|
| <tema> | <qué no coincide entre documentación y código> | <persona> |
