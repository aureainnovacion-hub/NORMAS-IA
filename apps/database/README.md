# Base de Datos

Esta capa centraliza todo lo relacionado con el esquema de datos, las migraciones y la carga inicial de datos (seeding). Mantenerlo separado del código backend permite un control de versiones de la estructura de datos independiente de la aplicación.

## Estructura de Directorios

| Directorio | Propósito |
|---|---|
| `migrations/` | Scripts de migración que alteran el esquema de la base de datos de forma incremental y reversible. |
| `schema/` | Definiciones de esquemas base o diagramas entidad-relación (ERD). |
| `seeds/` | Scripts para poblar la base de datos con datos iniciales o de prueba. |

## Mejores Prácticas

1. **Inmutabilidad de Migraciones:** Nunca modifique un archivo de migración que ya ha sido aplicado en producción. Cree uno nuevo para alterar el esquema.
2. **Reversibilidad:** Todas las migraciones deben contener instrucciones explícitas sobre cómo revertir (rollback) el cambio.
3. **Semillas Idempotentes:** Los scripts de `seeds` deben poder ejecutarse múltiples veces sin duplicar datos (usar "upserts").
4. **Independencia del Entorno:** Configure sus herramientas de migración para aplicar migraciones diferentes según el entorno (producción vs pruebas locales).
