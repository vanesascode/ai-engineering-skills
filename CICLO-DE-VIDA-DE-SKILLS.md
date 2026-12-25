# Ciclo de vida de las skills: cómo evolucionan

Este documento cuenta cómo cambian **estas skills** con el uso. Lo complementa `CICLO-DE-VIDA-DESARROLLO-SOFTWARE.md`, que cuenta cómo se construye **un proyecto** con ellas. Aquí no hay nada de un proyecto concreto: lo que se cuenta vale para cualquiera.

Estado a 2026-12-11. Lo que está en una PR sin fusionar se marca como tal.

## 1. Una idea en una frase

Una skill mejora cuando el uso real la rompe: algo sale mal, se incumple una regla o falta un paso. Cada fallo se convierte en una regla, y la regla **sube de nivel de control** cada vez que se vuelve a incumplir: de una frase que alguien debe recordar a una comprobación que ejecuta el sistema.

## 2. El bucle de evolución

```
        ┌────────────────────────────────────────────────────────────┐
        │                                                            │
        ▼                                                            │
  USO EN UN PROYECTO REAL                                            │
  (se construye con las skills)                                      │
        │                                                            │
        │ algo sale mal · se salta una regla · falta un paso         │
        ▼                                                            │
  ENTENDER LA CAUSA                                                  │
  ¿la regla no existía?  ¿existía y se ignoró?  ¿estaba mal puesta?  │
        │                                                            │
        ▼                                                            │
  ELEGIR EL NIVEL DE CONTROL  ◄── la escalera (sección 3)            │
        │                                                            │
        ▼                                                            │
  maintain-skills: un cambio, un sitio, todo coherente (sección 4)   │
        │                                                            │
        ▼                                                            │
  PR REVISADA Y FUSIONADA POR LA PERSONA ────────────────────────────┘
  (nunca por el agente)           las skills mejoradas vuelven al uso
```

Cada cierto número de cambios (unos diez), o al replanificar, hay una **auditoría completa**: se leen todas las skills buscando reglas repetidas, contradicciones, `SKILL.md` demasiado largos y huecos del ciclo.

## 3. La escalera de control

Una regla no nace en el peldaño más alto: empieza como instrucción y sube cuando se incumple. Cuanto más arriba, menos depende de que alguien (persona o agente) se acuerde.

```
   6  REGLA DEL SERVIDOR        Protección de la rama principal: PR obligatoria,
      (nadie la salta)          checks obligatorios, sin excepción para administradores
   5  PERMISOS Y HOOKS DE       `settings.json`: preguntar siempre o prohibir antes de
      CLAUDE CODE               que el agente ejecute (commit, push, fusionar, forzar)
   4  HOOK DE GIT Y CI          Un comando comprueba y bloquea: ficheros sensibles,
      (lo ejecuta el sistema)   marcadores de revisión, checks, estado del proceso
   3  PLANTILLA O REFERENCE     Un documento que se rellena: el plan, la revisión
      (se rellena, no se       crítica, el informe
      olvida)
   2  CASILLA Y ERROR COMÚN     Entra en "Antes de terminar" y "Errores comunes" de la
      (se revisa al cerrar)     skill que la aplica
   1  INSTRUCCIÓN               Una frase en el paso de la skill
      (depende de obedecer)
   0  NADA                      Solo se sabe en la cabeza de alguien
```

**Cuándo se sube.** Una regla se promueve cuando se incumplió una vez y se puede comprobar con un comando o con una regla de la herramienta. Lo que pide criterio (¿está bien diseñado?, ¿está bien explicado?) se queda en los peldaños 1 a 3: no se puede automatizar.

**Cómo ha subido en la práctica** (reconstruido a partir del historial; el punto de partida de cada regla es lo que cuentan las skills y el README, no un registro fechado)

| Regla | Empezó como | Hoy |
|---|---|---|
| El plan se aprueba antes de programar | Instrucción (1) | Plantilla del plan y casilla (3) |
| No se commitea con marcadores de revisión ni ficheros sensibles | Instrucción (1) | Hook de git (4) |
| El estado del roadmap se actualiza en cada hito | Instrucción (1) | Action que hace fallar la PR (4) |
| Nada entra a la rama principal sin PR revisada | Instrucción (1) | Protección de la rama (6) |
| No se fusiona ni se fuerza un push sin permiso | Instrucción (1) | Permisos de Claude Code: prohibido y preguntar (5) |
| Revisión crítica y revisión de código antes de cerrar | Instrucción (1) | Hook que pregunta antes del commit (5), en revisión |
| El revisor no lee las conclusiones de quien construyó | Instrucción (1) | Prohibición y comprobación de lo que abrió (1 y detección); copia aislada para riesgo alto (3) |
| Las skills no crecen a base de parches | Instrucción (1) | `maintain-skills` y hook de coherencia (4) |

**Los límites de cada peldaño.** Subir no es llegar a la seguridad total:
- Un hook local solo vale en la máquina donde está instalado, y `--no-verify` lo salta (por eso se prohíbe en los permisos).
- Una regla `ask` puede comportarse distinto según el modo de permisos; hay que probarla.
- Una comprobación que corre después (una Action) detecta, no impide; la que corre antes (un permiso, un hook) impide.
- Un check obligatorio solo puede añadirse a la protección de la rama cuando ya ha corrido una vez.

## 4. Cómo se cambia una skill

Todo cambio pasa por `maintain-skills`:

