# Sprint 3 — Dockerfile, Contenedores, Docker Hub y Kubernetes (Minikube)

**Curso:** Sistemas Operativos — Universidad del Valle  
**Grupo:** 04B  
**Integrantes:** Julián Andrés Cruz García y Laura Caicedo  
**Código de verificación:** `YD04-2UHT` (`~/codigo_sprint3.txt` en `g04b-consola` y `g04b-grafica`)  
**Entorno principal:** `g04b-consola` (AlmaLinux 9.9, 3 GB RAM, 2 CPU)  
**Imagen publicada en Docker Hub:** [`juliancruz7/g04b-rocky:1.0`](https://hub.docker.com/r/juliancruz7/g04b-rocky)  
**Video de sustentación (máx. 5 min):** [COMPLETAR: pegar enlace de YouTube público o no listado]

---

## 1. Dockerfile (Imagen base: Rocky Linux 9)

Se creó el archivo [`Dockerfile`](Dockerfile) partiendo de la imagen oficial `rockylinux:9`. Mediante `dnf install -y --allowerasing` se instalaron `git`, `curl`, `nano` (editor) y `gcc` (compilador), limpiando la caché con `dnf clean all`. Posteriormente se creó el usuario `devg04b` sin permisos de administrador (`useradd -m -s /bin/bash devg04b`) y se configuró como usuario activo por defecto (`USER devg04b`) junto con su directorio de trabajo (`WORKDIR /home/devg04b`). Cada instrucción incluye su comentario explicativo.

**Comandos ejecutados en `g04b-consola`:**
```bash
mkdir -p ~/sprint3-docker && cd ~/sprint3-docker
nano Dockerfile
docker build -t g04b-rocky:1.0 .
docker images
cat Dockerfile
date
```

**Evidencias:**
- Construcción de la imagen (`docker build`) y verificación en listado local (`docker images`):  
  ![Construcción de imagen y listado](evidencias/captura-01-docker-build-images.png)
- Contenido del `Dockerfile` comentado:  
  ![Contenido de Dockerfile](evidencias/captura-02-dockerfile.png)

---

## 2. Manejo de Contenedor Interactivo

A partir de la imagen `g04b-rocky:1.0` se ejecutó un contenedor interactivo llamado `c1` para validar su ejecución, entrada con shell interactivo, consulta de registros, inspección de metadatos, detención y eliminación:

**Comandos ejecutados:**
```bash
docker run -dit --name c1 g04b-rocky:1.0 bash -c "echo G04B listo; sleep 600"
docker ps
docker exec -it c1 bash
# Dentro del contenedor: whoami (devg04b), git --version (git version 2.52.1), exit
docker logs c1
docker inspect c1 | head -n 20
docker stop c1
docker rm c1
docker ps -a
date
```

**Explicación breve de cada comando:**
- `docker run`: crea e inicia un nuevo contenedor a partir de la imagen (`-d` en segundo plano, `-it` con terminal interactiva y entrada estándar abierta, `--name c1` asignando nombre).
- `docker ps`: lista los contenedores activos en ejecución (con `ps -a` muestra también los detenidos).
- `docker exec`: ejecuta un comando o abre una sesión (`bash`) dentro de un contenedor que ya está corriendo; permitió comprobar `whoami` (`devg04b`) y `git --version` (`2.52.1`).
- `docker logs`: muestra la salida estándar (`stdout`/`stderr`) generada por el proceso principal del contenedor (`G04B listo`).
- `docker inspect`: devuelve en formato JSON la configuración detallada, red, estado y metadatos del contenedor.
- `docker stop`: detiene de forma controlada la ejecución del contenedor enviando la señal correspondiente.
- `docker rm`: elimina el contenedor detenido del anfitrión.

**Evidencias:**
- Ejecución con `docker run`, `ps`, `exec` (`whoami`, `git --version`) y `logs`:  
  ![Contenedor run, ps, exec y logs](evidencias/captura-03-contenedor-run-exec-logs.png)
- Inspección (`inspect`), detención (`stop`) y eliminación (`rm`):  
  ![Contenedor inspect, stop y rm](evidencias/captura-04-contenedor-inspect-stop-rm.png)

---

## 3. Publicación en Docker Hub

Se autenticó la sesión con `docker login`, se etiquetó la imagen local como `juliancruz7/g04b-rocky:1.0` y se publicó en Docker Hub con `docker push`. Luego se eliminó la imagen local (`docker rmi`) y se descargó nuevamente desde el registro público con `docker pull` (tras cerrar la sesión temporal con `docker logout` para validar descarga pública anónima). Finalmente, se completó el README del repositorio en Docker Hub con el nombre del grupo, distribución base, herramientas instaladas y comando `docker run`.

- **URL pública en Docker Hub:** <https://hub.docker.com/r/juliancruz7/g04b-rocky>

**Comandos ejecutados:**
```bash
docker login
docker tag g04b-rocky:1.0 juliancruz7/g04b-rocky:1.0
docker push juliancruz7/g04b-rocky:1.0
docker rmi juliancruz7/g04b-rocky:1.0
docker images
docker pull juliancruz7/g04b-rocky:1.0
docker images
date
```

**Evidencias:**
- Inicio de sesión, etiquetado y subida (`docker push`):  
  ![Docker Hub push](evidencias/captura-05-dockerhub-push.png)
- Borrado de la imagen local (`docker rmi`), verificación vacía en `docker images` y nueva descarga (`docker pull`):  
  ![Docker Hub rmi y pull](evidencias/captura-06-dockerhub-rmi-pull.png)
- Página pública del repositorio en Docker Hub mostrando la URL y el README publicado:  
  ![Docker Hub URL pública y README](evidencias/captura-07-dockerhub-readme-url.png)

---

## 4. Despliegue en Kubernetes con Minikube

En `g04b-consola` (con 3 GB de RAM y 2 CPU asignados en VirtualBox) se instaló Minikube y se inició el clúster con `minikube start --driver=docker` usando el usuario normal `julian` (sin `sudo` ni `root`). Se definió [`deployment.yaml`](deployment.yaml) con 2 réplicas de la imagen `juliancruz7/g04b-rocky:1.0` y `command: ["sleep", "infinity"]` para mantener activos los contenedores.

**Comandos ejecutados:**
```bash
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
rm minikube-linux-amd64
alias kubectl="minikube kubectl --"
minikube start --driver=docker
kubectl get nodes
kubectl apply -f deployment.yaml
kubectl get pods -o wide
kubectl exec -it g04b-app-7dd7d48c67-7np7h -- bash
# Dentro del pod: git --version (git version 2.52.1), whoami (devg04b), exit
kubectl scale deployment/g04b-app --replicas=4
kubectl get pods -o wide
kubectl delete pod g04b-app-7dd7d48c67-fqzqm
kubectl get pods -o wide
date
```

**¿Quién recrea el pod al borrarlo?**  
El pod eliminado (`g04b-app-7dd7d48c67-fqzqm`) es recreado automáticamente por el **ReplicaSet** gestionado por el controlador de **Deployment** dentro del `kube-controller-manager` de Kubernetes. Como la especificación del Deployment establece un estado deseado de `replicas: 4`, al detectar que solo quedan 3 pods activos ordena crear un nuevo pod (`g04b-app-7dd7d48c67-vnczl`) para restablecer las 4 réplicas.

**Evidencias:**
- Arranque de Minikube y verificación del nodo (`kubectl get nodes`):  
  ![Minikube get nodes](evidencias/captura-08-minikube-get-nodes.png)
- Despliegue del Deployment con 2 réplicas en estado `Running` (`kubectl get pods -o wide`):  
  ![Deployment con 2 pods](evidencias/captura-09-k8s-deployment-2pods.png)
- Ingreso a un pod con `kubectl exec` verificando `git --version` (`2.52.1`) y usuario sin privilegios (`devg04b`):  
  ![kubectl exec git y whoami](evidencias/captura-10-k8s-exec-git-whoami.png)
- Escalado a 4 réplicas (`kubectl scale` y estado previo al borrado):  
  ![Escalado a 4 réplicas](evidencias/captura-11-k8s-scale-4pods.png)
- Eliminación de un pod y verificación de recreación automática con 4 pods activos (`vnczl` creado en reemplazo de `fqzqm`):  
  ![Borrado de pod y recreación](evidencias/captura-12-k8s-delete-pod-recreacion.png)

---

## 5. Adaptación Técnica, Errores Resueltos y Fuentes

- **Procedimiento de referencia vs. adaptación al Grupo 04B:**  
  Las guías de referencia del curso contemplan ejemplos sobre Ubuntu/Debian (`apt`), mientras que nuestro grupo trabaja con **AlmaLinux 9.9** en `g04b-consola` y **Rocky Linux 9** como base del `Dockerfile` (`dnf`). Se adaptaron los comandos al gestor `dnf` y al repositorio oficial de Docker para la familia RHEL/CentOS.
- **Errores relevantes y solución aplicada:**
  1. *Conflicto de paquetes `curl` vs. `curl-minimal` en Rocky Linux 9:* se resolvió agregando la bandera `--allowerasing` en `dnf install`.
  2. *Error de indentación en YAML (`found a tab character`):* al editar `deployment.yaml` en consola se reemplazó la tabulación por espacios y se verificó la alineación bajo `containers`.
  3. *Expiración de sesión en `docker pull` (`pull access denied`):* tras vencer el token temporal de `docker login`, se ejecutó `docker logout` para validar la descarga anónima de la imagen pública en Docker Hub.
- **Fuentes oficiales consultadas (18 de diciembre de 2026):**
  - Docker Engine on CentOS / RHEL-family: <https://docs.docker.com/engine/install/centos/>
  - Docker Hub Documentation: <https://docs.docker.com/docker-hub/>
  - Minikube Get Started: <https://minikube.sigs.k8s.io/docs/start/>
  - Kubernetes Deployments: <https://kubernetes.io/docs/concepts/workloads/controllers/deployment/>

---

## 6. Ficha de Evidencias del Sprint 3

| Punto | Archivo de evidencia | Alcance | Estado |
|---|---|---|---|
| 1 | `captura-01-docker-build-images.png`, `captura-02-dockerfile.png` | `Dockerfile` comentado, `docker build` y `docker images` | Verificado |
| 2 | `captura-03-contenedor-run-exec-logs.png`, `captura-04-contenedor-inspect-stop-rm.png` | `run`, `ps`, `exec`, `logs`, `inspect`, `stop` y `rm` | Verificado |
| 3 | `captura-05-dockerhub-push.png`, `captura-06-dockerhub-rmi-pull.png`, `captura-07-dockerhub-readme-url.png` | `push`, `rmi`, `pull`, URL pública y README en Docker Hub | Verificado |
| 4 | `captura-08-...png` a `captura-12-...png` | `minikube start`, `get nodes`, 2 pods, `exec`, escala a 4 pods, `delete pod` y recreación | Verificado |
