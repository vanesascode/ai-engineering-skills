# Puntos de control durante la historia

Léelo al escribir el plan (paso 2) y al llegar a cada punto de control. El QA de la historia terminada es otra cosa: lo lleva `review-and-qa`.

Los tests automáticos no cubren lo que solo una persona percibe (cómo se siente un scroll, una tecla, el contraste, un texto). Por eso, una historia se divide en pasos pequeños y probables por sí solos (plan, paso 2 de `SKILL.md`). A cada paso que **cambia algo que se puede ver o usar** se le añade un punto de control: una comprobación manual corta que la persona hace antes de que sigas con el paso siguiente.

- **Qué lleva:** cómo arrancarlo (un comando), qué hacer (1 a 3 acciones), qué debería ver, y a qué criterio `A#` o regla corresponde.
- **Cuáles:** solo los pasos con efecto visible o usable. Un paso interno (un módulo sin pantalla, una función pura) no lleva punto de control; lo cubren sus tests.
- **Cuándo:** se anuncian en el plan, marcados ("punto de control") y en el orden en que se harán. Al llegar a uno, **para**, dile a la persona qué probar y espera su resultado ("bien" o qué falla) antes de seguir. Un fallo se corrige en ese paso, no al final.
- **Tamaño:** que se haga en menos de dos minutos. Si necesita más, el paso es demasiado grande: divídelo.
- **Con pocos datos:** ofrece datos de ejemplo y el comando para cargarlos, para no pedirle que prepare nada.
