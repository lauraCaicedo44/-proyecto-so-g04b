# Proyecto Final — Sistemas Operativos (Grupo 04B)

**Universidad del Valle — Sede Yumbo | Semestre 2 – 2026**  
**Repositorio oficial:** <https://github.com/lauraCaicedo44/-proyecto-so-g04b>

---

## 1. Objetivo del Proyecto

Montar y administrar dos máquinas virtuales Linux en VirtualBox (una con entorno gráfico y otra de consola), configurar sus servicios de red, usuarios, seguridad y automatización, construir y publicar una imagen propia en Docker Hub, desplegarla en un clúster de Kubernetes (Minikube) y documentar todo el proceso en un sitio web publicado con GitHub Pages.

---

## 2. Integrantes y Responsabilidades

| Integrante | Rol | Parte realizada |
| :--- | :--- | :--- |
| **Laura Caicedo** | Coordinación, repositorio, seguridad y sitio web | Administración del repositorio, configuración de GitHub Pages (`_config.yml`, portada, cuadro comparativo), gestión de usuarios/permisos, firewall, llaves SSH y edición/publicación de videos |
| **Julián Andrés Cruz García** | Máquinas virtuales, red, scripts, procesos, Docker y Kubernetes | Instalación y configuración de `g04b-grafica` (Debian 13) y `g04b-consola` (AlmaLinux 9.9), red NAT + solo-anfitrión, instantáneas, scripts Bash, procesos, Docker Engine, `Dockerfile` (Rocky Linux 9), Docker Hub y despliegue en Minikube |

---

## 3. Distribuciones Asignadas

| Entorno | Distribución asignada | Versión utilizada | Ficha de verificación |
| :--- | :--- | :--- | :--- |
| **VM Gráfica (`g04b-grafica`)** | Debian | Debian 13 "Trixie" | [Ver ficha de versión](plan/ficha-version.md) |
| **VM Consola (`g04b-consola`)** | AlmaLinux | AlmaLinux 9.9 "Chartreuse Bobcat" | [Ver ficha de versión](plan/ficha-version.md) |
| **Imagen base del `Dockerfile`** | Rocky Linux | `rockylinux:9` | [Ver ficha de versión](plan/ficha-version.md) |

---

## 4. Navegación por Sprints y Documentos

- [Plan de trabajo (`plan/plan-de-trabajo.md`)](plan/plan-de-trabajo.md)
- [Ficha de verificación de versión (`plan/ficha-version.md`)](plan/ficha-version.md)
- [Sprint 1 — Montaje, particionamiento, red y SSH](sprint-1/evidencias/README.md)
- [Sprint 2 — Usuarios, permisos, firewall, scripts, procesos y Docker](sprint-2/README.md)
- [Sprint 3 — Dockerfile, contenedores, Docker Hub y Kubernetes](sprint-3/README.md)

---

## 5. Cuadro Comparativo de las Distribuciones

| Aspecto | Debian 13 (`g04b-grafica`) | AlmaLinux 9.9 (`g04b-consola`) | Rocky Linux 9 (`Dockerfile`) |
| :--- | :--- | :--- | :--- |
| **Instalador** | Debian Installer (gráfico / texto) | Anaconda (modo texto / gráfico) | N/A (imagen oficial de contenedor) |
| **Herramienta de particionado** | Particionado integrado de Debian Installer (`partman` / manual) | Blivet / almacenamiento personalizado de Anaconda (`Custom`) | N/A (usa capas del sistema de archivos del contenedor) |
| **Instalar y actualizar paquetes** | `sudo apt update && sudo apt upgrade` / `sudo apt install <pkg>` | `sudo dnf update -y` / `sudo dnf install -y <pkg>` | `dnf install -y <pkg>` y `dnf clean all` |
| **Firewall** | `ufw` (`iptables`/`nftables`) | `firewalld` (`firewall-cmd`) | N/A (gestionado por red de Docker / anfitrión) |
| **Grupo de administradores** | `sudo` | `wheel` | `wheel` (usuario sin privilegios `devg04b` en la imagen) |
| **Iniciar y detener servicios** | `sudo systemctl start/stop/enable <servicio>` | `sudo systemctl start/stop/enable <servicio>` | N/A (proceso principal del contenedor o `command` en YAML) |

---

## 6. Conclusiones Individuales

- **Julián Andrés Cruz García:**  
  En este proyecto aprendí a montar y conectar dos máquinas virtuales con distribuciones distintas (Debian y AlmaLinux), a crear mi propia imagen de contenedor en Rocky Linux mediante un `Dockerfile` con usuario sin privilegios, publicarla en Docker Hub y desplegarla con réplicas en Kubernetes usando Minikube. Una dificultad importante que tuve fue en el Sprint 3 al trabajar en la consola de VirtualBox: el archivo `deployment.yaml` falló por un carácter `Tab` en la indentación y además venció el token temporal de `docker login` al intentar hacer `docker pull`; lo solucioné corrigiendo los espacios en `nano` y ejecutando `docker logout` para descargar la imagen de forma pública. Si volviera a empezar el proyecto, tomaría una instantánea al finalizar cada sprint para no perder configuraciones previas y usaría conexión SSH desde el principio para editar los archivos con mayor comodidad y menos errores de digitación.

- **Laura Caicedo:**  
  En este proyecto aprendí a administrar un repositorio colaborativo en GitHub, publicar documentación técnica con GitHub Pages y aplicar configuraciones clave de seguridad en Linux, como la gestión de usuarios, permisos, reglas de firewall (ufw y firewalld) y autenticación por llaves SSH. Una dificultad que encontré fue adaptar correctamente el archivo _config.yml y los enlaces de navegación para que la portada y los sprints se visualizaran bien en el sitio web, además de diferenciar la sintaxis entre Debian y AlmaLinux al documentar los comandos de seguridad; lo solucioné revisando la estructura de rutas en el repositorio y validando cada comando directamente en la terminal antes de subirlo. Si volviera a empezar el proyecto, definiría desde el Sprint 1 una plantilla fija para los documentos y capturas, y organizaría las evidencias de video en paralelo a cada avance para agilizar la entrega final.

---

## 7. Declaración de Uso de Inteligencia Artificial

Durante el desarrollo del proyecto se utilizó asistencia de inteligencia artificial únicamente como herramienta de apoyo para:
- Consultar comandos equivalentes entre distribuciones (Debian, AlmaLinux 9.9 y Rocky Linux 9) y revisar errores puntuales de ejecución (como el conflicto `curl` / `curl-minimal` en `dnf`, tabulaciones en archivos YAML y renovación de sesión en `docker login`).

Todas las máquinas virtuales, configuraciones, scripts, imágenes, despliegues en Kubernetes, capturas de terminal con `date` y videos de sustentación fueron ejecutados y verificados directamente por los integrantes del Grupo 04B.

---

**Enlace al repositorio:** <https://github.com/lauraCaicedo44/-proyecto-so-g04b>
