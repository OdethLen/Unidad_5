# Tarea 5.2 – Despliegue, Configuración y Validación de Entornos Virtualizados (VirtualBox y VMware)

## 1. Objetivo
Desplegar, configurar y validar dos entornos de virtualización (**Oracle VM VirtualBox** y **VMware Workstation**) mediante máquinas virtuales con sistema operativo Linux, administrando recursos de hardware virtual (vCPU, memoria RAM, almacenamiento dinámico y carpetas compartidas), segmentación de red (NAT y Host-Only) y pruebas de conectividad, enrutamiento y publicación de servicios en red.

---

## 2. Especificaciones y Arquitectura de los Entornos

| Característica | Entorno 1: Oracle VM VirtualBox | Entorno 2: VMware Workstation |
| :--- | :--- | :--- |
| **Sistema Operativo Invitado** | Ubuntu 24 | Ubuntu 24 (`srv-infra`) |
| **Asignación de CPU / RAM** | vCPU dedicados / 5293 MB RAM (`PIIX3`, `I/O APIC`) | 2 vCPU / 8 GB RAM (8192 MB) |
| **Almacenamiento** | Disco virtual dinámico (thin provisioning) | 70 GB SCSI (aprovisionamiento dinámico) |
| **Adaptador de Red 1** | `enp0s3` – Modo **NAT** | `ens33` – Modo **NAT** (`192.168.48.151/24` y `192.168.50.10/24`) |
| **Adaptador de Red 2** | `enp0s8` – Modo **Host-Only** | `ens37` – Modo **Host-Only** |
| **Almacenamiento Compartido** | Carpeta compartida con anfitrión (`C:\Compartida_T52`) | Directorio de VM y soporte Shared Folders (`/mnt/hgfs`) |

---

## 3. Procedimiento y Pruebas Realizadas

### 3.1 Entorno 1: Oracle VM VirtualBox
1. **Verificación de interfaces y direcciones IP:**
   ```bash
   ip -br a

# Tarea 5.3 – Proyecto Integrador de Virtualización de Servicios y Migración de Infraestructura

## 1. Descripción del Proyecto
Proyecto integrador de virtualización en **VMware Workstation** sobre el host `srv-infra` (`Ubuntu 64-bit`), integrando en una topología cliente/servidor los cinco servicios esenciales configurados: **DNS**, **DHCP**, **Web HTTPS**, **Base de Datos** y **Almacenamiento**. Incluye gestión de *snapshots* para restauración controlada ante fallos de configuración y automatización/replicación de la infraestructura.

## 2. Entregables
- **Memoria técnica en PDF:** Inventario de servicios, arquitectura de red virtualizada, bitácora de contingencia/restauración y conclusiones de desempeño.
- **Repositorio público en GitHub:** `Unidad_5/Tarea_5.3/` con documentación, manual de reconstrucción y scripts de despliegue/verificación.
- **Video demostrativo en YouTube:** Recorrido de la infraestructura, paso de tráfico entre servicios y restauración de *snapshot* en caliente con cámara web en la esquina inferior derecha.

---

## 3. Inventario de Servicios (`srv-infra`)

| Servicio | Unidad / Componente | Estado | Detalles Observados |
| :--- | :--- | :--- | :--- |
| **DNS** | `named.service` (BIND) | Activo (`running`) | Resolución de nombres del dominio `redcorp.local` (`srv-infra.redcorp.local`, `www.redcorp.local`). |
| **DHCP** | `isc-dhcp-server.service` | Activo (`running`) | Servidor IPv4 para asignación dinámica de red. |
| **Web HTTPS** | `apache2.service` | Activo (`running`) | Escuchando en `*:80` y `*:443` con VirtualHost `www.redcorp.local` (`/etc/apache2/sites-enabled/redcorp.local.conf`). |
| **Base de Datos** | `mariadb.service` | Activo (`running`) | MariaDB `10.11.14`. |
| **Almacenamiento** | `/dev/sda2` (`ext4`), `/dev/sr0`, `vsftpd.service` | Activo / Montado | Volumen principal de 69 GB (18 % de uso), medio óptico en `/media/odeth/CDROM` y servicio FTP `vsftpd`. |

---

## 4. Estructura de la Carpeta `Tarea_5.3`

```text
Tarea_5.3/
├── README.md
├── MANUAL_RECONSTRUCCION.md
├── scripts/
│   ├── deploy_infra.sh
│   └── restore_check.sh
└── evidencias/
