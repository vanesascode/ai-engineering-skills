# Revisión de código: <historia o cambio>

**Qué se revisó:** <commit, rama, PR o archivos>
**Contra qué:** <historia, ticket o criterios de aceptación; guía raíz, constitución, spec y ADR usados; o «no existen»>

> Se escribe en el idioma de la persona. El ID de cada hallazgo coincide con el del comentario `REVIEW CLAUDE` del código. Un hallazgo por problema (une los relacionados), de mayor a menor riesgo: HIGH, MEDIUM, LOW. Sin tablas: cada hallazgo es un bloque corto.

## 🚦 Resumen

```
🔴 HIGH: <n>     🟠 MEDIUM: <n>     🟡 LOW: <n>     ·     Sospechas sin confirmar: <n>
```

## 1️⃣ Hallazgos y cómo probarlos

### #1 · 🔴 HIGH · <título corto>

**Qué pasa:** <una frase, en llano>

```
<mini dibujo del antes y el después, si ayuda: qué haces → qué pasa → qué debería pasar>
```

- 📍 **Dónde:** `<ruta:línea>` (exacto: `src/main.ts:77` o `src/main.ts:77-84`)
- ⚠️ **Por qué importa:** <una frase: qué se rompe o se pierde>
- 🧪 **Cómo lo pruebas tú:** <o «No se puede probar a mano: motivo»>
    1. <una acción>
    2. <una acción>

    ➜ Si falla ves: <síntoma>. Si está bien ves: <resultado correcto>
- 🤖 **Prueba automática:** <comando o prueba que lo reproduce, «se reprodujo con una prueba temporal ya borrada: cómo repetirla» o «No disponible: motivo» (por ejemplo, una sospecha sin confirmar)>
- 🔧 **Estado:** abierto

> Gravedad: 🔴 HIGH, 🟠 MEDIUM, 🟡 LOW. Las pruebas no gastan dinero ni crean datos en plataformas.

## 2️⃣ Confianza

- ✅ **Verificados** (se abrió el código y a quien lo llama): <IDs>
- ❓ **Sospechas sin confirmar:** <IDs y qué falta para confirmarlas>
- 🗑️ **Descartado:** <lo que se miró y no es un problema, con el motivo>

## 3️⃣ No revisado

- <qué quedó fuera: archivos, escenarios que no se pudieron comprobar, y por qué>
