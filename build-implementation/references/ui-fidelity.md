# Interfaz fiel al diseño y responsive

Léelo cuando la historia toque pantallas y exista un diseño aprobado (`BRAND.md`, su guía de estilo `style-guide.html` y, si lo hay, el archivo de Figma de la persona).

## 1. Reglas

1. **La fuente de verdad es el diseño, no tu memoria ni una captura.** Lee los valores del archivo de Figma (lectura) o de `BRAND.md`. Si difieren, manda el diseño aprobado; anota la diferencia.
2. **Variables, no valores sueltos.** Colores, tipografías, radios y medidas compartidas viven en un solo sitio (variables CSS o tokens del tema). Si dos elementos deben medir lo mismo, usan la misma variable (ej. el brazo de un marco y el ancho del esquema).
3. **Fluido y fijo, como dice `BRAND.md`.** Una pieza se estira y las demás tienen tamaño propio. No fijes con píxeles lo que debe estirarse, ni al revés.
4. **Probar a tres anchos como mínimo:** el menor real, uno intermedio y uno ancho, más justo a cada lado del punto de corte. Criterio: ningún elemento fuera de la ventana y ningún desplazamiento horizontal.
5. **Medir, no mirar.** Para las piezas del marco y la cabecera, lee posiciones y tamaños reales en el navegador (por ejemplo con `getBoundingClientRect`) y compáralos con los del diseño. Una captura sirve para que la persona vea, no para dar por bueno.
6. **Lo inexplicable se dice.** Si una captura muestra algo que las medidas no explican (por ejemplo, un píxel de borde), anótalo en el informe como no resuelto en vez de ocultarlo.

## 2. Barras de desplazamiento finas

Hay dos mecanismos y en Chrome no se pueden mezclar: si un elemento tiene `scrollbar-width` o `scrollbar-color`, Chrome ignora `::-webkit-scrollbar`. Por eso van separados:

```css
@supports selector(::-webkit-scrollbar) {
  ::-webkit-scrollbar { width:4px; height:4px; }
  ::-webkit-scrollbar-track { background:transparent; }
  ::-webkit-scrollbar-thumb { background:var(--acento); border-radius:2px; }
}
@supports not selector(::-webkit-scrollbar) {
  * { scrollbar-width:thin; scrollbar-color:var(--acento) transparent; }
}
```

- Las barras ocupan espacio: un contenedor con barra pierde ese ancho y sus hijos pueden cambiar de tamaño. Reserva el hueco con `scrollbar-gutter: stable` si el ancho de los hijos importa (por ejemplo, las píldoras de un esquema).
- Mide el grosor real: `elemento.offsetWidth - elemento.clientWidth`. Comprueba cada zona con desplazamiento (el texto, el esquema, listas).

## 3. Tipografías

- Las que no son del sistema van en el repositorio con su licencia, y se cargan con `@font-face` desde ruta local (funcionan sin conexión).
- Espera a `document.fonts.ready` antes de medir; las medidas antes de cargar la fuente son falsas.

## 4. Comprobar con el navegador

- Playwright no abre `file://`: sirve la carpeta por HTTP local (por ejemplo `python -m http.server <puerto> --bind 127.0.0.1`), comprueba, **para el servidor y borra las capturas temporales** al terminar.
- Cambiar el tamaño de la ventana antes de cada comprobación (se puede restablecer al navegar).
- Revisa también los estados que no se ven de un vistazo: abierto el selector o menú, error, vacío, simulacro.

## 5. Errores comunes

- Copiar el diseño a ojo y declararlo igual.
- Un diseño que solo se ve bien a un ancho.
- Dos medidas que deben coincidir escritas a mano en dos sitios.
- Poner `scrollbar-width` y `::-webkit-scrollbar` a la vez y no ver el efecto en Chrome.
- Medir antes de que carguen las fuentes.
- Dejar el servidor local o las capturas temporales sin limpiar.
