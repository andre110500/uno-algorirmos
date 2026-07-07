Estructura recomendada
======================

Cada ejercicio vive en su propia carpeta:

001-ventas-distribuidora/
    consigna.txt
    main.c
    entrada.test
    salida-esperada.txt

Para que sirve cada archivo
===========================

consigna.txt:
    El enunciado del ejercicio.

main.c:
    Tu solucion en C.

entrada.test:
    Lo que escribiria una persona por teclado.
    Cada dato va en una linea.

salida-esperada.txt:
    Lo que deberia imprimir el programa cuando recibe esa entrada.

Como probar
===========

Desde VS Code:
    Ctrl + Shift + P
    Ejecutar tarea
    Probar ejercicios

Desde la terminal:
    powershell.exe -ExecutionPolicy Bypass -File .\scripts\run-tests.ps1

Para crear un ejercicio nuevo
=============================

Ejemplo:
    powershell.exe -ExecutionPolicy Bypass -File .\scripts\nuevo-ejercicio.ps1 002-promedio-notas
