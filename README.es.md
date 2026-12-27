# 👶 ARA 5482 · Cronista · Primeros Años del Bebé

[![CI](https://github.com/allyxzs/ara5482/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5482/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5482/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5482/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5482/)

## Acerca de
Agente local-first y trilingüe para **Primeros Años del Bebé** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 👶 Fundamentos de primeros años del bebé
- 👶 Plan semanal de primeros años del bebé
- 👶 Lista de verificación de primeros años del bebé
- 👶 Notas de primeros años del bebé

## Captura
![ARA 5482 screenshot](docs/screenshot.png)

## Demostración
![ARA 5482 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Ningún dato de niños sale de este dispositivo; contenido educativo según seguridad infantil.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5482.cr` with specs in `spec/ara5482_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
