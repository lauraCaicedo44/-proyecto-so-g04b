#!/bin/bash
# Script grafico para organizar archivos de respaldo y registros
# Incluye: funcion, condicional if, ciclo for y comentarios

CARPETA_ORIGEN="$HOME/prueba_script"
CARPETA_DESTINO="$HOME/respaldo_organizado"

organizar_archivos() {
    mkdir -p "$CARPETA_ORIGEN" "$CARPETA_DESTINO"
    touch "$CARPETA_ORIGEN/nota1.txt" "$CARPETA_ORIGEN/registro.log"
    echo "=== Iniciando organizacion de archivos ==="
    for archivo in "$CARPETA_ORIGEN"/*; do
        if [ -f "$archivo" ]; then
            cp "$archivo" "$CARPETA_DESTINO/"
            echo "[OK] Copiado: $(basename "$archivo") -> $CARPETA_DESTINO"
        fi
    done
}

organizar_archivos
echo "=== Finalizado el $(date) ==="
read -p "Presiona ENTER para cerrar esta ventana..."
