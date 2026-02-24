#!/usr/bin/env bash
set -e

echo "▶️ Ejecutando pruebas de Karate con Maven..."
mvn test

echo "✅ Pruebas finalizadas."

echo "📄 Reporte HTML generado en:"
echo "target/karate-reports/karate-summary.html"