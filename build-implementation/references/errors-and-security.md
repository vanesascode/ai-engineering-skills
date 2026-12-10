# Errores y seguridad

Léelo al escribir validaciones, integraciones, autenticación o consultas.

## Errores

- Valida entradas en los **bordes** (DTOs, pipes, formularios) y confía en lo ya validado dentro.
- Fallos de sistemas externos (ERP, almacén, correo, terceros): captúralos, registra contexto útil (id, causa) y decide **explícitamente** si el fallo bloquea la operación o solo avisa. Nunca silencies: prohibido el `catch` vacío; cada error se gestiona, se registra con contexto o se relanza.
- Si una integración puede no estar configurada (URL o secreto ausentes), define qué hace: omitir, avisar o fallar. Documenta la decisión; el valor por defecto "seguir sin avisar" es peligroso.
- Operaciones que pueden repetirse (eventos, webhooks, reintentos) deben ser **idempotentes**: repetirlas no duplica efectos.
- Toda llamada a una API externa, a una base de datos remota o a un servicio tiene un **timeout explícito**; sin él, un servicio lento cuelga al resto. Usa el valor de `ARCHITECTURE.md` si lo define.
- Reintentos: solo para errores transitorios (timeouts, 429, 5xx), con espera creciente y límite.
- Mensajes de error claros para quien los lee; sin filtrar secretos ni datos internos.

## Seguridad

- Nada de secretos en código ni en logs: variables de entorno.
- Autenticación y permisos comprobados en el **back**, no solo ocultando botones.
- Si la comunicación entre servicios usa firma, verifica firma y timestamp en el receptor.
- Parámetros enlazados en consultas; cuidado con SQL en bruto y con los tipos de los parámetros (consulta la sección de TypeORM y MSSQL del `CLAUDE.md` raíz).
- No dejes configuraciones "solo para local" que puedan llegar a producción (certificados desactivados, firmas opcionales).
- No registres datos personales ni credenciales.
- Revisa que los datos de un usuario o país no se filtren a otro.

## Trazabilidad e historial

- Todo cambio de estado de una entidad crítica registra **quién, cuándo y por qué**. Si la spec define la auditoría (`ARCHITECTURE.md` sección 6), impleméntala tal cual; si no la define y la entidad es crítica, avísalo en el informe.
- El historial y los registros de auditoría **no se sobrescriben ni se borran**: se añaden registros nuevos. Los datos que la spec marca como no sobrescribibles se versionan o se reabren, no se editan.
