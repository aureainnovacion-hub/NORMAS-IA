# ==============================================================
# Makefile - Automatización de Tareas
# Centraliza todos los comandos del proyecto.
# ==============================================================

# Variables de entorno
ifneq (,$(wildcard ./.env))
    include .env
    export
endif

APP_NAME ?= plantilla

# Colores para los mensajes
CYAN=\03+33[0;36m
GREEN=\033[0;32m
RED=\033[0;31m
NC=\033[0m # No Color

.PHONY: help install dev up down logs test build clean db-migrate db-seed

# Por defecto, mostrar la ayuda
help:
	@echo "${CYAN}==============================================================${NC}"
	@echo "${CYAN}  $(APP_NAME) - Comandos Disponibles${NC}"
	@echo "${CYAN}==============================================================${NC}"
	@echo "${GREEN}make install${NC}     - Instala dependencias y configura el entorno inicial"
	@echo "${GREEN}make dev${NC}         - Inicia el entorno de desarrollo completo (Docker)"
	@echo "${GREEN}make up${NC}          - Levanta los contenedores en segundo plano"
	@echo "${GREEN}make down${NC}        - Detiene y elimina los contenedores"
	@echo "${GREEN}make logs${NC}        - Muestra los logs de todos los servicios"
	@echo "${GREEN}make test${NC}        - Ejecuta las pruebas unitarias y de integración"
	@echo "${GREEN}make build${NC}       - Construye las imágenes de producción"
	@echo "${GREEN}make clean${NC}       - Limpia volúmenes de Docker y dependencias"
	@echo "${GREEN}make db-migrate${NC}  - Ejecuta las migraciones de base de datos"
	@echo "${GREEN}make db-seed${NC}     - Puebla la base de datos con datos semilla"

# ==========================================
# Configuración e Instalación
# ==========================================
install:
	@echo "${GREEN}>> Configurando entorno inicial...${NC}"
	@chmod +x scripts/setup.sh
	@./scripts/setup.sh
	@echo "${GREEN}>> Instalando dependencias locales (opcional)...${NC}"
	@if command -v npm > /dev/null; then npm install; fi

# ==========================================
# Docker Compose (Desarrollo)
# ==========================================
dev:
	@echo "${GREEN}>> Iniciando entorno de desarrollo...${NC}"
	@docker-compose up --build

up:
	@echo "${GREEN}>> Levantando servicios en segundo plano...${NC}"
	@docker-compose up -d

down:
	@echo "${GREEN}>> Deteniendo servicios...${NC}"
	@docker-compose down

logs:
	@docker-compose logs -f

clean:
	@echo "${RED}>> Limpiando entorno y volúmenes (PELIGRO: borra BD local)...${NC}"
	@docker-compose down -v --remove-orphans
	@rm -rf node_modules apps/frontend/node_modules apps/backend/node_modules

# ==========================================
# Pruebas y Construcción
# ==========================================
test:
	@echo "${GREEN}>> Ejecutando pruebas...${NC}"
	@# Reemplazar con el comando real de tests
	@npm run test --if-present

build:
	@echo "${GREEN}>> Construyendo imágenes de producción...${NC}"
	@docker-compose -f docker-compose.yml build --target production

# ==========================================
# Base de Datos
# ==========================================
db-migrate:
	@echo "${GREEN}>> Ejecutando migraciones...${NC}"
	@# Reemplazar con la herramienta real (Prisma, TypeORM, Alembic, etc)
	@echo "Ejecutando script de migraciones desde apps/database/migrations..."

db-seed:
	@echo "${GREEN}>> Poblando base de datos...${NC}"
	@echo "Ejecutando script de seeds desde apps/database/seeds..."
