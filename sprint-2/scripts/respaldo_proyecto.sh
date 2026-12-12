#!/bin/bash
# Script de consola para respaldar un directorio recibido como argumento

crear_respaldo() {
    local ORIGEN="$1"
    local DESTINO="$HOME/respaldos"
    mkdir -p "$DESTINO"
    local ARCHIVO="$DESTINO/respaldo_$(basename "$ORIGEN")_$(date +%Y%m%d_%H%M%S).tar.gz"
    tar -czf "$ARCHIVO" -C "$(dirname "$ORIGEN")" "$(basename "$ORIGEN")"
    echo "[OK] Respaldo creado: $ARCHIVO"
}

if [ -z "$1" ]; then
    echo "[ERROR] Uso: $0 <ruta_directorio>" >&2
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "[ERROR] El directorio '$1' no existe." >&2
    exit 1
fi

crear_respaldo "$1"
exit 0
