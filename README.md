# Tarea 5.2 – Despliegue, Configuración y Validación de Entornos Virtualizados (VirtualBox y VMware)

## 1. Objetivo
Desplegar, configurar y validar dos entornos de virtualización (**Oracle VM VirtualBox** y **VMware Workstation**) mediante máquinas virtuales con sistema operativo Linux, administrando recursos de hardware virtual (vCPU, memoria RAM, almacenamiento dinámico y carpetas compartidas), segmentación de red (NAT y Host-Only) y pruebas de conectividad, enrutamiento y publicación de servicios en red.

## 2. Entregables Asociados
- **Repositorio de Código y Documentación:** `Unidad_5/Tarea_5.2/`
- **Reporte Técnico (PDF):** Documentación detallada con capturas de pantalla, arquitectura de red y análisis técnico.
- **Video Demostrativo (YouTube):** 

---

## 3. Especificaciones y Arquitectura de los Entornos

| Característica | Entorno 1: Oracle VM VirtualBox | Entorno 2: VMware Workstation |
| :--- | :--- | :--- |
| **Sistema Operativo Invitado** | Ubuntu Server | Ubuntu 64-bit (`srv-infra`) |
| **Asignación de CPU / RAM** | vCPU y RAM dedicados | 2 vCPU / 8 GB RAM (8192 MB) |
| **Almacenamiento** | Disco virtual dinámico (thin provisioning) | 70 GB SCSI (aprovisionamiento dinámico) |
| **Adaptador de Red 1** | `enp0s3` – Modo **NAT** | `ens33` – Modo **NAT** (`192.168.48.151/24` y `192.168.50.10/24`) |
| **Adaptador de Red 2** | `enp0s8` – Modo **Host-Only** | `ens37` – Modo **Host-Only** |
| **Almacenamiento Compartido** | Carpeta compartida con anfitrión (`C:\Compartida_T52`) | Directorio de VM y soporte Shared Folders (`/mnt/hgfs`) |

---

## 4. Procedimiento y Pruebas Realizadas

### 4.1 Entorno 1: Oracle VM VirtualBox
1. **Verificación de interfaces y direcciones IP:**
   ```bash
   ip -br a
