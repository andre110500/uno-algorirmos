* --- 1. BIBLIOTECAS (LIBRARIES) --- */
#include <stdio.h>   // Para entrada y salida (printf, scanf) [4, 5]
#include <stdlib.h>  // Para utilidades generales y sistema [4, 5]
#include <string.h>  // Solo si usas cadenas de texto (strcpy, strlen) [4, 6]

/* --- 2. DEFINICIÓN DE CONSTANTES --- */
#define TAM 50       // Buena práctica para dimensionar vectores [7, 8]

/* --- 3. PROTOTIPOS DE FUNCIONES --- */
// Es vital declarar la "firma" de la función antes del main [9, 10]
void cargarDatos(int *v1, float *v2, int i); // Ejemplo con punteros [11, 12]
void generarInforme(int *v1, float *v2, int i);

/* --- 4. FUNCIÓN PRINCIPAL (ENTRY POINT) --- */
int main() {
    /* --- A. Declaración de Variables Locales --- */
    // En C, las variables deben declararse antes de usarse [13]
    int opcion;
    int contadorRegistros = 0; // Para saber cuántos datos cargamos en los vectores
    
    // Vectores (Arrays)
    int vectorEnteros[TAM]; 
    float vectorReales[TAM];

    // Inicialización de acumuladores o banderas si fuera necesario [14-16]
    
    /* --- B. Menú de Opciones (Estructura de Control) --- */
    // Se suele usar un ciclo do-while o while con un switch adentro [17-19]
    do {
        printf("\n--- MENU DE OPCIONES ---");
        printf("\n1. Ingresar Datos");
        printf("\n2. Generar Informe");
        printf("\n3. Salir");
        printf("\nElija una opcion: ");
        scanf("%d", &opcion); [20]

        switch(opcion) { [19, 21]
            case 1:
                // Llamada a la función pasándole la dirección de los vectores [22, 23]
                cargarDatos(vectorEnteros, vectorReales, contadorRegistros);
                contadorRegistros++; // Incrementamos el índice para la próxima carga [24]
                break;
            case 2:
                if(contadorRegistros > 0) {
                    generarInforme(vectorEnteros, vectorReales, contadorRegistros);
                } else {
                    printf("\nNo hay datos cargados todavia.");
                }
                break;
            case 3:
                printf("\nSaliendo del programa...");
                break;
            default:
                printf("\nOpcion no valida.");
        }
    } while(opcion != 3); [18, 25]

    return 0; // Indica que el programa finalizó correctamente [26, 27]
}

/* --- 5. DEFINICIÓN DE FUNCIONES --- */
// Aquí escribes la lógica detallada fuera del main para que sea modular [28, 29]

void cargarDatos(int *v1, float *v2, int i) {
    // Usamos aritmética de punteros como piden tus fuentes [11, 12]
    printf("\nIngrese un numero entero: ");
    scanf("%d", (v1 + i)); // Equivale a &v1[i]
    
    printf("Ingrese un numero real: ");
    scanf("%f", (v2 + i)); // Equivale a &v2[i]
}

void generarInforme(int *v1, float *v2, int total) {
    int x;
    printf("\n--- INFORME FINAL ---");
    // Recorremos los vectores con un ciclo for [30, 31]
    for(x = 0; x < total; x++) {
        printf("\nRegistro %d: Entero = %d, Real = %.2f", x+1, *(v1 + x), *(v2 + x));
    }
}