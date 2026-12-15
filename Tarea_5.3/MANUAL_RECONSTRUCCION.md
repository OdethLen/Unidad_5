# Manual de Reconstrucción Paso a Paso – Tarea 5.3

Este manual describe cómo desplegar, validar, respaldar mediante *snapshot*, someter a prueba de contingencia y replicar la infraestructura de servicios integrados en `srv-infra` (Ubuntu 64-bit sobre VMware Workstation).

---

## Paso 1. Verificar Red y Recursos del Servidor (`srv-infra`)
1. Confirmar interfaces de red, direcciones IP y tabla de enrutamiento:
   ```bash
   ip -br a
   ip route