# Olores y heurísticas de código limpio

Resumen propio del capítulo 17 de *Clean Code* (Robert C. Martin), con sus códigos (C1, F3, G5, N1, T5...) para poder consultar el original. Léelo antes de escribir código y vuelve a la tabla de tu caso al repasar el diff. No son reglas para aplicar a ciegas: son señales de que algo huele mal. Los ejemplos del libro son de Java; aquí se dejan solo las ideas que valen en cualquier lenguaje (se omiten J1 a J3, propias de Java).

## Cómo se combina con las otras reglas de esta skill

- **El patrón del repo manda** (`code-and-layers.md`). Si una heurística choca con él, sigue el repo y anótalo en el informe.
- **Duplicación (G5) frente a no abstraer antes de la tercera repetición:** gana la segunda. Con dos repeticiones, deja el código tal cual; con tres, extrae.
- **Comentarios:** esta skill no añade comentarios nuevos. C1 a C5 dicen cuándo un comentario sobra o miente; si el código necesita explicación, mejora el nombre o extrae una función antes de comentar.
- **Mínimo código:** G23 (polimorfismo en lugar de `switch`) y G27 (estructura en lugar de convención) no autorizan a crear jerarquías o capas para un caso. Úsalas cuando ya hay repetición o varios tipos.
- **No toques las pruebas para que pasen** coincide con G4 (no anular seguridades) y T4.

## 1. Al nombrar (N)

| Código | Idea | Cómo aplicarla |
|---|---|---|
| N1 | El nombre describe de verdad lo que es o hace | Tómate el tiempo; el nombre del glosario de Discover gana. Revisa nombres cuando el significado cambie |
| N2 | Nombra al nivel de abstracción de donde estás | Si la interfaz habla de "marcar un teléfono" y mañana no habrá teléfono, el nombre está a un nivel demasiado bajo |
| N3 | Usa la nomenclatura estándar | Convenciones del lenguaje, nombres de patrones y el lenguaje del proyecto |
| N4 | Sin ambigüedad | Si dos funciones se llaman casi igual y hacen cosas distintas, renombra: mejor un nombre largo y preciso |
| N5 | Nombre largo para ámbito largo | `i` vale en cinco líneas; en un módulo entero, no |
| N6 | Sin codificar tipo ni ámbito en el nombre | Nada de prefijos tipo `m_` o notación húngara |
| N7 | El nombre dice los efectos secundarios | Si una función "obtiene" y además crea, no se llama `get`; se llama como lo que hace |
| G20 | El nombre dice qué hace | Si hay que leer la implementación para saberlo, cambia el nombre |
| G11 | Consistencia | Lo parecido se hace y se nombra igual en todo el código |

### Prueba de cada nombre nuevo

Dedica tiempo a cada nombre: quien lee el código no tiene en la cabeza lo que tú sabes al escribirlo. Pasa cada clase, función, parámetro, variable y fichero nuevo por estas preguntas. Si falla una, busca otro nombre.

1. **¿Se entiende sin salir del fichero?** Una palabra que solo se explica en otro documento no sirve.
2. **¿Podría parecer otra cosa?** Di qué esperaría encontrar alguien que solo lee el nombre: ¿un texto o un objeto?, ¿una cantidad o algo que actúa?, ¿el todo o una parte?
3. **¿Hay ya otra cosa con ese nombre?** Dos cosas distintas, dos nombres.
4. **¿Usa palabras corrientes?** Quien lee puede no tener el inglés como lengua materna: evita palabras con doble sentido.

Ejemplos de un proyecto real (un juego en el que una detective busca datos en un archivo):

| Confuso | Claro | Pregunta que falla |
|---|---|---|
| `TurnState`, en un fichero sin turnos | `DetectiveState` | 1 |
| `TurnContext`, que solo da acceso al archivo | `ArchiveAccess` | 1 |
| `model`, un texto con el nombre del modelo | `model_name` | 2 |
| `Spending`, una clase que apunta y vigila el gasto | `SpendingTracker` | 2 |
| `asked`, la respuesta entera y no solo lo pedido | `reply` | 2 |
| `search_archive`, la herramienta y también la función que llama por dentro | `find_facts` para la función | 3 |
| `uses_left`, donde *left* también es "izquierda" | `remaining_uses` | 4 |

