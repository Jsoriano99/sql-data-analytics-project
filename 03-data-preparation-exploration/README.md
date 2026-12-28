# Fase 3: Data Preparation & Exploration

> Para qué sirve: comprobar que los datos están completos y decidir **qué identifica a una sesión**, antes de contar nada.

Script: [`sql/02_data_exploration.sql`](sql/02_data_exploration.sql)

## Comprobaciones

| Pregunta | Resultado | Principio (4C) |
|----------|-----------|----------------|
| ¿Hay nulos en `visitid`? | No: 99.101 filas y 99.101 valores | **Complete** |
| ¿`visitid` es único? | No, hay valores repetidos | **Conformed** |
| ¿`visitid` + `fullvisitorid` es único? | Sí, salvo 2 claves que salen dos veces | **Conformed** |

## Decisiones

| Decisión | Por qué |
|----------|---------|
| Clave `unique_session_id` = `fullvisitorid` + `visitid` | `visitid` solo no basta: dos personas pueden entrar en el mismo segundo. |
| No borrar las 2 claves repetidas | Son visitas que empezaron justo antes de medianoche (hora de California) y quedaron partidas en dos filas. No son duplicados. |
| Contar con `COUNT(DISTINCT unique_session_id)` | Así cada visita partida cuenta una vez: 99.099 sesiones únicas. |
| Fijar `time_zone = '+00:00'` (UTC) | `FROM_UNIXTIME` usa la zona horaria de la conexión. Sin fijarla, cada ordenador daría un resultado distinto por día. |
| Restar 8 horas solo al mirar la clave repetida | Los archivos se cortan a medianoche de California (UTC-8 en invierno). En UTC son casi las 8 de la mañana y el corte no se vería. |

Los valores vacíos de `region` se revisarán en el análisis por región.

## Summary (EN)

> I checked that no session was missing its visit ID and looked for the key that identifies a session. The visit ID
> was not unique on its own, so I combined it with the visitor ID. Only two keys were still repeated. I inspected
> them and found visits split in two at midnight, so I kept every row and counted distinct keys: 99,099 sessions.
