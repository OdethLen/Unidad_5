#!/usr/bin/env bash
# Verificación post-restauración de snapshot - Tarea 5.3

echo "=== ESTADO DE SERVICIOS ESENCIALES ==="
for svc in named isc-dhcp-server apache2 mariadb vsftpd; do
  printf "%-20s %s\n" "$svc" "$(systemctl is-active "$svc" 2>/dev/null || echo 'inactivo')"
done

echo -e "\n=== PUERTOS WEB (80 / 443) Y BD ==="
ss -tlpn | grep -E ':80|:443|:3306|:53' || true

echo -e "\n=== PRUEBA HTTPS LOCAL ==="
curl -kIs https://localhost | head -n 5 || true

echo -e "\n=== ALMACENAMIENTO Y RED ==="
df -hT
ip -br a