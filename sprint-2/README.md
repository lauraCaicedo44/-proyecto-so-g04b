# Sprint 2 — Administración de Usuarios, Seguridad, Redes y Automatización en Linux
- **Código de control Sprint 2:** `YD04-YSBM`
- **Video demostración (YouTube):** https://youtu.be/2VWZv_neE_s
**Curso:** Sistemas Operativos (750001C) — Universidad del Valle  
**Grupo:** 04B  
**Integrantes:**
- Julián Andrés Cruz García (Código: 2460376)
- Laura sofia Caicedo Ramirez (Código: 2460388)

**Código de verificación:** `YD04-YSBM`

---

## 1. Arquitectura de Máquinas Virtuales

| Máquina Virtual | Sistema Operativo | Rol | Dirección IP (Host-Only) |
| :--- | :--- | :--- | :--- |
| `g04b-consola` | AlmaLinux 9.9 | Servidor sin entorno gráfico (administración SSH y servicios) | `192.168.56.101` |
| `g04b-grafica` | Debian (GNOME) | Cliente gráfico y estación de administración remota | `192.168.56.20` |

---

## 2. Resumen de Ejecución y Evidencias

### Punto 1 — Gestión de Usuarios, Grupos y Directorio Compartido
- Creación de los usuarios `julian`, `laura` e `invitado` y del grupo `proyecto` en `g04b-consola`.
- Configuración del directorio `/srv/proyecto` con grupo propietario `proyecto` y permisos `770` (`drwxrwx---`), permitiendo lectura/escritura a los miembros del grupo y bloqueando el acceso al usuario `invitado`.
- **Evidencia:** ![Captura 01](evidencias/captura-01.png)

### Punto 2 — Privilegios `sudo`, Propiedad (`chown`) y Permisos (`chmod`)
- Asignación de privilegios administrativos mediante el grupo `wheel` para `julian` y verificación de denegación de `sudo` para `laura`.
- Ajuste de propiedad (`chown julian:proyecto`) y permisos restrictivos (`chmod 640`) sobre `/srv/proyecto/config.txt`.
- **Evidencia:** ![Captura 02](evidencias/captura-02.png)

### Punto 3 — Control de Tráfico con `firewalld`
- Activación de `firewalld` en `g04b-consola` y despliegue de un servicio HTTP temporal en el puerto `8080/tcp`.
- Comprobación desde `g04b-grafica` mediante `curl`: bloqueo inicial (`Failed to connect`) mientras el puerto estaba cerrado y respuesta exitosa (`HTTP/1.0 200 OK`) tras habilitar `8080/tcp`.
- **Evidencia:** ![Captura 03](evidencias/captura-03.png)

### Punto 4 — Automatización SSH con Llaves Ed25519 y Actualización del Sistema
- Generación del par de llaves criptográficas (`ssh-keygen -t ed25519`) en `g04b-grafica` y transferencia de la llave pública (`ssh-copy-id`) hacia `g04b-consola` para autenticación sin contraseña.
- Actualización completa de paquetes del servidor mediante `sudo dnf update -y`.
- **Evidencias:**  
  - Acceso SSH sin contraseña: ![Captura 04a](evidencias/captura-04a.png)  
  - Actualización del sistema: ![Captura 04b](evidencias/captura-04b.png)

### Punto 5 — Automatización en Entorno Gráfico (`.desktop`)
- Desarrollo del script [`scripts/organizar_archivos.sh`](scripts/organizar_archivos.sh) en `g04b-grafica` utilizando funciones, condicionales (`if`), bucles (`for`) y registro de fecha.
- Integración en el lanzador gráfico de GNOME mediante `~/.local/share/applications/organizar-archivos.desktop`.
- **Evidencia:** ![Captura 05](evidencias/captura-05.png)

### Punto 6 — Script de Consola con Validación y Códigos de Salida
- Desarrollo del script [`scripts/respaldo_proyecto.sh`](scripts/respaldo_proyecto.sh) en `g04b-consola` para empaquetar directorios en archivos `.tar.gz` con marca de tiempo.
- Validación de argumentos y manejo explícito de códigos de estado: retorno de error (`exit 1`) ante rutas inexistentes y retorno exitoso (`exit 0`) al respaldar `/srv/proyecto`.
- **Evidencia:** ![Captura 06](evidencias/captura-06.png)
