# Plantilla de comentario REVIEW CLAUDE

Copia este bloque dentro de un comentario del fichero (con la sintaxis de comentarios de su lenguaje, o en una línea propia antes de la etiqueta en HTML). El contenido va en español sencillo. Cambia solo lo que está entre corchetes.

```text
- #[ID] -  REVIEW CLAUDE ([HIGH | MEDIUM | LOW]): [Título corto]
- FUNCIONALIDAD: [Qué hace este código y qué impacto tiene en la app] (ver [archivo]:[línea])
- PROBLEMA: [Qué está mal o en riesgo, y cómo se ve en la práctica] (ver [archivo]:[línea])
- SOLUCIÓN: [Explicación en texto de cómo arreglarlo]
- CÓDIGO FIX: [Fragmento de código con la corrección]
```

Reglas rápidas:

- El ID es único y coincide con el del informe resumen.
- Si hay un `TODO` cercano que ya cubre el problema, no pongas comentario.
- No apliques el arreglo: solo descríbelo.
- Escribe las siglas y los términos del dominio completos la primera vez.
