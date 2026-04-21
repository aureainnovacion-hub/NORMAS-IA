# Frontend

Esta capa contiene la aplicación de interfaz de usuario. Está diseñada siguiendo las mejores prácticas para aplicaciones escalables (como React, Vue o Angular).

## Estructura de Directorios

La estructura interna se organiza por características (feature-based) y responsabilidades:

| Directorio | Propósito |
|---|---|
| `src/assets/` | Archivos estáticos como imágenes, fuentes y estilos globales. |
| `src/components/` | Componentes de UI reutilizables y agnósticos al dominio (botones, inputs, modales). |
| `src/features/` | Módulos específicos del dominio. Cada característica contiene sus propios componentes, hooks y servicios. |
| `src/hooks/` | Custom hooks compartidos en toda la aplicación. |
| `src/layouts/` | Componentes estructurales de página (navegación, footer, sidebars). |
| `src/pages/` | Vistas principales asociadas a rutas. Deben contener mínima lógica y componer características. |
| `src/services/` | Integración con APIs externas y el backend. |
| `src/store/` | Configuración del estado global (Redux, Zustand, Pinia, etc.). |
| `src/utils/` | Funciones auxiliares y formateadores puros. |

## Mejores Prácticas

1. **Aislamiento:** Mantenga la lógica de negocio fuera de los componentes de UI.
2. **Modularidad:** Utilice el directorio `features` para agrupar todo lo relacionado con una funcionalidad específica.
3. **Tipado:** Utilice TypeScript para definir interfaces claras de los datos recibidos del backend.