```
  1 Entender la regla ──► una frase, con su motivo y su alcance
         │                (¿vale para todos los proyectos o solo para uno?)
         ▼
  2 Decidir dónde va ──► tabla de `placement.md`: principio común, paso, reference,
         │                plantilla, preferencia de proyecto, hook o nada
         ▼
  3 Buscar antes de escribir ──► en TODO el repositorio, no solo en la skill de turno
         │
         ▼
  4 Proponer y esperar ──► la persona ve el cambio y dice "adelante"
         │
         ▼
  5 Aplicar en una rama ──► la regla se escribe UNA vez; casilla y error común si es importante;
         │                  si afecta a la metodología, también el ciclo de desarrollo
         ▼
  6 Repasar la coherencia ──► `scripts/check-skills.sh` + lectura final, con su salida real
         │
         ▼
  7 Informe y PR ──► commit y publicación solo con aprobación; la persona revisa y fusiona
```

**Criterios de una buena skill** (los presupuestos del repo, en `maintain-skills/references/placement.md`):
- Una regla, un sitio: lo repetido se consolida y los demás sitios apuntan.
- `SKILL.md` de unas 2.000 palabras como máximo; un paso es un párrafo y lo largo va a `references/`.
- `description` de unos 400 caracteres: qué hace y cuándo cargarla.
- Lista "Siempre" de unas 15 casillas.
- Genérica: sin nombres de empresas, productos, repos ni personas. Lo de un proyecto va a su guía, no a la skill.

## 5. Cómo hemos evolucionado

```
 2026-12-10   Primer commit: las skills del ciclo, nacidas de llevar un proyecto real
      │
      ├─ PR 1   Estado del proceso: principio, casillas y una Action que lo comprueba
      ├─ PR 2   `Closes #N` en la PR de cada historia (una incidencia no se cerraba)
      ├─ PR 3   Comprobar el estado de la PR antes y después de publicar
      │         (se empujó a una rama ya fusionada y se afirmó sin leer la PR)
      │
 (sin fecha)  Primera auditoría de coherencia: reglas repetidas que ya no coincidían,
      │       preferencias personales escritas como universales, `SKILL.md` demasiado largos
      │
 2026-12-11   │
      ├─ PR 4   (en revisión) De instrucciones a controles automáticos:
      │           · decisiones acompañadas, una a una, en llano
      │           · código siempre en inglés, conversación y documentos en el idioma de la persona
      │           · rama principal protegida y permisos de Claude Code
      │           · preguntas antes del commit, y construir por tramos del tamaño de un commit
      │           · revisor sin acceso a las conclusiones de quien construyó
      │
      ├─ Action `check-skills` en este repositorio: las comprobaciones mecánicas corren en cada PR
      │  (puesta en marcha en el README, apartado "En GitHub")
      │
      ├─ Auditoría de los avisos de tamaño: `specify` pasa de 2.544 a menos de 2.000 palabras
      │  (el modo delta a una reference), descriptions recortadas y `after-task-learning` en español
      │
      ├─ Reestructuración de `build-implementation` (de 2.314 a unas 1.700 palabras),
      │  con el detalle del plan en una reference propia
      │
 2026-12-25   Review pasa a ser una fase: `review-and-qa` reúne la revisión crítica, la de código
              y el QA manual, que estaban repartidos entre dos skills. Build construye y arregla;
              Review juzga
```

**Lo que enseña esta historia.** Casi todos los cambios nacen de un incidente real, no de una idea previa. El patrón se repite: se incumple una regla, se entiende por qué, y la regla sube un peldaño. Las auditorías sirven para lo contrario: quitar lo que sobra y ya no se hace. (La línea de tiempo está reconstruida a partir del historial de git y del README; la fecha de la primera auditoría no quedó anotada.)

## 6. Cómo se compara con un harness de agente

Una forma de leer estas skills es como un **harness** alrededor de un agente de programación. Los siete pilares son un marco de comparación, no un estándar comprobado.

| Pilar | En estas skills | Estado |
|---|---|---|
| Contexto | `CLAUDE.md`, guía común, `SKILL.md`, plantillas y memoria | Sólido |
| Flujo de trabajo | El pipeline de fases y, dentro de Build, plan, tramos, revisión y cierre | Sólido |
| Estado | El tablero para cada historia, "Estado actual" del roadmap y una Action que lo vigila en las PR que cierran una historia | Sólido |
| Subagentes | Revisión de código con contexto limpio | Parcial: el aislamiento del revisor es una detección, no un bloqueo |
| Permisos | Aprobación de la persona, hooks, permisos de Claude Code y protección de la rama | En curso: los permisos y el hook de preguntas están sin probar en vivo |
| Observabilidad | Registro, revisiones guardadas, historial de git y checks de cada PR | Débil: no se ve qué hizo el agente ni cuánto costó |
| Automejora | `maintain-skills`, memoria y revisión crítica | Débil: cada mejora depende de que alguien la pida |

## 7. Qué viene

Pendiente, por orden de valor:
1. **Probar en vivo** los permisos `ask` y el hook de preguntas antes del commit, y recoger lo que se vea. Primera prueba (2026-12-11, `git commit --dry-run` directo y con `-C`, en modo automático y en la sesión donde se creó `.claude/settings.json`): no apareció ninguna pregunta. Causa sin determinar (modo automático, o el fichero no se cargó). Falta repetirla en una sesión nueva y en modo normal, y probar el hook en la app.
2. **Observabilidad:** poder ver qué hizo el agente y cuánto costó.
3. **Automejora:** que un fallo repetido llegue a las skills sin depender de que alguien se acuerde de pedirlo.
