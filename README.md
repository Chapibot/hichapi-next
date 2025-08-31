# HiChapi Next (API)

API Node/TypeScript + Express para HiChapi.

## Tecnologías
- Node.js + TypeScript
- Express.js
- PostgreSQL
- Railway (deploy)

## Desarrollo

```bash
cd apps/api
npm install
npm run dev
```

## Endpoints

### Health Check
```
GET /health
```

## Scripts Disponibles

- `npm run dev` - Desarrollo con hot reload
- `npm run build` - Compilar TypeScript
- `npm run start` - Ejecutar en producción

## Estructura del Proyecto

```
hichapi-next/
├── apps/api/          # API principal
│   ├── src/          # Código fuente
│   ├── package.json  # Dependencias
│   └── tsconfig.json # Configuración TS
├── infra/            # Infraestructura
│   └── schema.sql    # Esquema de BD
└── README.md         # Este archivo
```