Si quien revisa pregunta qué significa un nombre, el nombre ha fallado: propón otro además de explicarlo.

## 2. Al escribir funciones (F, G)

| Código | Idea | Cómo aplicarla |
|---|---|---|
| G30 | Una función hace una cosa | Si recorre, decide y actúa, son tres funciones |
| G34 | Un solo nivel de abstracción dentro de la función | No mezcles "construir la etiqueta" con "sintaxis de la etiqueta" |
| F1 | Pocos argumentos | Ninguno es lo mejor; uno o dos, bien; tres, con motivo; más de tres, agrúpalos en un objeto o divide |
| F2 | Sin argumentos de salida | Los argumentos son entradas; si hay que cambiar algo, cámbialo en el objeto al que pertenece o devuelve el resultado |
| F3, G15 | Sin argumentos bandera ni selectores | Un `true` o `false` (o un enum) que cambia lo que hace la función son dos funciones |
| G28 | Encapsula las condiciones | `if (debeBorrarse(x))` mejor que dos condiciones encadenadas |
| G29 | Evita condiciones negativas | Expresa lo positivo |
| G33 | Encapsula las condiciones de frontera | Un `nivel + 1` repetido se convierte en `nivelSiguiente` |
| G19 | Variables explicativas | Divide un cálculo en valores intermedios con nombre; es difícil pasarse |
| G25 | Sin números mágicos | Constante con nombre, salvo valores obvios y únicos en su contexto. Vale también para cadenas y valores de prueba |
| G16 | Intención visible | Sin expresiones largas e ilegibles, sin abreviaturas crípticas |
| G21 | Entiende el algoritmo | Que pasen los tests no basta: debes saber por qué funciona. Refactoriza hasta que sea obvio |
| G26 | Sé preciso | Comprueba `null` o vacío cuando proceda, no supongas que la primera coincidencia es la única, dinero en enteros (no decimales), considera la concurrencia |
| G31 | No ocultes acoplamientos temporales | Si A debe ir antes que B, haz que B reciba lo que A produce para que no se pueda llamar al revés |
| G2 | Implementa el comportamiento obvio | Una función `aDia("lunes")` debe aceptar mayúsculas, abreviaturas y lo que cualquiera esperaría |
| G3 | Fronteras correctas | No te fíes de la intuición: busca cada caso límite y escribe su prueba |

## 3. Al repartir responsabilidades (G)

| Código | Idea | Cómo aplicarla |
|---|---|---|
| G17 | Cada cosa donde se espera encontrarla | Decide con cuidado dónde vive el código; el nombre del sitio debe sugerir lo que hace |
| G6 | Código al nivel de abstracción correcto | Detalle de implementación no va en la parte general; si una operación no tiene sentido para todos los casos, no la pongas en la interfaz común |
| G7 | La base no conoce a sus derivados | Lo general no menciona lo particular |
| G8 | Poca información expuesta | Interfaces pequeñas: pocos métodos, pocos campos, todo lo demás privado |
| G13 | Sin acoplamientos artificiales | No dejes una constante o enum en una clase "porque estaba a mano" |
| G14 | Envidia de funcionalidad | Si un método usa más los datos de otro objeto que los propios, quizá deba estar en ese objeto (con la excepción de formateo: no acoples el modelo al informe) |
| G22 | Haz físicas las dependencias lógicas | No supongas algo del otro módulo (por ejemplo su tamaño de página); pídeselo |
| G35 | Datos configurables en niveles altos | Los valores por defecto se definen arriba y se pasan hacia abajo |
| G36 | Evita la navegación transitiva (Ley de Demeter) | Nada de `a.getB().getC().hace()`; pide a tu colaborador inmediato que lo haga |
| G18 | Estático solo si de verdad no hay estado ni variantes | Ante la duda, no estático |
| G23 | Considera el polimorfismo antes que un `switch` | Como máximo un `switch` por tipo de selección, que crea los objetos |
| G27 | Estructura sobre convención | Si puedes forzar una regla con la estructura (una interfaz con métodos obligatorios), mejor que con un nombre |
| G32 | No seas arbitrario | Que se note por qué la estructura es así; lo que parece arbitrario, otros lo cambiarán |
| G24 | Convenciones estándar | Sigue las del equipo y las del lenguaje; no las discutas |

