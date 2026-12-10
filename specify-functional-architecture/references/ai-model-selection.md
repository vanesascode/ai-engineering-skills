# Elección de modelo de IA: precisión, velocidad y coste

Léelo **solo si el sistema usa un modelo** (LLM, clasificador, OCR, extractor…). La elección se registra como ADR y se acuerda con negocio.

## Entradas (no se inventan aquí)

- **Tolerancia a cada tipo de error** y límites del negocio: de `DISCOVERY.md` sección 4.
- **Umbrales por tipo de error, latencia y coste**, y el conjunto de evaluación cerrado: de `PILOT-BRIEF.md` secciones 5 y 6.
Si falta alguno, para y vuelve a Discover o al brief. Elegir modelo sin saber qué error duele más es elegir a ciegas.

## Por qué no basta un número global

Un modelo probabilístico se equivoca de dos maneras distintas, con consecuencias distintas. Mide cada una por separado (matriz de confusión: verdaderos y falsos positivos, verdaderos y falsos negativos). Un 95 % global puede esconder que todos los fallos son del tipo grave. La asimetría la decide el negocio, no el equipo técnico: rechazar algo que debía aceptarse suele ser más grave de cara al cliente que aceptar algo que debía rechazarse, pero depende del caso (en una prueba de enfermedad infecciosa, lo grave es el falso negativo). Cada error lleva su propia tolerancia.

## Tabla comparativa (2 o 3 candidatos, no más)

| Modelo | Falsos positivos | Falsos negativos | Latencia (típica y peor caso) | Coste por operación | Coste al volumen esperado | Límites (privacidad, contexto, idioma) | Origen |
|---|---|---|---|---|---|---|---|

- Las tasas de error y la latencia se **miden sobre el conjunto de evaluación cerrado del brief**, no se copian de la web del proveedor. Origen `[Verificado]` si se midió, `[Doc]` si es dato del proveedor.
- El coste al volumen esperado va frente al **techo de coste del brief**.
- Fecha de la medición: los precios y los modelos cambian.

## Cómo decidir

1. **Descarta** lo que incumple una restricción dura: coste, latencia, privacidad, idioma.
2. Entre los que quedan, **elige el más barato que cumple el umbral del error más grave** (no el de mayor precisión media).
3. Presenta a negocio 2 o 3 opciones con su tradeoff en una tabla: "más precisión cuesta más y tarda más". La elección se decide en esa conversación.
4. Registra en una ADR: opciones, tabla, decisión, y **cuándo reabrir** (cambia el volumen, el precio, la tolerancia, o aparece un modelo mejor).

## Palancas para equilibrar los errores (sin cambiar de modelo)

- Umbral de decisión o de confianza: sube uno de los errores y baja el otro.
- Revisión humana de los casos dudosos (cola), en lugar de decidir todo automático.
- Cascada por confianza (ver sección siguiente).
- Prompt, ejemplos o reglas fijas para el error grave.
- Muestreo de auditoría posterior.

## Cascada por confianza (model routing)

Un modelo rápido y barato responde lo que tiene claro; solo los casos dudosos (confianza por debajo de un umbral, p. ej. < 0,9) pasan a un modelo más potente, más lento y más caro.

**Cuándo compensa:** hay volumen, una mayoría de casos fáciles, y el coste o la latencia importan. Con poco volumen o con tolerancia cero al error, la complejidad extra no se paga.

**Lo que hay que comprobar antes de adoptarla:**
- **La confianza debe estar calibrada.** Que un modelo diga "estoy 90 % seguro" no significa que acierte el 90 % de las veces; los LLM suelen mostrar más seguridad de la que tienen. Usa una señal medible (probabilidades del clasificador, logprobs, acuerdo entre varias respuestas, o un verificador), no solo la confianza que el modelo escribe.
- **El umbral se fija midiendo**, sobre el conjunto de evaluación cerrado del brief, no por intuición. Para cada umbral candidato mide: % de casos que se quedan en el modelo barato, acierto de esos casos (por tipo de error), % derivado, coste medio y latencia media y de peor caso.
- **El error grave manda.** Elige el umbral más alto que mantenga el error grave dentro de su tolerancia; no el que más ahorra.
- **Los casos difíciles pagan dos llamadas:** su latencia es la suma. Comprueba que el peor caso cumple el umbral de latencia del brief.
- **Más piezas, más fallos:** hay que registrar qué modelo respondió, con qué confianza, y poder apagar la cascada (volver a un solo modelo) como parte del kill-switch.
- Recomprueba el umbral cuando cambie el modelo, el prompt o el tipo de casos: la calibración no se conserva.

Se registra como ADR: umbral elegido, tabla de medidas, y cuándo reabrir.

## Errores comunes

- Elegir por un benchmark general o por el modelo más grande.
- Dar por buenos de memoria el nombre, la versión, el precio o los límites de un modelo: compruébalos en la documentación del proveedor, con fecha.
- Dar un solo número de precisión.
- Medir con ejemplos que el modelo o la persona ya conocen.
- Olvidar el volumen: el coste por operación parece bajo hasta multiplicarlo.
- Fijar un umbral de confianza (p. ej. 0,9) sin medir si esa confianza está calibrada.
- Decidir el equilibrio entre errores sin preguntar a negocio.
