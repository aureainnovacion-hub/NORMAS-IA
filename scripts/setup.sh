#!/usr/bin/env bash
# =============================================================================
# Script de Configuración Inicial del Proyecto
# Ejecutar una sola vez al clonar el repositorio.
# =============================================================================

set -euo pipefail

echo "=============================================="
echo "  Configuración Inicial del Proyecto"
echo "=============================================="

# Verificar que existe el archivo de entorno de ejemplo
if [ ! -f "config/envs/example.env" ]; then
    echo "ERROR: No se encontró config/envs/example.env"
    exit 1
fi

# Crear archivo .env local si no existe
if [ ! -f ".env" ]; then
    echo "Creando archivo .env a partir de example.env..."
    cp config/envs/example.env .env
    echo "AVISO: Se ha creado el archivo .env. Por favor, complete los valores necesarios."
else
    echo "El archivo .env ya existe. No se sobreescribirá."
fi

# Instalar hooks de Git para pre-commit (si pre-commit está disponible)
if command -v pre-commit &> /dev/null; then
    echo "Instalando hooks de pre-commit..."
    pre-commit install
else
    echo "AVISO: pre-commit no está instalado. Se recomienda instalarlo: pip install pre-commit"
fi

echo ""
echo "Configuración inicial completada."
echo "Recuerde revisar y completar el archivo .env antes de iniciar el desarrollo."
