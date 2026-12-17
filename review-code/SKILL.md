---
name: review-code
description: Revisión de un cambio (diff, commit, rama o PR) en cualquier proyecto: solo problemas reales y verificados que introduce el cambio, contrastados con los criterios y reglas escritas del proyecto, como comentarios numerados REVIEW CLAUDE y un informe resumen con cómo probarlos. Cargar con "review", "revisa estos cambios" o como segunda opinión de build-implementation. No arregla nada.
---

# Revisión de código: solo lo que introduce el cambio, verificado y sin ruido

**Objetivo:** comentarios sobre los que una persona pueda actuar. Una revisión corta con hallazgos reales vale más que una exhaustiva.
**Salida:** comentarios `REVIEW CLAUDE` numerados en los ficheros fuente y un informe resumen visual: cada hallazgo es un bloque corto con cómo se ve fallar.
**No hace:** aplicar arreglos (salvo que la persona pida uno concreto después de la revisión). Tampoco decide qué se arregla: eso lo decide la persona.
**Vale para cualquier proyecto:** no asume lenguaje, framework ni estructura. Lo específico de un proyecto sale de sus propios documentos (spec, ADR, constitución, guía raíz), no de esta skill.

## Reglas básicas

1. **Alcance = lo que introduce el diff.** No reportes problemas que ya existían antes del cambio. Si dudas, mira el código anterior (`git show <commit>^:<fichero>`) antes de reportar.
2. **Verifica antes de reportar.** Abre el código de alrededor y a quien lo llama; confirma que el escenario es alcanzable. Si no puedes confirmarlo, descártalo o márcalo como no verificado.
3. **La gravedad refleja el impacto real.** HIGH: pérdida de datos, caída, resultado erróneo o fallo de seguridad en un flujo normal. MEDIUM: comportamiento incorrecto en un escenario plausible. LOW: mantenibilidad. Nunca la infles.
4. **Limita el ruido.** Unos 6 u 8 hallazgos como máximo; une los relacionados; omite lo que arregla un formateador o un linter.
5. **No apliques arreglos.** Solo comentarios.
6. **Comentarios en español sencillo** (o el idioma de la persona). La etiqueta `REVIEW CLAUDE` y las palabras de gravedad (HIGH, MEDIUM, LOW) se quedan igual.
7. **Sé honesta con la confianza.** Di qué hallazgos están verificados y cuáles son sospechas. Nunca presentes una suposición como un hecho.
8. **Los comentarios son marcadores temporales.** La persona los revisa, y después se retiran. No debe quedar ninguno en un commit.

## Proceso

1. **Obtén el cambio.** `git diff HEAD -- <ficheros>` (o el commit, rama o PR que indique la persona). Si hay una historia, un ticket o una spec, léelos **antes** y compara el diff contra ellos: lo que se pedía y falta en el diff es el hallazgo de más valor.
2. **Lee lo que gobierna el proyecto, si existe:** `CLAUDE.md` o `AGENTS.md` (reglas del agente), `CONSTITUTION.md`, la spec con sus criterios de aceptación, la arquitectura y los ADR. Un cambio que contradice una regla o una decisión escrita es un hallazgo.
3. **Analiza con contexto:** alcance local, quién llama, efectos aguas abajo, ficheros acoplados, integración. → Lee `references/analysis-checklist.md`.
4. **Filtra los hallazgos:** alcance, verificación, gravedad, límite de ruido y los problemas prácticos de código limpio. → Lee `references/scope-and-quality-bar.md`.
5. **Inserta los comentarios:** formato, idioma, ubicación y `TODO` existentes. → Lee `references/comment-format.md` y usa `assets/review-comment.template.md`.
6. **Informe resumen:** copia `assets/summary-report.template.md` y rellénalo, de mayor a menor riesgo y con los mismos números que los comentarios. Cada hallazgo lleva, si se puede, los pasos para verlo fallar (🧪) y su prueba automática.

## Cuando la usa `build-implementation` como segunda opinión (paso 5a)

- **Contexto limpio:** quien revisa recibe solo el diff y los criterios de aceptación de la historia, no las conclusiones de quien construyó. Su único papel es criticar. No abre el plan de la historia ni la revisión crítica de quien construyó (ficheros que sí están en el repo), y al terminar lista los ficheros que abrió para que `build-implementation` lo compruebe (detalle y qué hacer si abrió alguno en `build-implementation/references/critical-review.md`, sección 4).
- **Dónde deja el resumen:** `docs/<feature>/review/<historia>-revision-codigo.md` (o donde indique la persona), con los comentarios `REVIEW CLAUDE` en el código.
- **Después no hace nada más:** no arregla, no borra comentarios, no marca hallazgos como resueltos. La persona los revisa cuando quiera y decide.
- **Antes del commit:** los marcadores deben haberse retirado (lo comprueba `build-implementation` y, si existe, el hook de commit).

## Sobre los comentarios

Insertar comentarios `REVIEW CLAUDE` lo exige esta skill y es la excepción explícita a la regla, si el proyecto la tiene, de no añadir comentarios al código. No toques los comentarios que ya existían en el fichero.

## Antes de terminar

- [ ] Cada hallazgo lo introduce o lo empeora el diff (comprobado con el código anterior si había duda).
- [ ] Cada hallazgo se verificó en el código de alrededor o en quien lo llama, o está marcado como no verificado.
- [ ] Se compararon con el diff la historia, el ticket o los criterios de aceptación (si existen).
- [ ] Se contrastó el diff con las reglas y decisiones escritas del proyecto (si existen).
- [ ] No hay más de 6 u 8 hallazgos; los relacionados están unidos.
- [ ] Cada comentario tiene un número que coincide con el informe, y no se aplicó ningún arreglo.
- [ ] No se añadió comentario donde un `TODO` ya cubría el problema.
- [ ] Cada hallazgo dice cómo probarlo, o por qué no se puede probar a mano.
- [ ] El informe dice qué quedó sin revisar y por qué.

## Errores comunes

- Reportar problemas antiguos que el cambio solo movió o reformateó.
- Reportar solo con las líneas del diff, sin abrir a quien las llama.
- Marcar como HIGH un escenario poco probable.
- Largas listas de comentarios de estilo en lugar de pocos hallazgos reales.
- Arreglar el código "ya que estoy".
- Revisar sin leer antes lo que se pedía (historia, criterios) y lo que el proyecto tiene escrito.
- Asumir convenciones de otro proyecto: si no están escritas en este, no las apliques como reglas.
