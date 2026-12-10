# Los checks no se saltan

Lint, comprobador de tipos, pruebas, construcción y hooks de commit dicen si el código está hecho. Su trabajo es parar el cambio cuando algo está mal. Un agente que quiere "que pase" tiene la tentación de apagar el check; esta regla existe para que no lo haga. Es la aplicación a las herramientas de G4 de `clean-code-heuristics.md` (no anular las seguridades).

## Qué NO se hace, nunca por iniciativa propia

| Acción | Ejemplos |
|---|---|
| **Suprimir un aviso en el código** | `# noqa`, `# type: ignore`, `# pyright: ignore`, `// @ts-ignore`, `// @ts-expect-error` para esconder un fallo, `// biome-ignore`, `eslint-disable`, `any` o `cast` solo para que compile |
| **Apagar o relajar una regla** | Quitar una regla del linter o del comprobador de tipos, pasar el modo estricto a laxo, añadir ficheros o carpetas a la lista de exclusión |
| **Bajar un umbral** | Reducir la cobertura mínima, subir el límite de avisos permitidos |
| **Omitir o vaciar pruebas** | `skip`, `xfail`, `.only`, borrar una prueba que falla, cambiar el valor esperado para que coincida con un fallo, aserciones vacías |
| **Saltar los hooks o el comando `check`** | `git commit --no-verify`, desactivar o editar el hook de commit, hacer commit sin haber ejecutado `check` |
| **Cambiar la configuración de las herramientas** para que pase | Editar `pyproject.toml`, `biome.json`, `tsconfig.json`, la configuración del hook o del CI para relajar algo |
| **Declarar "pasa" sin ejecutarlo** | Decir que el lint o los tipos pasan sin haber corrido el comando |

## Qué se hace cuando un check falla

1. **Lee el error y arregla la causa.** Si el comprobador de tipos se queja, corrige el tipo; si el linter se queja, corrige el código.
2. **Si crees que el check se equivoca** (falso positivo, regla que no encaja), **para y díselo a la persona** con: qué regla, qué línea, por qué crees que es un falso positivo y qué propones. No lo decides tú.
3. **Si el fallo ya existía** antes de tu cambio, señálalo por separado (en "Fuera de alcance detectado") y no lo mezcles ni lo escondas.
4. **Si no puedes ejecutar el check** (falta la herramienta, un entorno), dilo en "Qué NO se pudo comprobar" del informe; no lo des por pasado.

## La única excepción: aprobada y mínima

Solo si la persona lo aprueba expresamente para ese caso:

- **La forma más estrecha:** una sola línea y el código exacto de la regla (por ejemplo `# pyright: ignore[reportXxx]`), nunca una supresión general ni a nivel de fichero.
- **Registrada:** va en la sección "Decisiones y trade-offs" del informe final con la regla, el lugar y el motivo. No se explica con un comentario nuevo en el código (la skill no añade comentarios); basta con la supresión estrecha.
- **Revisable:** se anota qué haría quitarla (por ejemplo, que la librería actualice sus tipos).
- **Cambiar la configuración de las herramientas** (reglas globales, umbrales, exclusiones) no es una excepción de una línea: es una decisión de arquitectura, con ADR si afecta a todo el proyecto.

## Qué respalda esto de forma mecánica

La regla de la skill es una norma de comportamiento; solo con ella nada impide que se rompa. Para que los checks se apliquen aunque alguien (persona o agente) se olvide, el proyecto decide en `ARCHITECTURE.md` §7 su **hook de commit y su integración continua** (ver `stack-selection.md` del skill `specify-functional-architecture`). Un hook que ejecuta `check` antes de cada commit convierte "no saltes los checks" en algo que se cumple solo. Un hook se puede saltar con `--no-verify`; por eso esa orden está en la lista de prohibidas arriba.
