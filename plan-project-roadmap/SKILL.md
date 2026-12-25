---
name: plan-project-roadmap
description: 'Nivel de proyecto. Modo crear (una vez, tras el primer Discover): constitución, roadmap y guía raíz para agentes. Modo replanificar (tras cada puerta 2): comprueba la constitución, actualiza el roadmap y propone mejoras a las skills. Cargar cuando pidan "roadmap", "constitución", "replanificar" o "qué funcionalidades van y en qué orden".'
---

# Roadmap, constitución y replanificación

**Objetivo:** que el proyecto tenga memoria y rumbo entre funcionalidades: qué reglas valen siempre, qué se hace y en qué orden, dónde está cada cosa y qué se ha aprendido del proceso.
**No hace:** problema, piloto, diseño ni código de una funcionalidad. Eso lo hacen las demás skills. Aquí solo se decide el orden y las reglas comunes.
**Salida:** `CONSTITUTION.md`, `ROADMAP.md` y la guía raíz (`CLAUDE.md` o `AGENTS.md`), copiados de `assets/`.

## Cuándo se corre

| Modo | Cuándo | Entrada |
|---|---|---|
| **Crear** | Una sola vez, justo después del primer `DISCOVERY.md` y antes de `plan-pilot-brief` | `DISCOVERY.md` y, si existe, `CLAUDE.md` |
| **Replanificar** | Tras cada puerta 2 (Go, Revisar o Parar) de una funcionalidad, o si cambian las prioridades a mitad de camino | `PILOT-BRIEF.md` sección 9, informes finales y retrospectivas, `CONSTITUTION.md`, `ROADMAP.md` |

Cuando solo se aprueba un brief (puerta 1), no se corre la skill: basta cambiar a mano el estado de esa fila en `ROADMAP.md`.

## Principios

Aplica los **principios comunes** de `../AGENT-PROCESS-GUIDE.md` (en la raíz de las skills: no inventar, contexto primero, etiquetas de origen, cuestionar, alcance, decisiones con recomendación y alternativas, validar antes de terminar). En esta fase, además:

- **`[Verificado]`** aquí significa que viene de Discover, del brief o de una decisión escrita de la persona.
- **Enlaces, no copias.** La constitución y el roadmap apuntan a los documentos de cada funcionalidad; no los repiten, para que no caduquen.
- **Decide la persona.** Tú propones el orden, las reglas y las mejoras; ella aprueba.

## Modo crear

1. **Lee** el `DISCOVERY.md`, sobre todo las reglas (sección 4), las restricciones y riesgos (sección 9) y el alcance (sección 5).
2. **Constitución.** Separa las reglas que valen para **todo el proyecto** (límites no negociables, privacidad, coste, calidad, stack heredado) de las que son de una funcionalidad. Propón la lista, con su origen, y pide a la persona que confirme cuáles son globales. Máximo 10 principios, cada uno con **cómo se comprueba**. Plantilla: `assets/CONSTITUTION.template.md`.
3. **Roadmap.** Funcionalidades candidatas a partir de "Dentro", de "Fuera" (con su condición para reabrir) y de lo que pida la persona. Ordénalas por valor, riesgo y dependencias. La primera es la del piloto actual. Cada una lleva una línea de hipótesis o valor, de qué depende y su estado. Detalla solo la siguiente; las demás quedan en una línea. Plantilla: `assets/ROADMAP.template.md`.
4. **Guía raíz.** Pregunta dónde está la carpeta raíz del proyecto o de los repos. Si ya existe un `CLAUDE.md` o `AGENTS.md`, añade una sección sin sobrescribir. Si hay ambos, uno apunta al otro. Plantilla: `assets/WORKSPACE-GUIDE.template.md`. La tabla de repos la completa `specify-functional-architecture` cuando decide los componentes.
5. **Aprobación.** Muestra los tres documentos y pasa a `aprobado` solo con el visto bueno. **Siguiente paso:** `plan-pilot-brief`.

## Modo replanificar

1. **Lee los resultados.** Decisión de la puerta 2 en `PILOT-BRIEF.md` sección 9, informes finales de Build, retrospectivas de `BACKLOG.md`, incidencias y coste real.
2. **Comprueba la constitución.** Una fila por principio: ¿se respetó? con la evidencia. Si se rompió alguno, **dilo primero**: es un hallazgo, no un detalle.
3. **Actualiza el roadmap.** Anota el resultado en la funcionalidad cerrada:
   - **Go:** pasa a la siguiente; sus recortes pasan a funcionalidades con su condición ya cumplida.
   - **Revisar:** se inserta la iteración concreta que decidió el brief.
   - **Parar:** se registra por qué y qué se aprendió, y se reevalúan las funcionalidades que dependían de ella.
   - Reordena con lo aprendido. No elimines nada en silencio: lo descartado queda con su motivo.
4. **Mejora el proceso.** Con la evidencia anterior, propón **cambios concretos a skills o plantillas**: qué skill, qué cambio, qué problema real lo motiva (cita el dato) y a qué fase afecta. No edites ninguna skill sin aprobación; los cambios aprobados se aplican con `maintain-skills`, que también hace la auditoría completa de las skills. Anota en el registro cuáles aprueba la persona. Si quiere un documento de aprendizaje técnico de lo construido, ofrece `after-task-learning`.
5. **Actualiza la guía raíz:** el bloque "Estado actual" de `ROADMAP.md` y, si cambiaron, los repos.
6. **Di qué skill toca ahora** y con qué funcionalidad.

## Antes de terminar

- [ ] La constitución tiene como máximo 10 principios, cada uno con origen y cómo se comprueba.
- [ ] El roadmap tiene un único bloque "Estado actual" con la funcionalidad en curso y la siguiente skill.
- [ ] Cada funcionalidad tiene hipótesis o valor, dependencia y estado; solo la siguiente está detallada.
- [ ] La guía raíz apunta a los documentos (sin copiarlos) y dice por dónde empezar.
- [ ] En replanificación: constitución comprobada con evidencia, resultado de la puerta 2 anotado y mejoras al proceso propuestas, no aplicadas.
- [ ] Nada `[Verificado]` sin fuente.

## Errores comunes

- Convertir la constitución en una lista larga de preferencias: si no se puede comprobar, no es un principio.
- Roadmap con fechas y detalle de todo el futuro: se desactualiza el primer día.
- Copiar estado en varios sitios en lugar de tener un solo bloque "Estado actual".
- Replanificar sin mirar los resultados reales de la puerta 2.
- Cambiar las skills en silencio tras una retrospectiva.
- Sobrescribir un `CLAUDE.md` existente.
