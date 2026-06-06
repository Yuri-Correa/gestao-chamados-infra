# Sobe ambiente local para teste manual (multi-repo)
param(
    [switch]$DockerAll
)

$ErrorActionPreference = "Stop"
$infraRoot = Split-Path -Parent $PSScriptRoot
$apiRoot = Join-Path (Split-Path -Parent $infraRoot) "gestao-chamados-api"
$webRoot = Join-Path (Split-Path -Parent $infraRoot) "gestao-chamados-web"

Set-Location $infraRoot

Write-Host "== Gestao de Chamados — start local (multi-repo) ==" -ForegroundColor Cyan
Write-Host "API:  $apiRoot"
Write-Host "Web:  $webRoot"

if ($DockerAll) {
    Write-Host "Stack completa: docker compose up --build" -ForegroundColor Yellow
    Write-Host "  Frontend: http://localhost:8080" -ForegroundColor Green
    Write-Host "  API:      http://localhost:5000/swagger" -ForegroundColor Green
    docker compose up --build
    exit $LASTEXITCODE
}

Write-Host "Postgres (docker)..." -ForegroundColor Yellow
docker compose up postgres -d
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host ""
Write-Host "Em outro terminal:" -ForegroundColor Yellow
Write-Host "  cd `"$webRoot`" && npm install && npm run dev"
Write-Host ""
Write-Host "URLs apos subir API e frontend:" -ForegroundColor Green
Write-Host "  API/Swagger: http://localhost:5000/swagger"
Write-Host "  Frontend:    http://localhost:5173"
Write-Host "  Login:       admin.completo@demo.local / Demo@123"
Write-Host ""
Write-Host "Subindo API (Ctrl+C para parar)..." -ForegroundColor Yellow

$env:ConnectionStrings__Default = "Host=localhost;Port=5432;Database=gestao_chamados;Username=postgres;Password=postgres"
$env:ASPNETCORE_URLS = "http://localhost:5000"
dotnet run --project (Join-Path $apiRoot "src/GestaoChamados.Api/GestaoChamados.Api.csproj")
