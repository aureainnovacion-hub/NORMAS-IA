# PLANTILLA

![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)
![CI Status](https://img.shields.io/github/actions/workflow/status/aureainnovacion-hub/PLANTILLA/ci.yml?branch=main)

![Semantic Release](https://img.shields.io/badge/%20%20%F0%9F%93%A6%F0%9F%9A%80-semantic--release-e10079.svg)

> Repositorio plantilla estándar para proyectos informáticos de nivel enterprise. Proporciona una base sólida con configuraciones de seguridad, CI/CD, gestión de entornos, pruebas automatizadas, observabilidad y buenas prácticas desde el primer día.

## Índice

- [Inicio Rápido](#inicio-rápido)
- [Estructura del Repositorio](#estructura-del-repositorio)
- [Entornos](#entornos)
- [Seguridad](#seguridad)
- [CI/CD y Automatización](#cicd-y-automatización)
- [Pruebas](#pruebas)
- [Documentación](#documentación)
- [Contribución](#contribución)

---

## Inicio Rápido

Para comenzar un nuevo proyecto a partir de esta plantilla:

1. Haga clic en el botón **"Use this template"** en GitHub.
2. Al crear el nuevo repositorio, **los workflows de CI/CD se activarán automáticamente** mediante un script de inicialización integrado.
3. Clone su nuevo repositorio y ejecute:

```bash
git clone https://github.com/TU_USUARIO/mi-nuevo-proyecto.git
cd mi-nuevo-proyecto
make install
```

Para levantar todo el entorno de desarrollo local (Frontend, Backend, DB, Redis) usando Docker:

```bash
make dev
```

A continuación, complete los valores del archivo `.env` generado y actualice este `README.md` con la información específica de su proyecto.

---

## Estructura del Repositorio

La estructura de directorios está diseñada para ser clara, escalable y consistente entre proyectos.

| Directorio / Archivo | Descripción |
|---|---|
| `apps/frontend/` | Aplicación de interfaz de usuario (React, Vue, etc.) |
| `apps/backend/` | Lógica de negocio y API (Node.js, Python, etc.) |
| `apps/database/` | Esquemas, migraciones y seeds de la base de datos |
| `docs/` | Documentación técnica (ADRs, API, Seguridad, Observabilidad) |
| `config/envs/` | Archivos de configuración por entorno |
| `deploy/` | Scripts y manifiestos de despliegue |
| `infrastructure/` | Código de infraestructura como código (IaC) |
| `scripts/` | Scripts de utilidad para desarrollo y mantenimiento |
| `tests/` | Pruebas automatizadas (unit, integration, e2e) |
| `.github/workflows/` | Pipelines de CI/CD con GitHub Actions |
| `docker-compose.yml` | Orquestación de contenedores para desarrollo local |
| `Makefile` | Automatización centralizada de tareas del proyecto |
| `.devcontainer/` | Configuración de entorno de desarrollo estandarizado |
| `.commitlintrc.json` | Reglas de formato para mensajes de commit |
| `.releaserc.json` | Configuración de versionado semántico automático |

---

## Entornos

El proyecto soporta tres entornos diferenciados. Consulte `docs/ENVIRONMENTS.md` para la guía completa de configuración.

| Entorno | Rama | Despliegue |
|---|---|---|
| Desarrollo | `feature/*`, `fix/*` | Manual / Local |
| Staging | `develop` | Automático en cada push |
| Producción | `main` | Automático con aprobación manual |

---

## Seguridad

La seguridad está integrada en cada fase del ciclo de desarrollo. Consulte `docs/SECURITY_GUIDE.md` para las directrices completas.

Los workflows de seguridad automatizados incluyen escaneo de secretos con **Gitleaks**, revisión de dependencias vulnerables con **Dependency Review** y actualizaciones automáticas con **Dependabot**. El análisis estático y la cobertura se realizan con herramientas nativas de GitHub Actions.

Para reportar una vulnerabilidad de seguridad, consulte `SECURITY.md`.

---

## CI/CD y Automatización

### GitHub Actions
Los pipelines están organizados por responsabilidad: build, tests, calidad, seguridad, despliegue a staging/producción, releases semánticos y notificaciones.

### Convenciones de Commits
Este repositorio sigue la especificación de [Conventional Commits](https://www.conventionalcommits.org/). Todos los mensajes de commit deben seguir el formato `tipo(ámbito): descripción` y son validados automáticamente mediante **Commitlint** y **Husky**.

### Semantic Release
La generación de números de versión (SemVer) y del archivo `CHANGELOG.md` está completamente automatizada basándose en los mensajes de commit.

---

## Pruebas

La estrategia de pruebas sigue la pirámide de testing. Consulte `docs/TESTING.md` para más detalles.

```
tests/
├── unit/         # Pruebas unitarias (cobertura objetivo: >80%)
├── integration/  # Pruebas de integración
└── e2e/          # Pruebas end-to-end
```

---

## Documentación

La documentación técnica del proyecto se encuentra en el directorio `docs/`:

- `docs/ARCHITECTURE.md` — Arquitectura del sistema y decisiones de diseño.
- `docs/adr/` — Registros de Decisiones de Arquitectura (Architecture Decision Records).
- `docs/api/openapi.yaml` — Especificación de la API REST (Design-First).
- `docs/OBSERVABILITY.md` — Guía de logging, métricas y trazas (OpenTelemetry).
- `docs/RUNBOOK.md` — Procedimientos operacionales y respuesta a incidentes.
- `docs/ENVIRONMENTS.md` — Guía de configuración de entornos y secretos.
- `docs/SECURITY_GUIDE.md` — Directrices de seguridad y autenticación.
- `docs/TESTING.md` — Estrategia y guía de pruebas.

---

## Contribución

Consulte `CONTRIBUTING.md` para las directrices de contribución y `CODE_OF_CONDUCT.md` para las normas de comportamiento en la comunidad.

## Licencia

Este proyecto está bajo la Licencia MIT - vea el archivo [LICENSE](LICENSE) para más detalles.
