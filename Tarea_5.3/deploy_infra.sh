---

### 3. `scripts/deploy_infra.sh`

```bash
#!/usr/bin/env bash
set -euo pipefail

# Script de despliegue y verificación de servicios esenciales - Tarea 5.3
# Servicios objetivo: DNS (named), DHCP (isc-dhcp-server), Web HTTPS (apache2),
# Base de Datos (mariadb) y Almacenamiento (montajes + vsftpd).

echo "[1/4] Actualizando índices de paquetes..."
sudo apt-get update -y

echo "[2/4] Instalando paquetes base si no están presentes..."
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y \
  bind9 \
  isc-dhcp-server \
  apache2 \
  mariadb-server \
  vsftpd \
  curl \
  dnsutils

echo "[3/4] Habilitando y asegurando ejecución de servicios..."
for svc in named isc-dhcp-server apache2 mariadb vsftpd; do
  if systemctl list-unit-files | grep -q "^${svc}\.service"; then
    sudo systemctl enable --now "$svc" || true
  fi
done

if command -v a2enmod >/dev/null 2>&1; then
  sudo a2enmod ssl headers >/dev/null 2>&1 || true
fi

echo "[4/4] Verificación rápida de estado y puertos..."
for svc in named isc-dhcp-server apache2 mariadb vsftpd; do
  printf "%-20s %s\n" "$svc" "$(systemctl is-active "$svc" 2>/dev/null || echo 'no-encontrado')"
done

echo "--- Puertos 80 / 443 ---"
ss -tlpn | grep -E ':80|:443' || true

echo "--- Almacenamiento ---"
df -hT / /media/odeth/CDROM 2>/dev/null || df -hT

echo "Listo. Revisa configuraciones específicas de zona DNS, rango DHCP, VirtualHost SSL y BD."