# ==========================================
# Backend Dockerfile (Multi-stage)
# ==========================================

# 1. Base stage
FROM node:20-alpine AS base
WORKDIR /app
# Instalar herramientas necesarias para compilar módulos nativos si los hay
RUN apk add --no-cache python3 make g++

# 2. Dependencies stage
FROM base AS deps
COPY package.json package-lock.json* yarn.lock* pnpm-lock.yaml* ./
RUN \
  if [ -f yarn.lock ]; then yarn --frozen-lockfile; \
  elif [ -f package-lock.json ]; then npm ci; \
  elif [ -f pnpm-lock.yaml ]; then corepack enable pnpm && pnpm i --frozen-lockfile; \
  else echo "Lockfile not found." && npm install; \
  fi

# 3. Development stage
FROM base AS dev
COPY --from=deps /app/node_modules ./node_modules
COPY . .
ENV NODE_ENV=development
EXPOSE 8000
# Comando típico para dev (nodemon, ts-node-dev, etc)
CMD ["npm", "run", "dev"]

# 4. Builder stage
FROM base AS builder
COPY --from=deps /app/node_modules ./node_modules
COPY . .
# Generar build de TypeScript u otros compilados
RUN npm run build

# 5. Production stage
FROM node:20-alpine AS production
WORKDIR /app
ENV NODE_ENV=production

# Solo copiar dependencias de producción para reducir tamaño
COPY package.json package-lock.json* yarn.lock* pnpm-lock.yaml* ./
RUN \
  if [ -f yarn.lock ]; then yarn install --production --frozen-lockfile; \
  elif [ -f package-lock.json ]; then npm ci --only=production; \
  elif [ -f pnpm-lock.yaml ]; then corepack enable pnpm && pnpm i --prod --frozen-lockfile; \
  else npm install --only=production; \
  fi

# Copiar el código compilado desde el builder
COPY --from=builder /app/dist ./dist

# Configurar usuario no root por seguridad
USER node

EXPOSE 8000
CMD ["node", "dist/index.js"]
