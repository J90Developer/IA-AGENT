param(
    [int]$Port = 8000,
    [switch]$SkipBuild
)

$ErrorActionPreference = "Stop"

Write-Host "=== AureliaBank AI (C++17 + Python + HTML5) ===" -ForegroundColor Cyan

if (-not $SkipBuild) {
    Write-Host "[1/3] Compilando motor cuantitativo C++17 (financial_engine.dll)..." -ForegroundColor Yellow
    g++ -O3 -std=c++17 -shared -static cpp_engine/financial_engine.cpp -o cpp_engine/financial_engine.dll
    g++ -O2 -std=c++17 -static cpp_engine/test_engine.cpp cpp_engine/financial_engine.cpp -o cpp_engine/test_engine.exe

    Write-Host "[2/3] Ejecutando pruebas unitarias C++..." -ForegroundColor Yellow
    .\cpp_engine\test_engine.exe
}

Write-Host "[3/3] Iniciando servidor FastAPI + HTML5 en http://127.0.0.1:$Port ..." -ForegroundColor Green
python -m uvicorn backend.main:app --host 127.0.0.1 --port $Port
