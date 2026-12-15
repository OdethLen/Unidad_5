#!/usr/bin/env bash
# Script de diagnóstico rápido de red - Tarea 5.2

echo "=== 1. INTERFACES Y DIRECCIONES IP ==="
ip -br a

echo -e "\n=== 2. TABLA DE ENRUTAMIENTO ==="
ip route

echo -e "\n=== 3. PRUEBA DE CONECTIVIDAD (PING) ==="
ping -c 4 8.8.8.8

echo -e "\n=== 4. TRAZA DE RUTA (TRACEPATH) ==="
tracepath 8.8.8.8