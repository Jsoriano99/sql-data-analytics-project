# Fase 1: Framing the Problem

> Para qué sirve: antes de escribir una sola query, saber **para quién** trabajo, **qué pregunta** respondo y
> **con qué números** sabré si la he respondido. Si esto falla, el SQL puede estar perfecto y no servir para nada.

## 1. Stakeholder

| | |
|---|---|
| **Cargo** | Head of Marketing, EE. UU. (Google Merchandise Store) |
| **Objetivo** | Repartir el presupuesto de marketing hacia los canales que más venden |
| **Dolores** | 1) Dinero en canales que traen visitas pero no ventas · 2) No puede demostrar a dirección qué funciona · 3) Mucho tráfico que se va sin comprar |
| **Nivel de datos** | Medio: lee dashboards y KPIs, no SQL → recibe conclusiones y cifras, no queries |

*Stakeholder = quien recibe el análisis y decide con él. El analista (yo) no es el stakeholder. Data Engineering
es un stakeholder secundario: a ellos se les reportan los problemas de calidad de datos.*

## 2. Pregunta de negocio (CMT: Clara, Medible, Temporal)

> **Entre el 1 de octubre y el 31 de diciembre de 2016, ¿qué canales de captación tienen la mayor y la menor tasa
> de conversión, y cuántos ingresos aporta cada uno?**

- **Clara:** canal (`channelGrouping`) y métrica definidos.
- **Medible:** sale de `transactions` y `transactionrevenue`.
- **Temporal:** fechas exactas del dataset.
- **Por qué esta y no otra:** medir solo tráfico (visitas) no responde al dolor del stakeholder. Un canal con
  pocas visitas puede vender mucho, y uno con muchas puede no vender nada.

## 3. KPIs

| KPI | Fórmula | Qué dolor resuelve |
|-----|---------|--------------------|
| Tasa de conversión por canal | sesiones con `transactions` ≥ 1 ÷ sesiones | Qué canal vende de verdad, no solo trae gente |
| Ingresos por canal | SUM(`transactionrevenue`) / 1.000.000 | Cuánto dinero aporta cada canal → adónde mover presupuesto |
| Bounce rate por canal | sesiones con `bounces` = 1 ÷ sesiones | Qué canal trae visitas que se van sin mirar nada |
| *(contexto)* Sesiones por canal | nº de sesiones por `channelGrouping` | Tamaño de cada canal: una tasa alta con 10 visitas no vale lo mismo que con 10.000 |

Definiciones clave: **1 fila = 1 sesión** (se valida en la fase de preparación de datos) · **bounce** = ver una sola página y salir ·
**tasa de conversión ≠ CTR** (CTR = clics ÷ impresiones; aquí no hay datos de clics).

## 4. Limitaciones

- **No hay datos de coste por canal.** Puedo decir qué canal *vende más*, pero no cuál es *más rentable* (ROI).
- Calidad de datos a validar en la preparación: posibles sesiones duplicadas y valores de región vacíos.

## Summary (EN)

> I worked for the US Head of Marketing of the Google Merchandise Store, who needed to know which channels to
> invest in and to prove it to leadership. My question was: between October 1 and December 31, 2016, which
> acquisition channels have the highest and lowest conversion rate, and how much revenue does each one bring?
> I used three KPIs per channel: conversion rate, total revenue and bounce rate, with sessions for context.
> The main limitation is that there is no cost data per channel, so I can say which channel sells more, but not
> which one is more profitable.
