# Harvest & Storage Bed Planner · ARA 3495

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Plans how many harvest crates fit a bed from length, width, spacing and a reserve margin.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Plans how many harvest crates fit a bed from length, width, spacing and a reserve margin. The demo is offline and deterministic: same input, same output, every time.

- Spacing is a promise of light and air; crowding breaks it quietly.
- Keep the reserve margin: paths, edges and one failed seedling.
- Measure the bed once, in metres, before ordering anything.
- Round plants down, never up: the bed does not stretch.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:34950> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Bed length (m)** = `4.0`
- **Bed width (m)** = `1.2`
- **Spacing (cm)** = `35.0`
- **Reserve margin (%)** = `15.0`

Outputs:

- **Plants that fit**: `39.18`
- **Bed area (m2)**: `4.8`
- **Plants after reserve**: `33.31`
- **Effective spacing (cm)**: `35.0`

```console
$ ./bin/ara3495 demo
Harvest & Storage Bed Planner
{"agent": "ara3495", "name": "Harvest & Storage Bed Planner", "inputs": [4.0, 1.2, 35.0, 15.0], "result": [39.18, 4.8, 33.31, 35.0]}
$ ./bin/ara3495 calculate 4.0 1.2 35.0 15.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3495","port":34950}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your numbers never leave this machine.

## Honest limits

Planning aid, not professional agronomy: spacing, water and dates are starting estimates for a home garden. Soil, climate, cultivar and pests change everything - observe your plants, follow the seed packet and local guidance, and adjust. Nothing here replaces an agronomist for commercial growing.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math, variant factor, validation, trilingual page, linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (34xx · Garden, Plants & Cultivation).
