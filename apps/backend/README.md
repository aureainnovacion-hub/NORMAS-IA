# Backend

Esta capa contiene la lógica de negocio, las API y la gestión de datos. Sigue el patrón estándar de capas: Controlador-Servicio-Repositorio.

## Estructura de Directorios

La estructura interna fomenta la separación de responsabilidades y la mantenibilidad a medida que el proyecto crece:

| Directorio | Propósito |
|---|---|
| `src/config/` | Archivos de configuración (variables de entorno, conexión a BD, logs). |
| `src/controllers/` | Manejadores de solicitudes HTTP. Extraen parámetros y llaman a servicios. |
| `src/middlewares/` | Funciones interceptoras (autenticación, validación de schemas, manejo de errores). |
| `src/models/` | Definición de entidades, esquemas de bases de datos o DTOs. |
| `src/routes/` | Definición de endpoints y asignación a controladores específicos. |
| `src/services/` | Contiene toda la lógica de negocio central y orquestación. |
| `src/utils/` | Funciones auxiliares, formateadores, encriptadores y constantes. |

## Mejores Prácticas

1. **Controladores Delgados:** Los controladores solo deben procesar la petición y devolver la respuesta. La lógica pertenece a los servicios.
2. **Validación:** Valide todas las entradas en la capa de rutas/middlewares antes de llegar al controlador.
3. **Manejo de Errores:** Utilice un middleware centralizado para capturar y formatear errores consistentes hacia el cliente.
4. **Inyección de Dependencias:** Diseñe servicios de forma que puedan ser fácilmente probados mediante mocks de repositorios.
