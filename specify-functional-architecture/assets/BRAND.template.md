# BRAND: <nombre del producto>

Fecha: <AAAA-MM-DD> · Responsable: <persona> · Estado: <borrador | aprobado>
Origen: <marca existente del cliente (enlace) | [Propuesta] mínima, pendiente de confirmar>
Fuente de verdad visual: <enlace al archivo de Figma retocado por la persona, o "este documento">. Si el archivo cambia, el archivo manda.
Guía de estilo: <enlace a `prototype/style-guide.html`>
Sustituye a: <archive/BRAND-AAAA-MM-DD.md, si hay versión anterior aprobada>

> Instrucciones: sustituye cada <...>. Una página. Valores exactos, no adjetivos. Borra estas notas al terminar. Lo leen la UX de Specify y `build-implementation`.

## 1. Identidad y tono

- **Personalidad:** <3 rasgos, ej. sobrio, directo, técnico>
- **Idioma y tratamiento:** <idioma; tú o usted>
- **Errores:** <regla de redacción: qué pasó, qué hacer; sin culpar ni jerga>. Ejemplo: "<texto real>"
- **Estados vacíos:** <regla>. Ejemplo: "<texto real>"
- **Voz de la IA (si hay chat o asistente):** <cómo habla, longitud, qué nunca dice>

## 2. Sistema visual (tokens)

| Token | Valor | Uso |
|---|---|---|
| Color primario | <#hex> | <dónde> |
| Color secundario | <#hex> | <dónde> |
| Éxito / Error / Aviso | <#hex> / <#hex> / <#hex> | <dónde> |
| Fondo / Texto | <#hex> / <#hex> | <contraste mínimo, ej. 4,5:1> |
| Tipografía | <familia; tamaños de título, cuerpo, apoyo> | |
| Espaciado y radios | <escala; radio de borde> | |
| Sombras y densidad | <valores; compacta o cómoda> | |

## 3. Dirección de interfaz y movimiento

- **Estilo:** <ej. minimalista, alta densidad de información>
- **Iconos:** <familia; cuándo se usan>
- **Animación:** <cuándo sí y cuándo no; duración máxima>

## 4. Responsive y detalles de interfaz

- **Anchos de uso:** <mínimo real, intermedio, máximo>; punto de corte donde cambia el diseño: <px>.
- **Piezas fluidas y fijas:** <cuál ocupa el espacio libre y cuáles tienen tamaño fijo>.
- **Medidas compartidas:** <variable y valor, ej. `--pill-w: 140px`, usada por <elementos>>.
- **Barras de desplazamiento y otros detalles pedidos:** <valores>.
- **Tipografías no del sistema:** <familias, ruta de los ficheros, licencia>.
- **Marcas de terceros en nombres o textos:** <sí/no; decisión de la persona y fecha>.

## 5. Qué NO hacer

- <antipatrón 1, ej. degradados llamativos>
- <antipatrón 2, ej. emojis en errores críticos>
- <antipatrón 3, ej. jerga técnica innecesaria>
