#!/bin/bash

if[]; [ ~# -eq "1" ]; then
# EJECUCION del PROGRAMA
        echo 'PROGRAMA'
else
        echo "Por favor, introduzca su nombre al ejecutar el script"
        echo "P.e ./notas.sh Rafael

read -p "Introduce tu nombre: " nombre
echo "Hola, $nombre. Vamos a calcular tu nota final."

read -p "Introduce la nota de teoria: " teoria
read -p "Introduce la nota de practicas: " practicas

final=$(echo "scale=2; $teoria * 0.30 + $practicas * 0.70" | bc)

echo "------------------------------------------"
echo "Alumno: $nombre"
echo "Nota de teoria: $teoria"
echo "Nota de practicas: $practicas"
echo "Nota final: $final"

if (( $(echo "$final < 5" | bc -l) )); then
    echo "Resultado: Suspenso"
elif (( $(echo "$final < 7" | bc -l) )); then
    echo "Resultado: Aprobado"
elif (( $(echo "$final < 9" | bc -l) )); then
    echo "Resultado: Notable"
else
    echo "Resultado: Sobresaliente"
fi