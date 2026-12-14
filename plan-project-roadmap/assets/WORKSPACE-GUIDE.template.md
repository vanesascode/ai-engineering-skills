# <nombre del proyecto>: guía para agentes

> Instrucciones: copia esto como `CLAUDE.md` o `AGENTS.md` en la **raíz de la carpeta que contiene los repos** (si ya existe, añade una sección sin sobrescribir; si hay ambos ficheros, uno apunta al otro). Corto: enlaces, no copias. Borra estas notas al terminar.

## Por dónde empezar

1. Lee [`ROADMAP.md`](<ruta>), bloque "Estado actual": dice qué funcionalidad está en curso y **qué skill toca ahora**. Es una pista, no la verdad: antes de responder "qué sigue", compruébalo contra el tablero y `origin/main` (ver "Estado del proceso" en `AGENT-PROCESS-GUIDE.md`).
2. Lee [`CONSTITUTION.md`](<ruta>): reglas que no se rompen.
3. Si no sabes en qué orden se usan las skills o qué crea cada una, lee [`AGENT-PROCESS-GUIDE.md`](<ruta a skills/AGENT-PROCESS-GUIDE.md>).
4. Lee los documentos de la funcionalidad en curso: <carpeta, ej. `docs/<feature>/`>.

## Mapa de repos

> Lo completa `specify-functional-architecture` al decidir los componentes; se revisa en cada replanificación.

| Repo | Ruta local | Qué contiene | Se relaciona con |
|---|---|---|---|
| <repo> | <ruta> | <una frase> | <repo y tipo de relación: llama a, recibe de, comparte base de datos> |

Flujo entre repos: <una línea, ej. front -> proxy -> back>

## Dónde está cada cosa

| Qué | Dónde |
|---|---|
| Problema, alcance y métricas | `docs/<feature>/DISCOVERY.md` |
| Piloto y decisión Go/Revisar/Parar | `docs/<feature>/PILOT-BRIEF.md` |
| Qué hace y cómo se conecta | `docs/<feature>/SPEC.md`, `ARCHITECTURE.md`, `BRAND.md` y ADRs |
| Historias y sprints | `docs/<feature>/BACKLOG.md` (o el tablero enlazado en él) |
| Skills | <ruta de la carpeta de skills> |

## Reglas del agente

- No inventes requisitos: pregunta o anótalo como pregunta abierta.
- Las convenciones de cada repo están en su propio `CLAUDE.md`; mandan sobre tus preferencias.

## Preferencias de trabajo

> Valores por defecto de las skills. Cámbialos aquí si el proyecto o la persona prefieren otra cosa; las skills los leen de este fichero.

- Comentarios en el código: <no se añaden nuevos | se permiten>.
- Idiomas de la interfaz: <lista>; cada clave de traducción nueva va en todos.
- Emojis: <no, en ningún sitio | se permiten en …>.
- Nombre del rol en las historias: <por ejemplo "usuaria">; nunca el nombre de una persona.
- Unidad de estimación: <horas | puntos | tallas>.
- Idioma de los documentos y de los mensajes de commit: <idioma>.
- Idioma del código (identificadores, rutas de API, claves JSON, mensajes de error, nombres de ficheros y de pruebas): <inglés por defecto>, aunque la conversación y los documentos sean en otro idioma. Los textos que ve la persona en la interfaz son producto: se deciden con ella.
- No hagas commit ni push sin que se te pida o se apruebe (ver `build-implementation`). Todo push va a una rama con una PR que la persona revisa y fusiona: nunca push directo a la rama principal y nunca fusiones tú.
