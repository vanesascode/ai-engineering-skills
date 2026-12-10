# Evaluación de la IA con un conjunto cerrado

Léelo si el sistema usa un modelo (LLM, clasificador, extractor). El brief exige un **conjunto de evaluación cerrado** y Specify elige el modelo con él; aquí se dice cómo se construye, cómo se ejecuta y cómo se usa durante la construcción y el piloto.

## 1. Qué es y por qué cerrado

Una colección fija de casos de entrada con su resultado esperado (o con un criterio para juzgarlo), que se ejecuta siempre igual. **Cerrado** significa que se fija antes de ver resultados y no se cambia para que salgan mejor: si se ajusta a lo que el modelo ya hace bien, mide la herramienta, no la realidad.

## 2. Cómo se construye

- **Casos reales o realistas**, del flujo del piloto, no inventados para lucir. Si contienen datos personales o sensibles, se anonimizan antes y el conjunto vive donde diga la constitución.
- **Cobertura por tipo de error:** casos donde el error sería un falso positivo y casos donde sería un falso negativo, más los casos límite que Discover nombró (vacíos, ambiguos, fuera de dominio, entradas que deben bloquearse).
- **Resultado esperado escrito** para cada caso, o una regla para juzgarlo (por ejemplo: "cita un fragmento que existe en el texto de entrada"). Lo valida la persona que conoce el dominio.
- **Tamaño:** el que permita ver cada tipo de error con más de un ejemplo. Decenas de casos bien elegidos valen más que cientos sin revisar.
- **Versionado** en el repositorio (o en la carpeta de datos si es sensible), con fecha.

## 3. Cómo se ejecuta

- Un comando o script que recorre el conjunto y produce una tabla: caso, salida, correcto o no, tipo de error, latencia y coste.
- **Versión fija** de modelo, prompt y parámetros, anotada en cada ejecución. Cambiar cualquiera de ellos es otra ejecución, no una corrección.
- Si el juicio es automático con otro modelo ("modelo juez"), se comprueba a mano una muestra para saber si el juez acierta.

## 4. Cuándo se ejecuta

| Momento | Para qué |
|---|---|
| Specify, al elegir el modelo | Comparar candidatos con la misma tabla (errores por tipo, latencia, coste) |
| Build, al cambiar el prompt, el modelo o la lógica que lo rodea | Detectar regresiones antes de cerrar la historia |
| Arranque del piloto | Fijar el punto de partida de la versión medida |
| Cierre del piloto | Comparar con el arranque, con la misma versión |

## 5. Qué se reporta

Errores por tipo frente a las tolerancias de Discover, latencia (media y peor caso), coste por operación y los casos que fallaron, con su salida real. Nunca una sola cifra de "precisión": puede ser alta y fallar justo en el error que más duele.
