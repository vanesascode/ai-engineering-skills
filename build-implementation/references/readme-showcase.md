# README de presentación (para GitHub)

Cada proyecto acaba en el GitHub de la persona. El README es lo primero que ve quien lo evalúa: debe entenderse en 30 segundos. Poco texto, mucho impacto visual, sin muros de enlaces.

## Estructura (en este orden)

1. **Cabecera:** nombre, una frase de qué es y 3 a 5 insignias (stack principal, estado). Nada más.
2. **Antes y después:** dos o tres líneas de cómo era la situación sin la herramienta y qué resuelve. En primera persona, con una cifra si existe (de `PILOT-BRIEF.md` o del informe).
3. **GIF:** debajo del "antes y después" (ver abajo).
4. **Cómo se hizo:** tabla corta de decisiones, cada una con su porqué en una línea: arquitectura (patrones, `ARCHITECTURE.md` §8), stack (ADR-005), metodología (pipeline, QA manual, checks automáticos). Un diagrama Mermaid del flujo si ayuda. El detalle va en `docs/`; aquí solo el enlace.
5. **Arranque:** el comando de `check` y el de ejecución, nada más.

Fuera del README: historial de cambios, lista larga de enlaces, explicaciones de instalación de cada librería.

## El GIF

- **Muestra un flujo real** de la herramienta (una captura de pantalla grabada de verdad, de un caso de `SPEC.md`). La parte generada con IA es la persona usuaria contenta, en un marco alrededor; no inventa pantallas ni resultados que el producto no da.
- **Ligero:** ancho 720 px o menos, 8 a 12 fotogramas por segundo, 6 a 10 segundos, bucle, objetivo menos de 2 MB (límite práctico: 5 MB). Si no baja de ahí, recorta duración o colores (paleta de 64) antes de bajar la calidad del texto. Alternativa: un vídeo corto enlazado desde una imagen.
- **Sin datos reales:** ni nombres, ni textos privados, ni claves en pantalla. Usa los datos de ejemplo.
- **Accesible:** texto alternativo que describa el flujo, y una captura estática del último fotograma por si el GIF no carga.
- Archivo en `docs/assets/` y se inserta con `![texto alternativo](docs/assets/demo.gif)`. La herramienta para generar la parte de IA se elige con la persona (no se asume).

## Estilo

- **Colorido, original y con intención:** paleta de 2 o 3 colores del proyecto, insignias a medida, un banner SVG sencillo, bloques desplegables (`<details>`) para lo secundario. Sin emojis por defecto; si la persona quiere alguno, los coloca ella o los aprueba uno a uno, y siempre con sentido, no de adorno.
- **Se ve en GitHub tal cual:** solo lo que GitHub renderiza (Markdown, HTML básico, SVG, Mermaid). Prueba la vista previa antes de publicar, en modo claro y oscuro.
- **Honesto:** cada afirmación se puede comprobar en el repo. Si algo es provisional (por ejemplo ADR-003), dilo.

## Cómo se trabaja

1. Propón a la persona 2 o 3 direcciones visuales (paleta, tipo de banner, estilo del GIF) y espera su elección, igual que con el stack.
2. Escribe el borrador y enséñalo; ella dirige los cambios.
3. Comprueba: enlaces rotos, peso del GIF, vista previa en GitHub, ningún dato privado.
4. Se publica solo con su aprobación (`commit-and-publish.md`).
