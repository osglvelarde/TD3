#!/bin/bash
# Script de compilacion para Linux/Mac
# Compila servidor.c y agregar_log.c

echo "Compilando servidor.c..."
gcc -Wall -Wextra -std=c11 -o servidor servidor.c
if [ $? -ne 0 ]; then
    echo "Error al compilar servidor.c"
    exit 1
fi

echo "Compilando agregar_log.c..."
gcc -Wall -Wextra -std=c11 -o agregar_log agregar_log.c
if [ $? -ne 0 ]; then
    echo "Error al compilar agregar_log.c"
    exit 1
fi

echo ""
echo "Compilacion exitosa!"
echo "Ejecutables creados:"
echo "  - servidor"
echo "  - agregar_log"
echo ""
echo "Para ejecutar:"
echo "  1. ./servidor 8080"
echo "  2. ./agregar_log (en otra terminal)"