## 4. Lo que sobra (G, F, C)

| Código | Idea | Cómo aplicarla |
|---|---|---|
| G5 | Duplicación | Es una de las reglas más importantes. Bloques copiados, cadenas de `if` repetidas con las mismas condiciones y algoritmos parecidos con distinto texto: son abstracciones sin descubrir (ver arriba la regla de la tercera repetición) |
| G9, F4, C5 | Código muerto | Se borra. El control de versiones lo recuerda |
| G12 | Desorden | Variables sin usar, funciones sin llamar, constructores vacíos, comentarios sin información |
| G10 | Separación vertical | Declara las variables junto a su primer uso; la función privada, justo debajo de donde se usa |
| G1 | Un solo lenguaje por fichero | Minimiza lo que mezclas (HTML dentro de código, SQL dentro de cadenas) |
| C1 | Sin información que no es de comentario | Autor, fechas e historial van en el control de versiones |
| C2 | Comentario obsoleto | Actualízalo o bórralo: miente |
| C3 | Comentario redundante | `i++ // incrementa i`: no aporta |
| C4 | Comentario mal escrito | Si lo escribes, que sea breve, correcto y útil |
| C5 | Código comentado | Se elimina |

## 5. Pruebas (T)

| Código | Idea | Cómo aplicarla |
|---|---|---|
| T1 | Pruebas insuficientes | La suite cubre todo lo que podría romperse, no lo que "parece suficiente" |
| T2 | Usa una herramienta de cobertura | Encuentra lo no probado; en Python, `pytest-cov` (versión por comprobar al instalar) |
| T3 | No omitas pruebas triviales | Son baratas y documentan |
| T4 | Una prueba ignorada es una pregunta sobre una ambigüedad | Si no sabes qué debe pasar, escríbela y marca la duda; no la borres ni la apagues sin decirlo |
| T5 | Prueba las fronteras | El centro del algoritmo suele salir bien; los bordes, no |
| T6 | Prueba a fondo cerca de un bug | Los bugs se agrupan |
| T7 | Los patrones de fallo son reveladores | Mira qué casos fallan juntos |
| T8 | Los patrones de cobertura también | El código que no se ejecuta en los tests que pasan da pistas |
| T9 | Las pruebas, rápidas | Una prueba lenta es una prueba que no se ejecuta |

## 6. Entorno y seguridad (E, G4)

| Código | Idea | Cómo aplicarla |
|---|---|---|
| E1 | Construir es una sola operación | Un comando; en este proyecto, el `check` de `ARCHITECTURE.md` |
| E2 | Las pruebas se lanzan con un solo comando | Rápido, fácil y obvio |
| G4 | No anules las seguridades | No apagues avisos del compilador, ni pruebas, ni reglas de lint para que el build pase; si hay que hacerlo, se dice y se pide confirmación |

## Cómo usarlo al construir

1. **Antes de escribir:** repasa las secciones 1 a 3 que te toquen (nombres, funciones, responsabilidades).
2. **Al revisar tu diff, antes del informe final:** pasa la sección 4 (qué sobra) y la 5 (pruebas), y anota en el informe los olores que has dejado a propósito y por qué.
3. **No refactorices lo ajeno** para cumplirlas: si un olor está fuera del alcance de la historia, se anota en "Fuera de alcance detectado" (regla de cambios pequeños).
4. **Cierre del libro:** la lista no es completa ni sustituye al criterio; refleja un sistema de valores. Si dudas, elige lo más claro para quien lo lea después.
