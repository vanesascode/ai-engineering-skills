# Revisión manual de la persona: puntos de control y QA de la historia

Los tests automáticos no cubren lo que solo una persona percibe (cómo se siente un scroll, una tecla, el contraste, un texto, el tamaño de ventana real). Este documento define dos momentos en los que la persona prueba a mano. Los escribe quien implementa, para alguien que no ha visto el código.

## 1. Puntos de control durante la historia (incremental)

Una historia se divide en pasos pequeños y probables por sí solos (plan, paso 2 de `SKILL.md`). A cada paso que **cambia algo que se puede ver o usar** se le añade un punto de control: una comprobación manual corta que la persona hace antes de que sigas con el paso siguiente.

- **Qué lleva:** cómo arrancarlo (un comando), qué hacer (1 a 3 acciones), qué debería ver, y a qué criterio `A#` o regla corresponde.
- **Cuáles:** solo los pasos con efecto visible o usable. Un paso interno (un módulo sin pantalla, una función pura) no lleva punto de control; lo cubren sus tests.
- **Cuándo:** se anuncian en el plan, marcados ("punto de control") y en el orden en que se harán. Al llegar a uno, **para**, dile a la persona qué probar y espera su resultado ("bien" o qué falla) antes de seguir. Un fallo se corrige en ese paso, no al final.
- **Tamaño:** que se haga en menos de dos minutos. Si necesita más, el paso es demasiado grande: divídelo.
- **Con pocos datos:** ofrece datos de ejemplo y el comando para cargarlos, para no pedirle que prepare nada.

## 2. QA al cerrar la historia

Cuando la historia está terminada y sus tests automáticos pasan, escribe un guion de revisión en `docs/<feature>/review/<historia>-revision-manual.md` (copia `assets/review.template.md`).

- **Formato (`assets/review.template.md`):** bloques cortos, no tablas de seis columnas. Cada prueba es un bloque con su título y criterio `A#`, acciones numeradas (una por línea), `➜ 👀 Debes ver` y una casilla `☐ ✅ bien ☐ ❌ mal`. Los títulos de sección solo llevan su número; cada prueba lleva 🟢 si es del camino normal o 🔴 si provoca un fallo.
- **Cómo arrancar, en pasos numerados:** el comando y qué sale, la dirección que se abre y qué datos usar (con copia de seguridad de lo suyo). Los requisitos extra (clave de la API, tamaño de ventana) solo si alguna prueba los necesita.
- **Un solo recorrido, sin repetir:** el camino normal (una prueba por criterio de aceptación, en el orden de una persona real) y, aparte, lo que pasa si algo falla. Los puntos de control ya hechos en el plan (`🧪 Lo pruebas tú`) no se vuelven a escribir aquí.
- **Solo lo que no cubre un test automático.** «Ya lo comprueban las pruebas» lista cada criterio en una línea y en llano, sin nombres de prueba (esos van en el informe final), y termina con lo que las pruebas no ven y verá la persona.
- **Datos de prueba (si hacen falta).** Para casos que los datos reales no ofrecen (enlaces rotos, textos con formato), crea datos inventados en `docs/<feature>/review/<historia>-datos-de-prueba.md` (el nombre no lleva palabras que un hook de privacidad del proyecto pueda tomar por datos personales, como «guion», «cv» u «oferta») y descríbelos en "Cómo arrancar": cómo cargarlos, cómo borrarlos al terminar y qué filas los usan. Las filas dicen cuál de los dos conjuntos de datos usan; los datos reales de la persona no se editan.
- **Casos límite y fallos** relevantes de la spec (sección «Si algo falla»): al menos un fallo por flujo, el que haga más daño si falla.
- **Lo que no se pudo comprobar** y por qué.
- La historia **no se da por cerrada** hasta que la persona anote el resultado. Un "mal" se vuelve a corregir y se repite solo esa fila.
- La revisión del sprint en `BACKLOG.md` enlaza estos guiones, y el informe final enlaza el de la historia.

## 3. Qué se hace con los guiones al cerrar el sprint

- **Durante el sprint** los guiones viven en `docs/<feature>/review/<historia>-revision-manual.md`.
- **Al cerrar el sprint**, anota el resultado de cada historia en la tabla "Revisión y retrospectiva por sprint" de `BACKLOG.md` (qué criterios se cumplen, qué falló y se corrigió).
- **Después, archívalos** en `docs/<feature>/review/archive/<sprint>/`: no se borran, porque son la prueba de que se hizo QA, pero salen de la carpeta de trabajo. El archivo es de solo lectura y no es fuente de verdad.
- **`PLAN-ACTUAL.md` no se archiva** (ver `plan-actual.md`): es único y se sobrescribe en cada historia; el historial de git guarda las versiones anteriores.

## Reglas

- Lenguaje llano; sin pedir conocimiento del código.
- Cada paso es verificable: "debería ver X", no "comprueba que funciona".
- **Siempre con la plantilla visual, sin tablas:** la revisión manual (`assets/review.template.md`) y la revisión crítica (`assets/critical-review.template.md`) se escriben con sus secciones numeradas, bloques cortos, acciones numeradas y los iconos de cada plantilla. No las conviertas en tablas ni cambies su estructura por tu cuenta.
- No inventes lo que no probaste: si no pudiste ejecutarlo tú (por ejemplo, un navegador), dilo en el guion.
