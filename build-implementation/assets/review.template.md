# Revisión manual: <historia>

Fecha: <AAAA-MM-DD> · Revisa: <persona> · Estado: <pendiente | en curso | cerrada>

> Marca cada prueba con ✅ bien o ❌ mal (y qué viste). Quien implementa rellena todo lo demás antes de pasar el guion. Borra esta nota al terminar.
> Reglas: una acción por línea, en llano y sin pedir conocimiento del código; «➜ Debes ver» siempre concreto; cada prueba lleva su criterio (`A#`).

## 1️⃣ Cómo arrancar

1. 💻 En la raíz del repo: `<comando>` ➜ <qué sale: puertos, mensaje>
2. 🌐 Abre `<URL>` en <navegador>. (Sin pantalla, por ejemplo una herramienta de línea de comandos: quita este paso y di cómo ejecutar cada prueba.)
3. 🗂️ Datos: <qué datos usar y cómo conseguirlos, en una línea>. Antes, copia de seguridad de lo tuyo: <cómo>.

> Solo si alguna prueba lo necesita: <clave de la API, tamaño de ventana, parar el servidor…>
> Datos inventados (si hacen falta): `<historia>-datos-de-prueba.md` · cargar: <cómo> · borrar: <cómo> · pruebas que los usan: <números>

## 2️⃣ Ya lo comprueban las pruebas automáticas (no lo repitas)

- **<A#>** <qué garantiza, en llano, en una línea>
- 👀 **Lo que las pruebas no ven y verás tú:** <cómo se ve, el ratón real, el foco con Tab…>

## 3️⃣ Camino normal

### 🟢 Prueba 1: <título corto> · <A#>

1. <una acción>
2. <una acción>

➜ 👀 Debes ver: <resultado esperado>

☐ ✅ bien   ☐ ❌ mal → <qué viste>

## 4️⃣ Si algo falla

### 🔴 Prueba <n>: <fallo que provocas> · <A#>

1. <una acción>

➜ 👀 Debes ver: <comportamiento esperado>

☐ ✅ bien   ☐ ❌ mal → <qué viste>

## 5️⃣ Lo que no se pudo comprobar

- <qué y por qué (por ejemplo, no hay navegador en el entorno del agente)>
