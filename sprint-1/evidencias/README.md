# Sprint 1: Aprovisionamiento de Infraestructura y Red — Grupo g04b

* **Integrantes:** Julian Andrés Cruz Garcia y Laura Caicedo
* **Código de verificación Sprint 1:** `YD04-N3XL` (`~/codigo_sprint1.txt` en ambas VMs)
* **Video de sustentación (3 minutos):** [Ver video del Sprint 1](https://www.youtube.com/watch?v=tl9oUJqlMDw)

[![Sistemas Operativos - Sprint 1 | Grupo g04b](https://img.youtube.com/vi/tl9oUJqlMDw/0.jpg)](https://www.youtube.com/watch?v=tl9oUJqlMDw)

---

## Resumen de Infraestructura

| VM | Sistema Operativo | Gestor / FS | Usuario | Interfaz NAT (`enp0s3`) | Interfaz Solo-Anfitrión (`enp0s8`) | Disco |
|---|---|---|---|---|---|---|
| `g04b-consola` | AlmaLinux 9.9 (Chartreuse Bobcat) Minimal | `dnf` / XFS | `julian` | `10.0.2.15/24` (DHCP) | `192.168.56.101/24` | 25 GB |
| `g04b-grafica` | Debian GNU/Linux 13 (Trixie) + GNOME | `apt` / EXT4 | `juliancruz` | `10.0.2.15/24` (DHCP) | `192.168.56.20/24` | 30 GB |

---

## Punto 1: `g04b-consola` (AlmaLinux 9.9) — Particionamiento, Montaje y Justificación Técnica

Configuración de almacenamiento en disco de 25 GB (`/dev/sda`) con sistema de archivos XFS y montaje persistente por UUID en `/etc/fstab`:

| Dispositivo | Punto de montaje | Sistema de archivos | Tamaño | Justificación técnica |
|---|---|---|---|---|
| `/dev/sda1` | `/` | `xfs` | 11 GB | Aloja el sistema operativo base AlmaLinux 9.9 Minimal, utilidades del sistema, binarios y futuros paquetes de servidor con holgura para actualizaciones de seguridad. |
| `/dev/sda2` | `/var` | `xfs` | 10 GB | Espacio dedicado para logs, cachés de `dnf` y, especialmente, el almacenamiento de imágenes, capas y volúmenes de contenedores (Docker Engine / Minikube) requeridos en los Sprints 2 y 3, evitando saturar la raíz `/`. |
| `/dev/sda5` | `/home` | `xfs` | 3 GB | Aísla los archivos personales, scripts Bash, repositorios y archivos de trabajo del usuario `julian` frente al sistema operativo. |
| `/dev/sda3` | `swap` | `swap` | 1 GB | Área de intercambio que proporciona respaldo de memoria virtual ante picos de consumo en la VM de consola sin entorno gráfico. |

Comandos de verificación ejecutados en `g04b-consola`:

```bash
echo "YD04-N3XL" > ~/codigo_sprint1.txt
date && cat ~/codigo_sprint1.txt && lsblk && df -h && cat /etc/fstab
```

![Particiones g04b-consola](./captura-01-consola-particiones.png)

---

## Punto 2: `g04b-consola` (AlmaLinux 9.9) — Herramientas Base con `dnf`

Instalación y verificación de versiones de las utilidades base mediante el gestor de paquetes `dnf` de AlmaLinux 9.9 (además del servicio `openssh-server` habilitado):

```bash
sudo dnf install -y make rsync curl git wget
date && make --version | head -n 1 && rsync --version | head -n 1 && curl --version | head -n 1 && git --version && wget --version | head -n 1
date && ip a
```

Versiones verificadas en `g04b-consola`:
* `GNU Make 4.3`
* `rsync  version 3.2.7  protocol version 31`
* `curl 7.76.1 (x86_64-redhat-linux-gnu)`
* `git version 2.52.1`
* `GNU Wget 1.21.1`

![Herramientas g04b-consola](./captura-02-consola-herramientas.png)

---

## Punto 3: `g04b-grafica` (Debian 13) — Particionamiento, `/etc/fstab`, Red y Herramientas

En la máquina virtual gráfica `g04b-grafica` (Debian 13 "Trixie" con GNOME, usuario `juliancruz`) se configuró un disco de 30 GB (`/dev/sda`) con sistema de archivos `ext4`:

| Dispositivo | Punto de montaje | Sistema de archivos | Tamaño | Justificación técnica |
|---|---|---|---|---|
| `/dev/sda1` | `/` | `ext4` | 11,2 GB | Contiene el sistema base Debian 13 y el entorno de escritorio GNOME junto con las herramientas de administración. |
| `/dev/sda4` | `/var` | `ext4` | 9,5 GB | Separa registros del sistema (`systemd-journald`), cachés de `apt` y datos variables de servicios para proteger `/` de llenado accidental. |
| `/dev/sda3` | `/home` | `ext4` | 7,5 GB | Brinda espacio suficiente para el perfil gráfico, navegador, capturas y archivos de trabajo del usuario `juliancruz`. |
| `/dev/sda2` | `swap` | `swap` | 1,9 GB | Memoria de intercambio dimensionada para soportar el entorno gráfico GNOME y sesiones de trabajo simultáneas. |

Configuración de hostname, archivo de verificación, herramientas base (`apt`: `make 4.4.1`, `rsync 3.5.0`, `curl 8.14.1`, `git 2.47.3`, `wget 1.25.0`, `openssh-server`) y validación de `/etc/fstab` y red (`enp0s8` con IP `192.168.56.20/24`):

```bash
sudo hostnamectl set-hostname g04b-grafica
echo "YD04-N3XL" > ~/codigo_sprint1.txt
date && hostname && cat ~/codigo_sprint1.txt && cat /etc/fstab && ip a
```

![fstab y red g04b-grafica](./captura-03-grafica-fstab-red.png)

---

## Punto 4: Red Solo-Anfitrión (`192.168.56.0/24`) — Ping Cruzado y SSH

Validación de comunicación bidireccional por la red Solo-Anfitrión de VirtualBox (`192.168.56.0/24`) y acceso remoto por SSH entre ambas máquinas virtuales:

* **Desde `g04b-grafica` (`192.168.56.20`) hacia `g04b-consola` (`192.168.56.101`):**

```bash
date && ping -c 4 192.168.56.101
ssh julian@192.168.56.101
```

* **Desde `g04b-consola` (`192.168.56.101`) hacia `g04b-grafica` (`192.168.56.20`):**

```bash
date && ping -c 4 192.168.56.20
ssh juliancruz@192.168.56.20
```

Ambas pruebas completaron con `4 packets transmitted, 4 received, 0% packet loss`.

![Ping cruzado y SSH](./captura-04-ping-cruzado-ssh.png)

---

## Punto 5: Instantáneas `instalacion-limpia` en VirtualBox

Registro de las instantáneas base (`instalacion-limpia`) tomadas en VirtualBox para `g04b-consola` y `g04b-grafica` tras validar red, almacenamiento, SSH y herramientas base:

![Instantáneas instalacion-limpia](./captura-05-instantaneas-instalacion-limpia.png)

---

## Punto 6: `g04b-consola` — Código de Verificación (`YD04-N3XL`) y Red (`ip a`)

Evidencia adicional en `g04b-consola` (AlmaLinux 9.9) mostrando el contenido de `~/codigo_sprint1.txt` (`YD04-N3XL`) junto con la salida de `date && ip a` (`enp0s3` en `10.0.2.15/24` y `enp0s8` en `192.168.56.101/24`):

```bash
date && cat ~/codigo_sprint1.txt && ip a
```

![Código YD04-N3XL y red g04b-consola](./captura-06-consola-codigo-red.png)

---

## Punto 7: `g04b-grafica` — Código de Verificación (`YD04-N3XL`)

Evidencia adicional en `g04b-grafica` (Debian 13) confirmando el hostname `g04b-grafica` y el archivo `~/codigo_sprint1.txt` con el código `YD04-N3XL`:

```bash
date && hostname && cat ~/codigo_sprint1.txt
```

![Código YD04-N3XL g04b-grafica](./captura-07-grafica-codigo.png)

---

## Ficha de Entrega y Verificación de Evidencias

| Punto | Archivo de evidencia | VM / Alcance | Estado |
|---|---|---|---|
| 1 | `captura-01-consola-particiones.png` | `g04b-consola` (`lsblk`, `df -h`, `/etc/fstab`, `codigo_sprint1.txt`) | Verificado |
| 2 | `captura-02-consola-herramientas.png` | `g04b-consola` (`dnf`: `make`, `rsync`, `curl`, `git`, `wget` e `ip a`) | Verificado |
| 3 | `captura-03-grafica-fstab-red.png` | `g04b-grafica` (`hostname`, `/etc/fstab`, `ip a` y `codigo_sprint1.txt`) | Verificado |
| 4 | `captura-04-ping-cruzado-ssh.png` | Conectividad cruzada `ping -c 4` y SSH (`192.168.56.101` <-> `192.168.56.20`) | Verificado |
| 5 | `captura-05-instantaneas-instalacion-limpia.png` | Instantáneas `instalacion-limpia` en VirtualBox (`g04b-consola` y `g04b-grafica`) | Verificado |
| 6 | `captura-06-consola-codigo-red.png` | `g04b-consola` (código `YD04-N3XL` e `ip a`) | Verificado |
| 7 | `captura-07-grafica-codigo.png` | `g04b-grafica` (hostname y código `YD04-N3XL`) | Verificado |
