#include <stdio.h>
#include <string.h>
#define TAM 20
int main(void) {
    char respuesta = 'S', codigoMaximo = '-', clienteMinimo[TAM] = "";
    int contadorE = 0, contadorR = 0, contadorP = 0, montoTotalDeVentas = 0, compraMaxima,
        compraMinima;
    int bandera = 1;
    while (respuesta != 'N') {
        // venta
        char nombre[TAM];
        char codigo;
        float precio = 0;
        int cantidad;
        int totalAPagarVenta;
        /////////////////////// BLOQUE LECTURA/ESCRITURA /////////////////////////////////
        printf("Ingresa el nombre del cliente\n");
        fflush(stdin);
        gets(nombre);
        printf("Ingrese el codigo de producto: 'E' Eukanuba, 'R' Royal Canin, 'P' Proplan\n");
        fflush(stdin);
        scanf("%c", &codigo);
        ////////////////////////////////////////////////////////
        switch (codigo) {
        case 'E':
            precio = 1700;
            contadorE++;
            break;
        case 'R':
            precio = 1500;
            contadorR++;
            break;
        case 'P':
            precio = 1300;
            contadorP++;
            break;
        }
        /////////////////////// BLOQUE LECTURA/ESCRITURA /////////////////////////////////
        printf("Ingrese la cantidad de bolsas de 3kg a comprar\n");
        scanf("%i", &cantidad);
        ////////////////////////////////////////////////////////
        totalAPagarVenta = precio * cantidad;
        if (bandera) {
            compraMaxima = totalAPagarVenta;
            compraMinima = totalAPagarVenta;
            codigoMaximo = codigo;
            strcpy(clienteMinimo, nombre);
            bandera = 0;
        } else if (compraMaxima < totalAPagarVenta) {
            compraMaxima = totalAPagarVenta;
            codigoMaximo = codigo;
        } else if (compraMinima > totalAPagarVenta) {
            compraMinima = totalAPagarVenta;
            strcpy(clienteMinimo, nombre);
        }
        montoTotalDeVentas += totalAPagarVenta;
        /////////////////////// BLOQUE LECTURA/ESCRITURA /////////////////////////////////
        printf("El cliente %s, debe pagar $%i\n", nombre, totalAPagarVenta);
        printf("Desea realizar otra venta? S/N\n");
        scanf(" %c", &respuesta);
        ////////////////////////////////////////////////////////
    }
    printf("Monto total de ventas general del dia $%i\n", montoTotalDeVentas);
    printf("Compra maxima: $%i %c\n", compraMaxima, codigoMaximo);
    printf("Compra minima: $%i %s\n", compraMinima, clienteMinimo);
    printf("Cantidad de clientes que compraron Eukanuba: %i\n", contadorE);
    printf("Cantidad de clientes que compraron Royal Canin: %i\n", contadorR);
    printf("Cantidad de clientes que compraron Proplan: %i\n", contadorP);
    return 0;
}
