# Curador de Retrogaming · ARA 5149

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5149/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5149/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Retrogaming logo">

**Curador de retrogaming con selección comentada, criterios, rankings personales y recomendaciones locales.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Curador de retrogaming con selección comentada, criterios, rankings personales y recomendaciones locales. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Clasifica por la biblioteca que realmente tienes: juegos tuyos, minutos y notas en este dispositivo vencen a cualquier top diez global, y las referencias quedan breves.
- El retrogaming mantiene honesto el hardware antiguo: contactos limpios, baterías de guardado revisadas y manuales y recuerdos catalogados en este dispositivo.
- El progreso es información, no presión: una semana de juego más lenta es un dato para el plan, y el descanso de manos, ojos y espalda va antes que la prisa por el plazo.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tus partidas, notas, referencias o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:51490> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Elementos por clasificar (sesiones retro)** = `48.0`
- **Ya clasificados** = `12.0`
- **Clasificados por semana** = `2.0`
- **Semanas de curaduría** = `10.0`

Salidas:

- **Falta clasificar**: `36.0`
- **Necesario por semana**: `3.6`
- **Proyección de clasificados**: `32.0`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara5149 demo
Retrogaming Curator
{"agent": "ara5149", "name": "Retrogaming Curator", "inputs": [48.0, 12.0, 2.0, 10.0], "result": [36.0, 3.6, 32.0, 25.0]}
$ ./bin/ara5149 calculate 48.0 12.0 2.0 10.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara5149","port":51490}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus páginas, escenas y notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo. Sin apuestas y sin dinero real: registros, rankings y récords personales son solo notas de juego. Contenido de juegos protegidos solo como referencia breve; juega y comparte solo lo tuyo o licenciado para ti. El retrogaming mantiene honesto el hardware antiguo: contactos limpios, baterías de guardado revisadas y manuales y recuerdos catalogados en este dispositivo.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (51xx · Videojuegos, Mundos Digitales y Juego).
