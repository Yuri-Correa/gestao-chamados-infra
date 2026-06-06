# Gestão de Chamados — Infraestrutura

Repositório de **orquestração** (Docker Compose, scripts de ambiente e documentação transversal).

| Repositório | Responsabilidade |
|-------------|------------------|
| [gestao-chamados-api](https://github.com/Yuri-Correa/gestao-chamados-api) | API .NET 8, domínio, testes |
| [gestao-chamados-web](https://github.com/Yuri-Correa/gestao-chamados-web) | SPA React (Vite) |
| **gestao-chamados-infra** (este) | Docker Compose, docs, scripts |
| [gestao-chamados](https://github.com/Yuri-Correa/gestao-chamados) | Monorepo legado (histórico) |

## Pré-requisito — layout de pastas

Clone os três repositórios **no mesmo diretório pai**:

```
Projects/
├── gestao-chamados-api/
├── gestao-chamados-web/
└── gestao-chamados-infra/   ← você está aqui
```

## Subir stack completa

```powershell
cd gestao-chamados-infra
docker compose up --build -d
```

- **App:** http://127.0.0.1:8080/
- **API:** http://127.0.0.1:5000/swagger
- **Login demo:** `admin.completo@demo.local` / `Demo@123`

## Desenvolvimento local (sem rebuild de imagens)

```powershell
.\scripts\start-local.ps1          # Postgres + API
.\scripts\start-local.ps1 -DockerAll   # stack Docker completa
```

No frontend, em `../gestao-chamados-web`: `npm install && npm run dev`

Documentação completa do produto: monorepo legado ou `docs/` neste repositório.
