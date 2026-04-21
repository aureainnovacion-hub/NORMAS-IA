#!/usr/bin/env bash
# =============================================================================
# Script de Verificación de Salud del Entorno
# Verifica que el entorno esté correctamente configurado.
# =============================================================================

set -euo pipefail

ERRORS=0

echo "=============================================="
echo "  Verificación de Salud del Entorno"
echo "=============================================="

# Verificar que existe el archivo .env
if [ ! -f ".env" ]; then
    echo "ERROR: No se encontró el archivo .env"
    echo "       Ejecute scripts/setup.sh para crearlo."
    ERRORS=$((ERRORS + 1))
else
    echo "OK: Archivo .env encontrado."
fi

# Verificar variables de entorno críticas
REQUIRED_VARS=("APP_NAME" "APP_ENV" "DB_HOST")
for var in "${REQUIRED_VARS[@]}"; do
    if grep -q "^${var}=$" .env 2>/dev/null || ! grep -q "^${var}=" .env 2>/dev/null; then
        echo "AVISO: La variable ${var} no está configurada en .env"
    else
        echo "OK: Variable ${var} configurada."
    fi
done

echo ""
if [ $ERRORS -gt 0 ]; then
    echo "Se encontraron ${ERRORS} error(es). Por favor, corrija los problemas antes de continuar."
    exit 1
else
    echo "Verificación completada sin errores críticos."
fi
