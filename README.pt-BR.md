# Colheita e armazenamento · Planejador de canteiro · ARA 3495

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Planeja quantos caixas de colheita cabem num canteiro a partir de comprimento, largura, espaçamento e reserva.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Planeja quantos caixas de colheita cabem num canteiro a partir de comprimento, largura, espaçamento e reserva. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Espaçamento é promessa de luz e ar; apertar quebra em silêncio.
- Mantenha a reserva: caminhos, bordas e uma muda que falha.
- Meça o canteiro uma vez, em metros, antes de encomendar algo.
- Arredonde as plantas para baixo, nunca para cima: o canteiro não estica.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:34950> — EN by default, PT/ES in the selector (preference saved).

## Exemplo real (demo determinística)

Entradas (see `exemplo/entrada.json`):

- **Comprimento do canteiro (m)** = `4.0`
- **Largura do canteiro (m)** = `1.2`
- **Espaçamento (cm)** = `35.0`
- **Margem de reserva (%)** = `15.0`

Saídas:

- **Plantas que cabem**: `39.18`
- **Área do canteiro (m2)**: `4.8`
- **Plantas após a reserva**: `33.31`
- **Espaçamento efetivo (cm)**: `35.0`

```console
$ ./bin/ara3495 demo
Harvest & Storage Bed Planner
{"agent": "ara3495", "name": "Harvest & Storage Bed Planner", "inputs": [4.0, 1.2, 35.0, 15.0], "result": [39.18, 4.8, 33.31, 35.0]}
$ ./bin/ara3495 calculate 4.0 1.2 35.0 15.0 3
```

![Figura principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3495","port":34950}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e no `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus números nunca saem desta máquina.

## Limites honestos

Auxílio de planejamento, não recomendação agronômica profissional: espaçamento, água e datas são estimativas iniciais para jardim caseiro. Solo, clima, cultivar e pragas mudam tudo - observe suas plantas, siga o envelope de sementes e a orientação local, e ajuste. Nada aqui substitui um agrônomo para cultivo comercial.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo, variante, validação, página trilíngue, READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (34xx · Garden, Plants & Cultivation).
