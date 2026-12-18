# Imagen base asignada al Grupo 4: Rocky Linux 9
FROM rockylinux:9

# Instalar git, curl, editor nano y compilador gcc
RUN dnf install -y --allowerasing git curl nano gcc && dnf clean all

# Crear usuario sin permisos de administrador
RUN useradd -m -s /bin/bash devg04b

# Usar el usuario sin privilegios por defecto
USER devg04b

# Directorio de trabajo del usuario
WORKDIR /home/devg04b
