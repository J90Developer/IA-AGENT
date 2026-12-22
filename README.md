# AureliaBank AI — Agentes Virtuales para Banca y Gestiones Económicas

Plataforma multi-agente de banca personal y análisis cuantitativo construida combinando **C++17**, **Python (FastAPI + SQLite)** y **HTML5 (CSS3 + Canvas + JavaScript)**.

## Arquitectura

1. **Motor Cuantitativo Nativo en C++17 (`cpp_engine/`)**
   - `financial_engine.hpp` / `financial_engine.cpp` compilado a biblioteca compartida (`financial_engine.dll`) y enlazado desde Python mediante `ctypes`.
   - Cálculos implementados en C++ nativo:
     - **Hipotecas y préstamos (Sistema Francés)**: cuota, TAE, ratio de esfuerzo DTI y tabla de amortización mes a mes.
     - **Simulador Monte Carlo estocástico**: hasta 20.000 trayectorias (Movimiento Browniano Geométrico) con percentiles P10/P50/P90, VaR 95% y poder adquisitivo real ajustado por inflación.
     - **Scoring crediticio (300–850)**: probabilidad de impago (PD), rating AAA–C y préstamo máximo recomendado.
     - **Detección antifraude en tiempo real**: Z-score estadístico por importe, velocidad de operaciones en 24h, horario inusual, origen internacional y comercio de riesgo.
     - **Estimación fiscal (IRPF progresivo) y regla 50/30/20**.

2. **Backend y Orquestador Multi-Agente en Python (`backend/`)**
   - `cpp_bridge.py`: interfaz `ctypes` con medición de latencia en microsegundos (`µs`).
   - `database.py`: persistencia SQLite (`data/aureliabank.db`) con cuentas, movimientos, metas de ahorro, alertas antifraude e historial de chat.
   - `agents.py`: orquestador automático + **4 agentes virtuales especializados**:
     - **Clara**: Banca personal, saldos, análisis de gastos y transferencias reales entre cuentas.
     - **Mateo**: Riesgo, hipotecas/préstamos, scoring crediticio y auditoría/bloqueo antifraude.
     - **Sofía**: Inversiones, carteras y simulaciones Monte Carlo en C++.
     - **Lucas**: Impuestos (IRPF), presupuesto 50/30/20 y metas de ahorro.
   - `main.py`: servidor REST en FastAPI + servicio de archivos estáticos HTML5.

3. **Interfaz Web HTML5 (`frontend/`)**
   - Dashboard patrimonial con gráfico Donut en HTML5 `<canvas>`.
   - Centro de chat multi-agente con tarjetas KPI y trazas de ejecución del motor C++.
   - 4 simuladores interactivos en vivo (incluyendo gráfica de abanico Monte Carlo P10/P50/P90 en `<canvas>`).
   - Panel de operaciones (transferencias, registro de gastos con escaneo antifraude C++ y aprobación/bloqueo de alertas).

## Cómo compilar y ejecutar en Windows (PowerShell)

```powershell
.\build_and_run.ps1
```

Después abre tu navegador en: **http://127.0.0.1:8000**

## Pruebas automatizadas

```powershell
# Pruebas unitarias C++
.\cpp_engine\test_engine.exe

# Pruebas de integración Python + C++ + API + Multi-Agentes
python tests/test_api.py
```
